Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD114606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G9RxdbiL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9AVXOP/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5604D10ECF5;
	Wed, 30 Dec 2026 18:35:11 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2402310ED9F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:55 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIPv6C4097039
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DqHKE7GWnXqDcQOJL72h/NGl2SQChB9sPSUZItukIoA=; b=G9RxdbiLPdGwn04q
 7HeXbF9O4mCorJKyPw49tKoor/LEzr0i6kIiCoSsenJW1vbZRbnxobtMVJb//eHq
 daJ9S2jZODoqfDrBy+zyZQSbygxVtTa3FJZyGXV76GZgU0NrYQYtWkzvMW1UGq32
 I0lT9VvydhC32c3aXOO1Yu1zCo/vucTdq91EPjSD3+UagluMLoohcyP0C0fLT7Ex
 Pc9stYP55KA6uui0J4dYmMrGf0clyQYrxJH8E+hBxy2n9Qf5+T8P2NIqP24V0FgS
 PFVbonF6+Gb/UeeH7BJF+KgD2KQd7fXFQGhFj+pidguGKGGTj214GanZnQ+0DZvu
 7VMuQg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1rn0h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:53 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f79fd09dcdso60752295ad.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655692; x=1799260492;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DqHKE7GWnXqDcQOJL72h/NGl2SQChB9sPSUZItukIoA=;
 b=D9AVXOP/9ePjAh4vwDTfnMAoZrm+Lp1mlrsQt+3OlQvz9//9A2VVEuoU6jy8RXtBEh
 LCgk7w81XgY8ZtMccYQKZZS7j19Sv3JPQ8Y3rDS3wQ1TBTjHQhS3q/MfHLlzNSzQcMno
 8eNm8tL1MUZ2F70sqUrtZJJpMuhW4BZxWqJmsxxqjFtT7TmyQoqBtZjslehqP/YeVdVh
 SfqtAaot1vUMV5i/bwLjyYwQsbWibGILSxdShpSUAjPf9iDUnzQF8NBPABXq/ClX8IET
 aGCCAz4Ok9Wr5Xu4XZABzbR0HF+v42apJDnWTFKIuzGeOry5Ee3vQD2tStJea7lbWqiL
 or/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655692; x=1799260492;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DqHKE7GWnXqDcQOJL72h/NGl2SQChB9sPSUZItukIoA=;
 b=AgU7hwQrp3n2qGXvXIghcrbs2o6LSVOFjOpFVFH4RHqXwuRCggq3xngIzSM9JIL7go
 5hSzkOLSzBM1Q7X2TfiGwmI+AhE4CVFg1Kq0iGQILAucVnTczDV12sQ7MFoXhRbWJhW0
 RISRcuJ87EHeSYA4euJWpGmg5q+btBDDvBmNPR84/VUPCZ85jWmr9YBM7uPrpp5Rd52M
 vlzjZ37qyB04u0qv/Pxiyz9VqxDPBhifSanZ95RPfN8L7EwFRfdIs09SlL4ICY2I5TYr
 SMNmhL+wTXKiwzttTGkITigr0wzeZyEOK/nkf6n20pPMPkc24ZS7ESusXi8azmcQsmyT
 B+Cg==
X-Forwarded-Encrypted: i=1;
 AL+hErFZMvyB1dXT60WNkpPEyDK2COjyI2hX9ICAX2XEeDVJCUXaLWd9LeyUXR6iffrfw31CWz2Vo746B9k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGPa+yAv1E36AhAus46eidNLE5lfbqC8vs5P9L5wGcx8+KHE0y6
 Tg2kP/OMQk2Tw3Ltj8GCR4mBAouKTjVcqijo6E0m1GqiKqP9gWT4R08PD8YOAFQOB2GV8lLsMq+
 gZQtC5z1CrjLjfdQsMyjA9ep4KWcQSdv0uLLTEVc1nUcAw8XBr0rVaPENyFlvO+0hljEhEiU=
X-Gm-Gg: AZFdTZcHBLVNVQxHrgvwqTBmxPtSjziTr9dtxCRAGpJ91y5ueBOxNHeXfSCJU2WSOuA
 bpLs5rflbLqmQOXedLkKuKnGkt+P7Ez7iJlfCXl5BEpV6r8q+YTT9Sp8ukXWWR28qlYpSa1RVJt
 FI4/KrfwkNbwGG9glj+cjBJxPg6pcgdLCSdgRGrL0yPlwMvwSFkxeHAZ9cDJLiIUuUvFhOdoaqM
 QBDGBwgLIXeXAOa9TsBbD8e08Ri2BhTnuN7T4kFWOkUNAP22V1LzJaNxc+ROm4Jmc7m/8Alw8Yv
 eNzzh86vck9//We8sdsDXkxRhaMWDlyUopW/qIgyI4sNDpv9Ev95fGmmj1GWOlKnx9jF9N0cqAx
 o3yUp9Juw/6l/gCRaz3PrOrqWxrB9rrvhvd5FrgpHKvF4P9H6oliaMbBZsQ8WbR+LehPgK6dUr/
 mGxr6Dl03jO8VsudFpQbV4
X-Received: by 2002:a17:903:230f:b0:2f7:2f2e:4288 with SMTP id
 d9443c01a7336-2f7722ca1femr199435225ad.33.1798655691542; 
 Wed, 30 Dec 2026 10:34:51 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f7:2f2e:4288 with SMTP id
 d9443c01a7336-2f7722ca1femr199434925ad.33.1798655690845; 
 Wed, 30 Dec 2026 10:34:50 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:50 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:49 +0530
Subject: [PATCH v3 13/15] drm/msm/dp: enable DSC for MST streams
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-13-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=43774;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=9NXFB05Cz1LswvGe3C7epDrAkitTUfBkhhfTPUxYies=;
 b=phX63Zk4jxPeOsNb4ndilNvOAidt0x1mY8mlscEboZSco64Z+Zz91pvtDodvAKOr7oi2NDu+k
 YYOF0Lq8BQRC6pOTEjujIoob7y8xJrfip/g4+XuLINBcJdDeDRQWgL7
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: dW_w9iZFk-F5LYzAQj9Klnru6CRWahdr
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b354ece cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=6fQ8hg2145Fi3wNanQwA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX+xMA734AV1q8
 k+D63DH7ylZ3SWJS6t7Yz0o2EKi6ddJLQ/lqNaXc205ZFiGl62dRbXAGOliFr4N6eV/HnuMf+XF
 FHwkbv/Y5J/lLrfvV2vyKQAo85y8EwsuxmqG3qYg6JTBE4EYoeC2/i76B9WrfPzvtsKwn78oOjX
 2aCM1c3RuObpWOdv9m1Z+AigSynMxnxBHQNcaMd1AXqrjwazAmz38VLVk7MGPCOkvEzaDCfPcx2
 /rcusqvmFwIGtFjV88bcLaHB6kqBjNGUhxTBewlcEcw9sVcLAVfyWmKGPuwda/EF64McabnKdwu
 E5tMnZ8iEHDv8ep8x61D7UaWHNWsd7+OO6r+/oTWAeT+kXHsetwggQQcbQm1czYHwUCkhZ+2vgS
 QxNWMGV3Rqb6PDA1qGNPvS4iNImZ84VWAbPNcLnNrhWm+JzA1w6ltF28e/Ys6j5wOY5ygLIFm5U
 Q+PCdJnLNtKC31Ii+Kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6JpwGlG319ro
 TBhzMcKIzvv2m6pMYax8/K2Hk2IjYaegMmnOoNl6hprKnPRYQOEK9OJtSsu5WKmXVjBqhU0yXF2
 /hdeG9o3zy/yjXGH4f4C1pobUqF92Is=
X-Proofpoint-ORIG-GUID: dW_w9iZFk-F5LYzAQj9Klnru6CRWahdr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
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

MST payload allocation and stream programming must use the same color
depth, compression parameters and effective physical-link limits. Keep the
checked stream mode and link parameters in connector atomic state and
expose that mode to DPU resource reservation.

Read DSC capabilities from endpoint and branch devices. Allocate raw MST
payloads first, then lower eligible DSC target rates until the complete
topology fits. Enforce source encoder, endpoint and branch decompressor
limits, branch throughput and downstream link budgets while rechecking
affected peer CRTCs as one atomic allocation.

Program the checked mode through the selected stream bank. Enable endpoint
decompression and required branch pass-through paths before starting a
compressed stream, reference-count shared decompressors and unwind them
when stream enable fails. Keep physical-link FEC active until the MST
topology is disabled.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c |  41 +-
 drivers/gpu/drm/msm/dp/dp_display.c         |  21 +-
 drivers/gpu/drm/msm/dp/dp_drm.c             |  16 +
 drivers/gpu/drm/msm/dp/dp_mst_drm.c         | 788 ++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_mst_drm.h         |   5 +
 drivers/gpu/drm/msm/msm_drv.h               |  10 +-
 6 files changed, 814 insertions(+), 67 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index e0ebfa00178b..f02bd66203ec 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -308,9 +308,24 @@ bool dpu_encoder_is_widebus_enabled(const struct drm_encoder *drm_enc)
 	disp_info = &dpu_enc->disp_info;
 	index = disp_info->h_tile_instance[0];
 
-	if (disp_info->intf_type == INTF_DP)
-		return msm_dp_wide_bus_available(priv->kms->dp[index]);
-	else if (disp_info->intf_type == INTF_DSI)
+	if (disp_info->intf_type == INTF_DP) {
+		if (!msm_dp_wide_bus_available(priv->kms->dp[index]))
+			return false;
+
+		/*
+		 * msm_dp_wide_bus_available() only knows the non-MST sink's
+		 * format. For MST, each dpu_enc is one stream with its own
+		 * connector/mode, so re-check YUV420-ness here the same way
+		 * dpu_encoder_derive_needs_periph_flush() does, instead of
+		 * trusting the shared, stream-agnostic MST answer.
+		 */
+		if (dpu_enc->connector && drm_enc->crtc &&
+		    drm_mode_is_420_only(&dpu_enc->connector->display_info,
+					  &drm_enc->crtc->state->adjusted_mode))
+			return false;
+
+		return true;
+	} else if (disp_info->intf_type == INTF_DSI)
 		return msm_dsi_wide_bus_enabled(priv->kms->dsi[index]);
 
 	return false;
@@ -2187,6 +2202,17 @@ bool dpu_encoder_is_valid_for_commit(struct drm_encoder *drm_enc)
 		}
 	}
 
+	/*
+	 * dpu_encoder_mst_atomic_enable() skips dpu_encoder_virt_atomic_enable()
+	 * (and so never arms resource control / IRQs) when msm_dp_mst_stream_enable()
+	 * fails. Without this check, prepare_for_kickoff() would still call
+	 * dpu_encoder_resource_control(KICKOFF) unconditionally on every commit and
+	 * leak a pm_runtime ref and IRQ registration for an encoder that was never
+	 * enabled.
+	 */
+	if (drm_enc->encoder_type == DRM_MODE_ENCODER_DPMST && !dpu_enc->enabled)
+		return false;
+
 	return true;
 }
 
@@ -2811,15 +2837,20 @@ static const struct drm_encoder_helper_funcs dpu_encoder_helper_funcs = {
 static void dpu_encoder_mst_atomic_enable(struct drm_encoder *enc,
 				      struct drm_atomic_commit *state)
 {
-	msm_dp_mst_stream_enable(enc, state);
+	if (msm_dp_mst_stream_enable(enc, state))
+		return;
+
 	dpu_encoder_virt_atomic_enable(enc, state);
 }
 
 static void dpu_encoder_mst_atomic_disable(struct drm_encoder *enc,
 				       struct drm_atomic_commit *state)
 {
+	struct dpu_encoder_virt *dpu_enc = to_dpu_encoder_virt(enc);
+
 	msm_dp_mst_stream_disable(enc, state);
-	dpu_encoder_virt_atomic_disable(enc, state);
+	if (dpu_enc->enabled)
+		dpu_encoder_virt_atomic_disable(enc, state);
 	msm_dp_mst_stream_post_disable(enc, state);
 }
 
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 50ca2e886d4b..9e26f13a8f47 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1696,10 +1696,17 @@ int msm_dp_get_dt_stream_cnt(struct msm_dp *msm_dp_display)
 int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_streams)
 {
 	struct msm_dp_display_private *dp;
+	int ret;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	return msm_dp_mst_mgr_init(msm_dp_display, dp->link, max_streams, dp->aux);
+	ret = msm_dp_mst_mgr_init(msm_dp_display, dp->link, max_streams, dp->aux);
+	if (ret)
+		return ret;
+
+	msm_dp_mst_set_panel(msm_dp_display, dp->panel);
+
+	return 0;
 }
 
 void msm_dp_mst_unregister(struct msm_dp *msm_dp_display)
@@ -1932,6 +1939,9 @@ bool msm_dp_wide_bus_available(const struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	if (msm_dp_display->mst_active)
+		return dp->wide_bus_supported;
+
 	if (dp->panel->msm_dp_mode.out_fmt_is_yuv_420)
 		return false;
 
@@ -2043,6 +2053,7 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 	struct drm_crtc *crtc;
 	struct drm_crtc_state *crtc_state;
 	struct msm_dp_display_mode mode;
+	const struct msm_dp_display_mode *mst_mode;
 	struct msm_dp_display_private *dp;
 	int ret;
 
@@ -2071,6 +2082,14 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 		return 0;
 	}
 
+	mst_mode = msm_dp_mst_get_mode(msm_dp_display, drm_encoder, state);
+	if (mst_mode) {
+		msm_dp_panel->msm_dp_mode = *mst_mode;
+		dp->ctrl->wide_bus_en = dp->wide_bus_supported &&
+			!mst_mode->out_fmt_is_yuv_420;
+		return 0;
+	}
+
 	crtc = drm_atomic_get_new_crtc_for_encoder(state, drm_encoder);
 	if (!crtc)
 		return 0;
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 2c7453a87431..ec77bbbe3e09 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -14,6 +14,7 @@
 #include "msm_kms.h"
 #include "dp_audio.h"
 #include "dp_drm.h"
+#include "dp_mst_drm.h"
 
 /**
  * msm_dp_bridge_get_modes - callback to add drm modes via drm_mode_probed_add()
@@ -179,11 +180,26 @@ msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
 		      u32 *extra_pclk)
 {
 	struct msm_dp_display_mode mode;
+	const struct msm_dp_display_mode *mst_mode;
 
 	if (num_encoders)
 		*num_encoders = 0;
 	if (extra_pclk)
 		*extra_pclk = 0;
+	if (dp && !dp->is_edp && dp->bridge && state &&
+	    dp->bridge->encoder != encoder) {
+		mst_mode = msm_dp_mst_get_mode(dp, encoder, state);
+		if (!mst_mode || !mst_mode->dsc_enabled)
+			return false;
+		if (dsc)
+			*dsc = mst_mode->dsc;
+		if (num_encoders)
+			*num_encoders = mst_mode->dsc_num_encoders;
+		if (extra_pclk)
+			*extra_pclk = mst_mode->dsc_extra_pclk;
+		return true;
+	}
+
 	if (!dp || dp->is_edp || !dp->bridge || dp->bridge->encoder != encoder)
 		return false;
 	if (msm_dp_display_get_atomic_mode(dp, state, encoder, &mode) ||
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 99516ae6e645..5e6238c02c47 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -22,20 +22,30 @@ struct msm_dp_mst_connector {
 	struct drm_connector connector;
 	struct drm_dp_mst_port *mst_port;
 	struct msm_dp_mst *dp_mst;
+	struct drm_dp_aux *dsc_aux;
+	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
+	u8 dsc_branch_caps[DP_DSC_BRANCH_CAP_SIZE];
 };
 
 struct msm_dp_mst_connector_state {
 	struct drm_connector_state base;
-	u32 bpp;
+	struct msm_dp_display_mode mode;
+	struct msm_dp_link_info link_info;
 };
 
 #define to_msm_dp_mst_connector_state(x) \
 	container_of((x), struct msm_dp_mst_connector_state, base)
 
+#define to_dp_mst_state(x) \
+	to_msm_dp_mst_connector_state(x)
+
 struct msm_dp_mst_encoder {
 	struct drm_encoder *enc;
 	int stream_id;
 	struct msm_dp_panel *dp_panel;
+	struct drm_dp_aux *dsc_aux;
+	struct drm_dp_aux *passthrough_aux;
+	bool dsc_enabled;
 };
 
 struct msm_dp_mst {
@@ -43,6 +53,7 @@ struct msm_dp_mst {
 	struct msm_dp_mst_encoder mst_encoders[DP_STREAM_MAX];
 	struct msm_dp *msm_dp;
 	struct msm_dp_link *link;
+	struct msm_dp_panel *panel;
 	struct drm_dp_aux *dp_aux;
 	u32 max_streams;
 	/* Serializes concurrent stream link-state access across streams. */
@@ -110,6 +121,82 @@ static const struct drm_connector_funcs msm_dp_drm_mst_connector_funcs = {
 	.atomic_destroy_state = msm_dp_mst_connector_destroy_state,
 };
 
+static void msm_dp_mst_read_dsc_caps(struct msm_dp_mst_connector *mst_conn)
+{
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct drm_dp_aux *aux = NULL;
+	u8 dpcd[DP_RECEIVER_CAP_SIZE];
+	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE] = {};
+	u8 dsc_branch_caps[DP_DSC_BRANCH_CAP_SIZE] = {};
+
+	/*
+	 * Probe the sleeping AUX transactions into local storage first, then
+	 * publish dsc_aux/passthrough_aux under mst_lock in one go. These two
+	 * fields are also read+written together under mst_lock in
+	 * msm_dp_mst_stream_enable(); updating them here without that lock
+	 * raced a concurrent stream enable against a transiently NULL/torn
+	 * pair.
+	 */
+	if (mst->msm_dp->mst_fec) {
+		struct drm_dp_aux *candidate = drm_dp_mst_dsc_aux_for_port(mst_conn->mst_port);
+
+		if (candidate &&
+		    !drm_dp_dpcd_read_data(candidate, DP_DSC_SUPPORT, dsc_dpcd,
+					   sizeof(dsc_dpcd)) &&
+		    drm_dp_sink_supports_dsc(dsc_dpcd) &&
+		    !drm_dp_read_dpcd_caps(candidate, dpcd) &&
+		    !(drm_dp_is_branch(dpcd) &&
+		      drm_dp_dpcd_read_data(candidate, DP_DSC_BRANCH_OVERALL_THROUGHPUT_0,
+					    dsc_branch_caps, sizeof(dsc_branch_caps))))
+			aux = candidate;
+	}
+
+	guard(mutex)(&mst->mst_lock);
+
+	mst_conn->dsc_aux = aux;
+	mst_conn->mst_port->passthrough_aux = NULL;
+	memcpy(mst_conn->dsc_dpcd, dsc_dpcd, sizeof(mst_conn->dsc_dpcd));
+	memcpy(mst_conn->dsc_branch_caps, dsc_branch_caps, sizeof(mst_conn->dsc_branch_caps));
+
+	if (aux)
+		drm_dbg_dp(mst_conn->connector.dev,
+			   "[CONNECTOR:%d:%s] DSC AUX=%s caps=%*ph branch=%*ph\n",
+			   mst_conn->connector.base.id, mst_conn->connector.name, aux->name,
+			   (int)sizeof(mst_conn->dsc_dpcd), mst_conn->dsc_dpcd,
+			   (int)sizeof(mst_conn->dsc_branch_caps), mst_conn->dsc_branch_caps);
+}
+
+static struct msm_dp_panel *msm_dp_mst_panel_from_encoder(struct msm_dp_mst *mst,
+							   struct drm_encoder *enc);
+
+const struct msm_dp_display_mode *
+msm_dp_mst_get_mode(struct msm_dp *dp, struct drm_encoder *encoder,
+		    const struct drm_atomic_commit *state)
+{
+	struct msm_dp_mst *mst = dp->msm_dp_mst;
+	struct drm_connector *connector;
+	struct drm_connector_state *conn_state;
+	struct msm_dp_panel *panel;
+
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	if (connector && connector->funcs == &msm_dp_drm_mst_connector_funcs &&
+	    to_dp_mst_connector(connector)->dp_mst == mst) {
+		conn_state = drm_atomic_get_new_connector_state(state, connector);
+		if (conn_state)
+			return &to_dp_mst_state(conn_state)->mode;
+	}
+
+	/*
+	 * This encoder's connector isn't part of the current atomic state
+	 * (e.g. a color-mgmt-only commit that never touched it); report the
+	 * already-applied mode instead of NULL so callers don't treat a live
+	 * DSC reservation as disabled.
+	 */
+	panel = msm_dp_mst_panel_from_encoder(mst, encoder);
+
+	return panel ? &panel->msm_dp_mode : NULL;
+}
+
 /* DP MST Connector OPs */
 static int
 msm_dp_mst_connector_detect(struct drm_connector *connector,
@@ -151,18 +238,24 @@ static int msm_dp_mst_connector_get_modes(struct drm_connector *connector)
 	rc = drm_edid_connector_add_modes(connector);
 
 	drm_edid_free(drm_edid);
+	msm_dp_mst_read_dsc_caps(mst_conn);
 
 	return rc;
 }
 
-static enum drm_mode_status msm_dp_mst_connector_mode_valid(struct drm_connector *connector,
-							    const struct drm_display_mode *mode)
+static enum drm_mode_status
+msm_dp_mst_connector_mode_valid_raw(struct drm_connector *connector,
+				    const struct drm_display_mode *mode,
+				    bool *try_dsc)
 {
 	struct msm_dp_mst_connector *mst_conn;
 	struct drm_dp_mst_port *mst_port;
 	struct msm_dp *dp_display;
+	enum drm_mode_status status;
 	int required_pbn;
 
+	*try_dsc = false;
+
 	if (drm_connector_is_unregistered(connector))
 		return MODE_ERROR;
 
@@ -178,14 +271,26 @@ static enum drm_mode_status msm_dp_mst_connector_mode_valid(struct drm_connector
 
 	if (required_pbn > mst_port->full_pbn) {
 		drm_dbg_dp(dp_display->drm_dev, "mode:%s not supported.\n", mode->name);
+		*try_dsc = true;
 		return MODE_CLOCK_HIGH;
 	}
 
-	return msm_dp_display_mode_valid(dp_display, &connector->display_info, mode);
+	status = msm_dp_display_mode_valid(dp_display, &connector->display_info, mode);
+
+	/*
+	 * MODE_BAD here means the uncompressed mode overflows the upstream
+	 * physical link (msm_dp_display_can_use_dsc() always rejects MST), not
+	 * a fixed limit like pixel clock or missing VSC SDP support. DSC can
+	 * still make it fit, so let the caller retry with DSC accounted for.
+	 */
+	if (status == MODE_BAD)
+		*try_dsc = true;
+
+	return status;
 }
 
-static int msm_dp_mst_connector_atomic_check(struct drm_connector *connector,
-					     struct drm_atomic_commit *state)
+static int msm_dp_mst_connector_atomic_check_raw(struct drm_connector *connector,
+						 struct drm_atomic_commit *state)
 {
 	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
@@ -193,42 +298,302 @@ static int msm_dp_mst_connector_atomic_check(struct drm_connector *connector,
 	return drm_dp_atomic_release_time_slots(state, &mst->mst_mgr, mst_conn->mst_port);
 }
 
-static int msm_dp_mst_select_bpp(struct drm_atomic_commit *state,
-				 struct msm_dp_mst *mst,
-				 const struct drm_dp_mst_topology_state *mst_state,
-				 struct drm_dp_mst_port *port,
-				 const struct drm_display_mode *mode,
-				 u32 max_bpp, u32 *bpp)
+static int msm_dp_mst_mode_pbn(struct msm_dp_mst *mst,
+			       const struct msm_dp_display_mode *mode,
+			       const struct msm_dp_link_info *link_info)
+{
+	u32 clock = mode->drm_mode.clock;
+	u32 bpp = msm_dp_mode_bpp_x16(mode, link_info->num_lanes, true);
+
+	if (mst->msm_dp->mst_fec)
+		clock = DIV_ROUND_UP_ULL((u64)clock * MSM_DP_MST_FEC_PAYLOAD_DEN,
+					 MSM_DP_MST_FEC_PAYLOAD_NUM);
+
+	return drm_dp_calc_pbn_mode(clock, bpp);
+}
+
+static int msm_dp_mst_allocate(struct msm_dp_mst *mst,
+			       struct drm_atomic_commit *state,
+			       struct msm_dp_mst_connector *mst_conn,
+			       const struct msm_dp_display_mode *mode,
+			       const struct msm_dp_link_info *link_info)
+{
+	int pbn = msm_dp_mst_mode_pbn(mst, mode, link_info);
+	int ret;
+
+	if (pbn > mst_conn->mst_port->full_pbn)
+		return -ENOSPC;
+
+	ret = drm_dp_atomic_find_time_slots(state, &mst->mst_mgr,
+					    mst_conn->mst_port, pbn);
+	if (ret < 0)
+		return ret;
+
+	ret = drm_dp_mst_atomic_enable_dsc(state, mst_conn->mst_port, pbn,
+					   mode->dsc_enabled);
+
+	return ret < 0 ? ret : 0;
+}
+
+static int msm_dp_mst_next_raw_bpp(struct msm_dp_mst_connector *mst_conn,
+				   unsigned int max_bpc,
+				   const struct msm_dp_link_info *link_info,
+				   struct msm_dp_display_mode *mode)
 {
 	static const u32 bpps[] = { 30, 24, 18 };
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	u32 max_bpp;
 	unsigned int i;
+	int ret;
+
+	if (mode->dsc_enabled || mode->bpp <= 18)
+		return -ENOSPC;
+
+	max_bpp = clamp_t(u32, max_bpc ?: mst_conn->connector.display_info.bpc ?: 8,
+			  6, 10) * 3;
+	max_bpp = min(max_bpp, mode->bpp - 1);
 
 	for (i = 0; i < ARRAY_SIZE(bpps); i++) {
-		int pbn, slots;
+		struct drm_display_mode drm_mode = mode->drm_mode;
 
 		if (bpps[i] > max_bpp)
 			continue;
 
-		pbn = drm_dp_calc_pbn_mode(mode->clock, bpps[i] << 4);
-		if (pbn > port->full_pbn)
+		ret = msm_dp_display_init_mode(mst->msm_dp,
+					       &mst_conn->connector.display_info,
+					       &drm_mode, max_bpc, mode);
+		if (ret)
+			return ret;
+
+		mode->bpp = bpps[i];
+		if (msm_dp_mst_mode_pbn(mst, mode, link_info) <=
+		    mst_conn->mst_port->full_pbn)
+			return 0;
+	}
+
+	return -ENOSPC;
+}
+
+static bool msm_dp_mst_dsc_resources_fit(struct msm_dp_mst_connector *mst_conn,
+					 struct drm_atomic_commit *state,
+					 const struct msm_dp_display_mode *mode)
+{
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct drm_connector *connector;
+	struct drm_connector_state *conn_state;
+	const u8 *branch_caps = mst_conn->dsc_branch_caps;
+	u32 encoders = mode->dsc_num_encoders;
+	u32 clock = mode->drm_mode.clock;
+	int i, limit;
+
+	limit = drm_dp_dsc_branch_max_line_width(branch_caps);
+	if (limit < 0 || (limit && mode->drm_mode.hdisplay > limit))
+		return false;
+
+	for_each_new_connector_in_state(state, connector, conn_state, i) {
+		const struct msm_dp_display_mode *peer;
+		struct msm_dp_mst_connector *peer_conn;
+		struct drm_crtc_state *peer_crtc;
+
+		if (connector == &mst_conn->connector || !conn_state->crtc ||
+		    connector->funcs != &msm_dp_drm_mst_connector_funcs)
+			continue;
+
+		peer_conn = to_dp_mst_connector(connector);
+		if (peer_conn->dp_mst != mst)
+			continue;
+
+		/*
+		 * Count DPMS-off peers too: a peer with active=false can still
+		 * hold its DSC reservation, so excluding it here would let a
+		 * new allocation overcommit encoders/throughput against it.
+		 */
+		peer_crtc = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
+		if (!peer_crtc)
 			continue;
 
-		slots = drm_dp_atomic_find_time_slots(state, &mst->mst_mgr, port, pbn);
-		if (slots < 0)
-			return slots;
+		peer = &to_dp_mst_state(conn_state)->mode;
+		if (!peer->dsc_enabled)
+			continue;
+
+		encoders += peer->dsc_num_encoders;
+		if (peer_conn->dsc_aux == mst_conn->dsc_aux)
+			clock += peer->drm_mode.clock;
+	}
+
+	limit = drm_dp_dsc_branch_max_overall_throughput(branch_caps, true);
+
+	return encoders <= mst->msm_dp->dsc_caps.num_encoders &&
+		(!limit || clock <= limit);
+}
+
+static int msm_dp_mst_next_dsc(struct msm_dp_mst_connector *mst_conn,
+			       unsigned int max_bpc, int stream_id,
+			       const struct msm_dp_link_info *link_info,
+			       struct msm_dp_display_mode *mode)
+{
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct msm_dp_panel sink = {
+		.link_info = *link_info,
+		.fec_capability = DP_FEC_CAPABLE,
+		.stream_id = stream_id,
+	};
+	unsigned int max_bpp;
+	int ret;
+
+	if (!mst_conn->dsc_aux || !mst->msm_dp->mst_fec || stream_id < 0)
+		return -EOPNOTSUPP;
 
-		if (slots <= mst_state->total_avail_slots) {
-			drm_dbg_kms(mst->msm_dp->drm_dev,
-				    "[MST] bpp=%u pbn=%d slots=%d\n",
-				    bpps[i], pbn, slots);
-			*bpp = bpps[i];
+	max_bpp = mode->dsc_enabled ?
+		(mode->dsc.bits_per_pixel >> 4) - 1 : 15;
+	if (!mode->dsc_enabled) {
+		struct drm_display_mode drm_mode = mode->drm_mode;
+
+		ret = msm_dp_display_init_mode(mst->msm_dp,
+					       &mst_conn->connector.display_info,
+					       &drm_mode, max_bpc, mode);
+		if (ret)
+			return ret;
+	}
+
+	memcpy(sink.dsc_dpcd, mst_conn->dsc_dpcd, sizeof(sink.dsc_dpcd));
+	for (; mode->bpp >= 24; mode->bpp -= 6) {
+		/* A branch decompressor must still feed its uncompressed output link. */
+		if (mst_conn->dsc_aux != &mst_conn->mst_port->aux &&
+		    drm_dp_calc_pbn_mode(mode->drm_mode.clock, mode->bpp << 4) >
+			    mst_conn->mst_port->full_pbn)
+			continue;
+
+		ret = msm_dp_dsc_prepare_bpp(&sink, &mst->msm_dp->dsc_caps,
+					     mode, max_bpp, true);
+		if (!ret)
 			return 0;
-		}
 	}
 
 	return -ENOSPC;
 }
 
+static enum drm_mode_status
+msm_dp_mst_connector_dsc_mode_valid(struct drm_connector *connector,
+				    const struct drm_display_mode *mode)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct msm_dp_display_mode candidate;
+	struct msm_dp_link_info link_info;
+	const u8 *branch_caps = mst_conn->dsc_branch_caps;
+	int ret, limit;
+
+	if (!mst_conn->dsc_aux || !mst->msm_dp->mst_fec)
+		return MODE_CLOCK_HIGH;
+
+	if (drm_connector_is_unregistered(connector))
+		return MODE_OK;
+
+	msm_dp_display_get_link_info(mst->msm_dp, &link_info);
+	ret = msm_dp_display_build_mode(mst->msm_dp, &connector->display_info,
+					mode, 6, &candidate);
+	if (ret && ret != -ENOSPC) {
+		if (ret == -ERANGE)
+			return MODE_CLOCK_HIGH;
+		if (ret == -EOPNOTSUPP && candidate.out_fmt_is_yuv_420)
+			return MODE_NO_420;
+		return MODE_BAD;
+	}
+
+	if (!ret && msm_dp_mst_mode_pbn(mst, &candidate, &link_info) <=
+		    mst_conn->mst_port->full_pbn)
+		return MODE_OK;
+
+	limit = drm_dp_dsc_branch_max_line_width(branch_caps);
+	if (limit < 0 || (limit && mode->hdisplay > limit))
+		return MODE_BAD;
+
+	limit = drm_dp_dsc_branch_max_overall_throughput(branch_caps, true);
+	if (limit < 0 || (limit && mode->clock > limit))
+		return MODE_CLOCK_HIGH;
+
+	while (!msm_dp_mst_next_dsc(mst_conn, 0, DP_STREAM_0, &link_info,
+				    &candidate))
+		if (msm_dp_mst_mode_pbn(mst, &candidate, &link_info) <=
+		    mst_conn->mst_port->full_pbn)
+			return MODE_OK;
+
+	return MODE_CLOCK_HIGH;
+}
+
+static enum drm_mode_status msm_dp_mst_connector_mode_valid(struct drm_connector *connector,
+							    const struct drm_display_mode *mode)
+{
+	enum drm_mode_status status;
+	bool try_dsc;
+
+	status = msm_dp_mst_connector_mode_valid_raw(connector, mode, &try_dsc);
+	if (!try_dsc)
+		return status;
+
+	return msm_dp_mst_connector_dsc_mode_valid(connector, mode);
+}
+
+static int msm_dp_mst_connector_atomic_check(struct drm_connector *connector,
+					     struct drm_atomic_commit *state)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct drm_connector_state *conn_state;
+	struct drm_connector_state *old_conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_dp_mst_topology_state *mst_state;
+	struct drm_dp_mst_atomic_payload *payload;
+	int ret;
+
+	if (!mst->msm_dp->mst_fec)
+		return msm_dp_mst_connector_atomic_check_raw(connector, state);
+
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	old_conn_state = drm_atomic_get_old_connector_state(state, connector);
+	if (!conn_state->crtc && !old_conn_state->crtc)
+		return msm_dp_mst_connector_atomic_check_raw(connector, state);
+
+	crtc_state = conn_state->crtc ?
+		drm_atomic_get_new_crtc_state(state, conn_state->crtc) : NULL;
+	if (!crtc_state || drm_atomic_crtc_needs_modeset(crtc_state)) {
+		mst_state = drm_atomic_get_mst_topology_state(state, &mst->mst_mgr);
+		if (IS_ERR(mst_state))
+			return PTR_ERR(mst_state);
+
+		/* DSC decisions share the topology budget, so recheck active peers. */
+		list_for_each_entry(payload, &mst_state->payloads, next) {
+			struct drm_connector *payload_connector = payload->port->connector;
+
+			if (!payload_connector)
+				continue;
+
+			conn_state = drm_atomic_get_connector_state(state, payload_connector);
+			if (IS_ERR(conn_state))
+				return PTR_ERR(conn_state);
+			if (!conn_state->crtc)
+				continue;
+
+			crtc_state = drm_atomic_get_crtc_state(state, conn_state->crtc);
+			if (IS_ERR(crtc_state))
+				return PTR_ERR(crtc_state);
+			crtc_state->mode_changed = true;
+
+			/*
+			 * The core's plane-collection pass over the committing
+			 * CRTC already ran before this connector's atomic_check,
+			 * so pull in this peer CRTC's planes explicitly.
+			 */
+			ret = drm_atomic_add_affected_planes(state, conn_state->crtc);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return msm_dp_mst_connector_atomic_check_raw(connector, state);
+}
+
 static struct msm_dp_panel *msm_dp_mst_panel_from_encoder(struct msm_dp_mst *mst,
 							   struct drm_encoder *enc)
 {
@@ -277,8 +642,98 @@ static int msm_dp_mst_encoder_stream_id(struct msm_dp_mst *mst,
 	return -1;
 }
 
-void msm_dp_mst_stream_enable(struct drm_encoder *encoder,
-			       struct drm_atomic_commit *state)
+static bool msm_dp_mst_aux_in_use(struct msm_dp_mst *mst,
+				  struct drm_dp_aux *aux, bool passthrough)
+{
+	int i;
+
+	for (i = 0; i < mst->max_streams; i++) {
+		struct msm_dp_mst_encoder *enc = &mst->mst_encoders[i];
+
+		if (enc->dsc_enabled &&
+		    (passthrough ? enc->passthrough_aux : enc->dsc_aux) == aux)
+			return true;
+	}
+
+	return false;
+}
+
+static int msm_dp_mst_dsc_update(struct drm_dp_aux *aux, u8 flag, bool enable)
+{
+	u8 value;
+	int ret;
+
+	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &value);
+	if (ret)
+		return ret;
+
+	if (enable)
+		value |= flag;
+	else
+		value &= ~flag;
+
+	return drm_dp_dpcd_write_byte(aux, DP_DSC_ENABLE, value);
+}
+
+static int msm_dp_mst_passthrough_update(struct drm_dp_aux *aux, bool enable)
+{
+	return msm_dp_mst_dsc_update(aux, DP_DSC_PASSTHROUGH_EN, enable);
+}
+
+/* mst_lock protects shared decompression and pass-through AUX users. */
+static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
+					struct msm_dp_mst_encoder *enc,
+					bool enable)
+{
+	struct drm_dp_aux *passthrough = enc->passthrough_aux;
+	struct drm_dp_aux *aux = enc->dsc_aux;
+	bool set_passthrough = false;
+	int ret = 0;
+
+	if (enable == enc->dsc_enabled)
+		return 0;
+	if (!aux)
+		return -EOPNOTSUPP;
+
+	if (enable) {
+		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
+			ret = msm_dp_mst_passthrough_update(passthrough, true);
+			if (ret)
+				return ret;
+			set_passthrough = true;
+		}
+
+		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, true);
+		if (ret) {
+			if (set_passthrough)
+				msm_dp_mst_passthrough_update(passthrough, false);
+			return ret;
+		}
+
+		enc->dsc_enabled = true;
+	} else {
+		enc->dsc_enabled = false;
+		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);
+		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
+			int passthrough_ret;
+
+			passthrough_ret = msm_dp_mst_passthrough_update(passthrough, false);
+			if (!ret)
+				ret = passthrough_ret;
+		}
+	}
+
+	drm_dbg_dp(mst->msm_dp->drm_dev,
+		   "MST stream=%d decompression=%d AUX=%s ret=%d\n",
+		   enc->stream_id, enc->dsc_enabled, aux->name, ret);
+
+	return ret;
+}
+
+int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
+			     struct drm_atomic_commit *state)
 {
 	struct drm_connector *connector =
 		drm_atomic_get_new_connector_for_encoder(state, encoder);
@@ -286,14 +741,14 @@ void msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
 	struct msm_dp *dp_display = mst->msm_dp;
 	struct msm_dp_panel *panel = msm_dp_mst_panel_from_encoder(mst, encoder);
+	struct msm_dp_mst_encoder *mst_enc = &mst->mst_encoders[panel->stream_id];
 	struct drm_dp_mst_port *port = mst_conn->mst_port;
 	struct drm_dp_mst_topology_state *mst_state =
 		drm_atomic_get_new_mst_topology_state(state, &mst->mst_mgr);
 	struct drm_dp_mst_atomic_payload *payload =
 		drm_atomic_get_mst_payload_state(mst_state, port);
-	struct msm_dp_mst_connector_state *mst_conn_state =
-		to_msm_dp_mst_connector_state(drm_atomic_get_new_connector_state(state,
-									 connector));
+	struct msm_dp_mst_connector_state *mst_state_data;
+	struct drm_connector_state *conn_state;
 	struct msm_dp_mst_slot_info slots[DP_STREAM_MAX] = {};
 	int rc;
 
@@ -301,25 +756,31 @@ void msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 
 	drm_connector_get(connector);
 	panel->connector = connector;
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	mst_state_data = to_dp_mst_state(conn_state);
+	panel->link_info = mst_state_data->link_info;
+	mst_enc->dsc_aux = mst_conn->dsc_aux;
+	mst_enc->passthrough_aux = port->passthrough_aux;
 
-	rc = msm_dp_display_set_mode_helper(dp_display, state, encoder, panel,
-					mst_conn_state->bpp);
+	rc = msm_dp_display_set_mode_helper(dp_display, state, encoder, panel, 0);
 	if (rc) {
 		drm_err(dp_display->drm_dev,
 			"[MST] stream:%u set_mode failed rc=%d\n", panel->stream_id, rc);
-		return;
+		goto fail;
 	}
 
 	rc = msm_dp_display_prepare_link(dp_display);
-	if (rc)
+	if (rc) {
 		drm_err(dp_display->drm_dev,
 			"[MST] stream:%u prepare_link failed rc=%d\n", panel->stream_id, rc);
+		goto fail;
+	}
 
 	drm_dp_mst_update_slots(mst_state, DP_CAP_ANSI_8B10B);
 
-	rc |= drm_dp_add_payload_part1(&mst->mst_mgr, mst_state, payload);
+	rc = drm_dp_add_payload_part1(&mst->mst_mgr, mst_state, payload);
 	if (rc)
-		return;
+		goto fail;
 
 	msm_dp_mst_collect_slots(mst, mst_state, slots);
 
@@ -328,13 +789,30 @@ void msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 		    panel->stream_id, payload->vc_start_slot,
 		    payload->time_slots, payload->pbn);
 
+	if (panel->msm_dp_mode.dsc_enabled) {
+		rc = msm_dp_mst_set_decompression(mst, mst_enc, true);
+		if (rc)
+			goto fail;
+	}
+
 	rc = msm_dp_display_enable_helper(dp_display, panel, slots);
 	if (rc)
-		return;
+		goto fail;
 
 	drm_dp_check_act_status(&mst->mst_mgr);
 
 	drm_dp_add_payload_part2(&mst->mst_mgr, payload);
+
+	return 0;
+
+fail:
+	msm_dp_mst_set_decompression(mst, mst_enc, false);
+	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
+	msm_dp_display_unprepare(dp_display);
+	drm_err(dp_display->drm_dev, "MST stream %u enable failed: %d\n",
+		panel->stream_id, rc);
+
+	return rc;
 }
 
 void msm_dp_mst_stream_disable(struct drm_encoder *encoder,
@@ -356,9 +834,18 @@ void msm_dp_mst_stream_disable(struct drm_encoder *encoder,
 
 	guard(mutex)(&mst->mst_lock);
 
-	drm_dp_remove_payload_part1(&mst->mst_mgr, new_mst_state, new_payload);
+	/*
+	 * If the enable that set up this stream failed before
+	 * drm_dp_add_payload_part1() ran, old_payload was never actually added
+	 * to the payload table and vc_start_slot is still -1. Removing it anyway
+	 * would make drm_dp_remove_payload_part2() shift every other valid
+	 * payload's vc_start_slot and underflow mgr->payload_count/next_start_slot.
+	 */
+	if (old_payload && old_payload->vc_start_slot >= 0) {
+		drm_dp_remove_payload_part1(&mst->mst_mgr, new_mst_state, new_payload);
 
-	drm_dp_remove_payload_part2(&mst->mst_mgr, new_mst_state, old_payload, new_payload);
+		drm_dp_remove_payload_part2(&mst->mst_mgr, new_mst_state, old_payload, new_payload);
+	}
 
 	msm_dp_mst_collect_slots(mst, new_mst_state, slots);
 
@@ -404,10 +891,20 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *encoder,
 	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
 	struct msm_dp_panel *panel = msm_dp_mst_panel_from_encoder(mst, encoder);
+	struct msm_dp_mst_encoder *mst_enc = &mst->mst_encoders[panel->stream_id];
 
 	guard(mutex)(&mst->mst_lock);
 
 	msm_dp_display_atomic_post_disable_helper(mst->msm_dp, panel);
+	msm_dp_mst_set_decompression(mst, mst_enc, false);
+	/*
+	 * The port's dsc_aux/passthrough_aux can be freed on hot-unplug; drop
+	 * these cached pointers now so a later clear-all pass can't dereference
+	 * them after the port is gone. msm_dp_mst_stream_enable() repopulates
+	 * them fresh on every enable.
+	 */
+	mst_enc->dsc_aux = NULL;
+	mst_enc->passthrough_aux = NULL;
 
 	if (!msm_dp_mst_link_needed(mst, state))
 		msm_dp_display_unprepare(mst->msm_dp);
@@ -422,38 +919,200 @@ int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 				   struct drm_connector_state *conn_state)
 {
 	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(conn_state->connector);
-	struct msm_dp_mst_connector_state *mst_conn_state =
-		to_msm_dp_mst_connector_state(conn_state);
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct drm_atomic_commit *state = crtc_state->state;
 	struct drm_dp_mst_topology_state *mst_state;
-	u32 bpp, max_bpp;
-	int rc;
+	struct drm_dp_mst_port *failing_port;
+	struct drm_connector *connector;
+	struct drm_connector_state *peer_state, *best;
+	struct msm_dp_display_mode candidate, selected;
+	struct msm_dp_link_info link_info;
+	int i, ret, saving, best_saving, stream_id;
 
-	if (!conn_state->crtc)
+	/*
+	 * Allocate on every modeset regardless of active: an enable=true,
+	 * active=false commit still needs its payload/DSC resources reserved
+	 * now, since a later active-only DPMS-ON commit skips this check and
+	 * would otherwise enable DSC with nothing allocated.
+	 */
+	if (!conn_state->crtc || !drm_atomic_crtc_needs_modeset(crtc_state))
 		return 0;
 
-	if (!drm_atomic_crtc_needs_modeset(crtc_state) || !crtc_state->enable)
-		return 0;
+	msm_dp_display_get_link_info(mst->msm_dp, &link_info);
+	if (!link_info.rate || !is_lane_count_valid(link_info.num_lanes))
+		return -EINVAL;
 
-	mst_state = drm_atomic_get_mst_topology_state(crtc_state->state, &mst->mst_mgr);
+	mst_state = drm_atomic_get_mst_topology_state(state, &mst->mst_mgr);
 	if (IS_ERR(mst_state))
 		return PTR_ERR(mst_state);
+	mst_state->pbn_div = drm_dp_get_vc_payload_bw(link_info.rate, link_info.num_lanes);
+
+	/* Allocate raw modes first, then add compression only when required. */
+	for_each_new_connector_in_state(state, connector, peer_state, i) {
+		struct msm_dp_mst_connector_state *peer_mst_state;
+		struct drm_crtc_state *peer_crtc;
+		struct msm_dp_display_mode *mode;
+
+		if (!peer_state->crtc ||
+		    connector->funcs != &msm_dp_drm_mst_connector_funcs ||
+		    to_dp_mst_connector(connector)->dp_mst != mst)
+			continue;
+
+		/* DPMS-off peers can still hold a live reservation; see below. */
+		peer_crtc = drm_atomic_get_new_crtc_state(state, peer_state->crtc);
+		if (!peer_crtc)
+			continue;
 
-	if (!dfixed_trunc(mst_state->pbn_div)) {
-		mst_state->pbn_div =
-			drm_dp_get_vc_payload_bw(mst->link->link_caps.rate,
-						 mst->link->link_caps.num_lanes);
+		/*
+		 * A peer connector can end up in this state for an unrelated
+		 * reason (e.g. a non-modeset property change bundled into the
+		 * same commit) without msm_dp_mst_connector_atomic_check()
+		 * having forced mode_changed on it. Recomputing its mode and
+		 * reallocating its payload here would desync mst_state from
+		 * the live stream and hub VC payload table.
+		 */
+		if (peer_crtc != crtc_state && !drm_atomic_crtc_needs_modeset(peer_crtc))
+			continue;
+
+		peer_mst_state = to_dp_mst_state(peer_state);
+		peer_mst_state->link_info = link_info;
+		mode = &peer_mst_state->mode;
+		stream_id = msm_dp_mst_encoder_stream_id(mst, peer_state->best_encoder);
+		ret = msm_dp_display_build_mode(mst->msm_dp, &connector->display_info,
+						&peer_crtc->adjusted_mode,
+						peer_state->max_bpc, mode);
+		if (ret == -ENOSPC)
+			ret = msm_dp_mst_next_dsc(to_dp_mst_connector(connector),
+						  peer_state->max_bpc, stream_id,
+						  &link_info, mode);
+		if (ret)
+			return ret;
+
+		for (;;) {
+			ret = msm_dp_mst_allocate(mst, state,
+						  to_dp_mst_connector(connector),
+						  mode, &link_info);
+			if (!ret)
+				break;
+			if (ret != -ENOSPC)
+				return ret;
+
+			candidate = *mode;
+			ret = msm_dp_mst_next_raw_bpp(to_dp_mst_connector(connector),
+						      peer_state->max_bpc,
+						      &link_info, &candidate);
+			if (ret == -ENOSPC)
+				ret = msm_dp_mst_next_dsc(to_dp_mst_connector(connector),
+							  peer_state->max_bpc,
+							  stream_id, &link_info,
+							  &candidate);
+			if (ret)
+				return ret;
+
+			*mode = candidate;
+		}
 	}
 
-	max_bpp = clamp(conn_state->connector->display_info.bpc ?: 8, 6, 10) * 3;
+	for (;;) {
+		ret = drm_dp_mst_atomic_check_mgr(state, &mst->mst_mgr, mst_state,
+						  &failing_port);
+		if (ret != -ENOSPC)
+			break;
+
+		best = NULL;
+		best_saving = 0;
+		for_each_new_connector_in_state(state, connector, peer_state, i) {
+			struct msm_dp_mst_connector *peer_conn;
+			struct drm_crtc_state *peer_crtc;
+			const struct msm_dp_display_mode *mode;
+			const struct msm_dp_link_info *peer_link;
+			bool resources_fit;
+
+			if (!peer_state->crtc ||
+			    connector->funcs != &msm_dp_drm_mst_connector_funcs)
+				continue;
+
+			peer_conn = to_dp_mst_connector(connector);
+			if (peer_conn->dp_mst != mst ||
+			    (failing_port && failing_port != peer_conn->mst_port &&
+			     !drm_dp_mst_port_downstream_of_parent(&mst->mst_mgr,
+							  peer_conn->mst_port,
+							  failing_port)))
+				continue;
+
+			peer_crtc = drm_atomic_get_new_crtc_state(state, peer_state->crtc);
+			if (!peer_crtc)
+				continue;
+
+			/* See the matching check in the allocation loop above. */
+			if (peer_crtc != crtc_state && !drm_atomic_crtc_needs_modeset(peer_crtc))
+				continue;
+
+			mode = &to_dp_mst_state(peer_state)->mode;
+			peer_link = &to_dp_mst_state(peer_state)->link_info;
+			candidate = *mode;
+			stream_id = msm_dp_mst_encoder_stream_id(mst, peer_state->best_encoder);
+			ret = msm_dp_mst_next_raw_bpp(peer_conn, peer_state->max_bpc,
+						      peer_link, &candidate);
+			if (ret == -ENOSPC)
+				ret = msm_dp_mst_next_dsc(peer_conn, peer_state->max_bpc,
+							  stream_id, peer_link, &candidate);
+			resources_fit = !candidate.dsc_enabled ||
+				msm_dp_mst_dsc_resources_fit(peer_conn, state, &candidate);
+			if (ret || !resources_fit)
+				continue;
+
+			saving = msm_dp_mst_mode_pbn(mst, mode, peer_link) -
+				msm_dp_mst_mode_pbn(mst, &candidate, peer_link);
+			if (saving <= best_saving)
+				continue;
+
+			best = peer_state;
+			best_saving = saving;
+			selected = candidate;
+		}
+
+		if (!best)
+			return -ENOSPC;
 
-	rc = msm_dp_mst_select_bpp(crtc_state->state, mst, mst_state,
-				   mst_conn->mst_port, &crtc_state->adjusted_mode,
-				   max_bpp, &bpp);
-	if (rc)
-		return rc;
+		to_dp_mst_state(best)->mode = selected;
+		ret = msm_dp_mst_allocate(mst, state,
+					  to_dp_mst_connector(best->connector), &selected,
+					  &to_dp_mst_state(best)->link_info);
+		if (ret)
+			return ret;
+	}
 
-	mst_conn_state->bpp = bpp;
+	if (ret)
+		return ret;
+
+	for_each_new_connector_in_state(state, connector, peer_state, i) {
+		const struct msm_dp_display_mode *mode;
+		const struct msm_dp_link_info *peer_link;
+		struct drm_crtc_state *peer_crtc;
+
+		if (!peer_state->crtc ||
+		    connector->funcs != &msm_dp_drm_mst_connector_funcs ||
+		    to_dp_mst_connector(connector)->dp_mst != mst)
+			continue;
+
+		peer_crtc = drm_atomic_get_new_crtc_state(state, peer_state->crtc);
+		if (!peer_crtc)
+			continue;
+
+		mode = &to_dp_mst_state(peer_state)->mode;
+		peer_link = &to_dp_mst_state(peer_state)->link_info;
+		if (mode->dsc_enabled &&
+		    !msm_dp_mst_dsc_resources_fit(to_dp_mst_connector(connector),
+						 state, mode))
+			return -ENOSPC;
+
+		drm_dbg_dp(mst->msm_dp->drm_dev,
+			   "[CONNECTOR:%d:%s] clock=%d bpp=%u DSC=%d pbn=%d\n",
+			   connector->base.id, connector->name, mode->drm_mode.clock,
+			   mode->bpp, mode->dsc_enabled,
+			   msm_dp_mst_mode_pbn(mst, mode, peer_link));
+	}
 
 	return 0;
 }
@@ -496,11 +1155,18 @@ int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 {
 	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
 	int rc;
+	bool mst_fec;
+
+	mst_fec = state && drm_dp_sink_supports_fec(mst->panel->fec_capability) &&
+		dp_display->dsc_caps.num_encoders &&
+		msm_dp_wide_bus_available(dp_display);
+	dp_display->mst_fec = mst_fec;
 
 	rc = drm_dp_mst_topology_mgr_set_mst(&mst->mst_mgr, state);
 	if (rc < 0) {
 		drm_err(dp_display->drm_dev,
 			"[MST] failed to set topology mgr state to %d rc:%d\n", state, rc);
+		dp_display->mst_fec = false;
 	}
 
 	drm_dbg_kms(dp_display->drm_dev, "[MST] set_mgr_state state:%d\n", state);
@@ -673,6 +1339,7 @@ msm_dp_mst_add_connector(struct drm_dp_mst_topology_mgr *mgr,
 
 	mst_conn->mst_port = port;
 	drm_dp_mst_get_port_malloc(port);
+	msm_dp_mst_read_dsc_caps(mst_conn);
 
 	drm_object_attach_property(&connector->base,
 				   dev->mode_config.path_property, 0);
@@ -736,6 +1403,13 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
 	return 0;
 }
 
+void msm_dp_mst_set_panel(struct msm_dp *dp_display, struct msm_dp_panel *panel)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+
+	mst->panel = panel;
+}
+
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display)
 {
 	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index 4e8c2443f101..593138068d22 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -7,8 +7,13 @@
 
 #include "dp_display.h"
 
+const struct msm_dp_display_mode *
+msm_dp_mst_get_mode(struct msm_dp *dp, struct drm_encoder *encoder,
+		    const struct drm_atomic_commit *state);
+
 int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
 			 u32 max_streams, struct drm_dp_aux *drm_aux);
+void msm_dp_mst_set_panel(struct msm_dp *dp_display, struct msm_dp_panel *panel);
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index d0e09fad36ef..74ee178bde8e 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -373,7 +373,7 @@ int msm_dp_mst_register(struct msm_dp *dp_display, unsigned int max_streams);
 void msm_dp_mst_unregister(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
-void msm_dp_mst_stream_enable(struct drm_encoder *enc, struct drm_atomic_commit *state);
+int msm_dp_mst_stream_enable(struct drm_encoder *enc, struct drm_atomic_commit *state);
 void msm_dp_mst_stream_disable(struct drm_encoder *enc, struct drm_atomic_commit *state);
 void msm_dp_mst_stream_post_disable(struct drm_encoder *enc, struct drm_atomic_commit *state);
 int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
@@ -450,9 +450,11 @@ static inline int msm_dp_mst_attach_encoder(struct msm_dp *dp_display,
 	return -EINVAL;
 }
 
-static inline void msm_dp_mst_stream_enable(struct drm_encoder *enc,
-					     struct drm_atomic_commit *state)
-{}
+static inline int msm_dp_mst_stream_enable(struct drm_encoder *enc,
+					   struct drm_atomic_commit *state)
+{
+	return -EINVAL;
+}
 static inline void msm_dp_mst_stream_disable(struct drm_encoder *enc,
 					     struct drm_atomic_commit *state) {}
 static inline void msm_dp_mst_stream_post_disable(struct drm_encoder *enc,

-- 
2.34.1

