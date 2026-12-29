Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F52606A687
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq6ox3IK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIrT91i+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9755310EF3E;
	Tue, 29 Dec 2026 07:11:18 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDBDF10EF2F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:11:06 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BT3mplb3221641
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:11:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 h6MBcDY0ySVw+dFVvO27wmxyQxB0zdz+j02l0k76c0s=; b=pq6ox3IKXxJMrmeu
 wtuuuuS5vUN2FY/a5Z9wLsUu3KPySpFbL9Z+YDBcsWrvRIVwtKNhW9dogBKxEHm6
 8YoKf3HqWbNVsGiMNFvKW7yzn+fFtCk3ftJFTkFwdWT/al2hw37NjRueitha2sAu
 Fsk1N8a9MpVjjzbQLL3PsiCI4v+gyqiigHPZ80RRP9aGueh6rxGjLFG7nq0jJ/Wr
 rKWHZ8rItaQrUs8f5/bx53Ed+FlGwU5PZFxnQ5tl283Sm3AEWPgiEI97WfvuUxt8
 SntgiVoXyfBYb4oEkHsL0zPPw1/H0jfx3WWFfq0uHMutVtpOhocvqd5ruNR7Mz/M
 +Cg0Bg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn31nk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:11:05 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f586c53ab6so59451315ad.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798528264; x=1799133064;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=h6MBcDY0ySVw+dFVvO27wmxyQxB0zdz+j02l0k76c0s=;
 b=hIrT91i+xust4P+Mr3yJTEuO1S4oMipqwB3/ci3yPCT9PQv+JMPr/cjAkre0idvMva
 k9LMswcDo21+LUJMn8T7dWT/uZy/oLKdA8KO3MbScAjabUhXaNXj1F1UYMGy2izgNgY5
 wBVvg/ac1qJvHkw46xV3hlDVwl3IXkebqb68C1JfvSIRRpLlu8c7gLXOjU/CyW8zq9SD
 EdYCxho1ERMjMhfTQIwkYlkv947n/JujPaUNviLPgxmlg+eo6wMp4TT8QjGnyN9ZG2tf
 bIfE5MpKbKEMrdtuQvHLg1kcVif+kYu4nCqi9ZXTDdrYlk2lZ+8w/D1epNHm/FXt2pC3
 nkpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798528264; x=1799133064;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=h6MBcDY0ySVw+dFVvO27wmxyQxB0zdz+j02l0k76c0s=;
 b=oywA0oFluvnnJECHIez9TygOwnS8zcd/zPUPv0vl/t1AV8AxsVb/LJIxsYmUUzoANb
 U08UO8bkr/IciVxWrey3IJFGzaQXQfsBcroJnRKtMbeOEZ36byB/cG5LOAoTs9+axN9a
 aJIn1fdTiOkHrJXzo1t4NJnCYuBk9B77RWowMSUlReIYEn0iCDwsCxaE607E3tW/frpy
 8kowyOZ2XllcWiox0PS4fipLx2iVVEOb8M27bO6JHDdPdAo/GUSL9i2eaE3Rjnd2Nszj
 6CCa9no5kXC6nfUe9+GXGa2ZO5G284xivMSMnQLp1jYoT6KL+EYoD0OE7kBJv2e0kp3p
 mAwA==
X-Forwarded-Encrypted: i=1;
 AL+hErGlR9Wb5hmWOZwcGAVWsvE47c/IK1l7dwGE47E+xv+lFNj+P1V/Vpf/oimbHS5dhsa31OuS7rHj0qQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGq3b99LQYseIYIZF26f+HXJ2sYB3n6JsuUYj7gJAzkbxdY6ReD
 ifYQ6vfOtSpCbTlkJ1VGP8n8KyWZkY8Qsj2XoZeg+rfSzvKH91eGsiBBgGiOQ4tUwC9SVDa9baY
 ZWTxOk4d5Rqb/4o9CuH3kpuNU6QERmQ69YxLAoXFUFwsocmAJk2AGC7NuLB7mqVVyfSVx12SIqK
 S8IbI=
X-Gm-Gg: AZFdTZe/KjsJXXatDI87HMwNbwq+eakmPFQ2RJZkjwoSwJ81dDzeABNIB5UTgaTbBkB
 YxWYqkAFBE3IhCdSb7B6IoJtUbSslZ/EJqNWm3NsnHPb8qIBfvwCYQYGPqeYykx4UBTfJitda9E
 EvPlOejS+WMUdybWdbV1z3oRfjt7MnzmI2KJ780pGwk5yUP8gEmvWaPg+uoJEsV5IZOT3PrAZSK
 8jx3TuBRIJEocSzBXeyHBUx32MJjPay+CZETYhFZlTQHSR4C5cDdu+/9gomOth7X1Z4Wq1S8Oey
 ARzBYTCaVixGX+FJfbWVimTN1rolKKV/tr9Loc1dtmecrhyKNUVNnAD7wTQonU/gyOVQJcXySBf
 zUIyRYeK06PDKw5YSgq3JuzIdkQH10xOMzzCTW3SQ3sZtdPD53Dxsoc0bG2Zb/J4ucXGC2NZ6as
 djcztwc8y+/ZebP0bXxQ==
X-Received: by 2002:a17:903:1c3:b0:2f0:3647:6224 with SMTP id
 d9443c01a7336-2f7721603bcmr163458315ad.61.1798528264389; 
 Mon, 28 Dec 2026 23:11:04 -0800 (PST)
X-Received: by 2002:a17:903:1c3:b0:2f0:3647:6224 with SMTP id
 d9443c01a7336-2f7721603bcmr163458065ad.61.1798528263848; 
 Mon, 28 Dec 2026 23:11:03 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f840ff1855sm16899105ad.51.2026.12.28.23.10.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 23:11:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <12abd3a7-6730-4407-9951-a7788b7c313b@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:40:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/msm/dpu: program the source split order for split
 planes
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261228-pipe_order-v2-1-c85a42e00663@oss.qualcomm.com>
 <73cfeb5a-b72f-4914-a475-161138898e2f@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <73cfeb5a-b72f-4914-a475-161138898e2f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX3/JWMtAb//ai
 0g+uNbhd9TNo3aM4yMNoV6vprEuwhoVyT9RW9AYlrKRPjIEfj6ukmBCbpg0IRjHHzsMToYHZYbU
 6Cv93m/FXgwz0bhaM9Smo0BHfWXWXjNd9pll0pIIenIgis9Rh3wr2IDt6fIWz+SOKg3J0ehce63
 MhI2PFyIpnG331/Ugp0e/yu9mqbpI+zDFT7enoc1UiFJMyxt/r2lR0axIjOcFd6vgd0W0rsgSru
 Ze4Ph03hHugBykrg3glNSdoX4UVjZZn5Nv82wXZZbSxq0QBB/Dr8UDF98df7f7eAFTeZRAQ/nG6
 tGFmanF+UgPCZmtX6nQquYM34VrRVge83quEmew051LS/VzAJPePMkiDX0NsGywky3UyN/7wKCD
 qwbEXGgDJ1S8XYWVp7C/qUVKu1LpDR0SQTcUYGZ6OMJZZuao2zwRXDACFn074592pDLruNOZr3V
 RoDIhyml82dgWyStztA==
X-Proofpoint-GUID: IFiwc3degvsi9a-9lWmkhOTemQz-9-3U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX20Dg/YZWaSZ7
 rWsisrdI1EfffY1G/tyGQcqWKiCtdcHLhBmA0WmqliReQay74i2uoKmeSxHo94uOxX+iOIcTQ+a
 NZZIXdjGtm6wk0wbne0Jpy8orwuJYjw=
X-Proofpoint-ORIG-GUID: IFiwc3degvsi9a-9lWmkhOTemQz-9-3U
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b335d09 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NYomURSCbr_xSf2cSqAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 29-12-2026 12:36, Jayant Shekhar wrote:
>
> On 28-12-2026 14:44, Mahadevan P wrote:
>> Program SRC_SPLIT_ORDER during mixer setup using the pipe index. Set
>> it for the right source at an odd index and clear it for left and
>> unsplit sources at even indices.
>>
>> Add the SSPP operation for both the DPU 5.0 through 12.x register
>> layout and the DPU 13.x REC0/REC1 banks.
>>
>> Fixes: 8c62a31607f6 ("drm/msm/dpu: allow using two SSPP blocks for a 
>> single plane")
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> ---
>> Changes in v2:
>> - Drop the pre-DPU-5 SSPP priority patch, which has already been 
>> applied.
>> - Use the odd pipe index to identify the right source instead of 
>> comparing destination
>>    rectangles. (Dmitry)
>> - Squash the SSPP operation, mixer programming, and DPU 13.x support 
>> into one fix. (Dmitry)
>> - Link to v1: 
>> https://lore.kernel.org/r/20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com
>> ---
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c        |  6 +++++
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c     | 35 
>> +++++++++++++++++++++++++
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h     | 11 ++++++++
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c | 14 ++++++++++
>>   4 files changed, 66 insertions(+)
>
>
> Reviewed-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
>> index b6ef9746c2fb..3d35b6938d95 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
>> @@ -443,10 +443,13 @@ static void _dpu_crtc_blend_setup_mixer(struct 
>> drm_crtc *crtc,
>>       struct drm_plane_state *state;
>>       struct dpu_crtc_state *cstate = to_dpu_crtc_state(crtc->state);
>>       struct dpu_plane_state *pstate = NULL;
>> +    struct dpu_sw_pipe *pipe;
>>       const struct msm_format *format;
>>       struct dpu_hw_ctl *ctl = mixer->lm_ctl;
>>       u32 lm_idx, stage, i, pipe_idx, head_pipe_in_stage, lms_in_pair;
>>       bool bg_alpha_enable = false;
>> +    bool src_split = test_bit(DPU_MIXER_SOURCESPLIT,
>> +                  &mixer->hw_lm->cap->features);
>>       DECLARE_BITMAP(active_fetch, SSPP_MAX);
>>       DECLARE_BITMAP(active_pipes, SSPP_MAX);
>>   @@ -475,6 +478,9 @@ static void _dpu_crtc_blend_setup_mixer(struct 
>> drm_crtc *crtc,
>>                   pipe_idx = i + head_pipe_in_stage;
>>                   if (!pstate->pipe[pipe_idx].sspp)
>>                       continue;
>> +                pipe = &pstate->pipe[pipe_idx];
>> +                if (src_split && pipe->sspp->ops.setup_src_split_order)
>> + pipe->sspp->ops.setup_src_split_order(pipe, pipe_idx & 1);
>>                   lms_in_pair = min(cstate->num_mixers - (stage * 
>> PIPES_PER_STAGE),
>>                             PIPES_PER_STAGE);
>> set_bit(pstate->pipe[pipe_idx].sspp->idx, active_fetch);
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
>> index b5e50fc1916f..f6ec883f9066 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
>> @@ -84,6 +84,7 @@
>>   #define MDSS_MDP_OP_IGC_EN                 BIT(16)
>>   #define MDSS_MDP_OP_FLIP_UD                BIT(14)
>>   #define MDSS_MDP_OP_FLIP_LR                BIT(13)
>> +#define MDSS_MDP_OP_SRC_SPLIT_ORDER        BIT(4)
>>   #define MDSS_MDP_OP_BWC_EN                 BIT(0)
>>   #define MDSS_MDP_OP_PE_OVERRIDE            BIT(31)
>>   #define MDSS_MDP_OP_BWC_LOSSLESS           (0 << 1)
>> @@ -260,6 +261,38 @@ static void dpu_hw_sspp_setup_format(struct 
>> dpu_sw_pipe *pipe,
>>                    ubwc_ctrl_off, ubwc_error_off);
>>   }
>>   +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
>> +                       u32 op_mode_off, bool right)
>> +{
>> +    u32 opmode;
>> +
>> +    opmode = DPU_REG_READ(&ctx->hw, op_mode_off);
>> +    if (right)
>> +        opmode |= MDSS_MDP_OP_SRC_SPLIT_ORDER;
>> +    else
>> +        opmode &= ~MDSS_MDP_OP_SRC_SPLIT_ORDER;
>> +
>> +    DPU_REG_WRITE(&ctx->hw, op_mode_off, opmode);
>> +}
>> +
>> +static void dpu_hw_sspp_setup_src_split_order(struct dpu_sw_pipe *pipe,
>> +                          bool right)
>> +{
>> +    struct dpu_hw_sspp *ctx = pipe->sspp;
>> +    u32 op_mode_off;
>> +
>> +    if (!ctx)
>> +        return;
>> +
>> +    if (pipe->multirect_index == DPU_SSPP_RECT_SOLO ||
>> +        pipe->multirect_index == DPU_SSPP_RECT_0)
>> +        op_mode_off = SSPP_SRC_OP_MODE;
>> +    else
>> +        op_mode_off = SSPP_SRC_OP_MODE_REC1;
>> +
>> +    dpu_hw_setup_src_split_order_impl(ctx, op_mode_off, right);
>> +}
>> +
>>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const 
>> struct msm_format *fmt,
>>                     u32 flags, struct dpu_hw_sspp *ctx, u32 op_mode_off,
>>                     u32 unpack_pat_off, u32 format_off, u32 
>> ubwc_ctrl_off,
>> @@ -636,6 +669,8 @@ static void _setup_layer_ops(struct dpu_hw_sspp *c,
>>       c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress;
>>       c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill;
>>       c->ops.setup_pe = dpu_hw_sspp_setup_pe_config;
>> +    if (mdss_rev->core_major_ver >= 5)
>> +        c->ops.setup_src_split_order = 
>> dpu_hw_sspp_setup_src_split_order;
>>         if (test_bit(DPU_SSPP_QOS, &features)) {
>>           c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut;
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
>> index 69d68cc916b2..9b9ea2e00a00 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
>> @@ -236,6 +236,14 @@ struct dpu_hw_sspp_ops {
>>         void (*setup_multirect)(struct dpu_sw_pipe *pipe);
>>   +    /**
>> +     * @setup_src_split_order: program the position of the pipe within
>> +     *                         a source split pair
>> +     * @pipe: Pointer to pipe context
>> +     * @right: true if the pipe fetches the right half of the pair
>> +     */
>> +    void (*setup_src_split_order)(struct dpu_sw_pipe *pipe, bool 
>> right);
>> +
>>       /**
>>        * @setup_sharpening: setup sharpening
>>        * @ctx: Pointer to pipe context
>> @@ -349,6 +357,9 @@ void dpu_hw_setup_multirect_impl(struct 
>> dpu_sw_pipe *pipe,
>>                    struct dpu_hw_sspp *ctx,
>>                    u32 op_mode_off);
>>   +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
>> +                       u32 op_mode_off, bool right);
>> +
>>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const 
>> struct msm_format *fmt,
>>                     u32 flags, struct dpu_hw_sspp *ctx,
>>                     u32 op_mode_off, u32 unpack_pat_off, u32 format_off,
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
>> index f8f96ad971d7..bdf1201d8134 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
>> @@ -149,6 +149,19 @@ static void dpu_hw_sspp_setup_format_v13(struct 
>> dpu_sw_pipe *pipe,
>>                    unpack_pat_off, format_off, ubwc_ctrl_off, 
>> ubwc_err_off);
>>   }
>>   +static void dpu_hw_sspp_setup_src_split_order_v13(struct 
>> dpu_sw_pipe *pipe,
>> +                          bool right)
>> +{
>> +    struct dpu_hw_sspp *ctx = pipe->sspp;
>> +    u32 offset;
>> +
>> +    if (!ctx)
>> +        return;
>> +
>> +    offset = dpu_hw_sspp_calculate_rect_off(pipe->multirect_index, 
>> ctx);
>> +    dpu_hw_setup_src_split_order_impl(ctx, offset + 
>> SSPP_REC_SRC_OP_MODE, right);
>> +}
>> +
>>   static void dpu_hw_sspp_setup_pe_config_v13(struct dpu_hw_sspp *ctx,
>>                           struct dpu_hw_pixel_ext *pe_ext)
>>   {
>> @@ -299,6 +312,7 @@ void dpu_hw_sspp_init_v13(struct dpu_hw_sspp *c,
>>       c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress_v13;
>>       c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill_v13;
>>       c->ops.setup_pe = dpu_hw_sspp_setup_pe_config_v13;
>> +    c->ops.setup_src_split_order = 
>> dpu_hw_sspp_setup_src_split_order_v13;
>>         if (test_bit(DPU_SSPP_QOS, &features)) {
>>           c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut_v13;
>>
>> ---
>> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
>> change-id: 20261009-pipe_order-87a83717ac4c
>>
>> Best regards,
