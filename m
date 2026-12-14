Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0D5606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQCGUKIV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zhf9Xvf4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7044410F724;
	Mon, 14 Dec 2026 15:17:09 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B823710F724
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:16:58 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDjraF3671859
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=; b=AQCGUKIVDV7ab8ON
 ZA47O3Y3ejaAT4zv810IR1uEaZHpy9ZcK9kSLhBgqZtxulXM9rk4H4eAm7M6ND2o
 MlEaz6nyKVR3muafEuLPt2E9vp2aaMLrL3xi8LF+RP4vkNeX+QIeJshHLykG7moQ
 gwNW5xTPTF/cz1oe3TpZvDY5f++UYAQh1YFh2v6B86QifzzWlFkGGyN3v+EqDK1z
 d/XjWq6YgAsw/RsTRas1g9kuxnNo562kLRSk5+Y3J+p/6cmXNqTQaoLL6BXMDdIe
 9frMHtpxFpjA38h700iIbK+1D2YvD1sDw2sQ2HxY0p3HkhVeOaWIMnfVYRzgI42O
 piCFAA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kry5h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:16:57 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7cc450e6e1aso137394137.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797261417; x=1797866217;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
 b=Zhf9Xvf4LEZMWBqc3NN0Vookf2rv5DMxBMb9LtBvya9si2/qXk4SAtP6ZeZVBcF1jS
 MfDMUiHm5qoTd/jV5oWdH3rTgKa02yec+Pbg5pr+F6+7ydO9djpt8giBZcj+cyDaOntg
 grHxxcV/k4Y2w2bOel9jsbrNOkYKEUJaHt0BG6i1gG+tX6+xAVSdC/hnd5Rh/B7eCJrU
 cHnlwPSgNC7m4Rt8JWUitt+hK0NM6zHuEV34yhhWAqksbrSZu0PEMcbly+fjX+b9XC8b
 G9JDYRCSiLHmVs+hYrMguuVld9WJ9229noRiE6qiCqwdzipO9o3OA5qlXH9COaWhW/NC
 vswg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261417; x=1797866217;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
 b=W+chCKPaUTT6Gj9Gcr/ctJMPNUL40ijK9t90Sngv5cWQl9xDqFytUARQFNAbLgUmGn
 /3CLoEKGDe3Mi8Awh5w7C7LtTAvqxa88H6q45riadYnRp2c6hQiy7u0Iqo7WKwYVdTfB
 6e559QKzIbfHolk5EM6E+jZ9ZxH+XiYyPG7EcPygKQiSpQ3slh1nEEsmTWVvprg9ejrA
 K5gfZ3oQto39K86fuZy6rwvvrReYntV8HMQZbOlGCNvsmZY0q5SeUKillx5MatlmXslu
 sFH8Y3/Rzj8pyxuh/VQzcgWpqjCmpB3SoQ+4f1dkz1wsL9TSsa477kUeQi3yS9BPk2iP
 s0jQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHe17rwVBzIV+DoGbbajrqigTz7OjscSFXHV1f6v/xHtkdmPZZT+00Ug68dr8AQbYcJBy++cLc2Z1I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHcf3jZk3/KsjWBauMq3eSl3j3suF2BoTNw7SeK38ZASNqIAmwo
 ZU3SL6ob6IWcMQWfOZFlY3hqCQqr5PA8q5R/eAVSg8+R53hJYe/889g0Pl2vtBkidx1uY/cwuaV
 jcL1f/L4Tyhp9Fjqorq4ZCBhoIrw/8K/MoT9p0Ve0htdjYVMtKyu3o6Aj4ztDwTNS9KrIUqM=
X-Gm-Gg: AZFdTZe1XCzNjjIpMPVMGs5QmI9HNDGQkXDAWfVrx0uRv2fGQxydgX6f7lHGdwa6S6q
 RaPZ5uHc1Rj9RhWbetT/EXR938LqpZMgRS96knKgkmeQ8BGKoc7x3BuMVNgIuXdPnrlH0FOW5Y1
 uJP3UTodPugfLEl6FbWL1Mb7R4GKKISYBVIcDyAj3jRS1ujMwc5GHu3rc9jiVl43QXPyKjGeAcu
 6gMfEV5h0KFrqkAQI3TDM0JVJPcKQm7NAt0Nk+1u48Xi3qdpG0h1cDUgPKs7tuRyNa+Ow1JVAeB
 G98t6DaKGyEMQNfRM9ylLPmHd9cRKUpIUavNs0kWFIQVSCxKTVIn5Pi7ZDxP4jWld1CYAX8Wx/+
 pWqNIWBTV4XSFgal7ytT+2k8iqPiKZy1UdbbKVJGTEn6Ioo19lZlUUMSPAobOJN5cruPKJ74=
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id
 ada2fe7eead31-7db8728481dmr2932582137.3.1797261417078; 
 Mon, 14 Dec 2026 07:16:57 -0800 (PST)
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id
 ada2fe7eead31-7db8728481dmr2932535137.3.1797261416535; 
 Mon, 14 Dec 2026 07:16:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40e0fa309sm2308782a12.31.2026.12.14.07.16.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 07:16:55 -0800 (PST)
Message-ID: <9db844fe-d5e5-4536-8414-2a3026008a8c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jie Zhang <jie.zhang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX0UO60ME95h5C
 VPDCII/jQJ4ulIz2vXb+/z5Ad1Xgt+qeDWXm148yrBm1V2JjKQ1ENu8qIesSe2eKBV9n2DPOACb
 POywrAkhHjcD25fa4Tdw4M7veHIa6J/kg5s3iVZ81hVJJ3JhZhN/nxcTk1s7AEXqiSD4nkpRlNO
 idzbQVYm8hJxKWjXJcc5Y1AExBoNl9EPk1gpBUVw16VGXWh3MlxoWFnmbxEh3g/zD+scYKt3WU0
 AkEFsascTCbRw1sECATLdlpc3iuXRrwQEgVcOoEq8UVinHAvVQv1C4YiDpIcO5uWMkVRAfE4Gz3
 gwbHewNxNPjTvDeTgxZg+ReJUDstVulcGwBiJvzzqzcg2mVyYcHHCx2HeLQ0xTrFQY4VUbyy5VC
 vHswLfmRKQ6apsM/9IVVYzxgn+DdQFjobfhIJURq25uVKpIaDK6OsxsbzXLVqUH5czMT1A1dP6g
 mXvwqa2/dbqq1IXQazA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200869 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=urIq071cp555GTyFKW0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: h2w2X5xwxgvHI53SC1xJZ--1NJOqMPAj
X-Proofpoint-ORIG-GUID: h2w2X5xwxgvHI53SC1xJZ--1NJOqMPAj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxldBwlx0T/MC
 uht0HAzm6j8km8EQFDG+R/cnXFPFIRv8obAkkW4IQDXyO+96obpBGdnMgA3oGdf6ReVGipLVoyW
 hntATEHghtn22WPvJk0BnyjmfOw7AV4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060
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

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
> variants.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
