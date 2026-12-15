Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037FE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvYkl02w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oncodyjr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66D7A10FFFB;
	Tue, 15 Dec 2026 15:10:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21F1011200D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:10:08 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1vxW3493912
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=; b=BvYkl02wFA8PJX5v
 3nUJB3UEhxQRlmUgHPMAeY29FdrFqjldDzmrCLJVNrwHc96rP8Yyy+zCslcMI+Fg
 Gg32Ap55Nw+YJbbC9jWc4a7dPgSGeZZIX8iNyNrv5bj0BH8rfyxxDxZ+2udRtJBY
 UIzoeCaP2HlwEsxDTUn3tyXsBO1jHIRAslAcKvnBtdkeaB3+FrCBakcKvaP4EMx/
 MXtdYNAILXYB+Zs0eYXI2Pwr5+nIME7O5BC6q0B0ZZ1fKqU6iR/PgE271rPXnsU9
 nYgF2r1LXtDICpTxF3aAMb3cnoMhEA2xBTBABxBQ+NRrLYlEg3ooKEWBxdx6uxfh
 PL+7uw==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab2mf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:10:07 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-71dfcd9fa83so69786eaf.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797347407; x=1797952207;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
 b=OncodyjrtdBZmECeLvRdIXPHktKfOW4lqzI28XJSK6B7MqVSUNd1a5+M2OEybSyyG5
 XtAVYefdjLOWtNZJ2mmx08N8aY21IRq74/7IebPACooH8sq69DXRTMn2mIlaIIy16qF7
 yXRuKxcHu+IrOJ181BKW2gDVqrj6wzzeBvOhUexuS8MuJa2k8obIhoOx06cx7XOaGEB3
 kjr2EF6R8g2S96oiCh/HnsjTusQgYETWNt28Rlgwas4/d764/3Mf4UYnDjNHnjUwIi+Z
 GjywAqR7lfdTBfPiiixULP78+1SRlhhMHP2ET/7MMZzCoJoxv+7Lau33+3nm9qpixsf9
 AT3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347407; x=1797952207;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d1JPFpOFg2FuifGrhssBJjkFRIQujX5Vlx5tazhw8bk=;
 b=D0Q3dZGMwdYJJFTixYrDchqyPQNlF4/xqTGl2xRCECZmFfnbLMnyXWrd02hfH3jysc
 ZGalRrvoFlKCIVbm6I86lJzA06jzIS4bXPCyJ/UqG3ktTkHlgZA4VvCGZmXCrMQo7ubL
 d+Sef2xre0z00MCFrKl0XOTN7WAHD5Exsb2KMldg958H1eKQlxj8mJbLZRiFRuLFrLft
 qDx9NU0FBdyo76Zc+G4AMYPxWltNbFvpZ9djInQpvuLf/4ePmN3iFKMffII63TpkG0nO
 wNAbLO8MeFoqZepwi6iBIYkj0K8qhYJrnjjUkOVIThLs1yq9ENs0zKLd8R2R3c8Xo6WG
 plkg==
X-Forwarded-Encrypted: i=1;
 AL+hErHejqgn1p1P9skQI3bPGCie+18sFo56UF6IgHwNj1an7/zauuqQyOUNj6y/PxZLq1R+oSzXiKKjqIs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG7icLjUFKXINb0q1lmVMC1fhF3UsnaYucyZqU+58IyI04NNiNo
 fPjkI0pW3fjAoQSVoaa93VHU8nM4ucvPypn0gllQnFWmJO/Ektk0+mucl4l5COayAbm5nTbNunt
 tjgLApxep534zlZjBUy77QojvLDDez4w+LnFbrNGbH7vqmbX53/731OBtA4uGC503DGgfj3o=
X-Gm-Gg: AZFdTZcso9xM9LQCZt83xL7G67j11s2qyUkfn4SywTEGW3LQRVI8VyMmzhZ35eNW/yt
 JGSXw5jXjUrd07pMm2UHDREI90725gTWt9O2Dw9bHSemU8HajK3HJT/LPPUOHlK7B7XwiFy713G
 VO6Af4qr+nhOD3psus/iJ1+YSdtWrAgdIOdgrzCrzvj0XP+yZBOr1sZa9SAVpvhHpQ/aiTENQP+
 aqiNlyGn1goRZ6au8dakeI4fDebEpzWIP+WKF9tTu6mDEIzk3TGcfw5g7AFIu1QkKDzmNrwTPBa
 ugO2RKQkZU/EkB8A3slbf7lWC7MqgNixYGFKBnYsp9LfgsfdfAgQKIpj9bEw28IVrC8MO8BSjun
 qm1aog/Ikr6n7LlrdL+yBBxxW4NBoGZ3H9kM7J0pxYzza01quPpzxiJ95uPPb1M412qNKYOE=
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id
 006d021491bc7-71e0322b5cemr1087040eaf.2.1797347406481; 
 Tue, 15 Dec 2026 07:10:06 -0800 (PST)
X-Received: by 2002:a05:6820:f1b9:b0:71e:322:a632 with SMTP id
 006d021491bc7-71e0322b5cemr1086981eaf.2.1797347406048; 
 Tue, 15 Dec 2026 07:10:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657892c4csm71293266b.60.2026.12.15.07.10.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:10:05 -0800 (PST)
Message-ID: <8d4f0df7-6173-4b44-abea-9ae7f5992bf8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:10:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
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
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
 Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwmTdow8JBnAk
 4PnabMLTZJ7lO+ec2RzW5UXbAvITA9NH2YYaeU29NFdQhlpkT2P4F9Y2YMCl8U3k2DybB64EJu7
 nM4YOX9H1IaWJ80IJTY39jDOYY538dQ=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21584f cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=LSAq4bDrDtTXHLkA6dQA:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-ORIG-GUID: KtNx7mpqD7J0S0ct9lsH1elKcaCA0aQE
X-Proofpoint-GUID: KtNx7mpqD7J0S0ct9lsH1elKcaCA0aQE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/J0Y8FomYONb
 QdA5PGCxsQ3ur4Kxv49vvHWvNU7vzyDob/+SIe14+C/w54bpR/SY/LIxG/itpBGaekqXLSuGEi+
 8S1P6LPf6jJiIOcvcar8WFCnS8HJJ1yX3GHy73zvUrlNN03wbPsrtpKFUBLdW3t9mviC2ZwgkXF
 QSANd1XYmgJHd8x8J40+GUuC9Yhxuy0wDO7Do3/mHTP9eFJFJrv55l0dfzzpJMVQiHs0lhtPAvd
 7Yqb1vLOsOs5bfZmB2suJMfQM4tkeOZkbwZf0h73Pp+cVaoWt4SuLNFQYCTQf4jj8Y3c2hPgtKC
 /pxrf2fjLyJ+qPL9xWOiund1G1SPMIsnxDZBZtybdXMhvzL3DKOYLLRq9EcvmJ+zLsFpeJml0be
 JhpKeU2q2DW+Q2DIxpcZ348sRReI8rMt3rPc4F3Kv58X/7NCPNfyiXRtS34OrCSYApLzpzQf8C+
 /SH8VhUAx1/rQ8Yfm0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060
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
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the secure firmware name property and enable GPU support on
> Maili MTP device.
> 
> Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
