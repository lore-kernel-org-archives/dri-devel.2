Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B36606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8NBXhR9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 381C510E88A;
	Fri, 25 Dec 2026 23:25:38 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82DE610E852
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:25:19 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f137ad46d4so1475620f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241118; x=1798845918; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
 b=c8NBXhR9lrAAlfkDrrQMjBhecnrSM7OD1ILBm18tUC2lBVpA6F3Vz6niXSvlXOPsgM
 ZrNNkHkEExrnyl4H/Mv2UeFrs2WZvlzqhVNLwu4jDpa7wC9jzi9HHjNAXhHtHo+moQHM
 b/sNgjSFZvmXI8Cof50tMJ5s8F1+1qyttC5ZypF4JcJHWtaTeep53eSCM4P+l/FmWEa/
 0wseujhhGabn1BSNqUQr3qZXswDqqyOtzk3G0V5fbMTiGPce9GETD5Q75Ha4bRsfUzgu
 j1zM37fi9STgOdCzKdmnhm1xvUJpK5A8NI2EX2+2oIYdLjL8SDnJhttHsFx/QHmSsQiJ
 EaIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241118; x=1798845918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
 b=sVHXg4a1cg4qEEaW64Uad9uTR/9SlIDkwQCOVM0QlqQ7+U73idCBPGNpTrdDAOmfVN
 bsNCgtTSaRsB0Rc7d+FWyEb9lEFS8smgZqEJCe1fEKWDlUYtmdvpd1OaJ0U5DZOIkQxY
 u9y8Ozs2Icc4ATztoqRpHahgXQFHoBo/xaEorYUUCof/Xzq3dAhsYz6/iDaoq2zHgvaI
 fAL2u4yGk8u8NuuYCQubZDKG/BJEikzmGJLaKZ0OikPLlvI0MOy1AutD2u7or5Yz10Sl
 Yh+1WXu7gPeGXDcBBUaX07FVXfFBPxiOPx8Vy7pbT1c4eoS59LrqzBNNnTyZCCp7VdFS
 NMdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcnAV+6CQNF9J1FxAjPhaDaE+zFeGZBxOVhl4tKIPMbqlT7cInOXmgTo1CBfz+39jtNvRpv5qndhY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXQQPGjbHD0/7Cx8Wc2qUePLFgDEWriS4YP3CPEFdav1Q5h0hV
 H7bclFb9ky41OO/Qz2RalOtKoQPTE3TOSI0o1BI64EKPDuOaRSyALhI=
X-Gm-Gg: AZFdTZcbPMsRNgIe3ygi0grqi/dHiwhIROIfEjvJ0M1YR7d18WgXStAfKrTt/QoXgYs
 utxyAZj89EZ+FedFRXISR3YWmL5dclx9REZqBkw4NEhxI6nVIrtaFiJDAC/2AXMcqBXqNY3n1yB
 K1HNzu/11RVOnZtorRcPVabZ5Fe7no2np7hPktLLtJybxrYQsCOVxRG87rKn1BkoXB8RQP22SY/
 tFE31PTqhd1/V8506CigHSf+JlMe0rCydeol2cZsmExANMwk89GGB1YTrvbzf/OW6ttBSgNZQeF
 we5zJel6FRvhtJhvzZ3yxmvtILa0dRc+2Qvgf0cpE2+O8hyxAnRwibnjuyJMoJkjt3f4/fR0DIQ
 kJmbwh+h32/i1J9NWFF6r9xQLsWkj9HGhjapwDYtvyPASX33KhDmpJD8AhG9kDnF6mlNhQv6kZH
 ISRGULwtJbfvU8iwm6ta0CDU+oEFEy3h3GmPMEl9pRqv3I7u5yr1VMJNUn7Jvg9FezhnvX+2HH/
 3rCiK5qwhnSWeKHXun3VsnyDIzlRM9+VqyA9WlKGa2sONE1fU9PVs7YNthglorqJaUGmAkUIPzw
 ubNe/wV/JgRZU6/3aIkhje+cVViF4c5o8d4IQzdXVVyM/qNZ1m1MQCddSmJJbHCo+WeKiZriRAS
 vroRmA6TLhirbvKiLDXSyW/bLMvCIgANkc9fEIyA=
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id
 ffacd0b85a97d-4effbcca405mr21697842f8f.43.1798241117842; 
 Fri, 25 Dec 2026 15:25:17 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:25:16 -0800 (PST)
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
Subject: [PATCH v4 3/5] drm/msm/dp: keep training pattern active until stream
 video is ready
Date: Sat, 26 Dec 2026 00:24:43 +0100
Message-ID: <20261225232445.23102-4-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
parts") introduced two regressions on DisplayPort re-plug:

1. msm_dp_display_prepare_link() always passed force_link_train = true
   after msm_dp_ctrl_on_link(), causing msm_dp_ctrl_prepare_stream_on()
   to immediately train the link a second time. Drop force_link_train so
   msm_dp_ctrl_prepare_stream_on() only retrains when channel
   equalization is lost. Also check the return value of
   drm_dp_dpcd_read_link_status() in msm_dp_ctrl_channel_eq_ok() and
   unwind the link if msm_dp_ctrl_prepare_stream_on() fails.

2. msm_dp_ctrl_prepare_stream_on() cleared DP_TRAINING_PATTERN_SET
   ~45 ms before msm_dp_ctrl_on_stream() enabled the pixel clock and
   switched REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO. During that
   gap the sink descrambler is re-enabled while the controller still
   transmits unscrambled training symbols, causing SST monitors to lose
   symbol lock.

Track active DPRX training-pattern state in ctrl->dprx_train_active and
clear DP_TRAINING_PATTERN_SET in msm_dp_ctrl_on_stream() right before
switching to DP_STATE_CTRL_SEND_VIDEO on the first active stream, or in
msm_dp_ctrl_off_link() on early teardown.

Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 30 +++++++++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  3 +--
 drivers/gpu/drm/msm/dp/dp_display.c | 11 +++++++----
 3 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c67c174e66a5..dd28a26300b9 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -153,6 +153,7 @@ struct msm_dp_ctrl_private {
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
 	bool mst_mode;
+	bool dprx_train_active;
 };
 
 static inline u32 msm_dp_read_ahb(const struct msm_dp_ctrl_private *ctrl, u32 offset)
@@ -1617,10 +1618,12 @@ static bool msm_dp_ctrl_train_pattern_set(struct msm_dp_ctrl_private *ctrl,
 	if (pattern && pattern != DP_TRAINING_PATTERN_4)
 		buf |= DP_LINK_SCRAMBLING_DISABLE;
 
-	if (dp_phy == DP_PHY_DPRX)
+	if (dp_phy == DP_PHY_DPRX) {
 		reg = DP_TRAINING_PATTERN_SET;
-	else
+		ctrl->dprx_train_active = (pattern != DP_TRAINING_PATTERN_DISABLE);
+	} else {
 		reg = DP_TRAINING_PATTERN_SET_PHY_REPEATER(dp_phy);
+	}
 
 	ret = drm_dp_dpcd_writeb(ctrl->aux, reg, buf);
 	return ret == 1;
@@ -2548,7 +2551,8 @@ static bool msm_dp_ctrl_channel_eq_ok(struct msm_dp_ctrl_private *ctrl)
 	u8 link_status[DP_LINK_STATUS_SIZE];
 	int num_lanes = ctrl->link->link_params.num_lanes;
 
-	drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+	if (drm_dp_dpcd_read_link_status(ctrl->aux, link_status) < 0)
+		return false;
 
 	return drm_dp_channel_eq_ok(link_status, num_lanes);
 }
@@ -2867,8 +2871,7 @@ static void msm_dp_ctrl_mst_stream_setup(struct msm_dp_ctrl_private *ctrl,
 }
 
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
-				  struct msm_dp_panel *panel,
-				  bool force_link_train)
+				  struct msm_dp_panel *panel)
 {
 	int ret = 0;
 	struct msm_dp_ctrl_private *ctrl;
@@ -2893,11 +2896,11 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 		}
 	}
 
-	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
-		msm_dp_ctrl_link_retrain(ctrl, panel);
-
-	/* stop txing train pattern to end link training */
-	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+	if (!msm_dp_ctrl_channel_eq_ok(ctrl)) {
+		ret = msm_dp_ctrl_link_retrain(ctrl, panel);
+		if (ret && ctrl->dprx_train_active)
+			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+	}
 
 	return ret;
 }
@@ -2951,6 +2954,10 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_mst_stream_setup(ctrl, panel, slots);
 
+	/* stop txing train pattern to end link training */
+	if (ctrl->dprx_train_active)
+		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
@@ -2994,6 +3001,9 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 	phy = ctrl->phy;
 
+	if (ctrl->dprx_train_active)
+		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_ctrl_mainlink_disable(ctrl);
 	msm_dp_ctrl_mst_config(ctrl, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 9478f127c6d3..c3d09c18ebfd 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -21,8 +21,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
 			  bool mst_active, const struct msm_dp_mst_slot_info *slots);
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
-				  struct msm_dp_panel *panel,
-				  bool force_link_train);
+				  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_pixel_clk(struct msm_dp_ctrl *msm_dp_ctrl, enum msm_dp_stream_id stream_id);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 503808940aba..c04672e61dbf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -648,7 +648,6 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 {
 	struct msm_dp_display_private *dp;
 	int rc = 0;
-	bool force_link_train = false;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
@@ -669,7 +668,6 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 
 	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
-		force_link_train = true;
 
 		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 		if (rc) {
@@ -679,9 +677,14 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		}
 	}
 
-	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
-	if (rc)
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel);
+	if (rc) {
+		if (!msm_dp_display->active_stream_mask) {
+			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+			msm_dp_ctrl_reinit_phy(dp->ctrl);
+		}
 		goto err_pm_put;
+	}
 
 	msm_dp_display->link_ready = true;
 
-- 
2.50.1

