Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E17606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 21:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=zj4pcf56enexxa3q4nf5gnmhza.protonmail2 header.b=Pm9U4TvJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0520110E11C;
	Wed, 23 Dec 2026 21:42:19 +0000 (UTC)
Received: from mail-4327.protonmail.ch (mail-4327.protonmail.ch [185.70.43.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DC1E10E11C
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=zj4pcf56enexxa3q4nf5gnmhza.protonmail2; t=1798061966;
 x=1798321166; bh=iKo4x2JpUqqtGVPGySRF2HtuHmFVTNHd39ug1Dpak9M=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Pm9U4TvJv5b1ujxX0zivTl83NomNqzhCBDWTTM9BPGAUzWWwATbF1AuCyAW3yh4Et
 l5iJM3lyuq1VD8e8iuO1nF+lZM1Gjr3DJU2mf4xiE+J9valjs+U6ll3bHAhO0mUsnS
 ePqox/wNmrRj3MaJ5x7HERcGoxrR0nJmv4lDdBVwLBM9z/+kWILsbu3G6edwMl0PHn
 7K3UFQPk1aVIM1pRAAXn6VDQV+K0JesK4ODko/0tlsmDnXDEAWLfIWr+M1geTV6uzH
 mQu9aVvMJfTeAnc73yBZV5x+fK8Q2JmRQXNpXHPm6FeYYfFoehwEcaRPqcMVHpOPsD
 HhPbKp74E596Q==
Date: Wed, 23 Dec 2026 21:39:19 +0000
To: "zack.rusin@broadcom.com" <zack.rusin@broadcom.com>,
 "bcm-kernel-feedback-list@broadcom.com"
 <bcm-kernel-feedback-list@broadcom.com>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "airlied@gmail.com" <airlied@gmail.com>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
From: nasm <kernelresearch@proton.me>
Subject: [PATCH] drm/vmwgfx: UAF in RMFB / CLOSEFB leading to LPE
Message-ID: <5wM7SldTkNICsdqzqC0p2XKSdP-zAu9uAREpsKcjkUE02tfeZrIi7uuucY5faz2UaFHtR9PVq0uEtdzNDpJwGq1jUPFquWy9Z9gWByG4LZA=@proton.me>
Feedback-ID: 178696397:user:proton
X-Pm-Message-ID: 3fbbe323543e8c95ec05a4207fc8d53242c1bf7b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
From: Alexis GUERIN (nasm) <kernelresearch@proton.me>
Date: Sun, 20 Dec 2026 02:24:35 +0100
Subject: [PATCH] drm/vmwgfx: Serialize framebuffer dirty tracker release

vmw_kms_fb_create() holds the buffer object reservation while adding a
dirty tracker reference. The framebuffer destroy paths release that
reference without locking.

The unlocked destroy paths allow both ADDFB2 and dirty scanning to race
with tracker destruction:

  ADDFB2 / vmw_bo_dirty_scan_mkwrite()   RMFB / CLOSEFB
  ------------------------------------   ----------------
  reserve BO                             no BO reservation
  dirty =3D vbo->dirty                     dirty =3D vbo->dirty
                                         kref_put(&dirty->ref_count)
                                           -> kvfree(dirty)
                                         vbo->dirty =3D NULL
  kref_get(&dirty->ref_count) [ADDFB2]
  clean_record_shared_mapping_range()
    writes through dirty->bitmap [scan]
                   |
                   +--> use-after-free

In the scan path, clean_record_shared_mapping_range() writes through the
stale dirty->bitmap pointer. Subsequent bitmap operations
also access the freed tracker. The vmw_bo_vm_mkwrite() path has a separate
stale tracker access that is serialized by the same fix.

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
=20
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
=20
+=09ttm_bo_reserve(&vfbd->buffer->tbo, false, false, NULL);
 =09vmw_bo_dirty_release(vfbd->buffer);
+=09ttm_bo_unreserve(&vfbd->buffer->tbo);
 =09drm_framebuffer_cleanup(framebuffer);
 =09vmw_bo_unreference(&vfbd->buffer);
=20
--=20
2.43.0


