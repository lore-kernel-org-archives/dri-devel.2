Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DD5606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R55C0ef/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7B5710E8A6;
	Mon, 21 Dec 2026 08:59:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B58910E8A6
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:59:09 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pgR1530500
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=; b=lPjkkr9oXwsUZe8h
 B/KN8zU0tvpIRxF7umIbyzMP12q+hIczsnBSzTlD+1f3cENr83oCQKRfDvv+ngYV
 /RvXTWlCuiDfABXANwTy05QtQJVOqiPuvnlQqTCgq0xTmBnzAiG9/yLJwly+PVIk
 Zm2mkwUSBwMyI4ZVK6Xe1G6+0O/5PdD0kS0rwwkcgbgKvE8WYlN+6mwXgFxjheTb
 hHu+eLcE3UPGx/RNE9w7SYPStngsoZYKIoztrYruSxBDGMGqJadzzlK2AYxZl4sS
 85RhVfrbdhfJzwdFz9mxkemlifDplndE+hDLBFoGzk7dZ0kB6ZuHvJi0KECONNKH
 9mxFnQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgf33-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:59:08 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9248fd176c4so2345206d6.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797843547; x=1798448347;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
 b=R55C0ef/B3E8ftafZNDn2QJ3OjtOTkh2230/tiUBDcchNZlNui9O0741MFmxfAUPCB
 FZSkd7IcE/sxQVcebgBaV8ZXoYo4BNSZEqT9FG48gXcRJSYQVGN4D96w/wfe7Oqt5eys
 gBinoVMBs1nqrLE9IpMLISeoErxarl6uFGozbDCsj6bAC5c5xGCIm6fOhzKY4n2xKZhS
 7NStuR70J/fQc71IpPJikhEuL2Z9+X/6TBpJjtx8Zf3qzIsIoqtp/uY+lRwX+Cskt+mb
 n1rAz3xokZUE2VTQf2X3IUz8xM74xpc0usL+ZG4z0GWxsaGsloLHwKkC+myZsV2rNsJC
 lTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797843547; x=1798448347;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
 b=RYxMoUCU+Xw/JGByojT9Nl+SQiZDlxAyr2E2847vrSGDooNRJiw+GGsg/LOJ7RKCG3
 gNMicv96hRTkrgHroRKpv6+UQolGHh2QsmsjZozmThN7gMdNtXZfSipwnjf83i5+cwli
 nzTl6tbDO+kw63uYgNJKcM3/X2QU0RJnCg/7FX42NFTXFTOqNR9L0ex9qGb2DHoxAgHR
 pSGIUsdDFUYzgSvxO8px9nK4gBEPeoUksYmg3lqd38fzF6kxA2vRovnaKWKTAmHYohYq
 xpsvbxr+OokYQg14+1YbK7P/xdaL65g1MQc05OtsgCFIZzsDkC3RypXjLFlakqJyIBz0
 RTsw==
X-Forwarded-Encrypted: i=1;
 AL+hErGSi5ZKQqwiXx+ns75fJ1RHcwodQc8GLApV1A5DKkt37Df64Ac6vaFtxNj5JGlWzE0zva+S4QOJXuo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZKJU6rhKbCW5w3bPWG3LO+ErtHlATPyHcXFo7tQJRDPWNuxTO
 /sTDJ1Tc7gmWrk5zRUSYqB2vWdx4qJ3+AW+hptzMF41JS2TysbOi/eNIYavQGqCgATiEhzce9DI
 xm/WnZ44fEiYfSHG14HEufPZWGaixj6DVfLXldnuapLx13y9wBfVdNrIA1QVqBBBabigelQA=
X-Gm-Gg: AZFdTZeGL1OhAJ1ZaWhh2xm7UZu7ZsGYlH61mFCqwwhUcCrhsHP+LWRaI4b2IW9OMp7
 /9jIlrj+xfpbtH0zhnXcEkGzeXMgJULx/JBCkemkjzjKx3rf20K0TLNRtJSqR/medu31Rcygtv2
 ShHsQzzhC5bvJkV8KrumK78y537SFt2bjYWql5JE5aB3jnDMIpZFaXk8X724ICBeG8PF1SXmzej
 LZj1Vop6fHoc5ypl7gZwY761BtkWlFiJClrmZf5WEeY18NVugBDN74oq0fxJfE/LN08qrjxehG/
 LBhHw208G78ADhWhSs/txCxydL2v/rvTcpQVT4KSHsEo6CVkWEDhTWPyvUydoK4k7pkaLcW/YjF
 hbyNZ1BIB+m0XqyvBERfHqIm7PLI6MKhk3XG4OINzXQ91ckqTTrKEOhmzCpL7CDAf+zvJgkLQUs
 LGEhR7Jg==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id
 d75a77b69052e-5606a50b7c9mr125171891cf.3.1797843547480; 
 Mon, 21 Dec 2026 00:59:07 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id
 d75a77b69052e-5606a50b7c9mr125171301cf.3.1797843547006; 
 Mon, 21 Dec 2026 00:59:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65de26sm160027666b.77.2026.12.21.00.59.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 00:59:06 -0800 (PST)
Message-ID: <8843ed29-a5dc-4954-93e5-86ca96b6af42@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:59:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 54/70] arm64: dts: qcom: msm8996-oneplus3t: use the
 MSM8996 Pro SoC description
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
 <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXxWZIGGvuFwqa
 kvnqBpeD6J3dbc3YB/uU2V65gwInjjPF+MALRjbY9Ezp3/IMR4eDQhgQ2POdt4okfvRlWHYQska
 sbPJVtlJqvbCDcXUjQpMooDURvDcQwk7arDrGLc69dqLGHXW491QskXT9xy54QZlwwqFu9GtwWO
 SUwi0UIhWnZQ81WE4WHklJzIavQpsLvu9almCLziLUKCIIJ2XWJKUvXaXF+cntNCwczq1OHqiSd
 JSCNhlMN3oelLXT5b1yKrr4TjQIHk2NsLDdmQtWHnLiK23nfjnxAYIufsfKWbWacpaFgAeSHCap
 bXp832QkfVwaRA8AvBj3TI8gMlRQ1O5vln1jxbpu1FFvfeJBK9ghQYH9Qka+LJdjHsXqfhUqAGY
 c8+8/0b67AswFL0ymvHECln75sGJOBp+IXkuvYyFUnzlbF8lWFu+PoKh51oTXP6BlDuyrbnNb9W
 Q5rELAaPC41JT6JhDLg==
X-Proofpoint-GUID: C0Dy3r9-SMr6g6hHuxZIkLe6AR3HSN1G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX7ZGYGooEoZM/
 Q63h0upqbiLR9Fhkfh9J+M74cX4K/svbszscLYVN1QheLbCI2RIadara6N3NS5FOKK3rwIp22IC
 pQhLBAsqyaQ0dTN+L/bmLsUNWLlZ+Fw=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28ea5c cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9vQWrh8b_uGCweR4CpEA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: C0Dy3r9-SMr6g6hHuxZIkLe6AR3HSN1G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024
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
> The OnePlus 3T has an MSM8996 Pro (MSM8996SG), but both OnePlus boards
> include msm8996.dtsi through the common file. On the SG SoC IDs
> qcom-cpufreq-nvmem puts the speed bin in bits 4-6 of the supported
> hardware mask, and no MSM8996 cluster OPP has those bits set, so the 3T
> ends up with no CPU OPPs at all. The non-Pro CBF, GPU and CPR tables
> are wrong for that silicon as well.
> 
> Include the SoC dtsi from the board files, as the Xiaomi boards do, and
> have the 3T use msm8996pro.dtsi with the matching compatible. The
> OnePlus 3 output is unchanged.
> 
> Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t)")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
