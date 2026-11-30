Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD42606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JogoTNMR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZsJfyx2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B4F210EDB3;
	Mon, 30 Nov 2026 08:46:00 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6F7810EDB2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:45:48 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GNQh2449021
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:45:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=; b=JogoTNMRjcBSSnue
 lYsZEmJ6z89sxUYklY3kVXc4nNoPyVOJpJ3s2C/I/yEeCPFCWD4EFgFA0jgC279H
 87xx6aGP/4teAGyVFmX4TiwB+bQ6WWHQdl+8Vj9kA/peGjwdoyXbH6HRn30dnfLE
 3RpSjvfCwR3jPRWIwgibS3STAtBF0eyY11NRQjb9wWRkanHXnPsgdJERlSqilMw5
 8A7VOk2LZS3eVS7O5J+xEMN22Ow6QfzZ+iaCix9fI55fzVBGkNOX9f7C7UJ4QSPV
 3uVfXVogXrR4bKLwQPccpFrEl037ZlUS1AxLdFXuwMeQUDaEF/zLt+T7Ec/pxa4W
 j4zVsw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgrt8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:45:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-89f84753b43so7881583b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796028347; x=1796633147;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
 b=gZsJfyx2WICSYMlRbNomM8BFN2zgbNsndTEJnx8mYYj2dIV58C3yql2BszZeZ/lns9
 u84p/UDCxaSBoJFduFUQFcZ+GOo3hnOYjzVBGOxt4hQJF6UeXrvydSW6NVeJJ4lqNUWS
 uav7VHkyVLfaCgHFmuUVEz//QOmrnij6f4Uxz5dFeaQDK4PDQtZV2SLZTZZ5YLm11JnQ
 0WHuyp8Nzq7yipzDfyzQl1FcRfxn5o9qnovcViQKu8xnQ+4rin3huEnk7czZKnhWMB2C
 ORy4hazFz+jt657RTw1qz5tMWNV/jTxN48CwQc2LorMY0ftuvU3uUP4DfTRKG626KkdB
 POlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028347; x=1796633147;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
 b=hFhzR65AsRo6U2rtB2fGwwayUYo1kHWeK2DmiApZyXwT/ph9pDkA0oF6ZtiZAvGLRl
 EEEdDyiSTeJ2gu1zYdiq2LuYpFOirWSoDcMDQh8wlAVvGFsEAxmUWr+Y8AzW1pNuma/Q
 X/rgoSXXrHAkf4Zi0YjkYR9TKlVCFv6FoVByjLTwdGKTVa2O/cwkMP+e4dk4XXdybLCO
 4horaXLumRDgKb1sq8ET7t1VxN+8SVzlwuFUceGROiwMCOd3CskQll4iCsfgo7CwLdJP
 h/BBpTysQtrTbgeLSxLrthgo5lIuKy95A08AE2t4pZuWuyZwJdv7oxmHqlUtfXKPjXSd
 5Img==
X-Gm-Message-State: APuU4Z+o9hx8jzPyM86kEehYxMc8nAIz6Ir9Pwwr13Y3NN1aQ683R3D+
 jWL5mqfo9IToPQvhBmTHhdgwoo1Kix5JxTO03xFljqiUcze9frYezbS+5160K/Lf+0OA7IhC+5V
 FBzVqkFIMXDM6h3VLCn6APLdFZ+hb+DgLneXKcmZh9iKyW/VNnKgZL3BRuCHkTqwgrTSvDcg=
X-Gm-Gg: AZFdTZeJEPsTdC5IXcywsbbUuwbsPxJ078hAlruPkfdzc/NdqSBQfjaPGSRdSgOtZkN
 HW8JyJ8/bE0SpreFsDr0ttCnmzRQtXGbR6Amce/PrEfcMT4Z0+Xfv4n6Hx+OOkGMgLCA59q5kqT
 Sx/d86WYBzhXNofigQEZ8EJuDWbB0srUSusBlhiVKpGW2xMqDE2CQ40sXLFGZ2U6wuIVU6P9gnB
 yDKfcP9POPWZ/zTrZs4YZV+rpYOWcfYK6WtgNWh150PW9NMy0Mf+I6HubyNZzU4XjgoTe8oV42G
 lMS6VhQv1UDF4LfwKDk/eBuFomg/zu28dLsosMp+fwQtLEIIRKbVQ95TM/qqzTn+ZzIIFBo26In
 CvBAHCqWT/iAht0cYPIAECMwL0IKgVVSjUazzm3tLl6ui4B/T/ikF9hNbixVfeHkBJpvG7sY9bm
 Tnjty/52E=
X-Received: by 2002:a05:6a21:7786:b0:40a:55ea:7fe with SMTP id
 adf61e73a8af0-40a55ea0da1mr13039753637.35.1796028346590; 
 Mon, 30 Nov 2026 00:45:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7786:b0:40a:55ea:7fe with SMTP id
 adf61e73a8af0-40a55ea0da1mr13039736637.35.1796028346124; 
 Mon, 30 Nov 2026 00:45:46 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea748csm16932017a12.4.2026.11.30.00.45.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:45:45 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <e5ea5e13-2737-4e30-9a95-bbfdf02e9410@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:15:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: Add Novatek NT37802
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Jayant Shekhar <jshekhar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com>
 <20261109-jshekhar-nt37802-v2-1-a8e9efdcabd7@oss.qualcomm.com>
 <9b05fd08-7bfc-462b-81b8-a560350f4235@kernel.org>
 <c19f662d-8d04-47c9-a458-838e46521f2d@oss.qualcomm.com>
 <6f256993-24e5-457e-bcba-7bad2defc9ee@kernel.org>
 <1e6971ec-41a1-4195-a46c-d267e1ced071@oss.qualcomm.com>
 <e288a359-8d00-49bd-99ac-eacea104f856@kernel.org>
Content-Language: en-US
In-Reply-To: <e288a359-8d00-49bd-99ac-eacea104f856@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: DZ-AwvhMnhK76j3mpZhDcJZaVdM0iylY
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d37bb cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=5p1MMOlcA_6k3GXvl18A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX4l+yIk2WGN94
 m3oFuj4XRpDFLNLqjmTHSwDRmL4+0wLT7YGfr7bH3cLHAw/Di842rB2nVLn8HS2aw6CWma+1mdj
 7elrvU6lH5+Ap2JUqB0htj5vy2vFPuI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXyrSFzWZjKeiD
 3W4f+5uIHSvJDxRrq/RILvFPVc7Nl03lRPYA2E+L/JPO+GmTUDV19yHZ3dgTH3jorpUdwpNxJCk
 GGDiAVLHMzBhCDI/jMmkHYns4Y91LKhGoEPw4+5EfRGCM0kM/dCmfR1KfmGLoWY/v0kh15FmIwq
 Dwc58mZ+MH2vvYpwXnsjypRH5zi6LnrMqap9x0fA9nMp+OaZdCB5W4P6A5jxAPHUc4OPsZC6fGN
 kxDy+TR86izCfDH7qaC9p2usULJoeTWaSf4PHgyYSbDgqy8ty97usWOOtJ237NHocShsAt8MVh8
 dQILM5bNHk9MZM4iCMiFJ4aHwvfig6GvMWTgsDMglOouY6yGNqTUH5cPx91X9B1X6coMy4ZWwKA
 MJo2UYw5wJOpxkSigLSjPgci/21NGovXvM1wvg87GLl4WIXrJrynCny1i+0w83/T6xaDIYGrfYY
 359WvNTb661yeFg6syA==
X-Proofpoint-GUID: DZ-AwvhMnhK76j3mpZhDcJZaVdM0iylY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 29-11-2026 13:53, Krzysztof Kozlowski wrote:
> On 27/11/2026 05:58, Jayant Shekhar wrote:
>> On 13-11-2026 13:19, Krzysztof Kozlowski wrote:
>>> On 12/11/2026 10:37, Jayant Shekhar wrote:
>>>> On 09-11-2026 18:48, Krzysztof Kozlowski wrote:
>>>>> On 09/11/2026 07:27, Jayant Shekhar wrote:
>>>>>> Document the Novatek NT37802 AMOLED DSI command-mode panel.
>>>>>>
>>>>>> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> ---
>>>>>>     .../bindings/display/panel/novatek,nt37801.yaml    | 49 ++++++++++++++++++++--
>>>>>>     1 file changed, 45 insertions(+), 4 deletions(-)
>>>>>>
>>>>>> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> index 1b38c1d0af68..be318cc84d52 100644
>>>>>> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> @@ -4,26 +4,30 @@
>>>>>>     $id: http://devicetree.org/schemas/display/panel/novatek,nt37801.yaml#
>>>>>>     $schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>>     
>>>>>> -title: Novatek NT37801 AMOLED DSI Panel
>>>>>> +title: Novatek NT37801 and NT37802 AMOLED DSI Panels
>>>>>>     
>>>>>>     maintainers:
>>>>>>       - Krzysztof Kozlowski <krzk@kernel.org>
>>>>>>     
>>>>>>     description:
>>>>>> -  Naming is inconclusive and different sources claim this is either Novatek
>>>>>> -  NT37801 or NT37810 AMOLED DSI Panel.
>>>>>> +  Naming is inconclusive and different sources claim the NT37801 panel is
>>>>>> +  either Novatek NT37801 or NT37810. The NT37802 panel uses the same common
>>>>>> +  DSI interface and regulator supplies, and additionally requires EXVDD.
>>>>> What is EXVDD supply? The example DTS suggests it is something fake.
>>>> Its not fake, it would be something like below:
>>> OK, how is the pin named on NT37802 side?
>>>
>>>>        display_panel_vdd: regulator-display-panel-vdd {
>>>>            compatible = "regulator-fixed";
>>>>            regulator-name = "display-panel-vdd";
>>>>            regulator-min-microvolt = <1100000>;
>>>>            regulator-max-microvolt = <1100000>;
>>>>            startup-delay-us = <233>;
>>>>            gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
>>>>            enable-active-high;
>>>>            regulator-boot-on;
>>>>            pinctrl-0 = <&sde_disp0_vdd_active>;
>>>>            pinctrl-names = "default";
>>> Looks like something for backlight honestly.
>>
>>    This is a panel power connection, not a backlight supply.
>>
>>    Its purpose is to let the panel use a system-provided DVDD rail.
> VDD is already in the binding, so that's why this looks suspicious.


|EXT_DVDD| selects the source for DVDD. Setting the pin low (|0|) 
enables the internal DVDD regulator (LDO), while setting the pin high 
(|1|) selects an external DVDD supply.

>
> Best regards,
> Krzysztof
