Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A75606A333
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZyjN7Pu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDDA410E671;
	Sat, 19 Dec 2026 11:30:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C347810E52C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:30:31 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6uhad1582332
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:30:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=; b=LZkq2Eps99vLfWri
 Ik9TUKFVOMCbP7AUSOFkRGDRYpckatHKCDFE6IvExpVnKMe/1FHsf0sqt2zp8AGn
 23SlzDrMgyekN7elfV+aBWx8IaO3Av7pRnBPKxVIVvKd7isQ7X7wxlhWBYT+R4+/
 fk9VcDnUWrRdNrQcjh5UNlcsw+Ht5RA1jh1bkyGTAzVnqvdpC8wB1Qat/v3ceBsW
 zl0TJ+KC5/qYiVdw7UMty80qAY1hcyJyM8gKYUd/D7do6PdGv5IDwU9LAtnCAfxw
 lavFCGWXi53Nsta6FQa130f7nXtHqWkh4m3hWk1hitoT2j4q/ync9g7dkwAQXQ0r
 ZJWdNQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgygvrh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:30:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94ca150e6f0so74065885a.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797679830; x=1798284630;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
 b=SZyjN7Puv03b6UZM7glZ3EYxBhHsK4th3jIzUjcMwaXxfcUEA0qMZRwsSExSs/oI/x
 udQJYguFsY3snYifqtBNfPGBbzPuGgTame/ztBpWrtjcpt0WxtlHuqvEs2eoi3VxeCML
 wqX5oQ04Yc69XhufCam23geg3cMw4S6sCl8QvwyYlJ0NVs4yvnSLB4yZcsn2agSSDqYj
 KfcWGGJnYC/f/tQiZlLkgEnTzAcjVcpo3Amm27VIiRPNm4TRNHpg7frcy40YxbNA2Dub
 Wnds3M1V0JRfNXD9u+6xyylpyz6n7zGlfvMp300XMZWrIc3sVpRRiDLCZdiAxtc2Lb1c
 Qbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797679830; x=1798284630;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
 b=Qr9h0vO60qQKd50PzBup9WEgQfJNMUbn8n86ZwEmYM2IEb5Xa4+pNe61d7kSz636hW
 tg1GSlzUPzG3aVONY0h8K2EFyyunNG+m6KwODhBvtXWL8pk3rla7Swhg3bOyTm5TrsrE
 e8HmlREzOonkl8td+Y04RxkPzexbpSwmNy72TfO7fF4c3CZVEHRixueZN4FNPtjIckIU
 dU+163Qy/4FhwSpx5G+KbInKsQa+WlUO4Fj7XMdIVxAWEKk0KaKezJfgkMLU30o312XR
 I5QVPZ55Y1eRqIJ/jroslG/cTEwZ7WVYg+pup8DkxS4xfDM5jjF/gGE45WOrVfPoHT7e
 wFig==
X-Forwarded-Encrypted: i=1;
 AL+hErGC8pmlBEbxkteZUct/L3bOasp3C8u2D84K4Vb6GQHEAfM58xLZGuZip+ouH/vjojJImajVFTD3W2A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFdJm9b0ctIMc6E9glUBXyUJvuQpoffRmOmIhkHSaGRFX83qKyo
 DS35t3Q8l6iznHQs6Tn10QfIpPP90W1bcPtMi7Zj87SAJpVvl7qCMXajK/3G75bsYu1f8wlwAbN
 lqQl1vEEGXfUkiygTXAeGPuGAGL4tvxFY813V+LyAYPK+JIJPakXey4ojhFrxEtXZ74HgoJA=
X-Gm-Gg: AZFdTZfeLK4rWvRrQIpobzs1eE7Gwz3cPIejKtFIRzs7eBoSzYvLysdxnM0FuAgtuSR
 nGgS7AgyaT2SWmrlZqMEzqBWrsN17YbQ5P1r4EmfnDVeqhdq7hN9jR1fta9vRTzq3g9qANUT0RE
 ZKlFNNslJlWwqscIHarTKgv5Qwgmcj2qyclp3DAPFtmC7MN1NrmzYhd5uMn6fQsnqSQmpwO7YO9
 O1ED8wVbg8QT/jGRfPQvFPVbVZMt5y3V/uI8XMiOQMODoxHYmYT11n1nVEwv2xVgwoOKSXPzem9
 Fw+mXBg6KFU/Yn6Aiw7V4IQKpSU9bUfta4Y3yYYHKCh9Ldu3a2VypizaK2ORl8K+rpUaQ9ZTPQU
 XK7VO56/UTeC2uefJav+oOHdVqtHV/oUI4kzcJbg/LNQ/r4dOxUj5c6nm3q024aXG4BPHmK26Ye
 TRyz6YEg==
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id
 af79cd13be357-951ddda0c7emr280370385a.2.1797679830106; 
 Sat, 19 Dec 2026 03:30:30 -0800 (PST)
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id
 af79cd13be357-951ddda0c7emr280364585a.2.1797679829625; 
 Sat, 19 Dec 2026 03:30:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce4434e7acsm344781a12.14.2026.12.19.03.30.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 03:30:28 -0800 (PST)
Message-ID: <ca42ab2b-dbe9-47e7-8e94-1c0f22e712d4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:30:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
 <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX2NR4aIcPjQC5
 pVsab2TznKcFlnZzGG2+hDOT/MPhKHivi+StIhUQ+pbc+UswmAEFW5M6f7hONtl8krowdSxsTF2
 QagxFyO9P8+IxcdnNYXifp+V2DsYZdE=
X-Proofpoint-GUID: RztXPsiS0q5PqDiV0ym_Da0L6JKslQRv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX8jmxTtQmE5Th
 pj3LojZ+kL8jo0qqnJyZk2tX6fuee5KVUqrLtanPlsOSPcTDLqXzN4vmUYVQT447l7XO9UfjjVl
 l7AYEuVylM58GKoupjqWQZfRBhu5+CBf73X4Wt9WsvK2oP2c0gj+xBznNCt151jCCFNhV4GWGRo
 SldqMna5u6Ikkvmwe9yTkLghNfMfwhoQ7cgNeWmun+PTh9x0iYBcmzEed+1vmujVzZ0lMEkrN2s
 p62VrsnGLd6cPl6dlNI0i5EAOAaodToLXx/VlxZXrnDVbL6XROU3yR23SumZ7Oexoxogi16fDVH
 9+VH6XXxeF5oTQme/1vNqbP9iurHO8SUJiE/pHtvaZhmDkV3zbxo0hOVsS6Vr+VdpKQoypjomGd
 HOENkhCTElZ10YhdXBQNTSojUvHvnHHQPK6GtgubxNy5H8jn4ABBgS0DzGqg6Tf3RG5cxq3tMGg
 H8AM0mhRWGR/nlREAUA==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b266ad6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: RztXPsiS0q5PqDiV0ym_Da0L6JKslQRv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190045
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
> Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
> fuses its open-loop voltages. Skip reading the quotient when the caller
> gives no cell name for it, so such rails can use
> cpr_populate_fuse_common() without declaring nonexistent nvmem cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
