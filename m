Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B964606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iWtL+C3I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B19B10E8F0;
	Thu, 31 Dec 2026 01:16:09 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 642FF10E8D4
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679717;
 bh=0vGtDuW1q64RVOXb2VVCzD1LJljj21mH3VJnwQJ6OVQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=iWtL+C3IDZwWUsFdbf1Oyu4gk2BURxFS7TrwnPd5Tir1W+zPK85Aino5k420t37bE
 RI5tc3wdAVd+jwxB8s/ifkuZ0k6IV51DCqMXmF9htyBafeEF1gq42UlhSJCqDmRwgY
 Hj3ZrPjD60+IVaHqh/F6SksweiOLqUhGJvuUrUYPinXt3c7crhDs/gmXpns0D4Hs3k
 XdQK/kuSzo3trHWDK72NaMo3SohWRQXQXGzENjkG54WE9A3q7zGjcaneS0UU3Almr6
 /jJO2mvadmZFrTs+IR+uYx94ALm8SDnGHoo2RLCeJIXl0ItkTeM9SWhcFRzIIr0G8F
 Yu/ht5u/nES5A==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id ECD6E17E0F9F;
 Thu, 31 Dec 2026 02:15:16 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:14 +0200
Subject: [PATCH 03/11] drm/connector: Add allm_mode property for HDMI Auto
 Low-Latency Mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-hdmi21-allm-v1-3-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
In-Reply-To: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Daniel Stone <daniel.stone@collabora.com>, 
 Marius Vlad <marius.vlad@collabora.com>, kernel@collabora.com, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an "allm_mode" enum connector property allowing userspace to control
when the source signals Auto Low-Latency Mode (ALLM) to the sink:

- "Auto" (default): follow Gaming VRR, as required by the HDMI 2.1
  specification, section 7.6.6
- "Disabled": never signal ALLM; may be rejected while Gaming VRR is
  enabled
- "Enabled": always signal ALLM

The property is attached automatically by drmm_connector_hdmi_init() for
controllers supporting HDMI 2.0 or later.  Although the ALLM bit was
only defined in HDMI 2.1, it is carried by the HF-VSIF, which was
introduced in HDMI 2.0 and does not depend on FRL.

Computing the effective ALLM state and emitting the HF-VSIF is handled
by the HDMI state helper in a follow-up patch.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 Documentation/gpu/drm-kms.rst       |   6 ++
 drivers/gpu/drm/drm_atomic.c        |   3 +
 drivers/gpu/drm/drm_atomic_uapi.c   |   4 ++
 drivers/gpu/drm/drm_connector.c     | 115 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/drm_crtc_internal.h |   2 +
 include/drm/drm_connector.h         |  42 +++++++++++++
 6 files changed, 172 insertions(+)

diff --git a/Documentation/gpu/drm-kms.rst b/Documentation/gpu/drm-kms.rst
index 8988fd64369b..82d02c977b7e 100644
--- a/Documentation/gpu/drm-kms.rst
+++ b/Documentation/gpu/drm-kms.rst
@@ -638,6 +638,12 @@ Variable Refresh Properties
 .. kernel-doc:: drivers/gpu/drm/drm_connector.c
    :doc: Variable refresh properties
 
+Auto Low-Latency Mode Properties
+--------------------------------
+
+.. kernel-doc:: drivers/gpu/drm/drm_connector.c
+   :doc: Auto Low-Latency Mode
+
 Cursor Hotspot Properties
 ---------------------------
 
diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
index 61381faf1186..ad7ffad2add1 100644
--- a/drivers/gpu/drm/drm_atomic.c
+++ b/drivers/gpu/drm/drm_atomic.c
@@ -1580,6 +1580,9 @@ void drm_atomic_connector_print_state(struct drm_printer *p,
 	drm_printf_indent(p, 1, "ycbcr_420_allowed=%d\n", connector->ycbcr_420_allowed);
 	drm_printf_indent(p, 1, "max_requested_bpc=%d\n", state->max_requested_bpc);
 	drm_printf_indent(p, 1, "colorspace=%s\n", drm_get_colorspace_name(state->colorspace));
+	if (connector->allm_mode_property)
+		drm_printf_indent(p, 1, "allm_mode=%s\n",
+				  drm_get_allm_mode_name(state->allm_mode));
 
 	if (connector->connector_type == DRM_MODE_CONNECTOR_HDMIA ||
 	    connector->connector_type == DRM_MODE_CONNECTOR_HDMIB) {
diff --git a/drivers/gpu/drm/drm_atomic_uapi.c b/drivers/gpu/drm/drm_atomic_uapi.c
index 139210b093e8..d8530c31ab2a 100644
--- a/drivers/gpu/drm/drm_atomic_uapi.c
+++ b/drivers/gpu/drm/drm_atomic_uapi.c
@@ -963,6 +963,8 @@ static int drm_atomic_connector_set_property(struct drm_connector *connector,
 						   fence_ptr);
 	} else if (property == connector->max_bpc_property) {
 		state->max_requested_bpc = val;
+	} else if (property == connector->allm_mode_property) {
+		state->allm_mode = val;
 	} else if (property == connector->privacy_screen_sw_state_property) {
 		state->privacy_screen_sw_state = val;
 	} else if (property == connector->broadcast_rgb_property) {
@@ -1050,6 +1052,8 @@ drm_atomic_connector_get_property(struct drm_connector *connector,
 		*val = 0;
 	} else if (property == connector->max_bpc_property) {
 		*val = state->max_requested_bpc;
+	} else if (property == connector->allm_mode_property) {
+		*val = state->allm_mode;
 	} else if (property == connector->privacy_screen_sw_state_property) {
 		*val = state->privacy_screen_sw_state;
 	} else if (property == connector->broadcast_rgb_property) {
diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 1af1fbb816b3..2f15da1b67b5 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -662,6 +662,19 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 	if (hdmi_funcs->max_bpc > 8)
 		drm_connector_attach_hdr_output_metadata_property(connector);
 
+	/*
+	 * Although the ALLM bit was only defined in HDMI 2.1, it's carried by
+	 * the HF-VSIF, which was introduced in HDMI 2.0 and doesn't depend on
+	 * FRL. Hence expose ALLM on any HDMI 2.0+ controller. Whether it's
+	 * actually signalled depends on the sink advertising support in its
+	 * HF-SCDB.
+	 */
+	if (hdmi_funcs->supported_hdmi_ver >= HDMI_VERSION_2_0) {
+		ret = drm_connector_attach_allm_mode_property(connector);
+		if (ret)
+			return ret;
+	}
+
 	ret = drm_connector_attach_color_format_property(connector,
 							 hdmi_funcs->supported_formats);
 	if (ret)
@@ -1284,6 +1297,27 @@ static const struct drm_prop_enum_list drm_content_type_enum_list[] = {
 	{ DRM_MODE_CONTENT_TYPE_GAME, "Game" },
 };
 
+static const struct drm_prop_enum_list drm_allm_mode_enum_list[] = {
+	{ DRM_ALLM_MODE_AUTO, "Auto" },
+	{ DRM_ALLM_MODE_DISABLED, "Disabled" },
+	{ DRM_ALLM_MODE_ENABLED, "Enabled" },
+};
+
+/**
+ * drm_get_allm_mode_name - return a string for an ALLM mode
+ * @allm_mode: ALLM mode to compute the name of
+ *
+ * Returns: the name of the ALLM mode, as exposed by the "allm_mode"
+ * connector property, or "(null)" if the mode is not valid.
+ */
+const char *drm_get_allm_mode_name(enum drm_allm_mode allm_mode)
+{
+	if (allm_mode >= ARRAY_SIZE(drm_allm_mode_enum_list))
+		return "(null)";
+
+	return drm_allm_mode_enum_list[allm_mode].name;
+}
+
 static const struct drm_prop_enum_list drm_panel_orientation_enum_list[] = {
 	{ DRM_MODE_PANEL_ORIENTATION_NORMAL,	"Normal"	},
 	{ DRM_MODE_PANEL_ORIENTATION_BOTTOM_UP,	"Upside Down"	},
@@ -2477,6 +2511,87 @@ int drm_connector_attach_vrr_capable_property(
 }
 EXPORT_SYMBOL(drm_connector_attach_vrr_capable_property);
 
+/**
+ * DOC: Auto Low-Latency Mode
+ *
+ * Auto Low-Latency Mode (ALLM) is an HDMI 2.1 feature that allows a source to
+ * instruct an ALLM-capable sink to switch into its low-latency presentation
+ * mode, commonly labelled "Game Mode" on TVs.
+ *
+ * This is useful, for example, when a source switches between movie content
+ * and interactive (gaming) content on the same display. The low-latency mode
+ * typically bypasses post-processing such as motion interpolation, which
+ * reduces latency but may also degrade the image quality on some sinks, hence
+ * users may prefer to keep it off.
+ *
+ * Userspace controls ALLM through a single connector property:
+ *
+ * "allm_mode":
+ *	Optional &drm_connector enum property that drivers attach with
+ *	drm_connector_attach_allm_mode_property(); called automatically from
+ *	drmm_connector_hdmi_init() for HDMI 2.0 or later controllers. It selects
+ *	when the source signals ALLM to the sink (see &enum drm_allm_mode):
+ *
+ *	"Auto":
+ *		The default. ALLM is signalled while Gaming VRR is enabled on
+ *		the sink, as required by the HDMI 2.1 specification, section
+ *		7.6.6, and is not signalled otherwise.
+ *	"Disabled":
+ *		ALLM is never signalled. Since this conflicts with the above
+ *		HDMI 2.1 requirement, combining this value with Gaming VRR may
+ *		be rejected at atomic check time.
+ *	"Enabled":
+ *		ALLM is always signalled.
+ *
+ *	"Auto" doesn't take the "content type" property into account. Userspace
+ *	implementing its own policy (e.g. signalling ALLM for fullscreen games)
+ *	should switch between "Auto" and "Enabled", and reserve "Disabled" for
+ *	honouring an explicit user preference.
+ *
+ *	ALLM is only signalled if the sink advertises support for it in its
+ *	HDMI Forum VSDB or SCDB; otherwise the property has no effect.
+ *	Userspace can detect sink support by parsing the EDID directly.
+ */
+
+/**
+ * drm_connector_attach_allm_mode_property - attach "allm_mode" property
+ * @connector: connector to attach the property on.
+ *
+ * Creates and attaches the "allm_mode" connector property, used by userspace
+ * to control Auto Low-Latency Mode on ALLM-capable HDMI sinks. The property
+ * defaults to %DRM_ALLM_MODE_AUTO. See the "Auto Low-Latency Mode" section
+ * above for the userspace contract.
+ *
+ * Drivers that create HDMI connectors via drmm_connector_hdmi_init() do not
+ * need to call this helper directly; the property is attached automatically if
+ * the controller supports HDMI 2.0 or later. Drivers attaching it manually
+ * must also act upon its changes, e.g. by using
+ * drm_atomic_helper_connector_hdmi_check().
+ *
+ * Returns:
+ * Zero on success, negative errno on failure.
+ */
+int drm_connector_attach_allm_mode_property(struct drm_connector *connector)
+{
+	struct drm_device *dev = connector->dev;
+	struct drm_property *prop;
+
+	if (connector->allm_mode_property)
+		return 0;
+
+	prop = drm_property_create_enum(dev, 0, "allm_mode",
+					drm_allm_mode_enum_list,
+					ARRAY_SIZE(drm_allm_mode_enum_list));
+	if (!prop)
+		return -ENOMEM;
+
+	connector->allm_mode_property = prop;
+	drm_object_attach_property(&connector->base, prop, DRM_ALLM_MODE_AUTO);
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_connector_attach_allm_mode_property);
+
 /**
  * drm_connector_attach_scaling_mode_property - attach atomic scaling mode property
  * @connector: connector to attach scaling mode property on.
diff --git a/drivers/gpu/drm/drm_crtc_internal.h b/drivers/gpu/drm/drm_crtc_internal.h
index f60216adcd31..dd530e654b32 100644
--- a/drivers/gpu/drm/drm_crtc_internal.h
+++ b/drivers/gpu/drm/drm_crtc_internal.h
@@ -38,6 +38,7 @@
 #include <linux/err.h>
 #include <linux/types.h>
 
+enum drm_allm_mode;
 enum drm_color_encoding;
 enum drm_color_range;
 enum drm_connector_force;
@@ -195,6 +196,7 @@ int drm_connector_set_obj_prop(struct drm_mode_object *obj,
 				    uint64_t value);
 int drm_connector_create_standard_properties(struct drm_device *dev);
 const char *drm_get_connector_force_name(enum drm_connector_force force);
+const char *drm_get_allm_mode_name(enum drm_allm_mode allm_mode);
 void drm_connector_free_work_fn(struct work_struct *work);
 struct drm_connector *drm_connector_find_by_fwnode(struct fwnode_handle *fwnode);
 
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index be7b4b4a12b6..b0524dd0ebc1 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -451,6 +451,31 @@ enum drm_hdmi_broadcast_rgb {
 const char *
 drm_hdmi_connector_get_broadcast_rgb_name(enum drm_hdmi_broadcast_rgb broadcast_rgb);
 
+/**
+ * enum drm_allm_mode - Auto Low-Latency Mode selection for a &drm_connector
+ *
+ * Values of the "allm_mode" connector property. Any value other than
+ * %DRM_ALLM_MODE_AUTO forces the ALLM state requested by userspace.
+ */
+enum drm_allm_mode {
+	/**
+	 * @DRM_ALLM_MODE_AUTO: ALLM is signalled to the sink while Gaming
+	 * VRR is enabled on it, and is not signalled otherwise.
+	 */
+	DRM_ALLM_MODE_AUTO = 0,
+
+	/**
+	 * @DRM_ALLM_MODE_DISABLED: ALLM is never signalled to the sink.
+	 * May be rejected while Gaming VRR is enabled on ALLM capable sinks.
+	 */
+	DRM_ALLM_MODE_DISABLED,
+
+	/**
+	 * @DRM_ALLM_MODE_ENABLED: ALLM is always signalled to the sink.
+	 */
+	DRM_ALLM_MODE_ENABLED,
+};
+
 /**
  * struct drm_monitor_range_info - Panel's Monitor range in EDID for
  * &drm_display_info
@@ -1278,6 +1303,12 @@ struct drm_connector_state {
 	 */
 	bool self_refresh_aware;
 
+	/**
+	 * @allm_mode: Auto Low-Latency Mode (ALLM) selection, controlled
+	 * by the "allm_mode" connector property.
+	 */
+	enum drm_allm_mode allm_mode;
+
 	/**
 	 * @picture_aspect_ratio: Connector property to control the
 	 * HDMI infoframe aspect ratio setting.
@@ -2481,6 +2512,16 @@ struct drm_connector {
 	 */
 	struct drm_property *vrr_capable_property;
 
+	/**
+	 * @allm_mode_property: Optional connector property used to control
+	 * Auto Low-Latency Mode (ALLM) on ALLM-capable HDMI sinks.
+	 *
+	 * Drivers attach it with drm_connector_attach_allm_mode_property().
+	 * Note this is called automatically from drmm_connector_hdmi_init()
+	 * for HDMI 2.0 or later controllers.
+	 */
+	struct drm_property *allm_mode_property;
+
 	/**
 	 * @colorspace_property: Connector property to set the suitable
 	 * colorspace supported by the sink.
@@ -2913,6 +2954,7 @@ int drm_connector_attach_scaling_mode_property(struct drm_connector *connector,
 					       u32 scaling_mode_mask);
 int drm_connector_attach_vrr_capable_property(
 		struct drm_connector *connector);
+int drm_connector_attach_allm_mode_property(struct drm_connector *connector);
 void drm_connector_attach_panel_type_property(struct drm_connector *connector);
 int drm_connector_attach_broadcast_rgb_property(struct drm_connector *connector);
 int drm_connector_attach_colorspace_property(struct drm_connector *connector);

-- 
2.56.0

