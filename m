Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E59606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Doxn0p9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTJFdcfH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6090A1128B8;
	Thu,  3 Dec 2026 13:34:03 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1024E1128C3
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 13:33:52 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3DGSVN757116
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 13:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=; b=Doxn0p9acxH8JIaZ
 y4RIZpVelmwb1dLVS1F7F4SAxGLhP50omKnvq+1uk5W5/1K9Xsjn5aDb6w2PRJpA
 K2jycKvptkULiv9vNm/yCnNow5Z9usEv1H+KSgn5CO8SDUER5PxGX303NfZeQW5K
 PfkxhB0lpZVGa8KLeGMxTDbdgj8hNK44eIt4g/mK3IbXnGZ5CzAZe2mJl+V7MPNu
 RJ8MZeixPGles7jTft3O4N6L3RQ8pbOutAs4PyCcaKJDZk7EiZ8UYWwbGKwJV0vS
 e5cZTZlicjOlzszKOj7gefgoE0SvRhiRQkmcgMUBTHQbh450Dd833DxttHIdTJYE
 /ica+Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhvaw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 13:33:51 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-77f133855b9so561718137.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 05:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796304830; x=1796909630;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
 b=UTJFdcfHs43NdvaPk4O+0kbq+gBStZEW4Eclt51BjrraC1kZEFaig4/faDlY2N/ph4
 y69j281ZSb3F/eDvt+Li4ku9SPaGPq9kUvZlaryX9aPYPAc4Bg37DS2ze4D3XXZ0jbFY
 NyaNRtvZbIFVWsEgK2G79hPQuTtEopeBU5vcqL//cxybUm66HizpwIpInyvi1L/KL+vQ
 TsNydEjt5Grkha14ecY2D5T8h8FCDOhdnBQF8v0/RrrK2+7PX0Eocoh5KWVQ8YGsRCa6
 BweOd0ZuxpFkrqwCK0E1us/fQ9lYSx5hO/pWRUGIit2i4OCYEbZlRlMoolNyfCyojhVG
 1oyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796304830; x=1796909630;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
 b=KfINGHdr8V/iN6BA60gZCpYSOxjbJodaInM0xdS0iY7MFVrntSOfWYA27q1Op57U4v
 p28lZWhgL9FpUsR7mAo4ug5NLxNH3koEvaB2y/Yidk6NS7t+hj/qPdffWKXy5WTqZ46e
 /wDwcCjHN7AOYNfj2LWqCLLb9JG37VFzNSh3qrFQ3gmoNK2DDuSR5tKzGnw7/S8k/yhP
 M2fppsOqleq6ki/69HLsm6DKrd6QX65iH3caeL26w6JBXCnfW8HtePuohw3lEqKY6djn
 hDJVXyxk+yE3XYn20nJJLi4cSwS11cUwKeeH2dw1Fs2KLVrQgddqICT9oIbvDPyjI8P4
 5YqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE890gWT5W2iCzEJA67G+0xA91NBIngUnhRNB4LrpOAQP/vECQY/XOefyuJL6u3pJxC7gqTV9lPapg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/qn3patFg6jBa57C53Hghc8r2cpqhgIuFxDD9d5jiswWxSoyv8
 U0DmLANDDiPSpXxX6Lrae2y7UGIZFIuHLe63Ql0d11XXlbGvNrCLZgOkPxluvVOhmL9VvQF8B/8
 /4PoerKJja3Y/zJ1XKozKWD9rD7bp0efjwnT00UhFdTHe8nniyLeEmGVsbWbbygYlfo1TtrE=
X-Gm-Gg: AZFdTZdnH1ulNmZ1OSEgfLAvnh+uBSI+tEuO7r2ZJClmxAuTG0NV3S3kthvn4Wu+TTy
 MIpN/F8XbK8IW3mw+P9Ax1AwFs1bR9QpcUZ962bke1q/ecaesmkqNonQkb3g+FdNOv4/Vff8Phg
 qcZtZiPbhC3caQRd1m5iUBiIfv90OjDMJVn728s/haTbL/3N1vcPWTVhRd39/PoFHEYQ98HaB2v
 LDTQYwsyQPe5YpiRvuD9GDY+0jTAGgOjQCmmTEaRtESQ65uAEnsVyPFyJ6ULRWbJYSXfJnPpB7v
 gi5/QWGBx28n399FWBVZ5jHf+sJNA5JKProwd72jk148vMA5tmLBzS7LoZBUi8kDc8UPkRC0Q2v
 519e78BgpgOB9svp8ZM5RShiHTwjpJ8QuV4NZdP5Ri3SkMH8BukHMqz8q1LCz8iFPvTqJZw==
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id
 ada2fe7eead31-7dad8af9edcmr978784137.0.1796304830320; 
 Thu, 03 Dec 2026 05:33:50 -0800 (PST)
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id
 ada2fe7eead31-7dad8af9edcmr978766137.0.1796304829809; 
 Thu, 03 Dec 2026 05:33:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370e77d8sm16924823a12.14.2026.12.03.05.33.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 05:33:48 -0800 (PST)
Message-ID: <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:33:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: don't fall back to a link that can't carry
 the eDP mode
To: Jesse Casco <jesse.casco@gmail.com>, robin.clark@oss.qualcomm.com,
 lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261115000021.78869-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261115000021.78869-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2iOwsSx9ZQk3
 E+vW+zZz+nsvvAJ7T6l7cJoAkHZ1aNC5GEXnHfFa13YVZmwb85edr1bvcfJb0XHUpCKmDJ38s6a
 ouzY+gzoSn8U/EctGMrZXe2Yez0Lkx3qK8gCVVDIXQrQbOjAe5ogcyidJyRB7aM3dGXDHTejwwP
 rEwRq0TwKdPqDMP8JCilHXn+bJXvMJx0tz3FZI6jFMR9b4Y30qpvfZoO4oVBvr6ggA7JfkytK2B
 jDod9mPwhr7lEaXmQGzxcNWilhTXdsE5ipxZNUCutvh8lsZ0xKGT6xrkmNr1KVaTQrZr2BQp+p/
 K2CqLQW5C6BfNXkdnROo2jDcizRc87gvH/FZ5OtlvssoTpGK20nSGdTENRWpRol4b5OXOBeZ/l/
 +rc0N2N8dkaKXA/6MLZEha2nga1QtTSItLj3w6hEcCMlgH1RruCRbWB57gI5CQhKloc7fq96h0g
 NwxfW05zQdLFSFQpqtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXwNlLpymcl1gg
 ZI88b2B67x6LB921ZKPo8Ciyu7oBf1oLTeOXYC88BZ/vThNz65C+LcnZxSH+NR1MFj97JmpVaWa
 xarhyFRJDStVyRDwSNpCHqvNIO2rJcY=
X-Proofpoint-GUID: 96e360_ZHoPWkqG6NUTbDdz-jheVtm0e
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116fbf cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=ZTPtOyypCOfCQTq_:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=Ba4LWRsRVM7Mwsa_cCMA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 96e360_ZHoPWkqG6NUTbDdz-jheVtm0e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053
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

On 11/15/26 1:00 AM, Jesse Casco wrote:
> When channel equalisation fails after clock recovery succeeded,
> msm_dp_ctrl_on_link() halves the lane count and trains again. Nothing
> checks that the reduced link can still carry the current mode.
> 
> On the ASUS Zenbook A16, channel equalisation at 4 lanes x HBR2 fails
> on some DPMS wakes. The 2-lane retry trains but can't carry the mode
> (17.03 Gbps needed, 8.64 Gbps available), so the panel stays dark
> while userspace sees the output as on.
> 
> For eDP, check the reduced link against the mode with the same
> bandwidth check as msm_dp_display_mode_valid(), and retry at the
> previous parameters when it falls short. External DisplayPort keeps
> the existing fallback.
> 
> Tested with 100 DPMS off/on cycles before and after: channel
> equalisation failed on 6-7% of wakes either way. Without this patch
> each failure left the panel dark; with it, each one recovered on the
> first retry at 4 lanes.
> 
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_ctrl.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> index abd3dcd..261645c 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> @@ -1587,6 +1587,16 @@ static int msm_dp_ctrl_link_rate_down_shift(struct msm_dp_ctrl_private *ctrl)
>  	return ret;
>  }
>  
> +static bool msm_dp_ctrl_link_fits_mode(struct msm_dp_ctrl_private *ctrl,
> +				       struct msm_dp_panel *panel,
> +				       unsigned long pixel_rate)
> +{
> +	const struct msm_dp_link_info *params = &ctrl->link->link_params;
> +
> +	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
> +	       (u64)params->num_lanes * params->rate * 8;

I take it the 8 here is a BITS_PER_BYTE?


> +}
> +
>  static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
>  					    struct msm_dp_panel *panel)
>  {
> @@ -2383,6 +2393,9 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  	struct msm_dp_ctrl_private *ctrl;
>  	u32 rate;
>  	int link_train_max_retries = 5;
> +	bool is_edp = panel->connector &&
> +		      panel->connector->connector_type == DRM_MODE_CONNECTOR_eDP;
> +	struct msm_dp_link_info prev_params;
>  	u32 const phy_cts_pixel_clk_khz = 148500;
>  	u8 link_status[DP_LINK_STATUS_SIZE];
>  	unsigned int training_step;
> @@ -2420,6 +2433,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  		return rc;
>  
>  	while (--link_train_max_retries) {
> +		prev_params = ctrl->link->link_params;
>  		training_step = DP_TRAINING_NONE;
>  		rc = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
>  		if (rc == 0) {
> @@ -2472,6 +2486,18 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
>  		}
>  
> +		/*
> +		 * An eDP panel has one fixed mode.

I'm not sure this is precisely right.. Dmitry?

Konrad
