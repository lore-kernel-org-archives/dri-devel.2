Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B197606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbyxxhI/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tb0nZZAw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BCA810F489;
	Mon, 21 Dec 2026 09:25:02 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A17E010F488
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:24:51 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pqkO3564886
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:24:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=; b=KbyxxhI/1NXvghG/
 UZY6us0sRAPL2+pLW3OsVPwUrfaT4OlvF4Zf2756wRzo1HWxNbL+fjAREsCrn8FK
 xqjvUgicwSedk7IikVvUqkF42MoyqDWM8O9b2w7/r7dWUdMVQuj0LjGTGQP0AYMU
 um84IDIcoxBBm3R9NugncRwA+zSHMxthlMMYbZbYJanF5B+jCDHlm7vfx0v1qqEH
 bkqE6fXTJQ/lk0HOYOyB1Vx4TPSHBkPzCo9HfT/lwTeYPXdGCHw1gNfH/q3QxEUc
 7RwQYhiTm7TTiqFUndizilLVcCXwlh+Xbwgrg5/YmiU59RGz1JN5U4azHzgted+C
 Al7E3g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rpf7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:24:50 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92479c6cd5eso7912436d6.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797845090; x=1798449890;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
 b=Tb0nZZAwWPuLfHI+1UlUsh78jcKqWV3iqayPx+bP5fWooogLPYPozSDHGNvjPDBQJZ
 9ug24Rjn5ZmEyhwIUSnkHx1N6PHgMZPhPZvk4c3uAFo30yhONsruv+iQ1Ih6uNO7ilBc
 FBa/JinIwHZBQAre8gqczH18mkuPHq712HFBkDBxVz6fsPl55OlZzlrrym9NjMW67/nB
 L5W2J6TMRDK93kLHpkMSooEpJc1/XdVODK4oLDjpnAZ7kvMAoLKE5BUGcTCrq3uztxrg
 1Y36Fn72M+ExBQhQ5nNtmomP/AOVztHRplVFQs1qNRkmdrfCUKnImNXewf28z6txWaVt
 fqkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797845090; x=1798449890;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
 b=KtH55Fre7BqeLnFmIbenjmLBZwLhFKJjNDMLEGRi0wuTFyuLyzR78oaGCmxL++szt7
 RIkLMVg4lEYTDlQ4h/Pk4qLqIhxts0XW+hjYXlODWI5IWK+rqP+fbAeSLYiKN6oEefYE
 J/KlZe7eeLCRGSxpASD4jjU3QRAZDzOLzVkCfgaHHRUUNY+J6shl6EzBG6fLQsaqca1p
 nbPBg21BDKtOZmBCmfBu7QO7Riky4BoKJ9ZoMYxVmoAF4lFXN9u4STOBohmnXFilov/C
 KeZqs9yrsQ3E5RDaQYPUaDQFHOLFr2fo3dRTzK63M683tmT7+MbfkV0XDQL/sehQv4JQ
 5Uzw==
X-Forwarded-Encrypted: i=1;
 AL+hErEP9Jzseszr8fEr8seuSIqDhaoUDtPCs9MW5/EiS+SNqf3yUGU+wNZnHZVldMqT8P3m3tkEXEJj3YI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbOVGmxRg0HN1zxV4oRgMBQhpAEmapNWJDVCSvxNoXGorgZUrq
 4XPJhoI2Ur6YxlkkbZnCfbXeDzZNfM+olLjL6JJsUdlpToSajCFP7M4ul6pyFbxn9CZMTc3DN1M
 omaQJ17QC9Sx6yKx9Z61/EjIsjE5OEBBc6GXTI76dd65F7F0ZagcId2lMVxo8fK1ibZ7GQ6k=
X-Gm-Gg: AZFdTZfLNJNBkvE9M4gOx+uhoXYFjq/McUe0bnfrElGq2ChSGADiWsxkcVPckj27bN8
 StOrM5sSg5v2SYWpR6qqmoeJWwv6gxsuKoDj/7CrEg1Ophc4H3VRiYdhB0r0sPHlwiZkiWPl1Dy
 3tAdZjXL49vP4JZpV5KZ7AQ9b7+PmaM4xxwQ8D4Er8/klesQKbRhPWk9f3aoHOzw6Po3WxnkEuB
 QasxFnTZ0lfNjDIDuQI0AElaGPJQ1dQE4kY2Br5KfSQnzVeuA7ZgULD1R03nDn/aRQxISNBBhyj
 7cAibr5dOelCiSVz5FBrBFiYEnSYQWewCkFnPQSGEOo5iTfa6e5eq/cO8Rkh76DO8RJY4v1Yoq2
 ErZh+vUvj8qPtaoWpkQaPdUglw0TNqFW9UnQiC471ELaiZVxdm9ER7IV3i75sJ+U/dVZ1kxyHkF
 /IWRBQEQ==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id
 d75a77b69052e-5606a50b7c9mr126086481cf.3.1797845090006; 
 Mon, 21 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id
 d75a77b69052e-5606a50b7c9mr126086131cf.3.1797845089405; 
 Mon, 21 Dec 2026 01:24:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a633975sm159421666b.54.2026.12.21.01.24.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:24:48 -0800 (PST)
Message-ID: <73a81b6c-0ae6-488d-87a1-ec78caf744bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:24:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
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
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX94iwL3NziNmX
 tu0N54NwejrGJ5avI+RhbiTX6NJBiM0tLr1MJdxme8KhhYEJPqtoy47XDRjMaLrB9Jl1IJsGInX
 anvowJnOTJDmONajbsv5Csxjcoch4To=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28f062 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zaS6FyYYpdT9UCeoIB8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: mG-C6CyoZTpXOS6Y6abtLwjcrdiYHnAo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX9d02piK/1PPK
 7Mv4d524HhEusrDTRm2kte0nAtEBfj4u9KH1fvfXnn+yerVe5Y4mw3xKf81s2wchtAstsZSOarw
 iB6ykZwp6s/Zcaj/uxB0dqcqqJqvzNQLz/8gniFt+IigzReMAi7J9Hst1X+qYtqand0o6ARqTkC
 na/ENntbiItWgWoniZdKqReQJjXJhquZ2O4YfU9FODg3Bxl3souTtHQXAa59RDPw9OPgLtNb6Rv
 fuS13y5460OiYufOOBZ5NlY9BotPvAg0iZn+UZhs4XEjeB9PVJyFbA/m59qcS1NJx3KzV0zGpOj
 hSNOW6DIuM5/UZ2tKiF54NObDHgbckLru+2VD5BN2z8Ot5CWX/YEGgkgSEmDPXmHxw7tb9Pyj7c
 oSYRAmEQebVTCNWJ9HdN5g9QV1Yyl8zv7w5wrCDCC67Q9/7wVVor4jQysN6TGYz2Y4ATmYztvgV
 8/DvP8DRirSaUUVC3TA==
X-Proofpoint-GUID: mG-C6CyoZTpXOS6Y6abtLwjcrdiYHnAo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU rail stays at a fixed voltage whatever the CPU and fabric rates.
> Several boards also pin VDD_APCC, the SAW-controlled PM8994 S11, to a
> single voltage, db820c at 980 mV and the OnePlus 3 at 1140 mV, and the
> MTP and the IFC6640 do not describe it at all.

[...]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg = <0x207 0x1>;
>  				bits = <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg = <0x13e 0x1>;
> +				bits = <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg = <0x13e 0x2>;
> +				bits = <7 5>;
> +			};
> +
> +			cpr_hmss_redundant: hmss-redundant@24f {
> +				reg = <0x24f 0x1>;
> +				bits = <5 3>;
> +			};
> +
> +			cpr_hmss_aging_quot_diff: hmss-aging-quot-diff@221 {
> +				reg = <0x221 0x2>;
> +				bits = <6 6>;

This will need some sorting

Konrad
