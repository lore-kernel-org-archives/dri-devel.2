Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0BC606A335
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUEzoPwe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 610F510EB2A;
	Wed,  2 Dec 2026 23:47:02 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F08F112639
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:46:56 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7320585f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255214; x=1796860014; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
 b=GUEzoPwejCm7uHrCes6T0EnVX5VtWjsSMN6Ye6ofAkgFRKLi8+I10zRwkitTm+Q5rl
 mGZQtXENRL8ulBq5HjtKKHTGadLUaxneYEssrCZ/bRZN3q9HMuLl8nM8lIj5fXFiA2l4
 Bp3iJNi/ay8HubZ2julUH1FsF4N7cV7RCF/u71lIpoqqqlyWkbcIDXu1/WG3koOUrBje
 4dP48ybRlRjD6wBx552hsJpZ+o99e37fCm4pS3kt6JEGZw0Ym1u8EDtsgoHm2Db1QrM6
 hCf/5trCQWWnzASCbMF3fKz1J8qf/mA3C+Lv0mHQVVxXO9Jfh3X2Y/kys1ScaIzS7qqp
 s51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255214; x=1796860014;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
 b=PVwOJbZEx8HgJnDB8VsSJGs7ZZirxWEBbXNCxxbKiDDFcjJ3ekC8HGdPBUXJpOyyxz
 DAYPhxO/z8Oz9J/H6fUpx9kTlSyaNd4ocJ9Y/fYirwc7NxggZJR8Diy807ViEzg3KRfz
 8rW4sHUHmk2fGSGvDu+XuaR/34pNqb/4JxmvYkbleFu43CSqrK4v9BP0m6q7DVEv/fDl
 x6eECevGEBR7zM5iIHZJXZbx6MeOYsraTJxLBEB0FbpjKwvlKVfNJuDtpUNRGAeUy0Lq
 u951xArvi5MIQbeE13e3h4hrar2N17Ykj1lX8dMCcnSCr1S6S8HvkRcPZyj43TN/wi0y
 tDNA==
X-Forwarded-Encrypted: i=1;
 AL+hErE6qkYJ/DAXgvE/mv/1GheH2O71yVu3P76EDnUFLUGFp9/nrvi7sMxAHpQR7nppS4xKGgaMgAVe+Hg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/5E5W/+G/3NhrcUGzzzAUHw4U/L5HI+9yr/LmxOTENRXgs6mjL
 XdyLZ84Do2m+SjCltLuhnODGpqueFobajeqUA9Z8caD2m6PhSoJzbvwE1DHG48Jy3A==
X-Gm-Gg: AZFdTZedLRFvPXUuwWGgYnaec+lWDRzTT5xQeYzgXPwEGFGmeRfvsrnIcB+jcokS1Dt
 JsguDdX/P5UHLLZAjwAScnZQJg6ps+O3MFhOFTka0ICF5mSUzv1fLllYvArCHgi3wvHTJzarbdi
 L096o1NrwugxW6DRHIHeJ4qRrW+NCFaJ+KH45kiVreMf6Ui23U4rY0zk8Me5QHVd2I5v0H7Gr8g
 W+3KLLCme5zkI7OjTOteCrbKt0LjJcGQGIKS0mg9AK0Heca/jeYCNWHoJWu9buU1p7xY+0mopu7
 JOSqnNZKIo3+4QVmY2qsShnGtCKeIMnPe9eYlw+q1aL0YPJYLYvm0TL1A7d8tUAMD7G41ex6huR
 OsGdQHk+b1TpBkerJpsV7A6zJw+pgqsF7W1aSV9qgIjzDzXMhv639EcvYOHVKMus0bMsbTqG6pQ
 /I4dQ871v4qnE2uRGmXqtR0RrL5Y4xQVuSqGLn4I6S4cwW6ILJJMqZkCwdk++t8UhAu0yGp4eJ8
 X7AeTw2C6ZNRlb/vcX5s851oTbFWQiC5OoCLA6QtxZ8pvrkOWK+XN1zkeVZZIFHGrUNn69QuLR1
 srSFJgoFA4daExtxJtccLXxjwPr+pq0EDc4lJFSbmwBTsbWYd5VIUORi7xPuSFXkfGfkNZ8KgDo
 uvG6v1O4lYn5gxbQ=
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id
 ffacd0b85a97d-4aba58de987mr84546771f8f.0.1796255214501; 
 Wed, 02 Dec 2026 15:46:54 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:46:54 -0800 (PST)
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
Subject: [PATCH v3 03/11] drm/msm/dp: keep training pattern active until
 stream video is ready
Date: Thu,  3 Dec 2026 00:46:32 +0100
Message-Id: <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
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

Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
parts") introduced two regressions on DisplayPort re-plug:

1. msm_dp_display_prepare_link() called msm_dp_ctrl_on_link() on every
   prepare (even when power_on was already true) and unconditionally set
   force_link_train = true when !power_on, causing
   msm_dp_ctrl_prepare_stream_on() to immediately re-run link training a
   second time right after msm_dp_ctrl_on_link() succeeded. Only call
   msm_dp_ctrl_on_link() when !power_on, and pass force_link_train =
   false to msm_dp_ctrl_prepare_stream_on() so it only retrains if
   channel equalization was lost.

2. Splitting msm_dp_ctrl_on_stream() left
   msm_dp_ctrl_clear_training_pattern() in
   msm_dp_ctrl_prepare_stream_on(), clearing DP_TRAINING_PATTERN_SET
   (DPCD 0x102 = 0x00, which re-enables the sink descrambler) ~45 ms
   before msm_dp_ctrl_on_stream() enables the pixel clock, programs the
   TU, and switches REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO.
   During that window the DPTX remains in MR_LINK_TRAINING2 transmitting
   unscrambled TPS symbols, causing SST monitors to lose symbol lock.

Move msm_dp_ctrl_clear_training_pattern() back into
msm_dp_ctrl_on_stream() immediately before DP_STATE_CTRL_SEND_VIDEO.

Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  6 +++---
 drivers/gpu/drm/msm/dp/dp_display.c | 16 +++++++---------
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index b896196cf244..779f743f9418 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2616,9 +2616,6 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
 		msm_dp_ctrl_link_retrain(ctrl, panel);
 
-	/* stop txing train pattern to end link training */
-	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
-
 	return ret;
 }
 
@@ -2663,6 +2660,9 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_setup_tr_unit(ctrl, panel);
 
+	/* stop txing train pattern to end link training */
+	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bce641d7d893..b8373740275b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -632,7 +632,6 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 	int rc = 0;
-	bool force_link_train = false;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
@@ -650,17 +649,16 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	if (!msm_dp_display->power_on) {
 		msm_dp_display_host_phy_init(dp);
-		force_link_train = true;
-	}
 
-	rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
-	if (rc) {
-		DRM_ERROR("Failed link training (rc=%d)\n", rc);
-		// TODO: schedule drm_connector_set_link_status_property()
-		return rc;
+		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
+		if (rc) {
+			DRM_ERROR("Failed link training (rc=%d)\n", rc);
+			/* TODO: schedule drm_connector_set_link_status_property() */
+			return rc;
+		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
-- 
2.25.1

