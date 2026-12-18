Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEF7606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MjFqqnr2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99E86113989;
	Fri, 18 Dec 2026 18:28:41 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E397D113989
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B31721A1B3B;
 Fri, 18 Dec 2026 18:28:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 860876044E;
 Fri, 18 Dec 2026 18:28:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A0497103C1006; Fri, 18 Dec 2026 19:28:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618510; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=QKSvNCqZsbf8+f9cycPjR0uA86nyDx171VMYqvhU/tI=;
 b=MjFqqnr268UKh2JmHzu/PAS+O6wkHsqikUiSeNeRQbNWYVl/uiLjnZOfUEO/1Pzyp7ZH5U
 C1L9x35hpibmrkCIK6AejMJuDaXKk/X03DYGfdTsIyAVbEGiDBqoJacdl9gPefFCpnolUq
 GlEUN/KrWglg4ympowG9jI+2dtlo2pEjiQ1W4r9DovTTWQ4RXrf9g5uydEWQbfDEBg1ihN
 6rjSEztC3oJmCExM92WExJDC/eV26llTr2ONRFO7cy3Jzse0zFf5+ph/uBWbCC65+HpfUv
 pX9dRntY8Bga8Z8UfbaFUwRSXtrP2VRRF0i+bC/YFZwsS3ZzdP1IyAyVMg03YQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:50 +0100
Subject: [PATCH v8 01/42] drm/vkms: Move lock to vkms_config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11473;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=Xaq18r61ZcwOW0eNvTHokCRlWv4FCYsAUU9sD6PKLa4=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs1CM10gJ/Z++vdEKZtKefAJGFLNIfT7iiWb
 h2gejZ5R7KJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLETg//VBcAdk4U/GMrpIzlHzug3o6Ho25rr4s
 M9k3oEWzaim53aoFfnQ7pRSJI/aaAC3YK18/J6p5Zqlw0ghsyEqDKf7XTQgWiq+fn6Gw0sPzUUz
 2V6+To43jhnpalOqOfKQJJCxqIuF7BuAY9v69aUMaB64R16yKpDeySohxO+xM1SscnZ3MvY+MHC
 eYrYBWkF3juB02WGC1leu+exuZBM/U03ULjnzu3bW9NY6dnQKKMX4gS9aaEQmFpqfMXphVaNSVv
 gozRpqn5O7FHbWnKWIyhlEX/4/HDjsJcVoClW4v5czai9YDRgAQ67Ie9H8Aug77Xf8N87rBx8Eb
 3GolLKaI4skR9X+MEwfPF7E5wdgIxv4h9dTYHgIFnCWX1uSuUaH9aiWYw8Szx9UpszY98WITHni
 oqYbj+0kQgUGrjpaMBMBVC21gINJ9sDSi+GK3ct1jwNqy0ff8mpd0xJ2oe+0qprTlT+LaPRHLk0
 3MZU5qnhKjvHFe0GpGDTzLqa2FZUGrzrCOT8nIqTCF3t53rBSjPj5VWAC/4xepBqyT4yoG20FeC
 SRPb/ClSXyHyp4fQaqSo5RqVKh8I+B6/aNlVG/1LHzTCtvGrVuq/y456ZNTrRyVhfUj3MHhmhHC
 aJ9H3/KDEMKE6gIFxo/TlFEHVZfej2lQU4tQLgZcwjgmv8qAlxYA=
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

Have all users of the configuration share the same protection, to avoid
concurrency issues between the configfs store/rmdir callbacks and the
debugfs config dump readers as well as the DRM device paths.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_config.c   |  2 ++
 drivers/gpu/drm/vkms/vkms_config.h   |  4 +++
 drivers/gpu/drm/vkms/vkms_configfs.c | 54 +++++++++++++++++-------------------
 3 files changed, 31 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index 76e74e351ad5..3b177331e94b 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -27,6 +27,7 @@ struct vkms_config *vkms_config_create(const char *dev_name)
 	INIT_LIST_HEAD(&config->crtcs);
 	INIT_LIST_HEAD(&config->encoders);
 	INIT_LIST_HEAD(&config->connectors);
+	mutex_init(&config->lock);
 
 	return config;
 }
@@ -130,6 +131,7 @@ void vkms_config_destroy(struct vkms_config *config)
 	list_for_each_entry_safe(connector_cfg, connector_tmp, &config->connectors, link)
 		vkms_config_destroy_connector(connector_cfg);
 
+	mutex_destroy(&config->lock);
 	kfree_const(config->dev_name);
 	kfree(config);
 }
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index a227477d6192..3a5ee1929525 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -4,6 +4,7 @@
 #define _VKMS_CONFIG_H_
 
 #include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 #include <linux/xarray.h>
 
@@ -19,6 +20,8 @@
  * @crtcs: List of CRTCs configured for the device
  * @encoders: List of encoders configured for the device
  * @connectors: List of connectors configured for the device
+ * @lock: Protects the whole configuration (lists and item fields) against
+ *        concurrent access from the configfs, debugfs and DRM paths
  * @dev: Used to store the current VKMS device. Only set when the device is instantiated.
  */
 struct vkms_config {
@@ -27,6 +30,7 @@ struct vkms_config {
 	struct list_head crtcs;
 	struct list_head encoders;
 	struct list_head connectors;
+	struct mutex lock;
 	struct vkms_device *dev;
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index 91e0a96fc9ef..a7ddcfd4e86e 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -21,10 +21,9 @@ static bool is_configfs_registered;
  * @crtcs_group: Default subgroup of @group at "/config/vkms/crtcs"
  * @encoders_group: Default subgroup of @group at "/config/vkms/encoders"
  * @connectors_group: Default subgroup of @group at "/config/vkms/connectors"
- * @lock: Lock used to project concurrent access to the configuration attributes
- * @config: Protected by @lock. Configuration of the VKMS device
- * @enabled: Protected by @lock. The device is created or destroyed when this
- * option changes
+ * @config: Configuration of the VKMS device. Its @lock field protects it
+ * against concurrent access
+ * @enabled: The device is created or destroyed when this option changes
  */
 struct vkms_configfs_device {
 	struct config_group group;
@@ -33,7 +32,6 @@ struct vkms_configfs_device {
 	struct config_group encoders_group;
 	struct config_group connectors_group;
 
-	struct mutex lock;
 	struct vkms_config *config;
 	bool enabled;
 };
@@ -141,7 +139,7 @@ static ssize_t crtc_writeback_show(struct config_item *item, char *page)
 
 	crtc = crtc_item_to_vkms_configfs_crtc(item);
 
-	scoped_guard(mutex, &crtc->dev->lock)
+	scoped_guard(mutex, &crtc->dev->config->lock)
 		writeback = vkms_config_crtc_get_writeback(crtc->config);
 
 	return sprintf(page, "%d\n", writeback);
@@ -158,7 +156,7 @@ static ssize_t crtc_writeback_store(struct config_item *item, const char *page,
 	if (kstrtobool(page, &writeback))
 		return -EINVAL;
 
-	scoped_guard(mutex, &crtc->dev->lock) {
+	scoped_guard(mutex, &crtc->dev->config->lock) {
 		if (crtc->dev->enabled)
 			return -EBUSY;
 
@@ -181,7 +179,7 @@ static void crtc_release(struct config_item *item)
 	struct mutex *lock;
 
 	crtc = crtc_item_to_vkms_configfs_crtc(item);
-	lock = &crtc->dev->lock;
+	lock = &crtc->dev->config->lock;
 
 	scoped_guard(mutex, lock) {
 		vkms_config_destroy_crtc(crtc->dev->config, crtc->config);
@@ -208,7 +206,7 @@ static struct config_group *make_crtc_group(struct config_group *group,
 
 	dev = child_group_to_vkms_configfs_device(group);
 
-	scoped_guard(mutex, &dev->lock) {
+	scoped_guard(mutex, &dev->config->lock) {
 		if (dev->enabled)
 			return ERR_PTR(-EBUSY);
 
@@ -253,7 +251,7 @@ static int plane_possible_crtcs_allow_link(struct config_item *src,
 	plane = plane_possible_crtcs_item_to_vkms_configfs_plane(src);
 	crtc = crtc_item_to_vkms_configfs_crtc(target);
 
-	scoped_guard(mutex, &plane->dev->lock) {
+	scoped_guard(mutex, &plane->dev->config->lock) {
 		if (plane->dev->enabled)
 			return -EBUSY;
 
@@ -272,7 +270,7 @@ static void plane_possible_crtcs_drop_link(struct config_item *src,
 	plane = plane_possible_crtcs_item_to_vkms_configfs_plane(src);
 	crtc = crtc_item_to_vkms_configfs_crtc(target);
 
-	scoped_guard(mutex, &plane->dev->lock)
+	scoped_guard(mutex, &plane->dev->config->lock)
 		vkms_config_plane_detach_crtc(plane->config, crtc->config);
 }
 
@@ -293,7 +291,7 @@ static ssize_t plane_type_show(struct config_item *item, char *page)
 
 	plane = plane_item_to_vkms_configfs_plane(item);
 
-	scoped_guard(mutex, &plane->dev->lock)
+	scoped_guard(mutex, &plane->dev->config->lock)
 		type = vkms_config_plane_get_type(plane->config);
 
 	return sprintf(page, "%u\n", type);
@@ -314,7 +312,7 @@ static ssize_t plane_type_store(struct config_item *item, const char *page,
 	    type != DRM_PLANE_TYPE_CURSOR)
 		return -EINVAL;
 
-	scoped_guard(mutex, &plane->dev->lock) {
+	scoped_guard(mutex, &plane->dev->config->lock) {
 		if (plane->dev->enabled)
 			return -EBUSY;
 
@@ -335,7 +333,7 @@ static void plane_release(struct config_item *item)
 {
 	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
 
-	scoped_guard(mutex, &plane->dev->lock) {
+	scoped_guard(mutex, &plane->dev->config->lock) {
 		vkms_config_destroy_plane(plane->config);
 		kfree(plane);
 	}
@@ -360,7 +358,7 @@ static struct config_group *make_plane_group(struct config_group *group,
 
 	dev = child_group_to_vkms_configfs_device(group);
 
-	scoped_guard(mutex, &dev->lock) {
+	scoped_guard(mutex, &dev->config->lock) {
 		if (dev->enabled)
 			return ERR_PTR(-EBUSY);
 
@@ -411,7 +409,7 @@ static int encoder_possible_crtcs_allow_link(struct config_item *src,
 	encoder = encoder_possible_crtcs_item_to_vkms_configfs_encoder(src);
 	crtc = crtc_item_to_vkms_configfs_crtc(target);
 
-	scoped_guard(mutex, &encoder->dev->lock) {
+	scoped_guard(mutex, &encoder->dev->config->lock) {
 		if (encoder->dev->enabled)
 			return -EBUSY;
 
@@ -430,7 +428,7 @@ static void encoder_possible_crtcs_drop_link(struct config_item *src,
 	encoder = encoder_possible_crtcs_item_to_vkms_configfs_encoder(src);
 	crtc = crtc_item_to_vkms_configfs_crtc(target);
 
-	scoped_guard(mutex, &encoder->dev->lock)
+	scoped_guard(mutex, &encoder->dev->config->lock)
 		vkms_config_encoder_detach_crtc(encoder->config, crtc->config);
 }
 
@@ -450,7 +448,7 @@ static void encoder_release(struct config_item *item)
 	struct mutex *lock;
 
 	encoder = encoder_item_to_vkms_configfs_encoder(item);
-	lock = &encoder->dev->lock;
+	lock = &encoder->dev->config->lock;
 
 	scoped_guard(mutex, lock) {
 		vkms_config_destroy_encoder(encoder->dev->config, encoder->config);
@@ -476,7 +474,7 @@ static struct config_group *make_encoder_group(struct config_group *group,
 
 	dev = child_group_to_vkms_configfs_device(group);
 
-	scoped_guard(mutex, &dev->lock) {
+	scoped_guard(mutex, &dev->config->lock) {
 		if (dev->enabled)
 			return ERR_PTR(-EBUSY);
 
@@ -522,7 +520,7 @@ static ssize_t connector_status_show(struct config_item *item, char *page)
 
 	connector = connector_item_to_vkms_configfs_connector(item);
 
-	scoped_guard(mutex, &connector->dev->lock)
+	scoped_guard(mutex, &connector->dev->config->lock)
 		status = vkms_config_connector_get_status(connector->config);
 
 	return sprintf(page, "%u\n", status);
@@ -544,7 +542,7 @@ static ssize_t connector_status_store(struct config_item *item,
 	    status != connector_status_unknown)
 		return -EINVAL;
 
-	scoped_guard(mutex, &connector->dev->lock) {
+	scoped_guard(mutex, &connector->dev->config->lock) {
 		vkms_config_connector_set_status(connector->config, status);
 
 		if (connector->dev->enabled)
@@ -567,7 +565,7 @@ static void connector_release(struct config_item *item)
 	struct mutex *lock;
 
 	connector = connector_item_to_vkms_configfs_connector(item);
-	lock = &connector->dev->lock;
+	lock = &connector->dev->config->lock;
 
 	scoped_guard(mutex, lock) {
 		vkms_config_destroy_connector(connector->config);
@@ -598,7 +596,7 @@ static int connector_possible_encoders_allow_link(struct config_item *src,
 	connector = connector_possible_encoders_item_to_vkms_configfs_connector(src);
 	encoder = encoder_item_to_vkms_configfs_encoder(target);
 
-	scoped_guard(mutex, &connector->dev->lock) {
+	scoped_guard(mutex, &connector->dev->config->lock) {
 		if (connector->dev->enabled)
 			return -EBUSY;
 
@@ -618,7 +616,7 @@ static void connector_possible_encoders_drop_link(struct config_item *src,
 	connector = connector_possible_encoders_item_to_vkms_configfs_connector(src);
 	encoder = encoder_item_to_vkms_configfs_encoder(target);
 
-	scoped_guard(mutex, &connector->dev->lock) {
+	scoped_guard(mutex, &connector->dev->config->lock) {
 		vkms_config_connector_detach_encoder(connector->config,
 						     encoder->config);
 	}
@@ -643,7 +641,7 @@ static struct config_group *make_connector_group(struct config_group *group,
 
 	dev = child_group_to_vkms_configfs_device(group);
 
-	scoped_guard(mutex, &dev->lock) {
+	scoped_guard(mutex, &dev->config->lock) {
 		if (dev->enabled)
 			return ERR_PTR(-EBUSY);
 
@@ -689,7 +687,7 @@ static ssize_t device_enabled_show(struct config_item *item, char *page)
 
 	dev = device_item_to_vkms_configfs_device(item);
 
-	scoped_guard(mutex, &dev->lock)
+	scoped_guard(mutex, &dev->config->lock)
 		enabled = dev->enabled;
 
 	return sprintf(page, "%d\n", enabled);
@@ -707,7 +705,7 @@ static ssize_t device_enabled_store(struct config_item *item, const char *page,
 	if (kstrtobool(page, &enabled))
 		return -EINVAL;
 
-	scoped_guard(mutex, &dev->lock) {
+	scoped_guard(mutex, &dev->config->lock) {
 		if (!dev->enabled && enabled) {
 			if (!vkms_config_is_valid(dev->config))
 				return -EINVAL;
@@ -741,7 +739,6 @@ static void device_release(struct config_item *item)
 	if (dev->enabled)
 		vkms_destroy(dev->config);
 
-	mutex_destroy(&dev->lock);
 	vkms_config_destroy(dev->config);
 	kfree(dev);
 }
@@ -777,7 +774,6 @@ static struct config_group *make_device_group(struct config_group *group,
 	}
 
 	config_group_init_type_name(&dev->group, name, &device_item_type);
-	mutex_init(&dev->lock);
 
 	config_group_init_type_name(&dev->planes_group, "planes",
 				    &plane_group_type);

-- 
2.56.0

