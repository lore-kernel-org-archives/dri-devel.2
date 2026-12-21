Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401BC606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es5LJiHQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A680810F158;
	Mon, 21 Dec 2026 09:09:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5508910EE06
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:09:23 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7p9gK2742471
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=; b=ADvooeaIWAIgOsOm
 C5yJppd5HWqlwrxvkVr2ylIHOjW7pa7MjMTUjE++3juP67fR3YbugDJ9Xrgmcrgi
 gOgIJ2vZdOazQ4LcHbb2jX2dUQTNgW3PgAZHX5tyfnkj8/2ke6THJFklB2gYVDMo
 D6mXWRZpnAuUqNtghRjV8MEPagzjhGARyVmsYIy9wxPDfng7X7q2P/rVyZsdvgHL
 TamBnxFqmYmpwvSzN4Q2vnAVX1/sH9+85xZHTDTovrNEs1qbxsLIBIKsYFhLzcnO
 u60dxCChtty8+QhlzA71EZrvaWXaUMO8rzvlT/XnHLHGVIDYZRSVUV36Ih9g1NPb
 NGWoBw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188hjh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:09:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5606ff1e0dcso3737291cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844162; x=1798448962;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
 b=Es5LJiHQJSOAkH/CTGRThhhgM1noWro0W17dkoRITsN6+zEEYHkzYZptPDaG9CZksI
 fgQb13tS0/szS6PJNLze0Slkcm05sbs85kWPU3CvfNR82EJDH72JZzWR16zDNvAjHu9w
 dy5P5fw/xt26vcfGR45gF7JedKynJW+XPO+XrKQj9aCuyolTenyHqhjDeR9MYKau8A5T
 AYDC2GSwPJZ1jhHhgLADFzdZy9u6OfKCKh/gFC1s0XC4EgA5AD4ladXkRpG+tZo5T7CJ
 VvfEVwI/WEQijvnzljPQMTCoGyzBwPStpDWRsq2yFUhr2nZPjVYx/hsmUapp5V98nQEC
 MogQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844162; x=1798448962;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
 b=PAfDGL0jPpU89Q0YyPD0jz4YAJJevH4naBdPYf0N88aMkDylGCcBvlpYQ1DF46ZjnE
 s6w+std45sB3oS6JrSbyxqVBKpHWaCIQ8vbbKK/N3R9Eogim85Jq5eIJjHkVAFcKBsnn
 NhQ8Ir/dWsLxnnFw5CoDjxbAD9MZH9T/3z+0I3nbDy3q+W+D5j4vEfalts5V1cKFjYE/
 +CXXvsGzCZp/gJs4u3cT6H2fzsRAFSnBXNlKxL06uim1QL6r53o8yJzvOLWrFO7DAuGl
 MdpBCwalmP17hdeeeahOm8FyrBLWJPpFo4QjmsmgG44JquhpPO331J6MtD1ajqNIYhm5
 kbGw==
X-Forwarded-Encrypted: i=1;
 AL+hErEaRImKJegM79vhPxhIyCoBXRWjOGHwQWHUNjmfMQzSBMfFDRJBvY/aX5mfAiidoNeELG3XMS59RyU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG4lVLolRX29GcdvrbVU6UAkG4jJ5ivJbyCh7QW5TRtNB8GLeXl
 rHwCVKR3TpQ3pkqB4OF8zy+me3y/sod+X/2fv+3xQXy5y4AGOJIYsexbmJxh9AImRQ7BIYfmCvo
 Qz+GIpCyTcuvV99DBqOVH2ZEeaEYlNcjWbySiIylnPxXa3GP7Mb+Qja+NgVahMBjZLwaTz/E=
X-Gm-Gg: AZFdTZeialOE5Z7RdMV4QveaOXmcHADqvMN/W0/JlogcTGusTnFQyTSx1pQs8BcRQol
 ibzqHwKxBoq8fspjcbDVygdyX3t+pEz710ExUBAKzaF+KnOBSloGcSkDUBtRcsZOTyN5p2h3PmY
 EK8jAasuHXP8zmDb0XhTxksalMLY0xrtqI2owpWqbRpl8umGkmCiWTw4DI6+l9M0fDTuOVkpMPv
 t7mWzbjrdMUZpTUVmf1TO70rahhJdts1rgwJRJA/xOdcXm/8J7iUrDCoM+Xq8BGoax9RIlmNhsP
 hGXxkVE68BWuXdhM4yyS0QjSZ9NSsicbUjH4PcrI4UX4ItI+D103Uqy4FM1wCNcLkFdiAfer9rc
 GKbbu3648ICu2IMjy1gv6RxU+oJG/eUVdraekAt98vqqx3lq1qB9UGdYXZS89dReEV1rBlXDZUr
 tlZU3a7g==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-5606a42b106mr123433411cf.0.1797844161747; 
 Mon, 21 Dec 2026 01:09:21 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-5606a42b106mr123432831cf.0.1797844161120; 
 Mon, 21 Dec 2026 01:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440027sm159221366b.1.2026.12.21.01.09.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:09:20 -0800 (PST)
Message-ID: <6ee4d8fe-b45e-44c1-83d3-98859ba63ead@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:09:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU
 speed bin from its own fuse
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
 <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: aWKx0oT4VCdkKvDMCWXPpL0W_uHYYq3z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3L2Zp0cb0Aoq
 9TW6E5Ud8WzTpmibML1MNR6TTuxjpqq/kCvGz2/BPAJ1jNJ7NTUtQOBlQJWULyL+XoplL4UNded
 JPWVXK9wd8iy42o7RRKfw70LC5IDhy0=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28ecc2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ZBW92e6TXgLlkU1uR4kA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: aWKx0oT4VCdkKvDMCWXPpL0W_uHYYq3z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3DaniFg1EMWq
 ejN2WHFbM8LWrJXfljUtO+CS8HluzOznzsRl1RMKkv9ZTnt+ZfNrI5qARbJKbiY7z+DzGp5ejpa
 GlajTULpwSypdZZ798e0gnu2qiikebweIh2hIyGeXZn0N2UXEyKD8eoX6N57idwB569j4FTa4jd
 YUX3t9H5jvWWAgMZxez5JvF73BtOJ1WRvQVohKMhUM9FVTDJS1cSA/9yiO0wjQ8gzHrkgFPcIed
 0VRAd/Q2SlC5RtlyJ30CxzK3lGau84y+B8vhidASU84tFjbjYuaX3AFAlDlE71z7+U2124MSFrV
 1mHtREwdiSzMu7qFvRjxmx/RFyuVjTqKVM35sHM+KOuiDMaKT5ilh4c+bOr0sZkzqUrgGSMke8X
 UQPZKLErK5XGGVtVvy8x42crg0MYHQOdZTnajDZmzosYwgwI7Rf2m0kvCMcfCuO1gP7h+dmRsvL
 MC9juXDtscT5KaQCgUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025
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
> The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
> the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
> separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
> reads it from. The value at 0x133 is the CPU speed bin, so a part whose
> CPU and GPU bins differ gets the wrong set of GPU frequencies.
> 
> Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.
> 
> Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
