Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B80606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILO9Pnj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDgf0NYQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F34C10E959;
	Wed, 16 Dec 2026 13:22:00 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0356F10E96E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:21:48 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbK0c1405487
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=; b=ILO9Pnj4wJzWJVHY
 fW94XHS48ohucfucw2iOFTYTcDJxgFE2GWJOmyR6iQ5CyQeK7mi3frbJTh8tceHL
 XibLp3/Jei9ejZzoFKLb6vqevlkMGSrD+lKBJVXNmy+8HOilm7kCnhnBh1dKIs4u
 7Uw7vrPIU7Jx5KpCx2+nqFMvkGsmT6uZWGab2ecgyQPiUKdMZT+mvd/wCXyLb1oF
 0ECr8zKVyu6+ZIhDAXWIZ4QRN5Ogwq4Qq2zf0yxEDExkCOx2xQmOwJg5huXvEtF3
 5sCFwNA0ktsVxwrpDLXp4Tlufvqbfls71Bwvr5LFmGLkhzS3PNIQ+M/WmRjkgcjL
 cZUfOQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bw3f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:21:48 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7db02f5350aso36639137.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797427307; x=1798032107;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
 b=WDgf0NYQMyzZPNRxI6cRyrKXpIflUCMS270GeqhSTBTIhhLqIHB96+6znZVG2Bhg3m
 jBaTnwDub+VcOF7AEdYLvVXYnsY38QriGiBmmCdkRyRefXhF/znyJrqgKYBcFL1H+tA3
 tccyfL1A8mPqY73cGsGmcZL9SY8nCirVMVwkt8A3BWtGQy7GKqb+VkaRhgkYt5u9ZZqJ
 Pttx3/Jr3Cj1x9iVIMyEbAt9Ex82wQbSoPVVKevdtWAMTFM6YP6SF4rFoZ7ptSJ4REzA
 wOCktxzBFFrYjXvQuptod6EGA57KWDQY180g+LZE2dlXAu7kmmcaTbynDQAcqS6nWvzj
 8x7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427307; x=1798032107;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
 b=Kuq0PTsNRiZFhVn4jgiEAWH17J+gnoizRjutCqSv1SnYejR0g5xlGTF3JoYosxZYU4
 tyTPwSI1ozszHD7DyM+dNvCP7GiKXjRqRUDcYhmeDij5wDE+Idvb8+ApO8pplQLHp7pT
 Z3mM44GjeyZvTyadAcRMmbNXCs28nrsvn0dmn6MzSbjZ0Ezk7dZrKMN7Nvc5ELi1wXjY
 4KYbwiej0Tqx0GAJ6/cFToX2F8KJYfMWnYFmFRE5TyHx/hGIhEh/60teTY2P6TknSXtR
 qcuEHWoNO7eCPX3g2J+8pua1jgzb+0Q5ROBaJBY9ct6VfqHcLsU8milJqDnlKD3ADVzw
 +HpA==
X-Forwarded-Encrypted: i=1;
 AL+hErFBKehOBBiVy401RpUAN7qRqN9+ZPTyarJAiG6TGQ+BS1WFTJqXTZrHDpYlfOylvhnPY9HICYtIYIA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHffK/P1uZxyM3xmjZVjcXOFVUkhLETrGYw6VhGB/FdFFFiNBJm
 KA0Ne/BAYwN5AC3JtTS9vFeOYMwgNrwIv+3hfqBzJfJs7Xt9160HbN6F9I326D6/72ckPj97loT
 pmWAJqlYYol/yZJOkSJdehUku0n2MUOkegfMaqPIDKa3jCOF41TStIMWICBA7SQF0eG9ahLQ=
X-Gm-Gg: AZFdTZfhIvhuSH4Qvhk6vwMYpI6qWY7jWug2MaKHW+G8a1Pr70Cloda6LdSCtupRuCZ
 +CwSP58HNuRZJGoMmMnYp1uR3T76IUHJLHDmiVO3LB4RyosPLXP9LPAxYKvGec6Jess16NnvUDP
 LHAORxejizosRdfZEggZcczf/5BrpTf6+W0NiNE6kdKtZumTokhYa7ROEUzj2X1IKPqlK8vT55Y
 QQVkyG6uhXESHTySlcgTYXsM5scpNtdGKZyZz0Kpfl9IXBcx0k+mjYrtibvkPskwUNgGtbwygWi
 iN5aF4l/BV2R2ZBRhz/Z3eGKMVoTFhQTzHrD0OJNAYONwo4Jkp66GvUnps6E1MV9JedVY2Zbsql
 0SYwO9VSqBX34eRZlZ89MYQdC7arTJ55Gx2DiT0sVnGHAp1+4C2FNvc406ckbyD40o5nC0hgtto
 I2A1IFFA==
X-Received: by 2002:a05:6122:8185:b0:5f0:390e:6a50 with SMTP id
 71dfb90a1353d-5f1ab3ff648mr1493093e0c.2.1797427307284; 
 Wed, 16 Dec 2026 05:21:47 -0800 (PST)
X-Received: by 2002:a05:6122:8185:b0:5f0:390e:6a50 with SMTP id
 71dfb90a1353d-5f1ab3ff648mr1493075e0c.2.1797427306755; 
 Wed, 16 Dec 2026 05:21:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ecf446sm77876566b.60.2026.12.16.05.21.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:21:45 -0800 (PST)
Message-ID: <492a3eb9-caf2-4769-85fb-47b192eb68f1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:21:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 03/11] drm/msm/dp: keep training pattern active until
 stream video is ready
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXzUK4HaIQjzmG
 wAjv9y6dmWuGbtnHVcDIkxFLKJvc/99lQbwH5/oZmwRGYH2aXf1v7iJubaMVM/Fozod3nOfPAhy
 jNR6U9cZmeOOTrT1OgCw6udZvYH+4so=
X-Proofpoint-GUID: xns6aO6jenoY3R2l4X1XhoP2r3USiIT-
X-Proofpoint-ORIG-GUID: xns6aO6jenoY3R2l4X1XhoP2r3USiIT-
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22906c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=wgcyqc9aviVXaAF__poA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXyWrUeTUUT7VG
 jSSoRYevNifoUpcjeVtUoMZYWcCk/2KaskHtbHwxt8UTcbEFc0gUdSHaPPNcKz93np6P5firvy8
 kDXlgV04h3x6qOM6itDPfbHabMrTL3Rwrs6AF04zA240dUyOQy9QN5VPX/FNM0wcddr8TX/nnSg
 mbcs/Cn1icFsbtgD2arNLh8ZMlxHQ+cFs8qT7OovgU7j4DQzrahXH5vLjuRINrlw6DsOJTZUIpT
 By3iO6WtFhPxGIoqYpxDqcWOzAC+XbhpXNBc3eDsiBUMa63fYbyucuSAzq4XOT50bQtSH92jrz3
 2wJHvpJ2j9gEkHmLFeZZJ4qjnoB4HhW+IOBW8tGy4HydFAU4Xo+OiAmhNV29HHcuzCNQ5IH2wnk
 7cJGco8gDOKDNo7MunjMuzhSD6fQLC+dktg0gCREOgqW10vD3g4NEcfzmGT8RRWGTf5SCnXZ2LT
 xyZpn/nZmZb2e92SppQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
> parts") introduced two regressions on DisplayPort re-plug:
> 
> 1. msm_dp_display_prepare_link() called msm_dp_ctrl_on_link() on every
>    prepare (even when power_on was already true) and unconditionally set
>    force_link_train = true when !power_on, causing
>    msm_dp_ctrl_prepare_stream_on() to immediately re-run link training a
>    second time right after msm_dp_ctrl_on_link() succeeded. Only call
>    msm_dp_ctrl_on_link() when !power_on, and pass force_link_train =
>    false to msm_dp_ctrl_prepare_stream_on() so it only retrains if
>    channel equalization was lost.
> 
> 2. Splitting msm_dp_ctrl_on_stream() left
>    msm_dp_ctrl_clear_training_pattern() in
>    msm_dp_ctrl_prepare_stream_on(), clearing DP_TRAINING_PATTERN_SET
>    (DPCD 0x102 = 0x00, which re-enables the sink descrambler) ~45 ms
>    before msm_dp_ctrl_on_stream() enables the pixel clock, programs the
>    TU, and switches REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO.
>    During that window the DPTX remains in MR_LINK_TRAINING2 transmitting
>    unscrambled TPS symbols, causing SST monitors to lose symbol lock.
> 
> Move msm_dp_ctrl_clear_training_pattern() back into
> msm_dp_ctrl_on_stream() immediately before DP_STATE_CTRL_SEND_VIDEO.
> 
> Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

The code has changed a bit since, please rebase

Konrad
