Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428AE606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cTPT0BtJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 975C41139D0;
	Fri, 18 Dec 2026 18:33:19 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DBCB1139CA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:33:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 11DDAC0A2A6;
 Fri, 18 Dec 2026 18:33:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EFA186044E;
 Fri, 18 Dec 2026 18:33:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1F109103C1A89; Fri, 18 Dec 2026 19:33:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618788; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=W3SJPAnk7vrKCsFHUTsYmQSgwjKTuOmG5FGmO4v/YnM=;
 b=cTPT0BtJNLSPNPx1n5D3aJ0d79UeGDkS76MX7H/5NraWSM/Hh5h2F5XMF8aZLNheNK8YLm
 MxtaIwujL7FdHdh5xmPYnmsI718bkWD29W1lWVfuKyQhiUjQooME2HmjSWDsU+ZncNnSAm
 PufuGyZYmXOi/gI0sHrsmp6qYwRSZpFteYB0bPWMK5X3HIKtWVfPHNoZGEkxSkE27DMWtk
 KmWqfIDbnWybV9lMqlY53k02wQYet5CxzbxGw1x9tL9MrZ0vz3S/A2h7oziIoKGUqcRVfi
 lfnVuGGjoPTeJ/s3XHnT3LcvX1/oCv+g7MlEPHxPhSz3rJFE0DIFPLIPokdI4w==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:29 +0100
Subject: [PATCH v8 40/42] drm/vkms: Introduce configfs for dynamic
 connector creation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=20564;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=AmVumlUnXgZYOfWwgBk3v5oJ/TS+6GR3wjDp+2GB7w0=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs7qZ/hHHhRbJyKdXcBusRdIJ6trRMCOgF7a
 qer3+qu0RaJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOIcRw//ZQECoh6fclK0HSUidiFXkar2GBzjX8h
 9vS2KA9u/IJfhkFisdn/wwwXxp9N+OZH/16pFLNgvXWzeby9PzNGAlesbtHDopS/RRPnF7PKhCZ
 mkKwSWYJOwKfbPy7WHXgZ+IssWcW7V0pUJySWZZft8GoS6vBkYcJCDZqhT3GTuDedJ+OXfithJS
 5Q4/JKTnZoMxF7xWY2yM0INfcqK8pU2sljXXE+iASv3jf04AmsRyCJkReyAS1aPQEwVbgE4S0JQ
 /38UK4oRNjGDn4mzKNiFbIX2sm20W6chNBu7LaBEwHPCgd/JAkkMAE6XSiwd4YOhNGBZfm/eElg
 83E2RwZJiiIU37rJp7I9dTpB7lRBHi488aYZWbitWIX4Mjqy+orO+MIGT4Ww6LsqnjHP9Q9/gx0
 nTAYZyNBDf9vfq0SCDoE6nG0kcPiRchdT8SC4OBN7Y6hk53z3kw2AP01V5wwpHM3JmoI8oQvRpt
 VljHeAFmto6iHHUSxSieb+Z6pKEEXMwSfudmJt4Tz7DvchFcrd3c1+v7JnwVvzDru7TpmWYK9Ua
 m6yyXyp9j9GuRCQ5Zkm2JbgHaRVUP7VTVcQiHNBNOTCPRwRwWHJvj7ysqpVD7vH68pgvM1014dR
 fhKvF85xiENrL2VRWngWorP6mUWkMLW1O5SwXbRQe5FAs+y4ytYc=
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

DRM allows the connector to be created after the device. To allow
emulating this, add two configfs attributes to the connector.

Using the dynamic attribute you can set if a connector will be dynamic or
not.
Using the enabled attribute, you can set at runtime if a dynamic connector
is present or not.

Co-developed-by: José Expósito <jose.exposito89@gmail.com>
Signed-off-by: José Expósito <jose.exposito89@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>

Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")
---
 Documentation/ABI/testing/configfs-vkms |  33 +++-
 Documentation/gpu/vkms.rst              |   6 +-
 drivers/gpu/drm/vkms/vkms_config.c      |   5 +-
 drivers/gpu/drm/vkms/vkms_configfs.c    | 320 +++++++++++++++++++++++++++++---
 4 files changed, 333 insertions(+), 31 deletions(-)

diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
index 2e16053d518c..eb0f7369186c 100644
--- a/Documentation/ABI/testing/configfs-vkms
+++ b/Documentation/ABI/testing/configfs-vkms
@@ -26,7 +26,10 @@ Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
 Description:
 	This group contains attributes corresponding to the
-	connector <connector> of the VKMS device <device>.
+	connector <connector> of the VKMS device <device>. If the
+	directory is created while the device is enabled, the new
+	connector is automatically marked dynamic and disabled,
+	ready to be hot-added through the enabled attribute.
 
 What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/status
 Date:		Nov 2025
@@ -35,7 +38,7 @@ Description:
 	Connection status of the connector. Possible values:
 	1 - connected, 2 - disconnected, 3 - unknown. Changing
 	the status triggers a connector hotplug if the device is
-	enabled.
+	enabled and the connector is enabled.
 
 What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/type
 Date:		Nov 2025
@@ -83,12 +86,36 @@ Description:
 	is only used to generate connector modes when edid_enabled
 	is set.
 
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/dynamic
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	Set to 1 to create a dynamic connector (emulates DP MST).
+	Value: 1 - dynamic, 0 - static. Cannot be changed while
+	the device is enabled (-EBUSY).
+
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/enabled
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	For dynamic connectors, set to 1 to create the connector,
+	0 to remove it. Value: 1 - enabled, 0 - disabled. While
+	the device is enabled, only dynamic connectors can be
+	changed (-EBUSY for static connectors), enabling validates
+	the whole device configuration (-EINVAL if invalid), and
+	toggling actually creates or removes the connector. While
+	the device is disabled, the value is only stored and takes
+	effect when the device is enabled.
+
 What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
 Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
 Description:
 	This group contains symbolic links to possible encoders
-	for this connector.
+	for this connector. While the device is enabled and the
+	connector is enabled, linking an encoder into a dynamic
+	connector attaches it immediately, and linking into a
+	static connector fails with -EBUSY.
 
 What:		/sys/kernel/config/vkms/<device>/crtcs
 Date:		Nov 2025
diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 2a3e175bf67b..31569421d8f5 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -137,7 +137,7 @@ Last but not least, create one or more connectors::
 
   sudo mkdir /config/vkms/my-vkms/connectors/connector0
 
-Connectors have 5 configurable attribute:
+Connectors have 7 configurable attribute:
 
 - status: Connection status: 1 connected, 2 disconnected, 3 unknown (same values
   as those exposed by the "status" property of a connector)
@@ -149,7 +149,9 @@ Connectors have 5 configurable attribute:
 - edid_enabled: Enable or not EDID for this connector. Some connectors may not have an
   EDID but just a list of modes, this attribute allows to disable EDID property.
 - edid: Content of the EDID. Ignored if edid_enabled is not set
-
+- dynamic: Set to 1 while configuring the device to create a dynamic connector. A dynamic
+  connector can be used to emulate DP MST connectors.
+- enabled: For dynamic connector, set it to 1 to create the connector, 0 to remove it.
 
 To finish the configuration, link the different pipeline items::
 
diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index a238405a7c9c..bc9542b60932 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -462,9 +462,10 @@ static bool valid_connector_possible_encoders(const struct vkms_config *config)
 	struct vkms_config_connector *connector_cfg;
 
 	vkms_config_for_each_connector(config, connector_cfg) {
-		if (xa_empty(&connector_cfg->possible_encoders)) {
+		if (vkms_config_connector_is_enabled(connector_cfg) &&
+			xa_empty(&connector_cfg->possible_encoders)) {
 			drm_info(dev,
-				 "All connectors must have at least one possible encoder\n");
+				 "Enabled connectors must have at least one possible encoder\n");
 			return false;
 		}
 	}
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index 1d55930a9f94..fd818345a927 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -1065,11 +1065,19 @@ static ssize_t connector_status_show(struct config_item *item, char *page)
 	return sprintf(page, "%u\n", status);
 }
 
+static bool connector_is_enabled(struct vkms_config_connector *connector_cfg)
+{
+	return !connector_cfg->dynamic ||
+	       (connector_cfg->dynamic && connector_cfg->enabled);
+}
+
 static ssize_t connector_status_store(struct config_item *item,
 				      const char *page, size_t count)
 {
 	struct vkms_configfs_connector *connector;
+	struct vkms_device *vkmsdev;
 	enum drm_connector_status status;
+	bool trigger_hotplug;
 
 	connector = connector_item_to_vkms_configfs_connector(item);
 
@@ -1081,11 +1089,21 @@ static ssize_t connector_status_store(struct config_item *item,
 	    status != connector_status_unknown)
 		return -EINVAL;
 
-	scoped_guard(mutex, &connector->dev->config->lock) {
-		vkms_config_connector_set_status(connector->config, status);
+	scoped_guard(mutex, &connector->dev->config->dev_lock) {
+		scoped_guard(mutex, &connector->dev->config->lock) {
+			vkms_config_connector_set_status(connector->config, status);
 
-		if (connector->dev->enabled)
-			vkms_trigger_connector_hotplug(connector->dev->config->dev);
+			trigger_hotplug = connector->dev->enabled &&
+					  connector_is_enabled(connector->config);
+			vkmsdev = connector->dev->config->dev;
+		}
+
+		if (trigger_hotplug) {
+			if (!vkmsdev)
+				return -ENODEV;
+
+			vkms_trigger_connector_hotplug(vkmsdev);
+		}
 	}
 
 	return (ssize_t)count;
@@ -1145,7 +1163,7 @@ static ssize_t connector_type_store(struct config_item *item,
 	}
 
 	scoped_guard(mutex, &connector->dev->config->lock) {
-		if (connector->dev->enabled)
+		if (connector->dev->enabled && connector_is_enabled(connector->config))
 			return -EBUSY;
 
 		vkms_config_connector_set_type(connector->config, val);
@@ -1263,6 +1281,7 @@ static ssize_t connector_edid_store(struct config_item *item,
 				return ret;
 
 			trigger_hotplug = connector->dev->enabled &&
+					  connector_is_enabled(connector->config) &&
 					  vkms_config_connector_get_status(connector->config) !=
 					  connector_status_disconnected;
 			vkmsdev = connector->dev->config->dev;
@@ -1279,11 +1298,161 @@ static ssize_t connector_edid_store(struct config_item *item,
 	return count;
 }
 
+static ssize_t connector_enabled_show(struct config_item *item, char *page)
+{
+	struct vkms_configfs_connector *connector;
+	bool enabled;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->lock)
+		enabled = vkms_config_connector_is_enabled(connector->config);
+
+	return sprintf(page, "%d\n", enabled);
+}
+
+static ssize_t connector_enabled_store(struct config_item *item,
+				       const char *page, size_t count)
+{
+	struct vkms_configfs_connector *connector;
+	struct vkms_config_connector *connector_cfg;
+	struct vkms_device *vkmsdev = NULL;
+	struct vkms_config_encoder **encoder_cfgs = NULL;
+	unsigned int num_encoders = 0;
+	bool enabled, was_enabled;
+	struct vkms_connector *to_remove = NULL;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+	connector_cfg = connector->config;
+
+	if (kstrtobool(page, &enabled))
+		return -EINVAL;
+
+	scoped_guard(mutex, &connector->dev->config->dev_lock) {
+		scoped_guard(mutex, &connector->dev->config->lock) {
+			if (!connector->dev->enabled) {
+				vkms_config_connector_set_enabled(connector_cfg, enabled);
+				return count;
+			}
+
+			/* Only dynamic connector can be enabled/disabled at runtime */
+			if (!connector_cfg->dynamic)
+				return -EBUSY;
+
+			was_enabled = vkms_config_connector_is_enabled(connector_cfg);
+			if (was_enabled == enabled)
+				return count;
+
+			vkms_config_connector_set_enabled(connector_cfg, enabled);
+
+			if (!vkms_config_is_valid(connector->dev->config)) {
+				vkms_config_connector_set_enabled(connector_cfg,
+								  was_enabled);
+				return -EINVAL;
+			}
+
+			if (was_enabled && !enabled) {
+				to_remove = connector_cfg->connector;
+			} else if (!was_enabled && enabled) {
+				/*
+				 * Snapshot the possible encoders while still
+				 * holding config->lock:
+				 * vkms_connector_hot_add() runs without the
+				 * lock (it takes mode_config.mutex) and must
+				 * not walk the possible_encoders xarray
+				 * unlocked, as the configfs link callbacks
+				 * mutate it under config->lock.
+				 */
+				encoder_cfgs = vkms_connector_snapshot_possible_encoders(connector_cfg,
+										  &num_encoders);
+				if (IS_ERR(encoder_cfgs)) {
+					vkms_config_connector_set_enabled(connector_cfg,
+									  was_enabled);
+					return PTR_ERR(encoder_cfgs);
+				}
+			}
+
+			vkmsdev = connector->dev->config->dev;
+		}
+
+		if (to_remove) {
+			if (!vkmsdev)
+				return -ENODEV;
+
+			vkms_connector_hot_remove(to_remove);
+		} else if (!was_enabled && enabled) {
+			struct vkms_connector *conn;
+
+			if (!vkmsdev) {
+				scoped_guard(mutex, &connector->dev->config->lock)
+					vkms_config_connector_set_enabled(connector_cfg,
+									  was_enabled);
+				kfree(encoder_cfgs);
+				return -ENODEV;
+			}
+
+			conn = vkms_connector_hot_add(vkmsdev, connector_cfg,
+						      encoder_cfgs, num_encoders);
+			kfree(encoder_cfgs);
+			if (IS_ERR(conn)) {
+				scoped_guard(mutex, &connector->dev->config->lock)
+					vkms_config_connector_set_enabled(connector_cfg,
+									  was_enabled);
+				return PTR_ERR(conn);
+			}
+			scoped_guard(mutex, &connector->dev->config->lock)
+				connector_cfg->connector = conn;
+		}
+	}
+
+	return count;
+}
+
+static ssize_t connector_dynamic_show(struct config_item *item, char *page)
+{
+	struct vkms_configfs_connector *connector;
+	bool enabled;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->lock) {
+		enabled = vkms_config_connector_is_dynamic(connector->config);
+	}
+
+	return sprintf(page, "%d\n", enabled);
+}
+
+static ssize_t connector_dynamic_store(struct config_item *item,
+				       const char *page, size_t count)
+{
+	struct vkms_configfs_connector *connector;
+	struct vkms_config_connector *connector_cfg;
+	bool dynamic;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+	connector_cfg = connector->config;
+
+	if (kstrtobool(page, &dynamic))
+		return -EINVAL;
+
+	scoped_guard(mutex, &connector->dev->config->lock) {
+		// Can't change the dynamic status when the device is activated
+		if (connector->dev->enabled)
+			return -EBUSY;
+
+		vkms_config_connector_set_dynamic(connector_cfg, dynamic);
+	}
+
+	return count;
+}
+
 CONFIGFS_ATTR(connector_, status);
 CONFIGFS_ATTR(connector_, type);
 CONFIGFS_ATTR_RO(connector_, supported_colorspaces);
 CONFIGFS_ATTR(connector_, edid_enabled);
 CONFIGFS_ATTR(connector_, edid);
+CONFIGFS_ATTR(connector_, dynamic);
+CONFIGFS_ATTR(connector_, enabled);
 
 static struct configfs_attribute *connector_item_attrs[] = {
 	&connector_attr_status,
@@ -1291,20 +1460,43 @@ static struct configfs_attribute *connector_item_attrs[] = {
 	&connector_attr_supported_colorspaces,
 	&connector_attr_edid_enabled,
 	&connector_attr_edid,
+	&connector_attr_dynamic,
+	&connector_attr_enabled,
 	NULL,
 };
 
 static void connector_release(struct config_item *item)
 {
 	struct vkms_configfs_connector *connector;
+	struct vkms_config_connector *connector_cfg;
+	struct vkms_connector *to_remove = NULL;
 	struct mutex *lock;
+	struct mutex *dev_lock;
 
 	connector = connector_item_to_vkms_configfs_connector(item);
+	connector_cfg = connector->config;
 	lock = &connector->dev->config->lock;
+	dev_lock = &connector->dev->config->dev_lock;
+
+	/*
+	 * Hold dev_lock while hot-removing the connector: vkms_destroy() also
+	 * takes dev_lock, so the device cannot be torn down (and config->dev
+	 * freed) between the check and vkms_connector_hot_remove(). The
+	 * hot-remove call stays outside config->lock (it takes
+	 * mode_config.mutex). Lock order: dev_lock -> lock.
+	 */
+	scoped_guard(mutex, dev_lock) {
+		scoped_guard(mutex, lock) {
+			if (connector->dev->enabled && connector_cfg->dynamic && connector_cfg->enabled)
+				to_remove = connector_cfg->connector;
+
+			vkms_config_destroy_connector(connector->config);
 
-	scoped_guard(mutex, lock) {
-		vkms_config_destroy_connector(connector->config);
-		kfree(connector);
+			kfree(connector);
+		}
+
+		if (to_remove)
+			vkms_connector_hot_remove(to_remove);
 	}
 }
 
@@ -1322,24 +1514,82 @@ static int connector_possible_encoders_allow_link(struct config_item *src,
 						  struct config_item *target)
 {
 	struct vkms_configfs_connector *connector;
+	struct vkms_config_connector *connector_cfg;
 	struct vkms_configfs_encoder *encoder;
+	struct vkms_connector *vkms_conn = NULL;
+	struct drm_encoder *drm_encoder = NULL;
 	int ret;
 
 	if (target->ci_type != &encoder_item_type)
 		return -EINVAL;
 
 	connector = connector_possible_encoders_item_to_vkms_configfs_connector(src);
+	connector_cfg = connector->config;
 	encoder = encoder_item_to_vkms_configfs_encoder(target);
 
-	scoped_guard(mutex, &connector->dev->config->lock) {
-		if (connector->dev->enabled)
-			return -EBUSY;
+	/*
+	 * Take dev_lock around the whole section (mandatory lock order:
+	 * dev_lock -> mode_config.mutex -> config->lock, see struct
+	 * vkms_config). connector_cfg->connector is only assigned by
+	 * connector_enabled_store() after the hot-add, while holding
+	 * dev_lock, so holding dev_lock here closes the window where the
+	 * connector is enabled but connector->config->connector is still
+	 * NULL, and it keeps the connector and the device from being torn
+	 * down while the DRM-core attach below runs.
+	 */
+	scoped_guard(mutex, &connector->dev->config->dev_lock) {
+		/* Config-level work: xarray mutation under config->lock. */
+		scoped_guard(mutex, &connector->dev->config->lock) {
+			ret = vkms_config_connector_attach_encoder(connector->config,
+								   encoder->config);
+			if (ret)
+				return ret;
+
+			if (connector->dev->enabled && connector_cfg->enabled) {
+				if (!connector_cfg->dynamic) {
+					vkms_config_connector_detach_encoder(connector->config,
+									     encoder->config);
+					return -EBUSY;
+				}
+
+				/*
+				 * Defensive: connector->config->connector can be NULL
+				 * during the hot-add window of connector_enabled_store()
+				 * (that path holds dev_lock, so this cannot happen
+				 * here, but never dereference it unchecked).
+				 */
+				if (!connector->config->connector) {
+					vkms_config_connector_detach_encoder(connector->config,
+									     encoder->config);
+					return -EBUSY;
+				}
+
+				vkms_conn = connector->config->connector;
+				drm_encoder = encoder->config->encoder;
+			}
+		}
 
-		ret = vkms_config_connector_attach_encoder(connector->config,
-							   encoder->config);
+		/*
+		 * config->lock is released: run the DRM-core attach under
+		 * mode_config.mutex (taken by vkms_connector_hot_attach_encoder())
+		 * so that connector->encoder/possible_encoders are accessed
+		 * under the same lock as the atomic path. dev_lock stays held,
+		 * so the connector cannot be hot-removed in between; on failure
+		 * roll back the config-level attach under config->lock (no other
+		 * configfs operation can interleave while dev_lock is held).
+		 */
+		if (vkms_conn) {
+			ret = vkms_connector_hot_attach_encoder(vkms_conn, drm_encoder);
+			if (ret) {
+				scoped_guard(mutex, &connector->dev->config->lock)
+					vkms_config_connector_detach_encoder(connector->config,
+									     encoder->config);
+				return ret;
+			}
+		}
 	}
 
-	return ret;
+	return 0;
 }
 
 static void connector_possible_encoders_drop_link(struct config_item *src,
@@ -1347,18 +1597,40 @@ static void connector_possible_encoders_drop_link(struct config_item *src,
 {
 	struct vkms_configfs_connector *connector;
 	struct vkms_configfs_encoder *encoder;
+	struct vkms_connector *vkms_conn = NULL;
+	struct drm_encoder *drm_encoder = NULL;
 
 	connector = connector_possible_encoders_item_to_vkms_configfs_connector(src);
 	encoder = encoder_item_to_vkms_configfs_encoder(target);
 
-	scoped_guard(mutex, &connector->dev->config->lock) {
-		if (connector->dev->enabled && connector->config->dynamic &&
-		    connector->config->enabled && connector->config->connector)
-			vkms_connector_hot_detach_encoder(connector->config->connector,
-							  encoder->config->encoder);
+	/*
+	 * Take dev_lock as well (mandatory lock order: dev_lock ->
+	 * mode_config.mutex -> config->lock) so the enabled/connector reads
+	 * below cannot race the hot-add/hot-remove window of
+	 * connector_enabled_store(), and so the connector and the device
+	 * cannot be torn down while the DRM-core detach below runs.
+	 */
+	scoped_guard(mutex, &connector->dev->config->dev_lock) {
+		scoped_guard(mutex, &connector->dev->config->lock) {
+			if (connector->dev->enabled && connector->config->dynamic &&
+			    connector->config->enabled && connector->config->connector) {
+				vkms_conn = connector->config->connector;
+				drm_encoder = encoder->config->encoder;
+			}
 
-		vkms_config_connector_detach_encoder(connector->config,
-						     encoder->config);
+			vkms_config_connector_detach_encoder(connector->config,
+							     encoder->config);
+		}
+
+		/*
+		 * config->lock is released: run the DRM-core detach under
+		 * mode_config.mutex (taken by vkms_connector_hot_detach_encoder())
+		 * so that connector->encoder/possible_encoders are accessed
+		 * under the same lock as the atomic path. dev_lock stays held,
+		 * so the connector cannot be hot-removed in between.
+		 */
+		if (vkms_conn)
+			vkms_connector_hot_detach_encoder(vkms_conn, drm_encoder);
 	}
 }
 
@@ -1382,9 +1654,6 @@ static struct config_group *make_connector_group(struct config_group *group,
 	dev = child_group_to_vkms_configfs_device(group);
 
 	scoped_guard(mutex, &dev->config->lock) {
-		if (dev->enabled)
-			return ERR_PTR(-EBUSY);
-
 		connector = kzalloc_obj(*connector);
 		if (!connector)
 			return ERR_PTR(-ENOMEM);
@@ -1398,6 +1667,9 @@ static struct config_group *make_connector_group(struct config_group *group,
 			return ERR_PTR(ret);
 		}
 
+		vkms_config_connector_set_dynamic(connector->config, connector->dev->enabled);
+		vkms_config_connector_set_enabled(connector->config, !connector->dev->enabled);
+
 		config_group_init_type_name(&connector->group, name,
 					    &connector_item_type);
 

-- 
2.56.0

