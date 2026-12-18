Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A56606A338
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UCYwiWaf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAEFF1139C3;
	Fri, 18 Dec 2026 18:32:43 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A1FC1139C3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:32:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 22B1AC0A2A6;
 Fri, 18 Dec 2026 18:32:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 073236044E;
 Fri, 18 Dec 2026 18:32:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 18FD7103C1ACF; Fri, 18 Dec 2026 19:32:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618754; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=ABpP77a/lMucp/ttL/AhLa+SUbRu7sayGaaBU2ULpsQ=;
 b=UCYwiWafz2JZrGXe+WSpJBndWTWwOoDyDhSvqGpGq/7FF8C5n4xH+XGQuOAoXizFhhGOER
 DHhmjdSV6qsnAtlKS5SyadOqo4DsH2b/WjUcDfvKf7Xsq/OcMRQwAwipLi+qQ+7btjrphz
 AQY9mAeUMVFFtcc1dWbPvkMfoMyeo+gq8LauDlfBkLCmkrzmbNtsQIL6TexXJbBi4IcU6E
 9iQ/sGXAMZjEbTgZ9SOVI1HCEzZX12VHOCaMMTO/NTSjsYWqtNfOieYpZQKO2amPKZvYlJ
 Wwgm2QzE/7FSgMNji/zJC5pHTHQGT5oxQqiLB0X1fFueqwT+d1hm58HoEAzaNQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:24 +0100
Subject: [PATCH v8 35/42] drm/vkms: Introduce config for connector EDID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12960;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=WjYlYtNQT/NtGEq9Z6u/AoRwSAwU+AZaf7fWN4wo83w=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs6yl2lNGY7VF6CwoxhCqYu8N3BqvMzewhcZ
 J5q5f58DRCJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOImuxAAzB2aPaGMnMgGaW5OzHeKFl8bh0fl2Ze
 cnMC7WJ7LT+q8gNDKW0ev4BDR0CwprNoQG4auM50glTHV+VA+PIi6xPR77pkd7I36vLDDDymez9
 aXLFCoBulpJX66ZQ/KZ498OTz2fB0+ByxLQoKgHD4w9EXNSKdu2XTsD2g5If5P9Jb6HvyZ2sKp+
 4g73pp1ir5D140NzOm80bx9UKuZnpy/ujo3BXeezTlOG6WboxNbmfC1tvbX7l6y/bWlPx+RONzm
 cszhBs+lL1jYIh3WHOYLltOYW7nTGmIlQfa1Pghb68Qo64821yNwunLn5C/exgBzKJLRNwZwNWx
 /9GWAgbkF1+c21yly2w+QQfmMhntHI+sFVR7enQA4TpanMq1GhWiqkvTHzkWsqo3nFXML5YcDUN
 soZU0VSQIPInxZNsIx6fYrD8KHfESG1+AMJ9xuOeBVQ7v3dPTz9DypzD2Kp7J86z1vryq/6NE8g
 rSDbRUDJqioXtfz8YeFB3ABXBzADNUnNGwIclthqUXawaVjgP2QVJaf8hV47I4cBUG9cepusrm1
 m8urg3WpxBgGT241N4wJcWjfLbbUMB8mF6w5cj+xp5BP3Lv2phMecoVx6dUGKeC4SookY9Jjkw4
 CQTPGwXF2Fxph1C7mGcL2NtJwO0YlG4UMMaJUD8S7wD8xfnmDyIc=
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

Allows configuration of EDID for each connector.

get_modes() uses the connector back-pointer (with an explicit
reference) instead of walking the whole configuration list.

Store the EDID in a dedicated vkms_config_edid structure holding the
data, its length and an rcu_head, so that the data and its length are
always read coherently. Writers publish the new structure with
rcu_assign_pointer() and free the previous one after a grace period
with call_rcu(); vkms_config_connector_get_edid() returns the data with
rcu_dereference(), so readers must hold rcu_read_lock() while using the
returned pointer. Take it around the mode probe in vkms_conn_get_modes()
and around the debugfs configuration output.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/tests/vkms_config_test.c |  2 +
 drivers/gpu/drm/vkms/vkms_config.c            | 74 +++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_config.h            | 94 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_connector.c         | 61 +++++++++++++++--
 4 files changed, 227 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
index d28f3a2d9d2d..c41bf65fe653 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
@@ -241,6 +241,8 @@ static void vkms_config_test_default_config(struct kunit *test)
 			KUNIT_EXPECT_EQ(test,
 					vkms_config_connector_get_supported_colorspaces(connector_cfg),
 					0);
+			KUNIT_EXPECT_EQ(test, vkms_config_connector_get_edid_enabled(connector_cfg),
+					false);
 		}
 	}
 
diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index 67e0792c2178..753c7179a1a5 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -623,6 +623,7 @@ static int vkms_config_show(struct seq_file *m, void *data)
 	struct drm_device *dev = entry->dev;
 	struct vkms_device *vkmsdev = drm_device_to_vkms_device(dev);
 	const char *dev_name;
+	struct vkms_config_edid *edid;
 	struct vkms_config_plane *plane_cfg;
 	struct vkms_config_crtc *crtc_cfg;
 	struct vkms_config_encoder *encoder_cfg;
@@ -690,6 +691,12 @@ static int vkms_config_show(struct seq_file *m, void *data)
 			show_bitfield(m, vkms_config_connector_get_supported_colorspaces(connector_cfg),
 				      drm_get_colorspace_name);
 			seq_puts(m, "\n");
+			edid = vkms_config_connector_get_edid(connector_cfg);
+			seq_printf(m, "\tEDID=%s (len=%d)\n",
+				   str_enabled_disabled(vkms_config_connector_get_edid_enabled(connector_cfg)),
+				   edid ? (int)edid->edid_len : 0
+			);
+			vkms_config_edid_put(edid);
 		}
 	}
 
@@ -1060,6 +1067,24 @@ struct vkms_config_connector *vkms_config_create_connector(struct vkms_config *c
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_create_connector);
 
+void vkms_config_edid_release(struct kref *refcount)
+{
+	struct vkms_config_edid *edid =
+		container_of(refcount, struct vkms_config_edid, refcount);
+
+	kfree(edid->edid);
+	kfree(edid);
+}
+EXPORT_SYMBOL_IF_KUNIT(vkms_config_edid_release);
+
+/* Drop the pointer-slot reference once all RCU readers are done */
+static void vkms_config_edid_rcu_cb(struct rcu_head *head)
+{
+	struct vkms_config_edid *edid = container_of(head, struct vkms_config_edid, rcu);
+
+	vkms_config_edid_put(edid);
+}
+
 static void vkms_config_connector_release(struct kref *ref)
 {
 	struct vkms_config_connector *connector_cfg =
@@ -1068,6 +1093,8 @@ static void vkms_config_connector_release(struct kref *ref)
 	if (!connector_cfg->unlinked)
 		list_del_init(&connector_cfg->link);
 	vkms_config_put(connector_cfg->config);
+	if (connector_cfg->edid)
+		call_rcu(&rcu_dereference_protected(connector_cfg->edid, true)->rcu, vkms_config_edid_rcu_cb);
 	kfree_rcu(connector_cfg, rcu);
 }
 
@@ -1105,6 +1132,53 @@ void vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_set_type);
 
+/**
+ * vkms_config_connector_set_edid() - Set the EDID data for a connector
+ * @connector_cfg: Connector configuration to modify
+ * @edid: Pointer to the EDID data buffer
+ * @len: Length of the EDID data
+ *
+ * If @len is 0, the EDID data will be cleared and @edid ignored.
+ *
+ * The old EDID reference is dropped after an RCU grace period and the
+ * blob is freed once its last reader is done.
+ *
+ * Returns: 0 in case of success, -ENOMEM if the memory allocation
+ * failed. On failure the existing EDID data is preserved.
+ */
+int vkms_config_connector_set_edid(struct vkms_config_connector *connector_cfg,
+				   const u8 *edid, unsigned int len)
+{
+	struct vkms_config_edid *old, *new;
+
+	if (!len) {
+		old = rcu_dereference_protected(connector_cfg->edid, true);
+		rcu_assign_pointer(connector_cfg->edid, NULL);
+		if (old)
+			call_rcu(&old->rcu, vkms_config_edid_rcu_cb);
+		return 0;
+	}
+
+	new = kmalloc(sizeof(*new), GFP_KERNEL);
+	if (!new)
+		return -ENOMEM;
+
+	new->edid = kmemdup(edid, len, GFP_KERNEL);
+	if (!new->edid) {
+		kfree(new);
+		return -ENOMEM;
+	}
+	new->edid_len = len;
+	kref_init(&new->refcount);
+
+	old = rcu_dereference_protected(connector_cfg->edid, true);
+	rcu_assign_pointer(connector_cfg->edid, new);
+	if (old)
+		call_rcu(&old->rcu, vkms_config_edid_rcu_cb);
+	return 0;
+}
+EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_set_edid);
+
 void vkms_config_destroy_connector(struct vkms_config_connector *connector_cfg)
 {
 	/*
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index 057c13386a8e..be9fbecb1c39 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -147,6 +147,28 @@ struct vkms_config_encoder {
 	struct drm_encoder *encoder;
 };
 
+/**
+ * struct vkms_config_edid - RCU-protected, refcounted EDID data
+ *
+ * @refcount: Reference counter. The initial reference is owned by
+ *            connector_cfg->edid and is dropped after an RCU grace
+ *            period when the pointer is replaced or cleared. Readers
+ *            take their own reference with vkms_config_connector_get_edid()
+ *            and can then use the blob without holding rcu_read_lock().
+ * @edid: Pointer to the EDID data buffer
+ * @edid_len: Length of the EDID data
+ * @rcu: RCU head used to defer dropping the pointer-slot reference
+ *
+ * This struct ensures EDID data and its length are always accessed
+ * coherently by readers without requiring locks.
+ */
+struct vkms_config_edid {
+	struct kref refcount;
+	const u8 *edid;
+	unsigned int edid_len;
+	struct rcu_head rcu;
+};
+
 /**
  * struct vkms_config_connector
  *
@@ -159,6 +181,10 @@ struct vkms_config_encoder {
  *                         are the sames as ones accepted by
  *                         drm_mode_create_hdmi_colorspace_property() and
  *                         drm_mode_create_dp_colorspace_property()
+ * @edid_enabled: If true, use the EDID stored in @edid instead of the default
+ *                mode list.
+ * @edid: RCU-protected, refcounted EDID data. Use
+ *        vkms_config_connector_get_edid() to access it.
  * @possible_encoders: Array of encoders that can be used with this connector
  * @unlinked: Set when the connector was unlinked from config->connectors
  *            by vkms_config_destroy_connector()
@@ -177,6 +203,8 @@ struct vkms_config_connector {
 	int type;
 	enum drm_connector_status status;
 	u32 supported_colorspaces;
+	bool edid_enabled;
+	struct vkms_config_edid __rcu *edid;
 	struct xarray possible_encoders;
 	bool unlinked;
 
@@ -325,6 +353,72 @@ vkms_config_connector_get_supported_colorspaces(const struct vkms_config_connect
 	return connector_cfg->supported_colorspaces;
 }
 
+/**
+ * vkms_config_connector_get_edid_enabled() - Check if EDID is enabled for a connector
+ * @connector_cfg: Connector configuration to check
+ *
+ * Returns:
+ * True if EDID is enabled for this connector, false otherwise.
+ */
+static inline bool
+vkms_config_connector_get_edid_enabled(const struct vkms_config_connector *connector_cfg)
+{
+	return connector_cfg->edid_enabled;
+}
+
+/**
+ * vkms_config_connector_set_edid_enabled() - Enable or disable EDID for a connector
+ * @connector_cfg: Connector configuration to modify
+ * @enabled: Whether to enable EDID for this connector
+ */
+static inline void
+vkms_config_connector_set_edid_enabled(struct vkms_config_connector *connector_cfg,
+				       bool enabled)
+{
+	connector_cfg->edid_enabled = enabled;
+}
+
+void vkms_config_edid_release(struct kref *refcount);
+
+/**
+ * vkms_config_connector_get_edid() - Get a reference on the EDID data of a connector
+ * @connector_cfg: Connector configuration to get the EDID from
+ *
+ * Takes a reference on the EDID blob: kref_get() is atomic and safe under
+ * rcu_read_lock(), and the blob then stays valid after the RCU read-side
+ * critical section, so readers can sleep while using it. The caller must
+ * drop the reference with vkms_config_edid_put().
+ *
+ * Returns: Pointer to the EDID data, or NULL if no EDID is set.
+ */
+static inline struct vkms_config_edid *
+vkms_config_connector_get_edid(struct vkms_config_connector *connector_cfg)
+{
+	struct vkms_config_edid *edid;
+
+	rcu_read_lock();
+	edid = rcu_dereference(connector_cfg->edid);
+	if (edid)
+		kref_get(&edid->refcount);
+	rcu_read_unlock();
+
+	return edid;
+}
+
+/**
+ * vkms_config_edid_put() - Drop a reference on an EDID blob
+ * @edid: EDID blob returned by vkms_config_connector_get_edid(), may be NULL
+ */
+static inline void vkms_config_edid_put(struct vkms_config_edid *edid)
+{
+	if (edid)
+		kref_put(&edid->refcount, vkms_config_edid_release);
+}
+
+int vkms_config_connector_set_edid(struct vkms_config_connector *connector_cfg,
+				   const u8 *edid, unsigned int len);
+
+
 /**
  * vkms_config_get_device_name() - Return the name of the device
  * @config: Configuration to get the device name from
diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index 4ee982f62471..1b006dae87f2 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -43,13 +43,59 @@ static const struct drm_connector_funcs vkms_connector_funcs = {
 	.atomic_destroy_state = drm_atomic_helper_connector_destroy_state,
 };
 
+static int vkms_connector_read_block(void *context, u8 *buf, unsigned int block, size_t len)
+{
+	const struct vkms_config_edid *edid = context;
+
+	if (block * len + len > edid->edid_len)
+		return 1;
+	memcpy(buf, &edid->edid[block * len], len);
+	return 0;
+}
+
 static int vkms_conn_get_modes(struct drm_connector *connector)
 {
-	int count;
+	struct vkms_connector *vkms_connector = drm_connector_to_vkms_connector(connector);
+	const struct drm_edid *drm_edid = NULL;
+	struct vkms_config_edid *edid_cfg = NULL;
+	bool edid_enabled = false;
+	int count = 0;
+	struct vkms_config_connector *cfg = vkms_connector->cfg;
+
+	if (cfg) {
+		cfg = vkms_config_connector_get(cfg);
+		scoped_guard(mutex, &cfg->config->lock)
+			edid_enabled = vkms_config_connector_get_edid_enabled(cfg);
+	}
+
+	if (edid_enabled) {
+		/*
+		 * Pin the EDID blob: kref_get() is atomic and safe under
+		 * rcu_read_lock(), and the blob then stays valid for the whole
+		 * (sleepable) EDID parsing, without holding the RCU read-side
+		 * critical section.
+		 */
+		edid_cfg = vkms_config_connector_get_edid(cfg);
+		if (edid_cfg)
+			drm_edid = drm_edid_read_custom(connector,
+							vkms_connector_read_block,
+							edid_cfg);
+
+		drm_edid_connector_update(connector, drm_edid);
+
+		count = drm_edid_connector_add_modes(connector);
+
+		drm_edid_free(drm_edid);
+		vkms_config_edid_put(edid_cfg);
+	} else {
+		drm_edid_connector_update(connector, NULL);
+
+		count = drm_add_modes_noedid(connector, XRES_MAX, YRES_MAX);
+		drm_set_preferred_mode(connector, XRES_DEF, YRES_DEF);
+	}
 
-	/* Use the default modes list from DRM */
-	count = drm_add_modes_noedid(connector, XRES_MAX, YRES_MAX);
-	drm_set_preferred_mode(connector, XRES_DEF, YRES_DEF);
+	if (cfg)
+		vkms_config_connector_put(cfg);
 
 	return count;
 }
@@ -110,6 +156,13 @@ static int __must_check vkms_connector_init(struct vkms_connector *connector,
 	}
 	drm_connector_attach_hdr_output_metadata_property(&connector->base);
 
+	/*
+	 * The DRM core skips Virtual connectors when attaching the EDID
+	 * property; attach it here so an EDID set later can be stored.
+	 */
+	if (connector_cfg->type == DRM_MODE_CONNECTOR_VIRTUAL)
+		drm_connector_attach_edid_property(&connector->base);
+
 	return 0;
 }
 

-- 
2.56.0

