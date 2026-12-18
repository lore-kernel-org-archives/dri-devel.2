Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AB2606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZYQYu6/B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36C501139CA;
	Fri, 18 Dec 2026 18:33:31 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 831451139CA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:33:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 5268FC0A2A6;
 Fri, 18 Dec 2026 18:33:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 37F7B6044E;
 Fri, 18 Dec 2026 18:33:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C7F3F103C1A89; Fri, 18 Dec 2026 19:33:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618800; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=RC88bIHxqFulsQVIK7S87aMNn7O0Iu5tPLu8zhz5CWg=;
 b=ZYQYu6/BpSEMf6vaJNonv/YlJLi88Vq3aYU4pb3gFWCRgEViPYBQGvyInZ2LCHfoZxKF/e
 4/mZ0XllUd2o1bckRE5Qaij6ZY5XtXN8cXC0JIzgLW98MRpAvWy4RQZE8J6r3kdLpi4S2v
 7fanS94Zi+geL2Gp+dnGlqbTNYIbS8R88vADRGT6KsDfKUYCeovoREByg1u7Rx7zgvDBh7
 dxuXjsAvs1x8JqGXxRUFBnThld2taoL3voR+I2YOnVqAPBuLTIhBXzSkPGVDB2233tMain
 0uwlX77pOrHMTkNqxw+gkLlr327KwiOvaV2n+2me1BxRM9Y6FANZyO5wptj0Eg==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:31 +0100
Subject: [PATCH v8 42/42] drm/vkms: Add ConfigFS interface for connector
 parent and port_id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12871;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=QTdRYJoCUhklSKmUjbSkctvIrRoJR8pYG1oub84aTt8=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs7U+5ytYCQtZggd2ujRZRa0TJd9pTAs0+Ir
 EH1N3rns1WJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLsXhAAv0cHntPzgGA6E/gqHDe+rFYTnBp9uq+
 ztj0HbpkcvpycKsQ6/3uOiew1x+taQNMHr87wKoRBFRkaY1oQ9gzDWnWjgmWf2bGTj8n7vqKAoh
 5MJYWk3niHsUilFRmxvdqasJ3M3y1rPJFLaeud1uFalqychPk3Z7mvE7rRLltAA30N4toDzxcn+
 pPS7tcyN7tJH74OxaUe7xO/eGxCu7X1IG+LfZ3cg9EquOmGhIbBJu7J1OHR5tdTwHtaqWUmjjrz
 G9wBiGep32L2wGcJ2A0egJmBjmH2r1wUedFLG1eE/5J4FhCjgA4D4v0T5tSJYbiPXb30JYnlsff
 NmyhkLsmIdgExkCrr1IOIRGHzlGTSU8TAVKs4gaY1vGLzLAXTZ1NFX2sQnRM4QF+PUeWqJidUxY
 SC1JQQKwhuMWYO8eGrhRKnWDqSzS0I+59EC/2d3Z4iIocNIRExd2DWmHg7cxOUSEzkDH2gS3E/6
 bDU2MADOXxtxeqS0XXkSexZSqGKBiRo/j7QwQ/PfipqdXNELRjpeaEFtdlBsuJ2fANbauGOKy3n
 j/UTC9QYy8MqmcgG6npG6C0yBJyKikDI5brDiNUE76CqSb+pBzQJYSGycAOPSUfZ1mFnxH4xn0g
 HM28EB20DDOKRCRn9fgKCLkIUd7RczMM2JgMShCG+fy7rfdQgqok=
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

Add the parent and port_id configuration for a connector.

- port_id can contain any u8 value
- parent can contain at most one symlink to an other connector.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>

Fixes: bc4d0b3bfa75d35d1588cce1378e32ed416a0211 ("drm/vkms: Introduce configfs for dynamic connector creation")
---
 Documentation/ABI/testing/configfs-vkms |  28 ++++++++
 Documentation/gpu/vkms.rst              |  20 ++++--
 drivers/gpu/drm/vkms/vkms_config.h      |   8 +--
 drivers/gpu/drm/vkms/vkms_configfs.c    | 121 ++++++++++++++++++++++++++++++++
 4 files changed, 168 insertions(+), 9 deletions(-)

diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
index eb0f7369186c..3593760b0dfe 100644
--- a/Documentation/ABI/testing/configfs-vkms
+++ b/Documentation/ABI/testing/configfs-vkms
@@ -107,6 +107,15 @@ Description:
 	the device is disabled, the value is only stored and takes
 	effect when the device is enabled.
 
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/port_id
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	Port number of the connector, used together with parent to
+	build the MST PATH property. Value is a decimal number
+	between 0 and 255. Writing fails with -EBUSY if the device
+	is enabled and the connector is enabled.
+
 What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
 Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
@@ -117,6 +126,25 @@ Description:
 	connector attaches it immediately, and linking into a
 	static connector fails with -EBUSY.
 
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/parent
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	This group contains a symbolic link to the parent
+	connector, to emulate a DP MST topology. The target must
+	be a connector of the same VKMS device. Creating the link
+	fails with -EMLINK if the connector already has a parent,
+	and with -EBUSY if the device is enabled and the connector
+	is enabled. Removing the link detaches the parent. A
+	connector with a parent exposes a PATH property of the
+	form "mst:<root connector DRM ID>-<port_id>...", listing
+	the port IDs along the path from the first connector below
+	the root down to this one (up to 16 levels of nesting).
+	Creating a link that forms a parent cycle (A becoming the
+	parent of B while B is already the parent of A) is accepted,
+	but such a cycle is rejected when the device is enabled,
+	during configuration validation (-EINVAL).
+
 What:		/sys/kernel/config/vkms/<device>/crtcs
 Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 31569421d8f5..381aa9d81644 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -137,21 +137,26 @@ Last but not least, create one or more connectors::
 
   sudo mkdir /config/vkms/my-vkms/connectors/connector0
 
-Connectors have 7 configurable attribute:
+Connectors have 8 configurable attributes, plus the "parent" and
+"possible_encoders" symlink groups:
 
 - status: Connection status: 1 connected, 2 disconnected, 3 unknown (same values
   as those exposed by the "status" property of a connector)
 - type: Type of connector. Same values as exposed by the "type" field in drm_connector.
-- supported_colorspaces: Supported colorspaces values for HDMI, DP and eDP connectors.
-  If supported_colorspaces is not 0, the HDR_OUTPUT_METADATA will also be created.
-  Value is a bitfield, 0x1 = NO_DATA, 0x2 = SMPTE_170M_YCC... see enum drm_colorspace
-  for full list.
+- supported_colorspaces: Read-only bitmask of the supported colorspaces, derived from
+  the connector type: the full HDMI range for HDMI-A/HDMI-B connectors, the full DP
+  range for DisplayPort/eDP connectors, 0 otherwise. Value is a bitfield,
+  0x1 = NO_DATA, 0x2 = SMPTE_170M_YCC... see enum drm_colorspace for full list.
 - edid_enabled: Enable or not EDID for this connector. Some connectors may not have an
   EDID but just a list of modes, this attribute allows to disable EDID property.
 - edid: Content of the EDID. Ignored if edid_enabled is not set
 - dynamic: Set to 1 while configuring the device to create a dynamic connector. A dynamic
   connector can be used to emulate DP MST connectors.
 - enabled: For dynamic connector, set it to 1 to create the connector, 0 to remove it.
+- port_id: Port number of the connector (0-255), used together with parent to build
+  the MST PATH property.
+
+The HDR_OUTPUT_METADATA property is always created for every connector.
 
 To finish the configuration, link the different pipeline items::
 
@@ -159,6 +164,11 @@ To finish the configuration, link the different pipeline items::
   sudo ln -s /config/vkms/my-vkms/crtcs/crtc0 /config/vkms/my-vkms/encoders/encoder0/possible_crtcs
   sudo ln -s /config/vkms/my-vkms/encoders/encoder0 /config/vkms/my-vkms/connectors/connector0/possible_encoders
 
+To emulate DP MST, link a connector to a parent connector (the parent/child
+relationship is exposed through the PATH property)::
+
+  sudo ln -s /config/vkms/my-vkms/connectors/connector0 /config/vkms/my-vkms/connectors/connector1/parent/connector0
+
 Since at least one primary plane is required, make sure to set the right type::
 
   echo "1" | sudo tee /config/vkms/my-vkms/planes/plane0/type
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index ab8887b9b4b8..480e571e5526 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -449,6 +449,10 @@ static inline void vkms_config_edid_put(struct vkms_config_edid *edid)
 	if (edid)
 		kref_put(&edid->refcount, vkms_config_edid_release);
 }
+
+int vkms_config_connector_set_edid(struct vkms_config_connector *connector_cfg,
+				   const u8 *edid, unsigned int len);
+
 /**
  * vkms_config_connector_attach_parent - Attach a connector to a parent connector
  * @connector_cfg: Connector to attach
@@ -536,10 +540,6 @@ vkms_config_connector_set_port_id(struct vkms_config_connector *connector_cfg,
 }
 
 
-int vkms_config_connector_set_edid(struct vkms_config_connector *connector_cfg,
-				   const u8 *edid, unsigned int len);
-
-
 /**
  * vkms_config_get_device_name() - Return the name of the device
  * @config: Configuration to get the device name from
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index 363dc662e07e..a89da9e0e443 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -108,12 +108,14 @@ struct vkms_configfs_encoder {
  * Initialized when a new directory is created under "/config/vkms/connectors"
  * @possible_encoders_group: Default subgroup of @group at
  * "connector/possible_encoders"
+ * @parent_group: Default subgroup of @group at "connector/parent"
  * @dev: The vkms_configfs_device this connector belongs to
  * @config: Configuration of the VKMS connector
  */
 struct vkms_configfs_connector {
 	struct config_group group;
 	struct config_group possible_encoders_group;
+	struct config_group parent_group;
 	struct vkms_configfs_device *dev;
 	struct vkms_config_connector *config;
 };
@@ -151,6 +153,10 @@ struct vkms_configfs_connector {
 	container_of(to_config_group((item)), struct vkms_configfs_connector, \
 		     possible_encoders_group)
 
+#define connector_parent_item_to_vkms_configfs_connector(item) \
+	container_of(to_config_group((item)), struct vkms_configfs_connector, \
+		     parent_group)
+
 static ssize_t crtc_writeback_show(struct config_item *item, char *page)
 {
 	struct vkms_configfs_crtc *crtc;
@@ -1446,6 +1452,42 @@ static ssize_t connector_dynamic_store(struct config_item *item,
 	return count;
 }
 
+static ssize_t connector_port_id_show(struct config_item *item, char *page)
+{
+	struct vkms_configfs_connector *connector;
+	u8 port_id;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->lock)
+		port_id = vkms_config_connector_get_port_id(connector->config);
+
+	return sprintf(page, "%u\n", port_id);
+}
+
+static ssize_t connector_port_id_store(struct config_item *item,
+				       const char *page, size_t count)
+{
+	struct vkms_configfs_connector *connector;
+	u8 port_id;
+	int ret;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	ret = kstrtou8(page, 10, &port_id);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &connector->dev->config->lock) {
+		if (connector->dev->enabled && connector_is_enabled(connector->config))
+			return -EBUSY;
+
+		vkms_config_connector_set_port_id(connector->config, port_id);
+	}
+
+	return count;
+}
+
 CONFIGFS_ATTR(connector_, status);
 CONFIGFS_ATTR(connector_, type);
 CONFIGFS_ATTR_RO(connector_, supported_colorspaces);
@@ -1453,6 +1495,7 @@ CONFIGFS_ATTR(connector_, edid_enabled);
 CONFIGFS_ATTR(connector_, edid);
 CONFIGFS_ATTR(connector_, dynamic);
 CONFIGFS_ATTR(connector_, enabled);
+CONFIGFS_ATTR(connector_, port_id);
 
 static struct configfs_attribute *connector_item_attrs[] = {
 	&connector_attr_status,
@@ -1462,6 +1505,7 @@ static struct configfs_attribute *connector_item_attrs[] = {
 	&connector_attr_edid,
 	&connector_attr_dynamic,
 	&connector_attr_enabled,
+	&connector_attr_port_id,
 	NULL,
 };
 
@@ -1644,6 +1688,79 @@ static const struct config_item_type connector_possible_encoders_group_type = {
 	.ct_owner	= THIS_MODULE,
 };
 
+static int connector_parent_connector_allow_link(struct config_item *src,
+						 struct config_item *target)
+{
+	struct vkms_configfs_connector *connector;
+	struct vkms_config_connector *connector_cfg;
+	struct vkms_configfs_connector *parent;
+	struct vkms_config_connector *parent_cfg;
+
+	if (target->ci_type != &connector_item_type)
+		return -EINVAL;
+
+	connector = connector_parent_item_to_vkms_configfs_connector(src);
+	connector_cfg = connector->config;
+	parent = connector_item_to_vkms_configfs_connector(target);
+	parent_cfg = parent->config;
+
+	if (connector->dev != parent->dev)
+		return -EINVAL;
+
+	scoped_guard(mutex, &connector->dev->config->dev_lock) {
+		scoped_guard(mutex, &connector->dev->config->lock) {
+			if (vkms_config_connector_get_parent(connector_cfg))
+				return -EMLINK;
+
+			if (connector->dev->enabled && connector_is_enabled(connector_cfg))
+				return -EBUSY;
+
+			/*
+			 * Reject self-links and parent chains that would form a
+			 * loop: vkms_connector_build_path_property() walks the
+			 * parent chain and would spin forever on a cycle.
+			 */
+			if (vkms_config_connector_parent_cycle(connector_cfg, parent_cfg))
+				return -EINVAL;
+
+			vkms_config_connector_attach_parent(connector_cfg,
+							    parent_cfg);
+		}
+	}
+
+	return 0;
+}
+
+static void connector_parent_connector_drop_link(struct config_item *src,
+						 struct config_item *target)
+{
+	struct vkms_configfs_connector *connector;
+	struct vkms_config_connector *connector_cfg;
+
+	connector = connector_parent_item_to_vkms_configfs_connector(src);
+	connector_cfg = connector->config;
+
+	/*
+	 * Hold dev_lock (lock order: dev_lock -> lock) so the detach cannot
+	 * interleave with connector_enabled_store()'s validate-under-lock ->
+	 * hot-add-outside-lock window, during which the parent chain is
+	 * walked without config->lock.
+	 */
+	scoped_guard(mutex, &connector->dev->config->dev_lock)
+		scoped_guard(mutex, &connector->dev->config->lock)
+			vkms_config_connector_attach_parent(connector_cfg, NULL);
+}
+
+static struct configfs_item_operations connector_parent_item_operations = {
+	.allow_link	= connector_parent_connector_allow_link,
+	.drop_link	= connector_parent_connector_drop_link,
+};
+
+static const struct config_item_type connector_parent_group_type = {
+	.ct_item_ops	= &connector_parent_item_operations,
+	.ct_owner	= THIS_MODULE,
+};
+
 static struct config_group *make_connector_group(struct config_group *group,
 						 const char *name)
 {
@@ -1676,6 +1793,10 @@ static struct config_group *make_connector_group(struct config_group *group,
 		config_group_init_type_name(&connector->possible_encoders_group,
 					    "possible_encoders",
 					    &connector_possible_encoders_group_type);
+		config_group_init_type_name(&connector->parent_group,
+					    "parent",
+					    &connector_parent_group_type);
+		configfs_add_default_group(&connector->parent_group, &connector->group);
 		configfs_add_default_group(&connector->possible_encoders_group,
 					   &connector->group);
 	}

-- 
2.56.0

