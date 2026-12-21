Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C9D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ip/JSq2D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C3C110F48D;
	Mon, 21 Dec 2026 09:21:30 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB12010F47F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:21:18 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pj7b1847304
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=; b=IC3qfmLsEzJ9thK2
 4Zg6m4AmAYihYx/ddHc9NJW1yVKx41Wi9vjWZ8uCY4jzJrZ8ItX04F5CdOwNnPMi
 d1zx8Hx/ctKszBvvCwwcNVgLjPbNOS2qQdi6ncCqt/eldngY6K/n424UCHSvzRih
 xoIwoevTurb1N32s3Dk64VJtYwHxvqWuoXqG7FbBo25f8z+3QYqB52DVinQuzIoN
 uCDfby3uZUgM3oIrOkLCaZrRuCz+ZkxV6KdoiRvOC7zIhBh8qFI4OAf46vM9+YgR
 TrdrhSo2+I7zCcjADQrDgw7Ypg4E2cjgR/cOrB7BW1xIbl2NCXFtUl7ACmHWW8Ku
 nObXYg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8jd8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:21:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5608667b2e2so706351cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844877; x=1798449677;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
 b=Ip/JSq2DK1OXQdpnRLXHPKJp+sX4Eb/IgNJ3LNu05qP33In/Ktj7riOisuaMdhE7wJ
 n5CyQPyligcYKYAYmvZGqe9IFYRMcMU5f59sYBniLPZDf2ccYQjSnSWKsEw0TE7cxBWS
 hPG8jR3qM0gvu7ffEXRVGONXONHYEc4p4AI62QkjnTavYJz+rODuOP0W+MHYdqeWR30p
 v4nzVik8IiwdMR+tKPV+B/sn3Nak9EKURySImeyOcbsUkjMbYs7z9vFVOdgMDTpb62LW
 CS1amxeP5TdZQJ1MRolyeBm5Y68OEI/GC1ZDT88QPBfah84vcaZ15Z/WllW3bhMjaD8l
 IO/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844877; x=1798449677;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
 b=VJzQnfzdJgR14FJ1bMQp3brpfujyezwETGTa/BCC48CYJQfsftNIGDqewTOW9XeSFE
 pKOvj8Ib2bEJG5HFsn8hzmYZUkOrh4XYZY+vu005OzQlkQ7Z9QnJNeZbDz3UTGKoHTSp
 /5NJvNaho5AA6KgovQ+4R12ESFuQsqaJbR5ibJla8ZmBvGI/PuQsaVYrgJNIsy9D0CLO
 whrSpN66tMnNoUmvVHbWXKy2j+OgW45nSIm3QPc2974WWlrjE0XD2EsawX9eg8SOLMCu
 CuEx8o0TGQqBQth8RnBp9DygMdp2Hv7ZuJOdjyPUww/wBVYZsxB5fAuMx7Q+aP3n4I/K
 tr5w==
X-Forwarded-Encrypted: i=1;
 AL+hErHouNaLC9Z99Iel31+SCoFTN63OcpB8Q2Ao6cjjfDRcKJSGDg4fZnCGEC8Y9gJaa43pnq+CXMFow+8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHemWjIKnFwTyVNHXOvMsvoKuPQIThyNjxFdWi2K+flInd2DuZH
 lVa07KpxIgwngdAeyWsk3Bm4KQ2pBAvDx+E2YA+/RqbB/UAHeI+JM2fZfFUyLX5PogxPLyHkvE/
 DRaf2kvYK/dZsbap6Ox82f6r2TeWrAGGJM2g4yHmpH1K474FC1X/Cbv6hnIMYwCiAaDu1Zy8=
X-Gm-Gg: AZFdTZfLVFyu3FAg+5+95me5Wr1WVhkOkc+ibwoO4x5Rvu6oyGjsKh7Je4WqrkOJFQw
 US/5kRFMuNHdJeeCYpXC6rUgvaSUf0+8LvpxityVciAIJzw3asqScuoLDDTJiH42bqI4lMUeZ4n
 g1PHgnmqV/+PF5t6mudSX6/NJC6HbpHstdBEjXv/CMdtT420wWlQhx3b2ysHu0PWbgspRaqOFxI
 NAw6dqXwjk8dyz0KdzvOhx34/koXMirYDfQTH+7p8m10o7npo5GNMunRs5/RSOaTb1MK0yccGmn
 +DrrptdTneFDs2vHK2x8X+P8dJ91JYCv2b0AhYiAZORi6fki3K8mGl1TaMQ+arO210rD8wvUU+e
 Xl9zXTMVSFsw+BAgSkFhucZ6J0q4vd7F+i41mUAqSBrDm77VE6SXZQGt5kgK+s2DgsPPlz4TOps
 9KLtVZXw==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-5606a42b106mr123768931cf.0.1797844877158; 
 Mon, 21 Dec 2026 01:21:17 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-5606a42b106mr123768581cf.0.1797844876679; 
 Mon, 21 Dec 2026 01:21:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d02e5279d1sm820365a12.25.2026.12.21.01.21.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:21:14 -0800 (PST)
Message-ID: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:07 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzRWxVBsQRv+T
 yvwdqAiyyOXMT9AxroFdNsbsL4gZTdWKfQjzpcwgfVTdq0FfsuVFY62UiquvCPs5mE1BSmuHh3/
 f3KmrT5R9NF1JVvvJAQHBMAgJILOR+c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwsqv6vg4iYHb
 idpXRxA+A7GMY0aZo8sxpWr9fe5dhAL+hnVmhkCrVHAoyLObPUVfoeZUW7SeFiUq5TJXecDA8Zk
 lbRtRjSubjC3Knjig6fVnnCdbylJeasc0BVuR+LckmezzrEcC1eLEO4lcGNtEt86F9EIiR4M7bI
 8t2UjTn2/mk90xWXmQtYdnUVtUNTPtWABW8D8TobjrNbiRceEmdTZkPIMb7iiOpjSlgP4qUxk1O
 R5osTbU58+M0M6khr3v7QHujb/R/MHmxxB5TsWd8oThnLBtcs0pmjyWOMv1gzxb2psRJVh0pjvY
 0JrsN8/ba9zXLB42iTtGGdcigrxJC6L00ZnxAzvagofUdAfxVVE24FjQaFf9uvRQPr/wq0H92L2
 OssRXKF8fNeGuD7O/gajh0yRaXuSSXXjxxhGYt/rtFQaoFprdZ3gw6WVoZhY1YcGakZoZ/qSRCq
 7H+bnsf/voql3Icsdaw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ef8e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=WDuCb9DdE7Rc0gkkoWoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Bb0-zZn4Tw2_msD_VkwmjVGJ3r6kEeaK
X-Proofpoint-GUID: Bb0-zZn4Tw2_msD_VkwmjVGJ3r6kEeaK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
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
> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
> 
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This belongs in pro.dtsi instead

Konrad
