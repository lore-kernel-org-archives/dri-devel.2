Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8523606A338
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=btgCGScu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkBcy1BJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0612710E8DF;
	Sun, 20 Dec 2026 13:39:21 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5654410E8A4
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:07 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9ounE4140708
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oWr1CUyIx3aYLLtPp0TF4bEtus+0CkpTfyOpHUFCdow=; b=btgCGScuTVo3HIOi
 20n2+6PJkPCqes+jCOi64KI+VixkfJ3TBH5o5+Ci9its4rdqWTxFtgBspeJ3mBOw
 Rr9d6svh2UAPsryItTMJzmG0wCi/YNNKQUt8UCtczv47giJudMjYNqzIPJARwhMM
 lyvUVOhk7Dmje4Aplmyv/VqA7dksTflnRwixtYn03FlLXKX67OLA/Uf8isJ0/mog
 CvCqWAhf3Fhy93Zp64WIV6K45O5vQwl6gJU5Zh/UZ1iU3YY8LiQp/rmW+5TSkkAW
 1p47LzEGGvXfWoLFitrSvIygxQYuZ+aAT6pCbg3FRUIrDPX8fjMF1a1yjLeYnQ1l
 oKcr2Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmeujaf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b99151950fso3057914a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773946; x=1798378746;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oWr1CUyIx3aYLLtPp0TF4bEtus+0CkpTfyOpHUFCdow=;
 b=kkBcy1BJ0ZYKHEqPfY1mZzY1E76QkAz2PXbpiGcuwQh6jZFytGdxUir3p5g2JsbFk5
 7YGTZimx22H/K1DZ3/O6yKW0qXVSpldYED6UdCO813T8fw2Lh/Z4KpdISsxlJ/R7IWC8
 yMfVUCPEalMGlYp2sNlNoV7OXdadg7RkzgSvbYj9uKzNTCXt+vY7qESCBouZEs7YR1HL
 Vu6IOjALPu7WjQJ7c24hBizkiwAsxqf4VSDP4bNy5B+89/Y/Bxz53pyTIrdOjtpHq5Mm
 WBheSt8qN8vuVeNduW6zfvcL8wOeHMrBOWQ1aW3tFj67zvvle3DpeE3yBOXIpWOn5pAL
 fNVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773946; x=1798378746;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oWr1CUyIx3aYLLtPp0TF4bEtus+0CkpTfyOpHUFCdow=;
 b=XacSf183dI3U0sCDz+g2VoH7owz+x3lKsORX7LkQ3nwrJgg5X9zzMWZ89w1ZhEWqag
 k0HO19K16i85k66enlbH6C33wD4Bl9f72y72efQpm6Ub4OhciJ7tPYlO4Ky5EtyiZLjb
 JQKC43gd/FmnoBIUPex0aEDf8BKumLWm/Gle+DsPaMlYLdxACVjWbXHZapr5fJ+cO14K
 vQ9MzSQGRExREKv/zc0iqftzMOI4XDzJeWLGYtYUHjmy2Il5egYPnfQ9nTDXtn1mF3bc
 9FX5GaD5i5GahE8P4nA+DCQBTXx9QAg8pWAFpPozmcCtSahQX41OZBhQj8mg6rWB60Vl
 texQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGi7gCUr5SNYSZa81i2PYdOQHV2CCw7j6m/woYcuBw4G75GCIiCyrZtz9M9gSGvYa0pg5gEYPoCSLM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzV/eYf8T6F+EPoZYMFEpBXNh0UjsvHYD7jzFec10WcHOXYDf1
 c03axYnNP69TxVF6Jq4tw45TlhftzdG8eJ0x/vVEgNq0Q+2npJ0otVEW4Zit9n9c2KuxG2uAK81
 hmmfkuMvkqJoDlLLFgpOLra4Eh5mU5ISFg+uuPX9waTNjiq6PaVnghPyg0imOHUsYIiYb18h5kV
 XYZIs=
X-Gm-Gg: AZFdTZfdjZXi56bXOdbKat5vkmaizJl4FCFA+gxfbNW4jiVhjhNywFQc3SQqNtL8NpO
 rtAPmBN9ItgEarJ5fLkTK64vijoSQcjTlFo3w7Vmlz4bFomgNN8CHJJhj2N+Lc48cjep4/SLZuy
 DSDg9VIeXyjdEFaqQvjoSydpWv46hLgxjmUlJq3ygAQMU8azbv3maN3Xa0dh26DQdkzBYtkorGI
 B9UVhmOyyi5bL2tPy0N5ulIrfqLkPaexGZH7yS7sWA7YDYp3gIuA2A/pVJJC2xtYTN4RnkK2T0Z
 mcyOsENsknRMbC/5LlrSweAaSvOLCaVg9ioEafA1frD8CHsdq67g6s646iDsj9RNnNfV3Niq7Yu
 yOyaWSslJC/qafD4e/BGHPPIQR9oH/1+nfL4k3l6xqIhfiLCbCd2lahMDD4llcJGBCsVDHFwLcE
 SiqDyaZoH0PdyJcbFvcbXf
X-Received: by 2002:a17:90b:1809:b0:3b9:c890:130e with SMTP id
 98e67ed59e1d1-3b9c8901355mr2308150a91.30.1797773946046; 
 Sun, 20 Dec 2026 05:39:06 -0800 (PST)
X-Received: by 2002:a17:90b:1809:b0:3b9:c890:130e with SMTP id
 98e67ed59e1d1-3b9c8901355mr2308133a91.30.1797773945542; 
 Sun, 20 Dec 2026 05:39:05 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:39:05 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:19 +0530
Subject: [PATCH v2 08/15] drm/msm/dp: build DSC mode candidates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-8-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=10672;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=SLd7HIOKtSjL4020JcJrZvxP9OpL2dHX1uy/aZIteOE=;
 b=wXrO0CCC/d1PluoNQuBeZTdrJnSi2FlprICKyBaEa5NApeEpdMg96tosFwxEqP1WaqkjsPYjQ
 Jx0d3gq+YEfD+O0hD9+bKrNjXLAj4BdR6ZQ4nsAr6+E35+47cvNM07J
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: 1_EAkJn-km-xQN3aB7QOAmWNC6iuvyr-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX1Il2k+bzwEDD
 /ImnCVcrT5F7azx95rhMI0C36QAgSZdaooGsdIjKqDs3lXedcYgLvoFGceIvn7jniMCfX5pXf5T
 lBapzFgztfUp6qZWVvx2T/mbvJ6XsFIqCQmC41GhZ18mRj784sWlVVnwnLr3SYSIcBlj8xC2ULk
 JBDOtB+e94PzRco4FXqgmW/Ue7mSIV/4t/p57ahGvkXCOcWigYr8tBMYC4hDJECsuMctjiMKpnv
 Buk11JgXi82LiFIvvuzNXmR1Ws7LpYtzopLJH9DbYnEKZAjIxfEF0a80k5nb1vpWwqfJtdN3u72
 xH6Pk6a7K2qYSI7UEYop0VIJmEZ7yxhM4lTidjhG1SRPlG7C9VCRofsRH+NTRno7irhNRUzAmgB
 7bHJoV+ebNJ6Gvf9ajXuRvwsCAtTJN09RP1UOuOFJrywSuOp068Bjy+zD/GZZA9cB1BU/OA7PtX
 95D9o4W6XoU4NRwzz7A==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b27da7a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=6s-Cf1OMX4Ql4Z0xRZQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 1_EAkJn-km-xQN3aB7QOAmWNC6iuvyr-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXyQECL3dAzt8Q
 f3VkJymv2AmbG+tMevTTssJsW8x/31uXLHfZtN1yFdCD4Ifx6USHNQrimGP+4VjQL0xCx5bR1Aa
 PLFBzMcnhCKGHwR0YthyBYArnSRiGj8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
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

Mode validation currently determines only whether the uncompressed stream
fits the link. Selecting DSC also requires choosing the source depth, slice
geometry, compressed rate and transport parameters.

Add caller-owned mode builders that separate source-format initialization
from physical-link budgeting. Account for YUV420 and wide-bus clock rules,
prefer an uncompressed mode when it fits, otherwise select a DSC
configuration within the cached source and sink limits, and retain the
existing lower-bpc fallback.

Use a temporary candidate when mode validation needs DSC. Keeping the
candidate caller-owned avoids changing the active panel while an atomic
transaction can still fail.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 191 +++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_display.h |   9 ++
 drivers/gpu/drm/msm/dp/dp_drm.c     |   2 +-
 3 files changed, 200 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 46d715de0fbf..c47173133ad5 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -618,6 +618,20 @@ struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
 	return dp_panel;
 }
 
+void msm_dp_display_get_link_info(struct msm_dp *msm_dp_display,
+				  struct msm_dp_link_info *link_info)
+{
+	struct msm_dp_display_private *dp =
+		container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+	const struct msm_dp_link_info *trained = &dp->link->link_params;
+
+	*link_info = dp->panel->link_info;
+	if (trained->num_lanes && trained->num_lanes < link_info->num_lanes)
+		link_info->num_lanes = trained->num_lanes;
+	if (trained->rate && trained->rate < link_info->rate)
+		link_info->rate = trained->rate;
+}
+
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
@@ -847,6 +861,176 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 	return 0;
 }
 
+static u32 msm_dp_display_link_rate_khz(const struct msm_dp_link_info *link)
+{
+	return link->num_lanes * link->rate * 8;
+}
+
+static u32 msm_dp_display_ctrl_pclk(const struct msm_dp_display_private *dp,
+				    const struct msm_dp_display_mode *mode)
+{
+	u32 pclk = mode->drm_mode.clock;
+
+	if (mode->out_fmt_is_yuv_420 || dp->wide_bus_supported)
+		pclk /= 2;
+
+	return pclk;
+}
+
+static u32 msm_dp_display_link_pclk(const struct msm_dp_display_mode *mode)
+{
+	if (mode->out_fmt_is_yuv_420)
+		return mode->drm_mode.clock / 2;
+
+	return mode->drm_mode.clock;
+}
+
+static u32 msm_dp_display_choose_bpp(const struct msm_dp_link_info *link,
+				     u32 bpp, u32 pclk)
+{
+	u64 capacity = msm_dp_display_link_rate_khz(link);
+
+	bpp = min_t(u32, bpp, 30);
+
+	do {
+		if ((u64)pclk * bpp <= capacity)
+			return bpp;
+		bpp -= 6;
+	} while (bpp >= 18);
+
+	return 0;
+}
+
+static bool msm_dp_display_can_use_dsc(struct msm_dp *dp,
+				       const struct msm_dp_display_private *display)
+{
+	return !dp->is_edp && !dp->mst_active && display->wide_bus_supported &&
+	       !msm_dp_display_check_video_test(dp) &&
+	       !drm_dp_is_branch(display->panel->dpcd);
+}
+
+static int msm_dp_display_try_dsc(struct msm_dp *dp,
+				  const struct msm_dp_display_private *display,
+				  const struct msm_dp_link_info *link,
+				  struct msm_dp_display_mode *mode)
+{
+	u32 source_bpp = mode->bpp;
+	int ret;
+
+	for (; mode->bpp >= 24; mode->bpp -= 6) {
+		ret = msm_dp_dsc_prepare(display->panel, &dp->dsc_caps, mode);
+		if (!ret && msm_dp_dsc_fits_link(mode, link->rate, link->num_lanes))
+			return 0;
+
+		mode->dsc_enabled = false;
+	}
+
+	mode->bpp = source_bpp;
+	return -ENOSPC;
+}
+
+/**
+ * msm_dp_display_init_mode - initialize a mode without link budgeting
+ * @dp: Pointer to DP display structure
+ * @info: Display information
+ * @mode: Requested DRM mode
+ * @max_bpc: Maximum requested component depth, or zero for the sink limit
+ * @dp_mode: Candidate mode owned by the caller
+ *
+ * Returns: Zero on success, or a negative errno for invalid source parameters
+ */
+int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			     const struct drm_display_mode *mode, unsigned int max_bpc,
+			     struct msm_dp_display_mode *dp_mode)
+{
+	struct msm_dp_display_private *display;
+	unsigned int bpc;
+	u32 pclk;
+
+	if (!dp || !info || !mode || !dp_mode || !mode->clock ||
+	    mode->hdisplay <= 0 || mode->vdisplay <= 0)
+		return -EINVAL;
+
+	display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	memset(dp_mode, 0, sizeof(*dp_mode));
+	bpc = min(info->bpc ?: 8, 10U);
+	if (max_bpc)
+		bpc = min(bpc, max_bpc);
+
+	/* The controller accepts 6, 8 or 10 bpc, not intermediate depths. */
+	bpc = bpc >= 10 ? 10 : bpc >= 8 ? 8 : 6;
+	drm_mode_init(&dp_mode->drm_mode, mode);
+	dp_mode->bpp = bpc * 3;
+	dp_mode->h_active_low = !!(mode->flags & DRM_MODE_FLAG_NHSYNC);
+	dp_mode->v_active_low = !!(mode->flags & DRM_MODE_FLAG_NVSYNC);
+	dp_mode->out_fmt_is_yuv_420 = drm_mode_is_420_only(info, mode);
+	if (dp_mode->out_fmt_is_yuv_420 && !display->link->vsc_sdp_supported)
+		return -EOPNOTSUPP;
+
+	pclk = msm_dp_display_ctrl_pclk(display, dp_mode);
+	if (pclk > DP_MAX_PIXEL_CLK_KHZ)
+		return -ERANGE;
+
+	if (msm_dp_display_check_video_test(dp))
+		dp_mode->bpp = msm_dp_display_get_test_bpp(dp);
+
+	return 0;
+}
+
+/**
+ * msm_dp_display_build_mode - calculate a candidate without changing live state
+ * @dp: Pointer to DP display structure
+ * @info: Display information
+ * @mode: Requested DRM mode
+ * @max_bpc: Maximum requested component depth, or zero for the sink limit
+ * @dp_mode: Candidate mode owned by the caller
+ *
+ * Returns: Zero on success, or a negative errno if no configuration fits
+ */
+int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			      const struct drm_display_mode *mode, unsigned int max_bpc,
+			      struct msm_dp_display_mode *dp_mode)
+{
+	struct msm_dp_display_private *display;
+	struct msm_dp_link_info link;
+	u32 pclk;
+	u64 capacity;
+	int ret;
+
+	ret = msm_dp_display_init_mode(dp, info, mode, max_bpc, dp_mode);
+	if (ret)
+		return ret;
+
+	display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	msm_dp_display_get_link_info(dp, &link);
+	if (!link.num_lanes || !link.rate)
+		return -EINVAL;
+
+	pclk = msm_dp_display_link_pclk(dp_mode);
+	capacity = msm_dp_display_link_rate_khz(&link);
+	if ((u64)pclk * dp_mode->bpp <= capacity)
+		return 0;
+
+	if (msm_dp_display_can_use_dsc(dp, display) &&
+	    !msm_dp_display_try_dsc(dp, display, &link, dp_mode))
+		return 0;
+
+	/* Retain the uncompressed lower-bpc fallback for sinks without DSC. */
+	if (!msm_dp_display_check_video_test(dp))
+		dp_mode->bpp = msm_dp_display_choose_bpp(&link, dp_mode->bpp, pclk);
+	if (!dp_mode->bpp) {
+		drm_dbg_dp(dp->drm_dev,
+			   "mode %s rejected: needs %llu kHz, link carries %llu kHz (%u lanes @ %u)\n",
+			   mode->name,
+			   (unsigned long long)pclk * dp_mode->bpp,
+			   (unsigned long long)capacity,
+			   link.num_lanes, link.rate);
+		return -ENOSPC;
+	}
+
+	return 0;
+}
+
 /**
  * msm_dp_display_mode_valid - callback to determine if specified mode is valid
  * @dp: Pointer to dp display structure
@@ -861,6 +1045,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	const u32 num_components = 3, default_bpp = 24;
 	struct msm_dp_display_private *msm_dp_display;
 	struct msm_dp_link_info *link_info;
+	struct msm_dp_display_mode dp_mode;
 	u32 mode_rate_khz = 0, supported_rate_khz = 0, mode_bpp = 0;
 	int mode_pclk_khz = mode->clock;
 	int link_pclk_khz;
@@ -901,8 +1086,12 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	mode_rate_khz = link_pclk_khz * mode_bpp;
 	supported_rate_khz = link_info->num_lanes * link_info->rate * 8;
 
-	if (mode_rate_khz > supported_rate_khz)
+	if (mode_rate_khz > supported_rate_khz) {
+		if (!msm_dp_display_build_mode(dp, info, mode, 0, &dp_mode))
+			return MODE_OK;
+
 		return MODE_BAD;
+	}
 
 	return MODE_OK;
 }
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 8a7c60b3d8c6..89a52b3f0897 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -32,6 +32,13 @@ struct msm_dp {
 	struct msm_dp_dsc_caps dsc_caps;
 };
 
+int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			     const struct drm_display_mode *mode, unsigned int max_bpc,
+			     struct msm_dp_display_mode *dp_mode);
+int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			      const struct drm_display_mode *mode, unsigned int max_bpc,
+			      struct msm_dp_display_mode *dp_mode);
+
 int msm_dp_display_get_modes(struct msm_dp *msm_dp_display);
 bool msm_dp_display_check_video_test(struct msm_dp *msm_dp_display);
 int msm_dp_display_get_test_bpp(struct msm_dp *msm_dp_display);
@@ -63,6 +70,8 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 				   u32 bpp);
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
 void msm_dp_display_unprepare(struct msm_dp *dp);
+void msm_dp_display_get_link_info(struct msm_dp *msm_dp_display,
+				  struct msm_dp_link_info *link_info);
 
 int msm_dp_get_dt_stream_cnt(struct msm_dp *msm_dp_display);
 int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_streams);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 269742827fbc..7636da6ae2a6 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -104,7 +104,7 @@ void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
-	.atomic_create_state           = drm_atomic_helper_bridge_create_state,
+	.atomic_create_state    = drm_atomic_helper_bridge_create_state,
 	.atomic_pre_enable      = msm_dp_bridge_atomic_pre_enable,
 	.atomic_enable          = msm_dp_bridge_atomic_enable,
 	.atomic_disable         = msm_dp_bridge_atomic_disable,

-- 
2.34.1

