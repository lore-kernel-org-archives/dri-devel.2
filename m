Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71514606A334
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfRHwIoM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCFE2112690;
	Wed,  2 Dec 2026 23:47:16 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC639112683
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:47:10 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso6347612f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255229; x=1796860029; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
 b=TfRHwIoMMzpgW7W3k+cJj9jpTSmulSrdBLy4lQ884HElM/GZcaVB4KLbXHkaXOv7Fo
 ZPTUrDkbl1Kn1mIfIQcaKIIIy0clncL0CpiiiAid8kULpwshJRZyBOYNdu8HnCffcuEQ
 2H0IY5MvAbHeIFJCaQUO/yNnD/45as8yrypee2T0D/LxpFCIYNP832FEr0yA2kPa3qW3
 +4zHPCJDJKr44P3l7JZ2N/16m6jB7AQFkVYEju1LNbLnCMyIXfdUNPurDl/poz6tSUOQ
 eaeokJRMGEltLbTHUUixqxWQXHNH9AdsavFAs18/0URygxglwPVD8c5J4DZI2C62URtf
 wfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255229; x=1796860029;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
 b=YyIPlBm+8xEh5652LNuhbP9dyl5gdVydNitGczQo42Q4hef8StHOAt4oRjixcUXWiU
 gfVtB1cwoATdv/fUn4GOf8NgeWlgRcOknCYCwdIX8NotCGpVmxdNeNnTZfC217R76mdk
 Kb147neO0mdHftMKus7uK2hlzobUPANthz4q+MiITo/MViDOALsLNsQmojomCB8bRhIx
 RDR76QjaGwZPTw/4V28YUxuyodXtba0Es5lTYSIM2CsRzz90hsp0vRbAK/ZZqYny59P2
 6jTM0+MhaZQX1ZxcmUBfqHh5sj0UNrhRjE3iOOP6McLRPfKbuWHEl6VWfPOtB/87CZzH
 7g3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHu+xh298DnuRxTZSTlmg2VXNP1AoDcin9VQ//Bvg0qPabU5MU6ResyK0MnO5AXrwT9BDsB+EU97FA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z//Oqnla0bB+nSGrhaMHCqCyiiV8pxKj/GRKJAEd3aVrAN23chu
 QvMyFGZd0PhLUmzxz8cE/84gyaqQ0/YRYRwbR6KWiN488Za+VnjFjk8=
X-Gm-Gg: AZFdTZf2WsKFO7oGhdmIOn2fs6lg7cwtlxF0oFUkRyiHARPRUhp4NS/VM6n8F5M4cQt
 qMHagFdzxi4uy5xmhUoLAToDd63PYCW4ufbY4rwKjgbiErmKlpK1xo7UxTtY+f5o1ASbcKheLKa
 y06Iz0i7cE3JiWO4P4tbMk8JPorrABgL5CXHBEgmnjCusOENXuotv+7CYT6FgTNLu1Rxx8W7rJn
 +nNsDawbjW9wcvauMM5RnD/aukQ/OzyUi0jyVNMWbHdK2Lw0C/pDIRBrwk8CisMqfkXv3bSDU7w
 ph65j2pG9sZBl+eHiLAEGULDJ+YCQUgGSW6HmOaDgzOBKokF3zXsShYGxsFJeNeAXpYhbzCdtN5
 O5AX044CthvGekpiPuH/c5Jy7KktUOKoyvn4Rv4LaMjm4GZdDSW5zgug4S9d6fDbtntSOfG8h8L
 J6q58PoWDTF5t8mVsneWtUX9V5R7TEaNN5T8cyCefPlE3OgxK2AH8mkBh0+oIVjANwwaqoEnKa3
 5iP4eDoQxr89dXEO7Nt+bGvo4KWIDnp+WyRkhanWnnDjY05ZRCaHZzcsOSeLv5xBzCGH41dKdtr
 wxXLQyg7scWKggaXPzrJUjhnm8/mFaSKmWjE8UyhNsS1ENeekSLEjb3tbxeihtQySxd1V7iuneL
 YamowG6B2gVcowH8=
X-Received: by 2002:a05:6000:2997:10b0:4a8:12d3:c0b2 with SMTP id
 ffacd0b85a97d-4abb47b2244mr61278894f8f.23.1796255229061; 
 Wed, 02 Dec 2026 15:47:09 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:47:08 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 08/11] drm/msm/dp: keep PHY initialized while plugged
 across link unprepare
Date: Thu,  3 Dec 2026 00:46:37 +0100
Message-Id: <20261202234640.9379-9-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a DisplayPort output is disabled while a sink remains physically
plugged in (e.g. DPMS off or connector force-off),
msm_dp_display_unprepare() calls msm_dp_display_host_phy_exit() whenever
sink_count != 0, leaving the PHY uninitialized while dp->plugged and AUX
transfers remain enabled. Subsequent AUX transactions (from IRQ_HPD or
connector re-detection) then stall and time out with -ETIMEDOUT. For the
sink_count == 0 case, msm_dp_ctrl_reinit_phy() bypassed
msm_dp_ctrl_phy_reset(), triggering spurious DP_INTR_PLL_UNLOCKED AUX
interrupts.

In addition, if msm_dp_display_prepare_link() fails before bringing up
the main link (or if msm_dp_display_enable() fails after link bring-up),
power_on does not reflect whether link clocks and PHY power are active:
unplugging before unprepare could call phy_exit() while the PHY is still
powered on, while msm_dp_display_unprepare() unconditionally called
msm_dp_ctrl_off_link() even when the link was never prepared.

Track link preparation explicitly via dp->prepared under
dp->plugged_lock:
- Set dp->prepared in msm_dp_display_prepare_link() once link training
  and stream preparation succeed, unwinding runtime PM (and link power if
  enabled) on failure.
- Skip msm_dp_display_unprepare() when !dp->prepared; otherwise tear down
  the link, replace the sink_count split and now-unused
  msm_dp_ctrl_reinit_phy() with msm_dp_display_host_phy_exit() followed
  by msm_dp_display_host_phy_init() whenever dp->plugged is true, and
  drop prepare's runtime PM reference.
- Exit the PHY in msm_dp_hpd_unplug_handle() only when !dp->prepared, and
  balance PHY exit/init across system sleep in
  msm_dp_pm_runtime_suspend()/resume().

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 13 -------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 60 +++++++++++++++++++++--------
 3 files changed, 44 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 12a889a563d7..ceff9a99147f 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2681,19 +2681,6 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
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
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 80d9258501b4..ea3a42e9b624 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -56,7 +56,6 @@ void msm_dp_ctrl_core_clk_disable(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_enable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
 #endif /* _DP_CTRL_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index d1925594da87..9e3d81ffbe03 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -55,6 +55,7 @@ struct msm_dp_display_private {
 
 	struct mutex plugged_lock;
 	bool plugged;
+	bool prepared;
 
 	struct drm_device *drm_dev;
 
@@ -509,8 +510,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
-	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (!dp->prepared)
 		msm_dp_display_host_phy_exit(dp);
 
 	dp->link->has_sink_count = false;
@@ -677,6 +677,11 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
+	if (dp->prepared) {
+		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
+		return 0;
+	}
+
 	if (!dp->plugged || dp->link->sink_count == 0)
 		return -ENOTCONN;
 
@@ -693,11 +698,26 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
 			/* TODO: schedule drm_connector_set_link_status_property() */
+			pm_runtime_put(&msm_dp_display->pdev->dev);
 			return rc;
 		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
+	if (rc) {
+		if (!msm_dp_display->power_on) {
+			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+			msm_dp_display_host_phy_exit(dp);
+			if (dp->plugged)
+				msm_dp_display_host_phy_init(dp);
+		}
+		pm_runtime_put(&msm_dp_display->pdev->dev);
+		return rc;
+	}
+
+	dp->prepared = true;
+
+	return 0;
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
@@ -1363,10 +1383,9 @@ static int msm_dp_pm_runtime_suspend(struct device *dev)
 
 	disable_irq(dp->irq);
 
-	if (dp->msm_dp_display.is_edp) {
-		msm_dp_display_host_phy_exit(dp);
+	msm_dp_display_host_phy_exit(dp);
+	if (dp->msm_dp_display.is_edp)
 		msm_dp_aux_hpd_disable(dp->aux);
-	}
 	msm_dp_display_host_deinit(dp);
 
 	return 0;
@@ -1382,12 +1401,15 @@ static int msm_dp_pm_runtime_resume(struct device *dev)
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
@@ -1570,19 +1592,25 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
-	/* dongle is still connected but sinks are disconnected */
-	if (dp->link->sink_count == 0)
-		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!dp->prepared)
+			return;
 
-	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+		/* dongle is still connected but sinks are disconnected */
+		if (dp->link->sink_count == 0 && dp->plugged)
+			msm_dp_link_psm_config(dp->link, &dp->panel->link_info,
+					       true);
 
-	if (dp->link->sink_count == 0)
-		/* re-init the PHY so that we can listen to Dongle disconnect */
-		msm_dp_ctrl_reinit_phy(dp->ctrl);
-	else
+		msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+
+		/* Keep PHY initialized for AUX and IRQ_HPD while a sink remains plugged */
 		msm_dp_display_host_phy_exit(dp);
+		if (dp->plugged)
+			msm_dp_display_host_phy_init(dp);
 
-	msm_dp_display->power_on = false;
+		msm_dp_display->power_on = false;
+		dp->prepared = false;
+	}
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 
-- 
2.25.1

