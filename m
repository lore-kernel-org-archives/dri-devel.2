Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FC7606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W41TnGSz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzDYhYL4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAAAA10E4F0;
	Fri, 18 Dec 2026 10:06:02 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F38B10E4F0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:05:51 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q7nK3189162
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=; b=W41TnGSzEDlMkKuq
 YDdSaWZ2SYwWqAZAHj5vJZJjJ9KMgono6w4UuuG4Pe6Za9QXufYRwTA64+DCnjk8
 4wWNw8amg126smUQWYdDb+Gv7f74UUJx3cI3parI5l/Li2Cfs3TMR4yb6l6yEA0C
 hqcrXOR4x8W0RErzGL0ezapheEv+FqrZVmkjPp3SPv34lcgTaEskdKBUtjmIvam7
 LDdkl4sT/6F9+IYOQUOSG0DAI4pQXbsT1v5AiD66+3G75/478z1SkXWpRhJyKGyC
 1ICgH9KRu4JTXigfC7ZhuzS9UL8VboSzWjL+QPCNua8wlTO4wsQ4sQVVY6Pr1OfF
 d98Q7g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313nrp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:05:50 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-cdb8c46e240so1330582a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797588350; x=1798193150;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
 b=KzDYhYL4RdeLy/C91yC8nVdt1T/AdXIksh0JuMddGxNc2InXaUfyzGILO1UW24fhpg
 W6nE2/awRe7O5DRaYxCm+kQKt0vF4lbL6cSSncrDexlzy3quRdPrEwFP8TtQZH1GXYB7
 BazAX2Hs36yBwfSaDAeLMQbweIq2jWSziTiALGBz8O9usxAV4XTUVkt29ZBpDreeqHk1
 J5WQk/RSMSwH6Af49wtGdwemSYo6WQY12YFqv2+56acbvHL759dftBt/SWmypJShRsnH
 97jHErar20iF06DvIYHV9IpHG5Ho4APSZdt+4Qc7JD0nurJT8CIp3apiW736mWOZ9rSF
 jr1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588350; x=1798193150;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
 b=Ln/FVOhsnWSXLGwpqp7JRVnDwEdak+nf9gSw4FmcPjr/8Y6MGx01afKgXhVm5E9FhQ
 ticPA+ZGDiAjIqrXdMmo31Jp7pUZWi//xxqKkOrXgrLatVSgDEZiu5qLq8SuMF1S3NzN
 VhfoseNgqxQ4c8+xS35M4TeZOjABbZV9HUztYSQOS+fVEuzDZrWvSBY4jXR/HzSqrj5S
 yI5DobGwJF3umN/lGbAv1subXXwr8lyiCzF3bhbnjI4vjVv3N55cmYS5oELBIP1rwNuG
 anTv3FCmYcCdOmymrkTDulvhjFGg/OvEpBk9mQ63J4Y7CHCux+tm1A1ix/osnx+TTlGq
 u9nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFdvnN0q/wu3a8XwXJyTakq5vbsNJi5UuwfTr+Cxcadv2wSjxlxdr75TB5izEomPPsfGbW3N+xFV1U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF810VlGmZev1pU+CnRpQdR8JmAVloZOvSAdiDlWABKGAZSJN70
 2smQ+oqcagDAar2FI9cl84W/v2SZUcvpfw9a0YpxoV0FpX1uGw321Ir4a71kazRaLhwGI9GH/WT
 /nX/0VD05VDVqixw/HsGhAgELju7yeCmqKM+S4WtsVaEBRWhGz0+6iNDqrDnUKKHQLO6147iV6q
 RbwYw=
X-Gm-Gg: AZFdTZdxYzsv7hoWiTffjVMYYtIAGw3h1zg6OWafESw1dFuF0DF3ibcJMFBjUtKNb8y
 MoVua5a8bBtg7upZ6/k+9zkJxSJF+7aLivkegjuI/Khsp/y6oQ983qLuYhTjTSZMLX+J8zcbDsp
 MdhDdJAEPYKVMshSMnl1o93xJnB+NpG56E327uuhRpIfHAHeDEEtXvejH7i2kKlzt/NekQldam4
 1vU6Jz3tUdyNSv+BFssSzx/ajAdVVsNpuYLQOABqyc1xT485GymGlATr+BU5KWdY+MfWmdamlMK
 rwV9d99ux/dlqJAll+Ps2z23GMLR1SWxTx8jGzNlX+ierdWaFGKlgRmLnTDv0R3PixhqOP8TEUA
 qGZH1fWNeWJcuS48fXTSdoBRCPYoCswRwF7aF+bHbqj1SMm3hSilAADwMwou6uG3NbnyJ6QFRN0
 1178Cg3CT5Sw==
X-Received: by 2002:a17:90b:1fc8:b0:3b9:4cab:8d4f with SMTP id
 98e67ed59e1d1-3b96faddf39mr3847809a91.3.1797588349606; 
 Fri, 18 Dec 2026 02:05:49 -0800 (PST)
X-Received: by 2002:a17:90b:1fc8:b0:3b9:4cab:8d4f with SMTP id
 98e67ed59e1d1-3b96faddf39mr3847779a91.3.1797588349066; 
 Fri, 18 Dec 2026 02:05:49 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934e35153sm21066768a91.1.2026.12.18.02.05.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 02:05:48 -0800 (PST)
Message-ID: <87679c9f-7e22-47cc-b60e-57de9bbda4e5@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:35:36 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
 <20261216-enchanted-taupe-finch-ba0ea1@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-enchanted-taupe-finch-ba0ea1@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXxGFu2UJLzk9T
 6ooADyZnMZwXB8zLfCYtWgpBhS8wL4V9KHqzliIr0jEu2h8NleWMgxtfswIedGdFgVAy6P0xQhf
 Se0pjZdDrFu8biVRC4FrFgNEzLEmqDY=
X-Proofpoint-GUID: n-ohwQ_-XRec0hqHiAvg5Sd2AR3xdiqG
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25057e cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=c9U245X7f-HVncaA38YA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzJlUTlfUPy7p
 yG2MJNDjWXxKvXc0OaZiSoiuEHcsek4pGcAtcH56AaGw6Z+lyfbhfoJMhKH9++5ZlBt/qgxYV8T
 /UG656KgYfH+6157c1QKPoS/kRNx353JvpgB99LU4aKHcfVimNNgZzdV/8V1G0CclVBuQH7GHG0
 v5YPNcnY9GyiH66Y6HH1qYBNZk/rDKGqF3FK3kB/K+mPtShA5ujBoKIHGuG2zTo25MF/kVhHFl4
 BrxR28lxxBsKnYDOM1Adc+GizVFdGGKPU2ulr1YIFmpSzmEQU6Gwh/GNcCAVMnb1w105ROx13v4
 RUkvwP10vJe3cPhWW+/ZoBNSdN0CI4oVCruWAxVqnP/rr+KqRWCjseKlfAcQmiRAHPjPW5XzRVP
 VB3MQ/TmjriuQaZY76H/8ZVEVCrTPkc0j1Fgq2DTx1KVb4tFoJmi0phT6fcjx4y6UQTbcXREE4z
 5mOLivEDk9XHs96RdCQ==
X-Proofpoint-ORIG-GUID: n-ohwQ_-XRec0hqHiAvg5Sd2AR3xdiqG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040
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



On 12/16/2026 2:32 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:26PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Subject - everything is update, be specific.
> 

Sure, will take care in next patch.

>>
>> Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
>> use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
>> compatible as standalone and add its GX Malu power-domain ID.
>>
>> Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> 
> ...
> 
>>    power-domains:
>> diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> index f32dade67cf2..1d7de06fa0c5 100644
>> --- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> +++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> @@ -9,5 +9,6 @@
>>  /* GX_CLKCTL power domains */
>>  #define GX_CLKCTL_GX_GDSC				0
>>  #define GX_CLKCTL_GX_SLICE_GDSC				1
>> +#define GX_CLKCTL_GX_MALU_GDSC				2
> 
> So you should have a new header for hawi.
> 

Sure.

-- 
Thanks,
Taniya Das

