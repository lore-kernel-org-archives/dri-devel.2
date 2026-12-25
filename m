Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56383606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwBGJjjS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91E2010E89B;
	Fri, 25 Dec 2026 23:29:58 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBA0A10E895
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:29:50 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso28886945e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241389; x=1798846189; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
 b=AwBGJjjSfoaWkR6OgyDVm73kB8msrG4WEAQx1vn+a+b7gQtyOVBMFOnZ09cwGCQ+CM
 XLltaHAvByYV9t0N0NAygERb8IXbun61CLKlDnHWnOowutNFyBQ74W1WVsOpNR2BOqy8
 lOGHgMkc7OF65EmvayKycaxi5zhNeYShFXdQ4azczj3wMqeWWQ3NLHMS4K6JoZ/tS7Qi
 AbWJ+siHmzGVmF8S17tEVIwM8yiTRfcosZWzJMw/k730Qvs0aDGnwg4S7fVxunfAw31S
 1MoFQH441DeZrfimSFiS4atpgo1MThkm4fhXbVWg5+3wMz+L7fmxVeG5Fe+66eLBIDWc
 rU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241389; x=1798846189;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
 b=NdrjF6H36bksBrjAYdo/5+fu22uNsqOAgB5EEgkC2AMrtHcXTTelp4Kxczalow6Dwp
 +26SWt9/wp5dsV2X8H1DSv7ZOSPusIQr0lTDkYLsvP4kSEG0hAec6ipJO+y6QIlNf6Kj
 aoh1b+bZb8oT75kBNtr2wNDktt/iwY4eNmfnNiEZtFVTgGleyEJcc1u+L00kGyOp9ZuC
 rWwvPSiDO3hdov3BupU43faHj7fyCNh04Y+4W3PxAuYpvn5hJ1PVqXKuJXARgww3VOhb
 Ql9tk+rsvKinUxQqroKmJUx3vxMB0EEstnABTQPozPUgtQch/+xkc9xYXfmOS8pQciVc
 jWJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEFkxsS/b8hFhh0LbbQ5moaYxCHzCAJE/QoQc6T3vr/gwZ3q8TNoqxNtrO/pMXR/6vdbCWha2ZPYR0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFZHgxsyPQ3YooGe2fXbbUmc/ExAVMHHT8BCm7+4sH2N8lxI5gm
 ERX4nYtowpblZmYraieZ3+L1bXQLY72qq/EgLLPtTk5LVVUmy8EN4RY=
X-Gm-Gg: AZFdTZdH4yxSSB7A5YixVRJiMWwN53/jxnzsF+/PqK8DJMYbZzyhoxI1eyf+EI6+6Eu
 Ck7mNi9166NT4VrMhCBdvYvM+yhZh7qQX1Kd550572letFm9euVuDTfP8XyOe+o+jEyMFPDlbG9
 Y/W9cDKBmEhf0Dp1v9/8OK8peAz4VpcIJ6TFM5cp13sESqyuHOHhCBnSQwJEBupDsNQ8nnsAoEj
 EYFu7ONTRddePlv8Z5qUDYcpk4ShmMjv5+A24tIwgmntoCSvTH78LVkegNvTgD7za0zp1zgAdoD
 U4fS47NG7yr2BBo/L9mWW+o2Ptp/ZlkJlilL445uxVVtTD4maLQ8uxMd2tlTUlQytdxo8GqFqmO
 p6tYB3fhwe7sVglhGimpIXsbiWDe9K2cYxvM6cqnK78csn27Uqw5wgrNLVUWCXYnLrGa6l/u7IZ
 8lKU8l9iifMIHpODRvRDfOkMX9rva1B4D0WOE295iPn8tqX3Q9Lzr4WXdZMkzf1pMxbaCVfyN/L
 lGCe8XseN3QEeUgT17iZryA/6/TJxde1KckJxeGNObrAqQ5efnIib5tYSUL6587TD9grYv/BSl9
 EnGsqOOMEk6ivrCpLyHDVBMz+scny8QdcU8hhNuIlZtLza8KnJzYBBGkhTNfHt1ojjGcsSUdEOd
 46DhVeFCkA3PZOmB48A==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id
 5b1f17b1804b1-4bdcf8d60cbmr214117615e9.19.1798241389025; 
 Fri, 25 Dec 2026 15:29:49 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:29:48 -0800 (PST)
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
Subject: [PATCH v4 2/6] drm/msm/dp: fix HPD plugged, AUX gate,
 and runtime PM tracking
Date: Sat, 26 Dec 2026 00:29:32 +0100
Message-ID: <20261225232936.23323-3-gianfranco.mariotti94@gmail.com>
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

Several edge cases across plug, unplug, connector detection, and branch
dongle hotplug leave dp->plugged, AUX transfer enablement, or runtime PM
references out of sync:

- In msm_dp_hpd_plug_handle(), re-run msm_dp_display_process_hpd_high()
  when dp->plugged is already set with sink_count == 0 so plugging a
  monitor into an already-attached branch dongle is handled on external
  HPD platforms. Unwind AUX, PHY init, and runtime PM on DPCD errors,
  while keeping dp->plugged set when an empty branch dongle returns
  -ENOTCONN so later downstream hotplugs are not ignored.
- In msm_dp_hpd_unplug_handle(), bail out early when !dp->plugged and
  factor downstream sink state cleanup into
  msm_dp_display_clear_downstream_sink().
- In msm_dp_bridge_detect(), stop writing priv->plugged directly,
  disable AUX transfers on exit when !priv->plugged, and always release
  detect's own runtime PM reference.
- Check dp->plugged and sink_count under dp->plugged_lock before
  preparing the link or enabling a stream, using asynchronous
  pm_runtime_put() on error paths that still hold dp->plugged_lock.
- In msm_dp_bridge_hpd_notify(), hold dp->plugged_lock across the branch
  dongle disconnect check and unplug handling so dp->plugged stays set
  when only the downstream monitor was unplugged from the dongle.

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 167 +++++++++++++++++++---------
 1 file changed, 116 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 9925eae78ebe..ed271d52f20d 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -412,17 +412,28 @@ static int msm_dp_display_handle_irq_hpd(struct msm_dp_display_private *dp)
 
 static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 {
-	int ret;
 	struct platform_device *pdev = dp->msm_dp_display.pdev;
+	bool phy_deinit;
+	int ret;
 
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (dp->plugged)
+	if (dp->plugged) {
+		if (!dp->link->sink_count) {
+			phy_deinit = msm_dp_display_host_phy_init(dp);
+			ret = msm_dp_display_process_hpd_high(dp);
+			if (ret && ret != -ENOTCONN) {
+				if (phy_deinit)
+					msm_dp_display_host_phy_exit(dp);
+				return ret;
+			}
+		}
 		return 0;
+	}
 
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret) {
@@ -432,18 +443,26 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	msm_dp_aux_enable_xfers(dp->aux, true);
 
-	msm_dp_display_host_phy_init(dp);
+	phy_deinit = msm_dp_display_host_phy_init(dp);
 
 	ret = msm_dp_display_process_hpd_high(dp);
+	if (ret && ret != -ENOTCONN) {
+		dp->link->has_sink_count = false;
+		msm_dp_aux_enable_xfers(dp->aux, false);
+		if (phy_deinit)
+			msm_dp_display_host_phy_exit(dp);
+		pm_runtime_put(&pdev->dev);
+		return ret;
+	}
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	dp->plugged = true;
 
-	return ret;
-};
+	return 0;
+}
 
 static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 		bool plugged)
@@ -459,11 +478,9 @@ static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 							plugged);
 }
 
-static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
+static void msm_dp_display_clear_downstream_sink(struct msm_dp_display_private *dp)
 {
-	struct platform_device *pdev = dp->msm_dp_display.pdev;
-
-	guard(mutex)(&dp->plugged_lock);
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
 	dp->panel->video_test = false;
 
@@ -480,18 +497,31 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	dp->link->link_params.num_lanes = 0;
 	dp->link->link_params.rate = 0;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
+	/* Don't forget modes for eDP */
+	if (!msm_dp_display->is_edp) {
+		drm_edid_connector_update(msm_dp_display->connector, NULL);
+		drm_dp_set_subconnector_property(msm_dp_display->connector,
+						 connector_status_disconnected,
+						 dp->panel->dpcd,
+						 dp->panel->downstream_ports);
+	}
+
+	/* signal the disconnect event early to ensure proper teardown */
+	msm_dp_display_handle_plugged_change(msm_dp_display, false);
+}
+
+static int msm_dp_hpd_unplug_handle_locked(struct msm_dp_display_private *dp)
+{
+	struct platform_device *pdev = dp->msm_dp_display.pdev;
 
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	if (!dp->plugged)
 		return 0;
 
-	/* Don't forget modes for eDP */
-	if (!dp->msm_dp_display.is_edp)
-		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
+	msm_dp_aux_enable_xfers(dp->aux, false);
 
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0)
@@ -504,27 +534,25 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	 * We don't need separate work for disconnect as
 	 * connect/attention interrupts are disabled
 	 */
-	if (!dp->msm_dp_display.is_edp)
-		drm_dp_set_subconnector_property(dp->msm_dp_display.connector,
-						 connector_status_disconnected,
-						 dp->panel->dpcd,
-						 dp->panel->downstream_ports);
-
-	/* signal the disconnect event early to ensure proper teardown */
-	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
+	msm_dp_display_clear_downstream_sink(dp);
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
-	if (dp->plugged) {
-		pm_runtime_put_sync(&pdev->dev);
-		dp->plugged = false;
-	}
+	dp->plugged = false;
+	pm_runtime_put_sync(&pdev->dev);
 
 	return 0;
 }
 
+static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
+{
+	guard(mutex)(&dp->plugged_lock);
+
+	return msm_dp_hpd_unplug_handle_locked(dp);
+}
+
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
 	u32 sink_request;
@@ -542,10 +570,13 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	if (!rc) {
 		sink_request = dp->link->sink_request;
 		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
-		if (sink_request & DS_PORT_STATUS_CHANGED)
+		if (sink_request & DS_PORT_STATUS_CHANGED) {
 			rc = msm_dp_display_process_hpd_high(dp);
-		else
+			if (rc == -ENOTCONN)
+				msm_dp_display_clear_downstream_sink(dp);
+		} else {
 			rc = msm_dp_display_handle_irq_hpd(dp);
+		}
 	}
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
@@ -660,11 +691,16 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
-	/* Serialized by modeset lock or mst_lock. */
+	/*
+	 * Serialized by dp->plugged_lock alongside modeset lock or mst_lock
+	 * against concurrent HPD handlers.
+	 */
+	guard(mutex)(&dp->plugged_lock);
+
 	if (msm_dp_display->link_ready)
 		return 0;
 
-	if (dp->link->sink_count == 0)
+	if (!dp->plugged || dp->link->sink_count == 0)
 		return -ENOTCONN;
 
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
@@ -698,7 +734,7 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	return 0;
 
 err_pm_put:
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+	pm_runtime_put(&msm_dp_display->pdev->dev);
 
 	return rc;
 }
@@ -712,7 +748,8 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+	if (!dp->plugged || !dp->link->sink_count ||
+	    !dp->link->link_params.num_lanes || !dp->link->link_params.rate)
 		return -ENOTCONN;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
@@ -736,7 +773,8 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+	if (!dp->plugged || !dp->link->sink_count ||
+	    !dp->link->link_params.num_lanes || !dp->link->link_params.rate)
 		return 0;
 
 	rate = dp->link->link_params.rate;
@@ -1018,26 +1056,22 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	DRM_DEBUG_DP("aux link status: %x\n", ret);
 	if (!priv->plugged && !ret) {
 		DRM_DEBUG_DP("aux not connected\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_dpcd_caps(priv->aux, dpcd);
 	if (ret) {
 		DRM_DEBUG_DP("failed to read caps\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_desc(priv->aux, &desc, drm_dp_is_branch(dpcd));
 	if (ret) {
 		DRM_DEBUG_DP("failed to read desc\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	status = connector_status_connected;
-	priv->plugged = true;
 
 	if (drm_dp_read_sink_count_cap(connector, dpcd, &desc)) {
 		int sink_count = drm_dp_read_sink_count(priv->aux);
@@ -1051,17 +1085,16 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 end:
 	/*
 	 * If we detected the DPRX, leave the controller on so that it doesn't
-	 * lose the state.
+	 * lose the state; always release detect's own runtime PM reference.
 	 */
 	if (!priv->plugged) {
-		if (phy_deinit) {
-			msm_dp_aux_enable_xfers(priv->aux, false);
+		msm_dp_aux_enable_xfers(priv->aux, false);
+		if (phy_deinit)
 			msm_dp_display_host_phy_exit(priv);
-		}
-
-		pm_runtime_put_sync(&dp->pdev->dev);
 	}
 
+	pm_runtime_put(&dp->pdev->dev);
+
 	return status;
 }
 
@@ -1764,6 +1797,35 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *bridge)
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 }
 
+static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp)
+{
+	u32 hpd_link_status;
+	bool phy_deinit;
+	int sink_count;
+
+	if (!dp->plugged || !dp->link->has_sink_count)
+		return false;
+
+	hpd_link_status = msm_dp_aux_is_link_connected(dp->aux);
+	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
+		return true;
+
+	phy_deinit = msm_dp_display_host_phy_init(dp);
+	sink_count = drm_dp_read_sink_count(dp->aux);
+	if (sink_count < 0 || (sink_count > 0 && dp->link->sink_count)) {
+		if (phy_deinit)
+			msm_dp_display_host_phy_exit(dp);
+		return false;
+	}
+
+	if (!sink_count && dp->link->sink_count) {
+		msm_dp_link_set_sink_count(dp->link, 0);
+		msm_dp_display_clear_downstream_sink(dp);
+	}
+
+	return true;
+}
+
 void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			      struct drm_connector *connector,
 			      enum drm_connector_status status)
@@ -1793,7 +1855,10 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			msm_dp_hpd_plug_handle(dp);
 		}
 	} else {
-		msm_dp_hpd_unplug_handle(dp);
+		guard(mutex)(&dp->plugged_lock);
+
+		if (!msm_dp_display_is_dongle_plugged(dp))
+			msm_dp_hpd_unplug_handle_locked(dp);
 	}
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
-- 
2.50.1

