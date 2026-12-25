Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA86606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+zztJBY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E5AD10E8B4;
	Fri, 25 Dec 2026 23:30:14 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B5EC10E89C
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:29:53 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso26221115e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241392; x=1798846192; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LoLoS/v9NzKUZ/urzP/YB4Yp5P17LVZrnG+q4kIuEH8=;
 b=X+zztJBY3LrEUt9y8nVG4NcRRfWgfZgHuy7RquslrOWFwJW/39fxGGZADDhX4U8nMk
 D2QCYI0bDXrofz1VYF9jxItOlLVUFO/X/6Ew/PXdwgoYDiqICANpDc3aQaxBZf6vRTmP
 zmB+9WkSDe1jCEldsiyUD9xAe8tEiKyjMaDgtumrmV2bgNpbT/eBuYULfIaY0NPR9e8+
 FN1byh1Q4kXnPGFuOKTJA/Zfk0+5yoVWNfGEVjxbBJUX0oBW64oO1wLf6yqUXht51KVm
 IKCjRBv3TGIL+Ry2L//thYKSYisz7W8pBRDNWyUL9GAxYVpctwePwKvooSgQVCEv56xf
 2x9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241392; x=1798846192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LoLoS/v9NzKUZ/urzP/YB4Yp5P17LVZrnG+q4kIuEH8=;
 b=NDFSUBoebMxCi2dXz0gJcSCwmcFuRWt3XOsfhrZXDdHRTWKdmmXAGRnvLmFCMf572z
 vHWze2apLR2SADsoSwwmP31Pxj74f4hpGigqJkI/5ekcdHgPWGBYnZnyKfDervQt094X
 Az3Jhw52HFkfJ3ppv/sDDIhfiYK3zSz5clIh5ThQBaYC83vAm2272iVSpk8LUOdKwPv/
 tTQjdGUUH2r8h9jmx4yBkA3s6A+Bdzim0sPgBwwXjJdEh1LAk8fuVp2trmVxMi1r3Z6F
 ZI390AVyz0dooTHglitDE7MbG0b9avo3q+CRHfgqzaRGU+5kuqCTaA6xLjI2GTWq1tBg
 uUzg==
X-Forwarded-Encrypted: i=1;
 AL+hErFsliRVMw7yvHF05TTqKw4orQ+AniDVGQtXycFHQB0uGCt5C5gG+c9LfRTmc6l4DxqzYWMNTDp0Wvo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHg/kV7rTTuO6OCy4E+bl4LK87W1bHMfaRd8DKShkuIo4gJScLH
 5GEC39QQ6Ye/OXSlzHxH2JhXKfP6s4SJkulQz0zqRZb4gqazD6T9OaY=
X-Gm-Gg: AZFdTZeDghxuQRTwB7f2MVGBkEUvqUB4esHKBnJfNmUkAV2Ayvkjkprd6/7bXyd/iFV
 J669qGktIGBADEdmTXMc7HWfv4V+3Y0YgYRAIeSf+ohP6IVPo+D1fbj/1TbVE2Y71NQkye5y7Y0
 LF6Gl37hP9AoKcfzyIT5aUAqAnwaJpXQBziqDNRzVO5rFhY8kzhTxqlUhyP+SotGuG+MoWhX6fH
 6/eRaGCq2W+FOPtx9SanliPfN4Thdu06fP8fS4InZaShUuuxZnIEgEgIGee/wS+zJMIC07ZnJ3J
 3mYlVv9Rfyogv/wi0XJ3ZxA1pxjRgEKQevKKvTdglCwLQTcbJol9NgIcudnY65dgYsmuGsikoXD
 77iCH5EENxIgvsbDjmYtbQnxcIz8gOs7+L7fBqBe1DrUJuchmWyWI48M6Q+SiH9IOrkmkd88X/0
 u2jd/iGtEf+D8QoAT1o0G741+VTiOnY6yhZ6e5758KHcnb0eaLiNp2IEGlHMiEvF76ZKp5yqlWk
 0FNYDnsAnfsNzOZhkviuuwYUHJ1MRgsfVEvFAWxGeQFd0ABEY9n12BpStAZbN6lIIR7/8pIGdWp
 RUWYlxwFDlK/B7Fme3dQ8k22dKr1Eim2mKPQGTcavypWXEHlfiew8om1H9yJ36SkWALolqlI0p4
 GBlB7gHuPUkBpMG/a/Q==
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id
 5b1f17b1804b1-4bdcf85bb9bmr163527395e9.4.1798241391651; 
 Fri, 25 Dec 2026 15:29:51 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:29:51 -0800 (PST)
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
 Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 3/6] drm/msm/dp: keep PHY initialized while plugged across
 link unprepare
Date: Sat, 26 Dec 2026 00:29:33 +0100
Message-ID: <20261225232936.23323-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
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

When a DisplayPort output is disabled while the monitor stays plugged in
(such as DPMS off), msm_dp_display_unprepare() calls
msm_dp_display_host_phy_exit() whenever sink_count != 0. That leaves the
PHY uninitialized while dp->plugged and AUX transfers remain enabled, so
subsequent AUX reads from IRQ_HPD or connector detection time out. On
the sink_count == 0 path, msm_dp_ctrl_reinit_phy() and
msm_dp_ctrl_deinitialize_mainlink() also skipped msm_dp_ctrl_phy_reset(),
causing spurious DP_INTR_PLL_UNLOCKED interrupts.

Coordinate PHY lifecycle with link_ready under dp->plugged_lock:
- In msm_dp_display_unprepare() and on stream-prepare failure, replace
  the sink_count split and msm_dp_ctrl_reinit_phy() with a full
  host_phy_exit() + host_phy_init() cycle whenever dp->plugged or is_edp
  is set, and pulse msm_dp_ctrl_phy_exit()/init() in
  msm_dp_ctrl_deinitialize_mainlink().
- In msm_dp_hpd_unplug_handle(), only exit the PHY when !link_ready and
  !is_edp, and keep PHY init/exit balanced across runtime PM suspend and
  resume.
- Unwind phy_power_on() (and re-init the PHY so AUX stays powered) if
  enabling mainlink clocks fails, and gate mainlink teardown on
  ctrl->link_clks_on.

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 69 ++++++++++++++---------------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 55 ++++++++++++-----------
 3 files changed, 64 insertions(+), 61 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 03e256a99e88..a9010ffa41ad 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2078,15 +2078,28 @@ static int msm_dp_ctrl_enable_mainlink_clocks(struct msm_dp_ctrl_private *ctrl,
 	ctrl->phy_opts.dp.ssc = drm_dp_max_downspread(dpcd);
 
 	phy_configure(phy, &ctrl->phy_opts);
-	phy_power_on(phy);
+	ret = phy_power_on(phy);
+	if (ret) {
+		DRM_ERROR("Unable to power on phy. ret=%d\n", ret);
+		goto err_reinit_phy;
+	}
 
 	dev_pm_opp_set_rate(ctrl->dev, ctrl->link->link_params.rate * 1000);
 	ret = msm_dp_ctrl_link_clk_enable(&ctrl->msm_dp_ctrl);
-	if (ret)
+	if (ret) {
 		DRM_ERROR("Unable to start link clocks. ret=%d\n", ret);
+		phy_power_off(phy);
+		goto err_reinit_phy;
+	}
 
 	drm_dbg_dp(ctrl->drm_dev, "link rate=%d\n", ctrl->link->link_params.rate);
 
+	return 0;
+
+err_reinit_phy:
+	/* phy_power_off() powers down the AUX block; reinit PHY */
+	msm_dp_ctrl_phy_exit(&ctrl->msm_dp_ctrl);
+	msm_dp_ctrl_phy_init(&ctrl->msm_dp_ctrl);
 	return ret;
 }
 
@@ -2260,17 +2273,16 @@ static int msm_dp_ctrl_deinitialize_mainlink(struct msm_dp_ctrl_private *ctrl,
 
 	phy = ctrl->phy;
 
-	msm_dp_ctrl_mainlink_disable(ctrl);
-
-	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
-
-	msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
-
-	phy_power_off(phy);
+	if (ctrl->link_clks_on) {
+		msm_dp_ctrl_mainlink_disable(ctrl);
+		msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
+		msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
+		phy_power_off(phy);
+	}
 
 	/* aux channel down, reinit phy */
-	phy_exit(phy);
-	phy_init(phy);
+	msm_dp_ctrl_phy_exit(&ctrl->msm_dp_ctrl);
+	msm_dp_ctrl_phy_init(&ctrl->msm_dp_ctrl);
 
 	return 0;
 }
@@ -3045,19 +3057,6 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	return ret;
 }
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
-{
-	struct msm_dp_ctrl_private *ctrl;
-	struct phy *phy;
-
-	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
-	phy = ctrl->phy;
-
-	/* aux channel down, reinit phy */
-	phy_exit(phy);
-	phy_init(phy);
-}
-
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel)
 {
@@ -3067,19 +3066,19 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 	phy = ctrl->phy;
 
-	if (ctrl->dprx_train_active)
-		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
-
-	msm_dp_ctrl_mainlink_disable(ctrl);
-	msm_dp_ctrl_mst_config(ctrl, false);
-
-	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
+	if (ctrl->link_clks_on) {
+		if (ctrl->dprx_train_active)
+			msm_dp_ctrl_clear_training_pattern(ctrl, panel,
+							   DP_PHY_DPRX);
+		msm_dp_ctrl_mainlink_disable(ctrl);
+		msm_dp_ctrl_mst_config(ctrl, false);
+		msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
+		msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
+		phy_power_off(phy);
+	}
 
+	ctrl->dprx_train_active = false;
 	ctrl->mst_mode = false;
-
-	msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
-
-	phy_power_off(phy);
 }
 
 void msm_dp_ctrl_mst_timeslot_setup(struct msm_dp_ctrl *msm_dp_ctrl,
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index c3d09c18ebfd..29205291c5b3 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -57,7 +57,6 @@ void msm_dp_ctrl_core_clk_disable(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_enable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
 int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ed271d52f20d..fdaf91bcfbc9 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -523,8 +523,7 @@ static int msm_dp_hpd_unplug_handle_locked(struct msm_dp_display_private *dp)
 
 	msm_dp_aux_enable_xfers(dp->aux, false);
 
-	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (!dp->msm_dp_display.link_ready && !dp->msm_dp_display.is_edp)
 		msm_dp_display_host_phy_exit(dp);
 
 	dp->link->has_sink_count = false;
@@ -724,7 +723,9 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	if (rc) {
 		if (!msm_dp_display->active_stream_mask) {
 			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
-			msm_dp_ctrl_reinit_phy(dp->ctrl);
+			msm_dp_display_host_phy_exit(dp);
+			if (dp->plugged || msm_dp_display->is_edp)
+				msm_dp_display_host_phy_init(dp);
 		}
 		goto err_pm_put;
 	}
@@ -1450,10 +1451,9 @@ static int msm_dp_pm_runtime_suspend(struct device *dev)
 
 	disable_irq(dp->irq);
 
-	if (dp->msm_dp_display.is_edp) {
-		msm_dp_display_host_phy_exit(dp);
+	msm_dp_display_host_phy_exit(dp);
+	if (dp->msm_dp_display.is_edp)
 		msm_dp_aux_hpd_disable(dp->aux);
-	}
 	msm_dp_display_host_deinit(dp);
 
 	return 0;
@@ -1469,12 +1469,15 @@ static int msm_dp_pm_runtime_resume(struct device *dev)
 	 *
 	 * for DP, only host controller is enabled here.
 	 * HPD block is enabled at msm_dp_bridge_hpd_enable()
-	 * PHY will be enabled at plugin handler later
+	 * PHY will be enabled at plugin handler later, or restored here
+	 * across system suspend if a sink is already plugged in
 	 */
 	msm_dp_display_host_init(dp);
 	if (dp->msm_dp_display.is_edp) {
 		msm_dp_aux_hpd_enable(dp->aux);
 		msm_dp_display_host_phy_init(dp);
+	} else if (dp->plugged) {
+		msm_dp_display_host_phy_init(dp);
 	}
 
 	enable_irq(dp->irq);
@@ -1707,31 +1710,33 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	if (!msm_dp_display->link_ready) {
-		drm_dbg_dp(dp->drm_dev, "Link already disabled, return\n");
-		return;
-	}
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!msm_dp_display->link_ready) {
+			drm_dbg_dp(dp->drm_dev, "Link already disabled, return\n");
+			return;
+		}
 
-	if (msm_dp_display->active_stream_mask) {
-		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
-		return;
-	}
+		if (msm_dp_display->active_stream_mask) {
+			drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
+			return;
+		}
 
-	/* dongle is still connected but sinks are disconnected */
-	if (dp->link->sink_count == 0)
-		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
+		/* dongle is still connected but sinks are disconnected */
+		if (dp->link->sink_count == 0 && dp->plugged)
+			msm_dp_link_psm_config(dp->link, &dp->panel->link_info,
+					       true);
 
-	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+		msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
-	if (dp->link->sink_count == 0)
-		/* re-init the PHY so that we can listen to Dongle disconnect */
-		msm_dp_ctrl_reinit_phy(dp->ctrl);
-	else
+		/* Keep PHY initialized while a sink remains plugged or on eDP */
 		msm_dp_display_host_phy_exit(dp);
+		if (dp->plugged || msm_dp_display->is_edp)
+			msm_dp_display_host_phy_init(dp);
 
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+		msm_dp_display->link_ready = false;
+	}
 
-	msm_dp_display->link_ready = false;
+	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 }
 
 void msm_dp_display_atomic_post_disable_helper(struct msm_dp *dp, struct msm_dp_panel *msm_dp_panel)
-- 
2.50.1

