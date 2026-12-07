Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F92606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZirtcz+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0k+9wTc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42A9910F087;
	Mon,  7 Dec 2026 08:48:14 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20C3310F06F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 08:48:03 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76k2hX904350
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 08:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=; b=HZirtcz+b1o4cjWr
 m2RPE6PVcbIKEnpAjKXRJf9x/e4GMHWZS35F7hzmBAlruhdwJcR0udaDQVMAJHl/
 Yf6Ng14pEp8AGWJHAqTNY1RPMklJR20qEndwmrnz/u/ppoDUpcJGePgTDTrQ7lb4
 LRzm7hLh+p+WQF19VhSks6DafcxZfm2nCeNGueqC9fP1726D+YcRKL3v6lMQKXQe
 2XYJ5akqC8yAAYX/iDNJxjBY1/EI1zHYZBkdoR1caIWnG/auGUnnJzbPquN7emAa
 44UQIpAzmImVmxvmxGcNky7tuPG9ma0nwkhVT/VbvRHKU6awAfpM7TUi/Dg/1j4g
 cFrI0A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxmqm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:48:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so556615a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 00:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796633281; x=1797238081;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
 b=i0k+9wTcUxDTJx2iZWK4hB68r1koMxzoulYWf0aCl+Wtp51N66bf8KHY7JmaJnHJgR
 Zq2pX2CtDgSdkK81NUAmcJMI8FCQz0UnAaaQ9zLXhgvmIcKUFMG6YasfmyS9TXDBb7t2
 xHM4XblnmvdOdwNwhfd+pZJJPATnWiu8zou+cRcXq+fsDU+hle+SY72DyilGotBAu88L
 JCF66nsoaZx6ZgSEiWYE5m9Les0GCdSnfTWuFLtQmyuBxxjSj1qL9cAyaMKMV2Vvc7Az
 XkMwC5vxm0T9+7Rz+gJq3uEiEsUglGckUkV7Y+co79Y7yxRiDr8Ed6J4mHWBcAblCLsp
 p2CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796633281; x=1797238081;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XmV6ttF6w3xZdg4zTmaHw5lPl31BTcaqsFjEiNUdQoo=;
 b=gUIL3x5ySnTfSeVFJ9Qwr1wORNoQRAzJwIsI8y8QgXlHL1Xrf+zxL9Pcp0pLi0n7JW
 +IvlDxxqBld8zAuahaC7Uib9C+si8Kl9zS0koo73wQA3wNjLbsKYFx9b37gTbHW1vUR1
 dGwZIW4U0+f0t3E42277t0FvLlakLSxgOfEgyXgY9x/OgvGj4wWo8F5DkSwD4chG3Z84
 w1aBDgeDIBhd3Hw426p88dmpBVSI0fxLbCy4NAYrU5UaxKKnSzc85Vi7U3WAW7/KAJn6
 B+xHeuypeJrECinC3AeMSDraTYod9l+vnZtsUzuRn1PAeYx5GAGMs5TCXgv9grIIHaYo
 VKsQ==
X-Gm-Message-State: AB4q+uEtjap7NCTVuFeJzJQV+ybM5pWtaoRH8p+pUnrio4FIc1Y6v1KV
 49YOVnBbUe5LHb9m4UGx4pcIIn+e5RiF4Iwh93AD7njkZ5d4ZMCjGyE6VwoBrauFgjC2XeDeHsb
 YRHHzcf48sUXYPzDkL3b92gloN2IOqrqDqOUiglMBumP4NhAra43/0aOBPqbiMhR5310nnIo=
X-Gm-Gg: AZFdTZekqzpPgJqABCpRjq92qBNUxLKMMIGuDJIW3T17O3xH0Q7y9LbpL+LsgALCDpS
 kqLYFMve7hR5sBjzau5Z/K2bERNZCfhgFvxhSeetOV1wjVa6vNhDX6CxTCehrXFLv4rUw+rhF4j
 1suPQoMtXIK5GdwMWPLF9TFMGI4wmWYCnA4e4+jWaWeoTiN8fZLPbL3csSF0vX8jRFSkgKGLShK
 LC4pUI7zCTL6RcSHEBpaAoka7+j33HQrzFaV9Oc+f8RO1AgbS3u6i8C1khJWEm6A6KYno1MqY/U
 NtQbIfcrpuzQ8/RM0ta6v8HSUqmrJiY44I7Tyk+jx/FHhC4ig7ZnacrMNiroPFTgRAdadPdHkSu
 6yjTiHucqBFFe1G02QYwUa7U76BdB3iTb596bGf9bB19EZMmrtQgVMonbIPpoAJkxalA3pZ/rav
 4doIRPCrdCNQvICo7xiMnSWtiS1YvoXnfulA==
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id
 98e67ed59e1d1-3b5e0537a12mr8402737a91.1.1796633280858; 
 Mon, 07 Dec 2026 00:48:00 -0800 (PST)
X-Received: by 2002:a17:90b:1844:b0:3b1:bf11:c65 with SMTP id
 98e67ed59e1d1-3b5e0537a12mr8402723a91.1.1796633280404; 
 Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th.
 [171.5.52.41]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e1341ef1d2sm1738085b3a.8.2026.12.07.00.47.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Message-ID: <81493247-8102-49fd-8e55-91a8d78cfec2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:47:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253340@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253340@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lAwcQDANi26GXAc79PYXtt_Mvy9C-Fm2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX7jTfzGlH44IZ
 9YR5Ua4AjjSQvksik31ghDmZY+FaNJkDb7TJD7M2Ci5s9c1L3cr0T2usyJRWBEU4+/NZgHmcO0r
 2U+MGh5H8FZa9Y4dyPuBo0U74qvgLhpm7JNq5gINaYDTws0z9BT9bh8wY9Urs6/6aFSp/uCGqCB
 roWYhdgaSIvlwn/wYLQghQMcy5haazyNPRM7HWsobZnFpQ66wP1mVefnOiEKN0BYftKDwQrz6yL
 aIZ0cUT4QT1+xN85TRDOBt3CaQh/9RxkaokEeXKvfF4BbWMzkVv/b+8cK5VFSKA4Pv05aLcXeYq
 SNlUR65pxpBMsXCBUr6QN5V4PVnlwWBxvcXjEWndUFNVIsE72lxxOSfIPHzeQf5XFWhR1NDrvUr
 l+QvQj5i8YrDeJj5nLu6cmxD742wdGzA7bE//pI0CfUoEWZaaPmXwbW3c/Upe5nl+oURaIx2Tuv
 pUraAN2FnXytecwv9tw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b1672c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CSO7eA40MHfkX17a4eQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: lAwcQDANi26GXAc79PYXtt_Mvy9C-Fm2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX1qwGaE8NL4Yw
 g+FUzeBAKslhlmw2kVC3hiKf9N/1wjngS6njBAiUTbWtqxVXKyzKLmullq6p+z/EGgblRlycIw/
 7yxNGdu1Pd+83tgPAPti/s3EiVsty28=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070024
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/msm/hdmi: leak OPP vote on error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: ignored dev_pm_opp_set_rate() error in
>   msm_hdmi_clk_prepare()
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> --
> 
> commit 9449dbb5b148ba1908675275afe1569fadbaf3aa
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> drm/msm/hdmi: Add support for PM OPP table
> 
> This commit wires up PM OPP table support for the MSM HDMI driver using
> the "extp" clock, replacing clk_set_rate() with dev_pm_opp_set_rate() in
> msm_hdmi_clk_prepare() and dropping the OPP vote in
> msm_hdmi_clk_unprepare().
> 
>> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> index 760d4721b2015..655ca0598eea9 100644
>> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> 
> [ ... ]
> 
>> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>>  
>>  	if (hdmi->extp_clk) {
>>  		DBG("pixclock: %lu", hdmi->pixclock);
>> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
>> +
>> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>>  		if (ret)
>> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
>> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> 
> [Severity: Medium]
> Should msm_hdmi_clk_prepare() return ret here instead of falling through
> when dev_pm_opp_set_rate() fails?
> 
> If OPP lookup or required-opps scaling fails, ret is overwritten by
> clk_prepare_enable() and msm_hdmi_bridge_atomic_pre_enable() proceeds to
> power up the HDMI PHY and enable HDMI TX without the required domain
> voltage corner or pixel clock rate.
> 

No, that's not a fatal error.

>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
> 
> [Severity: Medium]
> Does the error path for clk_prepare_enable() leak the OPP vote set by
> dev_pm_opp_set_rate()?
> 
> When clk_prepare_enable() fails, msm_hdmi_clk_prepare() returns without
> calling dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL), and the
> err_clk_prepare path in msm_hdmi_bridge_atomic_pre_enable() does not call
> msm_hdmi_clk_unprepare().
> 
> Because HPD holds a runtime PM reference (and genpd restores cached
> performance states on runtime resume anyway), the shared domain rail stays
> pinned at an elevated voltage corner while HDMI is off.

ack

> 
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
>>  }
> 
> [Severity: Medium]
> Can this trigger an unbalanced clk_disable_unprepare() on hdmi->extp_clk?
> 
> msm_hdmi_bridge_atomic_post_disable() calls msm_hdmi_clk_unprepare()
> outside its if (hdmi->power_on) check:
> 

Pre-existing issue

Best regards,
Krzysztof
