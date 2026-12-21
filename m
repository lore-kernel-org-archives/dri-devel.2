Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164C4606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQdXzvCQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXd5JdwW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80DC110E957;
	Mon, 21 Dec 2026 13:49:52 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAEEB10E957
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:49:41 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV6hq1886765
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=; b=DQdXzvCQcWEef8JS
 M+/rEHRXydhs9hRssw6Lc++PdyQVXufKFkeCCSYVaj338mrOkvqoxIezzV5D2ezY
 Xny67xuLenN2DjlqWUH+NY5HzOkdI6QGE5BxrHsa+uSLj6wEyzffTaHLq1mERWRy
 RlHaoaQ9Jx83svMbhkqKQo7IUW1585+TuO8l1b8M9oqbz7RlyNEp/Wm89jv/vxeC
 uatybrzQG946Du5tEyQQxC3KoIpso9ghLw6Oij9mzLw11n6zbZt7tGge+cYo03JG
 04KVOCqmhBV9b7iQi8vqkG2Ol6gxbZayRhJwawH1/Y41FNtIo2x/jZv/hdWei9cM
 b4L6eA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgwcf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:49:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9531089004bso31428785a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797860980; x=1798465780;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
 b=aXd5JdwWIaThHriZ6/9o6YFC7qzb8t4KGXBLYtqwUtP9PrGhnOAiQ/Aar2UGfKlkEM
 WJpcHS2o15NsZ7iP0FJXvEjJBTNOImIOB1DPM3kOPVTnqKl7b6EgbwtuYMv/dibAVExX
 LrNNVEq4LqQdWkjqrRekU0JyN9Kw979eqSSUGtNbSghDMlb/aY0Ev5JQQwSh+D4PYweP
 GBtAelOnSCchdapu003RrmvnKyHtawKLi54iofTb9p+6C0JfXWnnPfpawqihCUeRrzuZ
 sNZ0vVJ7DrtGNJJUculDNs/uUij0Is0Cv4sfDTUbTE/uU5UbXjTWcbOzM5HGGt4J+9KQ
 bMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860980; x=1798465780;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
 b=k262QlJoVnbAorRzoQhr+7AXbXrCgagNVU00B1Zvh+VGvOosq04+2J7SSMRF8HckEL
 iKL9sz8I0/u6K22yO8R2qNJlbkiURvd8qxtqjHUVPW25wMRPaPCb1dKAMtGpsgEvNFpN
 3xZfsnLlCXw+jrrY1XUJjRhtm9On/Yj83OkJv9ozOsaaQzVOSSGo7yj+GDVh1cKo5Rqg
 rWhfyqbTbk6E3p8xDCI36XC6CJyJkSHnf6ofZXsSY6b8A8Iiw3UROUiIb6b9zkrO4MUt
 ah4hoPedq3fJnOEoJdj4YqEThTHsL6uGPQM81izUdiKWS3DXV126zxsEsdEfJb0IX6HT
 V9Cw==
X-Forwarded-Encrypted: i=1;
 AL+hErERM2EnDNsEN7//GcfK9+7jYhPimrXFy8xwrKg2wj2BO8LVqkQ7RwGoJtagbWOH3Ntoc7zbF5CC/pQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFCmAbLvXXtxRFLMMqkhjDLQVSI+8+bb6BpDiKhTeKyCgs59XR0
 +Kx/dXZSvL4qLamuK9ys6EnrvaWmx/F2zhNg31sociPyA0qg2hauNboJTG8Beex7ZqxMyMR7HZ9
 i/nqtM4DLFWSU/ZVttsQwm/yuOmBTeq4+90mFkg+QiiPHdQhbd90EbZfOe/I7wcwWU4GDxdE=
X-Gm-Gg: AZFdTZfi3PuveXFjiDW4C5tTMtytNFZBl02pmj+OZSFbmKf85A99nA6QAOVKLJga2Ex
 vqHY+mBVXGltYwdiyzyHFlQBr4XeXhAKLBMvRRGeWASl7eCLZzwue6PTJAIy1UwilbgvGedx8JM
 0dXWTE46FCOe/2qwAexZhVpc9WqTUrko/x2r2s5ib+aEK3113J+wg1MNB6aRJkPhHSX3r/ovLyq
 NI6cqV5sErKiI2Iiw+PTCdMu4O44xWu+l5to9CvZ3UaRQT/yhJtsG1wW++lJxh/8mxyWSU+AHxx
 ycCP0U7RkJ/5byTRfWPQ1p0B2CZV8VKxycANdViUVTyL2AVe4PQ369XC6xBAD9wxgJZgA4h8DkH
 wBpJcDaxHTO8aZM82z/e/XapiOQ2m7hc2jFHdrbm1LiXfgccsLUSkDL6Uff4mqT69FchNTh6RX9
 iodZuN2tX0KhuZkqj32SuV6mPrEeE4DGyc1h8JhTi+y2tovaDcm2TWoDHNgcza2LAe5/jtmE5N
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id
 af79cd13be357-955a15b8af8mr1605385a.13.1797860980154; 
 Mon, 21 Dec 2026 05:49:40 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id
 af79cd13be357-955a15b8af8mr1596885a.13.1797860979609; 
 Mon, 21 Dec 2026 05:49:39 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9e5cfcsm1507163e87.45.2026.12.21.05.49.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:49:35 -0800 (PST)
Date: Mon, 21 Dec 2026 15:49:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/6] drm/msm/dpu: rework layer mixer allocation and
 mode limits
Message-ID: <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
 <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b292e74 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NcXz-rt_BGNGW2XZFg0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 7yZIADubmXgjllFHJCz-rGXZ2RAXVfcT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX8+/ZkKCIkImA
 wrzCdkwmDH3oWRy+FfhBC1DeC1BXr+quegU6s61uAIvPHE+fLS5HuDM7+1tPiCDyYf0Nwdo9bKC
 i0RQcDt8tks/V4RssJmP4ALcbtfITPFd0zFBaFwX+P7//QgOJ8z0uywskI7sAm8xjkdMV5s2Pfy
 xf488UydAcPNzvsYLNSxz0Xp1mzynzOTxaxLQlnh603hFX60oeNjdnlDfv4i9Wo+16gfllAlqBb
 6WZTnRT/AGNyKuDRtsCHf+AKwnzloy/hambfAXtK8urVzpq0NRHnjyDbQn9olbmsrupyS4XYu+8
 nkpwJxcWpvt4BtzMNs8rSKxEOetFuwZkKMy2osBZOJ+QRLCe+7OJ0hJ2KHvkMpPwn9M+eczD3uk
 V3jfdip9+1jfmrHbj0k7m9bJWnOqVtGkYoz0udY9RLKKZhbt6w5yh0yu1NRpATIkAI9Ms5o9n5I
 49DqnrHSt6YrNUh43xw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX3JLcgWHL44/S
 Vw83DlmubQ87Zh2f6aWsAqFlEmpk0ytjpKI7XLqzFa6Z1Wvl4RQ71Ln/UqU4Zb5C19/pyUFoDjY
 vStOGhmF2s5MxIWPZ827XVunnp+VqVc=
X-Proofpoint-GUID: 7yZIADubmXgjllFHJCz-rGXZ2RAXVfcT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032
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

On Mon, Dec 21, 2026 at 05:35:33PM +0530, Jayant Shekhar wrote:
> 
> On 11-10-2026 01:22, Mahadevan P wrote:
> > On 10/8/2026 10:53 PM, Mahadevan P wrote:
> > 
> > > Currently, the DPU driver bases LM reservation off of the maximum
> > > supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
> > > However, these limits are not hardware limits meaning that a single LM
> > > can support higher resolutions.
> > > 
> > > Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
> > > limits.
> > > 
> > > This revision also adds clock-based mixer selection and a source-pipe
> > > width guard for mixers without source split.
> > Hi Dmitry,
> > 
> > I missed the ongoing quad-pipe changes (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t)
> > when preparing this v4.
> > I’ll rework my changes on top of your series, check the topology
> > interactions, and resend an updated version.
> > 
> > Thanks, Mahadevan
> > > 
> 
> Hi Mahadevan, Dmitry,
> 
> I think the LM refactor series should go in first, since it removes
> max_mixer_width.
>  The quad-pipe series currently uses max_mixer_width to calculate num_mixers
> and num_dsc. That logic should be updated on top of the LM refactor series,
> with the topology interactions checked.

I'm fine either way, but for this series I haven't seen an explanation,
why v3 caused a regression for Xilin Wu and if it's fixed in this
iteration.

> 
> Thanks, Jayant
> 
> 
> > > Assisted-by: LLM
> > > Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> > > ---
> > > Changes in v4:
> > > - Rebased on msm-next, resolving conflicts.
> > > - Added clock-based mixer selection and reused the helper in mode
> > >    validation.
> > > - Added a source-pipe width guard for mixers without source split.
> > > - Extended the catalog cleanup to newer platforms.
> > > - Link to v3: https://lore.kernel.org/r/20260112-max-mixer-width-v3-0-f98063ea21f5@oss.qualcomm.com
> > > 
> > > Changes in v3:
> > > - Rebased on msm-next, fixing conflicts
> > > - Updated commit messages to describe the actual issue.
> > > - Link to v2: https://lore.kernel.org/r/20260103-max-mixer-width-v2-0-ef5d3d246709@oss.qualcomm.com
> > > 
> > > Changes in v2:
> > > - Dropped PP and DSC encoder width drop the catalog, they are now
> > >    determined in the code by using the DPU programming
> > > - Corrected DSC encoder width for DPUs < 8.x (2048 vs 2560)
> > > - Link to v1: https://lore.kernel.org/r/20250514-max-mixer-width-v1-0-c8ba0d9bb858@oss.qualcomm.com
> > > 
> > > ---
> > > Jessica Zhang (3):
> > >        drm/msm/dpu: check mode against PINGPONG or DSC max width
> > >        drm/msm/dpu: filter writeback modes using writeback maxlinewidth
> > >        drm/msm/dpu: remove max_mixer_width from catalog
> > > 
> > > Mahadevan P (3):
> > >        drm/msm/dpu: split modes a single layer mixer cannot clock
> > >        drm/msm/dpu: do not assume a merged datapath when validating
> > > mode clock
> > >        drm/msm/dpu: limit the mode width to a pipe if the LM has no
> > > source split
> > > 
> > >   .../drm/msm/disp/dpu1/catalog/dpu_10_0_sm8650.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_10_2_milos.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h    |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_13_0_kaanapali.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_14_msm8937.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_15_msm8917.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_16_msm8953.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_7_msm8996.h    |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_3_0_msm8998.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_2_sdm660.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_3_sdm630.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_4_0_sdm845.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_0_sm8150.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_5_1_sc8180x.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_2_sm7150.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_3_sm6150.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_4_sm6125.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_0_sm8250.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_2_sc7180.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_3_sm6115.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_4_sm6350.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_6_5_qcm2290.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_9_sm6375.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_0_sm8350.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_2_sc7280.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_8_0_sc8280xp.h   |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_8_1_sm8450.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_8_4_sa8775p.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_9_0_sm8550.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_9_1_sar2130p.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_9_2_x1e80100.h   |  1 -
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           | 82
> > > +++++++++++++++++++---
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |  9 ++-
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |  9 +--
> > >   36 files changed, 79 insertions(+), 54 deletions(-)
> > > ---
> > > base-commit: aac26bee2287c88af5be5a5ff96d783b19a28790
> > > change-id: 20261008-lm_fixes_final-9b9a8d0d9835
> > > 
> > > Best regards,

-- 
With best wishes
Dmitry
