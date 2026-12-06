Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24793606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9uS2Fo3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSyEbtHU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55D1B10E860;
	Sun,  6 Dec 2026 10:30:41 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1516A10E860
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:30:30 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AKuwV3989325
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:30:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=rpxxXTMawyuY828e2L5/Sx5T
 HGcu4XuPmyg28YLUviM=; b=C9uS2Fo3Gs1mppA7ElM8kdG51T1BRbRIxaGtRLeY
 2TLoOPlYzHT0phN0mbP8XfT9fEf8mn3/dKptiIKyez2JrJ14qlAjv9mXFhGS4TM+
 1HpSO+XRa9V8GeNSeJJEYa/8yISRLvnKwDpKw+shaZOG4mWW8XHyLvhcblsgMe+Z
 5T0NDdAOmvjhrZrf2gzuhnFhefRjkTDawXN9onAZezlAAh/vn4Q2aOLUhNjmXkSW
 +7tHPJ4+nCNG3NExsVGSUESeUg85UG0gMiwNvCq1Go/CCnCsXTn+JXd0TpabU4H/
 icgUnxK+TJR328oTa5Ankf1ZulESVLtg29M6FYIFP0U+uQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj397x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:30:29 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55dbf67a45dso27445221cf.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796553028; x=1797157828;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
 b=iSyEbtHURRhQkzpCpv67hmyxuJ3M7T3VjQXVUIaKyS0FscqJeNasRr7sCjHtM54s2R
 Rx+YFeLpnOyF6tSpPl7Ie1GqDadI7EFyisSs1z79adRZnQPVS1Rq21Y5LrC196IP1T7/
 7HDLk5c8gGldwLsgB34X0YuECCzJ3nXluCvXiX8fHj7w7dG/pHmB5T9X7MHFxLp7vHl5
 ErW1n7WY8qi7MlJ4c5odXnT34rE/VjrlXr1lAjXvw1Rf/7+zSwCybqyfK29dRCPSa+v3
 mAQtv5EFyk8z2ltMnwl1BvP7+zSNT6sHomugMx/SuyyOvpraEUcwY/dMPIxXEh2syvyV
 E8sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796553028; x=1797157828;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
 b=xKFFhzTEXkiMtyvVu3IcOM8seccsw6vVSk5XLMpBNC4IWIFbC2iDKHBP56+Cpu6yc4
 w2JEb6Gm3GqDW3f8yTKILZm8tPismUOwn2r575/keh4cT25gKXMiYhMLKcowGHXhylFS
 0hH7gds+cd22+34EcUPda+XZp9nBV1KDyfsSr+5mXgmhIp1B2IQKEnZ8xvaSCesmFoM4
 22n817/Bxtyua5XoNk/e5njlzuzZfondBsX0phVGqJ+eB/E1tXvbN70GUcHF96dmumCR
 yoE01W2QjlQAyrl1WzbGTKUoAyTvizAc55E/EX/i8YuaajKxEdBGafrrVDw1ACNYu7gu
 WY0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGD3ywBknu962Tq2i57veYLlPkxNIgP4b6hSkD161eFCW40wkdg4KisXtQuobgWArkWyC2Ch3DwQY4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/YUmewIrfFkWE2p9CTNeMjfQ3ewpwUbUI07alg3wK0eYy4KDxN
 7M/tBZ+s2Fob++Cpzu2eOlYD5i6/v0PYxRYS5TgiWBKoNwvkjSkFYPCwNge2GSx1mBIzhdNJrgg
 IrRE37Mv+VKN1ushqPkXsq617mgVKHEitV4iOiEiaW43DGCc0RMct6h3VseuakfYVsyYMSpI=
X-Gm-Gg: AZFdTZfg/7a6z4W3GFz2D5M7VSNx8prgAZ4ghHNu3xtW7Irq3lHrERdIjfrNCRwX2hC
 N4jbvlKG9nccRTclXkICAgc3Bxlqu+c5gSVMdImR9pvvcB1VvLun3K304yjfmTOfNdAhUocrG4y
 ftsIKwaNOrsXcpQIYv3ZMhtrFAiLlJ/3u8hvpxq820t1T7hpqd4cws+Gbj/zKsYwadkChDPLfjt
 BNqPKCsJLRIRzy27akVAgCn8m9t7PplhQSYCMVwjTLskKowkE3OwuGHWq44T9zOLX/K6qGDb8ky
 rAS1L5c31qLEpvSnGErD87aI0r9WLMJHmnB6vprPd3vN6b2ebDE39jEL11CR6bzr8gQeTUHLTwQ
 YdbI4Hx/9iw/QBxFV+7TMkQyQs0EGMDYS8SUrFYWl26rcrhzcPEU2+jKqQPt8BoeUYGFf7ymzxn
 YhdwLXWdLfPbPQtwrJUNb45ZAd4I6AeMErxihndgkcgMYJFdLW8xHkZeoYicU1
X-Received: by 2002:a05:622a:392:b0:55d:324a:81f6 with SMTP id
 d75a77b69052e-55e38969bd7mr108707421cf.20.1796553028313; 
 Sun, 06 Dec 2026 02:30:28 -0800 (PST)
X-Received: by 2002:a05:622a:392:b0:55d:324a:81f6 with SMTP id
 d75a77b69052e-55e38969bd7mr108707181cf.20.1796553027837; 
 Sun, 06 Dec 2026 02:30:27 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384aa38a5sm2272166e87.66.2026.12.06.02.30.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:30:25 -0800 (PST)
Date: Sun, 6 Dec 2026 12:30:23 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jesse Casco <jesse.casco@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
Message-ID: <vc2mnxuy44c2oqhhobdxmfoh2n7poccoqey7etlelpxln7rx7k@2znuryauhdeb>
References: <20261127210857.65336-1-jesse.casco@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127210857.65336-1-jesse.casco@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX5MMtXrB0zpU7
 Le9FgmLyjWtNbT3Obd+Vp5d3SBkWTliQxk0aGeH4AtzfCfUQFUgeMKRQQ7iDGi0oVetqU88d0Jh
 P55EQ9saiZBT//s6AAy5GLDrXkirCes=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX76naDJ6gi7EX
 jE1zRYnkqvyurO/MfReX3IgTR7SsN7dpdWML/ZvP99zGLgQAGmd/lTO5ZC1Ueiv6ms0MHS6jMVk
 WcbR49bBjA2wCS4Shy6vbEP4CKTVInyi32RGrXoIRqvkFd+8Rto6S7G4N533yi7vQlVCJ4fhyfo
 A+AeEYcWzNR7k6parnz6h5Y+aWscXaUreuWkZ3cUjbXs/BOJaVCvdg+Gfch1h92MBQGJd5CFJ7k
 GnS88G7l4rrlOqlD+/aHx+KMFSTnqKaFP2piaGh90w5TPNkt2Fc4DmoEBcIqxdt02gaEhiWxDDw
 8A+ZMf7ZgJsbWu1dftR0md4QDI4fPYH4cJyE8fSsANGnx+PYGH9gQ1i+WuXpE1FrB/V9aPEPosi
 TJAOFLSfWL2977wPEbJ10ef+TJIFlOTVw0wrnP3ipXzgo7IOaemUV05ER2wOhCUhjfxA8ptNPD5
 dFFJFdfoigo+OzW1Yxw==
X-Proofpoint-ORIG-GUID: tkgXGdzdrDK-16fvmTKi5Ga4Y9BjStk6
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b153945 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=fuAufeGScaSSvGG5OYAA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: tkgXGdzdrDK-16fvmTKi5Ga4Y9BjStk6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034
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

On Fri, Nov 27, 2026 at 04:08:57PM -0500, Jesse Casco wrote:
> The Glymur DPU catalog defines eight DSPP blocks (DSPP_0..DSPP_7), but
> only LM_0..LM_3 set .dspp. When a CRTC requests a DSPP per mixer (e.g.
> for a CTM or gamma LUT), any third display assigned to LM_4..LM_7 fails
> resource reservation:
> 
>   LM_4, invalid DSPP_-1
>   failed to reserve hw resources: -119
> 
> Set .dspp = DSPP_4..DSPP_7 on LM_4..LM_7 to match the declared DSPP
> blocks. Tested on an ASUS Zenbook A16 (UX3607OA) with eDP, HDMI, and
> USB-C DP active simultaneously.
> 
> Fixes: e2aeb8deddae ("drm/msm/dpu: Add support for Glymur")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
