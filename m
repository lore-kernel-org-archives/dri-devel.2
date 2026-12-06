Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF692606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1fvu6jb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5128410E7AD;
	Sun,  6 Dec 2026 10:11:12 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF67110E79B
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:11:00 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B66aC9B3529384
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:11:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=mDF3CKoP623bYAW2w0hflHZi
 wca00YCK+7Dk+MVVcqs=; b=in19SQRtiwmZgf+9qFS2LLrY2Fg5zrqe7+1+FijN
 9ULevhUbn/Ntslr5u9BDHKlbHRdfbbVFRKewyPYgWgwJCbWFPGNerpW9m93QIOAL
 LocAMGNBjWYOeIwrse77zVvmz4cj4DxtpR4IoVK4wBu83nsl1B8kdtQEz7Z3HBde
 xD0LlnPntXQ7R8mSFv87X11vTE1sU6F6hon49lIhAnherluqfGmUeH8D5gUdbd1o
 t5d4J70Yg+NS7RVr8GtQLnq5ZL1F7E6qRGO2zmgFc5H4R2bwEq1FBQV3nCIie1ZU
 7qkP1Gl/YIFgSzMwr5TCyeWzp/WoRouoHmUU9+W2tqsw7A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj38bg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:11:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55c950b47ffso37828901cf.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796551859; x=1797156659;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
 b=h1fvu6jbfIG/Y9zbbQtPC+4vBJZOjWsQ2RzMFJeGuNuaifFYOyoVAS5SbvbClbwj/5
 qBuFGUuVC+IdFssMT66yJa3Y7n3l/avdjw3JlOnYV6TwhUPC1bj8VyR4AXsszoRu7Hh9
 uJLRZbWfz/EoAtEh9+YK5YEHUf+T4RyHemarc9e6LxXDH2CmhjKZXCW6z/YF0qRiyKFq
 TqfgMk/Gmtf8VPkgHyvVQ81RNmpZx7RHYkNHxpum2wrkcBsw2KxcidPTLbVMdSS8mWGl
 Gv/DOTkegA6aavLSPhFTbrLvem4z7k+nSo/mQnABFeHQfjVjrB7x+zZPXcMqDFKdsX4S
 zcww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796551859; x=1797156659;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
 b=XjHo0ZW9txARtmLc9dVcPbfhvMzNVMH6RA6ryowXXpzNBCYgmj0ckCjzfMoEBNukOx
 YzUX1rgT+2/w8enDhf915+5NySGvBoFsKA5ZGhS+DgTZnnqBiCWUyhugS4YDZUmS/vaO
 7X2ebsA+tU4o/ohi2FklpT8xsMI6GtJgyy1zG631FtvkS01wZ3DvuLE9dyPrVdwlsZcv
 zW4o8VptINOWvmemkV04GkMFERoOSyg7dDVvQ9ioeSWWHwjroK4oz1c9xOMDBesrThdc
 HiLHqKzrdNz3NlpnnyJV7cEnwACbOeg7iLOlQJk4e55i18d4acCtdTz0TAA4GFHCRq79
 a+qg==
X-Forwarded-Encrypted: i=1;
 AL+hErF2YzI3HNEjeuVM9NuaFrnMuTRi63gqqp6A5AA1noul45GCspuW0Efy1gEQioKwP+S9AEtXldZ8pcs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Lf4dtMApI3W2wX7lN4GGsmwvzGr8u08/lZ8vIoQJuFKuInxHN
 eK6R8o8+MVn4BFUFjgXRYq5I1nTyllKhgckNRmZYb4HIHbqNUe0uVikwTQ+c1ru7FNNJIz/qhFX
 Z039pSR7BZU5eAI7Xgj3AjQAbNJHnycMbgumtSrNK+dNFNYjL/cChcECkLUMMnj1vwR3NpcY=
X-Gm-Gg: AZFdTZfoV9S9Si/KcQcQpYwXcG4u2yQvLZL797TYi6x8vS2sP3iZ7yRzeaWehja1R3H
 4ZcRpBez3505DhpDtPhNtIpsp9YWHhdfNKD9ANLJ4M4f/n/9LzDq7HWr0Ha1rftIf8AZXR+ycGK
 qrcgwLQwdahC9cXbwEEai1fGiUgN1fo1KmQo4Hm2cQxSNu80tE83OFdxSC3XMv/KQ7zpGByWVSb
 rfLcjzJyuUxSF3Izxt9vH4XjHSdg4UXyCTfukooRXlF6GhcjENZL7s6m2n2usUcVmYwRPomCbai
 EVjalrsCcOVyMNZmJzeO6glfFGnjAIp8ziphjPrDJbCV4RTfboA1Uo4lY0/XY47PfVzuAZ0oGy8
 9GAzb77ost67HMCGFvAbtOz17IwG9W/NzN102rAykG0/Q+PuVtq+CgHL4F8yEsx3xnu327Tv5UY
 fYWsL1sNNXM04Li5Wk3fgbRr1N6Ary8wpPn2OhAoYu2yGGEvtqXVuUtxQQ1qPD
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id
 d75a77b69052e-55e38d66470mr102837111cf.52.1796551859366; 
 Sun, 06 Dec 2026 02:10:59 -0800 (PST)
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id
 d75a77b69052e-55e38d66470mr102836811cf.52.1796551858911; 
 Sun, 06 Dec 2026 02:10:58 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c39dac32f5sm45640e87.3.2026.12.06.02.10.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:10:57 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:55 +0200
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
Subject: Re: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
Message-ID: <qz5ku4sw6tqmqigwcwohk7roajrcwbugo33eummvno2r4tnts7@aap5czd2um6p>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX8GV1HWeqBziB
 1jDs5ee+pEVmumGzdEK2IZ69B+m1e2Ai6/FlyfDe6wzwLpSsnyaI98gvo+sYsta9vJNnwdCWc2q
 vg2vpgriqSjjn1PHfdGg4dhZPAgJJh4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX8bZvZM4BegRJ
 Mb4s9oaHdzM/zZOKPeVllknhLsHmrfoO+23YBj5kqFv4JAeDB3MQgEcoLMBcMQ9e+n51mR/ro4d
 38oE8f0vUwt3mbPSbS7iOszAZ1Mn7FQYTF4YpXa7sgO2RFoTAbY6lF5QE9JSEJPpHNOerMeWflH
 N9igWRkNq1OiGiZtyuaylpFKkAXFXyZd8TrZeZ99+NJUJ/tJP/ginZ/WNtI80vvEKnHaTGpWw5U
 2KCljCxz0IVyMyjLka7jW+FZtHcdsD0Ol/6MX+gxvi4HMe0pL9EEYIv1ZQmIz15rUaXnlKGrgOJ
 Yq0cSv0pSa2ot4YDWb+EVcA8kmT8bhlQkktSD+FilETTIoREKF3r1yPBU5ovQlqDcPnNvDsI9aK
 vNbKivuGUdq5Xc2ST9ZMtho7r9od/goPTo94up3foER0dBDZuroZJLkKsRtRpBGqkDIvlF5Dz4H
 EgCu7vs0+I11o/P5T1Q==
X-Proofpoint-ORIG-GUID: nKGSpTzy2J1_ujhk3L7A-rE2z_JP3ORy
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b1534b4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=mroxFQsm661iMlEVpzsA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: nKGSpTzy2J1_ujhk3L7A-rE2z_JP3ORy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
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

On Thu, Dec 03, 2026 at 04:06:18PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord has two MDSS instances, each with two DP controllers. The IO
> start addresses for the first MDSS instance's DP controllers are
> already covered by the existing SA8775P descriptor table. Add the
> IO start addresses for the second MDSS instance's DP controller.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index bc646d172abe..8b1b01af11cf 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
>  	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
>  	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
>  	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
> +	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
> +	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },

Keep it sorted, please.

>  	{}
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
