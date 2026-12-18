Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96636606A6BB
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfS7eGuX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 058E410F21C;
	Fri, 18 Dec 2026 15:48:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BB1C10F21C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:48:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6A6C42B67;
 Fri, 18 Dec 2026 15:48:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797608908;
 b=OTVG7K5y6WnQhEmJ4B8cJAy3fpdNQe66H62+YzSuwlc5pUhiPslrRIwJFHsFUevpylr/
 GcTgnHRPm6ugSIOAs72M0AISE2hU+i/yjv2wAbyB/qeFyeMJzZj/dJq2AfO5i/jiImA6/
 1TK01vFFM66wl9yRmes2Taw+pl2k2xtXq4X6Z83WOShNbgzew1WRWONzYluMex6d046Hb
 LNjutk9rT6J8LYQBjBTx3wSmw5wOJybms+jOOLyBvDamrR8vf4+ycdBeyNu92dhTdsWis
 y4W8+9v2esCjyB8IabZKVXafRndKIQy/ITUeDpvyjK86FYWveZG/xH2AT6qtccIdjcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797608908;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=scd6YdMnbmjTs1OCtNpF99YmZ/iHBJPvwvDzOKaghrc=;
 b=mBNvSeIb+2Lxcq0R7V+NzBIilRs+4yTl97cAZ14W32Vnsf2tED5zANSaiIvbofILs9q0
 /dW3MFckbkq876+J723VG15hH9dlTyD7tY/kORSJ/YZVci/M1VAFqylYxCRlDPK0egIN9
 OWQo9mpLUFJNfmkaorzBoNkXXeEAn4EIxHmQtifpJPYWGlyCCbxjNpBtPrnjMR5x3PQis
 uiMzf8e7BEwA14aIzfEzJb/2/JyRGDpw3yUKVBv9rSdlhgw656SQw2Fn/mfl2ZTmay6d0
 r9yX73RhuL3+Ec/LNBXykYDxehKbBdglFRR9wfdZ2vErHnt4u8xWCBKiaaXBUwz58Uw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 879971F00AE7;
 Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608908;
 bh=scd6YdMnbmjTs1OCtNpF99YmZ/iHBJPvwvDzOKaghrc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=JfS7eGuX3RveMQEreqG9iaZ5vi/zVPQifWPsbytFbJGyi6DMyoag1kfZneWuq+UWw
 /ZzCcL/7gjvfl6IxyFdVggEqgNCynQBofpYOtC0KO6XUmJzv17GYFFn0147jYa3Qlg
 uXz+ZWU3XGMw3hxBlvbkQvSrjrkQk9/guIJXPkQ8nREfc81dEQD/ejzlP6cA3g9m9Z
 YGZ7z+Xwr7TYJuNQlLaq5th7zkktt2J4uqfJr+yuy8z02V4kU+03rsWpBSGEWZcZ0d
 Fd3NVVPPIzAKJFAymt2BO0JB5vY/P68hMuI/pms3kveLkl7zpDTpX+Glk0o0gKS1H0
 RuR5W1qdPO5lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 12E6E55392;
 Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:48:26 +0000
Subject: [PATCH v2] drm/exynos: Remove conflicting framebuffers before
 registering
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-drm-exynos-aperture-remove-v2-1-8d86649ed765@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBAG0KuQWTsJlJ80XsW4aOFTakJLZoBgC
 He36vJt3kEKCVC6FgcJtqAhxQxzKagfXXyCw5BNpjRdZSrLg0yM/R2TspshyypgwZQ2sLNNU/v
 Wdi085WAWPML+y2/3v3X1L/TLd6Tz/ACcdgcofgAAAA==
X-Change-ID: 20261218-drm-exynos-aperture-remove-a8443b5865eb
To: simona@ffwll.ch, sw0312.kim@samsung.com, airlied@gmail.com, 
 krzk@kernel.org, inki.dae@samsung.com, kyungmin.park@samsung.com
Cc: peter.griffin@linaro.org, linux-samsung-soc@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608906; l=2589;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=pqtFO1aDA2Z89IsYMYCXSZiGKbt/bOQso5mkB+wWQMc=;
 b=eteKdQPkZWzIkXb6TePRZ0dRZszztRDNPu8zXT8fp632DZJevXR0ifEbttguD9W1nq0fT98QE
 NW2fBPSuJjUBtwa3b+9jsq3/ZuO+Dhu7va2qmnibkbXlHAydPFXmvA/
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

When booting an Exynos platform with a bootloader-provided framebuffer
(e.g. simpledrm via simple-framebuffer), exynos_drm_bind() currently
registers its DRM device without removing conflicting firmware
framebuffers, leaving two DRM devices claiming the display.

Call aperture_remove_all_conflicting_devices() after all components have
bound and before drm_dev_register(), but only when at least one physical
Exynos display CRTC (EXYNOS_DISPLAY_TYPE_LCD or EXYNOS_DISPLAY_TYPE_HDMI)
has been registered. This avoids tearing down an active firmware
framebuffer when exynos_drm_bind() only binds virtual VIDI or
non-display accelerator components (such as G2D or GSC).

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Changes in v2:
- Only call aperture_remove_all_conflicting_devices() when at least one
  physical display CRTC (EXYNOS_DISPLAY_TYPE_LCD or
  EXYNOS_DISPLAY_TYPE_HDMI) is bound, avoiding tearing down the active
  firmware framebuffer when only virtual VIDI or non-display accelerators
  (such as G2D or GSC) bind.
- Link to v1: https://lore.kernel.org/r/20261218-drm-exynos-aperture-remove-v1-1-f8a2977016e8@gmail.com
---
 drivers/gpu/drm/exynos/exynos_drm_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.c b/drivers/gpu/drm/exynos/exynos_drm_drv.c
index 9ee3008..ad8cc6a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_drv.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_drv.c
@@ -7,6 +7,7 @@
  *	Seung-Woo Kim <sw0312.kim@samsung.com>
  */
 
+#include <linux/aperture.h>
 #include <linux/component.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
@@ -24,6 +25,7 @@
 #include <drm/drm_vblank.h>
 #include <drm/exynos_drm.h>
 
+#include "exynos_drm_crtc.h"
 #include "exynos_drm_drv.h"
 #include "exynos_drm_fb.h"
 #include "exynos_drm_fbdev.h"
@@ -282,6 +284,13 @@ static int exynos_drm_bind(struct device *dev)
 	/* init kms poll for handling hpd */
 	drm_kms_helper_poll_init(drm);
 
+	if (!IS_ERR(exynos_drm_crtc_get_by_type(drm, EXYNOS_DISPLAY_TYPE_LCD)) ||
+	    !IS_ERR(exynos_drm_crtc_get_by_type(drm, EXYNOS_DISPLAY_TYPE_HDMI))) {
+		ret = aperture_remove_all_conflicting_devices(exynos_drm_driver.name);
+		if (ret)
+			goto err_cleanup_poll;
+	}
+
 	/* register the DRM device */
 	ret = drm_dev_register(drm, 0);
 	if (ret < 0)

---
base-commit: c4edc0fc0f5d6878548448c593fe115ab25d00fa
change-id: 20261218-drm-exynos-aperture-remove-a8443b5865eb

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


