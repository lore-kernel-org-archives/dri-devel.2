Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C51606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzu/O3AK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D22010E1E6;
	Mon, 21 Dec 2026 12:29:40 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41AD410E1E6
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:29:28 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVSk13464912
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=; b=ncr31r5aHr9GJDcd
 tePof219fmyyKfZl+S2IoeppNDYszEvFmr4sR+DQUl23D6DQ8LWSBzsCpdiedkqs
 r+421mRypjUmMAASU6OEvGJq5ZQ73y0lVisB6i/Ji1fA4uSVyGZGPF+KP/LEwi9u
 w5ojYXV6klFmPojfddxkkhUgkuWkhm/1u+6yFNcgzHrdXnqV414mnbLwZyUTp7jI
 onS51LWkDIvQzMwQDJB6uehvoTSaw4HFBP4f2croOAP14JJV7BAr2eLaZhPieqAC
 H0nwlScRB3oSz0zCLyT5rkMMeEAE2XSp6raQcA4v262RIyieP9igtqBg5BzSWubc
 sZoZAA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg84q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:29:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7dd835c9fc4so110942137.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797856166; x=1798460966;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
 b=bzu/O3AK71lxURzjsmDgnTEHYVE6H83P0bwsZkGBr/z9ndpJJvyuB8QRRJXdcsuIg9
 sz1VhIflp0lMwtL97XjV6rWSaDW+hKXa36b9lHnPcpVR5V2poljEOnrfDlBhG3ZLPyhY
 T7vn2c23x3vp76p4YcJ/fwnr/Izm5zt76gQ2ApAjhb65r1niZk6Frt+Rs+I9dX1cdOgN
 Ex8FVoNfhcQgfqoCGPalEDulMG+IffDmE0a+sxinV8+l8W1rRdk85MSEtm4Kidg4iS65
 35eCosiEf0RfN3mDoUKrS4fOUIGPOBa7drFZeS+8h7llXQ4TjJjxEMuSbLEx3z4M3q7W
 Bb+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797856166; x=1798460966;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
 b=nJkL2Dl0Ayousc4zUU1RhmFcGKTR6npAsdQKcsf5rjMm1KscQv6SKYTEOp2u2y4OKE
 7eOZFk/qcKzrl5opRLwXmxhlRc2nhHZ+rZrgpSiXQdHw6JuQIv0/l3YWTKmsuEhDPf29
 xPwIKJwzf3DB7PnezOBEh8or13Cqz+bg3dYEqW+DayXNekGU5VrTE9VsQAjf+aTESJho
 43eeQKUKNOsgUOgqxWwhuJiAiznWXw1Bs+vYTr4p4mgBjjGvM0ihShg9jl5D9iNMHLCl
 ZwHd4fF+8q6ScSu50aTQAvMie+eGoY4+oZaFwSzZu/JQeVtpiEh7RpAOkX+RsmZDRuiE
 sQSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHuTBm7sDUj0z2a1FFbgk4u+whul3TTTUyTGURkO3AD/oIppR/Xk0g2Fzo8h3tkAkcZia/Nqj0l1GA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTbJuDj+tpW5m7mqpqfxZHIAXrjc2inp5qfTvnI87FsOSAKi1e
 JiHZFBYrOiKgVmotxKDcJlu5QL4PO0y8pRMcbt2lI3SSw+fRcOII4ylpfU3zikG0/4hSTpDbgFM
 +Qp7zL1p/GtZoMq0h2GVfEX5fQRwnq3L+OeZLGijGY1kvnA+QVdf8zLllN83pOsG4ULusqB8=
X-Gm-Gg: AZFdTZdF2Hy9J+fwAcd4XLldjBE9BuAHvxQ/MOU+Q/Up0erbO6r3UDSU6eWhhY2Upju
 UMUxxGQb6cE6W4IpmEYPYgcggAowq38UW3PClatc9uc8/r9yR82lAHaSVWyMcCZkh99vvSMy/Tf
 UWoDs83ROXr0snQJ5d/2MA7lSmjwYg47y7NLBgShsQhYrdIqRP2fLQ9EV187Ap10NNTznV51qdO
 s1kbJiLX8bLAjpRN3MqkSp91q8kkcD0zKJmOu0OH4HVWWMPdx2BgxZtSypK8pTUvQ3ITszSHJYZ
 DBu1afVQJ/g6k2g5bB9CGyeovQIvp814hPFpOcRwecmJMK06wrN/E+ZBbkM6aJWw6WqjO/Aq9xL
 jLrH58nA5jmwD5K01FzdpZgsC0KY+yeDNvTJ9W1s/bwt4OkeFRnJ8FY7YWc4t/f0KJWKu57Lw0N
 bLNZYgqQ==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id
 ada2fe7eead31-7dd9019a3eemr1880587137.0.1797856166211; 
 Mon, 21 Dec 2026 04:29:26 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id
 ada2fe7eead31-7dd9019a3eemr1880558137.0.1797856165741; 
 Mon, 21 Dec 2026 04:29:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca76bsm166756366b.19.2026.12.21.04.29.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:29:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXx75ZT/nXULol
 vpsLDdEjAsnBc1K9Zm170YSC8lAY6viYMnUZOXvECfamNlfR+47IPGDahW5rqupytU/o8aUzEJL
 61L/tJ592vqLIC0Hd+p0aFvBednXkG8=
X-Proofpoint-GUID: bqyys4BdB9HcaVf6KqgI1sHrZzET9D3z
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291ba6 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=PxcQtNsWjO9aFy6V7pUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8SmNiYffr9bs
 ly576AeEBIU7DeQoslkw/AkFTk/r1yv4pRmoRcEEhYh0CjoA+oRRb1aQvLEK3eUwup8Z6mxfTyU
 NhMcCdNU0wV+bg+C95tP0iQtN0ZRbTpPd7BEU0NyuRsBmlT1WuX9NuDzWBxJ8CWgaEHlkKHBtF1
 10RV1luR9zYl91YDGKa310gu3R4isros2IQWJq6XTilZzOwpOe//9yiGnQrPX0OCptNvYpBH79R
 MpdAj3C/eKqQytAYYvGEU1d4ZNROU1YRLhpOgtcMeKISmHuQ268HlkYN4xUOdIpsLgnJ2keSHUD
 Z1SlxtL/mSYbpZCUkTWopGMHNG5Ys8jwKQbvrzggWnwKn7x1q+UoiOpIRFfHAmshQ5KBqZb5yhn
 Nw7l9NpYD3fkmwXbOeAgexTo7ywGV39PjvPinXqObTacH7SKIpQkInCo7iBmY/o0PEr1FN8rKqx
 XVfJk5vLZKXl0P/Xmrw==
X-Proofpoint-ORIG-GUID: bqyys4BdB9HcaVf6KqgI1sHrZzET9D3z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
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

On 12/18/26 5:39 PM, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> index 565752af2204..b846af3f5ec3 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status = "disabled";
>  		};
>  
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible = "qcom,spmi-clkdiv";
> +			reg = <0x5e00>;
> +			#clock-cells = <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names = "xo";

I think we can skip the -names here in bindings

> +			qcom,num-clkdivs = <1>;

This should be a hardware fact (# of instances of this block)

Konrad
