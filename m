Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E553606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rt2aSCzv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58E4B10FC5F;
	Tue,  8 Dec 2026 15:44:54 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16D5110EAB1
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 06:30:05 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-3282db206d3so5159439eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 22:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796711404; x=1797316204; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=82gLJfieZLf8QZsb6+igkQLm5DzbEdENo5DWAWhDEOg=;
 b=rt2aSCzvabjkRssNIdXclv+fQLrLIrN31UQqsAU6BnbdKmixPyOxkdCQwdpYn/FSBQ
 fFTCd3AhPV6ovjv08beYnFyUg0k/NYoSd/lJnwd7T7s2Gya2ZDmh3PHHLFpEXfMtVDnH
 6XsTngKsPYQvfGaRl488uwj+dTitdZgu044TowQAMWHgZxGhq0NLU0dUrV8pmECA/b+o
 gWSa7PMms+rrYOkiREG42FSvVxspeX10KC554CT+rzfmcKJOUorBtlGY+YfIDFvmsyEw
 xbLhCccveFPsSC5ofRpdBhNqKjZGA/PUAbzyFSRkEPOApHxPT+rKSOExEHQtWftLFWoJ
 e+rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796711404; x=1797316204;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=82gLJfieZLf8QZsb6+igkQLm5DzbEdENo5DWAWhDEOg=;
 b=AAlVq1W71de2qQjIa15SFwGYCP8vpk3AH5mZ2u2+U7KKBu7FPU35cn+UBQ75xhYCer
 Xisdgck7WGg6ddC4ebjWyw3ZitBucunsf0W8O1ModOgHCwLMz7blZzcQDLOa/spkYEPl
 JuH/gZUniPpPf9mvEvmnolabHSOZnFvpwl7+bRs6F4rHVQ3EI5Idzsuth+jGN3CDgfcq
 SdqEC3Koqd+HYUIkV296lHhGqwDre7gesShCJhSoBMDZ8R0u0bIdec+yvwp4I5T1HlhP
 vJqDpRYayx97HWn2rOgmJ4kfzX6I1ryeq8EthM6HWtVXJdusdXsNVvHKJ2gMSOPwBbRw
 +icw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7O+VLwwSIWy3Zcf6iXdNroEE2j71cXvkI9g8xe3yqv9rxzOoStQzLTvF12YVXA9/Doe4bLFHNlGc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1MecECPXKbkjDEgfCiDy0McohO7BGpalqsL+lWNr+IYY5hWtd
 iMCQOMlEtDbErUfIQphavD8IhznRwT3/q4+siANgC2gVkQ05WavbhvZ9
X-Gm-Gg: AZFdTZdsKKGIwO90RQGkDX427iHr3LEQMWPLYLaRTEnzXFM9iHYehgQrfVOPgx0EFiX
 5RvdWBrsE+SIG7p8POYYUZ3Gkcli+YvWRm9Rb+9TpHICFeWn6CAFAsVE5uQ5eDtWgx9j7SX8Xnz
 3wZ6BYfQ2ZRbQFgLPKJ3FttqewUNBMkdYm/lw8Jn7RnkB7MwtD9PqZDy7KwYSP9CE4FcKXygDZb
 6BC6AZ4u7Iwxe+hqTZca/MNDFyo86+ITUlLICSQiXZwM5C9aj+QPR9p67ERd8icJjEUgYSMzQiE
 vVo9dGpp6h0D4XO3hTitcDj39FAyjE9GdP4LDJqHwFqxf6XMGxlwT+BM3YbklQfRAt3RwBiTaz2
 mdMjCKqa2/nY9SADCbA94KVEjQNYmTg608WVmR0SM27adQEKV01+rT9S/dpkyMxSX+zs6w5UAXF
 YM4fGwMJKKK/91D015RDh+v9fHT1WSybndf5vqMOcNivhFQlq2gJvoTs8zVNyyp9a/XKSgA1uxs
 4cswyZh7LoPb+y7rRCuB2q/2CjZwva6AWLfA6dGeTc+V084Thp4gRsrJvV1E/rRQ0KKrhx8l4BI
 ZPsBt4pzyALcBmJvS/yBiTCNVyIOdZUhw0ngTd2hLFckWW7VY9WJWdQvqsZtagVhGfkMUSzxHRz
 c99L2TTTbV5+3dRaTNdteFcOcgk2efE2QXcUJXraC3M12d06hGXTT3+Hre3KEXv9MYcIFnawr
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id
 5a478bee46e88-38752199bd4mr12066009eec.36.1796711404117; 
 Mon, 07 Dec 2026 22:30:04 -0800 (PST)
Received: from flyingfox.tail3d542a.ts.net
 ([2402:a00:163:2ce9:6c87:7904:21fa:8675])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd32sm46859347eec.9.2026.12.07.22.29.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 22:30:03 -0800 (PST)
From: Vivek Kumar <vk092kumar@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Vivek Kumar <vk092kumar@gmail.com>
Subject: [PATCH v6] drm/msm/dp: allow eDP sinks without DP_SINK_COUNT
Date: Tue,  8 Dec 2026 11:59:28 +0530
Message-ID: <20261208062928.1311991-1-vk092kumar@gmail.com>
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

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Vivek Kumar <vk092kumar@gmail.com>
---
Changes in v6:
- Add Fixes: tag for the sink_count regression(5043357e75ba) as
  suggested by Shashiko-bot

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

