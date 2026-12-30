Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E311606A68D
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NRtLdKeG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XD8yQdKI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC10A10E925;
	Wed, 30 Dec 2026 18:34:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A457910EC14
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:22 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIRWnW682683
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DDMm4tJpEcIHXjjDybQuVS9h673J5U77k3MAH8uMC4o=; b=NRtLdKeGwkA5H+Vm
 8pOYDUdoQkEJ1CQKtfawyW8XvGAN4WNfhxsQzm7h1YY0wiiF1r2ywHMcESQ9PJyR
 S4RHaBwNJuUA10F3ESHIWeM/Mlu9Vr+XrJNi/vbLCFaBY2AqDYiPNx3VmsGhCaT+
 jziHV4eh+8+TXvVrS+1ilnxN3C9DYvsDuk5+e3ZggSx/esF9XMOWnK1BW5BdBgMS
 EODjjQIKB/tsSvCEmWyfq7af9DjWnCBbhLTwFyo43DNTgGxUa39VoKplTdpIjT6S
 T9F7k+JgVBc3WgqdzJJOaGwHITSXiYgJh9KHVNRJpF+46k/fhOgFT17Xz6xv8m7U
 Ery0kw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevungj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:21 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f586c53ab6so71350325ad.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655661; x=1799260461;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DDMm4tJpEcIHXjjDybQuVS9h673J5U77k3MAH8uMC4o=;
 b=XD8yQdKI8OVI7AM7DpvBGYtGyxyNrFr3LdcVbiROv+oA/0aiM5MBne7FzbkLEFcyvW
 kCSX7y8ngXZnfq9AR7y0dbhW6RXIE7Tt953dUK14Zf9YCM4ENZaDTHLtYcsf2cU6SOkI
 cnzCtUi+zMj9d7Q9z14fGWBIdCxZ/PsrWgDqz8e2XPNcp+EFyonoqVNfVXJc1yaoNO95
 gseRLDwqNG1238woI24rftQVefLOtAQ9cVleLuK2ZFZCkCGyaqJiqIh+nQKSs6cLa/Tj
 K0xJngrbxO9o6vnqOCMbMRPtCDCZjT2Fp4Sjidkv2QImEOgUjtJ37hnB4li1WK+V095L
 sScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655661; x=1799260461;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DDMm4tJpEcIHXjjDybQuVS9h673J5U77k3MAH8uMC4o=;
 b=a6B+1hHH2XVm2liHBAXyp8cTAZ52hrInX9Mu7LtnytEuH7pDlv7znYRZBuVJu5kfaQ
 govAdrG1tyMhW0NYT0oGWhA+iERftK7KyqMRFnBJcUJO5RPq2l7+nZS6U2dIQKocTIlX
 swc+1z0S2JgvFuZ3faeH4W9e38rDEmZfVoHAeX3cM8JBNVlMJ2RbDKP3EOgaRiN7KBsg
 JekmI+uNm18VQjY5213KS+FjcwimIr6wMbeOwxDftfHpTW+oXhyccbhv3T5lTllLzzwi
 JEAQUy/1Jfm/OHCLQEDub3P4cRWYgDpv598F5adz0i0C6QqjpDdOsza8Jgnbby8dcoBt
 b8GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFf/ZTEk8YHZ6BunbGkTo6Iw5WN3Jt/Cb76wvZHThEQMBNI1Qsg6zoGfRmxpp7AAMZ6Pu0sUmoR8l8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFluCRqJBXr4Lzhr78yEAzBnhBLwuaNiINcNx9Zt5S98h7knrcX
 puMKe4LzWRtN0rXQmafY9NFRZ0iGayRaZklvf6vWynNot5GeSJk3WTxqvbNVe0X0Xnn1D/nJqRV
 dtCk90QmuS1InEM4MsuhAbTcedj2C3O2eeYzaGIfV3x+QIjl1n4iKpR1UxWuPOAp2UxOLjxc=
X-Gm-Gg: AZFdTZd8D4gKiDy09U8tYim4ZYSSN6nD0/x3sPxN1ILDS1nWmQI6d2aAoBR8/Ih+Rrt
 RDbjQwAuY+HkTG8+HB9zW40zO7nqFEluB2KYrkOVklzlkb4+yX1Vy7y+OkjIVZjMrF52DNbOEBn
 6/3maM8hAPxFnFeMY0T4y1eZFICsu+sRAaPjydGV4uMGR+gVDZvw7caYFoWzoS0Gqt3EQ1MRHsU
 WIuDN7IZyWEIy8oyCucrLix43rfNjH0UkoeTWtp/MRttGO0bk3fH2RJTQ57CIbnbS+yXKGFrLC+
 xCVOQLRL3v3LTpcgRIQPiBZr+1+U1VdgFmU/+MZ32mt6ggBQ+HqRyDTcQpu58YVUkxWJ1Ah6iNs
 kEhG3i6gWpVGzvwFZ1PjwyziubOMkcrkiN9DAFHFSw7a2iHh+GN+Sqpu7dtWWFU7BquctHCx3UY
 fq1xncBZ5izfHmcqKDlECZ
X-Received: by 2002:a17:902:db0a:b0:2f7:6c3f:a756 with SMTP id
 d9443c01a7336-2f772128ccdmr177704625ad.32.1798655661153; 
 Wed, 30 Dec 2026 10:34:21 -0800 (PST)
X-Received: by 2002:a17:902:db0a:b0:2f7:6c3f:a756 with SMTP id
 d9443c01a7336-2f772128ccdmr177704405ad.32.1798655660623; 
 Wed, 30 Dec 2026 10:34:20 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:20 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:43 +0530
Subject: [PATCH v3 07/15] drm/msm: pass DP DSC capabilities from DPU to DP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-7-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=4409;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=1UIp0pwiOkWVi0goE/OXdJH1QpR+kXZKy0l9fCjbqJ4=;
 b=7GoqdzagS0OzAc6mCAr936AOMvJ83cJiG+eOfsqKjAS2Lfm/nOOVJQNfSe/ooet2/H3Iwh1+r
 FQcAgJCFzlkDMyT+mdYeHDl+eJ5SWJ64rGfSDNZx8bLsIXYJ3akxug7
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXwtu3Y7bNNFar
 rYPU/t77O12V64COcch4/ndHIRhr7PhZkLp3L5P88CO0yzrp19sjenBOhv/wCMFJyXcvZjenX6N
 oSC98pP5g6oA0uZtV5w1xLMJDLwiBAA=
X-Proofpoint-ORIG-GUID: X3tiZCt0qDY-wppbErwiNQibv09jupM9
X-Proofpoint-GUID: X3tiZCt0qDY-wppbErwiNQibv09jupM9
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b354eae cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JjSPrLcSz3yHcpqgcecA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX+itUAkNExHbp
 qAigSC6QIf8rxhxB8fAZEfxj10sEgJhUx71KSfXpyrFCUVPBKsewdYOo4bzathxLl7B2XXvU612
 aoqLy4iG/V6nhN+gGmykzfe/fG5dTLDV1/FD53e97f61WDuyG0V2ajzv0SoEOULGVLJljR+KNlq
 0H+VjztgOT/YncPbiNUT1Kuo1EeB6s/xrVW8PATkSTATLE44HP8kzVhkrV7OwxFgkOqovwwTBXS
 mEEN3Z/lXaezlaSll7SSI/+W6gsYDtqmaKGHxnujgyXptNJaw7iTJWAU8wSNs2GDJfvUE004hup
 QfQ7J9Oul3Nq8q/3RJcLOvUGWeeiDjDm86wfmeyEdXp5ORMAHpu+Cbdk4KNXEup4g926VAKHzQF
 ZoQvy2SBtSAoSgF7MfPx7RAm9HUOHf6PMFNgkGrZI8nJmWgKqGg3TCF8ynVGAIa2m279cJjt/7D
 MTd2TOmcCZTI7x/52kQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DSC support needs information from both display blocks. DPU owns the
source DSC encoder resources, while DP owns sink capability discovery and
mode selection.

Add a narrow interface for DPU to publish its DSC encoder count and
input-width limit to DP. Provide a matching stub when MSM DP is disabled.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h | 3 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c        | 5 +++++
 drivers/gpu/drm/msm/dp/dp_display.h            | 2 ++
 drivers/gpu/drm/msm/dp/dp_drm.c                | 8 ++++++++
 drivers/gpu/drm/msm/msm_drv.h                  | 7 +++++++
 5 files changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
index 7e0dfed99c71..696a540c7137 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
@@ -24,6 +24,9 @@
 #define DPU_MAX_IMG_WIDTH 0x3fff
 #define DPU_MAX_IMG_HEIGHT 0x3fff
 
+/* Conservative input-width limit for one DPU hard DSC encoder. */
+#define DPU_MAX_DSC_ENCODER_WIDTH 2560
+
 #define CRTC_DUAL_MIXERS	2
 
 #define MAX_XIN_COUNT 16
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index f07d20328769..76b2b35c1977 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -687,6 +687,11 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 		}
 
 		yuv_supported = !!dpu_kms->catalog->cdm;
+		if (dpu_kms->catalog->dsc_count)
+			msm_dp_set_dsc_caps(priv->kms->dp[i], dpu_kms->catalog->dsc_count,
+					    DPU_MAX_DSC_ENCODER_WIDTH,
+					    dpu_kms->catalog->mdss_ver->core_major_ver >= 7 ?
+					    2 : 1);
 		rc = msm_dp_modeset_init(priv->kms->dp[i], dev, encoder, yuv_supported);
 		if (rc) {
 			DPU_ERROR("modeset_init failed for DP, rc = %d\n", rc);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index ee7ef45f5527..8a7c60b3d8c6 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -7,6 +7,7 @@
 #define _DP_DISPLAY_H_
 
 #include "dp_panel.h"
+#include "dp_dsc.h"
 #include "disp/msm_disp_snapshot.h"
 
 #define DP_MAX_PIXEL_CLK_KHZ	675000
@@ -28,6 +29,7 @@ struct msm_dp {
 
 	struct msm_dp_audio *msm_dp_audio;
 	bool psr_supported;
+	struct msm_dp_dsc_caps dsc_caps;
 };
 
 int msm_dp_display_get_modes(struct msm_dp *msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 1e2ba6db8f16..030a210a3393 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -95,6 +95,14 @@ static enum drm_mode_status msm_dp_bridge_mode_valid(struct drm_bridge *drm_brid
 	return msm_dp_display_mode_valid(dp, info, mode);
 }
 
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width,
+			 u8 max_dsc_minor)
+{
+	dp->dsc_caps.num_encoders = num_encoders;
+	dp->dsc_caps.max_input_width = max_input_width;
+	dp->dsc_caps.max_dsc_minor = max_dsc_minor;
+}
+
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 54dc615f7092..0676822691a0 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -353,6 +353,8 @@ static inline const char *msm_dsi_get_te_source(struct msm_dsi *msm_dsi)
 
 struct msm_dp;
 #ifdef CONFIG_DRM_MSM_DP
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width,
+			 u8 max_dsc_minor);
 int __init msm_dp_register(void);
 void __exit msm_dp_unregister(void);
 int msm_dp_modeset_init(struct msm_dp *dp_display, struct drm_device *dev,
@@ -377,6 +379,11 @@ void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state);
 int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state);
 
 #else
+static inline void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders,
+				       u16 max_input_width, u8 max_dsc_minor)
+{
+}
+
 static inline int __init msm_dp_register(void)
 {
 	return -EINVAL;

-- 
2.34.1

