Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA14606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 18:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BiuYOSLS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4A2D10E3F2;
	Fri, 25 Dec 2026 18:17:29 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9836610E3F2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:17:18 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BPG1Dh5776682
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=fpdU6S6PJOEkYJGlSH9laCbO
 vYCWOt16RLRxlhAY3FI=; b=bUXGkbjk9e6GxZZPD7jncb+i61poekiUWnhokTD/
 jo/Z8E3mFVK10h4HiUkTVjTmZ2ZhOZ2BQ0nR/8nq5CI/x4u0Ml3UoExxs0FmcvAt
 IuWaWnb1aNqRUYXk3d5CrMWdzrt00Tsms/jjwS1bcNYieeN8ncUGYVQNWOeY6tJd
 XWReUwAHyNwkHwPJCpXHXsELD+0GOksiTa1A1IKJdWlSjPf7CFxOde8eX6EPPPRQ
 JglVPEAvSVELY50fzVVKKlKIQpMTFBVVowToGkOkx0CEE9YbRLnnyIItOrWurkGS
 o0YtUhz9MWPChQw5CGPBySv+ESw8ti64s69JJShsc1jemg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v9a6f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:17:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95275a70b81so721877785a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798222637; x=1798827437;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
 b=BiuYOSLSGyVcZVlYuHF/6O0gq+YT7XSIP04zYf8An3ogRQES3qADJawUG7lKw+zLij
 5txpvoSIgibSUL/sv6UElaXiLl7x0R600Npt/dl3KGZ1YV+aQOjjC9q8gnLjR0JwQ/DL
 aQN1jFU4sZTFq4JUrP4pljSbRl1mC29bxKrRnuiWLgrF7coc35GgGZIgkj4Kapqf8v1c
 rgL7NMWEwa3IH4jLQNWMzn+UtpgpZ+5pqk9IdLk0GVZ2cnO+sPgK8DO71IKYOPPnesN9
 XBRSK0HdXFSO1l+zablx3dsAMC2X001Dae5wcAH8h5PpZphUYbKEqGoiRlE2eLjGf0kZ
 nbXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798222637; x=1798827437;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
 b=kMF30JFBkqIxMumEXrhyLelqsxbTsemXIKPXngvws+EoY1TA//rWEs4rfbTriDb1Zy
 50Xh+dO2gMnDXmqnGVLSgaDR0L0fen+NvHGmjDTLw5YQ/Cg6v0W0a0HQ1cDckTIplDg0
 ryYgOJfZCbBpho5VxaiGWtQNfb2Vu3SZIseIePQlEOlBqSb1ZhWrHcMFIsBjT6h3jCuG
 Bnqg/uGauQzPcamJE9SzbktC7qrtQ5Q1zOjBZ5jngURNkEQqANBdOakZfrlcQVUm8VwP
 zhTSYg02q1ofhXc3m/y1cmFTNYjF+051smNpUWlkUa4iOiFMBJVeEPKWLvNbc/nGY4O3
 xjvw==
X-Forwarded-Encrypted: i=1;
 AL+hErEyLfucaLkMIFvyW02fmSw8NV1OoIvYU4tMQeneTY7Msx0OMB3N921G+DUfnkAS3xjoJjzyay2UwZA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uErYH6doO1Dd9RkniSxi5LTeAZnGn3pggR0PB5/6M1Pgqx2dOSH
 P9OMqI5XlFRFfmoGLUO02HnvmM7QEHPKmh/X4RD/XcehyfqIFjnUgLQfp4eL2hfHapTUXEX9mOx
 oT/zOTUoMLu3pWIJUDsPnTcXQ4TgZZ+38vZxv+otAQ73k17fjq4MApXQ7Pf66rAL1TbPq6BE=
X-Gm-Gg: AZFdTZdRO8F+fKr3FWTWPy69xys50BhiJrgVD3Hx4zFNcFrrzDSB/9cs5KnUZd0y2+9
 JGmYfy9hZ7Ecfl+YH3d+K0bIPuNI5V04w7EYl5XLnBu7/x2XHP+3JBEvmLofsvq3T7DTcYI3XzB
 LTMkarFlnWNRK54M05vZNSrdej3ZMM+GlzOlYWZ5e6bsAivj4eyboqpuZCGD6a63//XJ7+UlNLb
 xZsHYd/33aug2NjgkOJB5E6UP+yDArDdSWwT9J5mBuQPQil8wqI9Av493bhuZiFpGuSGir49iDa
 hwKfNFqlaV7iHQFKOJl8OnaLfvxQICre2sz5GUr+MmEUN83//YjecDsUo+I5llwLvo+iikWdILI
 XJVcEX1HmPXRuXCCPkxOBpAMt9ibvYoeWLfqpA2Hq0W5teEqaJMco1OIfYcr8+4ngTdlK8IZZCZ
 Y2kHFioBQlV/esM6756JICLkutLP44yfyV1j9vMqNE0MTmFhb+OHvK/hZIx+qyOTS0awSuqVje
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id
 af79cd13be357-955a32ce4f5mr2343815385a.44.1798222636950; 
 Fri, 25 Dec 2026 10:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id
 af79cd13be357-955a32ce4f5mr2343810185a.44.1798222636480; 
 Fri, 25 Dec 2026 10:17:16 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5af6b5226sm1930836e87.4.2026.12.25.10.17.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 10:17:14 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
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
 Yassine Oudjana <y.oudjana@protonmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <wlxorady6gxruwvfnbxw4qosoyuaphnjbyaprl5gtxskgsfazh@gfwiiorcj37b>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXyJw2eK/hpNYY
 2ztgrKKFqLvI3g1JlrAteNtFzvsigQOZCqFTsPpg2hiCvdMP9WHM+0PHAp2l9bx5M47F4SOaTX6
 Mo0KPhisey+ZChv9n1qi2iNe+TPm5tw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXzracrZ5DmOEt
 8b4Vky7ND/xzNXwH/+W9+TfaJKAQ3GjZPRsMYRCjq6Uglg4JnA+jbMmHbj7BSWDF2FgAnXLivZp
 7Br5NkOCVgUTovc2Y8eWDVrco/ZSaTxjqaQ5/tUCE9aPHKdc5lmW424bGikea1drHKUOn70rYdE
 yDjjS+fzgIQe/dGVEfMcV5NWfY4VLrVnZO7KZ97QbwM6RfZ2lIeZ3sNT5HfYfM+7Ujc7mo33hCP
 ygCKPekoFGr6No3fgWGA7yXGDvrjlZpnRCYIk7q9R77TunOCAOJEeYtZ7gWn23I8wSTD0LKhQBz
 V3oucv/JjubVaIeFngzSWJib67fgfPepLIcm3U5Olkyq+vwj2WPYuVCyO/C3nxlUh+yA1F8z5zc
 /bA7oo8Ks+/OfOMvLHRkDVm1ooZ+Z5R6kyZ1OuyjpXpY5JqFw4ewzXEadaRYnHWr3IPun0a9fGJ
 mBGhtteez+bByad8AqQ==
X-Proofpoint-GUID: 97FiYheFT0UUcZJcLuTbdUy-Xo9JNH2i
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2eb32d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=XvO8aFJbgqLWlLhfcPgA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 97FiYheFT0UUcZJcLuTbdUy-Xo9JNH2i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:21:07AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> > but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> > corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> > scales the rail, the top corner can ask for more than the regulator
> > allows.
> > 
> > Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> This belongs in pro.dtsi instead

SG is another name for pro. I'll check if it should be squashed.

-- 
With best wishes
Dmitry
