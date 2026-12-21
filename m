Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EFD606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dt/FVnuG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OPBTOBdd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 442C310E93B;
	Mon, 21 Dec 2026 12:32:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A648910E93B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:32:34 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVYK1346479
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=; b=Dt/FVnuG/iup11OU
 hcxrBmu+j7ZWW9p7/nKwftRaG7lDHoq4fY+jMJlaaX9wVolXv1+51DnQff+19NMw
 udlctOjHwPxuuVzFpDNvppGP8nrjNEenzbXBr4kSvWEbLC/xSKLOZmmqOOKCcDgS
 QdVmKfj10/STW+qzPoZzmc46SJdluwZLhhOpMcEsvxwsHh75pdwpP3L0opgzBKE7
 iQbzkuSgt7cJtQGWf4bat4L0bHKmp3vJRQRR8uAhz2XwV5s0RDYWTblF4bFalxj4
 3PogfhwzOtkOJeVgCM2x3duIjHgXiGvvm5ANaqUsz6hIcJma6gvwuARYeKBad+vj
 bKx35Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0ap5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:32:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9524467e85bso33422985a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797856353; x=1798461153;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
 b=OPBTOBdd/IRb6PxzQXWNb7OFiwhp/SjDBoq/qizYPutz/DALeV+EDlWVBDBKA6sd/n
 p9XbInSqEv+PCW16xhcreNFuHFL5WuXy+tsDa/OJTfS0dZVBc93wby19xFMKMWR325eI
 y68ulvZ+gAuDkyNwR00yv2V+xi52Dp9CNE9R6CmVUi9YLzu3ok5tgT2hIuIGP67qmGB2
 aK80Z0eg0SaAXGr8z4r8Ax8byraf49wQk4Oku/BVHJO//bxNGLfFt4pAI9em8ujJfu/6
 F1TO69bwkX4NuIZVR3rb33dIPolBXkQEVmFv48irbq5oYgwXWZPpM8V5aDvZ7gq67iGI
 fUmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797856353; x=1798461153;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
 b=YGIU+LbsgDlKbdM/vBnH32hl1bkpK5B2OvWdq2812CHWgHXcepmUaRnJkNoDpCrf0I
 FrXTd5y687NnsTI/iUonerE0HrgA/zJ3bfVa1oPn0nCsAFBBd+5SERvL0RZ9swJdK11r
 5dUbkSQ/PJjUgY90Lt9JvvJIT/yL8wDbwzR7pWb2TXXcX9e5ENA+z8oCYVokuQJWyljN
 U1+j6x1Xy5czKWwt/hMklQNsPGDb16B0NiF00nMhLLlLH6oETX2Sr4Y/PqZKB6b06AHK
 DI02QIdT+O2eObLgzfpJLLiMM0WLZzNRvK7419vZkzrWlMKAwR2nEn/tH0VC0qVQWoru
 avRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE+UDJXiNdcHdUl3l2y3KJwXraVJxM9wvoTYoVQQ5PEsysBgOHzleaSybAaR9a3KOg/26xN8XG2d/g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzwzvxV0mn2DCrAcnHj1Xr2FUEzWMk5SMI2r8mH2ViR1OBzZGv
 I9CvzTlB0/wkMBeBnbIOuDGP6rHjkZAaZkTu95CFaJREd3rdIejOTIGbN8h7ILBB/Vg2ZqUB2GJ
 lOLo4mtJrGDnnalJsaNssAi4vK7qJ8tisVh8Tp8ElLJYKsyCSkx2B7Nv7rmjfw0njoeGiDsU=
X-Gm-Gg: AZFdTZdcWgKeuRJLWD79iDL7u6jBQdHZrqHmTLGcmSWCpnJAoI9GS9w4wsfLTRUlXld
 Lp6s9TAtzp41Ig/XnUeM3kPjDclTZGSmtGkIu67O6Ys8bbccrtL7Iym1EZMOPKiGLTFXJuDm/+0
 wtsvXLiLmlhjAgL5tOp6GzpayJo4pCb1QuDPWSch2H9GQQ4aNAppDjahYclz/s1CqV48ONSzqZM
 ArAde1bc/EYEFpoEZy1Cm0iXJOWuZXjIGyxq8JrhBJVhwMWh4RdCkoyaTwA4PlkVw2m2VTp9NuX
 LOBuSER5GnqCrVVG1c0ntS5wceCneWRUkDiT+yMA3z8gUnSJYclXynVrUhGKtva7PXBjMuvkY+n
 ZCPdTPxGEdU6QkcwcpMZtUGoARgO8cxpWyYFwshR4rXVvrvlCQZeu+QzCb+tQcE++6RwaBW5eWB
 D4InwGuw==
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id
 d75a77b69052e-56079c9e180mr81145111cf.2.1797856352929; 
 Mon, 21 Dec 2026 04:32:32 -0800 (PST)
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id
 d75a77b69052e-56079c9e180mr81144421cf.2.1797856352338; 
 Mon, 21 Dec 2026 04:32:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f32f0sm172541066b.45.2026.12.21.04.32.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 04:32:31 -0800 (PST)
Message-ID: <f5b268dc-f88b-477d-b53d-4ab1d4a94a74@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:32:27 +0100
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
 <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0sYI1fstt4ug
 51MQiII9PtkEL1eeJiPx9DVFC4Ela/c8cC7mxEo6BN7fNNvYxgG9ekne807I7zFOd2pqnlp9Zi7
 4IrTgA+YHOzKrJ/eeCPwoyWad2bTpcyCzWvGE951T+5pMDkEeBgFziwvyfv1wJkOnpzvXbCxq/8
 0WO0AWk3/w1TH1iMHeq3MP2iFXiRAqv+KUtwn9/39DRbgv19bHmEKXCbbRx0Dj3G47JXQHMgVYM
 /me4tej1khY8s8WJG9y72yOVrtj6NOXONsUXmx3ZaD+t2lRw+6hbSqEujEhy3Gk9Et3Mc8OLQw1
 QTBbUVQM+CdHpxgtwULfPtJ5JJT/ZLJRlFXDsUEE9qT1LeJzWS1Q5+XPQDpWs/AGT0/l4oygQ+2
 dggGTaoLd29uqKkpg2pLkmFqMYpJyMH7gXII/F2cdnPK+tyjY//SKQC1u1N34zMKL7okbG88xmF
 WmQ7MSMP3UzP9Pv7TlQ==
X-Proofpoint-ORIG-GUID: EQ2YnbF9TLQSPEBxI6ZaNqOcRgn37uAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0P/MP4AsNqYy
 Jh7C2qo19E+O0EDV8ofiMPHov5q5m6/zXeUCNRgpm3f0VsCUdFYGVkRadNQKcy3piX3Ghg/LxbL
 2nqJE0hU6RBHM56rQNZ78LuZX23Yk7A=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b291c62 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: EQ2YnbF9TLQSPEBxI6ZaNqOcRgn37uAE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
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

On 12/21/26 1:31 PM, Konrad Dybcio wrote:
> On 12/21/26 1:29 PM, Konrad Dybcio wrote:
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
> Or put another way, we could do it like SDAM and have a number of
> node like this, perhaps

Oh, this series doesn't add it.. it's been in tree since 2017,
somehow..

Konrad
