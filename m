Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0699606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=4fZt+vns
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E896B10F550;
	Mon, 21 Dec 2026 10:50:50 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C174F10F532
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:50:44 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c56bf0629c1so443415466b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797850243; x=1798455043; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9np2wC3PVTstKKUi29bKV4vkOyZwK9KvdU/mOoB15zM=;
 b=4fZt+vnst8Cksb/d1S+CUnsW99D5tGOrU5Ez9jCTwlg825kwQMH80PZ0i/pS6jXRKk
 B8D1sHjqwUgURfK6dwmDoZT0PtVxqNnAaCs9w8o3/WO/54tKJwbBfGvZqbp3sz7zSRo6
 LUfRsEEckEeZaCn+I124Pn9U51pcm88R55PTfUcyUOL1SPrmF/DPENrOGzwWUvt4R+e7
 tPizOcCCUmjkvObVYX8NiM0T7xuV0ggB21xZ3WrmZRJn47mkTpnCoucuARqtPZvrsxKr
 FLNalOje81leEGOrzqLzR6LxKaYstcK24ErI8vWKoTp7qnSisqr2JuQBaoz3RwUjfjXe
 LmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797850243; x=1798455043;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9np2wC3PVTstKKUi29bKV4vkOyZwK9KvdU/mOoB15zM=;
 b=pbB+LbDiV/L5wb49WeWz0rwAlWfmKSKKA3fTuDm5/COXim+9PHNw4xGvYOnWsRat1w
 SbkMSe4VbqsA/LccYHAfWjrc6/4+4gwcjc7Y2cto0Km4CEAOlgN/aT+3GF6YIc/fDT9m
 a9V/wfgb5ooXcoM6CH6ZQDqDVCXdz1LgX7YqPyU/gKwe+28B+sQgziyZL7vxDvDKHDd4
 uVJCYYt5FC3+Sx3kvEkibq5yGjU98SxCSiieK2s4gawCiKVz2KLdLzyGIeqQ+jYemtUb
 ehJIy49md49260jUr9Cg0tnFymO4yGk5zQ8aJx+tdGkQvsorLbS7YZV51vp1EnN7krIS
 I6Qw==
X-Gm-Message-State: AB4q+uEMnZFbjvmtL45OBVVJz7rKN6svSVBcVWxMB/6HJ1x4NEIlasZ9
 1wFbolCxKrNIJ0s4eeam00jUCQEJIiUntqQNTPePtckSVJV3LonWfxuRd0KlK3fOI4A=
X-Gm-Gg: AZFdTZc72J3Rn97b17Ga1R7buDkWfCfSn00eN3Wx+shGyHg2OYU+8+MZ5lwq46izzMf
 htEXZsgBfudFJbIVOAmVmdvJnh5GHioCBG03wKBzB95VXOsfZRsRym3dX5y0QelHa7n7mkDXqwD
 uDYe1X5G2L6V9777T+bMQF0R5xTib7i4sh+skNo9F6cqB9G+C/KTIYpvEn2JFRYkevfZh1fdTJR
 d5ku3C0eGw4QEO8i2hlpsb7xZOLDxC7LYWhpQSglVvrliTM/EokgK59AemaD6PrG63JrlTdkkU8
 6hbfJo1facW413wqmeyn+WEuOQymJl/B633LLU4ZI2sy5EgvZ+kAv61s+wullCMAp6csAsNAPzq
 onAWWrf+rN/EFR+0m8xUV5hgLOk7YPtSqmLKXZX4C0Fnj393RCOCOZmtogapERB8Vljfxg0NA9l
 0s/EcSq02lqCzQzdig8PVwrQa9FGdSVnmSOwbRcBVeAiBchLzS3etSeWy+7jz3wod5hS3OPwN/2
 YqUGMm/DiuYu0j9QMt/SmiGh7GZX2/RgFmLALmViDmKusi2UqGz6r6cd/qJRcIq59tq7+sv3eMB
 iuEj372mUnu6IayuIVMQbHdBCgEFoU3sWIDvhARUC0nnJBy/WV814ReMp/wi2gr69aYhZyk7Y2G
 ogy7ytgPOIzKapgxy1S0mPqtyyPc7X119
X-Received: by 2002:a17:907:948e:b0:c54:e227:3f69 with SMTP id
 a640c23a62f3a-c5991492d31mr471292166b.23.1797850243045; 
 Mon, 21 Dec 2026 02:50:43 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae.
 [86.98.194.229]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:50:42 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 14:50:26 +0400
Subject: [PATCH 3/3] drm/tests: hdmi: Cover sinks advertising high TMDS
 rates without SCDC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-hdmi-scdc-max-rate-v1-3-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6760; i=alchark@flipper.net;
 h=from:subject:message-id; bh=sHSxpPG8Z4FCoiESshjCie3af9zhdl1fdMWkNPGMlRA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstQeX93GzPGYTYGXdXmq+aZLSbskJW8kM7tXNGrPV
 mNdXuPcMZGFQYyLwVJMkWXutyW2U434Zu3y8PgKM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 GukY6xgxcHEKwFR7mDAyTFwbX/m0cqGnUbUOn09B75nQv7fs04+8q7U21Ly38JagDCPDzi7/I11
 z/r50ZGbkP5/uGfv4abrxXq/OZH7p4IQex3J2AA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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

A sink can claim a Max_TMDS_Character_Rate above 340MHz without SCDC,
and thus without the scrambling such rates need. Check that mode
validation drops the modes that need such rates even at 8 bpc, and that
the atomic check falls back to a bpc that keeps the rate at or below
340MHz.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 119 +++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
index b2e347863a77..8c9437911a73 100644
--- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
@@ -1733,6 +1733,83 @@ static void drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420(struct kunit
 	drm_modeset_acquire_fini(&ctx);
 }
 
+/*
+ * Test that if:
+ * - We have an HDMI connector supporting RGB only
+ * - The display advertises a max TMDS character rate above 340MHz, but
+ *   no SCDC, hence no scrambling
+ * - The chosen mode has a TMDS character rate within that max, but above
+ *   340MHz, in RGB/10bpc
+ * - The chosen mode has a TMDS character rate below 340MHz in RGB/8bpc
+ *
+ * Then we will pick the latter, as the former would need scrambling.
+ */
+static void drm_test_check_max_tmds_rate_bpc_fallback_no_scdc(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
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
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
+				10,
+				&dummy_connector_hdmi_funcs,
+				test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
+	info = &conn->display_info;
+	KUNIT_ASSERT_TRUE(test, info->is_hdmi);
+	KUNIT_ASSERT_EQ(test, info->max_tmds_clock, 600 * 1000);
+	KUNIT_ASSERT_FALSE(test, info->hdmi.scdc.scrambling.supported);
+
+	preferred = find_preferred_mode(conn);
+	KUNIT_ASSERT_NOT_NULL(test, preferred);
+	KUNIT_ASSERT_EQ(test, preferred->hdisplay, 2560);
+	KUNIT_ASSERT_EQ(test, preferred->vdisplay, 1440);
+
+	rate = drm_hdmi_compute_mode_clock(preferred, 10, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_ASSERT_GT(test, rate, HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
+	KUNIT_ASSERT_LT(test, rate, info->max_tmds_clock * 1000);
+
+	rate = drm_hdmi_compute_mode_clock(preferred, 8, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_ASSERT_LT(test, rate, HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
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
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.tmds_char_rate, preferred->clock * 1000);
+	KUNIT_EXPECT_FALSE(test, conn_state->hdmi.scrambler_needed);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
 /*
  * Test that if a driver supports only RGB, but the chosen mode can be
  * supported by the screen only in YUV420 output format, we end up with
@@ -2464,6 +2541,7 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_check_tests[] = {
 	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_yuv420),
 	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422),
 	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420),
+	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_no_scdc),
 	KUNIT_CASE(drm_test_check_driver_unsupported_fallback_yuv420),
 	KUNIT_CASE(drm_test_check_output_bpc_crtc_mode_changed),
 	KUNIT_CASE(drm_test_check_output_bpc_crtc_mode_not_changed),
@@ -2762,6 +2840,46 @@ static void drm_test_check_mode_valid_reject_max_clock(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, preferred->clock, 25200);
 }
 
+/*
+ * Test that drm_hdmi_connector_mode_valid() will reject modes needing a TMDS
+ * character rate above 340MHz if the display doesn't support SCDC, hence
+ * scrambling, even if it advertises a higher max TMDS character rate. Pass
+ * crafted EDID and verify that only modes up to 340MHz are kept.
+ */
+static void drm_test_check_mode_valid_reject_no_scdc(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_display_mode *mode, *preferred;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	int max_clock = 0;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
+				8,
+				&dummy_connector_hdmi_funcs,
+				test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	conn = &priv->connector;
+	KUNIT_ASSERT_EQ(test, conn->display_info.max_tmds_clock, 600 * 1000);
+	KUNIT_ASSERT_FALSE(test, conn->display_info.hdmi.scdc.scrambling.supported);
+
+	preferred = find_preferred_mode(conn);
+	KUNIT_ASSERT_NOT_NULL(test, preferred);
+	KUNIT_EXPECT_EQ(test, preferred->hdisplay, 2560);
+	KUNIT_EXPECT_EQ(test, preferred->vdisplay, 1440);
+	KUNIT_EXPECT_EQ(test, preferred->clock, 296800);
+
+	mutex_lock(&drm->mode_config.mutex);
+	list_for_each_entry(mode, &conn->modes, head)
+		max_clock = max(max_clock, mode->clock);
+	mutex_unlock(&drm->mode_config.mutex);
+
+	KUNIT_EXPECT_LE(test, max_clock * 1000ULL, HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
+}
+
 /*
  * Test that drm_hdmi_connector_mode_valid() will accept modes that require a
  * 4:2:0 chroma subsampling, even if said mode would violate maximum clock
@@ -2856,6 +2974,7 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_mode_valid_tests[] = {
 	KUNIT_CASE(drm_test_check_mode_valid_reject),
 	KUNIT_CASE(drm_test_check_mode_valid_reject_rate),
 	KUNIT_CASE(drm_test_check_mode_valid_reject_max_clock),
+	KUNIT_CASE(drm_test_check_mode_valid_reject_no_scdc),
 	KUNIT_CASE(drm_test_check_mode_valid_yuv420_only_max_clock),
 	KUNIT_CASE(drm_test_check_mode_valid_reject_yuv420_only_connector),
 	KUNIT_CASE(drm_test_check_mode_valid_accept_yuv420_also_connector_rgb),

-- 
2.56.1

