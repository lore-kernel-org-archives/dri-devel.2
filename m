Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1981E606A687
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLam6Puk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EA9A10FD10;
	Tue, 15 Dec 2026 09:46:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9129610FCF9
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7U6V52434169
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
 PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
 ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
 87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
 MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
 MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
 wMxdjg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0kke-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b036d5778so17388385a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
 b=RLam6PuklKVhEG8b94rPccc59b1tow2OcLt5QjsBksBek4bdEhk69xMgsSC/NsSAUc
 YKNjiR+72ycw1Xa3ej2OLMgB17Kl7W+CFbPXHuCHqxvUJOydtJQ1WJ7M1I8FUslL+59S
 GbDgn2Xzu+rxrGBgMju07oeCxDTN/T1PvyewX2/7a76R+IVG4J76HWhguUwdGNd2jWz0
 ejH/v+Dk3xC+hO0tGVYjD355fZuN+LsSIf5yb4OJ71Dz0e/iWRNE2hw1PfaHh6zTvBjJ
 j5HVj30B57RNkczxLGr6UI5Jge+75jKIhe2DC3E5qoOKHBD4+apgZM4YDdaogICrpFH8
 e7VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797327981; x=1797932781;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
 b=WXWZFodvWfxkrExFt5YvpBm8aXWTQ9kM+o3FWkrqKT6fo8v0HwfI53JqdQ1beXcVwE
 1aqe5wvV4402Hr/z7jD4XQzKlAvd9dYaQ1XbnsCsKbXPVFNL0aArIGr8KEeMMzOlure3
 9bpvykrpkr8GGWoMCFGycxUn6E6WZFHJAhv8bGSJC2tcKIIJdwbWnlOALt9ONZRg7LSO
 aYeO7st45XHAMicMd9D+XpipIjoMMNLJdo/D/TKQF61RtbuYUvrf4VagL2pnhiZJtlzv
 kWJaKWlUcahgaoplG0FUFaBWSOuxQNF6HXXNwMV09EncdOWsG4ISulsNspcePZh9RXnq
 Qo3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEUHEaaTQs7C1ou3OM06c7tbYYQEeHJRjIUlH4XorgWnsVyS3itfXoe1TBvQLKAYRHk9Wssnda8+xU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/PebViUmsmqXD2+ZHt8hO2QO5Um3ulfXUcF+5FZvE1sCw9kNPe
 nL1H+0pNNz598Qkw/ZbqOPL1EMxsEHlsX2cg79U9tCBYE3I5dwFOWTlbtp1XJRq4GdtB5gzlp4f
 6kGk9FpO0ALII+PylJprl7oK2g32rz4grC0rFjUg0+rNQyGsA7oEEkWHgcGtSva3YzeN3Z90=
X-Gm-Gg: AZFdTZfjjV+hEUJliu/Zbps9w+5D6qIQU48coTU286robNFdUUX67HmCtikr0mxSxAH
 hK8OL+0oMCgt6MyAyVqTyoeACTggSeb7WVdKqhyBKVdieHzLGw3w8QMSo0pAYK13bJcTCBF0YM/
 2eezm24sUImXIyTqZfWcsTM42LunrKxA6MSzzC6kab62/qTDFOFyXtkf15v9YpioPUH19t/WUus
 gwmw7VHmfxsE2ScuCIXeDyo+SrFV8K58DtGTVmlIjqRQi5jbqd6PGr5DYsYNWZIHoyIBUqNiBfo
 yBRkkZ0mKzxmJvfW6qmBMVf3Qb+Fo0WEFeXt7+RsbnNU1dIU3Rvt9AReuw0knUfF7gCddJlzXtt
 +R+48Tq6Hi14v+XBSRjE3ZXaPssMWULfNe1r8JPZQT7ItXzH9NZdx49ISrPjKEuzEkNuXVAs=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id
 af79cd13be357-94cae6e6642mr247871085a.1.1797327980872; 
 Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id
 af79cd13be357-94cae6e6642mr247865385a.1.1797327980254; 
 Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Jassi Brar
 <jassisinghbrar@gmail.com>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXzPDMduKxmGPc
 VGPfD3qYY222BZezYxePbifZP7sO5WwZCGrtvs/P1rtb/3JxPFtYP/BUvAsaLx/5Pa3jZaON7nT
 OgnsLqDOefbxSOt5aFxjAQsjmAiL1xc=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b210c6e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: m_kh4_36cGK7i0xk16W_wkpf_LJv8tsr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1jRN0b/nDKzY
 xCDr2qCdjRumxOKmfTDc0e0pz7pL00FFh25QPdwVXXmQWrNtyq7UJ8+Qfmjqvk5cLjcTzGq8kv5
 qxUOGtB436Hw0OClBr+OXVSEmdb4L3l/kZ/icFE3WhJtGNlPtipBF6Ubhtftj5sXpenD1oXxBLt
 tBQ6dKqoGvbR92z2LRjSb0fjs86TZVyVU/UAZdIb1rKTnGcYWcsOq8qvG9ZX0sC392ERyOAh+E0
 LX57Sd2D9+HcHZSvx/Z2UUrZVDkAD65Gs8OItJJU3r9f/1qo9MP3NourKOclbtwipddOR09MF+c
 T4seUYwIW7Sq+CGP7rs2eilG4VKR64LQfj3WkGsJMPtYeuiGzFaf6rhubvlsg+DfqFtxJ2ogXBi
 cl1MBoaup6nJ2R3FcqAMnnRj7fnBwA==
X-Proofpoint-GUID: m_kh4_36cGK7i0xk16W_wkpf_LJv8tsr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150038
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

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad
