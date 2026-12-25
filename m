Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF409606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnVOUXrJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3179710E87C;
	Fri, 25 Dec 2026 23:25:36 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 555D410E7FB
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:25:22 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso24008335e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241121; x=1798845921; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tYQU7X/Hj15Caqx0bOVD+mtzpjJPByf0SbGdL83uto4=;
 b=rnVOUXrJokjoh5htxsym6oxafBABxTb9fcJ01O+Ov9yFjYG9GtVneK4kfS0n3NwlaH
 7ls38ePoPWo1p9L6k4smKSOKSf096BiyosdTiwOhujfg4LYvMCdqDKVg9qBL00laDhz1
 tO8nZdgcBal61YV802/aS3qg/UIdph+l5vBOLcvwyAxtOi7KKWhTzTAx+AUH+ws5kZaf
 3VVEgRizWic4lSxlX7RP8Sxa9MIZ37crxJ1zWp7yPaec8FcyaoEUmBneBK1XWkooPI3b
 h+Qp/w1DGbaWdacZKuMs6f5Omw6C25MlKGhcCQro7DWNZtDp0DkdOTnrfBFBZe6xtDYS
 az6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241121; x=1798845921;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tYQU7X/Hj15Caqx0bOVD+mtzpjJPByf0SbGdL83uto4=;
 b=17JRhFGKMQyTgjTTYm3AqSzdfLmMQCvtczf0HX/lDMH9Weu7t8wmh+8eVBNMiuGuCt
 m6MZrywc5rP9/CPlB/nP2WGzqmpioT/6DAWZF8FBPtuTSdB0e59Crp/0tx3glNUBS4sw
 jtw6M55v4XGCOYoMqSARppNqeHT5w4rtwfG8fjwFwgWy3VfxMMn65T9u9xQ3qFhQbHia
 VuCMXxlQJ8rokVzPFFKklAg0YYlNaSyP4X06eC6V4exhw5IoT9zl9tvY+SOAqxdWhMIz
 tR/JwblSQbzX/KR0ckZxAN+g/zgKXk5XO3i8dUcF1WTDvgkb+6lnM/XPexJE2vG1+67h
 DMMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEphYRbsYonO9pKqa496m6+G90iPRuejZHa/PnqIWU/JvLV7BitLglhUvtzaBGrr35/ZWh5qDKtadY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHualcfCRTTJCq5qGuOM/o+3a3s1itYmtbfm8VIqF5E6zp9Um3G
 XfwlaUe5gz4Okt6DY415XGun20CzMIUPiUyWFkhCTZg0rxLqXY+SSpQ=
X-Gm-Gg: AZFdTZfX2NZd+CGLU9FBuDm2FcHP1po5/tMfuqKkHLIDH6Nj/UG0J7uMLnS4NbOWicy
 WPr6r4T2PS78+I32xZluoJ9BQIfZgvLz1GZIPmGXM1eANje0GfqWK0shDQItej8VYZKmn4qR+Sw
 mRwcajqymZFLeMq6Nqc/bABNZFeN8TNpJ9R7iY5mRhk/zAs7NJRQX0FFghlVTwNt1M6sNZXvQt6
 bTzyrHbg3gZA9tOCBlWRsg4Q/REsEvGTtTwfiphhhxROGQr/sJ5X5Vo1TEywxgOAi9YwJcMGFkb
 6DRXnGv3WYjrXwTa2sjY/xIPNX28s5SokdJ1qL8bXliv9XOnVhOgY5hZ3D89SMMjjafKTI0wSP4
 iA1Qr8n04K3oncugD/s5THv4AHdASm2qiOhMo9xiZSO9huBwE2zn6/KyIiEJBTeNAcJA9z+82Yg
 o8Rdpbz2WJyd10cKLVUrh5UWvkgRrHUph4M7IIZTgvGexsp2UHpBxwGDJhqC90G/vfjHxU7e0ll
 Fi+EsLCxVYxqp9wznQrLJEb8EaN+UGB8LCmtSJKiM1hTQFZDkGb6BHTPm8oxxweqByebPHGS51N
 cxyouzuZhiiVHuWBpc2mcV1LI1fMBvaiA7DuvONSDumWtDkMmVKdBhxh9JPBr1um7n15DRIV6oa
 BuPw8fynuoRY+qjUJ1Q==
X-Received: by 2002:a05:6000:2404:b0:4f1:5768:141c with SMTP id
 ffacd0b85a97d-4f15768162dmr5649591f8f.25.1798241120647; 
 Fri, 25 Dec 2026 15:25:20 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:25:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Stephen Boyd <swboyd@chromium.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 4/5] drm/msm/dp: reinit video_comp and guard stream state
 on link maintenance
Date: Sat, 26 Dec 2026 00:24:44 +0100
Message-ID: <20261225232445.23102-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_dp_ctrl_link_maintenance() waits on ctrl->video_comp without
reinitializing it first, so msm_dp_ctrl_wait4video_ready() returns
immediately on the completion left over from initial stream bring-up.
The same stale completion also affects PSR exit.

In addition, an IRQ_HPD link-maintenance or compliance training request
can arrive while video is not actively streaming (before
msm_dp_ctrl_on_stream(), during PSR, or after teardown), in MST mode, or
after unplug has cleared link_params. Running link maintenance in those
states times out on DP_STATE_CTRL_PUSH_IDLE, underflows lane count when
link_params are zeroed, or switches REG_DP_STATE_CTRL back to
DP_STATE_CTRL_SEND_VIDEO after the encoder has stopped.

Track the SST stream state in ctrl->stream_state (DP_STREAM_OFF,
DP_STREAM_IDLE while link maintenance has pushed idle, and DP_STREAM_ON
once video is running):
- Ignore DP_LINK_STATUS_UPDATED and DP_TEST_LINK_TRAINING when MST is
  active, stream_state is DP_STREAM_OFF, or link_params are zeroed, and
  only apply test link parameters when DP_TEST_LINK_TRAINING is handled.
- Allow a retry IRQ_HPD in DP_STREAM_IDLE to retrain and restore
  SEND_VIDEO without re-issuing PUSH_IDLE.
- Reinitialize ctrl->video_comp before retraining and on PSR exit, and
  clear DP_TRAINING_PATTERN_SET / REG_DP_STATE_CTRL on failure when no
  other stream is active.
- Serialize stream enable, post-enable, disable, and PSR transitions
  under dp->plugged_lock, and skip post-enable if enable fails.

Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 74 +++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_display.c | 21 +++++++-
 drivers/gpu/drm/msm/dp/dp_link.c    | 24 +++++++---
 drivers/gpu/drm/msm/dp/dp_link.h    |  1 +
 4 files changed, 108 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index dd28a26300b9..03e256a99e88 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -119,6 +119,12 @@ struct msm_dp_vc_tu_mapping_table {
 	u8 tu_size_minus1;
 };
 
+enum msm_dp_stream_state {
+	DP_STREAM_OFF = 0,
+	DP_STREAM_IDLE,
+	DP_STREAM_ON,
+};
+
 struct msm_dp_ctrl_private {
 	struct msm_dp_ctrl msm_dp_ctrl;
 	struct drm_device *drm_dev;
@@ -152,6 +158,7 @@ struct msm_dp_ctrl_private {
 	bool core_clks_on;
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
+	enum msm_dp_stream_state stream_state[DP_STREAM_MAX];
 	bool mst_mode;
 	bool dprx_train_active;
 };
@@ -547,6 +554,13 @@ void msm_dp_ctrl_push_idle(struct msm_dp_ctrl *msm_dp_ctrl)
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
+	if (ctrl->stream_state[DP_STREAM_0] != DP_STREAM_ON) {
+		ctrl->stream_state[DP_STREAM_0] = DP_STREAM_OFF;
+		return;
+	}
+
+	ctrl->stream_state[DP_STREAM_0] = DP_STREAM_OFF;
+
 	reinit_completion(&ctrl->idle_comp);
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_PUSH_IDLE);
 
@@ -570,6 +584,13 @@ void msm_dp_ctrl_push_vcpf(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel
 		return;
 	}
 
+	if (ctrl->stream_state[msm_dp_panel->stream_id] != DP_STREAM_ON) {
+		ctrl->stream_state[msm_dp_panel->stream_id] = DP_STREAM_OFF;
+		return;
+	}
+
+	ctrl->stream_state[msm_dp_panel->stream_id] = DP_STREAM_OFF;
+
 	if (msm_dp_panel->stream_id == DP_STREAM_0)
 		state |= DP_STATE_CTRL_DP0_PUSH_VCPF;
 	else if (msm_dp_panel->stream_id == DP_STREAM_1)
@@ -2162,8 +2183,10 @@ void msm_dp_ctrl_set_psr(struct msm_dp_ctrl *msm_dp_ctrl,
 		msm_dp_ctrl_psr_mainlink_enable(ctrl);
 
 		msm_dp_ctrl_psr_exit(ctrl);
+		reinit_completion(&ctrl->video_comp);
 		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
-		msm_dp_ctrl_wait4video_ready(ctrl);
+		if (!msm_dp_ctrl_wait4video_ready(ctrl))
+			ctrl->stream_state[panel->stream_id] = DP_STREAM_ON;
 		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
 	}
 }
@@ -2255,23 +2278,41 @@ static int msm_dp_ctrl_deinitialize_mainlink(struct msm_dp_ctrl_private *ctrl,
 static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 					struct msm_dp_panel *panel)
 {
-	int ret = 0;
+	enum msm_dp_stream_state state = ctrl->stream_state[panel->stream_id];
 	int training_step = DP_TRAINING_NONE;
+	int ret = 0;
 
-	msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+	if (ctrl->mst_mode || state == DP_STREAM_OFF ||
+	    !ctrl->link->link_params.num_lanes || !ctrl->link->link_params.rate)
+		return 0;
+
+	if (state == DP_STREAM_ON) {
+		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+		ctrl->stream_state[panel->stream_id] = DP_STREAM_IDLE;
+	}
 
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
 
+	reinit_completion(&ctrl->video_comp);
+
 	ret = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
-	if (ret)
+	if (ret) {
+		if (ctrl->dprx_train_active)
+			msm_dp_ctrl_clear_training_pattern(ctrl, panel,
+							   DP_PHY_DPRX);
 		goto end;
+	}
 
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
+	if (ret)
+		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
+	else
+		ctrl->stream_state[panel->stream_id] = DP_STREAM_ON;
 end:
 	return ret;
 }
@@ -2441,6 +2482,8 @@ void msm_dp_ctrl_off_pixel_clk(struct msm_dp_ctrl *msm_dp_ctrl, enum msm_dp_stre
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
+	ctrl->stream_state[stream_id] = DP_STREAM_OFF;
+
 	if (ctrl->stream_clks_on[stream_id]) {
 		clk_disable_unprepare(ctrl->pixel_clk[stream_id]);
 		ctrl->stream_clks_on[stream_id] = false;
@@ -2511,6 +2554,11 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 		}
 	}
 
+	if (ctrl->mst_mode ||
+	    ctrl->stream_state[panel->stream_id] == DP_STREAM_OFF ||
+	    !ctrl->link->link_params.num_lanes || !ctrl->link->link_params.rate)
+		return;
+
 	if (sink_request & DP_LINK_STATUS_UPDATED) {
 		if (msm_dp_ctrl_link_maintenance(ctrl, panel)) {
 			DRM_ERROR("LM failed: TEST_LINK_TRAINING\n");
@@ -2519,6 +2567,7 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	if (sink_request & DP_TEST_LINK_TRAINING) {
+		msm_dp_link_apply_test_link_params(ctrl->link);
 		msm_dp_link_send_test_response(ctrl->link);
 		if (msm_dp_ctrl_link_maintenance(ctrl, panel)) {
 			DRM_ERROR("LM failed: TEST_LINK_TRAINING\n");
@@ -2905,6 +2954,18 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	return ret;
 }
 
+static bool msm_dp_ctrl_any_stream_on(const struct msm_dp_ctrl_private *ctrl)
+{
+	int i;
+
+	for (i = 0; i < DP_STREAM_MAX; i++) {
+		if (ctrl->stream_state[i] == DP_STREAM_ON)
+			return true;
+	}
+
+	return false;
+}
+
 int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
 			  bool mst_active, const struct msm_dp_mst_slot_info *slots)
 {
@@ -2968,6 +3029,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	if (ret)
 		goto err_pclk;
 
+	ctrl->stream_state[panel->stream_id] = DP_STREAM_ON;
+
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
 		"mainlink %s\n", mainlink_ready ? "READY" : "NOT READY");
@@ -2975,6 +3038,9 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	return ret;
 
 err_pclk:
+	ctrl->stream_state[panel->stream_id] = DP_STREAM_OFF;
+	if (!msm_dp_ctrl_any_stream_on(ctrl))
+		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
 	msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
 	return ret;
 }
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c04672e61dbf..84f65656adee 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -703,6 +703,11 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 	int rc;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
+	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+		return -ENOTCONN;
+
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
 	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active,
@@ -722,6 +727,11 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	guard(mutex)(&dp->plugged_lock);
+
+	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+		return 0;
+
 	rate = dp->link->link_params.rate;
 
 	if (dp->audio_supported) {
@@ -759,6 +769,8 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)))
 		return 0;
 
@@ -953,6 +965,9 @@ void msm_dp_display_set_psr(struct msm_dp *msm_dp_display, bool enter)
 	}
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	guard(mutex)(&dp->plugged_lock);
+
 	msm_dp_ctrl_set_psr(dp->ctrl, dp->panel, enter);
 }
 
@@ -1582,8 +1597,10 @@ void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 
 	if (msm_dp_display->link_ready) {
 		rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
-		if (rc)
+		if (rc) {
 			DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+			return;
+		}
 
 		rc = msm_dp_display_post_enable(msm_dp_display);
 		if (rc) {
@@ -1613,6 +1630,8 @@ void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	guard(mutex)(&dp->plugged_lock);
+
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
 	 * case - the mainlink was never brought up and the stream was never
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index 34a91e194a12..d5b3d6c526e6 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.c
+++ b/drivers/gpu/drm/msm/dp/dp_link.c
@@ -741,9 +741,9 @@ static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link)
  * msm_dp_link_process_link_training_request() - processes new training requests
  * @link: Display Port link data
  *
- * This function will handle new link training requests that are initiated by
- * the sink. In particular, it will update the requested lane count and link
- * rate, and then trigger the link retraining procedure.
+ * This function checks for new link training requests initiated by the sink.
+ * The requested lane count and link rate are applied later via
+ * msm_dp_link_apply_test_link_params() when link maintenance runs.
  *
  * The function will return 0 if a link training request has been processed,
  * otherwise it will return -EINVAL.
@@ -759,13 +759,23 @@ static int msm_dp_link_process_link_training_request(struct msm_dp_link_private
 			link->request.test_link_rate,
 			link->request.test_lane_count);
 
-	link->msm_dp_link.link_params.num_lanes = link->request.test_lane_count;
-	link->msm_dp_link.link_params.rate =
-		drm_dp_bw_code_to_link_rate(link->request.test_link_rate);
-
 	return 0;
 }
 
+void msm_dp_link_apply_test_link_params(struct msm_dp_link *msm_dp_link)
+{
+	struct msm_dp_link_private *link;
+
+	if (!msm_dp_link)
+		return;
+
+	link = container_of(msm_dp_link, struct msm_dp_link_private,
+			    msm_dp_link);
+	msm_dp_link->link_params.num_lanes = link->request.test_lane_count;
+	msm_dp_link->link_params.rate =
+		drm_dp_bw_code_to_link_rate(link->request.test_link_rate);
+}
+
 bool msm_dp_link_send_test_response(struct msm_dp_link *msm_dp_link)
 {
 	struct msm_dp_link_private *link = NULL;
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 76125e9c07e9..8fcd47e39baf 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -112,6 +112,7 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 }
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
+void msm_dp_link_apply_test_link_params(struct msm_dp_link *msm_dp_link);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
 int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
-- 
2.50.1

