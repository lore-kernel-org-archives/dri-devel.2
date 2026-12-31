Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D706606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=l8JbeE7M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E74D510E8FB;
	Thu, 31 Dec 2026 01:16:23 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FCE710E8D9
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679723;
 bh=buiYtF6ynypUKbyBmuiJVa4XhYMOprGEjCZ1bXnmLnM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=l8JbeE7Mz1CH4rvD2QgZKm8NN4Brgn3+mzS5MaSgsaaEE7MSwhejy11sO5+BYscDI
 x0YDjxJ0orOx5lkg0/f7U2f8mkN1z79WTwzdA073nQzhSGoMa2OrZpZ/0BknvwEgTl
 rh/i7vf/S+Pldjdnuem3HFlCv6qZIMPU7F1vQpEFCsjHFTPkH3/U0eqWNTyyPTIC3B
 x5z0Oid0RpGQCcch8wTJpEJSQ/+1t+C51zUyN2gmZ2E3hLnd9Hd3HMPBy58Q1Qx9bU
 Q6kAhMCFZ7Mj8aUNeq2HpA5B60aeYXNegfSWzCUYWE29TAHfBBLblJ9j38QF75tq43
 DInFGi5kH9qtA==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3C17917E0FE4;
 Thu, 31 Dec 2026 02:15:23 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:22 +0200
Subject: [PATCH 11/11] drm/tests: bridge: Check allm_mode property exposure
 on HDMI bridges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-hdmi21-allm-v1-11-e7318ba37732@collabora.com>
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

Verify that HDMI bridge connectors expose the "allm_mode" property,
defaulting to "Auto", only when the bridge supports HDMI 2.0 or later.

To allow that, add drm_test_bridge_hdmi_init_ver(), a variant of
drm_test_bridge_hdmi_init() taking the supported HDMI version, along
with a set of bridge funcs providing the scrambler callbacks required by
HDMI 2.0 bridges.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/drm_bridge_test.c | 79 ++++++++++++++++++++++++++++++++-
 1 file changed, 77 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tests/drm_bridge_test.c b/drivers/gpu/drm/tests/drm_bridge_test.c
index 92f8be8c65dc..e095c756b146 100644
--- a/drivers/gpu/drm/tests/drm_bridge_test.c
+++ b/drivers/gpu/drm/tests/drm_bridge_test.c
@@ -152,6 +152,24 @@ static const struct drm_bridge_funcs drm_test_bridge_bus_fmts_funcs = {
 	.hdmi_clear_hdmi_infoframe	= dummy_clear_infoframe,
 };
 
+static int dummy_scrambler(struct drm_bridge *bridge)
+{
+	return 0;
+}
+
+static const struct drm_bridge_funcs drm_test_bridge_hdmi_2_0_funcs = {
+	.atomic_get_output_bus_fmts	= drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
+	.atomic_destroy_state		= drm_atomic_helper_bridge_destroy_state,
+	.atomic_duplicate_state		= drm_atomic_helper_bridge_duplicate_state,
+	.atomic_create_state		= drm_atomic_helper_bridge_create_state,
+	.hdmi_write_avi_infoframe	= dummy_write_infoframe,
+	.hdmi_write_hdmi_infoframe	= dummy_write_infoframe,
+	.hdmi_clear_avi_infoframe	= dummy_clear_infoframe,
+	.hdmi_clear_hdmi_infoframe	= dummy_clear_infoframe,
+	.hdmi_scrambler_enable		= dummy_scrambler,
+	.hdmi_scrambler_disable		= dummy_scrambler,
+};
+
 /**
  * struct fmt_tuple - a tuple of input/output MEDIA_BUS_FMT_*
  */
@@ -578,8 +596,10 @@ drm_test_bridge_chain_init(struct kunit *test, unsigned int num_bridges,
 }
 
 static struct drm_bridge_init_priv *
-drm_test_bridge_hdmi_init(struct kunit *test, const struct drm_bridge_funcs *funcs,
-			  unsigned int supported_formats, int max_bpc)
+drm_test_bridge_hdmi_init_ver(struct kunit *test,
+			      const struct drm_bridge_funcs *funcs,
+			      unsigned int supported_formats, int max_bpc,
+			      enum hdmi_version supported_hdmi_ver)
 {
 	struct drm_bridge_init_priv *priv;
 	struct drm_encoder *enc;
@@ -629,6 +649,7 @@ drm_test_bridge_hdmi_init(struct kunit *test, const struct drm_bridge_funcs *fun
 
 	bridge = &priv->test_bridge->bridge;
 	bridge->type = DRM_MODE_CONNECTOR_HDMIA;
+	bridge->supported_hdmi_ver = supported_hdmi_ver;
 	bridge->supported_formats = supported_formats;
 	bridge->max_bpc = max_bpc;
 	bridge->ops |= DRM_BRIDGE_OP_HDMI;
@@ -656,6 +677,14 @@ drm_test_bridge_hdmi_init(struct kunit *test, const struct drm_bridge_funcs *fun
 	return priv;
 }
 
+static struct drm_bridge_init_priv *
+drm_test_bridge_hdmi_init(struct kunit *test, const struct drm_bridge_funcs *funcs,
+			  unsigned int supported_formats, int max_bpc)
+{
+	return drm_test_bridge_hdmi_init_ver(test, funcs, supported_formats,
+					     max_bpc, HDMI_VERSION_UNKNOWN);
+}
+
 /*
  * Test that drm_bridge_get_current_state() returns the last committed
  * state for an atomic bridge.
@@ -903,10 +932,56 @@ static void drm_test_drm_bridge_helper_hdmi_output_bus_fmts(struct kunit *test)
 	kfree(out_bus_fmts);
 }
 
+/*
+ * Test that an HDMI 2.0 bridge connector, initialised through
+ * drmm_connector_hdmi_init(), exposes the "allm_mode" property, defaulting
+ * to "Auto".
+ */
+static void drm_test_drm_bridge_helper_hdmi_allm_property(struct kunit *test)
+{
+	struct drm_bridge_init_priv *priv;
+	struct drm_property *prop;
+	u64 val;
+	int ret;
+
+	priv = drm_test_bridge_hdmi_init_ver(test, &drm_test_bridge_hdmi_2_0_funcs,
+					     BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444), 8,
+					     HDMI_VERSION_2_0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, priv);
+
+	prop = priv->connector->allm_mode_property;
+	KUNIT_ASSERT_NOT_NULL(test, prop);
+
+	ret = drm_object_property_get_default_value(&priv->connector->base,
+						    prop, &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, DRM_ALLM_MODE_AUTO);
+	KUNIT_EXPECT_EQ(test, priv->connector->state->allm_mode,
+			DRM_ALLM_MODE_AUTO);
+}
+
+/*
+ * Test that an HDMI 1.4 bridge connector doesn't expose the "allm_mode"
+ * property.
+ */
+static void drm_test_drm_bridge_helper_hdmi_1_4_no_allm_property(struct kunit *test)
+{
+	struct drm_bridge_init_priv *priv;
+
+	priv = drm_test_bridge_hdmi_init_ver(test, &drm_test_bridge_bus_fmts_funcs,
+					     BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444), 8,
+					     HDMI_VERSION_1_4);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, priv);
+
+	KUNIT_EXPECT_NULL(test, priv->connector->allm_mode_property);
+}
+
 static struct kunit_case drm_bridge_helper_reset_crtc_tests[] = {
 	KUNIT_CASE(drm_test_drm_bridge_helper_reset_crtc_atomic),
 	KUNIT_CASE(drm_test_drm_bridge_helper_reset_crtc_atomic_disabled),
 	KUNIT_CASE(drm_test_drm_bridge_helper_hdmi_output_bus_fmts),
+	KUNIT_CASE(drm_test_drm_bridge_helper_hdmi_allm_property),
+	KUNIT_CASE(drm_test_drm_bridge_helper_hdmi_1_4_no_allm_property),
 	{ }
 };
 

-- 
2.56.0

