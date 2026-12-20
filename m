Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF2D606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=d2u571Ex
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 895B410EDD8;
	Mon, 21 Dec 2026 08:36:17 +0000 (UTC)
Received: from mail-244105.protonmail.ch (mail-244105.protonmail.ch
 [109.224.244.105])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E64F210EC36
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 17:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797787825; x=1798047025;
 bh=mnx6N7FJIHssV14bXjtH1a9+v58p3GSOnezExuPoBeI=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=d2u571Ex0r2eClZXuLReSpBAwXCyKy3TRYGUzhpLRo+ybJAiUFqwm7c27m4L1IbIK
 vgS9TUs5233JkFqJw8CLFFIAfL8g7scMv0sturkTTP+WmSFL4SE3+jJbmx0ofwODhn
 WhieG2UjA5IYbnVMF5lhW4M2ZBJg0PkFGdaoWk+ebTPx8tFvAQH1bItMRnD+vBogce
 StkOCwvhBN7OeYLfpvnU12vxO4yZ87B13WSh5fk01ete1kOsl3JmKvAKUs6eoVbLqG
 4aOXFGlY+APR22i9Y6/c+kYL1gweZSG6izRSyWyqRybp7m5xYTyWNxExy2TeY9iCzS
 9aEE3VKGKogsg==
Date: Sun, 20 Dec 2026 17:30:18 +0000
To: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
From: nasm <kernelresearch@proton.me>
Subject: [PATCH] drm/vmwgfx: Serialize framebuffer dirty tracker release
Message-ID: <gb_U9_WMfw6yo09OF03C-WUclu1GUrJAFxqKkFnTG0O9ke2xDBksyundkUSn0jAOT-iHSmRWa_GXX-i-rTAkUsqU6QTULVoaJZB2n4RWJhc=@proton.me>
Feedback-ID: 178696397:user:proton
X-Pm-Message-ID: 947b51a44e2d12f4b41a87bb8218da035dbdafaf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From 41e5c16aa4b719482bed1f5cfdf36306abb04d54 Mon Sep 17 00:00:00 2001
From: "Alexis GUERIN (nasm)" <kernelresearch@proton.me>
Date: Sun, 20 Dec 2026 02:24:35 +0100
Subject: [PATCH] drm/vmwgfx: Serialize framebuffer dirty tracker release

The unlocked destroy paths allow both ADDFB2 and dirty scanning to race
with tracker destruction:

  ADDFB2 / vmw_bo_dirty_scan_mkwrite()   RMFB / CLOSEFB
  ------------------------------------   ----------------
  dirty =3D vbo->dirty                     dirty =3D vbo->dirty
                                         kref_put(&dirty->ref_count)
                                           -> kvfree(dirty)
                                         vbo->dirty =3D NULL
  kref_get(&dirty->ref_count) [ADDFB2]
  clean_record_shared_mapping_range()
    writes through dirty->bitmap
                   |
                   +--> use-after-free

vmw_kms_fb_create() holds the buffer object reservation while adding a
dirty tracker reference. The framebuffer destroy paths release that
reference without locking.

In the scan path, clean_record_shared_mapping_range() writes through the
stale dirty->bitmap. The vmw_bo_vm_mkwrite() path has a separate
stale tracker access.

The resulting use-after-free can be exploited for local
 privilege escalation in the guest.

Take the buffer object reservation around dirty tracker release in both
framebuffer destroy callbacks.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/20260731170408.A6E2C1F00AC4@smtp.kernel.org
Fixes: 965544150d1c ("drm/vmwgfx: Refactor cursor handling")
Signed-off-by: Alexis GUERIN (nasm) <kernelresearch@proton.me>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c b/drivers/gpu/drm/vmwgfx/v=
mwgfx_kms.c
index fed844ccd789..5c22bf5eef2a 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -420,6 +420,7 @@ static void vmw_framebuffer_surface_destroy(struct drm_=
framebuffer *framebuffer)
 =09struct vmw_surface *surf =3D vmw_user_object_surface(&vfbs->uo);

 =09if (bo) {
+=09=09ttm_bo_reserve(&bo->tbo, false, false, NULL);
 =09=09vmw_bo_dirty_release(bo);
 =09=09/*
 =09=09 * bo->dirty is reference counted so it being NULL
@@ -429,6 +430,7 @@ static void vmw_framebuffer_surface_destroy(struct drm_=
framebuffer *framebuffer)
 =09=09 */
 =09=09if (!bo->dirty && surf && surf->res.dirty)
 =09=09=09surf->res.func->dirty_free(&surf->res);
+=09=09ttm_bo_unreserve(&bo->tbo);
 =09}
 =09drm_framebuffer_cleanup(framebuffer);
 =09vmw_user_object_unref(&vfbs->uo);
@@ -587,7 +589,9 @@ static void vmw_framebuffer_bo_destroy(struct drm_frame=
buffer *framebuffer)
 =09struct vmw_framebuffer_bo *vfbd =3D
 =09=09vmw_framebuffer_to_vfbd(framebuffer);

+=09ttm_bo_reserve(&vfbd->buffer->tbo, false, false, NULL);
 =09vmw_bo_dirty_release(vfbd->buffer);
+=09ttm_bo_unreserve(&vfbd->buffer->tbo);
 =09drm_framebuffer_cleanup(framebuffer);
 =09vmw_bo_unreference(&vfbd->buffer);

--

