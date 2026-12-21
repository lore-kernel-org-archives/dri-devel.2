Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F60606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJUsPn/F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jnnROjDY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0522710F5C2;
	Mon, 21 Dec 2026 12:36:08 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E24410F5C2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:35:56 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVJd52349975
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=; b=NJUsPn/FOhFPauOM
 sO9mglGq7sbEgxC0Y9gPreGazAYwpfzBKbA67mwwYevBGzAFB+LJeThF1HuvCX/5
 dANGHfbKNfYhi8mbwCEf9SsOtR6WFeBnyPWEUuMPlVH49CMVjJSb3kyH6C0FsF3/
 oUBeoQckKbUtRK9MSwiscYsp8/elreIephFBoPgSej0ncoZ+PL4wvO49qFOGrMOi
 gYjNgT3ykYHzFBhG3f4bgsTbC06S0TNK8z85JA993iR6Tq59PluRie1ilxSougPy
 Tw3mTxTxeXeC5L3/laYNXd+vQ4+x2gAXmrbr2Ruy5Q8TyOL47Rs4EP97SF09F5Ac
 jrr68Q==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j96ku-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f1c573ca4fso195601e0c.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797856554; x=1798461354;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
 b=jnnROjDYqb/GDqBaMVyinkD7G3QFaEhzpqpx1ZRS+aosJLdsl5KWcUqgThb7CY9yK0
 XvujrI0cFLeyJSKCqyy1umpEgc78OGupGEIMFb/dIjtgwTFK6AltJk+Iii4XxkPtYw/o
 4Wm8DgZ9AejAoO1mNouuqdP7ei40is5WH443pawAVtB3fh153tfDxfSDAkAeNuagUsGW
 9F55vcKl350qCMlYQYM59WVK33s3RqbKunQ6oFaZLQ6bSu0RNpri1XTLeGJ7qWEyHb8g
 +PKIHicYXx4Y3kKlM4z5fApdA1wuKNoi6C09W/4qbd1dtK52N+VnAtGZtLkePKv2bYaC
 gWIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797856554; x=1798461354;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
 b=Z1o26ymGNwj/627QjZjkyvIw5ptSN6oYp27XPIbbdKg5ZCET3APXhjX30h6f72s786
 XhFA7yRhr9WOwSF7r1vcFsdjqtAESzdCBnB7DJGIiCuNBbn+N/Y9EBonTXeCwmhsquFO
 EYRFTIcWDdNgLiqg7sfV0x9pplh+hBGmvWKux3al/qiRQgqUW9fCg/Xm96Ich2ShKWpu
 I2/9x/TNbogIAoACQ/hq5r3pXaUDE+glWu+O5i/PE8f8RNymwbJWUjZH1iBuDX5O9Q63
 nnHHMcQNvBt9XmHi/bQsAESiwv35o/6qw/6oIZPxg/Icm78g2KcFHFJXGgAPmvVKq2uK
 iKJA==
X-Forwarded-Encrypted: i=1;
 AL+hErGa44Io7BLO2fXUZMSL5zKzyZscHCRWBB0NILAEQfO9A/WIwfqxI/No2N4DnHmG44SRCIyJQoMMNwA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHN1ABwxJy0maDHYpqS+vZTvF7LlTciP/PTgDxOASNm5vOvm8zT
 LH875zk4BHJKhftI4aKKpU5YvGVaUHAk4tFRH65+hahD1XDann2f5PabeTd0E0PoZ8l0mtwSrM+
 SBMr+TuiGmsAruPTA24r5wX+KAOKm99/gy3EU5mqRDjyrU4ggZoVc1x3o4QwKG52G6fmSZ+o=
X-Gm-Gg: AZFdTZeQ1ReU9xTnXX3pik+JJ2Q7jxCv30VLsAlYOQx1DuTu590ADWGu2mY5SD18fYY
 wWRRuSI28AzzzUc5FJATroRZdbGp/nwZqbgfhaEsglXf38K/w3fPQHPApkVFb5pJK4qEH+t2kVz
 ZtO46EqmcOj6pUk7S072OTrW9DNdGyu13tEPRh6Glx7ojqcZFXM8fsP6DViLcvqHkOXWY9ojZ/q
 uaUIfitcAg35yzP2kvnCTOw9XKyWOTrinkx7KdAwg3mYKe3xYex11jretYri5sMV0kWI5o6eHB7
 I9FhKb9d3xG+ewIk/iHCNzCeCtHhAEuoJ7PcdFSkp2yrgXuF6NbK1tFQXM0qMqB8Stht3nJqJHE
 dFr9yxa160DQLmugX/OR7P4w38DV+HvhrHTx63iSw4PocYyGinWZyepk8igLXBkXU63SQIspqlY
 0WWFaUcQ==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id
 71dfb90a1353d-5f1d89af037mr1626187e0c.4.1797856554151; 
 Mon, 21 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id
 71dfb90a1353d-5f1d89af037mr1626161e0c.4.1797856553709; 
 Mon, 21 Dec 2026 04:35:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65de1bsm168416566b.81.2026.12.21.04.35.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 04:35:52 -0800 (PST)
Message-ID: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:35:48 +0100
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
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9Y0x2J7NbGYB
 YVMhPlwAD3F7BhxTMjxTdXvOcYEbjoIdF62ePpUxaois/6ZXz4WVCFKtIf8fntLSt1+h2ArO2XX
 reyAcZ0+biD/O5yZ1BZHI1Na5iJ+EdU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+6/PvaLc0dZ4
 eux+KszYdZBZmfoE82L7U8tV3/Yp8Wz17k/tOsxf08TuLrTfLFhfy+yBssYUzP2tR2E3feaUo11
 h6VRZF4BVXDKYoYebtHXiHVcrXlA9X/6Yvao8i3o2yOU+Exn8X6derC5Td5ISTqmtLA7Or+IIE0
 /cR3W2qv6ZxpduAQn8zfs8adNO5Mf2rIj/TkQru0kUggzSyxq+2z/AcLc+g2Ci+MH67XjLBLTUc
 DRc4KG58lxqEFwHpIw8/E1sf6GsWKmAku8mO3hvr/dVphlPv9qjI/FuwQBeDtdcnfpTQVIgg7xL
 mvU+AdBnQQxOqfgXJ7k+6ozuI4osxgbfQ4wt0ry2VGlkROtcj7bqucpQj30At+AYtsB0dmaOCdJ
 C71mIY3mSbFt+FmjGdNdB9d4RW7p6xRgb+ARUUkNyGLM+QZQCinHTNbX8jl3apGA07eWA40q/ac
 6WbkAHaXIvm7PQtAwOQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b291d2b cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: jbWndvPCU2ecsZYO0SzpBJBg95UqEkqh
X-Proofpoint-GUID: jbWndvPCU2ecsZYO0SzpBJBg95UqEkqh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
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

On 12/21/26 1:32 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>> function 2).
>>>
>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>  1 file changed, 10 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> index 565752af2204..b846af3f5ec3 100644
>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>  			status = "disabled";
>>>  		};
>>>  
>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>> +			compatible = "qcom,spmi-clkdiv";
>>> +			reg = <0x5e00>;
>>> +			#clock-cells = <1>;
>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>> +			clock-names = "xo";
>>
>> I think we can skip the -names here in bindings
>>
>>> +			qcom,num-clkdivs = <1>;
>>
>> This should be a hardware fact (# of instances of this block)
> 
> Are you suggesting to update the bindings and driver? Both are a
> requirement by bindings+driver currently.

We can surely drop the -names requirement (as it doesn't impact
anyone) and use index-based lookup (since there's only one input
clk that's trivial)

For the other property, it seems like there are no in-tree users
of this anyway, so perhaps we should just add another compatible
(pmk8350-spmi-clkdiv or what have you) and not require it there.

We can then probably drop the generic compatible given it was
never exercised.. Krzysztof?

Konrad
