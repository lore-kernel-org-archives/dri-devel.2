Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD0F606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=j2BvbLX9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C5AE11398E;
	Fri, 18 Dec 2026 18:28:47 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21C5E11398D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5C5CF1A1B38;
 Fri, 18 Dec 2026 18:28:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 303626044E;
 Fri, 18 Dec 2026 18:28:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C24D9103C1455; Fri, 18 Dec 2026 19:28:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618516; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=KvYgNG5FzsixBy2ONnYdC2M1b9BsClO4aJzzUn8Pca4=;
 b=j2BvbLX9klIPqy8OejIRFzt029t1hl+5w9kCE6ZOLzIr1sAt9qmmSfGOfAGCGato4wW37T
 swRQKj8ZR5+OAJEvGyAXqg5dESR+rQd2DvcuNp1vrcptRp91uvj1cH3cOhceTiYXriKiCb
 v4SOvFZZlH23RzmmybsuHNEwyl91QC6y349L6ya2qHFr4LRQoxF0aVNF6TORCAUBxCEtGX
 WvisaRsin3XiHHDVOHx+UL0dvlxtxpqIWiOd/RDNBFto6TynG3IqanBFlxoBPi4or86S2H
 LYnzrdJxCa+gjsX6BbuQR/rOha0vWH3qdDbB2wIVUZR997kMp4HpOJ9lhNZzmw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:51 +0100
Subject: [PATCH v8 02/42] drm/vkms: Add dev_lock to protect
 creation/deletion of vkms devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=14359;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=MsIQ13jFAtmOG0KhTbfW2kp3JaOJZRoZ/Ba4ZHfQFp4=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs1MStmac0hgmTeALbKbDyM2YSGrKcKwo3IH
 auUcH4ig5CJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOJzuRAAtHNPPSNdjVHULekafUva1mKGx02Q5eS
 tJF58v7OM7CjhIV5tgKvs9vurru+oYJ9Sh3pn/++rxn4/UxAxwHMiJw8MfMFE6Dgoi1jP/N+cDn
 gPKOxS55dMuF6bZN6zDoJbL6uNLcHkSAphJPW2ul7RxGVCBJ3JOkYA9pco3j6or8wcxiEi+QWJD
 d50ShBLJwcVUAGAmjqPjRtdyUCGyaNbCCJn2225z55OGPAaPJ1KC50jrmHQAjP23Afy9ixRATbH
 d5LCK2RB8QTuvdmIpVZHkb3djL59dThsDmU8IqmKToulDMjHM6vyD8acnyXS813OrZSbjW9lYoR
 FUvmrccsn8omy6ykaFAcpP3bDlxnHtyPVK9o+0qnYu3fAMiqBe964Flxppgr9RxR///JAdQzEse
 P0Qd+ukBXKPsEKBM9UjavdpwM1hG2luwyvJpooKycKWruiRduiOjAJ6Jxo5CDKab1UNTKZMJpMG
 i7TqK47Jy8uIZlB3mUjfLcMtHjKd4aibEGh4zpPc2EQrVW79i/RTrkGQgWY6RDB7+fmf0Tvzg6N
 G6SBlxaBGnph7nO9H6HlnzC56iPnxlwLsk3cY5MckwnogN9GVwWk4k10mS6CMwrQI8YY1a6mMop
 yLl44MDOz7kN2qFeK+IjQp2lC1s48VV34NYbtMRZKQw/JZxViQ7c=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add protection on creation/deletion to avoid concurrency issues between
vkms_create() and vkms_destroy() racing via the configfs enabled attribute.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>

Fixes: edec45ca409ae0ee990ad7e7fa2537597642c6e2 ("drm/vkms: Protect configurations lists under RCU")
---
 drivers/gpu/drm/vkms/vkms_config.c   |   2 +
 drivers/gpu/drm/vkms/vkms_config.h   |   3 +
 drivers/gpu/drm/vkms/vkms_configfs.c |  26 ++++--
 drivers/gpu/drm/vkms/vkms_drv.c      |  33 +++++++-
 drivers/gpu/drm/vkms/vkms_drv.h      |  24 ++++++
 drivers/gpu/drm/vkms/vkms_output.c   | 156 ++++++++++++++++++-----------------
 6 files changed, 155 insertions(+), 89 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index 3b177331e94b..cf24a76e3e11 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -28,6 +28,7 @@ struct vkms_config *vkms_config_create(const char *dev_name)
 	INIT_LIST_HEAD(&config->encoders);
 	INIT_LIST_HEAD(&config->connectors);
 	mutex_init(&config->lock);
+	mutex_init(&config->dev_lock);
 
 	return config;
 }
@@ -132,6 +133,7 @@ void vkms_config_destroy(struct vkms_config *config)
 		vkms_config_destroy_connector(connector_cfg);
 
 	mutex_destroy(&config->lock);
+	mutex_destroy(&config->dev_lock);
 	kfree_const(config->dev_name);
 	kfree(config);
 }
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index 3a5ee1929525..170a6c22a255 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -22,6 +22,8 @@
  * @connectors: List of connectors configured for the device
  * @lock: Protects the whole configuration (lists and item fields) against
  *        concurrent access from the configfs, debugfs and DRM paths
+ * @dev_lock: Serializes vkms_create and vkms_destroy without locking the whole
+ *            configuration. Mandatory lock order: @dev_lock then @lock.
  * @dev: Used to store the current VKMS device. Only set when the device is instantiated.
  */
 struct vkms_config {
@@ -31,6 +33,7 @@ struct vkms_config {
 	struct list_head encoders;
 	struct list_head connectors;
 	struct mutex lock;
+	struct mutex dev_lock;
 	struct vkms_device *dev;
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index a7ddcfd4e86e..73b43acb3a5b 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -705,19 +705,27 @@ static ssize_t device_enabled_store(struct config_item *item, const char *page,
 	if (kstrtobool(page, &enabled))
 		return -EINVAL;
 
-	scoped_guard(mutex, &dev->config->lock) {
-		if (!dev->enabled && enabled) {
-			if (!vkms_config_is_valid(dev->config))
+	scoped_guard(mutex, &dev->config->dev_lock) {
+		scoped_guard(mutex, &dev->config->lock) {
+			if (dev->enabled == enabled)
+				return (ssize_t)count;
+
+			if (!dev->enabled && !vkms_config_is_valid(dev->config))
 				return -EINVAL;
 
-			ret = vkms_create(dev->config);
-			if (ret)
-				return ret;
-		} else if (dev->enabled && !enabled) {
-			vkms_destroy(dev->config);
+			dev->enabled = enabled;
 		}
 
-		dev->enabled = enabled;
+		if (enabled) {
+			ret = vkms_create_locked(dev->config);
+			if (ret) {
+				scoped_guard(mutex, &dev->config->lock)
+					dev->enabled = false;
+				return ret;
+			}
+		} else {
+			vkms_destroy_locked(dev->config);
+		}
 	}
 
 	return (ssize_t)count;
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef4ffa6..e73f390d9c2e 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -153,12 +153,13 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	return vkms_output_init(vkmsdev);
 }
 
-int vkms_create(struct vkms_config *config)
+static int __vkms_create(struct vkms_config *config)
 {
 	int ret;
 	struct faux_device *fdev;
 	struct vkms_device *vkms_device;
 	const char *dev_name;
+	size_t num_crtcs;
 
 	dev_name = vkms_config_get_device_name(config);
 	fdev = faux_device_create(dev_name, NULL, NULL);
@@ -192,8 +193,10 @@ int vkms_create(struct vkms_config *config)
 	if (ret)
 		goto out_devres;
 
-	ret = drm_vblank_init(&vkms_device->drm,
-			      vkms_config_get_num_crtcs(config));
+	scoped_guard(mutex, &config->lock)
+		num_crtcs = vkms_config_get_num_crtcs(vkms_device->config);
+
+	ret = drm_vblank_init(&vkms_device->drm, num_crtcs);
 	if (ret) {
 		DRM_ERROR("Failed to vblank\n");
 		goto out_devres;
@@ -217,6 +220,17 @@ int vkms_create(struct vkms_config *config)
 	return ret;
 }
 
+int vkms_create(struct vkms_config *config)
+{
+	scoped_guard(mutex, &config->dev_lock)
+		return __vkms_create(config);
+}
+
+int vkms_create_locked(struct vkms_config *config)
+{
+	return __vkms_create(config);
+}
+
 static int __init vkms_init(void)
 {
 	int ret;
@@ -245,7 +259,7 @@ static int __init vkms_init(void)
 	return 0;
 }
 
-void vkms_destroy(struct vkms_config *config)
+static void __vkms_destroy(struct vkms_config *config)
 {
 	struct faux_device *fdev;
 
@@ -264,6 +278,17 @@ void vkms_destroy(struct vkms_config *config)
 	config->dev = NULL;
 }
 
+void vkms_destroy(struct vkms_config *config)
+{
+	scoped_guard(mutex, &config->dev_lock)
+		__vkms_destroy(config);
+}
+
+void vkms_destroy_locked(struct vkms_config *config)
+{
+	__vkms_destroy(config);
+}
+
 static void __exit vkms_exit(void)
 {
 	vkms_configfs_unregister();
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 2df905159abd..a14266529526 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -294,6 +294,30 @@ int vkms_create(struct vkms_config *config);
  */
 void vkms_destroy(struct vkms_config *config);
 
+/**
+ * vkms_create_locked() - Create a device from a configuration, dev_lock held
+ * @config: Config used to configure the new device
+ *
+ * Same as vkms_create(), but the caller must hold @config->dev_lock for the
+ * whole duration of the call. This lets configfs attribute stores serialize
+ * their read of @config->dev against device creation, so they can never
+ * observe @dev->enabled == true while @config->dev is still NULL.
+ *
+ * Returns:
+ * 0 on success or an error.
+ */
+int vkms_create_locked(struct vkms_config *config);
+
+/**
+ * vkms_destroy_locked() - Destroy a device, dev_lock held
+ * @config: Config from which the device was created
+ *
+ * Same as vkms_destroy(), but the caller must hold @config->dev_lock for the
+ * whole duration of the call, so that configfs attribute stores holding
+ * @config->dev_lock cannot use a device that is being torn down.
+ */
+void vkms_destroy_locked(struct vkms_config *config);
+
 /**
  * vkms_crtc_init() - Initialize a CRTC for VKMS
  * @dev: DRM device associated with the VKMS buffer
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index 982c6cd5fcc7..13e13f563e42 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -9,6 +9,8 @@
 int vkms_output_init(struct vkms_device *vkmsdev)
 {
 	struct drm_device *dev = &vkmsdev->drm;
+	/* vkms_device::config is const, but the lock must be taken non-const */
+	struct vkms_config *config = (struct vkms_config *)vkmsdev->config;
 	struct vkms_config_plane *plane_cfg;
 	struct vkms_config_crtc *crtc_cfg;
 	struct vkms_config_encoder *encoder_cfg;
@@ -16,104 +18,106 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 	int ret;
 	int writeback;
 
-	if (!vkms_config_is_valid(vkmsdev->config))
-		return -EINVAL;
+	scoped_guard(mutex, &config->lock) {
+		if (!vkms_config_is_valid(vkmsdev->config))
+			return -EINVAL;
 
-	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
-		plane_cfg->plane = vkms_plane_init(vkmsdev, plane_cfg);
-		if (IS_ERR(plane_cfg->plane)) {
-			DRM_DEV_ERROR(dev->dev, "Failed to init vkms plane\n");
-			return PTR_ERR(plane_cfg->plane);
+		vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
+			plane_cfg->plane = vkms_plane_init(vkmsdev, plane_cfg);
+			if (IS_ERR(plane_cfg->plane)) {
+				DRM_DEV_ERROR(dev->dev, "Failed to init vkms plane\n");
+				return PTR_ERR(plane_cfg->plane);
+			}
 		}
-	}
 
-	vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
-		struct vkms_config_plane *primary, *cursor;
+		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
+			struct vkms_config_plane *primary, *cursor;
 
-		primary = vkms_config_crtc_primary_plane(vkmsdev->config, crtc_cfg);
-		cursor = vkms_config_crtc_cursor_plane(vkmsdev->config, crtc_cfg);
+			primary = vkms_config_crtc_primary_plane(vkmsdev->config, crtc_cfg);
+			cursor = vkms_config_crtc_cursor_plane(vkmsdev->config, crtc_cfg);
 
-		crtc_cfg->crtc = vkms_crtc_init(dev, &primary->plane->base,
-						cursor ? &cursor->plane->base : NULL);
-		if (IS_ERR(crtc_cfg->crtc)) {
-			DRM_ERROR("Failed to allocate CRTC\n");
-			return PTR_ERR(crtc_cfg->crtc);
-		}
+			crtc_cfg->crtc = vkms_crtc_init(dev, &primary->plane->base,
+							cursor ? &cursor->plane->base : NULL);
+			if (IS_ERR(crtc_cfg->crtc)) {
+				DRM_ERROR("Failed to allocate CRTC\n");
+				return PTR_ERR(crtc_cfg->crtc);
+			}
 
-		/* Initialize the writeback component */
-		if (vkms_config_crtc_get_writeback(crtc_cfg)) {
-			writeback = vkms_enable_writeback_connector(vkmsdev, crtc_cfg->crtc);
-			if (writeback)
-				DRM_ERROR("Failed to init writeback connector\n");
+			/* Initialize the writeback component */
+			if (vkms_config_crtc_get_writeback(crtc_cfg)) {
+				writeback = vkms_enable_writeback_connector(vkmsdev, crtc_cfg->crtc);
+				if (writeback)
+					DRM_ERROR("Failed to init writeback connector\n");
+			}
 		}
-	}
 
-	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
-		struct vkms_config_crtc *possible_crtc;
-		unsigned long idx = 0;
+		vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
+			struct vkms_config_crtc *possible_crtc;
+			unsigned long idx = 0;
 
-		vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
-			plane_cfg->plane->base.possible_crtcs |=
-				drm_crtc_mask(&possible_crtc->crtc->crtc);
+			vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
+				plane_cfg->plane->base.possible_crtcs |=
+					drm_crtc_mask(&possible_crtc->crtc->crtc);
+			}
 		}
-	}
 
-	vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg) {
-		struct vkms_config_crtc *possible_crtc;
-		unsigned long idx = 0;
+		vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg) {
+			struct vkms_config_crtc *possible_crtc;
+			unsigned long idx = 0;
 
-		encoder_cfg->encoder = drmm_kzalloc(dev, sizeof(*encoder_cfg->encoder), GFP_KERNEL);
-		if (!encoder_cfg->encoder) {
-			DRM_ERROR("Failed to allocate encoder\n");
-			return -ENOMEM;
-		}
-		ret = drmm_encoder_init(dev, encoder_cfg->encoder, NULL,
-					DRM_MODE_ENCODER_VIRTUAL, NULL);
-		if (ret) {
-			DRM_ERROR("Failed to init encoder\n");
-			return ret;
-		}
+			encoder_cfg->encoder = drmm_kzalloc(dev, sizeof(*encoder_cfg->encoder), GFP_KERNEL);
+			if (!encoder_cfg->encoder) {
+				DRM_ERROR("Failed to allocate encoder\n");
+				return -ENOMEM;
+			}
+			ret = drmm_encoder_init(dev, encoder_cfg->encoder, NULL,
+						DRM_MODE_ENCODER_VIRTUAL, NULL);
+			if (ret) {
+				DRM_ERROR("Failed to init encoder\n");
+				return ret;
+			}
 
-		encoder_cfg->encoder->possible_clones |=
-			drm_encoder_mask(encoder_cfg->encoder);
+			encoder_cfg->encoder->possible_clones |=
+				drm_encoder_mask(encoder_cfg->encoder);
 
-		vkms_config_encoder_for_each_possible_crtc(encoder_cfg, idx, possible_crtc) {
-			encoder_cfg->encoder->possible_crtcs |=
-				drm_crtc_mask(&possible_crtc->crtc->crtc);
+			vkms_config_encoder_for_each_possible_crtc(encoder_cfg, idx, possible_crtc) {
+				encoder_cfg->encoder->possible_crtcs |=
+					drm_crtc_mask(&possible_crtc->crtc->crtc);
 
-			if (vkms_config_crtc_get_writeback(possible_crtc)) {
-				struct drm_encoder *wb_encoder =
-					&possible_crtc->crtc->wb_encoder;
+				if (vkms_config_crtc_get_writeback(possible_crtc)) {
+					struct drm_encoder *wb_encoder =
+						&possible_crtc->crtc->wb_encoder;
 
-				encoder_cfg->encoder->possible_clones |=
-					drm_encoder_mask(wb_encoder);
-				wb_encoder->possible_clones |=
-					drm_encoder_mask(encoder_cfg->encoder);
+					encoder_cfg->encoder->possible_clones |=
+						drm_encoder_mask(wb_encoder);
+					wb_encoder->possible_clones |=
+						drm_encoder_mask(encoder_cfg->encoder);
+				}
 			}
 		}
-	}
 
-	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
-		struct vkms_config_encoder *possible_encoder;
-		unsigned long idx = 0;
+		vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
+			struct vkms_config_encoder *possible_encoder;
+			unsigned long idx = 0;
 
-		connector_cfg->connector = vkms_connector_init(vkmsdev);
-		if (IS_ERR(connector_cfg->connector)) {
-			DRM_ERROR("Failed to init connector\n");
-			return PTR_ERR(connector_cfg->connector);
-		}
+			connector_cfg->connector = vkms_connector_init(vkmsdev);
+			if (IS_ERR(connector_cfg->connector)) {
+				DRM_ERROR("Failed to init connector\n");
+				return PTR_ERR(connector_cfg->connector);
+			}
 
-		vkms_config_connector_for_each_possible_encoder(connector_cfg,
-								idx,
-								possible_encoder) {
-			ret = drm_connector_attach_encoder(&connector_cfg->connector->base,
-							   possible_encoder->encoder);
-			if (ret) {
-				DRM_ERROR("Failed to attach connector to encoder\n");
-				return ret;
+			vkms_config_connector_for_each_possible_encoder(connector_cfg,
+									idx,
+									possible_encoder) {
+				ret = drm_connector_attach_encoder(&connector_cfg->connector->base,
+								   possible_encoder->encoder);
+				if (ret) {
+					DRM_ERROR("Failed to attach connector to encoder\n");
+					return ret;
+				}
 			}
 		}
-	}
 
-	return drm_mode_config_create_initial_state(dev);
+		return drm_mode_config_create_initial_state(dev);
+	}
 }

-- 
2.56.0

