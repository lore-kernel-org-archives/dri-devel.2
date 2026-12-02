Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92159606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llpyNw/3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F1D310EB09;
	Wed,  2 Dec 2026 23:46:56 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1026B10EB09
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:46:51 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso12225066f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255209; x=1796860009; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
 b=llpyNw/3A5CJr+jd/BILipbdmUYITlNdKmRr7HC5nS2NufZdPYmkxlDo7JY0HiHz+R
 Ggj/v/MfMpykyDaFP6GCNOFHl3E3ZADtkAI8S84Nuhtc/fPF+rSi5K/5eO06MdaskYmJ
 vF8oAN/cf6ch21TN35U0ZSi3/R6D68oIfQvviXoGwG6e/WSmqpmuPADf8fnUGmFzUOd4
 KcpmD8UzXW2IsptokJ1AB35xdzqt+Ql2FXfCKxILi3Z6msR+rMkDQNITMoCdDxiD0pri
 YVfxdYbLAVDT5tvN6/JaJa6XqC9SAggHTRoebHoymUvm7Ib0uwMBAnWOAZZW7k+YN10R
 GcQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255209; x=1796860009;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
 b=bkWgAmFkebYwHf7k26vQ7j/w4cE6BtLbOyQYb8XRMZyFYbHgnBy246R3EWFDdChLgd
 qVLyWYK4RQ83JOo3HxC3awROc0LVs/RmPLsgFj4DrOpNN3xrLayhJ6nQKaAAgdw3elhu
 UyykJz9/sTH5g/5747U7EQflplBCXn8/fMKbJQI3+dsFv2hgTrgcueHuzW/HHsDerK9I
 6Vfpqb5LXbl4LnEWH6KJJRRjxYbpFtogL95bM26ThtKHaWLDgV6tVXGd/CmBTNeQyzrW
 OfgJcVN0stcZ0UQb0FnoWXRWXQY0X6rwsAiDhYvcMxjrIluw63wWLPN5yqLKmv8i1O6Z
 MxDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHiWG1BH65EfF6FxDf6LENnXIPYjkxnjFRrmi4Q8gHneGWvzsyU1oi98nlObxD/HqPSQ/+iCMktp84=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/g9cBKT/cNpuarc2tuDCptTMdtIKPIgjmcRcMmziNDWCvsyCZy
 X0g3Q8Gk+rp/XBDN320Tb2X2K6HeQ0V4xtxViwgeCVW5lIEynAlF7MQ=
X-Gm-Gg: AZFdTZf3/wqAV8RBajNV0QzdPyHuFKxA63xFsfF0pXp5jlcXBwnPlP+5pAOnHy2v1mo
 7KjKhLfSN3Hu1RUZ1WNGC5bjVDoeMtGqzmI+iraGvVEQwLNRzVPEtHSS5uWQdvdiAvoKkwLWfYR
 1imKrDFW5EFx5zADz9miuIeaKy7ipUUX0QHxMSWNH90ANq1Du6ixvQ0NPgof84QCKrP2eEK3UJ7
 qZLgXwRLZOKQS/6wJ4aJvmgkEbn9kBb6TSzu+IUL4pZphrDLejRpB+vSfzvCjBoYa7ldIQhw7XP
 MQahtCkQryeVxQ+VEs1PUGSOAPwQKWyhxrSCBHgmdIdsTNLhxg6LS/WfdMRGSM8GaJ3MN4v/9Jn
 pNzcRlfbCd531nV+w8cGAC8gqcQ/ADj7ClUMWGzN/4F6WH4V+H5ZpYBIZgi/7sV5eLWkOgoba/Y
 OrjONj+G//rt5jdojbUSlB1XnJRiEwvVZFJRjTuuNHOWDXrQN3FWMudTELWwMXH37eGBsr2EMtU
 GGURgsQJQ93GBrmggALi3czOltgoVRbKGuMr8GPWtjoBZ0fQ3OyHTrydx5BRj9yH8mn0LQ8AwOv
 RsC1drlbwSvdh6PNiB+Bgzi8wM+V7Wh3U19YnmH6Fvx00jgUsxKQObUMUbX43u/Ci7bNwIPZcy3
 30qrsfNY3/Dij7uc=
X-Received: by 2002:a05:6000:4705:b0:48f:c4fb:6bb6 with SMTP id
 ffacd0b85a97d-4abb400bb83mr79936222f8f.12.1796255209357; 
 Wed, 02 Dec 2026 15:46:49 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:46:49 -0800 (PST)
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
Subject: [PATCH v3 01/11] drm/msm/dp: configure voltage swing and pre-emphasis
 for all active lanes
Date: Thu,  3 Dec 2026 00:46:30 +0100
Message-Id: <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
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

msm_dp_ctrl_set_vx_px() only populated voltage[0] and pre[0] in struct
phy_configure_opts_dp and relied on phy_opts->dp.lanes and
phy_opts->dp.link_rate remaining unchanged since
msm_dp_ctrl_enable_mainlink_clocks(), which leaves them stale if link
parameters change during link maintenance (e.g. DP_TEST_LINK_TRAINING).

Populate phy_opts->dp.lanes and phy_opts->dp.link_rate from the active
link parameters and program voltage swing and pre-emphasis across all
active lanes to match the generic PHY DP configuration contract.

Fixes: 937f941ca06f ("drm/msm/dp: Use qmp phy for DP PLL and PHY")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index abd3dcdad03c..b896196cf244 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1374,13 +1374,18 @@ static int msm_dp_ctrl_wait4video_ready(struct msm_dp_ctrl_private *ctrl)
 }
 
 static int msm_dp_ctrl_set_vx_px(struct msm_dp_ctrl_private *ctrl,
-			     u8 v_level, u8 p_level)
+				 u8 v_level, u8 p_level)
 {
 	union phy_configure_opts *phy_opts = &ctrl->phy_opts;
+	int i;
+
+	phy_opts->dp.lanes = ctrl->link->link_params.num_lanes;
+	phy_opts->dp.link_rate = ctrl->link->link_params.rate / 100;
 
-	/* TODO: Update for all lanes instead of just first one */
-	phy_opts->dp.voltage[0] = v_level;
-	phy_opts->dp.pre[0] = p_level;
+	for (i = 0; i < phy_opts->dp.lanes; i++) {
+		phy_opts->dp.voltage[i] = v_level;
+		phy_opts->dp.pre[i] = p_level;
+	}
 	phy_opts->dp.set_voltages = 1;
 	phy_configure(ctrl->phy, phy_opts);
 	phy_opts->dp.set_voltages = 0;
-- 
2.25.1

