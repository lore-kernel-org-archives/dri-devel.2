Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D97606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HDpZRMUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTZ05D/D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7E0510E2FD;
	Thu, 31 Dec 2026 16:34:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 709E810E2FD
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:34:13 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BVG1qcS1610045
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:34:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=JBFMtiy8YbmQjo8Zm4DLv6oz
 FMLQAhuTQZFNFdKjeX4=; b=HDpZRMUf0M5hJdhi2syu6mc1v8zt1FQqrQROnou/
 0U8VFHu0HUTm4wYPOmSyVFLR7FpbBeMURYgCn8zIFhAMBS2pmik0Ro6EbNI0E6sU
 XzCMEWFVnaHUG0aNj3/c6u4006unUKA5pwtMfaWMbE0UWuzj9A5Il6xpk5UtGm2s
 E5rf5mubgDmzp2lcpgjkitqnC3gR69B7h/KqNs94S5hXi0GErCJC3bzShz5WSdq/
 sSxcny3qq3BSC9k4F5CP0/ED0SuNEXhZ4L2XV7AzTAAvqn9hkccClyIkeMRBvj55
 ITpQjBSRcnYiXzYbSCqOIr0pKUAqhq7p9MRB3Bo3jD6xOw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf0m53-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:34:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9541f7a9888so1072312585a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798734851; x=1799339651;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
 b=cTZ05D/DckeTavtD+JdPMtZlddIgJOVzywNc5VnoiYx3rQzTIfkOwGXb6oEII6Neoh
 q2wNcdI8rMs5zLRy5ZpZP+n5zjRpLFKvei1z1rEZBP33dsb/zVYK6BLGupGvPvkA7Izg
 bGR/NofqDJ5+/A4dtfh5A0aJhu07kNZbwNRne1iZUh9toSMGHjhJP8Mng24hhmmhEmFP
 U/Rkx/fJCoL9XYvK05v+UhcvNjD5tb63LceLWl7DovAwsXXt7l2hWKj/YjQx/xJrZRnN
 7jLlDS8f/lAFU6hoyo+SjcOEi9NqbB28R+EW9Vi+XHNmhL0lcUoitY1RrQWvbWMOMT/T
 ZTiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798734851; x=1799339651;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
 b=JgMWCvTkl9bKAuilm9eqp9HKIiuxHpD56HppoS3xcSFBtK+ESKB7RUqchRjxuyef5F
 KX4XMbw+AeuP0M7I3JeTh8ypehmuC+v1sjuH/9/lk9ZD2I5r6Y+2dSRk+0mMY0NLEZch
 nTHyhGXBAAq4wVmMyRUQZHCxWs8/w6wQV2B9jLCMtLm9aemJ4e5AOGNUPgAmdoVpI8Is
 FlD4KSI0u6ckxpebmAs8ZeylGyYWWC8OlnzS37Wnnyeu4+gswCE4hbXBzvpa7Eq789s9
 C7uC117BapmsegiT7hqXeFzMrGzR3BVodnbM2BSZmjDnirYWuFdaNwEPrIaWvwSoErDY
 8+Jw==
X-Forwarded-Encrypted: i=1;
 AL+hErHvswaIGLGMI6V3VS2LYuJ0AEs/lJmeG1xkKjy7CXEk6LI/usWvh2Q6RKth50C3ximiXEk7xVS7ejw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFgdwsqe9WFWqfbQM6GLc3+yvGRYxCo9p1FUQo/deuIwUEkJWn0
 fEVh7WYmpGBaw0u+xo9zMerxssKSpmHLCSZcahKOdtHFKvpZitMUI/GKAvulYI+pH955U0/xdXg
 GyVOBPL5efGXGRI2GkizF2mnqG0pMkJ7nwJYM0Bx1EQHGQf2iBK4UFDMj+j6XJ08YAqRCAIY=
X-Gm-Gg: AZFdTZfNVUADhtmknps7qMM32S1lzjENOcXTa9vptC5LCSLW8GW/izND5AR344RAIPf
 0gOjU+rcZd13No3RgUiMmSzg61txBhYefRN61wg8cAtjCGMXfk7S2Ueg6BFjn9FNN9SMCp5ZRS1
 EmpQZhYNLHxMz5pKUNvutmy6OxwmyFmkYLCcww7yYFzUThzdHyQ+8Zjh/GEdzKzwHLiWXVL9HKG
 4YC5nbBltgiHFK3c0qIbfFcwXHO5wPXGW3S5hmribA6WGWSwNB1529k9d6IcyWknY+h/Qkf9Gxa
 aS4jF5wuXmzYp17Iso4adTZ3zxKzUiFr42Y02Ymn3VHL/ExJITbrQgscdnFbMzY7UtrXI081i7e
 P/F80HzG54uYO4SxD2LfsN9HJ/oNafd4KppAqG7bJufIPqFMS79eioUjdiUdIUURiSJVqrpjW8I
 bpRvpsgwQvOsqLY0ztVLhNAFOFXNGfFORZhxMZgkuHRPwspaH7EFB/Sfx0E5CmzxGkEHrwvPH4
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id
 af79cd13be357-9562e0f21famr5744716385a.58.1798734851402; 
 Thu, 31 Dec 2026 08:34:11 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id
 af79cd13be357-9562e0f21famr5744712385a.58.1798734850941; 
 Thu, 31 Dec 2026 08:34:10 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5d1efaf93sm3937984e87.61.2026.12.31.08.34.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 08:34:09 -0800 (PST)
Date: Thu, 31 Dec 2026 18:34:08 +0200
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
Subject: Re: [PATCH 3/8] drm/msm/dpu: support mapping framebuffer to 2
 physical WB
Message-ID: <hnydm3flunqrcx53f4uspxjwavin7g4rirm7jlrhbs4tinwzxg@f3um4okvky5i>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-3-a6a88d928aa4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112-cwb-upstream-v1-3-a6a88d928aa4@linaro.org>
X-Proofpoint-ORIG-GUID: RBeeaoujyiRoWJ3TPc5qQ_PjVmgoBOzp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2NSBTYWx0ZWRfX7uuDxx8HPAp7
 bZpKtk5UP1dGjIBjxCSZkcYI6/OHVqI2LsfaNqHghB3+8259BcBNupgrXIzgwvnFZJZHnQNDZ9B
 6YdhjILM9eaQzZbVc1tuX01k1MJlkAFEWyq5nITHYNZDSuLY/nJFiPxlQ3yjXC3DhLAo2a+Ppvq
 YdUVpvY6a23LNbP1E5XxYGWllUhWAy35+cRlfFaxhA3XDWWRK8GpdNw/rDFvJM5vW6Ivct08sUR
 V0W+OR9yeIPbYvizu7dUGBbywuyPeNGzqG95zo0U/cG/5jL511U/c5lniIARrc+XVCNpHGBaOJ3
 cZAmTN85ad63l0yZXSfloe7sAYKbbJWvo2w5VvzigwXbVa/vnS4BGjrRDFIALD8uVOaKO5s5MJk
 984xmKd1FlyTUEq7qkV6AH5ZVmh0ioBCyS6ggxQqo48cWu4utGFkYmKSO0VUi4LnM4xd3C8LRHZ
 leaLiHAH/NDMVJltkpQ==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b368404 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=9BFp1FM76i3VqIGqsSoA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: RBeeaoujyiRoWJ3TPc5qQ_PjVmgoBOzp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2NSBTYWx0ZWRfX01WfLgYe/85x
 QTg72+dCmN+XL5kf73tYO4S3tAIbeDr1dVsfIIrlhDlUyLWAfs26mHbncux+vAJB1/bXEm0UzzL
 D3sEftJdwdo3FeUPT2Qg9HdUBD/hWFo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310065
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

On Thu, Nov 12, 2026 at 03:52:04PM +0800, Jun Nie wrote:
> Only single WB interface is supported in writeback use case currently.
> Dual WB interfaces are required in quad-pipe topology. Map framebuffer
> to 2 physical WBs in low level, with master physical encoder to handle
> high level communication.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  .../gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c    | 29 ++++++++++++++++++----
>  1 file changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> index 22433bfbea1e..7d3528907670 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> @@ -188,9 +188,18 @@ static void dpu_encoder_phys_wb_setup_fb(struct dpu_encoder_phys *phys_enc,
>  		cdp_usage = DPU_PERF_CDP_USAGE_NRT;
>  
>  	wb_cfg->intf_mode = phys_enc->intf_mode;
> -	wb_cfg->roi.x1 = 0;
> -	wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay;
> +
> +	if (phys_enc->split_role == ENC_ROLE_SLAVE)
> +		wb_cfg->roi.x1 = phys_enc->cached_mode.hdisplay / 2;
> +	else
> +		wb_cfg->roi.x1 = 0;
>  	wb_cfg->roi.y1 = 0;
> +
> +	if (phys_enc->split_role == ENC_ROLE_MASTER)
> +		wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay / 2;
> +	else
> +		wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay;
> +

Merge these two ifs into a single one (covering all three cases).

>  	wb_cfg->roi.y2 = phys_enc->cached_mode.vdisplay;
>  
>  	if (hw_wb->ops.setup_roi)
> @@ -206,6 +215,9 @@ static void dpu_encoder_phys_wb_setup_fb(struct dpu_encoder_phys *phys_enc,
>  				     perf->cdp_cfg[cdp_usage].wr_enable);
>  	}
>  
> +	if (phys_enc->split_role == ENC_ROLE_SLAVE)
> +		wb_cfg->dest.plane_addr[0] +=
> +			phys_enc->cached_mode.hdisplay * format->bpp / 2;

+= pitch / 2?

>  	if (hw_wb->ops.setup_outaddress)
>  		hw_wb->ops.setup_outaddress(hw_wb, wb_cfg);
>  }
> @@ -369,7 +381,12 @@ static void dpu_encoder_phys_wb_done_irq(void *arg)
>  	atomic_add_unless(&phys_enc->pending_kickoff_cnt, -1, 0);
>  	spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
>  
> -	if (wb_enc->wb_conn)
> +	/*
> +	 * For writeback with dual HW WB, only master WB is needed to handle
> +	 * high level task.
> +	 */

What if the master has finished writing, but the slave is still writing?

> +	if (wb_enc->wb_conn &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_signal_completion(wb_enc->wb_conn, 0);
>  
>  	/* Signal any waiting atomic commit thread */
> @@ -430,7 +447,8 @@ static void _dpu_encoder_phys_wb_handle_wbdone_timeout(
>  	/* request a ctl reset before the next kickoff */
>  	phys_enc->enable_state = DPU_ENC_ERR_NEEDS_HW_RESET;
>  
> -	if (wb_enc->wb_conn)
> +	if (wb_enc->wb_conn &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_signal_completion(wb_enc->wb_conn, 0);
>  
>  	dpu_encoder_frame_done_callback(phys_enc->parent, phys_enc, frame_event);
> @@ -484,7 +502,8 @@ static void dpu_encoder_phys_wb_prepare_for_kickoff(
>  	drm_conn = &wb_enc->wb_conn->base;
>  	state = drm_conn->state;
>  
> -	if (wb_enc->wb_conn && wb_enc->wb_job)
> +	if (wb_enc->wb_conn && wb_enc->wb_job &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_queue_job(wb_enc->wb_conn, state);
>  
>  	dpu_encoder_phys_wb_setup(phys_enc);
> 
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
