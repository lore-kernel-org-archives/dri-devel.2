Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2E4606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hz8wpX6K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8757110F47F;
	Mon, 21 Dec 2026 09:25:25 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A1A110F49B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:25:14 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pG423785008
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=; b=TQsLnjc6AUTW0MNl
 LMAshnuypUGChTAGod7MhMxrTnV2wbOcgnxnlw6T2elj/jBC4bHmP0onD4XcJ1Nh
 DJ3IMnlZWrG+ixZAoJhGd97xcJ1UoIIlL1tyXTAD2cmIZUcNU5AYU3Aja3x+1u0t
 dl5sE09K7khA0xWzgdJ61o0FqVtcypk2XokR7hapdEjYxbHaFH4du9wwpSgrEP1r
 jDNCJnRtsQzeaZUJJtSyXcZFJonLbzgjnpWzfZt0BUjQemyHw0x9vZ3docJc7dDu
 uYQmQTInuY3S261NIYqyKSR0Gd2cC8+3vCdlUzomtM066rwaGpVtNyNGjp00uOs4
 j/xH1w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agk8a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:25:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5606ff1e0dcso3758051cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797845113; x=1798449913;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
 b=hz8wpX6K4lkn2F/HjvqtBD5M6wIft/WAvjzAS1AdnS5Kr5UtNJSe6F/zGgS3l0zYzM
 FpO5bDkAJqpSQkxpd53Xd4o96m0yNRLfc/GuIi21wGt4kB3dZqBTrBnHE6hX1FKwCQ0D
 UhRnnWK7/wH/I/vp767rR4TBX+n7B/8S3tMgKWiw78ElktYvGfQV9iaHtMQHDjAtsuJT
 wi3Y4N41E7s1n+e6c31Bz3OEooz1qHPCJuLs1sg8AKHc2YtlQ/VgniKunRKr1Tb9naKS
 5+xfznKaDos3rL0pE9mE7srvBeGBHohPSHXJ6Y2df6bHVldeCaQxf7pyhLDyN8WhcVeE
 lgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797845113; x=1798449913;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
 b=OW4Dbhi1CI7R0Ry0BPfhQ3DhRYyUge5XCP0nPyGLN1qjm43tc95X2jSHNMco/9mRr6
 rjqNyAkCNP0gTUegM8KKcWi+e1tbRn4hT4M++u2vgALlBSTL/4vn2xwzOZ8uYTUnKjv6
 eYJDpMFPp4VnMZJMTo9sfRUgA7jq6y24hFk80T5yCJnrvzbSv+II5Veql/Tgivon7+6v
 q94qK3fdZeCK8JgEcE3g+qgndG6glY35m36xgj8xE8fAaiG4k+O8JZuihSqCkT+FCtoQ
 wXzPVYaRQXMBGb8ti8aB5eWHMqhKwbG5gYrnrSFWTyJEMZmqLkswGSjRIWRdV63gfOIa
 ngnA==
X-Forwarded-Encrypted: i=1;
 AL+hErFerkkgTDoU3cqloKasLztGTKXjrRv/BHeAfcnMCWV9ZJG+MT2NatLEgGairp1vsBGu1xG4W1tApL8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEmV/LBKHOwOA2XHZL0/X5dfRNc9sGLeF6CvkUEgMnRZqAJUWkq
 vro6QQs34GmFmHY/1sDf9SiBuji9DADJRZZv4WsoenxYaNZwH4O8txv6OC2oNoZI/cxri9Sm3uB
 LRssj4AxfCjXVVTvXILy9aGPZJY4HAMOT5WnV+cz0Hq0909Dv60my5YZb1hIjN5I8FUBVmrM=
X-Gm-Gg: AZFdTZePmNRO7rmAq80aWJi203oFir3r7FC/RXbJfUYFxBGahLJ6Wgd1Z2dQ/H8memO
 zQXiv4wLuCupVgNk2V8YQnea0IG5ywR/Ckdz5c1JOh1UpeT/cw5cp8X+jHho+5Ue24am4/eXjQH
 +j1bjnR+jXNuh/3tsuqrWTl/6VaCuT/rsYsFKPC08Hg8Ufel14Z9ruqj3yOprTlozydjYwQDqsk
 GiRThQuRuZVHx2d/PyXjW1Gv0BeCn0yR6yZeUyaQ1lj6G1l+BHiEjGxGL28ycSsLDEzIhPFM+l0
 QIWWTkCa+0tPPi68aAcpb6HQvT+23CAH7da4hGWHBJZDZ1tS34mUevs+1HAEGKlYWqj80jaGP/K
 KeJxbwr73hKzJrfRr9V+64oqn9D1N4zHXvMMFZhqBeu+tBr0NMecPTWKM3LNMRBNDe0G4oAXuMo
 Iwj94VcA==
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id
 d75a77b69052e-5607938de3amr67165271cf.1.1797845112756; 
 Mon, 21 Dec 2026 01:25:12 -0800 (PST)
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id
 d75a77b69052e-5607938de3amr67164691cf.1.1797845112130; 
 Mon, 21 Dec 2026 01:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca754sm159966166b.20.2026.12.21.01.25.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:25:11 -0800 (PST)
Message-ID: <1c9c0474-806d-4d08-ac75-a54fc7f4f836@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:25:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 61/70] arm64: dts: qcom: msm8996: add CPU cooling maps
To: dmitry.baryshkov@oss.qualcomm.com,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX86HQtQL2k5IU
 2MrH26VdCJcWEXXqWIZBEbLBAiHJsacHPf8qmXUF8ZH7JfqLlCDmKt+4AlhXnqh7L1CIRyRyh3i
 2txhHJsqsgxgYEIOAcv6nJkCKK+d6G8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX14XJaiWPIE7C
 ZJfdKYh+1MrHmXlgizxDUS9He9V+RIl8NvbxuOEP9UBeAM9IUK9uThlSFm/ehivYpGkIMSUpHOW
 FA7fGoRpXcPEinX4ctJ8c2T7FRuoBFkNLXkaM7J9uOubMQGd/7TxiNu6jmfXeAnaL79iDfM0S6m
 /uIerQyofRx8qJsnrk0kkFyznRJ3cf/IWmH9OkVH9ISIY+wWr8eZa5GtF14Ox2xhwS1DrczrctN
 qTR/dyP3WVFM6g4ONs/xLd0uui5vyg73gEdY+BYj20ZOLPbijMznsEBTyJO+33NiDczou6XknR2
 7mHM9lyLig1F3eF1WRJEMLDqeiPmY7X7QH6ccRMxIBXBLIOxrUqVC2GvSkhRgsg2nsJtL/1pPp3
 MHm8DeGSOW0KX+DEE2zy4igB6tK5zwcGJYpH8rMu7Gwp32qqKGdyX9yeBqjmoKU8IOF2hi/2nwr
 hw+bIjBd3RIy82LoyGQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28f079 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6OmU5rNc_FhLBafAFuYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: F3lNaEcQvaQovEb_t8IJXlhZtAGimdQy
X-Proofpoint-ORIG-GUID: F3lNaEcQvaQovEb_t8IJXlhZtAGimdQy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026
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

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU thermal zones have passive trips but no cooling devices, so
> nothing slows the CPUs down and a sustained load on all cores runs the
> SoC into the critical trip and a thermal shutdown.
> 
> Add cooling maps throttling the cluster of each zone at its passive trip.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
