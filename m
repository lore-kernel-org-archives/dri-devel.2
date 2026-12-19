Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A24606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUjTSZaw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1118310E4BC;
	Sat, 19 Dec 2026 10:52:39 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9DCB10E3D3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:52:27 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6uSNG3008051
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=; b=TvtHtfobMutwfuY3
 yJZqf5XV4v7XxyXHl58ULoHgRTgl04OJrXb8rjiIjfClpm+oyRjeOovdSFfzxwFy
 C+P198dKC1RWDbgjwoLNZz2M1oTVpGiDZSDnEUVEebtG7OAIgd0h3LJPZijXNHW9
 0sNDoOb4M6xqRRPVPf0bmk4L6s6PKeKqr2RrVOuNErJM/wRl+tI2qpVkWT8b8PM1
 ssjNmw7aV4Mba4ki/WzCHVn25LbqO31srY8OxgCxps185XA5tejgm7EnvSWinzH5
 xt3cCe5h1zdm95AxyxaO7oBWBDXvr25EQ1Q9ZNxfQntxBmupUyUXj/R5LxOT9M6D
 5vZHPw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rhbk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:52:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94fd8fa45aeso48620485a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 02:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797677546; x=1798282346;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
 b=NUjTSZawEVAJzhQSGlrUAJrHXelupyo8z9VizIWpQLwXI+Q5vr9l+mzsbls5gyEScX
 SNFFgYUIwRL3GH8DO3Ksmw+oscUB+jpyYbNT+ZtNkFxXFixpLaojNqSxhUvxjt9mwNiv
 biApHaE+hocr3BTcuBFhfCftclr+Ot1n+bRwUpAcyPiWR0Nu1C7KMYniXEVVQ9YEWT1i
 OWHqQvxyVPWL9+pTRzHh1NZxsJJJuK0sIX4uY5Xtbz3B6NGQ9u66GT3rtW4ahLiCpYXA
 zPATrgSYfCNYdsul9MpsL5eehjjRk9r7Diqv2s48mFL3uvPWFFXYhQ0lsGBXFn2utIHd
 prVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797677546; x=1798282346;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
 b=kmCTDfn+CvKfBP2dJIuHYFpIIn66l4O6+jhrRD+LQIdWG9HEB0wEVMVbmtsVB6LFhl
 k7sAwvgyMyjR6k7BfigCEk2hKSw1X83F7vu6SlDJ6xec3Xpwu1G6siZB6f85GteWt6EK
 HMOQJXcm42C/lM9QI7uWlCe6/+k0KpRxCp8pt8DQj0uvUhyyJXOYdh4AN8bcIuc4Ji6F
 wCyEaqDYPq4h0uXgcNQx7pAgqFeSe4/y+gRqlTBZDIiSBhVAqXHwolqTBK2hTU4zojRR
 0D9PAwd9F2V8NkzVdHD+U/9srangiflUg/MIOJWY4oy+tSMQMUOC4eaqk1nwTojjRTEF
 N8sg==
X-Forwarded-Encrypted: i=1;
 AL+hErE6tG9hBrvYMje+FFpRzOtctaCX/vmd8pyQylt6TVKVa4KcjQsb4hA1iWu5W6UhQQv1oozVRhK+/yk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEeZ9vXiyVknTZoUEo+xMf8bz1ZVZpSeIaPaikDqK59XgkRRQ31
 Qz9k5y97jpNwNdm88rb7j3MEi31PJOWnUCJjXGQSayTsRfm8VKQso7rNJFQ0Tx8Ev9pyQagfdyE
 aFvzHVI6I+QP8rNbGjB5cBhqTbJdlzyC1zTG5uZaR7X+MenW9H1nDxqpiHUB+Ub1j9HsHvUY=
X-Gm-Gg: AZFdTZdfrrR5+47ZP2u1/nTpyVrM3A9Ixc+MKmhksUxGnQQ3Paf9zADezVzp1DDRuo6
 qDVV2tzoKD5Cse+7xidCf3SUvVYzHU31b1uX7EaxwJHZLhxBbs7IINXwmI+L0Ne7QnZ6lw41Xg4
 mjLyP19USlBfi4lTFRRufbTDC64TAiQhcpS5mQagwEvhw4wcs8rwcw9oPGPGozpKQiX9mdGWnli
 66Xw7ScxdeIduZhiXiUH1ZI+TyO2DKheo+qYFRxJ5LgqHak+z+PBGMEtUKiMZ2xwMzRiSCAdMh0
 U4wjFBHHvNmlClqAZwPK5MpYHD4qhz12ryQj0PFHylh8qcp4eToRDehORX4u4QS813o3n9FmsMV
 qF8OyvGMAzNUa/BIROzZJrpJL0FPCES8tC6AzdVet7aKiof+AuyUjCJnlnaD2e13/4kpAFfZ/bp
 bGnt/L7g==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id
 d75a77b69052e-5606a639e75mr25098411cf.2.1797677546122; 
 Sat, 19 Dec 2026 02:52:26 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id
 d75a77b69052e-5606a639e75mr25098051cf.2.1797677545713; 
 Sat, 19 Dec 2026 02:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65cfdcsm31976166b.69.2026.12.19.02.52.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 02:52:24 -0800 (PST)
Message-ID: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:52:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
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
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX/tvYotURRwuw
 ieaxCR8S9VwSHOiesgJcA/Ht+E1vrgKwchAoi0fd9AZBid1TFjUmK+toXO+Pw2CWP6xf1ffMu1f
 FHNd4Fr+z6+lZM9DEWnf4dIzd5ssQhg=
X-Proofpoint-GUID: yoNCbv4-RiZQNoZH7Y0I_TyBCn_9FC_9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX/y/FvWz6Bu87
 4KBCzqL4AbkirD2hIMNxqFCjM3OdmQXKKpp1dnDpCQAEY9xSTSaEfw8CXBiEHiviLC5gMvu9qzN
 /QclOTGCsw3R48RrbBkkcw5hNY8pxKURdlJ33fWiwJCzRkXrYgypszUS9ABJUTlVf6xnzOCzQPr
 NdNArn8kBDdkHQ5vLio49MgJyF5ejbDfyoe9io+WmK+5U9nKG7H0lqLvG3nYlbaowzO7Sm5pFTe
 lWeTGnJbxF4/hoaVjIvuuIWjZTbKtEV4+GCxH8dkfZ4NzWa56yPxL796EucVzoneyOEFOYIijTl
 JG+m7CMnfYUHr1Egk+4KFJfuKEX2HpEBrJZP1oi7TXcbP92sy03DDd3kQGI1UuY/+0GhYauvbmh
 z82ZYu7P0mN4eIQEeoUufFnLfTQQRYzxDxyGci/uiRPZiGqz6pSVSkGBOlVvwbHbg/BbIzAr5g5
 BC7S5dxb87aH7zyIIig==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2661eb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: yoNCbv4-RiZQNoZH7Y0I_TyBCn_9FC_9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190043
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Drivers can read the SoC ID from SMEM, but not its version, even though
> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1

I believe 3.0 is pre-relase and we can drop this

Konrad
