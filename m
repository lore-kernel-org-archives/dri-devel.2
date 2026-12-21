Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18183606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THw5xThk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68D6710F5BE;
	Mon, 21 Dec 2026 12:31:39 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D7A310E949
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:31:28 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVBY34068099
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=; b=YLL4cfEHjzsk5xRN
 xPDMB3kT/KJB94BUrdFYR9Ydtqq+Fgf4IldSBtB4YbIbvJgeIOq6twotI38zy/yc
 tpgGXwfwz7qFYepU2XvwjPV9oDP8eJ09KUiTLPccmAA0ENNtNRRO2mZBhDbYOzIq
 msx7dRzJpC/07NOJZGcquw/49NnRszIAkGw5d8ENgS+9SpGC/UU01ZEFBcpr/mwg
 Ry6hG7vLPllpMAPJWVtpKBeS9kAZbHRKEEmXuoSHfOZEnz35/ciLXgzDrPFsMaMa
 lDtq7LgXpcKTzpK9GZQ4FbrxTvxrOeP+HV8K6xA80ZUTXmrotG22d/1JCBfiKAlQ
 Rq9bhA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sa3h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:31:27 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5f1a52f8cd1so169201e0c.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797856286; x=1798461086;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
 b=THw5xThk/q4U1fw6dW4Cdlcgxp34U/I4+QQ0rmE1zcuPEfLfosSElCFp1Inx6bhJEc
 H0dwjmjUdaVEAC/EHpv5lGh2dEAAlJylewWMZvjgZDUXUToeGs7xtw9k79svmXS0o6O2
 Aw905tA9eiAPlHPG1zQEBjMgL64ZqLHmrvOPo1iD3hA4k/VHz1IfpTUI+9x0lqYkQ7V6
 30RRzK5vB5y5Jn4W3xcWbX4Bo06s50oJj1oro6g3I3AF9eG23i0jBnBv3LV6faAHnN1D
 8/1r+yOCpITpOGiPP6qIjVjK4Z/T/GSpwFCR/q8NqfqYKMQcGFEQoadKbiVNjKh7JWTF
 ojwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797856286; x=1798461086;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
 b=jP/Zt3+Xzc0yRi7GS+pVh5iYTCznWXKVoWE6GbVd8UQcrPFmsz2A8WlRdtWDHJ27kR
 l0uwoU6I7t74G0yAsCe9xigocc2liRRqwuO4lnc/a+Od5epxlQR+FhxdpwguupdWbX1/
 8JqGiC4LtPWdpwuFg+ug6fMZXSzBQBR40wCrtk/gBKpXvKpOD1Qh8SxN3CvC5upwm1RV
 +LJHsyeu8yr1ahv7FTF7wlGI3vlUATpzRSYtJ0JmcsgK5F4Y+pRpLIKBUFmoS+nve3xD
 HS4zlG0FtRe8O1Ng5fyjN9TQZhjRCucQMv1XAI9z1xqCttn4bjM71XoheBUHGhd6LnRX
 74Fg==
X-Forwarded-Encrypted: i=1;
 AL+hErE01XDIvVMsdM1Ab8fQcHZAYMh0R9o9v+n4TvUhzkEMjU5hEt2GiypvcrYuBiBDN8MTn1SNPSUG0Rs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFk29Py0vfacUqCFayWuON8Q8m5Q0ak6F3XxOmpV/cq/QbTAyrY
 kMGPCgsGHh5yYZrmGYCOFbSKT1Kh6cBmH8INVeGzMEs4vajreLEjAl/a3YYPqlG9q++ceq8T9Vm
 ipFCZDlfDStkjZ1S5e3pyowsxC/8T3qx8eynAz/JBZD3d1QHS1uNT7onpDVLCJx10lmLDOao=
X-Gm-Gg: AZFdTZdrLNBYZmF0dd3OajtGx371pM2uXPA0V97lXWk4+VCc7L4LTNevHaj3gbyy8rY
 u18tRj0ZsNpVD++VvKttbpLydWkkN4WqtBEJA9/gNOvCmIS0d/Glh4t/mBDNUs3se1EWXmOeYGE
 7zF/ari7/47DkMmTrYQDTgfGb8jrrn3NwGdoD81R0Jq9JqGZIxHzYHYy/AvKQ/+vZ02UERP/xre
 WnKWF62taeFdnQZL1NIqeesoVhHJkzA3pIZuU58ffcjY/eI7uW3agfFGwOC+A14yyk1nH9fWUyR
 iby/PWE2LJRd5iTRGxcLfJG1jRxhFpYpFzi0olD9sBSaPYntZZSErHhIn7qpb3+hLyVfMQtDTQy
 oCi0EPRvV1y5pTWeNOobzhp97mWbuxmBnLIbNO3OUIdao9F+Qwe6TlKLh6ikmCMtr9+EEU0SC4s
 Eh/2Peyg==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id
 71dfb90a1353d-5f1d88bece7mr1483602e0c.2.1797856286469; 
 Mon, 21 Dec 2026 04:31:26 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id
 71dfb90a1353d-5f1d88bece7mr1483538e0c.2.1797856285942; 
 Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65ec44sm164757366b.80.2026.12.21.04.31.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Message-ID: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:31:21 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzxnR+BUl7Ctr
 jYfb5R6iDn6pnNSSJgQZMC6ORcJZgb3Cc1PD7ROPYk0OIPM5P178f+b7ml2Qc4lyxzPX/2xHyAj
 9l4BtMQaH4g8H+bqWZQSWCx/06m246o=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b291c1f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=6H0WHjuAAAAA:8 a=5r7Jmcao08ynBwTH8FQA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: LPgaz1l81zx4As-W1F-ZTJfCrS72WRL9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7WQdors0ncUB
 ot0J8PfKkvvTUJhuu+7M7JNZhjVcskO9hgX2/2HQ241PsXyKiYWGcpCSoxA4hOABYZF9oWcRy1B
 R1Djn9pXHNrd61tUlHv4vpD/5UYa4yN7Om00MbPgM+FlJ7xY/hhFCogS2WaEM+Aa1+LMwF4y3Cz
 5loBRgVXlltlsJO4WQeXZO/wjPVAW+8+Kee+E4kshzP7MsWMeQbQCHxhNt85RzXA1O0WuYyPgAq
 AcC0BST4EgWHiZ6g/TpvN7Ikp3k3MuLPp8a24qf+kbuUKarfUOEf3dWv+BjiSUYLS4KHtw44OT5
 MptlNsuW2sfQIAMM6y6tfhamJbuUsZLygQeT8xBA1w0ZkQnU2+ipUjjW/32PtulQIQw4zHmVhpO
 ncMWUEqVWS18GWqPWcQc4dtSNnEVvI1BENXmnjhJkG663NF2syQeGPXMLS6JmDDIQKgibeQ+7CC
 WcKPTSHupxN73YM7AIA==
X-Proofpoint-GUID: LPgaz1l81zx4As-W1F-ZTJfCrS72WRL9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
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

On 12/21/26 1:29 PM, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status = "disabled";
>>  		};
>>  
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible = "qcom,spmi-clkdiv";
>> +			reg = <0x5e00>;
>> +			#clock-cells = <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names = "xo";
> 
> I think we can skip the -names here in bindings
> 
>> +			qcom,num-clkdivs = <1>;
> 
> This should be a hardware fact (# of instances of this block)

Or put another way, we could do it like SDAM and have a number of
node like this, perhaps

Konrad
