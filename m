Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD62606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U5sSmyLa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZ5HPdcx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A41510E574;
	Tue,  8 Dec 2026 11:06:05 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC2B110E574
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:05:53 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88G0UC226106
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=; b=U5sSmyLa3j+ztMM1
 LJMab/UXsrmB7JlzdvJmJXmbegtO6fUCQBrdYwOQQ1jLgdFnGbkLXIfo77vyCLKc
 V9gSBwdNGIxRh6izVzMuLUg1GAnS3SMfIl58YFr0cDn6Wm1L2SQ/bJeH+m5+vYAV
 w5ZbN4SHZ+jU+4budQr3Sm11gs/UC4mpokK09xjrux/tktC4f/YlfhAMCM/Wx88K
 +DpV2Com03Tjk44xyCccPAjXWHTmRP+WRaqVhtXeshR7nJ50XoYYtdpOw4RH1J/a
 cTchw/ENVnwitipvu2koSjIIXzS+cZpINwu5Ad4rABADr53lGS6mU0QUvujsjMnA
 gqUbYw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjny-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:05:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-934963b2bc0so791922785a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796727952; x=1797332752;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
 b=HZ5HPdcxL7qToOWPRCNB7bA0kCz0zTlBF6nshJHpiGWeRehg0jwepdgVw5eJWXbQGr
 srUFfT0y+I5C/VD2gIZ4WE5VUwfV9Jd/bo864b+lcQ9tbHxlZ7W9EbXkqpeAaxNhbqC+
 OsPfNZtSFSPnkVF3pcPS5kVxIV7UFO51GXOrO6XbaHetKISplTgQroH1MtyqY2uTa9ya
 fm4o8E7YkukUajLV0y2KGMDvTrHiI1y8K0LgiFQ08Q4mVan7rEJUp9LbcIiPjnCIVnNf
 dFuKIKucjSsBP9aT0ClGm2JcVjLXRfaPyh455sjjaPKBKyryOSAeB/RqAtdwUEke4tnM
 +Z0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727952; x=1797332752;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
 b=kAcPFxd4IBUND5bhRsdRkuW9ATAmzheqPpExr1LEKb2+ygLlIU0gk1VQ4UftDlC8ab
 ZSKtPBuSlUhoy4Uy1zHQXH188QKmdWh58nxI6yaSpfCrWHLmi3P1i3QQuHjHUhgEcqLB
 DBZTM9H4y/c55zHEaWKrSPI2bzwvk1qIjrWOagUyxJy6TNwHlp6nHjPgQ/t4kGSUle1R
 7D5QXOWL5c3uwid3tXPsyEu48SpYaEgPUxO5J0OPWGQHd4mPQW4nwPYkKM4MAqxdVXZR
 1EOttEe9Pa2LF4PJrFLGcd0Kl68rM8DZywBtJVEI4eD0pZCI7H8947ZKSyEz1ABpOFrg
 jk3A==
X-Forwarded-Encrypted: i=1;
 AL+hErH5uL1iViKA476AA3/73kxp1A3xPAi68R5xvR3bp3SkEMy1j6tUnXbtCOiW+m9z8+L+bcAkbStmdvk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/9niuRzePOfU8fOLOVcVd9s4BpPDB2A2d5p2KDy5cqlbDCLt/1
 mRsn8WNIfr7V83S1WSjJZu4tQ49Jw8Jh/xrf1mn0Gtv1vxmprhxY1RC48Qk+6vK4ew3yEJbW/1H
 MayX3wN0Uj8xWYO3CV+1nLJchWroI4tu7eLk6Rj2OS7uLtgqdfbqYrxfKiIB+8+D5Qwbv8q/Ljv
 xdn+o=
X-Gm-Gg: AZFdTZfzH9AvUa0xA3jr8gPMgAvADotB+JHAQCsLE6nJSdIgF8N/7MxH/m9CiCEXiB6
 ToKHSk16JI2iQ2VJP6iJTSG/4uOfK99C0cLp3H5GpsD2DJi3vSeK7/f7fYbLr7CHPRxV4y34UGO
 Vp6akIZQpVP5v6VTeu0YS75lsnXy8TCm4SJrxzwmsCf4PTChL+lycq85gGz65JntcjXsoA5Zzb8
 jR/iTpighEY1TQH55MNT5SVt/pUhkj8YHzcVOtzB0eOnfxri5ey90oUxbOReaaAiy8SBCNYWyz3
 AK1tG26ih7t/XUDRUOfpY7sQuyuL3d8IbIRWpIzbvNnHq2ospuqN6zoy3bOu6AjDk/tBN2tXNtB
 mgtl6oUE7ztAExqBrHYmCsPicCrHtRYLid5du+d2V3+51otIB8AeERtxG/LMIlUIybcbu3d72Lc
 JGZjCRo3QMvmytIHYwgbwfO64cIvwO2MjcOHwV
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id
 af79cd13be357-94a827e2a6fmr2024821085a.24.1796727951831; 
 Tue, 08 Dec 2026 03:05:51 -0800 (PST)
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id
 af79cd13be357-94a827e2a6fmr2024816985a.24.1796727951175; 
 Tue, 08 Dec 2026 03:05:51 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:05:50 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:26 +0800
Subject: [PATCH v10 02/31] drm/msm/dp: add support to send ACT packets for MST
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-2-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=7119;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=mn5Ha5FCRO1tqXNu2G5k4VeFMtN3zgN5HEGU8gqWcMs=;
 b=AGkV5hnvnAhNV32y7sYs6ptcxpNf0Gi6UGE5Js+3HqH7erAKuRqbuqNHkMylEVC0BjkzCDf5V
 dUfqiGRola2BW3PgVGNphu5+E6He5pMeEe23utQv7M3Twj0gO67rEwi
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX59Hafc0QeAVU
 DSmXXwRwCtJ3e7AT708eUrQPB3wL8NzEXrWuLMGbmfQbRiwsxuyPBhw7KRWGNRhD2jXg1xZIAV4
 pjAyJkh8TbyhDug8QS9nmkpoHZqeULpE3KZKxpoTIXkmzuUG3Vf3CLALwWE8h6BskTUdLu3moiz
 HMjeDrWuqv6vFRtyh1VDJGb+ntZ+yj7rCNuF5GcUcgPeBTY1OE8S+3jfss6Bo9xqkS1OSvkPsfr
 tDXAxHxgRBPFC1nfhr6raWbpC20lSwZ1seR5zRE09G3XPZWniUB5hnWzmT99pfDJEe8MbFOr2ou
 pT+SROCMZdtfyzleloKEQUkI6QH5XJm+QCJdOAPBmWqBHUo3dJDSCCPmOQp3lw9qDTm5Nh/isrt
 gGhh8HYqt+5xSIq764RkbAY5Y3oNP+rSqP5xaah7bTfSOoBqzcZtH1D9/rmM9hiT7smq4uRVx83
 kegp/QY3wb8TSJ4gH8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX2QTjEd9yIPHD
 70wmG+LFQg3tTMHkCw00Tzc+AoM9zRIHJERofej6fIXVKNoSU8HLkRuCYpa+lYiU8tjdhwuS7nX
 kzoghjpzj3FCouDq9zMR4a+3M+mTh+k=
X-Proofpoint-GUID: WF9jkLnDhDBLjUGzMD42lLP0gbh9tsYh
X-Proofpoint-ORIG-GUID: WF9jkLnDhDBLjUGzMD42lLP0gbh9tsYh
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e491 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=F2S7ry5v5sxRTjZyeP4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

Whenever virtual channel slot allocation changes, the DP
source must send the action control trigger sequence to notify
the sink about the same. This would be applicable during the
start and stop of the pixel stream. Add the infrastructure
to be able to send ACT packets for the DP controller when
operating in MST mode.

Add REG_DP_MST_ACT, the ACT trigger register used by this sequence.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 50 +++++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  5 +++-
 drivers/gpu/drm/msm/dp/dp_display.c |  3 ++-
 drivers/gpu/drm/msm/dp/dp_display.h |  1 +
 drivers/gpu/drm/msm/dp/dp_reg.h     |  1 +
 5 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 185d2dd55feb6..86b6e79913e3c 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -142,6 +142,7 @@ struct msm_dp_ctrl_private {
 	bool core_clks_on;
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
+	bool mst_mode;
 };
 
 static inline u32 msm_dp_read_ahb(const struct msm_dp_ctrl_private *ctrl, u32 offset)
@@ -244,6 +245,37 @@ static int msm_dp_aux_link_configure(struct drm_dp_aux *aux,
 	return err;
 }
 
+int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
+			     struct msm_dp_panel *panel)
+{
+	struct msm_dp_ctrl_private *ctrl;
+	const struct drm_display_mode *mode;
+	u32 frame_time_ms;
+
+	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	if (!ctrl->mst_mode)
+		return 0;
+
+	mode = &panel->msm_dp_mode.drm_mode;
+	frame_time_ms = DIV_ROUND_UP_ULL((u64)mode->htotal * mode->vtotal,
+					 mode->clock) + 1;
+
+	msm_dp_write_link(ctrl, REG_DP_MST_ACT, 0x1);
+	/* make sure ACT signal is performed */
+	wmb();
+
+	msleep(frame_time_ms);
+
+	/* Hardware clears this bit after sending 4 ACT headers */
+	if (msm_dp_read_link(ctrl, REG_DP_MST_ACT)) {
+		drm_dbg_dp(ctrl->drm_dev, "MST ACT trigger complete failed\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 /*
  * NOTE: resetting DP controller will also clear any pending HPD related interrupts
  */
@@ -2623,7 +2655,8 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	return ret;
 }
 
-int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel)
+int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
+			  bool mst_active)
 {
 	int ret = 0;
 	bool mainlink_ready = false;
@@ -2635,6 +2668,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
+	ctrl->mst_mode = mst_active;
+
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
 
 	if (msm_dp_ctrl->wide_bus_en || panel->msm_dp_mode.out_fmt_is_yuv_420)
@@ -2666,15 +2701,23 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
+	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
+	if (ret)
+		goto err_pclk;
+
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
 	if (ret)
-		return ret;
+		goto err_pclk;
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
 		"mainlink %s\n", mainlink_ready ? "READY" : "NOT READY");
 
 	return ret;
+
+err_pclk:
+	msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
+	return ret;
 }
 
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
@@ -2703,6 +2746,8 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
 
+	ctrl->mst_mode = false;
+
 	msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
 
 	phy_power_off(phy);
@@ -2884,6 +2929,7 @@ struct msm_dp_ctrl *msm_dp_ctrl_get(struct device *dev, struct msm_dp_link *link
 	ctrl->link_base = link_base;
 	ctrl->mst2link_base = mst2link_base;
 	ctrl->mst3link_base = mst3link_base;
+	ctrl->mst_mode = false;
 
 	ret = msm_dp_ctrl_clk_init(&ctrl->msm_dp_ctrl);
 	if (ret) {
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 80d9258501b49..41a69447001cd 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -18,7 +18,8 @@ struct phy;
 
 int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			struct msm_dp_panel *panel);
-int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel);
+int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
+			  bool mst_active);
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 				  struct msm_dp_panel *panel,
 				  bool force_link_train);
@@ -59,4 +60,6 @@ void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
+int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
+			     struct msm_dp_panel *panel);
 #endif /* _DP_CTRL_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ce96e69049d23..15fdd4180af49 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -679,7 +679,7 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 		return 0;
 	}
 
-	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel);
+	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active);
 	if (!rc)
 		msm_dp_display->power_on = true;
 
@@ -1525,6 +1525,7 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 		return;
 
 	msm_dp_ctrl_push_idle(msm_dp_display->ctrl);
+	msm_dp_ctrl_mst_send_act(msm_dp_display->ctrl, msm_dp_display->panel);
 }
 
 static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 83117e7619f31..472429d092009 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -19,6 +19,7 @@ struct msm_dp {
 	struct drm_bridge *bridge;
 	bool audio_enabled;
 	bool power_on;
+	bool mst_active;
 	unsigned int connector_type;
 	bool is_edp;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 265da58e064cc..9263e61c794c8 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -330,6 +330,7 @@
 #define MMSS_DP1_SDP_CFG3			(0x000004e8)
 #define REG_DP_DP0_RG				(0x000004f8)
 #define REG_DP_DP1_RG				(0x000004fc)
+#define REG_DP_MST_ACT				(0x00000500)
 
 #define MMSS_DP_BIST_ENABLE			(0x00000000)
 #define DP_BIST_ENABLE_DPBIST_EN		(0x00000001)

-- 
2.43.0

