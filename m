Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48164606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umi57RnU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABAFF10E7AE;
	Fri, 25 Dec 2026 23:25:27 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0595C10E852
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:25:13 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so1432494f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241112; x=1798845912; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
 b=umi57RnUGe60iZAd3ffc+GZ0O59tmlY5Q92/C5eCHWiVhkCBPmbZTiUY3uM+2tZQpH
 mnZFBd0pe72oFnHrZR1C7J8aLmoIVpDAa4kA0F9sTgBGaObp6jdI/juPFugjL9OvlbN4
 MGPVyhfriheYHhjxsgur0oaJvoB8vMipnyqSiCJhPmyhS6t+ErWU66c5RWa3etfUUmlX
 9a/NRzcYv0ZJwW47uDNcxYYrgwDvAaNC2Umt/IcE0wtL8HTEDQ+Tj+1arII/4LsvniAZ
 O2S9ow94aIvd1n4tiBKQjL20swDMt3ZWYNBpHvcCcDSyS43KPjKXxXQDFCkxhKFC/G9G
 /U2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241112; x=1798845912;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
 b=lavfz/7orHhTRGzP6dzXQ5qzHLi6g3TDxx81HGlJQNFi2Dq01EXMOl44cXunN9Ko5N
 ntmZKRqfnl0+ji15gF+BjCpnh2IChwfzM1UXr5inLTOL+cQfp3KqEf6bqFuPtCSaz00P
 D4a7fF1X1dcj7BaUZ5XDpBzgMnShy4+V4s5KoUNr9eccEITyUAlic6+MluvHKpN1QBsN
 tjf7csfQmUIPQfSmDp33lH8eXaXhxYH60p7Yfa8JcQnJlRqa8g6BbIoV/zy4sx/zkNL4
 fwVcuMgBEZLDWleW8gf5i8WXKt+Evu6Fzxs1AkfkvXvonNczvOUZOI26vE779T2JKeKu
 +tOw==
X-Forwarded-Encrypted: i=1;
 AL+hErEwcq9UB6mPfjObZnxZUIuw6wYzTOWuxyQNxKO7BPGCdlrR774NGp+V8bjgPl/kALBQIlFyuvU6GK0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2nGr7gXDmgHrVNHPvCDTbhUbzEe1587tyeazrO5LVcvkvFUlC
 kt0jHdyFMMhsbR+R0uI9gkeoDOykloRaQo0CO1exPNcMf5S7p0CJsZw=
X-Gm-Gg: AZFdTZcBQdYn6cFDIu3QMPr3Nane/gpazkESX4R7+0eZhduHQZEOTYPzG87Xhrbz/i3
 mob7ti5XyWHzEApUs7aOwCJ2g6XjKcvG2IbbeeZqJ5VRubvdiNWV18ZRhUeIpvxyM0vMrrhl6B1
 7CldiwA/3wTMNAARUq/QSYW4g5ZnjeW0/1ZCG7czhjZ2Ibl8SSGbu8SQIOXtglbNXJGOxyR86YS
 QZrGLMFq2748+SMxis5i82nDILVbs2bwfzx/nZ4H2x5P2d18I8hGOl0J/l8pmyBHgMXqa3otmgv
 Mb33qFlFb17cqlVer+rRJlyQzXvop/UmwxxYjQurL0n5zoRuoouddKoTZCZ02SMk9HfF55skydP
 rTl05UJOU3UImdtS1GL6+ulFwQoJDowL1Wp0o6aa2m+d6grRJasvLqybBMX1EKoRRTOg2o0MPda
 ZHBgRFNgDWpDFmGCGAd/YOl4Zy0noBBXL2AVlPK/gbl6ZYhjyFo40WeoY196bbEU4+CXu4B5edv
 F7EmPfTRzofC8bkdsYT35bI9deETfdQ974Qu0IuhNPIX7lAJ1PKK9XHB8Dg4mNmiZQ6dfmx97OA
 /ziu5qiYwpM5Lpq9KLAsBk4CfzG+IzLAL+bSt7oianpWMlvywLZb+BGSY/x91DYOC44CP9Qem59
 UalT4ndB4qPo6ZzIyaA==
X-Received: by 2002:a05:6000:1849:b0:4f0:e68f:e2ce with SMTP id
 ffacd0b85a97d-4f0e68fe4c5mr21168507f8f.48.1798241112330; 
 Fri, 25 Dec 2026 15:25:12 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:25:11 -0800 (PST)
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
Subject: [PATCH v4 1/5] drm/msm/dp: configure voltage swing and pre-emphasis
 for all active lanes
Date: Sat, 26 Dec 2026 00:24:41 +0100
Message-ID: <20261225232445.23102-2-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c10f77486c9c..c67c174e66a5 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1528,13 +1528,18 @@ static int msm_dp_ctrl_wait4video_ready(struct msm_dp_ctrl_private *ctrl)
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
2.50.1

