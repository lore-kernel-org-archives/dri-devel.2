Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FC2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 15:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrsLCSA4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C49F10E587;
	Sun, 27 Dec 2026 15:13:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00B6610E587;
 Sun, 27 Dec 2026 15:13:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0519360CDD;
 Sun, 27 Dec 2026 15:13:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798384412;
 b=WMkFNrE9+rDAQ9BdWOtJB8QdGvqZ/r3Um0ZhJTGUAC/t0qIhzPdScaSUzuKYvoLV5Mjm
 eRQkvvQrPwGmjNi5khCJgIMKX2qiIB/HY4HwnHX0gg0mp6F4VC0QR91bNqh8T3+tvapyq
 bs4ffFVeIhash5zlSar1YGHJuqINZsiQQ0nqvi4u/lUOEGW4zUMFnPcC8k1EEKN3s+7yc
 Bm7KUOKn/pA/ynGqJhMKXLj90IAohTH3A6pX/Yj4exuBAZWWjOjGNiNPgbhIHgms31xpl
 XGDvb9EPvs1D/ajjIS80qrbzZpfDECeTlxIjJSBsKUF0Zbja4k2AGhGv/f5wnr/ogZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798384412;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=1o+7OxbchS9XFIaWrx+Iwn5i/6Y66Itn0evrGP24YG8=;
 b=DbmpzYudDLzZ9TgkG/CY2UktIMj3qcL3S7XQC6G9a/AWKzM6cfOPvarjykTpQWU1DqbB
 jtaZ/BmJz5JfHYpO1/wBQgf/bLRjWjz7FqrkePasz9L0sxtIEnUluBEEyabfUa1h9yWC+
 XSHp+ZSeWti3qJwg1fDNlLu3y7qkftnY15qu//GLI7r3BRICPUP3XffE/qWqfrusUnBsP
 PkqiDgPdXclDaL8ld4oi09Y0bvXyb49yGR/mgAaqZfCzTm/JF2WLjRijxbvhCL69iJYaU
 yHA/2uUPQSWrcU8o4rma4eY9pFm43rGs9Y3IltzhaDpJB1mcYp5E4tdlcA2dMyDt7Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2FC4D1F000D9;
 Sun, 27 Dec 2026 15:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798384412;
 bh=1o+7OxbchS9XFIaWrx+Iwn5i/6Y66Itn0evrGP24YG8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=LrsLCSA4MsMN7lyLE9kRu4JeHPxl/xJLusOTlxZhcQivPtiQGh5MKvPcS/Mkfd1mc
 8vDrKA6dq3+DqW13bWQ5U+1viLZiIhiD/jzW/sKsyzGtYLK3LaDM+TQKuHBfE3+ybb
 9vTwwMBZHlJIlj2nJrLP2J6s+YCUeHF61X61oKDEDtsGCNyYG1LaKtPjrb87f43zc4
 rT0C4vSUBgvu5BOGe3DFKYWk75c/XWA+iN+td7/cUNFNIUJ0QthIoYT+XlgJDGxlnQ
 OfdIw3MaI24pFmN+8kkxByKdllVps5WcumfCyWJLzP9I93vpPdy72102WIWMXJe8sn
 iSv4lwefWq6VQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A0A23580D4;
 Sun, 27 Dec 2026 15:13:31 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 18:13:29 +0300
Subject: [PATCH] drm/nouveau/dispnv50: Check return value of primary plane
 creation in nv50_head_create()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-fix-nouveau-head-base-error-check-v1-1-c32cf369a87a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMBCE4Vcpe3bBDdhSX0U8JOnURCGRjSlC6
 bsb2+N3mH9WKtCIQtduJcUSS8ypQU4d+WDTAxynZjJn04sxA8/xyynXBbZygJ3Y2QKGalb2Af7
 F4mSYZTRjLxdqnbeijfaP2/1wqe4J//mHadt+w6kK+oUAAAA=
X-Change-ID: 20261227-fix-nouveau-head-base-error-check-1b17f1929615
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384410; l=2499;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=h4HL35eEmhA2JHQNCSbXCXhNtcOWIG6bhyUkRjcVWOo=;
 b=21AY9NwD9uCBDGVSStqABbJ+8tbElg7f5x7n3qTStbs+TWVKO5WX/psIWH2L+8VnBnbzSbzEt
 CJNAZvqst9gCDp97A7O/qYFuoUx7aP+ueT6C90Mc7wvHPfNmXAWTVzz
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: proshkapro25@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Egor Demkin <proshkapro25@gmail.com>

In nv50_head_create(), the return value of nv50_base_new() (for
pre-GV100 displays) and the first nv50_wndw_new() call (for GV100+
primary planes) is immediately overwritten by the subsequent overlay
plane creation call without checking for failure.

If primary plane creation fails, `base` is left uninitialized on the
stack. When overlay and cursor creation subsequently succeed, `ret` is
0 and execution proceeds to dereference the uninitialized `base`
pointer in drm_crtc_init_with_planes() and
drm_crtc_enable_color_mgmt().

Guard both overlay creation calls with `if (ret == 0)`, matching the
existing check before nv50_curs_new().

Fixes: 6f78991fbcfe ("drm/nouveau/kms/nv50-: create primary plane before overlay planes")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Detected via a Python static pattern scan for overwritten return
  values, followed by AI-assisted code review and patch drafting
  (Gemini), against commit a79543c10b20.
- Compile-tested on x86_64 with `make W=1 drivers/gpu/drm/nouveau/dispnv50/head.o`
  (0 warnings) and checked with `scripts/checkpatch.pl --strict` (0 issues).
- Not runtime-tested on Nouveau hardware.
---
 drivers/gpu/drm/nouveau/dispnv50/head.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0..73bd3ccc3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -590,12 +590,14 @@ nv50_head_create(struct drm_device *dev, int index)
 
 	if (disp->disp->object.oclass < GV100_DISP) {
 		ret = nv50_base_new(drm, head->base.index, &base);
-		ret = nv50_ovly_new(drm, head->base.index, &ovly);
+		if (ret == 0)
+			ret = nv50_ovly_new(drm, head->base.index, &ovly);
 	} else {
 		ret = nv50_wndw_new(drm, DRM_PLANE_TYPE_PRIMARY,
 				    head->base.index * 2 + 0, &base);
-		ret = nv50_wndw_new(drm, DRM_PLANE_TYPE_OVERLAY,
-				    head->base.index * 2 + 1, &ovly);
+		if (ret == 0)
+			ret = nv50_wndw_new(drm, DRM_PLANE_TYPE_OVERLAY,
+					    head->base.index * 2 + 1, &ovly);
 	}
 	if (ret == 0)
 		ret = nv50_curs_new(drm, head->base.index, &curs);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-fix-nouveau-head-base-error-check-1b17f1929615

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


