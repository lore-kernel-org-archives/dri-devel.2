Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128E1606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j/75DWhy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iu02649Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7450810E031;
	Tue,  1 Dec 2026 10:38:18 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D45610E031
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:38:08 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQfUi1379262
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 10:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 awzownwTJyxmSaiNEegJ+CO99Lxa7xthCQey7Jty4/o=; b=j/75DWhyknWze+P9
 PDyWa23/Ywa8XZxC2eCcdHmnovfxOFO9YTA0NbBhpwucGg94kP2QFaYZESGpeLmn
 YTiXFyc+f1wHBXMYIkEtbTTE2vYq3e84i880xnLMiZhPQN9nfql8umOagKIJDFyB
 QRC/vjI1NFD/aEPf3YYRxX3PEZz9boZeLZuVjGKTU2JfQbbE/4ayOBLprJB/7xSw
 54HWRO73U3Pcu/2a1qQlHjqo0HyBDbH6DpA1pEaI7Fxfl3xbGrwin8dfvmgPPRqK
 z4UG7jjvS9o9YElILyIfIWnu8dMWC0p+KPtGiS39rtOMG9qt77JYCZud933rHofr
 2Mcykw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbju1n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 10:38:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b539019e1aso3637594a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 02:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796121487; x=1796726287;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=awzownwTJyxmSaiNEegJ+CO99Lxa7xthCQey7Jty4/o=;
 b=iu02649QAR5COsoEyTspLQ/rXiMrneuPD09TGv4A1kqhliYfYEtUkB740MC2RZaol4
 pHN6W1xSxWXzxcS6WWmhmNjK/07DcwBw0toeK59ny2PpCgzX/BwJcUygkozIbYj3CC+H
 WDwSKSVQg9TL1TPNkLHjOzeJIMomK4Yjc3E/irZX0Eb0jgBPaTnoVMMYQI3SqnD9O55G
 UKQs0Uw59gMWN7Q5YuvuwNXOFJzFCOgySBpCafF9aVR86BIGA1Iiyl3MXXBYQHW9JNnL
 l6FKYmA3eE1j6Wm5Kmk7hxmQzHaLP8Dzc5fxxJDXWEcYQhCUYPek6tzs4mmsfo4bg0z2
 sd5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796121487; x=1796726287;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=awzownwTJyxmSaiNEegJ+CO99Lxa7xthCQey7Jty4/o=;
 b=aK5ZOdjGdI0qmnY898tPNAOfpNw8uvjcMnr7IzXOA5fEVV0DgVxe6KMa3ghcbP5Wi4
 BGPNhLkIrIymO1xX3I0okOTHMEAO50WZFLy2Yp2yP7moD/+c4Ql+Sv17ojHVRsk00lwj
 dtdeZdW/zG3l2BKCmbDARs0O4/MqfZfNn1tevQ718ftLjF56pkSTuGrGlLgc++JoNSVV
 KST0OdyLC/lhiUssOSJxMe02zfqzz/XMOWe4mfblW1ZNaUK9aUZqP9Ed0uAfX/bU5sTl
 c1CI8xK8VCP/4DAxEb7LdF537nqMaoOBrs/rI9zDnedlqQAnu10Ihn/9nZRTykA6/WDV
 vDOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErERTRXYqFzzAQ3FD2+ZLY2UF5GsrGbBmzUH/2J8n340wTF2NxAHQYCrjFGnVmZ/4AT1r+J+o9y/wqw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z//oT/9n/rPuGkTia4Agmuo0eL9Mn0M5/cvXO6Zl7cUBYM/w98Y
 gdJpgbhxUlOIZTQmEZgn+CTZPbiKsq6F+WO1ENgB9PNqOniA3QMHL1Gj2aMSMHE2hJpC7NT1gER
 D3MF9IH6EZIYCW1kN8sjcAvqEnCYEeQd/73Ia+KDyvQ8Y90OhHUM5IaSVC1w8kGqSjMV+fIw=
X-Gm-Gg: AZFdTZcnCY0HkUbLsWfx+O6eXrYZTATqNYiNb3iAs0H46ihDW+3xisrDUdYG45bUDOj
 EmkOcVP6+PxZABqzqkQf9sqF0pO7/EtMfah4VV0L/4TWTH5ew+Ka1ADmJS62AUIrKQQOtjaFkBb
 Vfvj/xFsnP2VcVTm7sFsp8sc0VejujfKpvBZWnhJ1ejvwgsC0ewzK6aLJjjPXyjNMXeTioOfcaF
 cxUYwEKaDbaZ3HrxV+uWWj4uX85O3H6ImC9YjKexfw/h8TIQCyenLTP3JOLwV36W3J/+uOOkMuZ
 xGt7/lXbwnDc4SGUyiZ9ymqUWEN8ZUPF9wyKztJyrOXsXSx5I3DFX2gNAA0nMjgbnj8cg5JPiPx
 nlnvv72NycdfVU5b0C6Qcqor7WVuKPRNmevfW3mA+03+6U15FU5ATLG1bEuB+M+wIKMV+R3pW7E
 qG7dNXXA==
X-Received: by 2002:a17:90b:2247:b0:3b1:83aa:5b53 with SMTP id
 98e67ed59e1d1-3b41c98a1b0mr37235397a91.58.1796121486716; 
 Tue, 01 Dec 2026 02:38:06 -0800 (PST)
X-Received: by 2002:a17:90b:2247:b0:3b1:83aa:5b53 with SMTP id
 98e67ed59e1d1-3b41c98a1b0mr37235383a91.58.1796121486210; 
 Tue, 01 Dec 2026 02:38:06 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b82e624sm25951792a91.4.2026.12.01.02.38.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 02:38:05 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:08:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI
 case
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>, Jun Nie
 <jun.nie@linaro.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
 <20261003-dpu-quad-pipe-fixed-v1-5-6a6a00917b71@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261003-dpu-quad-pipe-fixed-v1-5-6a6a00917b71@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ea38f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=NKNoPJ9vnnI8Lx0ihUAA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=cvBusfyB2V15izCimMoJ:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfXw6kiH7gwqYxQ
 o5JbNrAiQQwGZCPL0swWlFBipD2928Mg+w3pEsnsKkBwh/aLPM1fvq7Z81/AjkCcRKNbmkQYiOm
 des+y/+rVsBZUzBfXo6Pi7jthIPF9i4=
X-Proofpoint-GUID: InySuKCj8-oho-sK7aItO1lfFM2rfKKD
X-Proofpoint-ORIG-GUID: InySuKCj8-oho-sK7aItO1lfFM2rfKKD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX/ubJqyGteBsO
 PjQ5mcVrc49n0MIqxiMzaVuCn1gp65kyG06noMKrQ4wtnoe8ykofVlzCVVjughHnjchuw/9eg+4
 dUHqZTQg/qQqngseXMzveBACHx9/DH0UlJjd84/S4cORIQghbW5tWZuuYWKsyGrilxwn6Zcr+EA
 D/kwYquMpNiJdWC6ZuHSWvx20xE+lrKrVEo3TpQB9zphExO5ztrNtgV2521rgPwP+J4IKgvNC0o
 YsiU+P/ZV1PabmD68931FdxGu8h+lS0Ym/eJWT/QJIQ/V5A9zeh4Xfd3BB3vW9GhhGDF6DPN7+T
 MWI6anyydUoMdx2nQx6/5N64dO9Bz2qOCIVU4XCwSdq1vPVAwEa5R8If4n/5JRU3En1QxOhwkTs
 FDZKVfGT4PeBUoLo4+RBF1EG3ErEG472WEscmn5XAjseK/j5ls5DHBf9DSvYbT/HUoMy4jJWkGz
 v1l0K0YgqeCZKM4+yWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010042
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03-10-2026 05:33, Dmitry Baryshkov wrote:
> From: Jun Nie <jun.nie@linaro.org>
>
> To support high-resolution cases that exceed the width constrain
> or scenarios that surpass the maximum MDP clock rate, additional
> pipes are necessary to enable parallel data processing within
> the width constraints and MDP clock rate.
>
> Expand pipe array size to 4. Request 4 mixers and 4 DSCs for
> high-resolution cases where dual interfaces are enabled for virtual
> plane case. More use cases can be incorporated later if quad-pipe
> capabilities are required.
>
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>
> Reviewed-by: Jessica Zhang <quic_jesszhan@quicinc.com>
> [DB: reworked the mixer and DSC selection in dpu_crtc_get_topology()]
> [DB: dropped the DPU < 5 limitation]
> [DB: compare the clock rate per interface]
> [DB: limited the clone mode to two mixers]
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c         | 51 ++++++++++++++++++------
>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h         |  6 +--
>   drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c      | 28 ++-----------
>   drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h      |  2 +
>   drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h |  2 -
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h   |  2 +-
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h      |  2 +-
>   7 files changed, 49 insertions(+), 44 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 57f50a3cd9cf..0e4f2fd0a8f3 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -200,7 +200,7 @@ static int dpu_crtc_get_lm_crc(struct drm_crtc *crtc,
>   		struct dpu_crtc_state *crtc_state)
>   {
>   	struct dpu_crtc_mixer *m;
> -	u32 crcs[CRTC_DUAL_MIXERS];
> +	u32 crcs[CRTC_QUAD_MIXERS];
>   
>   	int rc = 0;
>   	int i;
> @@ -1382,39 +1382,66 @@ static struct msm_display_topology dpu_crtc_get_topology(
>   		struct drm_crtc_state *crtc_state)
>   {
>   	struct drm_display_mode *mode = &crtc_state->adjusted_mode;
> +	const struct dpu_caps *caps = dpu_kms->catalog->caps;
>   	struct msm_display_topology topology = {0};
>   	struct drm_encoder *drm_enc;
> +	bool dsc = false;
> +	u64 mode_rate;
>   
>   	topology.cwb_enabled = drm_crtc_in_clone_mode(crtc_state);
>   
> -	drm_for_each_encoder_mask(drm_enc, crtc->dev, crtc_state->encoder_mask)
> +	drm_for_each_encoder_mask(drm_enc, crtc->dev, crtc_state->encoder_mask) {
>   		dpu_encoder_update_topology(drm_enc, &topology, crtc_state->state,
>   					    &crtc_state->adjusted_mode);
> +		if (dpu_encoder_get_dsc_config(drm_enc))
> +			dsc = true;
> +	}
>   
>   	/*
>   	 * Datapath topology selection
>   	 *
>   	 * Dual display
>   	 * 2 LM, 2 INTF ( Split display using 2 interfaces)
> +	 * 4 LM, 2 INTF ( Split display using 2 interfaces and stream merge
> +	 *		  to support high resolution interfaces if virtual
> +	 *		  plane is enabled)
> +	 * If DSC is enabled, use 2:2:2 for 2 LMs case, and 4:4:2 for 4 LMs
> +	 * case.
>   	 *
>   	 * Single display
>   	 * 1 LM, 1 INTF
>   	 * 2 LM, 1 INTF (stream merge to support high resolution interfaces)
>   	 *
> -	 * If DSC is enabled, use 2 LMs for 2:2:1 topology
> +	 * If DSC is enabled, use 2 LMs for 2:2:1 topology for single display
> +	 * to support legacy devices that use this topology. Use 1:1:1 topology
> +	 * if there is only one DSC engine in SoC.
>   	 *
>   	 * Add dspps to the reservation requirements if ctm or gamma_lut are requested
>   	 */
>   
> -	if (topology.num_intf == 2)
> -		topology.num_lm = 2;
> -	else if (topology.num_dsc == 2)
> -		topology.num_lm = 2;
> -	else if (dpu_kms->catalog->caps->has_3d_merge &&
> -		 topology.num_dsc == 0)
> -		topology.num_lm = (mode->hdisplay > MAX_HDISPLAY_SPLIT) ? 2 : 1;
> -	else
> -		topology.num_lm = 1;
> +	mode_rate = (u64)mode->hdisplay * mode->vtotal * drm_mode_vrefresh(mode);
> +
> +	if (topology.num_intf == 2) {
> +		if (dpu_use_virtual_planes && caps->has_3d_merge &&
> +		    !topology.cwb_enabled &&
> +		    (mode->hdisplay > 2 * caps->max_mixer_width ||
> +		     mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
> +			topology.num_lm = 4;
> +		else
> +			topology.num_lm = 2;
> +	} else {
> +		if (dsc)
> +			topology.num_lm = min(2, dpu_kms->catalog->dsc_count);
> +		else if (caps->has_3d_merge &&
> +			 (mode->hdisplay > MAX_HDISPLAY_SPLIT ||
> +			  mode_rate > dpu_kms->perf.max_core_clk_rate))
> +			topology.num_lm = 2;
> +		else
> +			topology.num_lm = 1;
> +	}
> +
> +	if (dsc)
> +		topology.num_dsc = topology.num_lm;


This may not work for Eliza, which has 4 LMs but only 3 DSCs. Should 
num_dsc be derived from the available DSC resources instead of num_lm?


>   
>   	if (crtc_state->ctm || crtc_state->gamma_lut)
>   		topology.num_dspp = topology.num_lm;
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
> index 6eaba5696e8e..455073c7025b 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
> @@ -210,7 +210,7 @@ struct dpu_crtc_state {
>   
>   	bool bw_control;
>   	bool bw_split_vote;
> -	struct drm_rect lm_bounds[CRTC_DUAL_MIXERS];
> +	struct drm_rect lm_bounds[CRTC_QUAD_MIXERS];
>   
>   	uint64_t input_fence_timeout_ns;
>   
> @@ -218,10 +218,10 @@ struct dpu_crtc_state {
>   
>   	/* HW Resources reserved for the crtc */
>   	u32 num_mixers;
> -	struct dpu_crtc_mixer mixers[CRTC_DUAL_MIXERS];
> +	struct dpu_crtc_mixer mixers[CRTC_QUAD_MIXERS];
>   
>   	u32 num_ctls;
> -	struct dpu_hw_ctl *hw_ctls[CRTC_DUAL_MIXERS];
> +	struct dpu_hw_ctl *hw_ctls[CRTC_QUAD_MIXERS];
>   
>   	enum dpu_crtc_crc_source crc_source;
>   	int crc_frame_skip_count;
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> index 65161efc4294..2c2b98ce1093 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -55,7 +55,7 @@
>   #define MAX_PHYS_ENCODERS_PER_VIRTUAL \
>   	(MAX_H_TILES_PER_DISPLAY * NUM_PHYS_ENCODER_TYPES)
>   
> -#define MAX_CHANNELS_PER_ENC 2
> +#define MAX_CHANNELS_PER_ENC 4
>   #define MAX_CWB_PER_ENC 2
>   
>   #define IDLE_SHORT_TIMEOUT	1
> @@ -659,37 +659,15 @@ void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
>   				 const struct drm_display_mode *adj_mode)
>   {
>   	struct dpu_encoder_virt *dpu_enc = to_dpu_encoder_virt(drm_enc);
> -	struct msm_drm_private *priv = dpu_enc->base.dev->dev_private;
>   	struct msm_display_info *disp_info = &dpu_enc->disp_info;
> -	struct dpu_kms *dpu_kms = to_dpu_kms(priv->kms);
>   	struct drm_connector *connector;
>   	struct drm_connector_state *conn_state;
>   	struct drm_framebuffer *fb;
> -	struct drm_dsc_config *dsc;
>   
>   	/* a cloned writeback taps the datapath of the real-time encoder */
>   	if (!topology->cwb_enabled || disp_info->intf_type != INTF_WB)
>   		topology->num_intf += dpu_enc->num_phys_encs;
>   
> -	dsc = dpu_encoder_get_dsc_config(drm_enc);
> -
> -	/* We only support 2 DSC mode (with 2 LM and 1 INTF) */
> -	if (dsc) {
> -		/*
> -		 * Use 2 DSC encoders, 2 layer mixers and 1 or 2 interfaces
> -		 * when Display Stream Compression (DSC) is enabled,
> -		 * and when enough DSC blocks are available.
> -		 * This is power-optimal and can drive up to (including) 4k
> -		 * screens.
> -		 */
> -		WARN(topology->num_intf > 2,
> -		     "DSC topology cannot support more than 2 interfaces\n");
> -		if (topology->num_intf >= 2 || dpu_kms->catalog->dsc_count >= 2)
> -			topology->num_dsc = 2;
> -		else
> -			topology->num_dsc = 1;
> -	}
> -
>   	connector = drm_atomic_get_new_connector_for_encoder(state, drm_enc);
>   	if (!connector)
>   		return;
> @@ -2177,8 +2155,8 @@ static void dpu_encoder_helper_reset_mixers(struct dpu_encoder_phys *phys_enc)
>   {
>   	int i, num_lm;
>   	struct dpu_global_state *global_state;
> -	struct dpu_hw_blk *hw_lm[2];
> -	struct dpu_hw_mixer *hw_mixer[2];
> +	struct dpu_hw_blk *hw_lm[MAX_CHANNELS_PER_ENC];
> +	struct dpu_hw_mixer *hw_mixer[MAX_CHANNELS_PER_ENC];
>   	struct dpu_hw_ctl *ctl = phys_enc->hw_ctl;
>   
>   	/* reset all mixers for this encoder */
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
> index 4942097e7613..7dfaa3ed4dff 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
> @@ -82,6 +82,8 @@ int dpu_encoder_get_crc(const struct drm_encoder *drm_enc, u32 *crcs, int pos);
>   
>   bool dpu_encoder_use_dsc_merge(struct drm_encoder *drm_enc);
>   
> +struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
> +
>   void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
>   				 struct msm_display_topology *topology,
>   				 struct drm_atomic_commit *state,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
> index d24e39597f2f..0bfbce317575 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
> @@ -314,8 +314,6 @@ unsigned int dpu_encoder_helper_get_cwb_mask(struct dpu_encoder_phys *phys_enc);
>   
>   unsigned int dpu_encoder_helper_get_dsc(struct dpu_encoder_phys *phys_enc);
>   
> -struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
> -
>   u32 dpu_encoder_get_drm_fmt(struct dpu_encoder_phys *phys_enc);
>   
>   bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc);
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> index f45faf87333e..ba1554095a33 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> @@ -24,7 +24,7 @@
>   #define DPU_MAX_IMG_WIDTH 0x3fff
>   #define DPU_MAX_IMG_HEIGHT 0x3fff
>   
> -#define CRTC_DUAL_MIXERS	2
> +#define CRTC_QUAD_MIXERS	4
>   
>   #define MAX_XIN_COUNT 16
>   
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> index 0e65bf5ddc4a..fd1f3e798206 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> @@ -34,7 +34,7 @@
>   #define DPU_MAX_PLANES			4
>   #endif
>   
> -#define STAGES_PER_PLANE		1
> +#define STAGES_PER_PLANE		2
>   #define PIPES_PER_STAGE			2
>   #define PIPES_PER_PLANE			(PIPES_PER_STAGE * STAGES_PER_PLANE)
>   #ifndef DPU_MAX_DE_CURVES
>
