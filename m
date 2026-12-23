Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E040606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=c52KqvLA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD2D510F921;
	Wed, 23 Dec 2026 12:41:03 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2CA310E38B
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029540;
 bh=h9LO2n1e9jubxJerDqldBJKnHdkg16n1AF70kAQbjBk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=c52KqvLAfC9Qk2rA0O0isfwLq/N/0c8WYQXbKmiYXPtbEzPfdJwg6q4RkkcgmJqdm
 nFmjeiGA+JFUAsUZUe/QBHZIz4FqtrR60TiR/1cgFnF0VBclfMlM8CbynnenaLYoA8
 TiPL77qTIqU6tR9wg7dHejJtU3mjoRF9mkAsMwkZuCk0QXF61BwBVlu0sITUiLlhhb
 KGHwv5z9KMbatY9CjzNUV1TWqv5rWdJjsy1ytl/Q6n+nHSnXD+G80Ml2WsNTdBXNe9
 fpGOLcW/Qys9G1WOvvyz5pLVz31c2OmqShjqzAyC58K3MrjXpWMnVCyqmdHd0/QdEo
 bG1AyXy6EAHMQ==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 99E8517E3CCD;
 Wed, 23 Dec 2026 13:39:00 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:53 +0200
Subject: [PATCH 25/27] drm/tests: hdmi_frl: Add coverage for the HDMI 2.1
 FRL helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-25-ec4c74878c2e@collabora.com>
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

The FRL related helpers are pure computations over the small set of
configurations the HDMI 2.1+ specification defines, which makes them
straightforward to cover directly rather than only through the DRM
connector side.

Add a test suite checking that:

- every configuration defined by the specification is accepted and its
  total bandwidth decomposes back into it, while combinations built out
  of otherwise valid rate and lane values are rejected

- a bandwidth not matching any configuration is rejected without
  touching the outputs

- the bandwidth range required to carry a mode is the lowest sufficient
  configuration paired with the highest one both ends allow, that the
  source and sink limits actually narrow it down, and that a mode
  exceeding the highest configuration or an empty capability window is
  reported as an error

- the SCDC rate fallback steps down to the next lower configuration, and
  fails for the lowest, invalid or unsupported ones

- the ACR N and CTS values in FRL mode match the recommended ones, and
  fall back to the optimal N value for unsupported FRL or sample rates

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/Makefile            |   1 +
 drivers/gpu/drm/tests/drm_hdmi_frl_test.c | 328 ++++++++++++++++++++++++++++++
 2 files changed, 329 insertions(+)

diff --git a/drivers/gpu/drm/tests/Makefile b/drivers/gpu/drm/tests/Makefile
index 42207df1d1c8..ee2f9b74276f 100644
--- a/drivers/gpu/drm/tests/Makefile
+++ b/drivers/gpu/drm/tests/Makefile
@@ -16,6 +16,7 @@ obj-$(CONFIG_DRM_KUNIT_TEST) += \
 	drm_format_test.o \
 	drm_framebuffer_test.o \
 	drm_gem_shmem_test.o \
+	drm_hdmi_frl_test.o \
 	drm_hdmi_state_helper_test.o \
 	drm_managed_test.o \
 	drm_mm_test.o \
diff --git a/drivers/gpu/drm/tests/drm_hdmi_frl_test.c b/drivers/gpu/drm/tests/drm_hdmi_frl_test.c
new file mode 100644
index 000000000000..944315d97d75
--- /dev/null
+++ b/drivers/gpu/drm/tests/drm_hdmi_frl_test.c
@@ -0,0 +1,328 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for the HDMI 2.1 FRL helpers
+ */
+
+#include <linux/hdmi.h>
+
+#include <drm/display/drm_hdmi_helper.h>
+#include <drm/display/drm_scdc_helper.h>
+
+#include <kunit/test.h>
+
+/*
+ * The FRL configurations defined by the HDMI 2.1+ specification, and the
+ * total bandwidth each of them provides.
+ */
+static const struct {
+	u8 rate_per_lane;
+	u8 lanes;
+	u32 gbps;
+} hdmi_frl_valid_configs[] = {
+	{  3, 3,  9 },
+	{  6, 3, 18 },
+	{  6, 4, 24 },
+	{  8, 4, 32 },
+	{ 10, 4, 40 },
+	{ 12, 4, 48 },
+	{ 16, 4, 64 },
+	{ 20, 4, 80 },
+	{ 24, 4, 96 },
+};
+
+/*
+ * Test that every rate/lane combination the specification defines is
+ * recognised, and that its bandwidth decomposes back into it.
+ */
+static void drm_test_hdmi_frl_config_roundtrip(struct kunit *test)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hdmi_frl_valid_configs); i++) {
+		u8 expected_rate = hdmi_frl_valid_configs[i].rate_per_lane;
+		u8 expected_lanes = hdmi_frl_valid_configs[i].lanes;
+		u32 gbps = hdmi_frl_valid_configs[i].gbps;
+		u8 rate_per_lane, lanes;
+		int ret;
+
+		KUNIT_EXPECT_TRUE_MSG(test,
+				      hdmi_is_valid_frl_config(expected_rate, expected_lanes),
+				      "%u Gbps x %u lanes rejected",
+				      expected_rate, expected_lanes);
+
+		ret = hdmi_frl_config_from_bandwidth(gbps, &rate_per_lane, &lanes);
+		KUNIT_EXPECT_EQ_MSG(test, ret, 0, "%u Gbps not decomposed", gbps);
+		KUNIT_EXPECT_EQ(test, rate_per_lane, expected_rate);
+		KUNIT_EXPECT_EQ(test, lanes, expected_lanes);
+	}
+}
+
+struct hdmi_frl_config_case {
+	const char *desc;
+	u8 rate_per_lane;
+	u8 lanes;
+};
+
+/*
+ * Test that rate/lane combinations outside the ones defined by the
+ * specification are rejected, even when both values are individually within
+ * the allowed range.
+ */
+static void drm_test_hdmi_is_valid_frl_config_invalid(struct kunit *test)
+{
+	const struct hdmi_frl_config_case *params = test->param_value;
+
+	KUNIT_EXPECT_FALSE(test,
+			   hdmi_is_valid_frl_config(params->rate_per_lane, params->lanes));
+}
+
+static const struct hdmi_frl_config_case hdmi_frl_config_invalid_tests[] = {
+	{ "zero",		 0,  0 },
+	{ "no-lanes",		 6,  0 },
+	{ "no-rate",		 0,  4 },
+	{ "3gbps-4lanes",	 3,  4 },
+	{ "8gbps-3lanes",	 8,  3 },
+	{ "12gbps-3lanes",	12,  3 },
+	{ "5gbps-4lanes",	 5,  4 },
+	{ "24gbps-3lanes",	24,  3 },
+	{ "above-max-rate",	32,  4 },
+	{ "above-max-lanes",	 6,  5 },
+};
+
+static void hdmi_frl_config_desc(const struct hdmi_frl_config_case *t, char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(hdmi_frl_config_invalid, hdmi_frl_config_invalid_tests,
+		  hdmi_frl_config_desc);
+
+struct hdmi_frl_bandwidth_case {
+	const char *desc;
+	u32 gbps;
+};
+
+/*
+ * Test that a total bandwidth not matching any of the configurations defined
+ * by the specification is rejected, and the outputs are left untouched.
+ */
+static void drm_test_hdmi_frl_config_from_bandwidth_invalid(struct kunit *test)
+{
+	const struct hdmi_frl_bandwidth_case *params = test->param_value;
+	u8 rate_per_lane = 0xff, lanes = 0xff;
+	int ret;
+
+	ret = hdmi_frl_config_from_bandwidth(params->gbps, &rate_per_lane, &lanes);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+	KUNIT_EXPECT_EQ(test, rate_per_lane, 0xff);
+	KUNIT_EXPECT_EQ(test, lanes, 0xff);
+}
+
+static const struct hdmi_frl_bandwidth_case hdmi_frl_bandwidth_invalid_tests[] = {
+	{ "zero",		0 },
+	{ "below-min",		8 },
+	{ "between-9-18",	12 },
+	{ "between-24-32",	25 },
+	{ "between-48-64",	56 },
+	{ "above-max",		100 },
+};
+
+static void hdmi_frl_bandwidth_desc(const struct hdmi_frl_bandwidth_case *t, char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(hdmi_frl_bandwidth_invalid, hdmi_frl_bandwidth_invalid_tests,
+		  hdmi_frl_bandwidth_desc);
+
+struct hdmi_frl_range_case {
+	const char *desc;
+	unsigned long long clock;
+	unsigned int source_max_gbps;
+	unsigned int sink_max_gbps;
+	int expected_ret;
+	unsigned int expected_min_gbps;
+	unsigned int expected_max_gbps;
+};
+
+/*
+ * Test that the FRL bandwidth range required to carry a mode is the lowest
+ * sufficient configuration paired with the highest one the source and the
+ * sink both allow, and that an unusable capability window is reported as
+ * such.
+ */
+static void drm_test_hdmi_frl_bandwidth_range_from_clock(struct kunit *test)
+{
+	const struct hdmi_frl_range_case *params = test->param_value;
+	unsigned int min_gbps = 0, max_gbps = 0;
+	int ret;
+
+	ret = hdmi_frl_bandwidth_range_from_clock(params->clock,
+						  params->source_max_gbps,
+						  params->sink_max_gbps,
+						  &min_gbps, &max_gbps);
+	KUNIT_EXPECT_EQ(test, ret, params->expected_ret);
+
+	if (params->expected_ret)
+		return;
+
+	KUNIT_EXPECT_EQ(test, min_gbps, params->expected_min_gbps);
+	KUNIT_EXPECT_EQ(test, max_gbps, params->expected_max_gbps);
+	KUNIT_EXPECT_LE(test, min_gbps, max_gbps);
+}
+
+/*
+ * 4K@60Hz has a 594 MHz pixel clock, which yields a 594 MHz TMDS character
+ * rate at 8 bpc and 891 MHz at 12 bpc.  The FRL bandwidth needed to carry
+ * those is 16.038 Gbps and 24.057 Gbps respectively.
+ */
+static const struct hdmi_frl_range_case hdmi_frl_range_tests[] = {
+	{ "4k60-8bpc",		594000000,  48, 48, 0, 18, 48 },
+	{ "4k60-12bpc",		891000000,  48, 48, 0, 32, 48 },
+	{ "sink-capped",	594000000,  48, 24, 0, 18, 24 },
+	{ "source-capped",	594000000,  24, 48, 0, 18, 24 },
+	{ "exact-fit",		666666666,  48, 48, 0, 18, 48 },
+	{ "just-above-fit",	666666667,  48, 48, 0, 24, 48 },
+	{ "mode-too-demanding",	891000000,  24, 24, -EINVAL },
+	{ "empty-window",	594000000,   8, 48, -EINVAL },
+	{ "beyond-max-config",	4000000000, 96, 96, -EINVAL },
+};
+
+static void hdmi_frl_range_desc(const struct hdmi_frl_range_case *t, char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(hdmi_frl_range, hdmi_frl_range_tests, hdmi_frl_range_desc);
+
+struct drm_scdc_lower_frl_case {
+	const char *desc;
+	u8 rate_per_lane;
+	u8 lanes;
+	bool expected_ret;
+	u8 expected_rate_per_lane;
+	u8 expected_lanes;
+};
+
+/*
+ * Test that the FRL rate fallback steps down to the next lower HDMI 2.1 FRL
+ * configuration, and that it fails for the lowest one, as well as for the
+ * invalid or unsupported configurations.
+ */
+static void drm_test_scdc_calc_lower_frl(struct kunit *test)
+{
+	const struct drm_scdc_lower_frl_case *params = test->param_value;
+	u8 rate_per_lane = 0, lanes = 0;
+	bool ret;
+
+	ret = drm_scdc_calc_lower_frl(params->rate_per_lane, params->lanes,
+				      &rate_per_lane, &lanes);
+	KUNIT_EXPECT_EQ(test, ret, params->expected_ret);
+
+	if (!params->expected_ret)
+		return;
+
+	KUNIT_EXPECT_EQ(test, rate_per_lane, params->expected_rate_per_lane);
+	KUNIT_EXPECT_EQ(test, lanes, params->expected_lanes);
+}
+
+static const struct drm_scdc_lower_frl_case drm_scdc_lower_frl_tests[] = {
+	{ "12x4",		12, 4, true, 10, 4 },
+	{ "10x4",		10, 4, true,  8, 4 },
+	{ "8x4",		 8, 4, true,  6, 4 },
+	{ "6x4",		 6, 4, true,  6, 3 },
+	{ "6x3",		 6, 3, true,  3, 3 },
+	{ "lowest",		 3, 3, false },
+	{ "off",		 0, 0, false },
+	{ "invalid-8x3",	 8, 3, false },
+	{ "invalid-12x0",	12, 0, false },
+	{ "unsupported-16x4",	16, 4, false },
+};
+
+static void drm_scdc_lower_frl_desc(const struct drm_scdc_lower_frl_case *t, char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_scdc_lower_frl, drm_scdc_lower_frl_tests,
+		  drm_scdc_lower_frl_desc);
+
+struct drm_hdmi_acr_frl_case {
+	const char *desc;
+	u8 frl_rate_per_lane;
+	unsigned int sample_rate;
+	unsigned int expected_n;
+	unsigned int expected_cts;
+};
+
+/*
+ * Test that the ACR N and CTS values in FRL mode match the recommended N and
+ * expected CTS values, including for the sample rate multiples, and that the
+ * recommended optimal N value is used for unsupported FRL or sample rates.
+ */
+static void drm_test_hdmi_acr_get_frl_n_cts(struct kunit *test)
+{
+	const struct drm_hdmi_acr_frl_case *params = test->param_value;
+	unsigned int n, cts;
+
+	drm_hdmi_acr_get_frl_n_cts(params->frl_rate_per_lane, params->sample_rate,
+				   &n, &cts);
+	KUNIT_EXPECT_EQ(test, n, params->expected_n);
+	KUNIT_EXPECT_EQ(test, cts, params->expected_cts);
+}
+
+static const struct drm_hdmi_acr_frl_case drm_hdmi_acr_frl_tests[] = {
+	{ "3gbps-32k",		 3,  32000, 4224, 171875 },
+	{ "3gbps-44k1",		 3,  44100, 5292, 156250 },
+	{ "3gbps-48k",		 3,  48000, 5760, 156250 },
+	{ "6gbps-32k",		 6,  32000, 4032, 328125 },
+	{ "6gbps-44k1",		 6,  44100, 5292, 312500 },
+	{ "6gbps-48k",		 6,  48000, 6048, 328125 },
+	{ "8gbps-32k",		 8,  32000, 4032, 437500 },
+	{ "8gbps-44k1",		 8,  44100, 3969, 312500 },
+	{ "8gbps-48k",		 8,  48000, 6048, 437500 },
+	{ "10gbps-32k",		10,  32000, 3456, 468750 },
+	{ "10gbps-44k1",	10,  44100, 3969, 390625 },
+	{ "10gbps-48k",		10,  48000, 5184, 468750 },
+	{ "12gbps-32k",		12,  32000, 3072, 500000 },
+	{ "12gbps-44k1",	12,  44100, 3969, 468750 },
+	{ "12gbps-48k",		12,  48000, 4752, 515625 },
+	{ "3gbps-88k2",		 3,  88200, 10584, 156250 },
+	{ "12gbps-192k",	12, 192000, 19008, 515625 },
+	{ "unlisted-rate",	16,  48000, 6144, 888889 },
+	{ "unlisted-fs",	 3,  22050, 2822, 166643 },
+};
+
+static void drm_hdmi_acr_frl_desc(const struct drm_hdmi_acr_frl_case *t, char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_hdmi_acr_frl, drm_hdmi_acr_frl_tests,
+		  drm_hdmi_acr_frl_desc);
+
+static struct kunit_case hdmi_frl_tests[] = {
+	KUNIT_CASE(drm_test_hdmi_frl_config_roundtrip),
+	KUNIT_CASE_PARAM(drm_test_hdmi_is_valid_frl_config_invalid,
+			 hdmi_frl_config_invalid_gen_params),
+	KUNIT_CASE_PARAM(drm_test_hdmi_frl_config_from_bandwidth_invalid,
+			 hdmi_frl_bandwidth_invalid_gen_params),
+	KUNIT_CASE_PARAM(drm_test_hdmi_frl_bandwidth_range_from_clock,
+			 hdmi_frl_range_gen_params),
+	KUNIT_CASE_PARAM(drm_test_scdc_calc_lower_frl,
+			 drm_scdc_lower_frl_gen_params),
+	KUNIT_CASE_PARAM(drm_test_hdmi_acr_get_frl_n_cts,
+			 drm_hdmi_acr_frl_gen_params),
+	{ }
+};
+
+static struct kunit_suite hdmi_frl_test_suite = {
+	.name		= "drm_hdmi_frl",
+	.test_cases	= hdmi_frl_tests,
+};
+
+kunit_test_suite(hdmi_frl_test_suite);
+
+MODULE_AUTHOR("Cristian Ciocaltea <cristian.ciocaltea@collabora.com>");
+MODULE_DESCRIPTION("KUnit test for the HDMI 2.1 FRL helpers");
+MODULE_LICENSE("GPL");

-- 
2.56.0

