Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8A3606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2GCJkAT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD69010F09F;
	Sat, 19 Dec 2026 11:17:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D513610F09F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:17:48 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6uBAK802488
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=; b=ohcA7jIngBc72mAx
 qmG0Y9GpZrPy5hOKkuO7J2Vxz+Ek9h7xSaaDjSe5zk8pd33csT/4WgFyfSJT5npl
 6Cze6fHB55j1fDI4hS1foTQacyED/rR/bU/lk0qn0g4zeQkR8bfav2E+NP4U2G8r
 BF486a4Xc7gzDBlEOJUu8NLZpNef0zUHQqSovOsa2bgkinbrc/mF/0tnFmaBVYkJ
 c3rvmavugUBcBtqsmg0soHtgdai9emAEqiujX15z6lEY5w7ozcZYRTXBeyyj1rv9
 T9ksIuVochMaDiFZJ141xhdJsTDqkdiAr00xW5ucoc5+nCXJguQ9aoepWxLdLheh
 yPIGtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxsy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:17:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-943fffbc5dbso66466285a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797679067; x=1798283867;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
 b=R2GCJkATYVRWI4K+DVfSH148cei/O7J4H+itPHoD+FkJb0wgd7fTkN/ap5BZQpGieG
 c6FYKbSkVu9qfhGgmXTmNzAOeOElclPxYopfu2GF5Vw8zm078jJjoDgXhSFSEq9sF13A
 UgjVkJy1W7zehejxyUKti4zT6bGGXjXJnw32aSEoytPS2KnfECkDWHFk2QUQZzLSywng
 iKg2beJq28O13N/ZNH38vuto4P5gDRVIyjpHUyWU58t65w+WReE+ttBxQNPGXCXJeTIa
 CZmd1ReuxaDLFDGAWDkhsHKR/FoUsznOclxmC+3vXCRdkEo7E3LEi5mpv5vZI6VG36gU
 eGgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797679067; x=1798283867;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
 b=ln49uv9eWyLquy9XP3SyiGVDPUr6DOBdHHjZwOyXBSs6NaTrA56vpaRCk19ncMGW8W
 UKAeL+y0tUHc+jy9SiLA4u8ssGjZ/Mxok5CmIVN7iSx4OFYqZVRhAbyTvomwvwbhZIOD
 D5/gVlLvrRCRJD1HAro4cevLIUSbv+F0pfqlnEbz4gEMXIYcXH8k7pwxJC520hQPhDRm
 7/SF/CwuTBj9u+4uVUIv8e9VrDsziLwWC7r29wEt5QJRJ1++n4KMrrva92NdY8dmKS3d
 WOikXUjN/j8p4tXi9CiVXkbREII5jw1XtMS5gR/SouKhD0ai0VmnS6dq7jM+nabeRbIy
 tRWw==
X-Forwarded-Encrypted: i=1;
 AL+hErF6ZwOGH4OQaPHod7GiuEDO64tnEFUwCW3L+DWHsgDvUCw8NIR2mvquAumF405rc7NwSqjKpPxyccY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGlPquAWj09JGQ7a/XTVyDRFM8sLbGO12/PbutyoE6R12OI8F8/
 errTMUUUiRltrAAiAd2nEURBWmFE7AuTwPi2tFdWanwkO+2IVQNU41TegI66gXACDCmYn/M2kdn
 xli45iZpKu5jNclegvq+APAbjiExjZQ7Sah/WqcfxbkMhZ9k4GPhpHENh5kKlvBxrubperA8=
X-Gm-Gg: AZFdTZdLCp034DqKx6zxyrqIlpto8oEExwzuTnWWsoqLedeGRtnEQzITK/fui+KmR+Z
 VSoZRuZGqY6kBCvTqoMQRoFyBiE3cMQ+A9n9jf5jaNMoGyd569CZNbLsTCt7ZH5Ud+0Fo5Ozgb0
 Uc9HXYI8tirU6192l/1VzGhtahbxVUCDx5IbOPRRHR1qejOYapEJFd3BNLqwcJqjc3IAxwB/auS
 iA6jd2HrC3756mcA4vF+ZPR9WDMreJEtbGzDFQp00SOufyUTaZ7De0gcDRnBN5rIhJ+lTa7ZT1D
 MUY6f5R63qd7s7Dl4cY+pp0B36lCilLAfoOPyysbDYkE/cxu0tNJEER4Et3jmYfC7RRw6TYqd1P
 M1cKSYDVI9kPcihVOft9yULEfW6/BzfkMcmygzzAevYudNjWBqm6+/hnUFK39lE7URGFKiJerzD
 ckmjSlwg==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id
 af79cd13be357-951df04c60dmr222034185a.6.1797679066966; 
 Sat, 19 Dec 2026 03:17:46 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id
 af79cd13be357-951df04c60dmr222029685a.6.1797679066406; 
 Sat, 19 Dec 2026 03:17:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a438e2fsm34087666b.5.2026.12.19.03.17.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <a53f0283-526b-4add-9309-b6a86f236a9d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:17:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX8ETA7y4XFMwD
 Ne9l5nuwadhhYyxAYTZ+wnMRtYFC/auR7LH8EKFEkCxtKuLOkoPyd261i0k8i9FYOXfWM/z1q6F
 3Ye2Sjetjbx8rhTq0scFwEYeuOh3v8F4ypRIuZGIdsi3Pag4LYN9Z/DDFOqfNk4CXCS1wtS0Suw
 kdW4aty176AsrU0N/N91oJGQD7aDH/zZfTB7zkwoLryKbuzcOG4a45wgy2Dxw5yrk+RMD94ITl0
 eMQSEECQoHvp0lMMc8kOf/XMsi0RmVlBRTuRnKhgZwXkoUhnSHFiTeZfklmyrclWRkkJ9Xjuc2h
 48I6syraLsUT2lZHc3VNxoAph5iQ34RJH7iLLfinXLiFh7ipzWyUnNPO7zZlRZDzqEcWmgKO2xv
 0Q+vGLqZc9V8KCNNG2A9JbKD3b2j27JwCDX6AVOdzgIglOZ1R9p0CK9dWysTO7KXOx5gAwSQUhi
 GeonEz4JAQbFlTE/igQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b2667db cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=dWMOtqYE5K2LGFHnKUcA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: Ed5XmnVjZFK4cpURHKwZ_GuVMatffH6m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX++ZH21PX0Z0s
 MNpitSXW1/DMORxjNiys5zUtzIWX29zGbtFf8d1n+HX18muu30xUabc4YOyjsVLeQYHbWVzz3EW
 wRScpArs6XYTi6OygyfRxctr63wV7eE=
X-Proofpoint-ORIG-GUID: Ed5XmnVjZFK4cpURHKwZ_GuVMatffH6m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044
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

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
> returns an error with the core clocks and regulators still on. The
> runtime PM core then considers the GPU suspended and never calls the
> suspend callback, so they stay on for good.
> 
> Undo msm_gpu_pm_resume() on these errors.
> 
> Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko suggests we need to fix this harder

Konrad
