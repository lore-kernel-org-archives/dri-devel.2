Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3252E606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/lSqKTg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E79B10F49E;
	Mon, 21 Dec 2026 09:30:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A1BD10F4A7
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:30:39 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pWFd2790998
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:30:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=; b=Dgu35qfy7ttNDoNJ
 i4SwIkC4gLCSdJby3AzNgVrMzYQ+Es82uVRFpGFiO1/i3b7eVRujneCuK6m0I1SM
 +0KBfmJJsI/fxXZ2AcMcqASyZsFvcGk+YBjfsknvsYOw0Ii+bKZUSLU+SMqB1nYl
 oGJzlh3uLU7RGUtY/LN9zlZH7DHqFgq7ghdsXokAtX6G84oXWRmvn2FwiEq+rBkb
 Nsgw4Xkd5eqwZxLZTfDJp9cAjlvdARryaM21frtBAWSfK296xPKWvycsrFzl+qKu
 AIZ72Q6kCf4qcEm39vVCdaU1V10GHTQ7AkmHu8DWuho+Pb+dBNeHVIoh+lSPF5Cb
 DaoTpA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qrm99-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:30:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94b17eb5792so44767885a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797845438; x=1798450238;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
 b=g/lSqKTgdZIP1TR7SzMPycAicXcidCd0nIjJDj0s39gS79iFG5Bi/1Q7O3k1F0debx
 1nEDfFt3n3/Sw7+vGfd0I1a4H97BodfZWdAwyu8WdgIXkTdUdPqEGOtcBJundaTjZFtt
 p73BPT1u0a3t5nFyxBsKXlHIsAsiPyeoeydYt6HagPrkf5Fas5pkRmgyfdHKweNJtx07
 P4/fZ6Cy68Fl4MlwwajcuS4WV2vbbUrpklbx0DmsN6vzm/PKCQfzFJ5xEInIIsHqHf8y
 /2PMkrt8Zo1Y595QuZo56B09Cvtsk9eMJ7F5OO/+TL/mkHRizQCvkVj6Asjs22TP3V7y
 FT2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797845438; x=1798450238;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
 b=iABR7bc436CGzWOcuy1UNLPC0F0IR6Nfv2hhGzD8z/Yw+mRnSrYWn18CztHSekEACD
 Mvl6WxTH+e3HMsTNOipwCv99yqpaBKDMUUYrq1iPLRYa9ryZ68gxZJm/uFQbfBiTMeZV
 mTm+BdmMFHrjgax7VOM9hqIKu0u8xJmkNUy0uImZEvESH0sagsB738PscsTnCvtQvCOo
 1e6xrDVBYKUWHzHk/hrCyuXc0wpJiauKnumaKpYn2MtDh9vZl4/bNNUYGuLimJVC/LnK
 vDZRPqC2h02mrwsqtZhdKuLUP4ERINobqGibz2IqqNO0AxAI4R6NUrn5+jMhq/lu+g2o
 mg2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFeSLSsAbD0jH0G2Q+TT02Fk7dEm20qT4y3kZt4bhiIjqE3lsdK/usfzpB0Ko/28JeUtagq5E2KpOc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEPYuhCJfIAl2SeyLIDIo1SaKKDjfy6nAfSDD/PjjV8ufXwVBDW
 P5CIeYyUpd94FB8miN1H0SJ2m3rRROoVMnuhXtjB2vYAxKZawDfYAkv4H2ffoIeY+Zd9VcsZubQ
 tI9HE5c5D2DlF44JaSrtuIrYeyWP6q0n6Md/JSQICtbb1pEVRXKhLch07kfEdWSQuCpn//3c=
X-Gm-Gg: AZFdTZdVmRotzXxRdrVYU5fyE+dPUHRuuBAc4HMTApNlObAoeVYVTlJ6C0vfrUe7Kp+
 f9A4ULGIHRId8KsxZgEBbcLGkDPFENKH/yFuH4qo+9eWyvRhPA1HbC35briaZb0Ke7FuY7DAAfk
 z96VXjxtUvVVbEOc/LJCQg+2s8JnY3XzrPrGBcORMCIceu8sXzE2KOx6T19liMjmgCAJj4L8+oK
 UGmTwNFIxynlTeYm2GY6n4eH3PPL6hCRXyLljg6k1k4xpTtaSz4tqsQjGrrb6UdmS48vWKspeqL
 f62HM1/cy184T/bJA2+mA3dZic7Ajq4TiowxcZ/W95XgFYAggxFddcI42FDduisU7DOxMWEPa9C
 L38lRJecPHVTCxd959P1K1ZIjWKgyxkNTUgRQK0twFvBfiFr/cIWlA1wPnZXzHVLGNPxEQayDAX
 /oMOp1bw==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id
 d75a77b69052e-5606a3cb5e3mr148600011cf.0.1797845438063; 
 Mon, 21 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id
 d75a77b69052e-5606a3cb5e3mr148599411cf.0.1797845437401; 
 Mon, 21 Dec 2026 01:30:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca64dsm157774266b.15.2026.12.21.01.30.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:30:36 -0800 (PST)
Message-ID: <c0919ae2-934f-4463-b11e-19135b4b2a0f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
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
 <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: povXCiMymrZGFPX-qU28QecI3wSFdych
X-Proofpoint-ORIG-GUID: povXCiMymrZGFPX-qU28QecI3wSFdych
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwW5YcTl8vlWO
 8eX2TdGCIofyLzwHxNTgow2w06oiEfTC5FFPEc/tEZI3e8KGqzMNQYjZP8kNNR7wC7tJa+SJfLD
 LU84Xc9qCoGj8JYPQHT82VqikOLyTlg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX7q/wbMzFoADm
 OCXAFYSy1CP34leYPVzBVNR0jwM7NbtJvGffgfzYuzO6wbqcKS1FFg+8aI52T0UJeBjL4RbS42j
 2CSVt1NODNbS7/ZHVxQXXg0isPxaEAkpTEDfI0iFNq7dyblY+ro27RVky0aVf7WE6FMx+x6G0O2
 3lusqgAk4Ta9otMYw0MY6kGrn4fxF1W4n4602IAsiC7/Aac6jtWs6Yk5IJ0G3qPTEDz+L/dxQRO
 ipRaz0lG6aucBdHzY16EUikzhYeuKyD0qkvHQEBIDnf+Hb0IVs9UKO8dkQYYRrullErgLT6itld
 NZMu4B3Awfm1KZMTW4eKaI5WsQcanleuo9r5uxE2ZC/sH25PcCVYs4dmo2HtfieOtF+vELmg/C8
 zmJjv1z9LfovQgsiaTcP+mMIXMXRP5elzSF7sLk6rzcTZ/RLmzK+OMyBXpMRapB1muU/yJPrvzM
 qgBiGzZEYUZAIO0pk1w==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28f1be cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ve0KNXPnF9S20QlUtVcA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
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
> The OSM drives the cluster voltage through the L2 SAWs, which have to be
> configured for AVS. Without them programmed, the clusters never leave
> 300 MHz once the OSM is enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
