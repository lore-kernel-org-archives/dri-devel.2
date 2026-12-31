Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A15606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GL8n4a74;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kt4u9OWx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4C3F10E3C8;
	Thu, 31 Dec 2026 16:38:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 206E010E31D
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:38:27 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BVG1roR4134816
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=D7ugIaGP2aWQdjpULdzJZwR8
 t/DUtPoj23qhgT/Qpa8=; b=GL8n4a74Tu2izvdsEJGXLzfatRDlg3HS76wIUkTv
 LZX6gz669Vy30jVyu9OWMpxPXbjNCv6t3odJfAllBFEBIXIBFgp95kUxxkPgCy6w
 CBX/Jf/QnPzpGEKET1CBAZXkZk7KLSCCh94tvmoXKxBw2m+tFhLPt/n7qCIrmVed
 dQ8wOH7w5DvHkZ58OvflPtMlASuMyYB6Q+ElCRg99uBJD/sWusgKb9aBbcBA/ZlB
 8/Z8miE62V/ZvirYbGcM+9++2SOkFJ56kgxTa+Ll0zFCr2NI+GLgyV9IYoAM0x/I
 xycBJEEPgp60k+en7jwdgXmfkfeOdOb4NrbII2fa04aCyA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp978nw4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:38:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9524f0b3854so78093885a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798735106; x=1799339906;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
 b=Kt4u9OWx5usVj1g2svIg6i7+mCN9TSx47F10xYY4So+qq7YhA7xcI8BgkS2xkc/ohq
 ZnxOWhlMsvU1ybzSLR0cDSdjT+AgSzk1JgM7HxeRPC/zsnaBn3l7g8tz+n+6zr/7eRcE
 J6xJ9PDGvXs8yChHhw8Y31bo5h1nWoEt30mbtP792agNA55wR6A1eroEJVhWQV2CtHJe
 TTw/oHqd0qkTwg6QKQxbB5O2EDHfdZoJLqliUOoiUlK+nL+p86HW2lwAQGeI1jdsEvWg
 6QV5cRF70dfcGaL0zBX/nZRBuOHazujCkTZMvb97LL+VqgihU2BVS1vUcn0QczQ2L/lH
 dqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798735106; x=1799339906;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
 b=sUn0WKe3DGjH1bDNRy+9XQ5ilji5GasQNDCLX/3eGVyZRQVmLjej+gBzrvV7YlI9yZ
 IJU0YMzPogcS2ackQLEkgERu4NItNhBH0+Gkhi5hXq7jMBD2Z+KSDXWzojTogcZkhbda
 GclFXGiRjiFUOQAMAZwIY0Ur9UCO0VutRs9g8BZ+Jhsbt12+IJA+961CQD7Dnoiho03E
 dG3jheDkrMxxHpmBMoVhb+uZXs4Q6qAu4BmGMUxW5/NGrlqH8jW6GgU/lWjkgop59B2A
 WwMmSZAGQ+x7qX/p9YEVAWFTAX7+OraWQzMfRica/p6yS3Lvlkw86rdr39ZHOVJW9H1Z
 ltFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE1N2YKW17JEvmPI0FU47hga35f9nTlE7b7x8n5HFPzdAe1c4iX0ntPkvdNJxoqrL4vTwfMdZoBNcU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECsSvWBsJc5KJOaEQ1CkU+KTmrI+PpLBZGouxhUnzP+Iew7OMg
 Z9oVTmXmmjpn+fqdY0oVZIkpV1+uTpkQqwvaUGZF47ghXpIfG3k0ANKhfthTKNEwcpxZG/9RI7/
 smaNcj5bxWzuOLQe+RXp6nDH2Z35pgux5zct7FUY+bZaB7a39CpY2qyrBvZsRUc56LGi11S8=
X-Gm-Gg: AZFdTZcewWKTxm/XSMVnoqKsEVJaLhGsWPhbWH/q+DjZ0IBUSxrDTaLNb8hY2JDo8o2
 EltjoL81UH5FOUh6ZYigijqg+0ayvLx8uNVF1Taa+Dg/kgCvQmjZbS7NXHkBIzukeeTZxM8gqcE
 6VUFIYHkixSqgaPFxHMvk1xLViuaVtgr5b3tJf8Jp50yhFTCopDjn90J/XYW5VapaQa9s/0PUNJ
 Z7GPz0STPxZJ6mAqWx6tW8r+Uz6FnrnGolCRzlrQpjw7LZXEwrvWwRBgajGGkY+xfJxbULL2WpI
 MleOy08TgSQy1dZectDmAAKYSS+uXerei7wZisC3LAWa4+RJYCF6iyD+JDzWGyqc+Z8+tdeWZDu
 boSFALdHqFYPq93l/CiaL2HuQj49/RtslWLCVam5wohGUkFQXg57d79vjffmWP/zm8Cxm2B55KP
 26oSKYvqj2BaMryaCthpb3kcd+Kr+FUZ4VsKxDw2PWANXTRb7SAgj6QX2ZDxCVFhuyFP+usN1E
X-Received: by 2002:a05:620a:d96:b0:952:6c2b:c95e with SMTP id
 af79cd13be357-9562b36a4f0mr5435990085a.53.1798735105624; 
 Thu, 31 Dec 2026 08:38:25 -0800 (PST)
X-Received: by 2002:a05:620a:d96:b0:952:6c2b:c95e with SMTP id
 af79cd13be357-9562b36a4f0mr5435984885a.53.1798735105136; 
 Thu, 31 Dec 2026 08:38:25 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c42e1ac8e1sm58922971fa.26.2026.12.31.08.38.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 08:38:23 -0800 (PST)
Date: Thu, 31 Dec 2026 18:38:22 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jun Nie <jun.nie@linaro.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/8] drm/msm/dpu: expand CWB to 4 pipes
Message-ID: <72x2vygd46oejriojnob3lscohcsx5xcac3xexe7poq6bsildt@ae6qdkcpiql5>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-4-a6a88d928aa4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112-cwb-upstream-v1-4-a6a88d928aa4@linaro.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2NiBTYWx0ZWRfX0eCzkQvlnlqa
 h0v6dP0UYSYmYAgGZmFL73ZPVI6BfkM6DAVNwdRBak2X6UNBB7b+UiTdcwp0NXOMuwvWuyrItB1
 urR/YK319xt26dhcM92+gq5LbJKR3ss=
X-Proofpoint-GUID: MgF9ZzAGSdV27x6izYDdMEvIj9D1kKDP
X-Authority-Analysis: v=2.4 cv=ZZ6IpcVA c=1 sm=1 tr=0 ts=6b368502 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=crh1OhNK5hPhdXUNsSIA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: MgF9ZzAGSdV27x6izYDdMEvIj9D1kKDP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2NiBTYWx0ZWRfX1HPPwKXx67jP
 IML2T5flN0qHPrULVcrB4rqIhvEzxpgegJ83fdj6TxXhkhrLfmBmEeAgDJBabUZLw2i0ARS64eB
 unOlOT0P4A0KGq+a9KC+k2PBXCbqY9zHK8C6XP4OEo25sJ4mqybaR2T+lIrmc9eTOWINkg+OMms
 qf27QW5xtLu5BW8We5ydkvJ2qooD+2GkzZSK5yYkU5uHBfAcu3Vkmibu7XCcfCh9g95XvqpnJ58
 pONppYqHXX+45pE641WwpEHpy0RPy7lTeAw0Z/0F3FPCJa11tSxzhwUK6DoE05fSZ5N1/e1Rtov
 7r+3RbEZ0EgytS4WCGWHVhuIQdwVs5uoj76M6c45YrS7Zg40/aeK3+LbadShPKInZSBwrwzsvoT
 ZG9MPlG/V2RDids8BvL4D42Xf+LcN4Pzh3ZZKNLw9ECHZ1p2lAP5KfzJTPyNMsqgCDccSFjUOOE
 ARXH328lsOLRdUO4jNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 suspectscore=0
 malwarescore=0 spamscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310066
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 03:52:05PM +0800, Jun Nie wrote:
> Only 2 CWB is supported in topology currently. Expand to 4 CWB
> with dedicated CWB counter to support quad-pipe use case.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c    | 4 +++-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 2 +-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c      | 7 ++++++-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h      | 1 +
>  4 files changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 09563a766390..7ac2cdbce8de 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1423,7 +1423,6 @@ static struct msm_display_topology dpu_crtc_get_topology(
>  
>  	if (topology.num_intf == 2) {
>  		if (dpu_use_virtual_planes && caps->has_3d_merge &&
> -		    !topology.cwb_enabled &&
>  		    (mode->hdisplay > 2 * caps->max_mixer_width ||
>  		     mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
>  			topology.num_lm = 4;
> @@ -1443,6 +1442,9 @@ static struct msm_display_topology dpu_crtc_get_topology(
>  	if (dsc)
>  		topology.num_dsc = topology.num_lm;
>  
> +	if (topology.cwb_enabled)
> +		topology.num_cwb = topology.num_lm;
> +
>  	if (crtc_state->ctm || crtc_state->gamma_lut)
>  		topology.num_dspp = topology.num_lm;
>  
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> index d455845ba14b..11eae4b19684 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -56,7 +56,7 @@
>  	(MAX_H_TILES_PER_DISPLAY * NUM_PHYS_ENCODER_TYPES)
>  
>  #define MAX_CHANNELS_PER_ENC 4
> -#define MAX_CWB_PER_ENC 2
> +#define MAX_CWB_PER_ENC MAX_CHANNELS_PER_ENC

Can it be dropped completely?

>  
>  #define IDLE_SHORT_TIMEOUT	1
>  
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> index 4ada16cf8610..9519cc59e9f3 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> @@ -240,12 +240,17 @@ static int _dpu_rm_reserve_cwb_mux_and_pingpongs(struct dpu_rm *rm,
>  						 uint32_t crtc_id,
>  						 struct msm_display_topology *topology)
>  {
> -	int num_cwb_mux = topology->num_lm, cwb_mux_count = 0;
> +	int num_cwb_mux = topology->num_cwb, cwb_mux_count = 0;
>  	int cwb_pp_start_idx = PINGPONG_CWB_0 - PINGPONG_0;
>  	int cwb_pp_idx[MAX_BLOCKS];
>  	int cwb_mux_idx[MAX_BLOCKS];
>  	int cwb_mux_idx_start = 0;
>  
> +	if (!topology->num_cwb) {
> +		DPU_ERROR("invalid number of cwb: %d\n", topology->num_cwb);

Why do you need to read the known value?

> +		return -EINVAL;
> +	}

Separate change. Or rather why do we need this check?

> +
>  	/*
>  	 * Reserve additional dedicated CWB PINGPONG blocks and muxes for each
>  	 * mixer
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> index ccd64404f12d..9b2ea51608de 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> @@ -62,6 +62,7 @@ struct msm_display_topology {
>  	u32 num_intf;
>  	u32 num_dspp;
>  	u32 num_dsc;
> +	u32 num_cwb;
>  	int num_cdm;
>  	bool cwb_enabled;
>  };
> 
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
