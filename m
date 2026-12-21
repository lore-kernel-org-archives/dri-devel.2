Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF3C606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUhzMLof
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA80D10F491;
	Mon, 21 Dec 2026 09:22:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9855810F481
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:22:04 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pjC6530554
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=; b=asDHlzJmjCJU7HCF
 SgQaJ49ulb0zeeWaRtu4I3SMtUoHNB3qarlquvvLFwXHUH7MpTsmbDIWMmjfOv++
 HJ6bWEkW8TuxKq25JCch4z1vlhxm8FK2ESmdsW/asP+D+NxiLNzeNSNWWjre72Af
 pbwyfQA3LeckfjHBpdrMpn2X8hG9UZWp4Cz81ptWV5DtzS1C2beYj71hFyNLfadb
 Rqqux6hsd6ysoRiu8meLi0EBN1EAUiYFSsvYLisK9Ot+16Q5fWO+ZlO0Apu2VXYK
 UPn1D0FZwgym1HRxdwdCVxRI19qeFfTVdBjxVMwIV78efsKsZiXtMJHxERSWXlj4
 yE7xdA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rghra-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:22:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9524f783ab3so54698885a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844923; x=1798449723;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
 b=HUhzMLofXdL41ZoTZs9O/EDyCAnQLqbzNLMqvPuZNN+MNpfCsyy01vkY2mRxXnv1lI
 J02t5TyQ6elqr5ZwyqbX71T4go8i2a06e3XWALO6GGqqLrS9XRACvvD98iexzeBIDBgx
 Wc6H05bdBRtwPaKqbsQ6jsyyLsGz1qVIZVoXm8Sc4xTLsjZNsxrMofyN+oZ050I6BaV3
 T6nwpR+e5FSa6MSTXxBO52O2UYvMBH/WrzsSYbAF7X76UQgrARe9lCF3++sOEjvdlPDr
 OAqQ/NmZBog68DkRbQ3li4F0jF5CVfL8K7Bg35cQANblhz2DednM8sFPhy3vNqRsKkVT
 kN9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844923; x=1798449723;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
 b=PPg/q7vWWw6OfYrZGU5x5YFVnBGQtF53Ge97oqVSbPbsOZdysqPUEsOBQCVovG3X97
 OgOgYtI04iSw1CqiP9ZGGV3myf/YSN1aZmVLyW+i5bjWtx1CpFEOexcEtAQdmrVKlOTo
 4IhZXYmGzCYJnFVFKhOg58NBt37KDdwgpK49zogGMWlrAkN0cdHKGZzpGlHcERkBt/Vr
 xyXumdfXbM5QL9I6G2jyBpVdcdAehzn3jCe5eyyDumYNY/kYJLrUTpOVQGR8ggsRwhyX
 epe3edXKva4nJR/B3cqEWIvXNfaga97J/L5IhpbrWh3WN/bLEcIQp+64xxksJjYH0njs
 KKfA==
X-Forwarded-Encrypted: i=1;
 AL+hErFU3i+jUU7dmvwSlfQIxz2sBO9qFIpIikDXE+Qvqq8dqapzDEldY/4hL+AoIeo5hrvjF20z5tC5T7A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGxaPKYqCPUhb0BK4BoPr3GgTiQBsF0EinnD/QWbsN4Tvu9/O7b
 a78ayDRyXKoFo2kQR3YsZhwy5YEVNvwU6rGutoFLeqD5mKdH1vgyKEZ6CBRQBlQpMEvM4pxPj7t
 7TdTKw40QbQ5yXpSFBuLVbPz5hxWivsddblYDJpcyGaDGPBk1PWpQX47UoD2ghwsaEg451c4=
X-Gm-Gg: AZFdTZfPrO3juqz0Qyl8IexZj20z49j6lfq0qptJdccHGm3pKHT8YDWvPo80kgOE01b
 XgHokdsezV6Pdy8idFSZwF8Kca0NVDRHF8C783po+TdwNUfxta5/feE1l9Gy/5LepTInXaEF4NE
 Lay0fx3O3/202t89uwzDpHi2Yz5u4ddoCQpX+855BgE7BZmHrZ0AjLPZ03Rk+TT6hT06kf7uypu
 Fl1aJ46biDKhhb3NjbsC8l6bisRRofTvHxu3tbNPynKpR1oJGIRMnL2Kh5bWeMRED0npanGeMr1
 67HUyJ16rEkQ5WJwlb7gU2GFSkWeBe/OK84S30Xdt/WbPdh5jKNHyyF1Cz+Q42JYXqvSV/YJAye
 FfDm655E9NExbYykgrGWun/tsB1/kiRYFa8foHruPi+djTWZVF+QI98ZCdC3uv3OTLfAK61W723
 Bo9bFj6g==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id
 d75a77b69052e-56088b6d590mr4347441cf.5.1797844922804; 
 Mon, 21 Dec 2026 01:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id
 d75a77b69052e-56088b6d590mr4347111cf.5.1797844922312; 
 Mon, 21 Dec 2026 01:22:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a637574sm152049366b.60.2026.12.21.01.21.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:22:01 -0800 (PST)
Message-ID: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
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
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX0q932HMAZ5q9
 cT1DhjP2aHAt9g0uEOy6AQIZZ0GIRiMEw91UN8j32DIpgCqGRRXKJ3gFu3so3zT+qAlPpWVwRlc
 71v5d+CsYJAp4yOsyDbtdozTsdH+YaPwrC0bUI8HEWAPsqQ+lm71AIvOSyn3Wy2+4gPjjfakoUp
 nKDTURF4XH4XSbr8essHLKeXpjAeA9FoJ4d892Jr+Zr2OeSiL6nd5dCsVaIqRidsS1Bs3vcBbsI
 tTf7nMgXpyKADXoAtRrHQ8xHIbVcfNqVtJeYClvcZ4mTowh1zR4h9ce3l+74PB9rM2ehthQr/uV
 tfAeMFjwcbRVOvAo+hEgm74BZNyE+/JbFB4Bf/vSu7cA/YY4v8eoXQUjvQiTqmcp5zPTUlOd+2Z
 eo9LOifgs+eR7pEDR57bwSkqPG6S7xWnKny0beM2zrqtGLkRhuibKoPZ+bfHLivfjTIUlrkm3WU
 zsxdeVgw41xW3qb+azw==
X-Proofpoint-GUID: lrM4D_j_3oHFMqDJbNR_klTj5AYVXWEB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzvJfO2NqhgeL
 PddCYKD/E+4ShLBgy158CE8+2IxjxWW2eXdgdZlkm0FtXRt0snkWh/Pvl/qJ853iDe4B9MvpZqu
 AHqF3HTJd1FEyCyvwV7lSXG4ePRok+s=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28efbb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=fZODfC4NkjE_dla0KLIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: lrM4D_j_3oHFMqDJbNR_klTj5AYVXWEB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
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

On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>
>> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
>> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
>> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
>> scales the rail, the top corner can ask for more than the regulator
>> allows.
>>
>> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
>>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
> 
> This belongs in pro.dtsi instead

Oh hmm this is a spmi regulator.. perhaps we should just create
msm8996-pm8996.dtsi like with glymur..

Konrad
