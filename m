Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33D6606A33D
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=px7B48Kf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irMdk0ST
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26C5210E85B;
	Sun, 20 Dec 2026 13:39:37 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF58910E8A4
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:17 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9p0724179854
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=; b=px7B48KfoNHQwHoY
 kmepfvlVseggSVy5rZopRsyC00pXoXEAaP5als/mqBnB52cZD3C8wyHC6mba+Ni0
 AG0X6aSzbs+s79+LGMP577PxBS4c6bTdE2zVfYUG5qKPEVWE5wp0Aq1GibF8qvET
 h09S+hDE0sDXXraEJCCU6FPdbJz6mcX1QRiDTKlnUM6XCu6Nv7Bg79aL/6cDjVF/
 bYnkq8O2J4hdROG2G51hfkBBi3fkBfwwCPFm8u3QNEM0Rxo/+/cywBmnmahqp6O1
 PUKDsvzVRjYZ0FfVllkuqEaccsaGShWcauU//awlpSonama1WFg0XgPZVDqI7gF7
 IWcM0g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k9h0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e3b16ae735so2365148b3a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773956; x=1798378756;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
 b=irMdk0SToYHUdjN6hT36K4jGdfW0iT3hFLP/JPrE6rkcc2fRtsnMUlOb1MNuAbCxHl
 hHxqHNzGw9ZbxTyWCwKZBDTofqpbSnuzGeWvfWdq1HtzrBgFuPnq5mOk7pBDH+SXer9T
 5ocgrZ2IFs+OCuybMNg0A0hFfPqA1YgDIse6Y2/2dzT6EnPdnC50aNWLmBVPpos+EVhq
 4T42ZBMLgVBRo0BjW2eJepEAWl9lgZqbUclA01TViYDgomADP8Q5IVreY08dF826Ov2h
 rsNZ1DgaR15m08FefeW+dW9CjFpEJ1qEUVjXNH3ood+KhDRRMMBpGzQgdIsqwkHE2tef
 Ti+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773956; x=1798378756;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
 b=UHMz2d9D7ZylJp/BM+ewyL+YIzL2NpJlnE7lizClQd9Gvb4oWeSouVpU6mwGg31EK/
 kYV19bX4QbkZFkYE6XBQDSZGoMlgZacR3KaSmMuXHh+tuIElVFGv7eGfEdsrpeMhslM1
 GUVm9C4PhgsxT0QIQTgAG7S595pWgY5GD6tYvy08KWf/1tWe7QAycCItRnLEuX7a+8B/
 efTTydh/fPtvr58Y59pZUbXqIrSbJsI3fr68seroh4yy0VPZ0npvUUQ8I0pn6Vz9pFYP
 Sp6OcKZE9S7IoXkUUTCTqRWgGqbZkzYraYPUt2LgY1ShT3JYLtKB3+gTAR/Oh6oekdXg
 xf/g==
X-Forwarded-Encrypted: i=1;
 AL+hErFXTAbuFEXj/Y4MeF26IporlX2Ym/dG6NJQUp/f4xtbnVAOQz7nLtesNeUHlEUz93zmeGO32noIN9E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHwplRZxaw5EwHw7uRa8WC16cR7NZcPqTXM3Jcw/tTojDhLuiNo
 pdAP59bNXG6ie6fMHeaqVVpEu82U06MypsYtflo0DuI0TenDHqatZxFMmuB+gwB6wTzjY7nfl+r
 lsL6Ae7e8TE/ECpv66hcLlrdFClu2KnESttMZdAXb2OFmUzaI7LBKDnB/+NG5p8VOUqUtLxryJG
 JLoiw=
X-Gm-Gg: AZFdTZdaG1yCZgAUPnoCfDoCH8DXu6ZOaAfmAmE63kN1KTwRGS+xjYB4+K5T3PR4TOm
 gg+EQHZ7mKQPsrQBgxzf8WODhnDu+tqZQJ3UdrHRxFbm0qgpJHxt0geWHTBUV7W724izKJFMz5o
 j1/il4RlOeVPxfWW7+E6LlhcV1FSaidbLyt/wk2xNQKxXPZIoD/4ucLby7GP3WrQvPlgjdz8Agr
 mgytbMAAoiXMnePEmao9Jgp2J0mvqSUN/yzcfiExl4u/8+XTzs4ojgX3B9U6FfMBOaaLV0HgOJ9
 WCxu9i1vW7YNq3JQS6YBYcqIZs0JLUuiarcG2Xsk0keH1pDOZ9p6MqfuctV3H8SJ/9Hkrk7Rsuu
 kMc8n7OTxpxcfvJnexSTgKE3D5lz4do5MI8VlAQ7aRIwauLYY7ZRBY3EAb8mrOODts3IPN/YmXo
 hyu1YZkfBhlNchK83aoTyb
X-Received: by 2002:a17:90b:3d81:b0:3bb:7f33:58e3 with SMTP id
 98e67ed59e1d1-3bb7f335a7bmr430023a91.40.1797773955914; 
 Sun, 20 Dec 2026 05:39:15 -0800 (PST)
X-Received: by 2002:a17:90b:3d81:b0:3bb:7f33:58e3 with SMTP id
 98e67ed59e1d1-3bb7f335a7bmr430003a91.40.1797773955415; 
 Sun, 20 Dec 2026 05:39:15 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:39:15 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:21 +0530
Subject: [PATCH v2 10/15] drm/msm/dpu: program DP DSC compressed interface
 timing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-10-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=5506;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=ktk5Kw9KwFezuEs7WCqzEQFq0J2qo6FWh9iOv+a20WY=;
 b=xMZud7/vt9idTAO/WXHpHAk/iTftkQeB5muXUW8oWvgSoYRP3fhV4ww6Bq87sEQwYBthuXz39
 X6NG5EZXeO8BNZ0Rc1tf+i1CBre4POOLeFm7M0mHq2Qv5Pks49fYcb6
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7uIONTWBnR2G
 ageSGNe/O3FUZ0W5LSaMDG7iIrXg4X/nJFwr/PoKm1fp8d95DC+Th1mjOwdcWvNn6ZirSgaxynN
 23wlM2onddf/OBWf3GR6sverrM2G/HHmLfxEqkplCXxK44ZoIuqgT6n4ayykSlFDWI8rUvOuvNo
 eWWbZNzRuVAkEfh++Y6TUn+y7bLDlsy02KbZ+ZOP9BWcFvlYcWfG8EiMga4+/0vA0sdbzr5d5XI
 wazc5dsbp10t0sWlI6/Vpwst9iId9pFJ6MjYsKO1BxJul5lLwxDbU+E9JZHeyHKwmcxT8s8JRTa
 qdkfy+45721KtTjvQNmoowQX2WbGYxBKAuoe29OquZ4nbUCUhFWTbYpgIBfCL2I42vAqhD4INMH
 mnEOCqAKcCHuHGctWf36Lqf5PFVLAE0hSYH6CRHPznih0rpdDrQpKXeJAedD7PnTnrFuaZwkatB
 c5Zx/yi+tBhGhXL+y8w==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27da84 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=V02tk8DqIKndp1TTvKsA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: a4l5zr_FdnIa6nA-IDJqzrOTI-Ib3EyJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX1FXO3mnzSHqY
 35CTZZ8nmj5Uic9mZ+5X1A2V+fmyna59pIT1z8ST2wogOYBnJtcd5Tuo6K0UqS4ftILmbEeU8hA
 8XRUUsgv/ofmxgCxpbsOTA0Og8z8W38=
X-Proofpoint-ORIG-GUID: a4l5zr_FdnIa6nA-IDJqzrOTI-Ib3EyJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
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

Pass the selected compressed bytes per line and DTO tail clocks from the
encoder-owned DP configuration to the DPU interface timing block.

The values use different units. The data-valid window is derived from the
slice chunk size and count, then converted to interface clocks by the
wide-bus rule. The DTO tail is already in source wide-bus pixel clocks, so
add it to the width and back porch without byte conversion. Use the
adjusted width when calculating the horizontal total.

Enable DCE compression data-window programming for DP on supported DPU 7+
hardware. DP DSC has no border, so program the active-data window from the
same byte-derived value as the display-data window. This keeps both windows
consistent with the DP DTO count.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c          |  5 +++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h     |  1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c | 12 +++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c          | 12 +++++++-----
 4 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 7d3893cf6cb7..0d1f9a982cba 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -659,6 +659,11 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc)
 	return NULL;
 }
 
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc)
+{
+	return to_dpu_encoder_virt(drm_enc)->dp_dsc_extra_pclk;
+}
+
 void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 				 struct msm_display_topology *topology,
 				 struct drm_atomic_commit *state,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
index 61b22d949454..845e456fed8f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
@@ -314,6 +314,7 @@ unsigned int dpu_encoder_helper_get_cwb_mask(struct dpu_encoder_phys *phys_enc);
 unsigned int dpu_encoder_helper_get_dsc(struct dpu_encoder_phys *phys_enc);
 
 struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc);
 
 u32 dpu_encoder_get_drm_fmt(struct dpu_encoder_phys *phys_enc);
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index 2ac517db50fc..74518f8ff055 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
@@ -122,6 +122,16 @@ static void drm_mode_to_intf_timing_params(
 		timing->hsync_pulse_width = timing->hsync_pulse_width >> 1;
 	}
 
+	if (phys_enc->hw_intf->cap->type == INTF_DP && timing->compression_en) {
+		struct drm_dsc_config *dsc = dpu_encoder_get_dsc_config(phys_enc->parent);
+		u32 extra_pclk = dpu_encoder_get_dsc_extra_pclk(phys_enc->parent);
+
+		/* The tail is in source wide-bus clocks, not compressed bytes. */
+		timing->width += extra_pclk;
+		timing->h_back_porch += extra_pclk;
+		timing->dce_bytes_per_line = dsc->slice_chunk_size * dsc->slice_count;
+	}
+
 	/*
 	 * for DSI, if compression is enabled, then divide the horizonal active
 	 * timing parameters by compression ratio. bits of 3 components(R/G/B)
@@ -143,7 +153,7 @@ static void drm_mode_to_intf_timing_params(
 
 static u32 get_horizontal_total(const struct dpu_hw_intf_timing_params *timing)
 {
-	u32 active = timing->xres;
+	u32 active = timing->width;
 	u32 inactive =
 	    timing->h_back_porch + timing->h_front_porch +
 	    timing->hsync_pulse_width;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
index ac82b69aedf6..d9b4f37c27dc 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
@@ -185,10 +185,10 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 	 * For compressed stream, data validity window needs to be adjusted for
 	 * compression ratio and then further halved.
 	 *
-	 * For the compression mode in DP case, the p->width is already
-	 * adjusted in drm_mode_to_intf_timing_params().
+	 * DP horizontal timings are already in wide-bus clocks. Compressed
+	 * data still occupies only the byte-count window within that period.
 	 */
-	if (p->compression_en && !dp_intf) {
+	if (p->compression_en) {
 		if (p->wide_bus_en)
 			data_width = DIV_ROUND_UP(p->dce_bytes_per_line, 6);
 		else
@@ -197,8 +197,7 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 		data_width = p->width >> 1;
 	}
 
-	/* TODO: handle DSC+DP case, we only handle DSC+DSI case so far */
-	if (p->compression_en && !dp_intf &&
+	if (p->compression_en &&
 	    intf->mdss_ver->core_major_ver >= 7)
 		intf_cfg2 |= INTF_CFG2_DCE_DATA_COMPRESS;
 
@@ -219,6 +218,9 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 
 		active_hctl = (active_h_end << 16) | active_h_start;
 		display_hctl = active_hctl;
+		/* DP DSC has no border; both data windows carry the DTO count. */
+		if (p->compression_en)
+			active_data_hctl = display_data_hctl;
 
 		intf_cfg |= INTF_CFG_ACTIVE_H_EN | INTF_CFG_ACTIVE_V_EN;
 	}

-- 
2.34.1

