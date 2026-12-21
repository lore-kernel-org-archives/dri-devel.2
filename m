Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B22606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDMCdNnE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E02710F650;
	Mon, 21 Dec 2026 13:54:40 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D14F910F650
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:54:28 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVAZn3464478
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=; b=U9o5nOkdZ5Pp4oAA
 Nur4ZMj61sfgykR71N01QezABPKdxiDiYe/QvcHUIU2VjQah9b7BItwG2X2NHaS9
 ryDzGthkgCQNLCcIw8s+cmT7n5LCFE1CqayqBeMuiMJ7NvjZ8x8cqX8C+p5B+WG0
 /x/VDy9kzucwtC2Zy46xZ2zNT7S5twsEMtHDRTkpBNL9ZQ4wLRppkCpCxKZqj608
 v58Ji+aogt4eVm0yDz4DAyLCZoQ3NiWqrbkII//RqAygFH0Xw23NHlNcZJmgjlCw
 OIqA2aX7DK3F/fvu8r/gGqsYuyNrIJFDpSB/yTMFtSYTCzCVyBbrGXPeeqNHhJ9+
 gjkh4w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyggdr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:54:27 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f1a52f8cd1so175683e0c.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861267; x=1798466067;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
 b=DDMCdNnE/+VkEJs5sZA1q9DNXF0UkwQq5ZlBcp0bhyijG+mPT/o/fE1Cfdwda5VnrI
 Uo/vf2G9Ae9m0EcNKEwpOTgHkIonkILuqlIchnjAKapO3v2iwZbXy9hQCM5IuR2reDLY
 Iuz7X8LRTdv+nae9AnVpuEYv37pmWwUUK2xQT+GR41lz1R6PkxSqgQc2IPxFNebmz65O
 TOXPyrnhxjYdMZp6TCa+YefHAOCsrAa5wtU7rw6AmrwVdkQT3sXf9QEY8/8BXlw4AQDA
 W6OlmNSaC2Q1CSdvp0gL1/BmP7ikbISxzTXxkupsxnuIOKfR1g7Dia+UbqPgNFVuyIGD
 r1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861267; x=1798466067;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
 b=A7ZfyldrocHxcoSH1HgtQ6Rch4YupUIa1fwvehh6awYR/nWj2+N87X1DPfm+/6ghcO
 x/ETtAywzA0LbFeL3z+LxO0a11M67RQ9ZtcxjsNlCuRJnt8Hw5ZBY0aqUedgTyOhwS46
 CXW531KoFuy5m4nQDd7iJXWjL2pBH7uCtljC7gfZFaUbjQTWMKFuKM32xJHobX4wjt+/
 UpufW7+LHCBunG1nEFp4viEuuwbzbx/rhTbHaH+DQRznv//MXrMbSV7WfFqfk5ktX61m
 D7SDqecW0mh2N2leVerGmGmRwsYnWGIV/yRd+s1y4dLQSjACWnfeJhoT5fW8hK6Jlwc2
 f8bQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEwFsz1MdolM27389N/6OsmqKXg8wOD/Fpqcrxk76egNJPPweW0P7+PtzPCo9IYxwagG7S7by2hGus=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGfYVMzw/uAY/gLGfzzvcOcXRU9UW5LJBlP2V8a3LIgVOKK9se5
 3ZLXcRLevO5PD/3YYr2mKJNlAjRATgksiPmMtFX3qQNGFqi/XLa8B5OTh57jzP+Bi430RuWVTHY
 QnBxF8/6lCpoZI367Fe2TMODRpndSRxmBW3KmwCFGvpP0Iukik38QxohtKl1aV/BgLegGfjA=
X-Gm-Gg: AZFdTZeUDhQFenJpIIbfqjpeXAo6XJvj+X2xFa+pEwX6JRRtD9scDchxGS2NJuwpEaw
 FCgvRiFEiCLmI6tQgSoBDA+rs33CbWk7pZZvlosZkFTBLq/bokzopBdCPfTBzftmAHdtpWmcAI/
 LDekFu/c6lYAAsZAesDC+vJbRthE228N6J3pEuwOC+pZq1eQ8mmBHf5ZXTuBgHe0kfDU9Tl9UDk
 CBsOSTEN7jM7FcyjCsbqwdf+OEJ1OGXFBfTC1VCQ9eVUHIoXqV+bkPHfeuFEKirj8jChdCBrKUM
 GFz04XnYRbELlzMSW133reXSSSVyyNkL15pFfqAoyQ9uPpsN9JG8eXUXBxbZsrrmLmmkXB8PBTI
 nlATvHJup1BN/Xw70gqwgLEPHESu+IfkSyKj0danlHemSVvBluY0jxxdnJUW6/nPPq2O9BcEHPZ
 Y9PQXqgQ==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id
 71dfb90a1353d-5f1d88bece7mr1658293e0c.2.1797861267139; 
 Mon, 21 Dec 2026 05:54:27 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id
 71dfb90a1353d-5f1d88bece7mr1658252e0c.2.1797861266679; 
 Mon, 21 Dec 2026 05:54:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca67esm174012066b.26.2026.12.21.05.54.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:54:25 -0800 (PST)
Message-ID: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:54:21 +0100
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
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX5rveZtEVfkid
 8Wh9+ssPS5Po5twEheXE0XkhgYjvjVeo2vshjzBmGyxUqaBVumYl95wwXK2fbTSwgawFFwwgH2l
 CFGCv1I8nySL1llCZNltiUJjFfTB7UY=
X-Proofpoint-GUID: ovogpmMXOc_iYXIx-RGkPpExXi1fja_l
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b292f93 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=h8cxa7mbKYcinOmVvBwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX9/ndJOvtU3ko
 RVJdCdu6776gkL8Kwm/eA+H/K9JGN/O2z/hutP//d0ONCNMGyG7GvEVxl3pAqY9j7iaPcQtpbG6
 u6GNvFzvsTeB6T/fN6ncTXlEaZt/NByxnDALxs1c201j/hRBpUTgwirBB0gwsLZSD76gZS0nflT
 B7faDcT0coW2lZy+zxbYndJNBe0VcEWr+YNxBsDRWI3otV654Va20gxSHtPsRO7hX/b9XpqpSe5
 loEPliB5SbReIHLMfxmqjqrINoL8jtOF2lmWlWehx83C94cj9IJdTrUq5xf6GkdYTadwaUFvRf5
 gvD0NUsRxaXimaFI/TbjykICvRlnBr+ShoqI6PRgTun/T0oIh9hIOYAaOnsDX5YN7/JStCpmWAm
 mdPhyCsenL5Tv3xdOdbe/0ng11k/uYoSSdnNicX4+aeNZoCV8mM//LWxXm1Z6b3f0BQG2hdN7OU
 wrm8yvVXLd9SPMRZxMw==
X-Proofpoint-ORIG-GUID: ovogpmMXOc_iYXIx-RGkPpExXi1fja_l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033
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

On 12/21/26 2:03 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>>>> function 2).
>>>>>
>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>  1 file changed, 10 insertions(+)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>  			status = "disabled";
>>>>>  		};
>>>>>  
>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>> +			compatible = "qcom,spmi-clkdiv";
>>>>> +			reg = <0x5e00>;
>>>>> +			#clock-cells = <1>;
>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>>> +			clock-names = "xo";
>>>>
>>>> I think we can skip the -names here in bindings
>>>>
>>>>> +			qcom,num-clkdivs = <1>;
>>>>
>>>> This should be a hardware fact (# of instances of this block)
>>>
>>> Are you suggesting to update the bindings and driver? Both are a
>>> requirement by bindings+driver currently.
>>
>> We can surely drop the -names requirement (as it doesn't impact
>> anyone) and use index-based lookup (since there's only one input
>> clk that's trivial)
>>
>> For the other property, it seems like there are no in-tree users
>> of this anyway, so perhaps we should just add another compatible
>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
> 
> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
> devicetree nodes for it, as it's probably just hardware copy-paste. And
> I'm guessing they're just completely indepent clocks with no need to
> manage two clocks from within the same driver.

Indeed it seems like an exact copy

> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
> entry that defines the number of GPIOs on a given PMIC. We could have
> the same here.

I can't really decide here.. maybe it's 51/49 for separate nodes..
unless someone else has some meaningful argument

> Most PMICs seem to have DIV_CLK1 only also.

Yeah I was surprised to see that too

Konrad
