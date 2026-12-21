Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB455606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V9+PHp7P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3614210E7CD;
	Mon, 21 Dec 2026 09:14:12 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB0DA10E13E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:13:11 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pQIE4038409
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=; b=jO3FyhDKeaBYMwnm
 4PeeSAz0oQVbHnW+hk1ZlfdYoBUZN4/z6OrAcZHFrJkJ6MvMVe+bS2XHwgpjdd0f
 pyr9fwXYWQuOMx77gdBDK+vQEe0T3+lrxQQXZSzfBRUB740hPLW58ch1kk1OTOAw
 ra6CPFQPRw+r/2CL5KnvJeDBq+R6bCKkihmlR7wd43ohfO5PFjHSOmX3Zt+sMqQS
 PjWr1WeM7dm8LDPyGUClHGP5LdU+S3kwsdRXefz6FA2RlszLRnHMQ8y9PiAb2XTV
 b8VwF4nCd3RiBlok5rYO/p81bCnsg4bEdvbaaO2WZb7gvDIaehQJGssr2Si+mBvD
 UeCAQw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5cqt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:13:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9550c070f4cso3366085a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844390; x=1798449190;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
 b=V9+PHp7PWyy0A2fB4WNwkAb3kGIhrLBHDFihRDQdT+FMVbprHAIppd8BfLsTFiDXAn
 ujzfX58iebPo4QWx9M/xzfREi6g8pDviBfjH3ZANouU6nrguR2q7XPPyzMInZuZWi+nC
 OlnSrnf6wytz0CoKTcm9B92YjF7d1JtP6wPi1/hkxZITOf4mWukvTY64Q7ExXZV6GUM/
 IxdXt7vAie7tf1Fjrst9UoX1td8HGxGdcgOIsaLQvElFuz+K9zVkWv81BmaaUnR+2wmh
 7pUi2SsE6JHVvrCO5e7yejwM9Jr9Xr6Ugh41T6wMTdyGnuYMrGCVzhLblVqhW8oPjeLM
 gNaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844390; x=1798449190;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
 b=dk1GE3nL/Uew0vvVR2ZqLwyRRo37AuheZCVs/qCDJwqZLZIjbfqVSUowdhJCh+1yZK
 WKbQwpPILKr23ERH9sdA+nh1Ka2heTFGxqV7AKFAgELKXsBJuu2/cg0XykcagOPpMA9e
 746QeqnBnK7CCuraFTd2/sjZD6Tqlz9DQCYKOz17j8YX7WoiRHWhpedseHS0IJoHNwCX
 5GiTP9xdNtf5m2I1fKq6kjQG2xvSg9qxF9NgLWK/kiztwtCTFyyHsu2kcUfrU9CE22X9
 cglFAGj8Yax+6+iHt+rxROrf/SzykrAgbNXX9gQfr8mNYd7dAlPmdRZi5NT1wOfLY2Fa
 H2Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErGZirZ7v9czr8vgpESrSW5kZr5cSWzI9JqK3Lga63xp7gglEqUobktnmMlMoaiFarnCxAxHUjs9Imc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEj/gFekuvsbwHNmWqLwoz2gPTV+mCheNo8HKj319LTkpsxw4co
 y/CjJchR9ZvymW1UtmQWXovGCZIYbEUbMe2/AQBb3jziiT78VVPgWbXO4inWbcLDtP98yvWyeYb
 XXnp/OaQaap/ZNvaF9WxtJtzumXofWFxcE1tMeku+YEF/178wk4xENbKAZYWrj9eXzcQX2n0=
X-Gm-Gg: AZFdTZd2Pj0Epgez+6ph5YOVMbwDehIVNMmpQSIoWZoR3j5ATJKz9fyL8ov2lBVhj+T
 GfAU5rrib2Hez1iGk36fdkBq1nHIwBbTBthVge3q3slzK+UdOCgRjNssbtjw9SFBLvhOAozJbgZ
 qT96miBmEXVmKDOtbzuTYikpmyL+EXg7pBkRG28oYTYEBpq3qjCMJdnI5AiDX0wyXGoeXHfJgOv
 crtzYDWVFx3PBlShTJziVfLyfYVwvMwKp2+ohi4pPtRtHmM46XbjD5YeECikr3rWnEfY0FzYgHX
 +aC/KOspIm8xLOJQs8Npzp5wH630rZtk5rzt1y0r0GSj4IlGdr1CiQv4FfuC7KQDQlBTSEZFjQy
 x2YLA6DUmbO3wJIdhhLvnpR4DN4fOuC1379F1Il45fiRF7a1bDTLr6yxrS5BqgBBfJzZPYFGKZa
 QwIJmT1A==
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id
 af79cd13be357-951dd4bdad9mr1086925785a.1.1797844390060; 
 Mon, 21 Dec 2026 01:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id
 af79cd13be357-951dd4bdad9mr1086921585a.1.1797844389429; 
 Mon, 21 Dec 2026 01:13:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce4434e7acsm1734540a12.14.2026.12.21.01.13.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:13:07 -0800 (PST)
Message-ID: <f344d550-03cf-4494-8f2c-d574d5b2d570@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:13:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 56/70] arm64: dts: qcom: sdm660: don't merge the
 SDM630 GPU OPPs into the SDM660 table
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
 <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX6NPU9FamtBkx
 Hlzdo1L6Bs9SnC2IJBghcClOccClkCNe+d8tCW8+Cpz8jlBBILgyC9TLR3D1sFLvNyvuX+Nc3Tq
 q9DOPnUYtVvCI7KI/NwUVGiYxphPtRI=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28eda7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=fdpKfRzaL-APqVu1oT0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: odUkQ1jmhOjvScjvsuYeSJ8SQGDwtT8Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX8KxvQEJI+EvB
 HSXe4+bLQ/FcWue4L5LIJrm04WGUPVUq0R+N0YLVlaTl6Gcagm+/k0r36hEsvVLdZo7LnsFHNIo
 QkI8m+yZ1tFZNKPVsSI0TF023rfRQDGqy4L4fdKkJQ2mL4dX87gdILN4OXdFk02DXOjyMckCZxM
 jQ1rLVvKEqIk8m+wmlgLR3zCnH1eMIeZVyxUYENEEJKube6zdv4uD8uV3KnGyPY3UiNa72wdV2g
 RhkPbL8H29ENgjPjv03BtFyuwmwfMYVguFrOks0BV6P4v1urpomC9ogtvBAc91hnyCVRZJr1JEF
 mscOtEb34a6AERUDYqU/Uf8golvJIPZpNE/UHh269UTY/T529MBnsm5/mzQWqS3eGjjdS+nwUv4
 ounLxJZb6qJaBQlFaF4vBRhVSfoZUuVH4wyRBwIcr+4rga71erEsrNU0TIdeTME/d9THkHPAnXF
 TOaTVV+aZ5qF3MJl6fw==
X-Proofpoint-GUID: odUkQ1jmhOjvScjvsuYeSJ8SQGDwtT8Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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
> The SDM660 GPU OPP table is added under the same node name as the SDM630
> one it is meant to replace, so the overlay merges both: the SDM660 GPU
> ends up with the SDM630-only OPPs as well.
> 
> Delete the SDM630 table first.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
