Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E8E606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5oHZQZN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJCrw67d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13AD510E181;
	Sun, 20 Dec 2026 13:39:29 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF44E10E85B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:02 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9ovTq150664
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7YS09rxSLt1fP3gIoSXPEp48CJFVdr5Kep2o/oBnnb0=; b=Q5oHZQZNzGj7B3WN
 t/1/6+MPU7ZigUehm35YDh/DLEB2+G8AwGjT58uspE6Tw/ceAZTgvviwG/+cSNAR
 pzYB0ifvo9ub5fUv1mbYVVcV5vvCmtE+zBwyRvkU25EsZhcnQxkQhpIsBXYdaPv9
 aveobrmWD1oKqR2Xk4U1D7GoL08vHDP98uHUpfBPHLSolBQSHl3kp+vMW/dn6gx3
 7JgyH66XGkNInc1kwwFXz0kyIyVLI5aoalUWoGMzCISh5SUlFh0s3Uvtenuc6txi
 +27hnYz65sXDNCxdbJv7WvLiIoARslnaXj1Jmaxwc/Bhtl+bWAK5NiXR+jGiTWUy
 vVxkqA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hu7jm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:01 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-ce4300c33eeso21984a12.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773941; x=1798378741;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7YS09rxSLt1fP3gIoSXPEp48CJFVdr5Kep2o/oBnnb0=;
 b=CJCrw67dGX0EiG9iUeQ3wZUufBe+QsnkVUq8OPx5x1qrGKM7gS6kYkB20UDaJEu6Tz
 Apl+YzJiwUbfHahBBXajRY9rrP/G+0nIfZucdgkiBri6dDRLZnpEw0Z5HMWjj+ptJSsx
 Q8YYpTQFvaHAvcUf0LyFCJKHpSYlqF+Dvej0e2q6LFS4Wige8OZEkdHhRieEwCrnJj3d
 07Zc4wVIWPiSat7O6Udu4UrFYAia46RAXrAkP9Bt+fiyQgqAPbMyIFj5PtTNvitZYpIP
 fWWK4OMcI9diYd6yXWNrPPBSjcEFaeygCO7rgPil1PdWR0T/7TcrIIfMbfiwF8JLwIEw
 70pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773941; x=1798378741;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7YS09rxSLt1fP3gIoSXPEp48CJFVdr5Kep2o/oBnnb0=;
 b=KmUYkRCDb84azCl7FJi74gdMW40BPChU3rpRPWCEBAwonvrPOCcr++sVj67en6V6iI
 wyFIZwCbpNjK0sU9vVVy6HR70SJYiTrp4jw9w9L9UGghGZ9FJMR+kxNBkirQn6dDI4mO
 Qz/OXipIRFSpAjislYs11FgF/Pye3zuOCvvNIdQ8tXXoEOVKqONZ+7N/oAtumASMn7pG
 3eDatGHz/CUzmo7Vk/enKGvh8AeNRylNHMbJZyApxhm1/66g54dTpDNB0qtDabSVUy0i
 qzN4Vwv63XKeuZYkmRVU+6q7jzMOR8I96Ah3cyyGH300moOY3jgStuLYJQB9wfahgcYy
 S77A==
X-Forwarded-Encrypted: i=1;
 AL+hErHtFsr+ak8THhjpQ3W1vmdckp2062oLuT3zGpCq7jdeoSyOA6dDEuYtx4p6I4P2a1Kr2iH1NDNRQ8s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFgHFtKKoncntBRJ5ShgTSd1cXaus+PLHWSRL+rZPOYpD/j6arB
 Lr3rwmNl+ubZrxMksRxgIsUM1JwRdzN6l+lT7djchg5Or0WunFtC9vP20MDPi2sJuNRlrlR9WHk
 B3T6DG46LOgBRvVJ5K4fiWCyBE3r0bBmLfrUBWUzgFV2uLkDPH21veiN42W073gRUmKDlEomfwt
 jghNw=
X-Gm-Gg: AZFdTZeba3/r4IBc8b6v0h2HkpA+UK/oHU5qHijo/B5zT3LF9h0eTSat9poNXTxmoz+
 ewWwy9BawzFDDE4voh9a0MG2tBkLw0IVqKlDcmwz/1cmBk3Re+99ErS0B8w/Bow+usQ6tm2W8pN
 s0bynHlhzWCGFDIXhLlH0eJbC0fQhseKsbvKDovmjm7WqH9qN5dJ6YICZOtfABFTM2gyQyYVy/P
 50G6eKoeFhFg+Pil6uXq0q3NQ2TGhFHEPx2fIi3hF9T65nyhNyjU/yLr9+mfAdn0PLUlB0MU253
 Ye57kJiLhezNOSI4QrUzBwEg1ICXh0OKNj7Vl5jSrxD7HG3y4jhtseshgrA1TLJsRBgEn/MDHP2
 v6ktXQTI34Dd8J3sVaq1Fa9rmrH3HueD8tedHo+J21xJ7U4406RcyIAjtoF/+4z0h1IuIZyuhHK
 xR4wm/pzqPnCrpkvKjD9O2
X-Received: by 2002:a17:90b:54cb:b0:3b9:b940:d8c8 with SMTP id
 98e67ed59e1d1-3b9b940d928mr3009876a91.60.1797773940574; 
 Sun, 20 Dec 2026 05:39:00 -0800 (PST)
X-Received: by 2002:a17:90b:54cb:b0:3b9:b940:d8c8 with SMTP id
 98e67ed59e1d1-3b9b940d928mr3009859a91.60.1797773940144; 
 Sun, 20 Dec 2026 05:39:00 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:38:59 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:18 +0530
Subject: [PATCH v2 07/15] drm/msm: pass DP DSC capabilities from DPU to DP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-7-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=4211;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=57jpVJdEY/8JTGCl92SnKlYW4k3Uim6n9hs4x4jTmpg=;
 b=66cu17OKzQD5s0BF37pjXlxJ1C4Zb/WqM2zhSpjrJGQg5Gwj2T8kMHf7xJf5OOUF4hFKhxok5
 e+TR+WtSlbFAK/vdkov+K8lQ3Tr5oIixAM60vzkSsPmr9yYQK6/x4+2
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: wrbN6aYcNINmp46UGhH-Mq3GxxiQVbZB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX3o339iIOknHp
 Slk2YOc0wtwleRS04uJIkSvgU7TrJbVMyhsdo8cs4BLA3+GBXlm3aeD1mzbWV7dW5w0VMpWCt5g
 QN99W2taYWoGe1BOeDqiqAZsP/EL9pU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXxdFngPOQJTUV
 lsRYF/fMZd0oXo/jRubm7tXIHZx2mkiQtuDGDxPhCZ6CYJIv6voAVKeHhxcgcLkG1EkNp4SDMJh
 CcMGbbhreVe2c/C5iu8A5sxEsV7pVyW93W0c3yTkPnk9XFMIluCL+mMKtWQwzjkkqTAhKfCV55P
 Bdk/P+VIrdhw4wbBv/4nfIAvOcyWvk+xjawfftl90WZ2EIgj2S8Dib7dyNOY93xYGmzWhezeWRU
 aJ/nb/heEaC5za0RMOTQUUoaHksVzBeFNSSjoZNsXSoISt7+aAuqpIX/VF2FnnuT7CRDrqD+liX
 oAxppjodoTER1xbsosTOtmNaIXU3k+EeMAWUS4gYyoni+wujcFynbPE2kUUKCGkxgLu9HaQcXm9
 LDqedkSU9NUGYlaop5Y27FcDdPtnTLLWOh6gr6Ge0RF8LvQ2M7Qul9doqAC6nCehMgQRkB8JTX4
 zHv3PQC/g3D03rBhtTg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b27da75 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=MjmsqoIKMHi4WaqrfbgA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: wrbN6aYcNINmp46UGhH-Mq3GxxiQVbZB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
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

DSC support needs information from both display blocks. DPU owns the
source DSC encoder resources, while DP owns sink capability discovery and
mode selection.

Add a narrow interface for DPU to publish its DSC encoder count and
input-width limit to DP. Provide a matching stub when MSM DP is disabled.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h | 3 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c        | 3 +++
 drivers/gpu/drm/msm/dp/dp_display.h            | 2 ++
 drivers/gpu/drm/msm/dp/dp_drm.c                | 6 ++++++
 drivers/gpu/drm/msm/msm_drv.h                  | 6 ++++++
 5 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
index f45faf87333e..58e855becab4 100644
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
index f8175319c2db..6a4e6fa0b1b1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -686,6 +686,9 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 		}
 
 		yuv_supported = !!dpu_kms->catalog->cdm;
+		if (dpu_kms->catalog->dsc_count)
+			msm_dp_set_dsc_caps(priv->kms->dp[i], dpu_kms->catalog->dsc_count,
+					    DPU_MAX_DSC_ENCODER_WIDTH);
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
index c1e4147bfef1..269742827fbc 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -95,6 +95,12 @@ static enum drm_mode_status msm_dp_bridge_mode_valid(struct drm_bridge *drm_brid
 	return msm_dp_display_mode_valid(dp, info, mode);
 }
 
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width)
+{
+	dp->dsc_caps.num_encoders = num_encoders;
+	dp->dsc_caps.max_input_width = max_input_width;
+}
+
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index f922fb3739eb..14ac477b8f6f 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -350,6 +350,7 @@ static inline const char *msm_dsi_get_te_source(struct msm_dsi *msm_dsi)
 
 struct msm_dp;
 #ifdef CONFIG_DRM_MSM_DP
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width);
 int __init msm_dp_register(void);
 void __exit msm_dp_unregister(void);
 int msm_dp_modeset_init(struct msm_dp *dp_display, struct drm_device *dev,
@@ -374,6 +375,11 @@ void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state);
 int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state);
 
 #else
+static inline void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders,
+				       u16 max_input_width)
+{
+}
+
 static inline int __init msm_dp_register(void)
 {
 	return -EINVAL;

-- 
2.34.1

