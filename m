Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A14606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ib/Jtz02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AKu7Nhyc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1D2A10E376;
	Sun,  6 Dec 2026 10:08:35 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5500A10E23C
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:08:24 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B66aaBm2202112
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:08:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=; b=Ib/Jtz02Z47NOQqd
 +k8JeqJ12j6Fgs2/qReZ4Lh68ALgpdtkZCK+8crmPP+NZw6Lz0zgG+5zYSscAP5J
 ZVrxEMKffwwYGHXP+hwAqvdx1njXr7mnw0ZSzvE2hA4+nacz0dGygfeYW979wAZY
 p8Mvgn9V5nFwAKySM06GZtlqlqCTgdqQKBA/ScdqQ2fCSC2jmp3JoSagE8YMsZu2
 rPR4cEUgeFVwsITp8I2m0QD4uteYdIi3R4zaJcDiBKS/+HggKeDav8DVi7nYzjL0
 WDxlbx9RoWaHPpTQnHBoOmDZ3WKbJCZshGw18YXNKIJmbhFFevQGhlJjb1VR0fye
 igdAtQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshk84t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:08:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f26dd2165so651791685a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796551703; x=1797156503;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
 b=AKu7NhycjvkJ4PzwNkNkYKhhs0VBuZ38hlDjT2vkH8I9K3hp6BzIdwBZHl5RoMwOVQ
 ekO7egExJk0lyS78p/7T7JpCSNudo//3sHKY35VKJ7UCtaos4GobkvxBA+vTw5fJnnmI
 gM+xxSLtcghtcF51Liz4o0F9B32+bEgyExPhs1+quFKbHuhcUzqvzUj9B8gBXT+yh8ro
 qEUre/smbur4KHRRtgmmXpOU0cAysrvv5QqEEgGtEC1UY+ruseLqmDF3lkM2L1nzqZxH
 zH0vWxyAY33rx/PWWsI4lYlKZY++gyYkBvEVxMgEeOe9C9NncTItN+E5JZfT8k/90X1q
 4toQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796551703; x=1797156503;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
 b=YaWmFx5MtBDyL6UEqgUZciQ0RvJzBsJKbHvP6QkwZAVeKUO+O7R/cyw4mBn/mNNouB
 dd4fGSgiB76zqiLHofoIvPI6d2SrA965A0mBnUPsdo1STFtElOjVTTbztt3bl19C+5V9
 LxOYA7kCLR5X/fZjmyRNZww2jT/OuUcN6YCF7Yf430xZ7y+P6i+dyeahkth9WMcDlk//
 RGHp1QNEdiGleJOtDRKO7HzdPZUO2lfnoawz0POlZ2JJNmd/guxFzRpfgrfOU//1SV1R
 DBB4nMQbRwKyGbVjlIbcUOLUGrCqJSisVmKIDDbqMi/ThQeH/ror358Q0iMS+Th/T1t+
 gk9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEcXy4/iQb8vh/XWg98X7rSYEYNFL5wavcomnCCsXqMx32IpAiylGAtI9VfkB0mqq4znBUXX3skufs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8UmWAVYas0BOlNT1fwsFGrMK56PvS2cN4awxMTJUz7i2c3OKRi
 aQNFCIDi8evS6xu12qKWuJD2VTlOolmXcaOwgXfAQwpIrzACx2s9YTBg67GVLgstrBRMQBOEsOC
 IooKyo/qW4r8oYRKVSQMMnsbcnxCtENSkW8JJNBm+avZdS3hNxdZHgNQmbcr6x57e+3H/ODw=
X-Gm-Gg: AZFdTZeWJJVcVE/Q4hM/T964SuwpICEJZ1VlReAbwCtbD8VHxm8VmBRmTW8268HM9J1
 Bdv3x8E+3Kk70fWgrAdaCumVssb6H8yrLvp+k2f/V+LlqOWH8ARSR8xhmF8SEJPW+Lol4jzBNz+
 LRtLrfcjW0TuzsasSaA47YWzElZAM47j4hIRl41vGap0gt4tjW8G1Tk8zYYCNK5MJXKUXINnFd+
 Lwkc9Y6qASmjRh0v02691i430X5JECGAXDUGSKkxZfwYkIck5XxC9DzC2hBfL9gUaoD4RPP+by1
 jkpeAWm+NJYT/SS26qkVM86lfcu8T4Ge3AsKEp0qKBiX6iApEPMURIawXs4HrIMXnjI/yqwns1o
 xn/W0NGLKPaHnLDWUS9rA0ZivubyYJHLxMa53ZhdSSUhBM8aEO+njCWEgLU6mJPSyIAfhorObUp
 gsbHMkVw4D6h7qMwuOEpe+TsslOtE6ddQoxU+j4SybIa9aWfrlKGH1uZguKIFC
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id
 af79cd13be357-94a82de8753mr1113427985a.47.1796551702504; 
 Sun, 06 Dec 2026 02:08:22 -0800 (PST)
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id
 af79cd13be357-94a82de8753mr1113423885a.47.1796551701825; 
 Sun, 06 Dec 2026 02:08:21 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b01f9bb0c9sm6808771fa.24.2026.12.06.02.08.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:08:19 -0800 (PST)
Date: Sun, 6 Dec 2026 12:08:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
Message-ID: <sm7gng6nt32eyhpq3ocbbwdlbjajxeik3lsdpmhhxzolauhizm@xetm7i5jmcp4>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX/MWtiuYf/h9e
 YDU0BiUjs4dOZAzlvaZdvFUAjLVN7jLLn049qe90nyTt1CvK2UCykQVbuAc7cenHowGAd8qsscW
 y2/3vVhX6v477mJn1bibfYdNEQFR4bY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXyQ9SPIv3o9tQ
 FNl3cdKQc2Jzsc+jaGWHFm61c6gUDI0LrvugMB3+g0aYsy26EyCMj+msL7xjKH8NB4uUQ6BEPV3
 GqF+ClE0eMgmwKXj+vvLDWJNpzpJ/6S4JcjtouAN/H6hz8ZL7hpnsf2QKiAHyZd4FBbg7f+qqXj
 0gCyy7uI2J+nlSuPEKNX2om9PxHooXIQKA6za7Pcq65ysWIpdetoMcdWKrEDirGbTcLo1CfJ7c9
 uSMtetxYdvBS9CpxweCb3ky2J48RGL3cM56Ey1VNTla4PkR6Kd0NJp98HM9IVlNC/I7irYl6PnB
 ZUhxpWWApQAA/UqKSQcgypp8h1WRLMDPXK7GsorbPisO4E0Cw3FsWHUko4aRL4JqTbJINa0Z0Mv
 pVBWvrYmVTAD8Ke19WDucC3CB/1QhVM34NclPz2B/VOCwOj/zR/hDXlZKsEHbtg4dTiIt6S4FVQ
 nG1WMVQNkKIyYyQcf4g==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b153417 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=axwNCnHJ3kynPT85DcUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: IuX6mAiXdvGMdOisXtQEDUocFBKf9_ee
X-Proofpoint-GUID: IuX6mAiXdvGMdOisXtQEDUocFBKf9_ee
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:06:15PM +0530, Nabige Aala wrote:
> Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
> on all MDP_INTFn_INTR entries being sequential — MDP_INTFn_INTR() macro
> computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
> Appending INTF_9 and INTF_10 after the tear entries would break this
> assumption, causing DSI tear interrupts on existing platforms to map to
> wrong interrupt registers.
> 
> Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before

The commit message is inaccurate, there is nothing to fix because
INTF_9/_10 were not defined. Please write a correct commit message.

> MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
> block intact. Add the corresponding register entries to
> dpu_intr_set_7xxx and dpu_intr_set_13xx.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> index 142358a105c5..7b8a04f8d209 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> @@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
>  	MDP_INTF6_INTR,
>  	MDP_INTF7_INTR,
>  	MDP_INTF8_INTR,
> +	MDP_INTF9_INTR,
> +	MDP_INTF10_INTR,
>  	MDP_INTF1_TEAR_INTR,
>  	MDP_INTF2_TEAR_INTR,
>  	MDP_AD4_0_INTR,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> index 0e65bf5ddc4a..7eccb4d2c65e 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> @@ -226,6 +226,8 @@ enum dpu_intf {
>  	INTF_6,
>  	INTF_7,
>  	INTF_8,
> +	INTF_9,
> +	INTF_10,
>  	INTF_MAX
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
