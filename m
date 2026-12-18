Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AE5606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KxHw/ItV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9A0F1139C5;
	Fri, 18 Dec 2026 18:33:12 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E7891139C5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:33:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E0CFA1A1B3C;
 Fri, 18 Dec 2026 18:33:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B42C06044E;
 Fri, 18 Dec 2026 18:33:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9383C103C1006; Fri, 18 Dec 2026 19:32:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618782; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=zLhkDvjc6HXIgR/7tUWI8YGNQTjTEkIu0YjtrYFc5kQ=;
 b=KxHw/ItVhj0JYT9QSsLWa3KwajK1n6D4/PT/qTc9dz9/SlqanJ8/pguN8MDf6lBREjr8b5
 eqRmd7pl5QpH/4QxeVzO6lENF6ASn4o8vTRpphCkEOxG8Bo1fibU66qPbt6utUHITRDR/u
 kUxlwesYYD1ALkKFkrhaxA4Kmu70rsw1yNTk9/UpKRgHVqAog1Hj3NyR/E+iBDWvrb9DI4
 6HgJMTlRT0xIFtEGruX7EJlUg/Dm7rLwEpj7moXrlPmClRi1g6r02Ek6YST6pfZvcTHLYg
 q1p3cJJQFdEfsPXDrnph8ofCiGxJOGQI3nAmBGkBLxDZ353DJaieyQ0mlviV9g==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:28 +0100
Subject: [PATCH v8 39/42] drm/vkms: Allow to hot-add connectors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=13983;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=vlGC1beB0r0hvIsnbQ60TmaJrVgoeB9gl9OhWWt2SlI=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs7wWr+ChvV8ZX+ljtTvGqG/MH/LYdo5o/Qo
 ARol8DmGgGJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLYNQ/7BUUOoHE8sHRoHnfwu2XRL2DXV+YCEAg
 hqf9PjIVDLbpqXfHtvBcZ6fJfdW9z3eTY/In0qFWEER7Z+vv8HWCJv21UmLpco+CwG4bf1BUW0M
 tFu1+hp7BLvAaLiylrON3faYyAEhKnnKsgIvSn4jPXC2JFg/Qn90vuk82YhJPR6z3QWjF2bxwgJ
 gTXU0hG5wb8ocwU/VthJEcy1xS2StvpSmMRH7BtGRLTy3bvI7VohXm2m/PCcSroHC0lXtTCBEmG
 0Nb3Sjcbz7tsMeNFsc3kkOPwU0cf2JlQ40FMJmhueEvms4m/iMZRGAzszCeLPtRH7UUjhVzPbOd
 UV9X2BWpNlDOVAVFJ3Nbx1SPPSqDwJP4RDOj4VwI3nlO+a1LoLi3rY4jBq1yqnyObeQRjJ3BROD
 f70weu5ZRk8Sr7zxXaOVJLf1RDpeI5MAum01tuubzgKFJ295ZNQKejjT7DS078lpZKu944UxK1I
 Wz1/FHKe8sXHjg+4ATL7MIDFaX8ll69DKuNyEGg8pvUjNmJmNFxyChIfwbnaCB3nVSuyexHW5Xz
 jYcUX8iP9LNpzEx6olOTXuGxZ518DMvJR4gBFmlATACBMYmhqUD6mUaN3reKEmqsNrMM3cmOYew
 uHyrzWnakLO649PSrBKjfVXpFsTWPpSt1+uZX7UjobrsIY5zS5cQ=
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

In order to allow creating dynamic connectors, add the required
infrastructure in vkms_connector.

A dynamic connector creates its own initial atomic state before being
registered. The hot-add and hot-remove paths are serialized with
mode_config.mutex, which drm_mode_getconnector() holds for the whole
duration of a probe, so probes never observe intermediate states.
Hot-remove only detaches the cfg->connector back-pointer, keeping the
configuration reference until the connector is destroyed, and
vkms_connector_dynamic_destroy() releases it. Attaching an encoder at
runtime (vkms_connector_hot_attach_encoder()) only updates the
connector's possible_encoders mask.

Co-developed-by: José Expósito <jose.exposito89@gmail.com>
Signed-off-by: José Expósito <jose.exposito89@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_configfs.c  |   5 ++
 drivers/gpu/drm/vkms/vkms_connector.c | 148 ++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/vkms/vkms_connector.h | 108 +++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_output.c    |  38 ++++++++-
 4 files changed, 292 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index 3fb3c9f350bb..1d55930a9f94 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -1352,6 +1352,11 @@ static void connector_possible_encoders_drop_link(struct config_item *src,
 	encoder = encoder_item_to_vkms_configfs_encoder(target);
 
 	scoped_guard(mutex, &connector->dev->config->lock) {
+		if (connector->dev->enabled && connector->config->dynamic &&
+		    connector->config->enabled && connector->config->connector)
+			vkms_connector_hot_detach_encoder(connector->config->connector,
+							  encoder->config->encoder);
+
 		vkms_config_connector_detach_encoder(connector->config,
 						     encoder->config);
 	}
diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index 1b006dae87f2..ccc76efd8047 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -15,6 +15,9 @@ static enum drm_connector_status vkms_connector_detect(struct drm_connector *con
 	struct vkms_config_connector *cfg;
 	enum drm_connector_status status;
 
+	if (drm_connector_is_unregistered(connector))
+		return connector_status_disconnected;
+
 	vkms_connector = drm_connector_to_vkms_connector(connector);
 
 	/*
@@ -147,12 +150,11 @@ static int __must_check vkms_connector_init(struct vkms_connector *connector,
 			vkmsdev->hdmi_colorspace_property :
 			vkmsdev->dp_colorspace_property;
 
-		ret = drm_connector_attach_colorspace_property(&connector->base);
-		if (ret) {
-			connector->base.colorspace_property = NULL;
-
-			return ret;
-		}
+			ret = drm_connector_attach_colorspace_property(&connector->base);
+			if (ret) {
+				connector->base.colorspace_property = NULL;
+				return ret;
+			}
 	}
 	drm_connector_attach_hdr_output_metadata_property(&connector->base);
 
@@ -198,9 +200,143 @@ struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
 	return connector;
 }
 
+static void vkms_connector_dynamic_destroy(struct drm_connector *connector)
+{
+	struct vkms_connector *vkms_connector = drm_connector_to_vkms_connector(connector);
+
+	/*
+	 * The colorspace property is shared between all connectors of the
+	 * device and owned by it (freed by drm_mode_config_cleanup()), so
+	 * only drop this connector's reference instead of destroying it.
+	 */
+	connector->colorspace_property = NULL;
+
+	drm_connector_cleanup(connector);
+
+	if (vkms_connector->cfg)
+		vkms_config_connector_put(vkms_connector->cfg);
+	kfree(vkms_connector);
+}
+
+static const struct drm_connector_funcs vkms_dynamic_connector_funcs = {
+	.fill_modes = drm_helper_probe_single_connector_modes,
+	.atomic_create_state = drm_atomic_helper_connector_create_state,
+	.atomic_duplicate_state = drm_atomic_helper_connector_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_connector_destroy_state,
+	.destroy = vkms_connector_dynamic_destroy,
+	.detect = vkms_connector_detect,
+};
+
 void vkms_trigger_connector_hotplug(struct vkms_device *vkmsdev)
 {
 	struct drm_device *dev = &vkmsdev->drm;
 
 	drm_kms_helper_hotplug_event(dev);
 }
+
+struct vkms_connector *vkms_connector_hot_add(struct vkms_device *vkmsdev,
+					      struct vkms_config_connector *connector_cfg,
+					      struct vkms_config_encoder **encoder_cfgs,
+					      unsigned int num_encoders)
+{
+	struct vkms_connector *connector = NULL;
+	struct drm_connector_state *conn_state;
+	unsigned int i;
+	int ret;
+
+	connector = kzalloc_obj(*connector, GFP_KERNEL);
+	if (!connector)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drm_connector_dynamic_init(&vkmsdev->drm,
+					 &connector->base,
+					 &vkms_dynamic_connector_funcs,
+					 connector_cfg->type,
+					 NULL);
+	if (ret) {
+		kfree(connector);
+		return ERR_PTR(ret);
+	}
+
+	drm_connector_helper_add(&connector->base, &vkms_conn_helper_funcs);
+
+	ret = 0;
+	scoped_guard(mutex, &vkmsdev->drm.mode_config.mutex) {
+		for (i = 0; i < num_encoders; i++) {
+			ret = drm_connector_attach_encoder(&connector->base,
+							   encoder_cfgs[i]->encoder);
+			if (ret)
+				break;
+		}
+	}
+	if (ret) {
+		drm_connector_put(&connector->base);
+		return ERR_PTR(ret);
+	}
+
+	conn_state = drm_atomic_helper_connector_create_state(&connector->base);
+	if (IS_ERR(conn_state)) {
+		drm_connector_put(&connector->base);
+		return ERR_CAST(conn_state);
+	}
+	connector->base.state = conn_state;
+
+	ret = vkms_connector_init(connector, connector_cfg);
+	if (ret) {
+		drm_connector_put(&connector->base);
+		return ERR_PTR(ret);
+	}
+
+	/*
+	 * Attach the configuration before registration and serialize the
+	 * registration with in-flight probes: drm_mode_getconnector() holds
+	 * dev->mode_config.mutex for the whole duration of the probe and the
+	 * detect()/get_modes() callbacks read connector->cfg. Registering
+	 * under the same mutex prevents a probe from observing the new
+	 * connector before it is fully set up.
+	 */
+	vkms_config_connector_get(connector_cfg);
+	connector->cfg = connector_cfg;
+
+	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
+		ret = drm_connector_dynamic_register(&connector->base);
+
+	if (ret) {
+		drm_connector_put(&connector->base);
+		return ERR_PTR(ret);
+	}
+
+	return connector;
+}
+
+void vkms_connector_hot_remove(struct vkms_connector *connector)
+{
+	drm_connector_unregister(&connector->base);
+
+	scoped_guard(mutex, &connector->base.dev->mode_config.mutex) {
+		if (connector->cfg) {
+			scoped_guard(mutex, &connector->cfg->config->lock)
+				connector->cfg->connector = NULL;
+		}
+	}
+
+	drm_connector_put(&connector->base);
+}
+
+int vkms_connector_hot_attach_encoder(struct vkms_connector *connector,
+				      struct drm_encoder *encoder)
+{
+	scoped_guard(mutex, &connector->base.dev->mode_config.mutex) {
+		if (connector->base.encoder)
+			return -EBUSY;
+
+		return drm_connector_attach_encoder(&connector->base, encoder);
+	}
+}
+
+int vkms_connector_hot_detach_encoder(struct vkms_connector *connector,
+				      struct drm_encoder *encoder)
+{
+	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
+		return drm_connector_detach_encoder(&connector->base, encoder);
+}
diff --git a/drivers/gpu/drm/vkms/vkms_connector.h b/drivers/gpu/drm/vkms/vkms_connector.h
index 61a8dd55d7f7..4c09574faacf 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.h
+++ b/drivers/gpu/drm/vkms/vkms_connector.h
@@ -3,6 +3,9 @@
 #ifndef _VKMS_CONNECTOR_H_
 #define _VKMS_CONNECTOR_H_
 
+#include <linux/err.h>
+#include <linux/slab.h>
+
 #include "vkms_drv.h"
 #include "vkms_config.h"
 
@@ -39,4 +42,109 @@ struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
  */
 void vkms_trigger_connector_hotplug(struct vkms_device *vkmsdev);
 
+/**
+ * vkms_connector_snapshot_possible_encoders() - Snapshot the possible encoders of a connector
+ * @connector_cfg: Connector's configuration
+ * @num_encoders: Output parameter for the number of entries in the snapshot
+ *
+ * The possible_encoders xarray of @connector_cfg is mutated (xa_alloc/xa_erase)
+ * by the configfs link callbacks under the config lock, so it must not be
+ * walked without holding that lock. This helper copies the encoder pointers
+ * into a freshly allocated array; the caller must hold the config lock and
+ * must kfree() the returned array.
+ *
+ * Returns:
+ * A kcalloc'ed array of @num_encoders encoder configs, or an ERR_PTR on
+ * failure.
+ */
+static inline struct vkms_config_encoder **
+vkms_connector_snapshot_possible_encoders(struct vkms_config_connector *connector_cfg,
+					   unsigned int *num_encoders)
+{
+	struct vkms_config_encoder *encoder_cfg;
+	struct vkms_config_encoder **snapshot;
+	unsigned long idx = 0;
+	unsigned int n = 0;
+
+	vkms_config_connector_for_each_possible_encoder(connector_cfg, idx, encoder_cfg)
+		n++;
+
+	snapshot = kcalloc(n, sizeof(*snapshot), GFP_KERNEL);
+	if (!snapshot)
+		return ERR_PTR(-ENOMEM);
+
+	n = 0;
+	vkms_config_connector_for_each_possible_encoder(connector_cfg, idx, encoder_cfg)
+		snapshot[n++] = encoder_cfg;
+
+	*num_encoders = n;
+	return snapshot;
+}
+
+/**
+ * vkms_connector_hot_add() - Create a connector after the device is created
+ * @vkmsdev: Device to hot-add the connector to
+ * @connector_cfg: Connector's configuration
+ * @encoder_cfgs: Snapshot of the connector's possible encoders, taken under
+ *		    the config lock with vkms_connector_snapshot_possible_encoders()
+ * @num_encoders: Number of entries in @encoder_cfgs
+ *
+ * The caller must hold dev_lock (to pin the device and the configuration
+ * against destruction) but not the config lock; this function takes
+ * mode_config.mutex itself around the drm_connector_attach_encoder() calls
+ * and the registration. vkms_output_init() calls this at device creation
+ * time with the config lock held, which is safe: the device is not
+ * registered yet, so no modeset can be in flight and dev_lock serializes
+ * configfs against this path.
+ *
+ * Returns:
+ * A pointer to the newly created connector or a PTR_ERR on failure.
+ */
+struct vkms_connector *vkms_connector_hot_add(struct vkms_device *vkmsdev,
+					      struct vkms_config_connector *connector_cfg,
+					      struct vkms_config_encoder **encoder_cfgs,
+					      unsigned int num_encoders);
+
+/**
+ * vkms_connector_hot_remove() - Remove a connector after a device is created
+ * @connector: The connector to hot-remove
+ */
+void vkms_connector_hot_remove(struct vkms_connector *connector);
+
+/**
+ * vkms_connector_hot_attach_encoder() - Attach a connector to a encoder after
+ * the device is created.
+ * @connector: Connector to attach to @encoder
+ * @encoder: Target encoder
+ *
+ * Takes mode_config.mutex internally so that connector->encoder and
+ * possible_encoders are accessed under the same lock as the atomic path.
+ * The caller must hold dev_lock (to pin the connector against hot-remove)
+ * and must not hold the vkms config lock (lock order: dev_lock ->
+ * mode_config.mutex -> config->lock).
+ *
+ * Returns:
+ * 0 on success, -EBUSY if a modeset currently owns the connector, or another
+ * error on failure.
+ */
+int vkms_connector_hot_attach_encoder(struct vkms_connector *connector,
+				      struct drm_encoder *encoder);
+
+/**
+ * vkms_connector_hot_detach_encoder() - Detach an encoder from a connector
+ * after the device is created.
+ * @connector: Connector to detach from @encoder
+ * @encoder: Target encoder
+ *
+ * Takes mode_config.mutex internally so that connector->encoder and
+ * possible_encoders are accessed under the same lock as the atomic path.
+ * The caller must hold dev_lock (to pin the connector against hot-remove)
+ * and must not hold the vkms config lock (lock order: dev_lock ->
+ * mode_config.mutex -> config->lock).
+ *
+ * Returns: 0 on success, negative errno on failure.
+ */
+int vkms_connector_hot_detach_encoder(struct vkms_connector *connector,
+				      struct drm_encoder *encoder);
+
 #endif /* _VKMS_CONNECTOR_H_ */
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index 11c3d8f6103c..bd490ff81eab 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -118,6 +118,42 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 			}
 		}
 
-		return drm_mode_config_create_initial_state(dev);
+		ret = drm_mode_config_create_initial_state(dev);
+		if (ret)
+			return ret;
+
+		vkms_config_for_each_connector_dynamic(vkmsdev->config, connector_cfg) {
+			if (connector_cfg->enabled) {
+				struct vkms_connector *conn;
+				struct vkms_config_encoder **encoder_cfgs;
+				unsigned int num_encoders;
+
+				/*
+				 * config->lock is held here: snapshot the possible
+				 * encoders so that vkms_connector_hot_add() does
+				 * not walk the possible_encoders xarray without
+				 * the lock.
+				 */
+				encoder_cfgs = vkms_connector_snapshot_possible_encoders(connector_cfg,
+										  &num_encoders);
+				if (IS_ERR(encoder_cfgs)) {
+					DRM_ERROR("Failed to snapshot connector encoders\n");
+					return PTR_ERR(encoder_cfgs);
+				}
+
+				conn = vkms_connector_hot_add(vkmsdev, connector_cfg,
+							      encoder_cfgs, num_encoders);
+				kfree(encoder_cfgs);
+
+				if (IS_ERR(conn)) {
+					DRM_ERROR("Failed to init connector\n");
+					return PTR_ERR(conn);
+				}
+
+				connector_cfg->connector = conn;
+			}
+		}
 	}
+
+	return 0;
 }

-- 
2.56.0

