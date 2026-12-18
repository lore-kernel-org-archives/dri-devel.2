Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD89606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RzV6IoDc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E7E41139C7;
	Fri, 18 Dec 2026 18:32:52 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1FE91139C6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:32:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B97E9C0A2A6;
 Fri, 18 Dec 2026 18:33:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A17B76044E;
 Fri, 18 Dec 2026 18:32:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A0095103C1006; Fri, 18 Dec 2026 19:32:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618758; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=IJRjP16vhTjiJnTZ1Qv/YmYBmzwEnGS8Or1RMZfsYMU=;
 b=RzV6IoDcT4cZM13wRMyErFpw8X1zuOW+rGtB3Ifzgu8Bthq1ce1g+firM4ZDCRQyuYMCmK
 DP1sB3KPP+ak9nFi71q1I+Og/zqYu9HAS28GqWwR368/lSqrPVp4x8vvVymuNUGVV7xTMd
 EPBz8TyGKbzAzdhdGdhhOFuL6PcVh8sQFZ2jxNS5vkhdMXw3rshVO2gInppW8QuiZFl9qS
 I5fzf/p4zPCNO7TOEePgK0EOz7yNip0O341DfqXiL7qK2bZSPrdoxfuemu7ewPOeQ7DLA9
 nRqBr7lEMS4Q/hOd7xXMY6KfEBNlxZvQIOfRC4Ijj8D4ueswkh25y0biKmilNQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:25 +0100
Subject: [PATCH v8 36/42] drm/vkms: Introduce configfs for connector EDID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7233;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=BPyRNjUGlDKcbmNeSKkGGdA9r2i+Pd+2dHmpi9Igd+I=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs60o65Rw0vLJBJgDxmN6voJpQnZ9hLOUTJ8
 T5es7M+EjCJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKnXBAAj85lazGFD3nktJCSDbht/ffQED/CATF
 gSdvWyE7O7KO8nx1PoYIPXyt+IXBIH2Mae6X2nzLb0Nt0tbJ8+CR7mkwy7ay/7UwBz9DTeX+vtg
 CAtu2R1vK3uPSbWz5/n14Er0WrsPlYUSL29v45eeeowkyDje+97COlsEY/yek2A06W7Alykhzos
 xuxPbjY3Ryo+kVTYEbmDqjNqsTnKMWfRcezP+z56sNWmpFYnCLYk5NzffZDjEV3cBdY5a/0alPg
 +yZ60uqe3009BuXV45NLrIQsRng2VYXXsfT1TWs9b1/ufebt3kOztHizvuGeamYg52U4SO0e7LM
 a1iOynVro7/QESunst4lZeHxm6CVZlqts8CHIOgS9DrcGljnNNwlsHIEnfaXg4kfTpJk5RqxBCK
 hGKVqwLfLRqF8KXfWZHJs4zUVmrPfJ/yjOpRCbj3siwIz333JZVse9lzNXBfLb2z1kpNWBRjGg6
 jdVhXyNH8h74gS6yNlEsCfDaTtyaN7AvJAjTZrKPT92u0CcvM0yCqRFp5nZ30I/udy/8h0JiGiC
 2o35wKJt3qQYC/gca7CbrbWt9kUzSJXX9FzHzK29IYFv/zVy7nO0S9bxWfZ3B3AgarITfYrkWxx
 bS3o/j+FH8qXF79v2i3TZao84iLXOBqe6gVRmZtq7VLmkv6KcLfY=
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

Introduce new attributes to configure EDID of a connector:
- edid_enable - chose if the connector will have an EDID or not
- edid - raw edid content

Due to limitation of ConfigFS, the max len of EDID is PAGE_SIZE (4kB on
x86), it should be sufficient for many tests. One possible evolution is
using a ConfigFS blob to allow bigger EDID.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 Documentation/ABI/testing/configfs-vkms |  21 ++++++
 Documentation/gpu/vkms.rst              |   5 +-
 drivers/gpu/drm/vkms/vkms_configfs.c    | 117 ++++++++++++++++++++++++++++++++
 3 files changed, 142 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
index 672fe57effba..2e16053d518c 100644
--- a/Documentation/ABI/testing/configfs-vkms
+++ b/Documentation/ABI/testing/configfs-vkms
@@ -62,6 +62,27 @@ Description:
 	writing fails with -EACCES. See enum drm_colorspace for
 	the full list.
 
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/edid_enabled
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	Enable or disable EDID for this connector. Value:
+	1 - enabled, 0 - disabled. Changing it triggers a
+	connector hotplug if the device is enabled and the
+	connector status is not disconnected.
+
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/edid
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	Raw content of the EDID for this connector. Writing stores
+	the given bytes and triggers a connector hotplug if the
+	device is enabled and the connector status is not
+	disconnected; writing zero bytes clears the EDID. Reading
+	returns up to PAGE_SIZE bytes of the stored EDID. The EDID
+	is only used to generate connector modes when edid_enabled
+	is set.
+
 What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
 Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 11058b6e6250..2a3e175bf67b 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -137,7 +137,7 @@ Last but not least, create one or more connectors::
 
   sudo mkdir /config/vkms/my-vkms/connectors/connector0
 
-Connectors have 3 configurable attribute:
+Connectors have 5 configurable attribute:
 
 - status: Connection status: 1 connected, 2 disconnected, 3 unknown (same values
   as those exposed by the "status" property of a connector)
@@ -146,6 +146,9 @@ Connectors have 3 configurable attribute:
   If supported_colorspaces is not 0, the HDR_OUTPUT_METADATA will also be created.
   Value is a bitfield, 0x1 = NO_DATA, 0x2 = SMPTE_170M_YCC... see enum drm_colorspace
   for full list.
+- edid_enabled: Enable or not EDID for this connector. Some connectors may not have an
+  EDID but just a list of modes, this attribute allows to disable EDID property.
+- edid: Content of the EDID. Ignored if edid_enabled is not set
 
 
 To finish the configuration, link the different pipeline items::
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index 5b1409665692..3fb3c9f350bb 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -2,6 +2,7 @@
 #include <linux/cleanup.h>
 #include <linux/configfs.h>
 #include <linux/mutex.h>
+#include <linux/rcupdate.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 
@@ -1166,14 +1167,130 @@ static ssize_t connector_supported_colorspaces_show(struct config_item *item, ch
 	return sprintf(page, "%u\n", colorspaces);
 }
 
+static ssize_t connector_edid_enabled_show(struct config_item *item, char *page)
+{
+	struct vkms_configfs_connector *connector;
+	bool enabled;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->lock)
+		enabled = vkms_config_connector_get_edid_enabled(connector->config);
+
+	return sprintf(page, "%d\n", enabled);
+}
+
+static ssize_t connector_edid_enabled_store(struct config_item *item,
+					    const char *page, size_t count)
+{
+	struct vkms_configfs_connector *connector;
+	struct vkms_config_connector *connector_cfg;
+	struct vkms_device *vkmsdev;
+	bool enabled;
+	bool trigger_hotplug;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+	connector_cfg = connector->config;
+
+	if (kstrtobool(page, &enabled))
+		return -EINVAL;
+
+	scoped_guard(mutex, &connector->dev->config->dev_lock) {
+		scoped_guard(mutex, &connector->dev->config->lock) {
+			vkms_config_connector_set_edid_enabled(connector_cfg, enabled);
+
+			trigger_hotplug = connector->dev->enabled &&
+				vkms_config_connector_get_status(connector_cfg) !=
+				connector_status_disconnected;
+			vkmsdev = connector->dev->config->dev;
+		}
+
+		if (trigger_hotplug) {
+			if (!vkmsdev)
+				return -ENODEV;
+
+			vkms_trigger_connector_hotplug(vkmsdev);
+		}
+	}
+
+	return count;
+}
+
+static ssize_t connector_edid_show(struct config_item *item, char *page)
+{
+	struct vkms_configfs_connector *connector;
+	ssize_t ret = 0;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->lock)
+	{
+		struct vkms_config_edid *edid;
+		size_t copy_len;
+
+		/*
+		 * Pin the EDID blob while copying it to the userspace page;
+		 * the reference keeps the data alive even if it is replaced
+		 * concurrently.
+		 */
+		edid = vkms_config_connector_get_edid(connector->config);
+		if (edid && edid->edid_len > 0) {
+			copy_len = min_t(size_t, edid->edid_len, PAGE_SIZE);
+			memcpy(page, edid->edid, copy_len);
+			ret = copy_len;
+		}
+		vkms_config_edid_put(edid);
+	}
+
+	return ret;
+}
+
+static ssize_t connector_edid_store(struct config_item *item,
+				    const char *page, size_t count)
+{
+	struct vkms_configfs_connector *connector;
+	struct vkms_device *vkmsdev;
+	bool trigger_hotplug = false;
+	int ret;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->dev_lock)
+	{
+		scoped_guard(mutex, &connector->dev->config->lock) {
+			ret = vkms_config_connector_set_edid(connector->config, page, count);
+			if (ret)
+				return ret;
+
+			trigger_hotplug = connector->dev->enabled &&
+					  vkms_config_connector_get_status(connector->config) !=
+					  connector_status_disconnected;
+			vkmsdev = connector->dev->config->dev;
+		}
+
+		if (trigger_hotplug) {
+			if (!vkmsdev)
+				return -ENODEV;
+
+			vkms_trigger_connector_hotplug(vkmsdev);
+		}
+	}
+
+	return count;
+}
+
 CONFIGFS_ATTR(connector_, status);
 CONFIGFS_ATTR(connector_, type);
 CONFIGFS_ATTR_RO(connector_, supported_colorspaces);
+CONFIGFS_ATTR(connector_, edid_enabled);
+CONFIGFS_ATTR(connector_, edid);
 
 static struct configfs_attribute *connector_item_attrs[] = {
 	&connector_attr_status,
 	&connector_attr_type,
 	&connector_attr_supported_colorspaces,
+	&connector_attr_edid_enabled,
+	&connector_attr_edid,
 	NULL,
 };
 

-- 
2.56.0

