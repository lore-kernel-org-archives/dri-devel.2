Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F8A606A338
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHvV2nTM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DE79112680;
	Wed,  2 Dec 2026 23:47:05 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D79711264B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:46:59 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso82762f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255217; x=1796860017; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
 b=fHvV2nTMah05iUpGbWImcMrIbC0ytWivQBVyvDzAss0rH/y/FTJ9VpdN/Xs+bJFNur
 +SgejOHNr2Ue4xBQOq9fJO6psnhSLhlswrwm7edj5/Z+8LrC7Q0IS2LgWXupZAt4Z5Wu
 GI95SK+c9CU9o9gbmwWydrrgkayE5948/5OZeY69db0sgZ4Ljfan80OJUsAFoopsF61A
 RHXxE45Z+EOKPxSVlhVTkYhqT1dO7e5SjtClPFFVYzbVALAeueVFmcArku/Y/uTBQ5N1
 +1cEoOE0sa6ZSBnPkhzXQvvYXj/i/hAHEE4wNjGdDHxZ+JWQPmoLrmSmRdQ0bnbtE3Ps
 zJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255217; x=1796860017;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
 b=VA2WJlkEDmGjVL5NFh7IkQuQW4t89xP4Ux+zVgNZdUe1UKva+puNpDL1OnBA8iyLLP
 TRsmaKjW9EWllnaW4nTdc/IQpJ0yTNadvwsnU+9+c+1arEMUHKpUjGK0oshQnDm9KpDT
 eR/8L7jyIhPQPUxmHMgrzCQ1xqHcyrpht6s0/EoIuWzIko8wdb1xmn3Z94IHM+OlEtZA
 wGOSKntKpy7o701kouHc5XKsqfXAyRgRMan/uctlEaVynSZYNBdkDXR479ycVkOLD5gw
 c1U470yIgs8Pz6/AgRpbS3tyY+TLAGEb61bOjzSEnUAJ6rYNOv6PTeovbDMKNpMJVl4q
 lOWA==
X-Forwarded-Encrypted: i=1;
 AL+hErET2stuO93kTqZUnRQnmuZHBQ779NpHDbH8SSI5/EQWXUPx03Gac2ACSF551OzWnu/ueb0ADZVMCs0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/oJeW59P/xDJguLAb7v3gro3fACf1ho/JCw3sruq2UPM6hSqpW
 DCZ4lSOf/eBpQe10Fv2NoCFqTPnapBTcABzh50Bctp71HeauTtQp5KQ=
X-Gm-Gg: AZFdTZdQUNp5N5MPSRFtaX6oy37qx50oTXwinMYjhtaGWO5yaSheeNHlovaxhLokfqI
 Ts2wxLCkgtcfQHznSWPiurz9hbzJuka9fHSc/qambOhduxf5mw6KQVdcFV7Ujv3rafok7lRY9uQ
 6ugRsGvDIaWSae3alI9DQ8ajI+T7IrhBWRj1k2YAypsNtWds7gj8oyKk7H5/ohbXn1UmNyYXL5O
 mfBVb6s//63ncXflu5eA1Lvy6uwP9TjzsZZlMT9cYLwKK6bcij6UJ/6XmN273c/bDElYw2SsI8X
 /q9uga2szT9lmfajOmNIku+ZSi2jj0IJxXrKCHfUChxfneTtlWbY+aZdTiSy4XW20Jrm87YOyJB
 3UibXdfjJn5AoqypiuVVKwlxp0LOjcl9D7K0nL0qoeq5HNsD6E9ikkVdVn+U66EfEuYX/14auus
 WzKVL4+WngU5ELcJwnNFU/7Re+NkukQ9k7hIicI+RPqjiSIRCr4JhL9yl5aOhc9Fk3SG/pmhh7u
 /RLOZz4U9yKyWIgE1zTqjp6YWiDSoFmO+s7WUcdrCwgm5oAd77zI9hKyxcVaP7ey7uklYXBnpEy
 cHnnpadYUKvb4PAZw3Eqa17g0NZ3tWcOL7BmSWCVV+Lzl4FBPbFdCQ44zIrUOo9vgIG5YVGJ174
 f8VdmMyVORmrRnkY=
X-Received: by 2002:a05:6000:184f:b0:4bf:4439:a67c with SMTP id
 ffacd0b85a97d-4bf4439a6b1mr36222900f8f.15.1796255217309; 
 Wed, 02 Dec 2026 15:46:57 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:46:56 -0800 (PST)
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
Subject: [PATCH v3 04/11] drm/msm/dp: reinit video_comp and guard stream state
 on link maintenance
Date: Thu,  3 Dec 2026 00:46:33 +0100
Message-Id: <20261202234640.9379-5-gianfranco.mariotti94@gmail.com>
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

msm_dp_ctrl_link_maintenance() waits on ctrl->video_comp without
reinitializing it first, causing msm_dp_ctrl_wait4video_ready() to
consume a stale completion left over from initial stream bring-up.

In addition, if link maintenance runs while no video stream pixel clock
is active (for example in the window between msm_dp_display_prepare_link()
and msm_dp_ctrl_on_stream()):
- Driving DP_STATE_CTRL_PUSH_IDLE via msm_dp_ctrl_push_idle() without an
  active stream times out waiting for idle_comp.
- Clearing DP_TRAINING_PATTERN_SET while REG_DP_STATE_CTRL has not yet
  transitioned to DP_STATE_CTRL_SEND_VIDEO re-enables the sink
  descrambler against unscrambled TPS symbols, and waiting for video
  ready cannot succeed.

Guard msm_dp_ctrl_push_idle() on ctrl->stream_clks_on, reinitialize
ctrl->video_comp before retraining, and return early after
msm_dp_ctrl_setup_main_link() when the stream pixel clock is off so the
training pattern stays active until msm_dp_ctrl_on_stream() enables
video. Also disable the stream pixel clock in msm_dp_ctrl_on_stream()
if msm_dp_ctrl_wait4video_ready() fails so ctrl->stream_clks_on is not
left enabled while power_on remains false, and serialize
msm_dp_display_enable(), msm_dp_display_disable(), and
msm_dp_display_atomic_disable() under dp->plugged_lock so stream
bring-up and teardown cannot race concurrently with
msm_dp_ctrl_link_maintenance().

Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 11 ++++++++---
 drivers/gpu/drm/msm/dp/dp_display.c |  6 ++++++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 779f743f9418..12a889a563d7 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2089,13 +2089,16 @@ static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 	int ret = 0;
 	int training_step = DP_TRAINING_NONE;
 
-	msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+	if (ctrl->stream_clks_on[panel->stream_id])
+		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
 
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
 
+	reinit_completion(&ctrl->video_comp);
+
 	ret = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
-	if (ret)
+	if (ret || !ctrl->stream_clks_on[panel->stream_id])
 		goto end;
 
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
@@ -2666,8 +2669,10 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
-	if (ret)
+	if (ret) {
+		msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
 		return ret;
+	}
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index b8373740275b..d522b7d254b4 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -667,6 +667,8 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 	int rc = 0;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 	if (msm_dp_display->power_on) {
 		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
@@ -724,6 +726,8 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	if (!msm_dp_display->power_on)
 		return 0;
 
@@ -1504,6 +1508,8 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
+	guard(mutex)(&msm_dp_display->plugged_lock);
+
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
 	 * case - the mainlink was never brought up and ->power_on stayed false.
-- 
2.25.1

