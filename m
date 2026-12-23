Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4754B606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TukCXw5m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95E3D10F6AC;
	Wed, 23 Dec 2026 12:39:59 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76FC510F8D0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029542;
 bh=qg453s5AVI7pfv/iJjVtxYtLO6uc01FG+3d0df8qg/0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=TukCXw5m6qCtZKjnVxv3/ag/H5jsidWcRJ65xH7r4yOu5vyH9nqK68BVNGxp6A6r0
 4sx95tUjlEi3apburljINEM4H2R62/RkY1Gp4jFpE5FSQwmPYpSbBbUMAcQKY+TzL7
 4K99Hump3RpFfQzv8X36/BHCdPRE+hGhi0hUZFup4C+D1VHuxeqF1IqRaBp8fjP/MO
 xpRyui9451tIPtWqr5A/7EgfVWwwiLRIUCeq9p8i37TzKWsoGGO/rTdJmWlpHksjLU
 arzL5eoslKLZ2GXyneqfboTQ9KiGukdxm5nAUSoR6cFYz+7uXRyhxiwpPc1OdQH1hv
 YdIaES/cjX6Ig==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 1C6D117E3CD1;
 Wed, 23 Dec 2026 13:39:02 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:55 +0200
Subject: [PATCH 27/27] drm/tests: hdmi_state_helper: Cover HDMI 2.1 FRL
 rate negotiation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-27-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The existing FRL tests only exercise the case where both ends are
capable and the driver either accepts or rejects the bandwidth.  Cover
the remaining ways hdmi_clock_valid() can decide against FRL, all of
which have to end up driving the mode over plain TMDS at a lower bpc:

- the sink does not advertise any FRL capability
- the source does not implement the FRL callbacks
- the source FRL capability window tops out below what the mode
  requires

Add a further test where the source window is capped just above the
mode requirement, to check that the negotiated rate follows the source
limits rather than the higher rate the sink could take.

Since the source side limits are set up by the driver prior to
drmm_connector_hdmi_init(), let the test connectors provide them.

Also check how the preferred rate returned by the driver is handled: a
valid FRL configuration picked outside the offered range, either above
or below it, is clamped back into it, so that the link is neither driven
beyond what both ends support, nor unable to carry the mode, while a
rate not matching any FRL configuration is ignored in favor of the
highest one in the range.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 392 +++++++++++++++++++++
 1 file changed, 392 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
index ef7dcafa900c..79ca9b4e9f40 100644
--- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
@@ -364,6 +364,51 @@ accept_48gbps_connector_frl_rate_valid(const struct drm_connector *connector,
 	return MODE_OK;
 }
 
+/*
+ * Drivers are expected to keep their preferred rate within the range they
+ * are offered.  The first two deliberately pick a valid FRL configuration
+ * outside of it, to exercise the clamping performed by the helper, while
+ * the last one picks a rate not matching any FRL configuration, which is
+ * expected to be ignored.
+ */
+static enum drm_mode_status
+above_range_connector_frl_rate_valid(const struct drm_connector *connector,
+				     const struct drm_display_mode *mode,
+				     unsigned int min_frl_gbps,
+				     unsigned int max_frl_gbps,
+				     unsigned int *pref_frl_gbps)
+{
+	*pref_frl_gbps = HDMI_2_1_FRL_LANE_RATE_MAX_GBPS *
+			 HDMI_2_1_FRL_LANE_COUNT_MAX;
+
+	return MODE_OK;
+}
+
+static enum drm_mode_status
+below_range_connector_frl_rate_valid(const struct drm_connector *connector,
+				     const struct drm_display_mode *mode,
+				     unsigned int min_frl_gbps,
+				     unsigned int max_frl_gbps,
+				     unsigned int *pref_frl_gbps)
+{
+	*pref_frl_gbps = HDMI_2_1_FRL_LANE_RATE_MIN_GBPS *
+			 HDMI_2_1_FRL_LANE_COUNT_MIN;
+
+	return MODE_OK;
+}
+
+static enum drm_mode_status
+invalid_connector_frl_rate_valid(const struct drm_connector *connector,
+				 const struct drm_display_mode *mode,
+				 unsigned int min_frl_gbps,
+				 unsigned int max_frl_gbps,
+				 unsigned int *pref_frl_gbps)
+{
+	*pref_frl_gbps = min_frl_gbps - 1;
+
+	return MODE_OK;
+}
+
 static const struct drm_connector_hdmi_funcs accept_frl_connector_hdmi_funcs = {
 	.vendor = "Vendor",
 	.product = "Product",
@@ -3158,6 +3203,347 @@ static void drm_test_check_frl_reject_rate(struct kunit *test)
 	drm_modeset_acquire_fini(&ctx);
 }
 
+/*
+ * Helper for the tests below, which all drive a 4K@60Hz mode that only fits
+ * into the TMDS limits at 8 bpc, on a connector allowing up to 12 bpc.  The
+ * FRL path is therefore attempted first, and the outcome tells whether it
+ * was taken or not.
+ */
+static void check_frl_fallback_to_tmds(struct kunit *test,
+				       struct drm_atomic_helper_connector_hdmi_priv *priv)
+{
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *conn_state;
+	struct drm_display_info *info;
+	struct drm_display_mode *preferred;
+	unsigned long long rate;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	int ret;
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
+	info = &conn->display_info;
+	KUNIT_ASSERT_TRUE(test, info->is_hdmi);
+	KUNIT_ASSERT_GT(test, info->max_tmds_clock, 0);
+
+	preferred = find_preferred_mode(conn);
+	KUNIT_ASSERT_NOT_NULL(test, preferred);
+	KUNIT_ASSERT_FALSE(test, preferred->flags & DRM_MODE_FLAG_DBLCLK);
+
+	rate = drm_hdmi_compute_mode_clock(preferred, 12, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_ASSERT_GT(test, rate, info->max_tmds_clock * 1000);
+
+	rate = drm_hdmi_compute_mode_clock(preferred, 8, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_ASSERT_LT(test, rate, info->max_tmds_clock * 1000);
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
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	conn_state = conn->state;
+	KUNIT_ASSERT_NOT_NULL(test, conn_state);
+
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.output_bpc, 8);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.output_format, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.frl_rate_per_lane, 0);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.frl_lanes, 0);
+	KUNIT_EXPECT_TRUE(test, conn_state->hdmi.scrambler_needed);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+/*
+ * Test that if:
+ * - We have an HDMI connector supporting RGB only and up to 12 bpc
+ * - The chosen mode has a TMDS character rate higher than the display
+ *   supports in RGB/12bpc
+ * - The display does NOT advertise any HDMI 2.1 FRL capability
+ *
+ * Then the FRL path is not taken and the mode falls back to RGB/8bpc over
+ * plain TMDS.
+ */
+static void drm_test_check_frl_sink_unsupported(struct kunit *test)
+{
+	struct drm_connector_hdmi_funcs hdmi_funcs = accept_frl_connector_hdmi_funcs;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+
+	hdmi_funcs.max_bpc = 12;
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&hdmi_funcs,
+				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	KUNIT_ASSERT_EQ(test, priv->connector.display_info.hdmi.max_frl_rate_per_lane, 0);
+
+	check_frl_fallback_to_tmds(test, priv);
+}
+
+/*
+ * Test that if:
+ * - We have an HDMI connector supporting RGB only and up to 12 bpc
+ * - The chosen mode has a TMDS character rate higher than the display
+ *   supports in RGB/12bpc
+ * - The display supports HDMI 2.1 FRL with enough bandwidth
+ * - The source does NOT implement the FRL callbacks
+ *
+ * Then the FRL path is not taken and the mode falls back to RGB/8bpc over
+ * plain TMDS.
+ */
+static void drm_test_check_frl_source_unsupported(struct kunit *test)
+{
+	struct drm_connector_hdmi_funcs hdmi_funcs = accept_frl_connector_hdmi_funcs;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+
+	hdmi_funcs.max_bpc = 12;
+	hdmi_funcs.supported_hdmi_ver = HDMI_VERSION_2_0;
+	hdmi_funcs.frl_configure = NULL;
+	hdmi_funcs.frl_set_ltp = NULL;
+	hdmi_funcs.frl_tx_start = NULL;
+	hdmi_funcs.frl_tx_stop = NULL;
+	hdmi_funcs.frl_fallback_tmds = NULL;
+	hdmi_funcs.frl_rate_valid = NULL;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&hdmi_funcs,
+				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz_frl_48gbps);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	KUNIT_ASSERT_FALSE(test, drm_connector_hdmi_frl_supported(&priv->connector));
+	KUNIT_ASSERT_GT(test, priv->connector.display_info.hdmi.max_frl_rate_per_lane, 0);
+
+	check_frl_fallback_to_tmds(test, priv);
+}
+
+/*
+ * Test that if:
+ * - We have an HDMI connector supporting RGB only and up to 12 bpc
+ * - The chosen mode has a TMDS character rate higher than the display
+ *   supports in RGB/12bpc
+ * - The display supports HDMI 2.1 FRL with enough bandwidth
+ * - The source FRL capability window tops out below what the mode requires
+ *
+ * Then no FRL configuration can carry the mode and it falls back to
+ * RGB/8bpc over plain TMDS.
+ */
+static void drm_test_check_frl_source_rate_too_low(struct kunit *test)
+{
+	struct drm_connector_hdmi_funcs hdmi_funcs = accept_frl_connector_hdmi_funcs;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+
+	hdmi_funcs.max_bpc = 12;
+	hdmi_funcs.supported_frl_rate_per_lane = 6;
+	hdmi_funcs.supported_frl_lanes = 3;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&hdmi_funcs,
+				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz_frl_48gbps);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	KUNIT_ASSERT_EQ(test, priv->connector.hdmi.max_frl_rate_per_lane, 6);
+	KUNIT_ASSERT_EQ(test, priv->connector.hdmi.max_frl_lanes, 3);
+
+	check_frl_fallback_to_tmds(test, priv);
+}
+
+/*
+ * Test that if:
+ * - We have an HDMI connector supporting RGB only and up to 12 bpc
+ * - The chosen mode has a TMDS character rate higher than the display
+ *   supports in RGB/12bpc
+ * - The display supports HDMI 2.1 FRL with enough bandwidth
+ * - The source FRL capability window is capped just above what the mode
+ *   requires
+ *
+ * Then the mode is accepted at RGB/12bpc over the capped FRL rate, rather
+ * than the highest one the sink could take.
+ */
+static void drm_test_check_frl_source_rate_capped(struct kunit *test)
+{
+	struct drm_connector_hdmi_funcs hdmi_funcs = accept_frl_connector_hdmi_funcs;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *conn_state;
+	struct drm_display_mode *preferred;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	int ret;
+
+	hdmi_funcs.max_bpc = 12;
+	hdmi_funcs.supported_frl_rate_per_lane = 8;
+	hdmi_funcs.supported_frl_lanes = 4;
+	hdmi_funcs.frl_rate_valid = NULL;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&hdmi_funcs,
+				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz_frl_48gbps);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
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
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	conn_state = conn->state;
+	KUNIT_ASSERT_NOT_NULL(test, conn_state);
+
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.output_bpc, 12);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.frl_rate_per_lane, 8);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.frl_lanes, 4);
+	KUNIT_EXPECT_FALSE(test, conn_state->hdmi.scrambler_needed);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+struct drm_hdmi_frl_clamp_case {
+	const char *desc;
+	enum drm_mode_status (*frl_rate_valid)(const struct drm_connector *connector,
+					       const struct drm_display_mode *mode,
+					       unsigned int min_frl_gbps,
+					       unsigned int max_frl_gbps,
+					       unsigned int *pref_frl_gbps);
+	u8 max_rate_per_lane;
+	u8 max_lanes;
+	u8 expected_rate_per_lane;
+	u8 expected_lanes;
+};
+
+/*
+ * Test that if:
+ * - We have an HDMI connector supporting RGB only and up to 12 bpc
+ * - The chosen mode has a TMDS character rate higher than the display
+ *   supports in RGB/12bpc
+ * - The display supports HDMI 2.1 FRL with enough bandwidth
+ * - The driver provides a .frl_rate_valid callback picking a rate outside
+ *   the range it has been offered
+ *
+ * Then a valid FRL configuration is clamped back into that range, so that
+ * the link is neither under-provisioned for the mode, nor driven beyond
+ * what the source and the sink support, while an invalid one is ignored in
+ * favor of the highest rate in the range.
+ */
+static void drm_test_check_frl_rate_clamped(struct kunit *test)
+{
+	const struct drm_hdmi_frl_clamp_case *params = test->param_value;
+	struct drm_connector_hdmi_funcs hdmi_funcs = accept_frl_connector_hdmi_funcs;
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *conn_state;
+	struct drm_display_mode *preferred;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	int ret;
+
+	hdmi_funcs.max_bpc = 12;
+	hdmi_funcs.supported_frl_rate_per_lane = params->max_rate_per_lane;
+	hdmi_funcs.supported_frl_lanes = params->max_lanes;
+	hdmi_funcs.frl_rate_valid = params->frl_rate_valid;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				&hdmi_funcs,
+				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz_frl_48gbps);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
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
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	conn_state = conn->state;
+	KUNIT_ASSERT_NOT_NULL(test, conn_state);
+
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.output_bpc, 12);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.frl_rate_per_lane,
+			params->expected_rate_per_lane);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.frl_lanes, params->expected_lanes);
+	KUNIT_EXPECT_FALSE(test, conn_state->hdmi.scrambler_needed);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
+static const struct drm_hdmi_frl_clamp_case drm_hdmi_frl_clamp_tests[] = {
+	{
+		.desc = "above-max",
+		.frl_rate_valid = above_range_connector_frl_rate_valid,
+		.max_rate_per_lane = 10,
+		.max_lanes = 4,
+		.expected_rate_per_lane = 10,
+		.expected_lanes = 4,
+	},
+	{
+		.desc = "below-min",
+		.frl_rate_valid = below_range_connector_frl_rate_valid,
+		.max_rate_per_lane = 12,
+		.max_lanes = 4,
+		.expected_rate_per_lane = 8,
+		.expected_lanes = 4,
+	},
+	{
+		.desc = "invalid-ignored",
+		.frl_rate_valid = invalid_connector_frl_rate_valid,
+		.max_rate_per_lane = 12,
+		.max_lanes = 4,
+		.expected_rate_per_lane = 12,
+		.expected_lanes = 4,
+	},
+};
+
+static void drm_hdmi_frl_clamp_desc(const struct drm_hdmi_frl_clamp_case *t, char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_hdmi_frl_clamp, drm_hdmi_frl_clamp_tests, drm_hdmi_frl_clamp_desc);
+
 struct color_format_test_param {
 	enum drm_connector_color_format fmt;
 	enum drm_output_color_format expected;
@@ -3435,6 +3821,12 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_check_tests[] = {
 	KUNIT_CASE(drm_test_check_scrambler_needed_cleared),
 	KUNIT_CASE(drm_test_check_frl_rate_rgb_12bpc),
 	KUNIT_CASE(drm_test_check_frl_no_rate_valid_func),
+	KUNIT_CASE(drm_test_check_frl_sink_unsupported),
+	KUNIT_CASE(drm_test_check_frl_source_unsupported),
+	KUNIT_CASE(drm_test_check_frl_source_rate_too_low),
+	KUNIT_CASE(drm_test_check_frl_source_rate_capped),
+	KUNIT_CASE_PARAM(drm_test_check_frl_rate_clamped,
+			 drm_hdmi_frl_clamp_gen_params),
 	KUNIT_CASE(drm_test_check_frl_reject_rate),
 	KUNIT_CASE_PARAM(drm_test_check_hdmi_color_format,
 			 check_hdmi_color_format_gen_params),

-- 
2.56.0

