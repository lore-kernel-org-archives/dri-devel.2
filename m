Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB94A606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V8byp/Fz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13F1F10F656;
	Mon, 14 Dec 2026 13:39:59 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9512E10F65B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:39:48 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHXjD3927434
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:39:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=; b=hBhSqA0XIWXY2KHd
 R/Yt0mhzbF8sf3mDWoFMDZvHhy9TBsbustk00gCLjsAb+syDdG9rSwjWP+pbhu/C
 ns58hhul/b2f0fpE4/c3I78aKtQ/BMmVxzRPeAexiiBLbjUUEESfFRMhYSKPJEUy
 FTUXpy/si1qr7Zkwl9i0LLpxTZXH+G2SPLwifX5+3p49H+1KuJtiPey81fuiO+Om
 pIaeKkqfnuqnnCOX5TAe4zAr2+ULO8foKp5VPTWGgzwPRJBsW02BjlxdhnumQcNR
 DaeMfRw7xPOz0MVLyZ7qbFUwo7XINoYzkM++mSpmmVDZwcJnMdULRXXQg5dGmyCm
 1z8Zow==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgpg6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:39:47 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5476f5bd009so13165731cf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797255587; x=1797860387;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
 b=V8byp/FzQX4A7peMrMuJuv7JJ7QrDdQrutsMlJs93WkIqY8AV3EWL9wIeixsZzXJHW
 K9P00LNlt7LrLLuAKELzKxLsBQoQw29lReS6YMpl/HYqbH8YNUBP/NkshRp6dyDSemS1
 TefCIX3vfrjQdOLnj8I2EDFX1DnG0ghYLerOuT/fzto8ikqheiV2br75Wqh/5RMNsZhO
 KddIOZkRfilMvAgjXZxGNKV8i/+Iu4sfyR5zEqMHJscLuSTtnFvjNJPKgcXEIqxQXGCx
 RvIGXCBlubgQx7kPzGkeg9WC/SEa2VTrNKDMXuzTcQJhWm9LrnO97yIKsDjw5pMgJj3L
 o/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255587; x=1797860387;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
 b=hU6XLC7oq/M34hbBBy2u0jq5ehxoJcDUvBB0gl15GqFIh9URcvMHgXbQfXTj7LQCAa
 oM/AlmiGCWucTqLHFikN8LMLq4HbzHZgwWGACiVSgMDZa6ByyJX8aBJohSnvM21FWuOC
 Q5eTDUyfp/i/ojpZ2oYAM37aHBGR1D0kAlwagtuwDSfPwjzOEjgT25PfgjaCCjQuG3TM
 Yl21NbVg8Z0CQG1o680Js2AsAeoBHShPVwMXG03ZoQHWNnIr0dOtssC+qIcn54PpQ1Hl
 D7eOpBrXBAv3uT451xzGg6P4V+cKkj6ML1IZ2EGSz8cifOZuAEwDkJbA27hEfoG+j4Fy
 52wA==
X-Forwarded-Encrypted: i=1;
 AL+hErEdmZfwS6p0+wf3RV3Mh167Zjp5nylEn/7qXtPqZc+JfiLb9xWyVr8mkwpp6+hXcQCOJHus6yB0XyE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ZF7lDy85NSLUX8AnYaya1GHipAQ7OgtC3vfyTC82/yQIV99DS
 fcSMYNFwqf8bXY39fdqimMb6ZUghugC1dBTigSpq6MLVGvU5My8VfVRsTFIBHMkUPB272g+o0IS
 KvnNBg4wceYSI50IQ07Y2GZGo0pt26bKYffhbLdP+yKv/Xi/mXbOP/e453+/Q9ZkYfbsudSM=
X-Gm-Gg: AZFdTZea56OQ1ktrKmbfyMuUi304MFfvuhjh9zHYkoYSXt8h37J73X8iXQfp96ibsGT
 yUhz6Tcw1+VuU2pGaU22A8lumVNC5hl6L/rk/A/TA6WfND9aSgbUBvFcBy9DULSu/4++HPL3QBt
 fpLYikMklDNK66upt2bdC7skFlKoE25kUucbH3FCmRidd2LQHRtHLKmFSIO8SX96zbbu/UtssQJ
 mZIWrPmjB3RLUo7vphJVfAN+I15SyQAXw7VlHdQ8ADIk8UnRheF3ExsN9POrjFqIQzw+BvfIx5t
 pQ8Rq7waOpnNKmC+1tVDbxV2X1/IsTTzHC7bzX9E4/mmA+ARgGPeAorPztSvvOs3xngHDBHN3Wa
 zBj3pX5TzhqRg7d3mkREaDwZTPiouTEmv3HznWghj6xVbLlLfqlsp//30ig6Dsd3+1tZnvNc=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id
 d75a77b69052e-55e9fd0e90bmr176523441cf.4.1797255586933; 
 Mon, 14 Dec 2026 05:39:46 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id
 d75a77b69052e-55e9fd0e90bmr176522691cf.4.1797255586191; 
 Mon, 14 Dec 2026 05:39:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40acb9e0csm2054431a12.5.2026.12.14.05.39.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 05:39:45 -0800 (PST)
Message-ID: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:39:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BdED9y1hqQwiFtOXn5-XcnSmNlR4LA9N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX+hiACW/iZ8Ep
 d0ueUihbihn+rLprakj6ydYXy7Naz+q73dN7eoHBD0ne5DeydO+6tlTQ66yW4e53aNoQKoTCSPy
 yOMxBUWfWghwWhJ8r9TuueSaIFU/dDo++afqoZTtlxwcptMXPJY+smhXr/AbX753HKrqVEcAVdo
 ER1DKyWhvMVzD4lrX8Z0FwLEWkKNHyJn7WtVeth4JbWDKOyMHaW19OeE1cJMXr9rUrQPmMWChMh
 NOgbDwDmnSQmCoO/0EjPdqVB10RUu+0VUtG6VpeRUOtTI6aqwZvaSvD5OZ48nh/qCKNCCrMZpvs
 GvOY9HPTPeCak31J7LEQXh+5IsKoYhDjs7aoEXtgkN1JuO2fXPO5F6JZB7+ushhKcs9JFLYJ4fS
 MTtyyR8NHa5dvYrNApT2yIHQHq/iBopZDDhxJak+jV63QbufpgxyCqkgMNTEj27lOT1ygtpEjqQ
 r2WUI5Rf1vEyAH/Uobg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1ff1a4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ILMF8DMdDITuNzN3PyAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: BdED9y1hqQwiFtOXn5-XcnSmNlR4LA9N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX0N4fdxWpRt/H
 Cn3IZWxyDbDxvEdBBpW+yd+Yfs7DdrpxeEcMIctog/TIwP7uMOys9xydEGTuOUtCKKEYUUSfrB5
 l5ufhHL9bVsxLF9IoOINjIrjmGfd7wU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053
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

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Allow scaling the domain rails with PM OPP, which uses the pixclock
> ("extp").  This allows proper votes depending on requested HDMI pixel
> rate.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
>  drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
>  2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
> index 6c41d064b440..ca3966b17a53 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
> @@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
>  		goto err_put_bridge;
>  	}
>  
> +	if (hdmi->extp_clk) {
> +		ret = devm_pm_opp_set_clkname(dev, "extp");
> +		if (ret)
> +			goto err_put_bridge;
> +	}
> +
> +	ret = devm_pm_opp_of_add_table(dev);
> +	if (ret && ret != -ENODEV) {
> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");

ret =

[...]

> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>  
>  	if (hdmi->extp_clk) {
>  		DBG("pixclock: %lu", hdmi->pixclock);
> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
> +
> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>  		if (ret)
> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);

If this fails, we shouldn't continue

>  
>  		ret = clk_prepare_enable(hdmi->extp_clk);
>  		if (ret) {
> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>  
> -	if (hdmi->extp_clk)
> +	if (hdmi->extp_clk) {
>  		clk_disable_unprepare(hdmi->extp_clk);
> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
> +	}

Can we keep the clock lifetimes bound to the runtime pm state?

Konrad
