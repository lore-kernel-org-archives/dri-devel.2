Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AAC606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TgBPi7vN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BTFT8fvA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5679B10F596;
	Mon, 21 Dec 2026 12:05:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 509A710F596
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:05:41 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUovC2924180
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kNOhIKqi1Kpt68hIrYfmdFaKIrwaVaHZUw8T5+F3r5o=; b=TgBPi7vN1P3+4i3T
 u+OQmUiK7oXIoKCGL+r0HstuPRiEWkCEHcv4s1U8nUBaSo8wvNIPAMB9U4gBFPld
 nRJJSDpwVA0HX7Likq1uLPdgjXmL3X9TasqTZg/Y03IhYLdysdyzwUGFicQ/WBj2
 RDHb39WiXrLWYgttAieXba0VyfNI6LWWa1ZaFAcv3mQHSeE7CJ7AR7U8g7btX/lv
 2wC7PvV9Mee2Hzm4v98r+XWpca8jZ7PquxXBgjekjxtaBLgx/Bwb5DtvHxjhpNBg
 aOyLoH/JaIyvD4EfaQGanNnyDoXYxhfctmDZUA8w/lCFdeh3IuLte0Oogyx/3dUd
 eEg73g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3js3bu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:05:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8f250928625so1200515b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797854740; x=1798459540;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kNOhIKqi1Kpt68hIrYfmdFaKIrwaVaHZUw8T5+F3r5o=;
 b=BTFT8fvA2yJx7Qr5qXJIWgrKQUMGJrNH0pvbREfNvw8F1mGZ1zn5Mw5OYdep1cg1yF
 90CbDP9tXvMIR5BDqPyJsvKHil1kTTH4yGoG4j3EGxKKlm+HbZ1/JFzbzkRv/lZLktaO
 dd3x+vsfFMULy5WJjCc1x2q9iU1TnA6i8+w85wI84BqsZSw5TcvC60C7td3kqFUb+bMd
 OodqM/SphdsdJTHWrJjUr/hmxl41D4F4Lw4qwZgGd16Eqy9HGGOOGNZKHGpUd1IeRTPw
 0xYXYZSU7hOM3i3wImenBeykrxBUG+PkC54pSczDlWyWP/1fV6819wIeY6d+urjnQIy9
 f4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854740; x=1798459540;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kNOhIKqi1Kpt68hIrYfmdFaKIrwaVaHZUw8T5+F3r5o=;
 b=KoY36X0rXe1+J2K2jHjKfC/hwqnyRYEudlMORDSlJj8tnQjsxi5fa7bfoBCmwbHEAk
 SJFPRr11zsF/Yv00GFa913lUnBKj70dORx9JMSpffKgugec9RPwYy8gqOD6/GBapVkAN
 rl/hNPASOglL4KFgWHYa7/L1TSLvK2inBteprjnEifZoSmo6e3oayoyTclb97RlfJvfr
 ZVs6gxHjQqayBnZ/KWvfWwANEni4qNLs6ymI6v0L+sg/6qU2ORb6kPbpd9/lkcQNM+8N
 jMbMl6SGHCxHmg2Z92M+JjbGLY0vUFi4m0pjt0C9OF65A0oAzGLrSuJmHWkBTmpLFGrX
 NSaA==
X-Forwarded-Encrypted: i=1;
 AL+hErF3yXM5hbZBpWcjArFVfMyJ1yNeoIHXA7l50+1FSS1U8BMMe/09yEXxksYC++f0aoWHXY+dl5EQ0HQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF3x/I4ydSCC2uzNU5gYdICRiIP+8K/0Q7johP8af+0XKIrD1/1
 62Nq3XKCwzGDMJSDKBj/744Hn7L7WkLd972/VJrOYZyLlAvrUHZqy+ToRlaZS6k18Z5jn8k4ABS
 7Eb3+84yn9c9ikWiN4hsKAdgr81ibhj3PHmeA4MQhmF62ewwkSqKSAU+jlwIjZ5r4m6NvprU=
X-Gm-Gg: AZFdTZdi83O7v4L/yS6rFmlmXNYQ4/oCXBsTi7rkpWhVJcILXNzhqnu+prtr6EQj8EK
 Ayw5w6r9ql6QkfB8Ed8Bt6p2lIA0fcO3tfqFjwIwomMWdrOO1eZCdZTLwS0k04rWucfwMeMGSpT
 PnjYNnMsT8vmzISjrsi6HM8tiSsw3vWrigGx+De3rcT+3YnpSq6hCLseNv4LFJKiWRC3HLCmznU
 clWz0whBl0dvqS849F2luFf2MYECQGV9+BGHduIlamRxPNGyKC+Vq3rRH5w4F5tDV4WPcBZ0aMV
 KS5kYAxnS3PTc8sNEpOsP27B2up74NCnU9pPvhc36jPAZGJ9eLit5AhUH+Bh83TJY63NQrBgOhD
 NN3ORv/HYr3zCh/FDlpXbllWZQGm+x4/mMEa1gdzdGXqK/YGbKMWhKDljKWFNRbeY+BqzqskaWd
 RTi5zqWYMvf8uTvzp0Gg==
X-Received: by 2002:a05:6a00:4193:b0:8e0:9b97:67d2 with SMTP id
 d2e1a72fcca58-8f2460e33e7mr5691655b3a.50.1797854740013; 
 Mon, 21 Dec 2026 04:05:40 -0800 (PST)
X-Received: by 2002:a05:6a00:4193:b0:8e0:9b97:67d2 with SMTP id
 d2e1a72fcca58-8f2460e33e7mr5691621b3a.50.1797854739525; 
 Mon, 21 Dec 2026 04:05:39 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246098690sm5429605b3a.2.2026.12.21.04.05.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 04:05:39 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:35:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/6] drm/msm/dpu: rework layer mixer allocation and
 mode limits
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: R03SDTY0x14_JTsAsx2iqXLWqWvcGEvb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXwYPB3XDKcphO
 w2Qt4Y//GHOA8egQF/DAs1/mW1ARc5SWdb3SsM834aFPCFVIhFvcSyA+agmHnaxXJU1N+gU3lUB
 PZvTBpXFNIspWVW6vuaO5nLpOLxYCaM=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b291614 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tZXA9R64PLuooBCueccA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: R03SDTY0x14_JTsAsx2iqXLWqWvcGEvb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX/0BZpFkXKtnV
 QgXLAuTsBaNRwsx+vrSw3BYgillySxLHBlbkQ4bjWbQ26KDLfgg8xhyK0HjxIru1WLVged2SB/o
 9gnxB6WKiwGAUuaGHxOA2taRVAutb0aQRk5qhgtaqDW29T7kL8QO4VJNwewWSqRZNurhMEKkcvW
 pU1eJ0m05WOztg6EcfAjVzIi9de4HDLLE7ef/MXeXOnSMmarJgXaGXE1u0G4ixTKrxZL49HbHhH
 B6vFcj/nooUGKyJDmQFVqYuwkZN5UN0Qg8f5A7NViCHknLK0fqGSZFLl6q26QWzpEp62vCPuQzQ
 N9kyZ4kYbnn2Ra7V5yAQgTzh9RC8d6YmkQc+ryD6g979Bxnu/lepMyT4KxaDZ7dUe+emPGuJPRf
 QTGO/NlklmcnP9Is+gkFhpAevi6IqKX8n0fd6A+yCcmPTM3oay6Ug0XRtT2PNnWYfGZM8ZQM7dE
 tPxjKfA+TdSmziDgDpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11-10-2026 01:22, Mahadevan P wrote:
> On 10/8/2026 10:53 PM, Mahadevan P wrote:
>
>> Currently, the DPU driver bases LM reservation off of the maximum
>> supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
>> However, these limits are not hardware limits meaning that a single LM
>> can support higher resolutions.
>>
>> Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
>> limits.
>>
>> This revision also adds clock-based mixer selection and a source-pipe
>> width guard for mixers without source split.
> Hi Dmitry,
>
> I missed the ongoing quad-pipe changes 
> (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t) 
> when preparing this v4.
> I’ll rework my changes on top of your series, check the topology 
> interactions, and resend an updated version.
>
> Thanks, Mahadevan
>>

Hi Mahadevan, Dmitry,

I think the LM refactor series should go in first, since it removes 
max_mixer_width.
  The quad-pipe series currently uses max_mixer_width to calculate 
num_mixers and num_dsc. That logic should be updated on top of the LM 
refactor series, with the topology interactions checked.

Thanks, Jayant


>> Assisted-by: LLM
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - Rebased on msm-next, resolving conflicts.
>> - Added clock-based mixer selection and reused the helper in mode
>>    validation.
>> - Added a source-pipe width guard for mixers without source split.
>> - Extended the catalog cleanup to newer platforms.
>> - Link to v3: 
>> https://lore.kernel.org/r/20260112-max-mixer-width-v3-0-f98063ea21f5@oss.qualcomm.com
>>
>> Changes in v3:
>> - Rebased on msm-next, fixing conflicts
>> - Updated commit messages to describe the actual issue.
>> - Link to v2: 
>> https://lore.kernel.org/r/20260103-max-mixer-width-v2-0-ef5d3d246709@oss.qualcomm.com
>>
>> Changes in v2:
>> - Dropped PP and DSC encoder width drop the catalog, they are now
>>    determined in the code by using the DPU programming
>> - Corrected DSC encoder width for DPUs < 8.x (2048 vs 2560)
>> - Link to v1: 
>> https://lore.kernel.org/r/20250514-max-mixer-width-v1-0-c8ba0d9bb858@oss.qualcomm.com
>>
>> ---
>> Jessica Zhang (3):
>>        drm/msm/dpu: check mode against PINGPONG or DSC max width
>>        drm/msm/dpu: filter writeback modes using writeback maxlinewidth
>>        drm/msm/dpu: remove max_mixer_width from catalog
>>
>> Mahadevan P (3):
>>        drm/msm/dpu: split modes a single layer mixer cannot clock
>>        drm/msm/dpu: do not assume a merged datapath when validating 
>> mode clock
>>        drm/msm/dpu: limit the mode width to a pipe if the LM has no 
>> source split
>>
>>   .../drm/msm/disp/dpu1/catalog/dpu_10_0_sm8650.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_10_2_milos.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h    |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_13_0_kaanapali.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_14_msm8937.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_15_msm8917.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_16_msm8953.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_1_7_msm8996.h    |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_3_0_msm8998.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_2_sdm660.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_3_sdm630.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_4_0_sdm845.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_0_sm8150.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_5_1_sc8180x.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_2_sm7150.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_3_sm6150.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_4_sm6125.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_0_sm8250.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_2_sc7180.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_3_sm6115.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_4_sm6350.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_6_5_qcm2290.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_9_sm6375.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_0_sm8350.h |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_2_sc7280.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_8_0_sc8280xp.h   |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_8_1_sm8450.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_8_4_sa8775p.h    |  1 -
>>   .../gpu/drm/msm/disp/dpu1/catalog/dpu_9_0_sm8550.h |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_9_1_sar2130p.h   |  1 -
>>   .../drm/msm/disp/dpu1/catalog/dpu_9_2_x1e80100.h   |  1 -
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           | 82 
>> +++++++++++++++++++---
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |  9 ++-
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |  9 +--
>>   36 files changed, 79 insertions(+), 54 deletions(-)
>> ---
>> base-commit: aac26bee2287c88af5be5a5ff96d783b19a28790
>> change-id: 20261008-lm_fixes_final-9b9a8d0d9835
>>
>> Best regards,
