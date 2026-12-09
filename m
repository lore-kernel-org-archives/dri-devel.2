Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F33606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/vzt+4B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9FC811224A;
	Wed,  9 Dec 2026 12:22:40 +0000 (UTC)
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com
 [209.85.222.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A36A112261
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:22:29 +0000 (UTC)
Received: by mail-qk1-f172.google.com with SMTP id
 af79cd13be357-94961d90b79so66881285a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796818948; x=1797423748; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
 b=m/vzt+4BMqn20fqA6uZJEsEXMhRuyXb0N3IKqMy1TcdrIpTn6/wBQmgntUgv7wQpwK
 Eum5ApcNmMCs70q3VoVfQkpeSDasqAICtcgXfIsRgZHQjpVwrUabTKwvA6eyEBkqiarf
 LeKhhsf8yBKkMiLx9i8dvNJRV5mICvff3VuPPHF79o7aERN1LLy1RAWfL2OKz8EEEgtE
 buxk8Xt+vH3l1SyO4p+yi8Hpr82wR5XziGzJJtqAwNMgObo9hp80/mnwE8eao7i8ne1+
 vfF7G7AKgllCf+1Zn7/1+AEeAVI9l8I9P+pZBXysDqOPL+omYuZ46zgAe2AzbpNsybWI
 sMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818948; x=1797423748;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
 b=CXcZ4CMmh57GhBwb/c/tOmw3LFSgR0D1z0czziF0uPwezLOSk7JK9C7d0y0NIkQjgx
 GKXKGQL66WDdpqLovdB/aMECaMlXMLKT394pYz8VqzZ1/BWmFVJ0wjFZubOWu+7MKDXh
 z9VXnf0FVpWd9Y2hOCRWsal/sbAtw0ANdXyaCkOJJCyVXYLM6fSxpg5jjyyJt9AuelTN
 1PDlEFX0MbvfdtTV0SKxmluTg3CGmyHmZpnyB2q5wOltDPnWaWvgNH8Pz6hzOOGOh23w
 7AVkmNdNR5MVjkMiap2FDH/w6J5vdTh5ZA5UL6vvArvAbQVHRfDfWFdDQ+LYkZNl5BrV
 M4Kg==
X-Forwarded-Encrypted: i=1;
 AL+hErHeRXzXwIJTyvazL0UBTBr3ZYa6b87K8QS2h7FyWFRQBz0jb+5YtQ2P7DToeBebgXjw8uQUsJGd4vE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+wMm5szkd/OK3LtkesGArHXMdkiPvYShRpjYu4Cbv08PYL/M5d
 ibO9t/7agGFT3VKKpNSkWE3tk2HTt0y/hKPfV0zCMGOdGLxmdT1TJoJ5
X-Gm-Gg: AZFdTZf4ntxTAaq6VjULNqPfUyKP6z98xfvMsO0TGDuF24r2pkCHq5A+YmEkbsjRayI
 gyii23nzjopLsZ+GC4P7iz1U6J00wRDuirccuIdnqKA1mekOPza1riWPoZmQz+0X6ntciISXUJk
 4xGqJALv+RabY5Cf+v4sU/v2ZS7xGNG0JqZDvSSoU2nYfzSyc6LUj0pY+tcRfZsixmz89INRU5N
 ibxxhYUxycwwY4o9WSIY/FD0stKyvXYNlMQtxpQPTM4Se79nEONnIoXDTpJ2YD0a6k0l3VFz9hC
 ATTnMPgyVslsmow+59cr52EA7aaNS3371c3bkkZqGJAr1JG0BUOVgdAFxd6wvhNgnaEcNpY4qG3
 3GVsklnLXl283eEjYhS+ZQxlenJkrgZ1NxptVQDi8w3wkwkbn0g31E0COtYpO2W9czSlbNQ/oOH
 FiceWau7zBT6/9AHIJSoc9LV4T/vXcibtmFEGYhF1DxEFYgiYKZYPQ17Zb4YBn7ZZOO/eeMWOjx
 UAOugHjD7Kf1KJf2IeVJFKCu+yxp5OsW1X8OpsjQJtHBtQC7zixxtuXjGoPtpJfs2vPGilOT7mi
 TWQAL+Z6R+bX3SMIDVj5r/A/wQItd1Mso9+0B2baSjLaR6+sDhKqqPQ7IO5gZ+ADPSCC16ZarNY
 o2D6YncfeBe5l9BHq6PaAxM4hjU8GL14/Cd/wWWLrTs/cTFq+I72Ci+TGgWKOAxfQX5Pr5r3E/2
 s+xeAwN2rxqnXKKYqV7tea9O7xkc59WzY4r5HIB5Bsa24sDIvLNG10qWuS+znLQC1KiInudwbN2
 hUcQojUDLTZaUr7rZ9XLda++ddFumB5GZY7Q3b298BR1Q==
X-Received: by 2002:a05:620a:1a1f:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-94ac2ccbe65mr419924985a.3.1796818947880; 
 Wed, 09 Dec 2026 04:22:27 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net
 ([2600:4041:5046:1a00:75fe:a534:bbc2:8c07])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ac442d3f5sm166606285a.21.2026.12.09.04.22.27
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 09 Dec 2026 04:22:27 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/msm/dp: retry eDP link training when no fallback can
 carry the mode
Date: Wed,  9 Dec 2026 07:22:26 -0500
Message-ID: <20261209122226.85817-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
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

When link training fails, msm_dp_ctrl_on_link() lowers the link rate or
lane count and trains again, without checking that the reduced link can
still carry the current mode.

On the ASUS Zenbook A16, channel equalization at 4 lanes x HBR2 fails on
some DPMS wakes. The 2-lane retry trains but can't carry the 2880x1800
mode (17.03 Gbps needed, 8.64 Gbps available), so the panel stays dark
while userspace sees the output as on.

For eDP, check the reduced link against the current mode and its bpp,
with the formula from msm_dp_display_mode_valid(). Lower rates at this
lane count only lose bandwidth, and dropping lanes restores the maximum
rate, so if neither the reduced link nor half its lanes at the maximum
rate can carry the mode, no later fallback can. Then retry at the
previous parameters, if they can carry the mode, as i915 does for eDP.
Other fallbacks, and external DisplayPort, are unchanged.

Tested with 100 DPMS off/on cycles. Without this patch, channel
equalization failed on 6-7% of wakes and each failure left the panel
dark. With it, 13 of 107 link bring-ups needed a retry; all came up at
4 lanes x HBR2, 10 after one retry and 3 after two.

Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
Changes in v2:
- Spell the 8 as BITS_PER_BYTE and note the units (Konrad)
- Reword the comment, which wrongly said an eDP panel has one mode
  (Konrad)
- Retry the previous link only when it can carry the mode and no later
  fallback can, so eDP still falls back to fewer lanes when that fits
- New subject: v2 retries rather than refusing every short fallback
- Drop the panel->connector NULL check; msm_dp_modeset_init() sets it
- Debug message: report the parameters being kept
- Retested on a v7.3.6-based tree: 100 DPMS cycles, no dark wakes
- Link to v1: https://lore.kernel.org/all/20261115000021.78869-1-jesse.casco@gmail.com/

 drivers/gpu/drm/msm/dp/dp_ctrl.c | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index abd3dcd..f285e7a 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1587,6 +1587,16 @@ static int msm_dp_ctrl_link_rate_down_shift(struct msm_dp_ctrl_private *ctrl)
 	return ret;
 }
 
+static bool msm_dp_ctrl_link_fits_mode(struct msm_dp_panel *panel,
+				       unsigned long pixel_rate,
+				       unsigned int rate,
+				       unsigned int num_lanes)
+{
+	/* After 8b/10b, rate * num_lanes is the payload rate in kB/s */
+	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
+	       (u64)num_lanes * rate * BITS_PER_BYTE;
+}
+
 static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
 					    struct msm_dp_panel *panel)
 {
@@ -2383,6 +2393,10 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	struct msm_dp_ctrl_private *ctrl;
 	u32 rate;
 	int link_train_max_retries = 5;
+	bool is_edp = panel->connector->connector_type ==
+		      DRM_MODE_CONNECTOR_eDP;
+	struct msm_dp_link_info *params;
+	struct msm_dp_link_info prev_params;
 	u32 const phy_cts_pixel_clk_khz = 148500;
 	u8 link_status[DP_LINK_STATUS_SIZE];
 	unsigned int training_step;
@@ -2392,6 +2406,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 		return -EINVAL;
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+	params = &ctrl->link->link_params;
 
 	rate = panel->link_info.rate;
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
@@ -2420,6 +2435,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 		return rc;
 
 	while (--link_train_max_retries) {
+		prev_params = *params;
 		training_step = DP_TRAINING_NONE;
 		rc = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
 		if (rc == 0) {
@@ -2472,6 +2488,27 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
 		}
 
+		/*
+		 * A reduced link that can't carry the mode may still train, but
+		 * it leaves an eDP panel dark. Lower rates at this lane count
+		 * only lose bandwidth, and dropping lanes restores the maximum
+		 * rate, so if neither can carry the mode, retry the previous
+		 * link when it can.
+		 */
+		if (is_edp &&
+		    msm_dp_ctrl_link_fits_mode(panel, pixel_rate, prev_params.rate,
+					       prev_params.num_lanes) &&
+		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate, params->rate,
+						params->num_lanes) &&
+		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate,
+						panel->link_info.rate,
+						params->num_lanes / 2)) {
+			*params = prev_params;
+			drm_dbg_dp(ctrl->drm_dev,
+				   "no fallback can carry the mode, keeping rate=%u num_lanes=%u\n",
+				   params->rate, params->num_lanes);
+		}
+
 		rc = msm_dp_ctrl_reinitialize_mainlink(ctrl, panel);
 		if (rc) {
 			DRM_ERROR("Failed to reinitialize mainlink. rc=%d\n", rc);

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.56.0

