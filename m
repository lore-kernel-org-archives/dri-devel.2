Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19FB606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpNDLt7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vg9+/8/X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE6F510ED9E;
	Wed, 30 Dec 2026 18:35:12 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6328E10ECF5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:47 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIPpn02535398
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=; b=jpNDLt7qGAxYySSd
 h7SsbkQMxMOk1bha0zwVujbVMpuyaDAy8xFIkf7wXTgowUsvJJkQ/cZcT/jGNCcN
 kogD8im7hCrRbm5Dui0LTRNYribWx4HopSfr4OkP+hBa4GjicWj93taw7mSGUNah
 2IJnfzRGJ58kYDCMZrjGwJo9upkVGjhTEzk680Lhffe8T0ztiztYcZgIW644CK8W
 vE6xoGVQRcFRu7FAq7YXu7GAMrIPjJUvSVUYxwo3QSdITPhIoP2iWcz1fLdkKNBr
 wt6CAQUt+HU2LPMr7HxkyeWntNOLN5/Slg1uKa5IP5BtXP0CB874FhBOO3qJTQ+b
 PIAcpA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayt8ep-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f82fc81085so17371685ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655686; x=1799260486;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
 b=Vg9+/8/Xa5ODe6EQNCKkr827ps9JqdLJWfePrvSeo9kf0dPMBm1RJH4deRWbTQH6IJ
 eq/B0UX5JWcSDffsIkHQ0Lzr9yuR/IGp9rftRJxvYAGSM5McUCGmjoVSwvOvWAeIS9bM
 L/xFJ3nFTpYVfOME+EpgiTWK1JZzsZS0kteHGuI5ilT5S5GoNKWrNxU+CwWbSpJMjTSD
 N3nCL7VXnKSq3gq9PGNSZffg1FigzjbjwHc1H+J/qbbVAjx9enUB9bc/m45/mbntb680
 MHc6ZrRERX5P5GGWoWVMcCGWuhsNI/mJu37awypFvsqA9MWLOFmj2piDguEegIZDhjiV
 lUCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655686; x=1799260486;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
 b=uRHxssyoth3jW1h0BjcvBWro4hKezRrUq4EcDKi7UT4YtS43/Tt5IMCG6Z5H7KKdFx
 IaQsJaq6/uDVlfFcGXRLq9uo4OlSOCSrIM9wwj8Q8cm8W7GNRh+EblcacizSIKCXROWb
 kra7g8BMO9ARdfv5KoNnvzurhq6hPOGzN7nKpGhUXOtoI/EMeyPBCJyP76t5cfT0XerN
 FXqD2X9cdpOQdzoONE6iGRsdwopz2B0A1sG9B7cvFCYmcvRuWHkMtwapG4bRhQCqkZ8Y
 BEXzXnNJoNkX58B7ty+id3TS4tbc8OaphNB7St8sNlwsmUi4VPWzdCkVdbJOswX+NDKO
 DjwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEY85mc8cyMgv8Swx5Go9eNE+CvmqXBoaHb1jRkA4sUCSfgB/8k9fvQdIS5+K0GiSjthOYUY0IsVLw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjSw2Zd4n/cU1JXM96QaR3kEfYQgVQa5zD3kbyBKdrR79IkQup
 AwCinXV+BJ7oiVyVk1T/6nyT2uaii29BKVOQ8K52edKJMZsAYm0+lDjn+mfSZHSVye5SLN8Att0
 D4RqGa5ktyG5FKeJfVpfISjJ+YuDhycMPY5gLpxmfBr5I0ODIJOiGbL1DpQcfJhkpNa4aSCk=
X-Gm-Gg: AZFdTZei3ioBgxt5A63aCCqWZ8ADJeloLL1dyJQU9xFmVDW/uUFDXKilyhUdC2wkkME
 u9YV4IQy+qD3fTUnJfQ5D7/XOYHapLuElCj2CA1BzDu1io+UbXfYnlCje15PjN2s/hBcx4q//IY
 KWEuNrf+UpgTJ+3L6G3UMpSdDgoQCMbsZ8ZqjI1DVM2BF0iW7AbHU7cYirkvs7sNTn7EiaEsFwf
 jqt4NwSu7sWaiBM/jXgzeEVQLl1SCxgvPV0DCOm9kDDOc7HIopSLLPCASK+b8pDMv4/lINwHU8G
 wplkhrlmZWmKveBI3zLo3rSu1zd4MgOMZt5pIO4nvXMYpV2BOlWY943zz7AxK3HIRJWH1e6KMI+
 AMwF3u4pB4eWCptOigN7p69gEzbd7U/F+Smxnbyytgu8wQ7Qui1mK9VHLdaNtEQx61oeoCGcWiK
 e/+9UkDmx3VHo423skytmc
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id
 d9443c01a7336-2f76549dc4fmr178488545ad.2.1798655686154; 
 Wed, 30 Dec 2026 10:34:46 -0800 (PST)
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id
 d9443c01a7336-2f76549dc4fmr178488015ad.2.1798655684491; 
 Wed, 30 Dec 2026 10:34:44 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:44 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:48 +0530
Subject: [PATCH v3 12/15] drm/msm/dpu: flush DP DSC peripherals at each
 frame commit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-12-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=3457;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=nlKmmFoQO4mXX5Z6vQxbuMsEQTuGY7mFX5RpRToxfi8=;
 b=SvIoTMmY6jsLvrFYxshfmad4dhXBsfJ62ntas7yk7fdwYBn8vLVIRBOBiYO5F3KZFxBieQ+7t
 s1dfPG/2G3AASEqzFhojz7XKIMIa8SxjpfOnEYU1mMoKmKMEfBVLsjm
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX4UBjIF6LKyYb
 ouYo7e+zOKaR8tCsXmkcya25BeZvQma0PZ7onIeki5Q73x1PGaFUQEawFFBeRju8djXU2OAHwJg
 cF8tt9JNiOtqoQhga9Hy6E2//Zhrp6E=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b354ec6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=nyl-YvoIB6f7iU2oFLwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: jhW-d5ja1GkCdItUrXfqpP4OpZd4Vgws
X-Proofpoint-ORIG-GUID: jhW-d5ja1GkCdItUrXfqpP4OpZd4Vgws
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX3KE1QQVAtVUw
 bV1TsDisq0iuV1VmU0P6Dp50dQ1TsLmZicDiBgA5rndLIDQDYSwsHjBviPeB82ddirV37CJpRhb
 kGs2hCXA0z00fd/7vLVIP7kLRXkYp6yHayTUMXaY51Jvqq53JR0w9Dvzq5Z805JV+0ihTlk28jH
 oGd8KxHh892B7nwO6NKTSw1S6iNJbgDttoyRCbflxqpt1qyCC8dffAU2tvOVZYmbjmH3w6H3Yez
 dJ9OSrtLXOteufDRANfbZ1QxTuv961KSiuQy2jlFPs/GGhiG3B71hJyH/iMal3qo1XuRaNwS8Zz
 2xxSc5UXD8u4j6cTd1UahQ74Uz8wMCZzN81/i/vH148Pv34btiEe2ov+v5GREqKkXreKmBNCuHq
 L2z+2uegXiWhcdSG8A7w18K8sy35xsi7XJmwxCHXwlAK7CBAWSbr5wy8UgKzHGFU7m/fPecHA5o
 omS18F+ezha33K5UQhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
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

The DP controller selects peripheral-update mode for PPS and SDP packets,
but DPU requests a peripheral flush only during encoder enable and only for
YUV420. RGB DSC therefore misses the flush, and clearing pending masks also
drops the request for later frame commits.

Issue an additional request from the common physical-encoder flush path and
derive it from the committed encoder DSC state and connector mode. This
covers DP DSC and YUV420 on every frame commit, including MST connectors,
while preserving the existing enable-time request and leaving DSI and
writeback unchanged.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0862fe6f277c..e0ebfa00178b 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -14,6 +14,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_edid.h>
 #include <drm/drm_file.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_framebuffer.h>
@@ -219,6 +220,14 @@ struct dpu_encoder_virt {
 	struct drm_dsc_config *dsc;
 	struct drm_dsc_config dp_dsc;
 	u32 dp_dsc_extra_pclk;
+
+	/*
+	 * Whether DP peripheral flush is needed for this commit. Latched once
+	 * in atomic_enable() so _dpu_encoder_trigger_flush() doesn't have to
+	 * re-derive it from dsc/connector state on every frame while holding
+	 * enc_spinlock with IRQs disabled.
+	 */
+	bool needs_periph_flush;
 };
 
 #define to_dpu_encoder_virt(x) container_of(x, struct dpu_encoder_virt, base)
@@ -272,6 +281,18 @@ bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc)
 	       msm_dp_needs_periph_flush(priv->kms->dp[disp_info->h_tile_instance[0]], mode);
 }
 
+/*
+ * dpu_encoder_derive_needs_periph_flush - compute whether DP PPS/SDP updates
+ *	need a peripheral flush on each commit, for caching in atomic_enable()
+ */
+static bool dpu_encoder_derive_needs_periph_flush(struct dpu_encoder_virt *dpu_enc,
+						   const struct drm_display_mode *mode)
+{
+	return dpu_enc->dsc ||
+		(dpu_enc->connector &&
+		 drm_mode_is_420_only(&dpu_enc->connector->display_info, mode));
+}
+
 /**
  * dpu_encoder_is_widebus_enabled - return bool value if widebus is enabled
  * @drm_enc:    Pointer to previously created drm encoder structure
@@ -1388,6 +1409,8 @@ static void dpu_encoder_virt_atomic_enable(struct drm_encoder *drm_enc,
 
 	cur_mode = &dpu_enc->base.crtc->state->adjusted_mode;
 
+	dpu_enc->needs_periph_flush = dpu_encoder_derive_needs_periph_flush(dpu_enc, cur_mode);
+
 	dpu_enc->wide_bus_en = dpu_encoder_is_widebus_enabled(drm_enc);
 
 	trace_dpu_enc_enable(DRMID(drm_enc), cur_mode->hdisplay,
@@ -1691,6 +1714,11 @@ static void _dpu_encoder_trigger_flush(struct drm_encoder *drm_enc,
 		return;
 	}
 
+	/* DP PPS and SDP updates need a peripheral flush on each commit. */
+	if (ctl->ops.update_pending_flush_periph &&
+	    phys->hw_intf && phys->hw_intf->cap->type == INTF_DP &&
+	    dpu_enc->needs_periph_flush)
+		ctl->ops.update_pending_flush_periph(ctl, phys->hw_intf->idx);
 
 	if (extra_flush_bits && ctl->ops.update_pending_flush)
 		ctl->ops.update_pending_flush(ctl, extra_flush_bits);

-- 
2.34.1

