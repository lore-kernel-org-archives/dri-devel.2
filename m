Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BF1606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlqbN6uh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED22310E8E9;
	Tue, 15 Dec 2026 06:22:02 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06BDD10F1BC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:21:57 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so3543375e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797315715; x=1797920515; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QKmlYlYIo79qmhFw5DaTFNS3yJjlzHtvfVGrHs7SLaw=;
 b=AlqbN6uhdAPgGVVnEoxggGqWzFKM1BreS/yxRISWhpcE/n7VorcGIduifVYkgsSkMF
 C9tNWTCxJuWdPI1EF7WUlzIPcO/MQxZ0xF5Cfs3n99RRFUqsUVfLFWmnB7MTEfpbFUdq
 ANm7eWdw70iJa6xMsPSdxxMep7JDIZJPKnxIMNVtzcJaTUtG/Dv4RphpZzsmWi+GMf57
 WW+ONcRJvH2CjY8ppOtC34EmG14Y6NhTwLgccdyxScQFMdIuW2mIuxqB9yKu74lfGmqR
 Z/yNg26M8zNPuqDpdrIiToSPMyxfz8trKS/U4PExDEo8tChc9IFCgOXJTwPfHYGaY4sd
 rS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315715; x=1797920515;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QKmlYlYIo79qmhFw5DaTFNS3yJjlzHtvfVGrHs7SLaw=;
 b=15FXwUkbLu1IJBMC4ZWkhVS6irX1O8p9jdZgyBwf5c5zvLOfszd1duTaVofcUx2NjI
 v9S7D4Y9T3pH+zPllbfYB9HnBKk/LXuLwvuoJGlt5PN8ggie4B+m7maAArkYKNhVrLd+
 92MXQw3tVWip+z7HE+Qfbwb7eADrPsNzT9iJCBDLcwbt4q66mvsCXIf3ht//q/qnxoKu
 XHXGB1pPa4lYpAiY6nNsE/dngU35TPltpBj+dMn5zrgsQ1bfzuxb6Z8bnBG/iWgp+MJy
 YSY5ffw//PREYo+266DGIfHGXLGq9QqLjlRHiwmwQUDa8D9olR7JNeI3pJlbjcXAki17
 1wgg==
X-Gm-Message-State: APuU4Z8P98trHmcXQrh+Q63AK0BNigvOTrfHiHWTwRo5vay6hA1RduK/
 lwD8AqlCWn3+195o04dY+mS70f1DCcnGYLZ7lOIWOwjc7PpMtCW89f1l
X-Gm-Gg: AZFdTZcRdEe3kxTFpYRDWG9/72aCzEeOqkxpE9x6AhP8/Cm5pTwUe0qo9j8640rpHgO
 ViZy91GTBVY4nUgpo05KPKfQf0culkS5BrDyAIPAVAaMiV5V+/sIGuDTa75lXkc0pqESiqDqOFC
 6wp3Gk1dKwKvpkuiwO8+vkmoS7NmACYharY+MaVVcwkRXmQnp8oxITENn0iDrIaSthVj9uAdd9B
 bYlGaZycX9mRnK5P7oWuDO90azvyQvBBNzUVMOAU7rVjZ0G3RRtYju9VTwHXgrFBdb6S/nCdO3O
 4p22OFIz38N3xWIe655skhU+dhOdNc9WkFES28r3A8J7euri2R/E0gh11BUjwVpxS2XdMZRrWrB
 rzQ5gOlbMGd9YeME+wx2DUWRUgkmxux04Tb3r41fDZiQRnLoBcoyJTLyVdpd9Z93/uAmFCgRhvR
 xxibN81IcwnM3DwsDXimJzOpMLWfshdHGvXYAHfv1srfZ/F6T3U4QjImEnBUmLlXfCorVT+CNTB
 dsSn2KvAg6lFKjH1Z0VN0c76UOBmfu7f+t3vpIsjzVyZ5YFcKYDboCC7ersNQv8B4+Lyo0ydPXs
 OwyBppZJPEE8F7dufBLVT7AWVlPxWdZRiKVId7NKqA16AFtW4x+R98sBNTor
X-Received: by 2002:a05:600d:82d2:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bd8c2e3f00mr14600395e9.17.1797315715238; 
 Mon, 14 Dec 2026 22:21:55 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.21.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:21:54 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Tue, 15 Dec 2026 07:21:31 +0100
Subject: [PATCH 1/3] drm/vkms: split the modeset init into pipeline and
 output stages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-vkms-init-decouple-v1-1-bc7eec579815@gmail.com>
References: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
In-Reply-To: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vkms_modeset_init() creates the pipeline objects, the output components
(composer workqueue, writeback connectors, encoders, connectors) and
the initial atomic state in one pass.

Split the modeset init: vkms_modeset_init_pipeline() creates the
pipeline objects (planes, CRTCs, possible_crtcs) in vkms_drv.c, and
vkms_modeset_init_output() creates the composer workqueue, the
writeback connectors, and the encoders and connectors in
vkms_output.c. The composer workqueue allocation moves out of
vkms_crtc_init() into the output stage.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c   | 10 +++-----
 drivers/gpu/drm/vkms/vkms_drv.c    | 50 +++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/vkms/vkms_drv.h    |  6 +++--
 drivers/gpu/drm/vkms/vkms_output.c | 38 +++++------------------------
 4 files changed, 62 insertions(+), 42 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..fcb52a6a283d 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -245,9 +245,9 @@ struct vkms_output *vkms_crtc_init(struct drm_device *dev, struct drm_plane *pri
 	spin_lock_init(&vkms_out->composer_lock);
 
 	/*
-	 * Allocate before composer_workq: drmm frees in reverse order, so the
-	 * workqueue (and any running worker) is destroyed before this table is
-	 * freed.
+	 * Register before the composer workqueue: drmm frees in reverse order,
+	 * so the workqueue (and any running worker) is destroyed before this
+	 * table is freed.
 	 */
 	vkms_out->gamma_lut_table = kvmalloc_array(LUT_RESERVED * LUT_TABLE_ENTRIES,
 						   sizeof(*vkms_out->gamma_lut_table),
@@ -259,9 +259,5 @@ struct vkms_output *vkms_crtc_init(struct drm_device *dev, struct drm_plane *pri
 	if (ret)
 		return ERR_PTR(ret);
 
-	vkms_out->composer_workq = drmm_alloc_ordered_workqueue(dev, "vkms_composer", 0);
-	if (IS_ERR(vkms_out->composer_workq))
-		return ERR_CAST(vkms_out->composer_workq);
-
 	return vkms_out;
 }
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef4ffa6..1362f0bed92a 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -130,6 +130,50 @@ static const struct drm_mode_config_helper_funcs vkms_mode_config_helpers = {
 	.atomic_commit_tail = vkms_atomic_commit_tail,
 };
 
+static int vkms_modeset_init_pipeline(struct vkms_device *vkmsdev)
+{
+	struct drm_device *dev = &vkmsdev->drm;
+	struct vkms_config_plane *plane_cfg;
+	struct vkms_config_crtc *crtc_cfg;
+
+	if (!vkms_config_is_valid(vkmsdev->config))
+		return -EINVAL;
+
+	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
+		plane_cfg->plane = vkms_plane_init(vkmsdev, plane_cfg);
+		if (IS_ERR(plane_cfg->plane)) {
+			DRM_DEV_ERROR(dev->dev, "Failed to init vkms plane\n");
+			return PTR_ERR(plane_cfg->plane);
+		}
+	}
+
+	vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
+		struct vkms_config_plane *primary, *cursor;
+
+		primary = vkms_config_crtc_primary_plane(vkmsdev->config, crtc_cfg);
+		cursor = vkms_config_crtc_cursor_plane(vkmsdev->config, crtc_cfg);
+
+		crtc_cfg->crtc = vkms_crtc_init(dev, &primary->plane->base,
+						cursor ? &cursor->plane->base : NULL);
+		if (IS_ERR(crtc_cfg->crtc)) {
+			DRM_ERROR("Failed to allocate CRTC\n");
+			return PTR_ERR(crtc_cfg->crtc);
+		}
+	}
+
+	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
+		struct vkms_config_crtc *possible_crtc;
+		unsigned long idx = 0;
+
+		vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
+			plane_cfg->plane->base.possible_crtcs |=
+				drm_crtc_mask(&possible_crtc->crtc->crtc);
+		}
+	}
+
+	return 0;
+}
+
 static int vkms_modeset_init(struct vkms_device *vkmsdev)
 {
 	struct drm_device *dev = &vkmsdev->drm;
@@ -150,7 +194,11 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	dev->mode_config.preferred_depth = 24;
 	dev->mode_config.helper_private = &vkms_mode_config_helpers;
 
-	return vkms_output_init(vkmsdev);
+	ret = vkms_modeset_init_pipeline(vkmsdev);
+	if (ret)
+		return ret;
+
+	return vkms_modeset_init_output(vkmsdev);
 }
 
 int vkms_create(struct vkms_config *config)
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 2df905159abd..4fde5f1176d9 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -305,11 +305,13 @@ struct vkms_output *vkms_crtc_init(struct drm_device *dev,
 				   struct drm_plane *cursor);
 
 /**
- * vkms_output_init() - Initialize all sub-components needed for a VKMS device.
+ * vkms_modeset_init_output() - Initialize the output components of a VKMS device
  *
  * @vkmsdev: VKMS device to initialize
+ *
+ * Returns: 0 on success, negative error code on failure.
  */
-int vkms_output_init(struct vkms_device *vkmsdev);
+int vkms_modeset_init_output(struct vkms_device *vkmsdev);
 
 /**
  * vkms_plane_init() - Initialize a plane
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index 982c6cd5fcc7..e28c287b1b34 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -6,38 +6,22 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
-int vkms_output_init(struct vkms_device *vkmsdev)
+int vkms_modeset_init_output(struct vkms_device *vkmsdev)
 {
 	struct drm_device *dev = &vkmsdev->drm;
-	struct vkms_config_plane *plane_cfg;
 	struct vkms_config_crtc *crtc_cfg;
 	struct vkms_config_encoder *encoder_cfg;
 	struct vkms_config_connector *connector_cfg;
 	int ret;
 	int writeback;
 
-	if (!vkms_config_is_valid(vkmsdev->config))
-		return -EINVAL;
-
-	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
-		plane_cfg->plane = vkms_plane_init(vkmsdev, plane_cfg);
-		if (IS_ERR(plane_cfg->plane)) {
-			DRM_DEV_ERROR(dev->dev, "Failed to init vkms plane\n");
-			return PTR_ERR(plane_cfg->plane);
-		}
-	}
-
 	vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
-		struct vkms_config_plane *primary, *cursor;
-
-		primary = vkms_config_crtc_primary_plane(vkmsdev->config, crtc_cfg);
-		cursor = vkms_config_crtc_cursor_plane(vkmsdev->config, crtc_cfg);
+		struct vkms_output *out = crtc_cfg->crtc;
 
-		crtc_cfg->crtc = vkms_crtc_init(dev, &primary->plane->base,
-						cursor ? &cursor->plane->base : NULL);
-		if (IS_ERR(crtc_cfg->crtc)) {
-			DRM_ERROR("Failed to allocate CRTC\n");
-			return PTR_ERR(crtc_cfg->crtc);
+		out->composer_workq = drmm_alloc_ordered_workqueue(dev, "vkms_composer", 0);
+		if (IS_ERR(out->composer_workq)) {
+			DRM_ERROR("Failed to init composer workqueue\n");
+			return PTR_ERR(out->composer_workq);
 		}
 
 		/* Initialize the writeback component */
@@ -48,16 +32,6 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 		}
 	}
 
-	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
-		struct vkms_config_crtc *possible_crtc;
-		unsigned long idx = 0;
-
-		vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
-			plane_cfg->plane->base.possible_crtcs |=
-				drm_crtc_mask(&possible_crtc->crtc->crtc);
-		}
-	}
-
 	vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg) {
 		struct vkms_config_crtc *possible_crtc;
 		unsigned long idx = 0;

-- 
2.56.1

