Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E2C606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MGEX8Qg8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 386AC10E8DF;
	Thu, 31 Dec 2026 01:15:36 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FF9C10E8DF
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679722;
 bh=cI0Jrv4V+fArKi3y5lKavUeN+QwkPtAiH2n+46wagaY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=MGEX8Qg85X3MXdV5az2yFpts0fIMdCjQVmr5Dv8sbNcCFs8O3FAIvN+M4I3JhGEfG
 YAUD99e6pbPYjPctcyVss4TZaNcw32szFF6Jmh7gqx4YDgonLvI9NqU9TPcfcaMSxe
 fYGBrJcEH6ySp5CW8dKJQI6RyuEhnNNxOkw+Qy0LdjwKIhSChb5SVzPgPMK6A2sjms
 b9w4k7IavGuck7ZRzsExpYmgiEfoY57EVpoRk+We6CxK8cfvFzF2rMgiFnAeQgDOgM
 N30iZg8QUPDyt/Hosv+zbdO7gpUVYWE9tQ4xAg6UCmrqiVwng/4wHmQ1KA98zvIwtX
 UGMvz6MzuNGPA==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 6F5BB17E0FD6;
 Thu, 31 Dec 2026 02:15:22 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:21 +0200
Subject: [PATCH 10/11] drm/tests: hdmi: Add ALLM and AVI VIC override coverage
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-hdmi21-allm-v1-10-e7318ba37732@collabora.com>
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

Extend the HDMI state helper tests to cover the recently added ALLM and
HDMI 1.4b 4Kx2K AVI VIC override handling:

- "allm_mode" is exposed by HDMI 2.0 connectors and defaults to "Auto",
  while HDMI 1.4 connectors don't expose it and never signal ALLM.
- "allm_mode" is resolved against the sink ALLM support without
  requiring a modeset, and an HF-VSIF replaces the legacy HDMI VSIF when
  ALLM is signalled.
- An HF-VSIF on any of the four HDMI 1.4b 4Kx2K modes forces the AVI VIC
  to its CTA-861-G equivalent, while other modes keep their regular VIC.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 482 +++++++++++++++++++++
 1 file changed, 482 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
index 325ad781b531..458f6c0b7add 100644
--- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
@@ -20,6 +20,8 @@
 #include <drm/display/drm_hdmi_helper.h>
 #include <drm/display/drm_hdmi_state_helper.h>
 
+#include <linux/hdmi.h>
+
 #include "../drm_crtc_internal.h"
 
 #include <kunit/test.h>
@@ -538,6 +540,139 @@ static void drm_test_check_broadcast_rgb_crtc_mode_not_changed(struct kunit *tes
 	drm_modeset_acquire_fini(&ctx);
 }
 
+struct allm_mode_test_param {
+	const char *desc;
+	const unsigned char *edid;
+	size_t edid_len;
+	enum drm_allm_mode allm_mode;
+	bool expected_allm;
+};
+
+#define ALLM_PARAM(_desc, _edid, _mode, _allm)			\
+	{							\
+		.desc = _desc,					\
+		.edid = _edid,					\
+		.edid_len = ARRAY_SIZE(_edid),			\
+		.allm_mode = _mode,				\
+		.expected_allm = _allm,				\
+	}
+
+static const struct allm_mode_test_param allm_mode_params[] = {
+	ALLM_PARAM("auto",
+		   test_edid_hdmi_4k_h14b_vics_allm_vrr_max_600mhz,
+		   DRM_ALLM_MODE_AUTO, false),
+	ALLM_PARAM("auto, sink without ALLM",
+		   test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz,
+		   DRM_ALLM_MODE_AUTO, false),
+	ALLM_PARAM("disabled",
+		   test_edid_hdmi_4k_h14b_vics_allm_vrr_max_600mhz,
+		   DRM_ALLM_MODE_DISABLED, false),
+	ALLM_PARAM("disabled, sink without ALLM",
+		   test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz,
+		   DRM_ALLM_MODE_DISABLED, false),
+	ALLM_PARAM("enabled",
+		   test_edid_hdmi_4k_h14b_vics_allm_vrr_max_600mhz,
+		   DRM_ALLM_MODE_ENABLED, true),
+	ALLM_PARAM("enabled, sink without ALLM",
+		   test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz,
+		   DRM_ALLM_MODE_ENABLED, false),
+};
+
+KUNIT_ARRAY_PARAM_DESC(allm_mode, allm_mode_params, desc);
+
+/*
+ * Test the resolution of the "allm_mode" connector property against the sink
+ * capabilities:
+ *
+ * - "Auto" doesn't signal ALLM, as Gaming VRR isn't supported by the HDMI
+ *   state helper yet
+ * - "Disabled" never signals ALLM
+ * - "Enabled" signals ALLM to sinks advertising support for it
+ *
+ * When ALLM is signalled, an HF-VSIF with the ALLM bit set must replace the
+ * legacy HDMI VSIF. Since userspace doesn't expect "allm_mode" changes to
+ * require a modeset, the commit must pass the atomic check without allowing
+ * modesets.
+ */
+static void drm_test_check_allm_mode(struct kunit *test)
+{
+	const struct allm_mode_test_param *params = test->param_value;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_connector_hdmi_infoframe *infoframe;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *new_conn_state;
+	struct drm_atomic_commit *state;
+	struct drm_display_mode *preferred;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	int ret;
+
+	priv = __connector_hdmi_init(test,
+				     &scrambler_connector_hdmi_funcs,
+				     params->edid, params->edid_len);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
+	KUNIT_ASSERT_TRUE(test, conn->display_info.has_hdmi_infoframe);
+
+	preferred = find_preferred_mode(conn);
+	KUNIT_ASSERT_NOT_NULL(test, preferred);
+
+	drm_modeset_acquire_init(&ctx, 0);
+
+retry_conn_enable:
+	ret = drm_kunit_helper_enable_crtc_connector(test, drm,
+						     crtc, conn,
+						     preferred,
+						     &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_conn_enable;
+	}
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_FALSE(test, conn->state->hdmi.allm);
+
+	state = drm_kunit_helper_atomic_state_alloc(test, drm, &ctx);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
+	state->allow_modeset = false;
+
+retry_conn_state:
+	new_conn_state = drm_atomic_get_connector_state(state, conn);
+	if (PTR_ERR(new_conn_state) == -EDEADLK) {
+		drm_atomic_commit_clear(state);
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_conn_state;
+	}
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+	new_conn_state->allm_mode = params->allm_mode;
+
+	ret = drm_atomic_check_only(state);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	new_conn_state = drm_atomic_get_new_connector_state(state, conn);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+	KUNIT_EXPECT_EQ(test, new_conn_state->hdmi.allm, params->expected_allm);
+
+	infoframe = &new_conn_state->hdmi.infoframes.hdmi;
+	KUNIT_EXPECT_TRUE(test, infoframe->set);
+	if (params->expected_allm) {
+		KUNIT_EXPECT_EQ(test, infoframe->data.vendor.any.oui,
+				HDMI_FORUM_IEEE_OUI);
+		KUNIT_EXPECT_TRUE(test, infoframe->data.vendor.hdmi_forum.allm);
+	} else {
+		KUNIT_EXPECT_EQ(test, infoframe->data.vendor.any.oui,
+				HDMI_IEEE_OUI);
+	}
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
 /*
  * Test that for an HDMI connector, with an HDMI monitor, if the
  * Broadcast RGB property is set to auto with a mode that isn't the
@@ -2904,6 +3039,7 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_check_tests[] = {
 			 check_broadcast_rgb_cea_mode_yuv420_gen_params),
 	KUNIT_CASE(drm_test_check_broadcast_rgb_crtc_mode_changed),
 	KUNIT_CASE(drm_test_check_broadcast_rgb_crtc_mode_not_changed),
+	KUNIT_CASE_PARAM(drm_test_check_allm_mode, allm_mode_gen_params),
 	KUNIT_CASE(drm_test_check_disable_connector),
 	KUNIT_CASE(drm_test_check_hdmi_funcs_reject_rate),
 	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_rgb),
@@ -3089,6 +3225,38 @@ static void drm_test_check_tmds_char_value(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, conn_state->hdmi.tmds_char_rate, 0);
 }
 
+/*
+ * Test that the "allm_mode" property is exposed by HDMI 2.0 connectors and
+ * that its value out of reset is "Auto", i.e. ALLM is only signalled while
+ * Gaming VRR is active, unless userspace explicitly forces it on or off.
+ */
+static void drm_test_check_allm_mode_value(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_connector_state *conn_state;
+	struct drm_connector *conn;
+	u64 val;
+	int ret;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&scrambler_connector_hdmi_funcs,
+				test_edid_hdmi_1080p_rgb_max_200mhz);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	conn = &priv->connector;
+	KUNIT_ASSERT_NOT_NULL(test, conn->allm_mode_property);
+
+	ret = drm_object_property_get_default_value(&conn->base,
+						    conn->allm_mode_property,
+						    &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, DRM_ALLM_MODE_AUTO);
+
+	conn_state = conn->state;
+	KUNIT_EXPECT_EQ(test, conn_state->allm_mode, DRM_ALLM_MODE_AUTO);
+	KUNIT_EXPECT_FALSE(test, conn_state->hdmi.allm);
+}
+
 static struct kunit_case drm_atomic_helper_connector_hdmi_reset_tests[] = {
 	KUNIT_CASE(drm_test_check_broadcast_rgb_value),
 	KUNIT_CASE(drm_test_check_bpc_8_value),
@@ -3096,6 +3264,7 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_reset_tests[] = {
 	KUNIT_CASE(drm_test_check_bpc_12_value),
 	KUNIT_CASE(drm_test_check_format_value),
 	KUNIT_CASE(drm_test_check_tmds_char_value),
+	KUNIT_CASE(drm_test_check_allm_mode_value),
 	{ }
 };
 
@@ -3637,6 +3806,315 @@ static void drm_test_check_spd_infoframe(struct kunit *test)
 	drm_modeset_acquire_fini(&ctx);
 }
 
+struct h14b_4k_avi_vic_override_param {
+	const char *desc;
+	int hdisplay;
+	int vdisplay;
+	int vrefresh;
+	u8 expected_cta_vic;
+};
+
+static const struct h14b_4k_avi_vic_override_param h14b_4k_avi_vic_override_params[] = {
+	{ "hdmi_vic_1_3840x2160_at_30", 3840, 2160, 30, 95 },
+	{ "hdmi_vic_2_3840x2160_at_25", 3840, 2160, 25, 94 },
+	{ "hdmi_vic_3_3840x2160_at_24", 3840, 2160, 24, 93 },
+	{ "hdmi_vic_4_4096x2160_at_24", 4096, 2160, 24, 98 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(h14b_4k_avi_vic_override,
+		       h14b_4k_avi_vic_override_params, desc);
+
+static struct drm_display_mode *
+find_mode_by_size_rate(struct drm_connector *connector,
+		       int hdisplay, int vdisplay, int vrefresh)
+{
+	struct drm_device *drm = connector->dev;
+	struct drm_display_mode *mode, *match = NULL;
+
+	mutex_lock(&drm->mode_config.mutex);
+	list_for_each_entry(mode, &connector->modes, head) {
+		if (mode->hdisplay == hdisplay &&
+		    mode->vdisplay == vdisplay &&
+		    drm_mode_vrefresh(mode) == vrefresh) {
+			match = mode;
+			break;
+		}
+	}
+	mutex_unlock(&drm->mode_config.mutex);
+
+	return match;
+}
+
+/*
+ * Test that when an HF-VSIF is emitted for any one of the four HDMI 1.4b 4Kx2K
+ * modes (3840x2160@30, @25, @24 or 4096x2160@24), the AVI infoframe's
+ * video_code is overridden to the equivalent CTA-861-G VIC (95, 94, 93 or 98
+ * respectively), as required by the HDMI 2.1 specification.
+ *
+ * The h14b VICs test EDID carries an HDMI_VIC list (1..4) in its HDMI VSDB
+ * Extended HDMI Video block, so all four modes appear in the connector's mode
+ * list. Each parametrized run picks the mode corresponding to one HDMI VIC and
+ * asserts the expected CTA VIC.
+ */
+static void drm_test_check_h14b_4k_avi_vic_override_with_hf_vsif(struct kunit *test)
+{
+	const struct h14b_4k_avi_vic_override_param *param = test->param_value;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *new_conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_atomic_commit *state;
+	struct drm_display_mode *mode;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	int ret;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&scrambler_connector_hdmi_funcs,
+				test_edid_hdmi_4k_h14b_vics_allm_vrr_max_600mhz);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
+	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.allm);
+
+	mode = find_mode_by_size_rate(conn, param->hdisplay,
+				      param->vdisplay, param->vrefresh);
+	KUNIT_ASSERT_NOT_NULL(test, mode);
+
+	drm_modeset_acquire_init(&ctx, 0);
+
+retry_conn_enable:
+	ret = drm_kunit_helper_enable_crtc_connector(test, drm,
+						     crtc, conn,
+						     mode,
+						     &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_conn_enable;
+	}
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	state = drm_kunit_helper_atomic_state_alloc(test, drm, &ctx);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
+
+retry_crtc_state:
+	crtc_state = drm_atomic_get_crtc_state(state, crtc);
+	if (PTR_ERR(crtc_state) == -EDEADLK) {
+		drm_atomic_commit_clear(state);
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_crtc_state;
+	}
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_state);
+	crtc_state->mode_changed = true;
+
+	new_conn_state = drm_atomic_get_connector_state(state, conn);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+	new_conn_state->allm_mode = DRM_ALLM_MODE_ENABLED;
+
+	ret = drm_atomic_check_only(state);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	new_conn_state = drm_atomic_get_new_connector_state(state, conn);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+
+	/* HF-VSIF must be emitted with ALLM set. */
+	KUNIT_EXPECT_TRUE(test, new_conn_state->hdmi.infoframes.hdmi.set);
+	KUNIT_EXPECT_EQ(test,
+			new_conn_state->hdmi.infoframes.hdmi.data.vendor.any.oui,
+			HDMI_FORUM_IEEE_OUI);
+	KUNIT_EXPECT_TRUE(test,
+			  new_conn_state->hdmi.infoframes.hdmi.data.vendor.hdmi_forum.allm);
+
+	/* AVI VIC must carry the CTA-861-G equivalent. */
+	KUNIT_EXPECT_TRUE(test, new_conn_state->hdmi.infoframes.avi.set);
+	KUNIT_EXPECT_EQ(test,
+			new_conn_state->hdmi.infoframes.avi.data.avi.video_code,
+			param->expected_cta_vic);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+/*
+ * Test that enabling ALLM on a mode that is NOT one of the four HDMI 1.4b 4Kx2K
+ * modes must leave the AVI VIC untouched. The 640x480@60 mode advertised by the
+ * ALLM-capable test EDID (CTA-861 VIC 1) is not in the HDMI 1.4b 4Kx2K set, so
+ * drm_hdmi_cta_vic_from_h14b_4k_mode() returns 0 and no override is applied.
+ */
+static void drm_test_check_h14b_4k_avi_vic_unchanged_on_non_4k_mode(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *new_conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_atomic_commit *state;
+	struct drm_display_mode *mode;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	u8 baseline_vic;
+	int ret;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&scrambler_connector_hdmi_funcs,
+				test_edid_hdmi_4k_h14b_vics_allm_vrr_max_600mhz);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
+	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.allm);
+
+	mode = find_mode_by_size_rate(conn, 640, 480, 60);
+	KUNIT_ASSERT_NOT_NULL(test, mode);
+
+	drm_modeset_acquire_init(&ctx, 0);
+
+retry_conn_enable:
+	ret = drm_kunit_helper_enable_crtc_connector(test, drm,
+						     crtc, conn,
+						     mode,
+						     &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_conn_enable;
+	}
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	state = drm_kunit_helper_atomic_state_alloc(test, drm, &ctx);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
+
+retry_crtc_state:
+	crtc_state = drm_atomic_get_crtc_state(state, crtc);
+	if (PTR_ERR(crtc_state) == -EDEADLK) {
+		drm_atomic_commit_clear(state);
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_crtc_state;
+	}
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_state);
+	crtc_state->mode_changed = true;
+
+	new_conn_state = drm_atomic_get_connector_state(state, conn);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+	new_conn_state->allm_mode = DRM_ALLM_MODE_ENABLED;
+
+	ret = drm_atomic_check_only(state);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	new_conn_state = drm_atomic_get_new_connector_state(state, conn);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+
+	/* HF-VSIF must still be emitted (ALLM is requested and supported). */
+	KUNIT_EXPECT_TRUE(test, new_conn_state->hdmi.infoframes.hdmi.set);
+	KUNIT_EXPECT_EQ(test,
+			new_conn_state->hdmi.infoframes.hdmi.data.vendor.any.oui,
+			HDMI_FORUM_IEEE_OUI);
+
+	/*
+	 * The AVI VIC must equal whatever drm_match_cea_mode() returns for
+	 * this mode, with no h14b-4k override layered on top, i.e. CTA VIC 1
+	 * for 640x480@60.
+	 */
+	baseline_vic = drm_match_cea_mode(mode);
+	KUNIT_ASSERT_EQ(test, baseline_vic, 1);
+	KUNIT_EXPECT_TRUE(test, new_conn_state->hdmi.infoframes.avi.set);
+	KUNIT_EXPECT_EQ(test,
+			new_conn_state->hdmi.infoframes.avi.data.avi.video_code,
+			baseline_vic);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+/*
+ * Test that connectors of controllers supporting an HDMI version older than
+ * 2.0 don't expose the "allm_mode" property, and that ALLM is never signalled
+ * for them, even when requested through the connector state and supported by
+ * the sink.
+ */
+static void drm_test_check_allm_mode_hdmi_1_4(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *new_conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_atomic_commit *state;
+	struct drm_display_mode *mode;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	int ret;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&dummy_connector_hdmi_funcs,
+				test_edid_hdmi_4k_h14b_vics_allm_vrr_max_600mhz);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
+	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.allm);
+	KUNIT_EXPECT_NULL(test, conn->allm_mode_property);
+
+	mode = find_mode_by_size_rate(conn, 640, 480, 60);
+	KUNIT_ASSERT_NOT_NULL(test, mode);
+
+	drm_modeset_acquire_init(&ctx, 0);
+
+retry_conn_enable:
+	ret = drm_kunit_helper_enable_crtc_connector(test, drm,
+						     crtc, conn,
+						     mode,
+						     &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_conn_enable;
+	}
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	state = drm_kunit_helper_atomic_state_alloc(test, drm, &ctx);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
+
+retry_crtc_state:
+	crtc_state = drm_atomic_get_crtc_state(state, crtc);
+	if (PTR_ERR(crtc_state) == -EDEADLK) {
+		drm_atomic_commit_clear(state);
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_crtc_state;
+	}
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_state);
+	crtc_state->mode_changed = true;
+
+	new_conn_state = drm_atomic_get_connector_state(state, conn);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+	new_conn_state->allm_mode = DRM_ALLM_MODE_ENABLED;
+
+	ret = drm_atomic_check_only(state);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	new_conn_state = drm_atomic_get_new_connector_state(state, conn);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
+	KUNIT_EXPECT_FALSE(test, new_conn_state->hdmi.allm);
+
+	/* The legacy HDMI VSIF must still be used. */
+	KUNIT_EXPECT_TRUE(test, new_conn_state->hdmi.infoframes.hdmi.set);
+	KUNIT_EXPECT_EQ(test,
+			new_conn_state->hdmi.infoframes.hdmi.data.vendor.any.oui,
+			HDMI_IEEE_OUI);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
 static int reject_infoframe_write_infoframe(struct drm_connector *connector,
 					    const u8 *buffer, size_t len)
 {
@@ -4118,6 +4596,10 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_infoframes_tests[] = {
 	KUNIT_CASE(drm_test_check_reject_hdr_infoframe_bpc_8),
 	KUNIT_CASE(drm_test_check_reject_hdr_infoframe_bpc_10),
 	KUNIT_CASE(drm_test_check_reject_audio_infoframe),
+	KUNIT_CASE_PARAM(drm_test_check_h14b_4k_avi_vic_override_with_hf_vsif,
+			 h14b_4k_avi_vic_override_gen_params),
+	KUNIT_CASE(drm_test_check_h14b_4k_avi_vic_unchanged_on_non_4k_mode),
+	KUNIT_CASE(drm_test_check_allm_mode_hdmi_1_4),
 	{ }
 };
 

-- 
2.56.0

