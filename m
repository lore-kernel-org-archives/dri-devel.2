Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD32606A32E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V6uqepZ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08C4310E948;
	Tue, 15 Dec 2026 15:09:00 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C828410EA20
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:08:48 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1Wj9351426
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=; b=j0ueNoXBJhOeC0FG
 bESI//uw07de2n/tLCgOWCdCytbtHj1ViqkuWhb9/bMKXtiPrw8LfUBrcMdjBNIc
 O0yN4mGWmbsH62CnFl4ZdsgpoRYrruC+C3ddxsdzc2r/bl/txgYWupR/I5szQJy/
 rUYczggZtzrV/O3HJ4kEJFD6Qe23SdnVWehBlMa9j7mE5X9CJiabl64M6t5ac3Cn
 vqcXpT/j4LaxONnh1aY7bALRn+JzkJGhN1M27/S42d94w3VF42Cuput6/EHWf9tU
 2QVhIy0tUxNdUSAfdGTvMw1w6ysIL/U+cPOklktyJ4CGAjouM4mb02oKuHCAjs2V
 qSGfQQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv1b6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:08:48 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-864da3bbac9so32649a34.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797347327; x=1797952127;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
 b=V6uqepZ9FkFpYyr2l9X1Atd96/FlkteKgb9TLMKgE3wIVeSu4iStg6Ae+9IGs/YdGP
 rm1X70lQsS7B+r2NBgKIYNF/8VtjgaLe3Gzw0FWD4ssfANhl3ow3iRpigtuQl4dnFKFi
 Mn11WQxmyi6/GW4AerTpvX9vhGldwoy7HzZqRnNJ1Y/RbHTEIaAmP6GJ1myIQbC1xCj7
 wFJO4Zlrscv0ETfaPrfK7DBVQ2u0jBVkc0lnrFiXar6HEouoGZMNalobFuNjLnK+Eqcv
 H4v7ZA/kj4zMZitxGxPf4D/he3WcUo/p03g7hlGp+0X75DUbP/YPNIwwbNrqinMQxoGU
 f0mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347327; x=1797952127;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
 b=Dgh5AA9+IVDGDmXMilEicX5eu84vL2oXj/thEv1VCIb3QiOCQfGGGJcczhi9sX+XMU
 GvMrHrCvPsb6KehjfXMKpr1fcJomsrHcbuMvZT01kXTLHKPXvVqGAm3bOGZT4haTzn22
 UXQLmSU8kACdeUjhtDn7WdQAfjNGtz1HyMn5MM0RXvfzO9YiZFqYWWWHSjYtpjSpqqvO
 Pjj9stqO6oVs3AyFH0li8xdjLe6++sgB7MnJv9O6wG0Y3o3ylh330R1Y7HV4sBc3E56B
 qyC7e2nUKOPhyOeyXm+guOc71X14OLNW+CN32/IXYlFb6+VyTwOXHDvgKBXAT6iwSr9P
 Wh1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHWAiEptAE58llqzcc5iAK5NmBRJVVZKB0koSVNCTfM4Wgg6anXsBvd/qn51qABA2YLNy+gHj6wSVE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFwMFzlSvERW7rRBs8xbx8xe2G1hujwPRDw42PbbKUr7fX0c73k
 tanYVQ1Z8TgSkvno8UWzu+mQeBUjCKvY+cLLxPyg/xEtlPDR+VYTnCDqyrB6gTYGKGN3586IfVi
 dxidUvrIQs+i7R9Gq7BMXUKcMQ+GSHS+bI0NmDQ41HfbuTtzZv1LshBgP/D8/4VdisxS/0ps=
X-Gm-Gg: AZFdTZdAvTujsqaqo/4aBK0OIQ9yRDbz2eXqX+23t5GgAPEX7KhsxJrBgnGlVn1cw+i
 f0tfxOoSEEU1/CJVGp7tHZ2fbtgzHHm97qek8TfVezExgvK5SeL8r2jSEwZ6sDQ0U6YTQKC9ZTh
 aBnn5BwRqDY18HPqKzhPpnjVrWg5p2hEX+21ZWkYnxHY1HrFClQkicCjVrhcvotnlYmMnC86oCv
 GGeF8Ag4NS0plIkhOakVWZyJlmNAeigxvXzq/QzCauCDD+KjBE6aa3JTk4c3lokmunpNDVcPeeL
 GgmeLDX4m/FeD5o3u+QXKDOl3xnxByWHn+sIpCRMBpZQm1PeCvzmrLGgBPdB4daHY61gP+fUHmG
 M7TVP/I6YMDZUiu2Hakm2/wDQw7RI2hY/kvUEep4ciD10LVV/SePpCp6/zGWn9TvKp9FPUXk=
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id
 006d021491bc7-71dfa0f39f4mr2352462eaf.1.1797347327268; 
 Tue, 15 Dec 2026 07:08:47 -0800 (PST)
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id
 006d021491bc7-71dfa0f39f4mr2352399eaf.1.1797347326782; 
 Tue, 15 Dec 2026 07:08:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657893123sm70835666b.61.2026.12.15.07.08.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:08:45 -0800 (PST)
Message-ID: <45912bfa-feb5-45bd-a5ab-3797c777da7c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:08:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX6Sl+A1XI81Y5
 wDagpBDnH9vSr1znYdgJY1cIaB84Po8R54EnXjviNiNb1AhIWP+d8igxYCz0wjr+LxyfekWHukV
 CB0toYOavs4ot9/CnjU2zOSL4yyfkLs=
X-Proofpoint-ORIG-GUID: wpgEQ5kdx-aMH4STwQIWROab6n2Dm0Cg
X-Proofpoint-GUID: wpgEQ5kdx-aMH4STwQIWROab6n2Dm0Cg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7Yoej59dzo3m
 uOiiw9LWet+z7rjVvSpSUyRF1yVft/4/xSog2nHb+7x7XFwtEIf7oNaV7sfiXt8V5drLXdEEVjr
 SeYX/axqjouZIpqr7no/PSguaGsZi0iHkQJosbHw04aBNZJvwm1QLPWYUMSUy+OcukCdW1e5O1z
 GRB0SRagviPPo3PQt0cizvPSDsm6crro9ZzYtpvcRFNaFJMbuNSaAhv9cM8xKbT33i6Gh1x0B7H
 VH5W6CAdYuvkh3s9tQs2Esl+3BhjHdjHhTOVyg7BC9y1/KdmNE9jXzByEu0zS8fDPyZcxlpk56o
 n6H8WleSn4nnCemw4NI46ATLLCvbsZPBg/2NCjVzZHpQBqDlO4R7p0SbzbxFiOn0QXXWqlgtYKe
 FeCDZGqU4hCj9ubeaEd6FJAZyoCoS/O8ARnBCm7X/QPbffUUF0DtdCj83m3hYEVTpoBtVo/48iz
 SP72VuigOn1XfFGhLJA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215800 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RGxDf7idCGiR7t-Ynk8A:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A850 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 850.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]

> +			.sid = 0xC,

nit: please use lowercase hex

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
