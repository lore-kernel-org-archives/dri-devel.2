Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898D2606A335
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5chwjZc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B3EA10FC28;
	Tue,  8 Dec 2026 15:44:24 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F053C10F621
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:47:25 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1b5d5f0ba39so4530436c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 12:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796676445; x=1797281245; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
 b=D5chwjZcpuximhESd+MeqpXe9Y4Pajwohk4j2FwaINX/tYJ1z2VM+sMFvO0H+w7V0N
 dIPRam1+6sesydcIgNG1VrpTZ4OcIOF7fmBDo4s9qYrB6PS7adZyM9NBeBmtC+iUk0bu
 5R6Jngvv/0qfb67QOAsyIdXK434pQcCN/RLjSVCTWwy2tahu3DccJJNVs8OAF4gOgIUs
 0Y2f4lJH2X/V+p6SDDmvQLiNTCmDupw9IOcdGXECWsY3i2LhGZRZfX4jiL+2YOnlp/EC
 Potkb1RZCkdnPm5xHod6SoDN6qEHPQr4AFZ4/bPfah5Gm2IFS3CR3mcBXlyMmu6yw5wi
 CVxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796676445; x=1797281245;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
 b=KutvPdjbTCfUF5MXm632/i3eSqnL+bJakpct1+myaC8pkzSg/AM8KcdeeDaf1R0z47
 88VNOVmQe/oNIeWdijmBVWui14V/I/RqL6rRrwtlz8JWRE2AF8cf6uZmLejqHeqbSQx9
 euI5e3iw7dglJqpRv56nE7lmPBV/cY07J7a5fBsam5JNtD10VLu2nxV2oCHAN6ZZtNRw
 25UV9reADjjkcs9Hcpg1xC5GY4kjox7dfmq4QkfXBnQKiC37h4Uj8dI5K8xz7kAk/EgD
 3pAoap1XPp/AcWp9SgaVoA+a0qQH1cM8Ag1YftqAvj5DT2Cik62RAR0WWMGRZobp4gMu
 NgMw==
X-Forwarded-Encrypted: i=1;
 AL+hErE6ZJUVl/CgEd+xzQHEvnfqMTYyK7lICRTw3V6PekyPo9O77nCCteCnDfDtdBmBW3AT2SBP5BzNtT8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/PAfGW61m6AHhHusK3zF0zdWwl4JvX3XxQz7xBFkL9afQqz5at
 63CAZ2LbPI1uTwhnIb03/llDQLM2mI4rBmc4VQCW37XqCVWL2fymvcbW
X-Gm-Gg: AZFdTZcDzYPJX/L7rKa8EMCdj3/yh+JnLLxXXcfTxnsmeiYYAEGy7deTPoX/4BKx7KG
 3uwGL1v/S4tNhKHdB9T+I2jjbrwcFTEQvv0apS4zt5Y7KzGz1M75dSzM9W5sgm+nIYx57Pt7nVK
 IFYIf7L/4dtrf2C6mJKZsM+Fs0B36fg996t7IgZ2sq/j+qH2HKw7UOPQNGRZE/Ga5qd1vKjBCRX
 0r8068OcnnJKvLWmD8SC2MnOc1w/aDKkEl4K7XOXhzHV8/hB1TzygThCaNsusFxQhshocx7IQrX
 KymTodk5y88IENXtsVeswelUUdINWYPEOtpmQktBAk73mal6Wwh1Q3z3PhEQ1YVzMRgBjr6hNpV
 h7qiUWSPFzajzBgdlXdJMPnTGwcc14ON/EQB0DR9fxCsROi1CchpTOLIf7LRKBUq8n2L9DqhsnI
 mzkBZur+mFhuBT8yvPiZgYe5l3RFMz9612AqBeMKjYDKv+X8/EEJB1zy3+NckAv43OLc7Ya/m15
 Lm7/KGP7sE0yo4vgrXeStHeA3RfbVphOdr9HFkE8vVgblSWQAMFZXAl0SrWhiz3r1MvgUDjSP4t
 NG8fh1z+cRePiiT99zcJ1CrYctjYvOQvrZIFZLsbj1dyMNIh3hYwnyUtgMISwdqn0NH7ddiADe7
 zGo9DqCofrGaRRMCtlKjpaKvX6cGD6xq8nyV8AhZmIS6JygpKIgO8A9qSJZiDcUeX8R9mI/VNov
 WZcWcNBFsX7PLRY0Y=
X-Received: by 2002:a05:701b:2507:b0:1b2:43ac:d3a3 with SMTP id
 a92af1059eb24-1b5d70f7034mr9986638c88.24.1796676444829; 
 Mon, 07 Dec 2026 12:47:24 -0800 (PST)
Received: from flyingfox.tail3d542a.ts.net ([152.58.60.43])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm38330932c88.1.2026.12.07.12.47.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:47:24 -0800 (PST)
From: Vivek Kumar <vk092kumar@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Vivek Kumar <vk092kumar@gmail.com>
Subject: [PATCH v5] drm/msm/dp: allow eDP sinks without DP_SINK_COUNT
Date: Tue,  8 Dec 2026 02:17:10 +0530
Message-ID: <20261207204710.1137745-1-vk092kumar@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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

Some eDP sinks, especially fixed-format eDP-to-HDMI bridge chips with
no downstream AUX-capable panel behind them, do not report a non-zero
DP_SINK_COUNT even though they participate normally in DPCD capability
exchange and link training.

Treating sink_count == 0 as a permanent disconnect is valid for external
DisplayPort, but it breaks eDP probe/enable paths in
msm_dp_display_prepare_link().

Use drm_dp_read_sink_count_cap() in msm_dp_link_parse_sink_status_field()
and set link->sink_count to 1 when the capability is not available.

dp_panel.c has the same DP_SINK_COUNT read and is gated with
drm_dp_read_sink_count_cap().

Signed-off-by: Vivek Kumar <vk092kumar@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 +++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_link.c    | 30 +++++++++++++++++++++--------
 drivers/gpu/drm/msm/dp/dp_link.h    |  5 ++++-
 drivers/gpu/drm/msm/dp/dp_panel.c   | 13 ++++++++++++-
 drivers/gpu/drm/msm/dp/dp_panel.h   |  1 +
 5 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 4dcbd9b99d06..4468dcd125f3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,7 +290,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 			return -ETIMEDOUT;
 	}
 
-	msm_dp_link_process_request(dp->link);
+	msm_dp_link_process_request(dp->link, connector, dp->panel->dpcd,
+				    &dp->panel->desc);
 
 	if (!dp->msm_dp_display.is_edp)
 		drm_dp_set_subconnector_property(connector,
@@ -497,6 +498,8 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
+	struct drm_dp_desc desc;
+	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u32 sink_request;
 	int rc = 0;
 
@@ -505,8 +508,19 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
+	rc = drm_dp_read_dpcd_caps(dp->aux, dpcd);
+	if (rc) {
+		drm_dbg_dp(dp->drm_dev, "failed to read DPCD caps: %d\n", rc);
+		return rc;
+	}
+
+	rc = drm_dp_read_desc(dp->aux, &desc, drm_dp_is_branch(dpcd));
+	if (rc)
+		memset(&desc, 0, sizeof(desc));
+
 	/* check for any test request issued by sink */
-	rc = msm_dp_link_process_request(dp->link);
+	rc = msm_dp_link_process_request(dp->link, dp->msm_dp_display.connector,
+					 dpcd, &desc);
 	if (!rc) {
 		sink_request = dp->link->sink_request;
 		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index 34a91e194a12..1b609a8f705d 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.c
+++ b/drivers/gpu/drm/msm/dp/dp_link.c
@@ -715,17 +715,25 @@ static int msm_dp_link_parse_request(struct msm_dp_link_private *link)
 	return ret;
 }
 
-static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link)
+static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link,
+					       struct drm_connector *connector,
+					       const u8 *dpcd,
+					       const struct drm_dp_desc *desc)
 {
 	int ret;
 
 	link->prev_sink_count = link->msm_dp_link.sink_count;
-	ret = drm_dp_read_sink_count(link->aux);
-	if (ret < 0) {
-		DRM_ERROR("DP parse sink count failed\n");
-		return ret;
+
+	if (drm_dp_read_sink_count_cap(connector, dpcd, desc)) {
+		ret = drm_dp_read_sink_count(link->aux);
+		if (ret < 0) {
+			DRM_ERROR("DP parse sink count failed\n");
+			return ret;
+		}
+		link->msm_dp_link.sink_count = ret;
+	} else {
+		link->msm_dp_link.sink_count = 1;
 	}
-	link->msm_dp_link.sink_count = ret;
 
 	ret = drm_dp_dpcd_read_link_status(link->aux,
 					   link->link_status);
@@ -1025,12 +1033,18 @@ static void msm_dp_link_reset_data(struct msm_dp_link_private *link)
 /**
  * msm_dp_link_process_request() - handle HPD IRQ transition to HIGH
  * @msm_dp_link: pointer to link module data
+ * @connector: connector the sink is attached to
+ * @dpcd: receiver capability DPCD of the sink
+ * @desc: DP descriptor of the sink
  *
  * This function will handle the HPD IRQ state transitions from LOW to HIGH
  * (including cases when there are back to back HPD IRQ HIGH) indicating
  * the start of a new link training request or sink status update.
  */
-int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link)
+int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link,
+				struct drm_connector *connector,
+				const u8 *dpcd,
+				const struct drm_dp_desc *desc)
 {
 	int ret = 0;
 	struct msm_dp_link_private *link;
@@ -1044,7 +1058,7 @@ int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link)
 
 	msm_dp_link_reset_data(link);
 
-	ret = msm_dp_link_parse_sink_status_field(link);
+	ret = msm_dp_link_parse_sink_status_field(link, connector, dpcd, desc);
 	if (ret)
 		return ret;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 76125e9c07e9..8ca79577f821 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -113,7 +113,10 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
-int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
+int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link,
+				struct drm_connector *connector,
+				const u8 *dpcd,
+				const struct drm_dp_desc *desc);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_adjust_levels(struct msm_dp_link *msm_dp_link, u8 *link_status);
 bool msm_dp_link_send_test_response(struct msm_dp_link *msm_dp_link);
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index e76dad0f6663..72c861091dfa 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -252,6 +252,11 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return rc;
 	}
 
+	rc = drm_dp_read_desc(panel->aux, &msm_dp_panel->desc,
+			      drm_dp_is_branch(msm_dp_panel->dpcd));
+	if (rc)
+		memset(&msm_dp_panel->desc, 0, sizeof(msm_dp_panel->desc));
+
 	bw_code = drm_dp_link_rate_to_bw_code(msm_dp_panel->link_info.rate);
 	if (!is_link_rate_valid(bw_code) ||
 			!is_lane_count_valid(msm_dp_panel->link_info.num_lanes) ||
@@ -261,8 +266,14 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return -EINVAL;
 	}
 
-	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
+	if (drm_dp_read_sink_count_cap(connector, msm_dp_panel->dpcd,
+				       &msm_dp_panel->desc)) {
 		count = drm_dp_read_sink_count(panel->aux);
+		if (count < 0) {
+			DRM_ERROR("failed to read sink count: %d\n", count);
+			return count;
+		}
+
 		if (!count) {
 			panel->link->sink_count = 0;
 			return -ENOTCONN;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 4519ac374220..e52847474f16 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -31,6 +31,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	struct drm_dp_desc desc;
 
 	struct msm_dp_link_info link_info;
 	struct drm_connector *connector;
-- 
2.56.1

