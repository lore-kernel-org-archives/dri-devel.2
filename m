Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27FE606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QIeJAxsg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F43C1139C2;
	Fri, 18 Dec 2026 18:32:32 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EB351139C2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:32:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 106FD4E41A28;
 Fri, 18 Dec 2026 18:32:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D25C86044E;
 Fri, 18 Dec 2026 18:32:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 21F15103C1ACF; Fri, 18 Dec 2026 19:32:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618737; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=aH+ZRwFlsYeCMMyNP9ffzTH+iN3dntLlHfi1QWbXf20=;
 b=QIeJAxsgRW2CQ8MyHtlgGythCyxfPhmRzzdYgd0i9yIA92mT2QOTKEoByo5kVQfjrf5c1o
 sBEB8R42VS+ycKmLvfkqPLVGfE9E1L/RhKCCACnMttAF6lE4reL5PSDzPJI8+HkgOJZ1dw
 1x8WrLd9eq1OBLH4JmUU847XOWyiyPkIGAPTMp4tFdczjVdi3BeCYv/FFzivbw1XAyRJ/K
 2m4pbJArPKQ9+UxIytufpkoXAY43xzf+dMCE276P1PZfN0/tu/9Qkeq7XpY3wiy2Hn6Ucx
 7sjIEkwav7bh9h3olniSqCcHacZAN2TupdgVQ+lfmPHJWalTKQMhoJJf2zeOzw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:22 +0100
Subject: [PATCH v8 33/42] drm/vkms: Introduce config for connector
 supported colorspace
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12103;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=IbxyhgZr7Qeiiu//k8SmGEJrnfA9OCwVexGinefQHqo=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs6XlCaFDpHxoNh8FhPg2sZ2dxmpAfl32CKk
 atlmvaP6ByJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKq8w//U3iZdeZKLrg5BzGJUA9yijCK2I1y+Eq
 A+9XI3y1jCswEjVpgW1Qbnyjhjd5auW2ZuX9PKbVi3Ikg/vpSz4QksMFH7ACzy8d0jtuMpuIC2Y
 0STwGS7IKHQT9alHc2fBR7zMSIqp2j5NTMIaiHtG984R6wM/wM9VTtxk4dHdpngHjIX0tCoKwE7
 PFOIU3o7n838RkhHjX3qBy5GPsMIFXupLs5g5twQG/F+6gfm8YlatD43qost5hRxbinZapOuZjg
 aUS7EoKZW9VMSGZ+6VelV5uHD+rUCNpuzS12Zf9AoF1PgrHRe/wsfjRfrg59KuIWHHhywBM8JcI
 tDsdwMwHk8Actf6peTW8djVi1TaVdo0HWy6wLlkguxslGIcpv5vkY3t0a2GdPw1/35Mnl+kU+zD
 N/fq0/EGf1sIMiu5DTPmWsSrlSiIEfzfXy25xvEU1WbGlBtW7/mwmUsqEN+IRCHJ0EhXsO0Q9A7
 eJ6ekqlo5J+uzTI9shD1byP1mNUp2U6qwUK3u36an4D3VZMGjgoXG8sRSAInKX6+3gMisdm5zxy
 89QXam2Q6astALm2GYWfZ3zKk0LYrf9wUwoiDsiOJKR7CDNqTEdsjJdS8VlEGzJNLu8LQn22g4E
 HZQyWyHINU3HZ4EH65x9U2kFxgkthrZN0wqH/Dr1l4iHIaTOH5FA=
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

To emulate some HDR features of displays, it is required to expose some
properties on HDMI, eDP and DP connectors.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/tests/vkms_config_test.c |  3 ++
 drivers/gpu/drm/vkms/vkms_config.c            | 64 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_config.h            | 41 ++++++++++++++---
 drivers/gpu/drm/vkms/vkms_connector.c         | 41 +++++++++++++++++
 drivers/gpu/drm/vkms/vkms_drv.c               | 29 ++++++++++++
 drivers/gpu/drm/vkms/vkms_drv.h               |  4 ++
 6 files changed, 176 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
index 656135973fac..d28f3a2d9d2d 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
@@ -238,6 +238,9 @@ static void vkms_config_test_default_config(struct kunit *test)
 		vkms_config_for_each_connector(config, connector_cfg) {
 			KUNIT_EXPECT_EQ(test, vkms_config_connector_get_type(connector_cfg),
 					DRM_MODE_CONNECTOR_VIRTUAL);
+			KUNIT_EXPECT_EQ(test,
+					vkms_config_connector_get_supported_colorspaces(connector_cfg),
+					0);
 		}
 	}
 
diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index 41e69d6502b1..67e0792c2178 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -472,6 +472,42 @@ static bool valid_connector_possible_encoders(const struct vkms_config *config)
 	return true;
 }
 
+static bool valid_connector_colorspaces(const struct vkms_config *config)
+{
+	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
+	struct vkms_config_connector *connector_cfg;
+
+	vkms_config_for_each_connector(config, connector_cfg) {
+		u32 colorspaces = vkms_config_connector_get_supported_colorspaces(connector_cfg);
+		u32 supported_colorspaces;
+
+		if (!colorspaces)
+			continue;
+
+		switch (connector_cfg->type) {
+		case DRM_MODE_CONNECTOR_HDMIA:
+		case DRM_MODE_CONNECTOR_HDMIB:
+			supported_colorspaces = DRM_MODE_HDMI_COLORSPACES;
+			break;
+		case DRM_MODE_CONNECTOR_DisplayPort:
+		case DRM_MODE_CONNECTOR_eDP:
+			supported_colorspaces = DRM_MODE_DP_COLORSPACES;
+			break;
+		default:
+			drm_info(dev,
+				 "Colorspaces are only supported on HDMI, DisplayPort and eDP connectors\n");
+			return false;
+		}
+
+		if (colorspaces & ~supported_colorspaces) {
+			drm_info(dev, "Colorspace value contains invalid bits\n");
+			return false;
+		}
+	}
+
+	return true;
+}
+
 bool vkms_config_is_valid(const struct vkms_config *config)
 {
 	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
@@ -549,6 +585,9 @@ bool vkms_config_is_valid(const struct vkms_config *config)
 	if (!valid_connector_possible_encoders(config))
 		return false;
 
+	if (!valid_connector_colorspaces(config))
+		return false;
+
 	return true;
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_is_valid);
@@ -647,6 +686,10 @@ static int vkms_config_show(struct seq_file *m, void *data)
 				   drm_get_connector_status_name(vkms_config_connector_get_status(connector_cfg)));
 			seq_printf(m, "\ttype=%s\n",
 				   drm_get_connector_type_name(vkms_config_connector_get_type(connector_cfg)));
+			seq_puts(m, "\tsupported colorspaces=");
+			show_bitfield(m, vkms_config_connector_get_supported_colorspaces(connector_cfg),
+				      drm_get_colorspace_name);
+			seq_puts(m, "\n");
 		}
 	}
 
@@ -1041,6 +1084,27 @@ void vkms_config_connector_put(struct vkms_config_connector *connector_cfg)
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_put);
 
+void vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
+				   int type)
+{
+	connector_cfg->type = type;
+
+	switch (type) {
+	case DRM_MODE_CONNECTOR_HDMIA:
+	case DRM_MODE_CONNECTOR_HDMIB:
+		connector_cfg->supported_colorspaces = DRM_MODE_HDMI_COLORSPACES;
+		break;
+	case DRM_MODE_CONNECTOR_DisplayPort:
+	case DRM_MODE_CONNECTOR_eDP:
+		connector_cfg->supported_colorspaces = DRM_MODE_DP_COLORSPACES;
+		break;
+	default:
+		connector_cfg->supported_colorspaces = 0;
+		break;
+	}
+}
+EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_set_type);
+
 void vkms_config_destroy_connector(struct vkms_config_connector *connector_cfg)
 {
 	/*
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index 9cf643875820..057c13386a8e 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -155,6 +155,10 @@ struct vkms_config_encoder {
  * @type: Store the type of connector using DRM_MODE_CONNECTOR_* values
  * @config: The vkms_config this connector belongs to
  * @status: Status (connected, disconnected...) of the connector
+ * @supported_colorspaces: Bitmask of all the supported colorspaces. Values
+ *                         are the sames as ones accepted by
+ *                         drm_mode_create_hdmi_colorspace_property() and
+ *                         drm_mode_create_dp_colorspace_property()
  * @possible_encoders: Array of encoders that can be used with this connector
  * @unlinked: Set when the connector was unlinked from config->connectors
  *            by vkms_config_destroy_connector()
@@ -172,6 +176,7 @@ struct vkms_config_connector {
 
 	int type;
 	enum drm_connector_status status;
+	u32 supported_colorspaces;
 	struct xarray possible_encoders;
 	bool unlinked;
 
@@ -295,6 +300,31 @@ DEFINE_FREE(vkms_config_put, struct vkms_config *, if (_T) vkms_config_put(_T));
  */
 void vkms_config_destroy(struct vkms_config *config);
 
+/**
+ * vkms_config_connector_set_supported_colorspaces() - Set the supported colorspaces for a connector
+ * @connector_cfg: Connector configuration to modify
+ * @supported_colorspaces: Bitmask of supported colorspaces (DRM_MODE_COLORIMETRY_*)
+ */
+static inline void
+vkms_config_connector_set_supported_colorspaces(struct vkms_config_connector *connector_cfg,
+						u32 supported_colorspaces)
+{
+	connector_cfg->supported_colorspaces = supported_colorspaces;
+}
+
+/**
+ * vkms_config_connector_get_supported_colorspaces() - Get the supported colorspaces for a connector
+ * @connector_cfg: Connector configuration to query
+ *
+ * Returns:
+ * Bitmask of supported colorspaces (DRM_MODE_COLORIMETRY_*)
+ */
+static inline u32
+vkms_config_connector_get_supported_colorspaces(const struct vkms_config_connector *connector_cfg)
+{
+	return connector_cfg->supported_colorspaces;
+}
+
 /**
  * vkms_config_get_device_name() - Return the name of the device
  * @config: Configuration to get the device name from
@@ -410,13 +440,12 @@ vkms_config_connector_get_type(const struct vkms_config_connector *connector_cfg
  * vkms_config_connector_set_type() - Set the connector type
  * @connector_cfg: Connector to set the type to
  * @type: New connector type
+ *
+ * Setting the type also derives supported_colorspaces: the full HDMI range
+ * for HDMI connectors, the full DP range for DisplayPort/eDP, none otherwise.
  */
-static inline void
-vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
-			       int type)
-{
-	connector_cfg->type = type;
-}
+void vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
+				    int type);
 
 /*
  * vkms_config_plane_get_default_rotation() - Get the default rotation for a plane
diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index 7264ca84f910..4ee982f62471 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -76,6 +76,43 @@ static void vkms_connector_static_cfg_release(struct drm_device *dev, void *res)
 	vkms_config_connector_put(connector->cfg);
 }
 
+/**
+ * vkms_connector_init - Common initialization for all vkms connectors
+ * @connector: Already allocated connector
+ * @connector_cfg: Configuration to apply
+ *
+ * Returns: 0 on success, errno on error
+ */
+static int __must_check vkms_connector_init(struct vkms_connector *connector,
+					    struct vkms_config_connector *connector_cfg)
+{
+	int ret = 0;
+
+	if (vkms_config_connector_get_supported_colorspaces(connector_cfg) &&
+	    (connector_cfg->type == DRM_MODE_CONNECTOR_HDMIA ||
+	     connector_cfg->type == DRM_MODE_CONNECTOR_HDMIB ||
+	     connector_cfg->type == DRM_MODE_CONNECTOR_DisplayPort ||
+	     connector_cfg->type == DRM_MODE_CONNECTOR_eDP)) {
+		struct vkms_device *vkmsdev = drm_device_to_vkms_device(connector->base.dev);
+
+		bool hdmi = connector_cfg->type == DRM_MODE_CONNECTOR_HDMIA ||
+			    connector_cfg->type == DRM_MODE_CONNECTOR_HDMIB;
+		connector->base.colorspace_property = hdmi ?
+			vkmsdev->hdmi_colorspace_property :
+			vkmsdev->dp_colorspace_property;
+
+		ret = drm_connector_attach_colorspace_property(&connector->base);
+		if (ret) {
+			connector->base.colorspace_property = NULL;
+
+			return ret;
+		}
+	}
+	drm_connector_attach_hdr_output_metadata_property(&connector->base);
+
+	return 0;
+}
+
 struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
 						  struct vkms_config_connector *connector_cfg)
 {
@@ -92,6 +129,10 @@ struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
 	if (ret)
 		return ERR_PTR(ret);
 
+	ret = vkms_connector_init(connector, connector_cfg);
+	if (ret)
+		return ERR_PTR(ret);
+
 	drm_connector_helper_add(&connector->base, &vkms_conn_helper_funcs);
 
 	connector->cfg = connector_cfg;
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 816fcf7af24b..b2daa27daa8d 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -156,6 +156,25 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	return vkms_output_init(vkmsdev);
 }
 
+static struct drm_property *vkms_create_colorspace_property(struct drm_device *dev,
+							   u32 supported_colorspaces)
+{
+	struct drm_prop_enum_list enum_list[DRM_MODE_COLORIMETRY_COUNT];
+	u32 colorspaces = supported_colorspaces | BIT(DRM_MODE_COLORIMETRY_DEFAULT);
+	int i, len = 0;
+
+	for (i = 0; i < DRM_MODE_COLORIMETRY_COUNT; i++) {
+		if (!(colorspaces & BIT(i)))
+			continue;
+		enum_list[len].type = i;
+		enum_list[len].name = drm_get_colorspace_name(i);
+		len++;
+	}
+
+	return drm_property_create_enum(dev, DRM_MODE_PROP_ENUM, "Colorspace",
+					enum_list, len);
+}
+
 static int __vkms_create(struct vkms_config *config)
 {
 	int ret;
@@ -212,6 +231,16 @@ static int __vkms_create(struct vkms_config *config)
 
 	vkms_config_register_debugfs(vkms_device);
 
+	vkms_device->hdmi_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
+						DRM_MODE_HDMI_COLORSPACES);
+	vkms_device->dp_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
+					      DRM_MODE_DP_COLORSPACES);
+	if (!vkms_device->hdmi_colorspace_property ||
+	    !vkms_device->dp_colorspace_property) {
+		ret = -ENOMEM;
+		goto out_devres;
+	}
+
 	ret = drm_dev_register(&vkms_device->drm, 0);
 	if (ret)
 		goto out_devres;
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index a14266529526..230a85ba8778 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -251,11 +251,15 @@ struct vkms_config_plane;
  * @drm: Base device in DRM
  * @faux_dev: Associated faux device
  * @config: Configuration used in this VKMS device
+ * @hdmi_colorspace_property: Shared colorspace property for HDMI connectors
+ * @dp_colorspace_property: Shared colorspace property for DP connectors
  */
 struct vkms_device {
 	struct drm_device drm;
 	struct faux_device *faux_dev;
 	const struct vkms_config *config;
+	struct drm_property *hdmi_colorspace_property;
+	struct drm_property *dp_colorspace_property;
 };
 
 /*

-- 
2.56.0

