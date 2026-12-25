Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011C4606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 18:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MvzXYnDE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BD6010E6CE;
	Fri, 25 Dec 2026 18:18:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5AEB10E6E0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:17:56 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BPG11C73903077
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=ibGUq7MGpMtF7CYpm+tlt7Fg
 vrizsWQrS+6b8Mti7Ps=; b=Swxv6dkAF3nwDd2MMIahxYpm57JLa2Ziz+cnsxhu
 b6yIY6Q0BqOYw/LHh17vydhYzung3PUvv3gqKdsUdbZmXKfDD395C5pUb7Gjg72c
 2QVg+mBY0mMSL2VXOXYWcyBqdUvI+IM7p3VF18z4pIRtu3JPtNemcYhDDp08+hal
 vv8+Dtif2R6ZHLhVWP5KoWuLBrJgMTrIomzIp7iYB/y41g4YL8pf2ha6/yW3LsCl
 arcMyfP4pu8h3Aq9vv1gbg+aA3SXXLl0cDIM62S7HAJpagmOM8XDlJkwEHeEZm5g
 aV95mGrUWjPodYT71l06I2QZIbWGlGI87GbhanzpDnyX2A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46s9eb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:17:56 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93909014c85so743370585a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 10:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798222675; x=1798827475;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
 b=MvzXYnDEf7o+gDJryqS7GuQqsKl/knfLOSGfrXwfZssFq1hfwdRSE9riedR88jJ+Th
 S6ys3MzUrNd7hfud/ecK8OxAsKQMTeITWs+bGUOR/gKlRlqu3SdNfOjntGoSaNDp4SX/
 ixB1aFjaAhW/JzeTk1g5bA5U0l2R9g1NQ/DWZ440e1/GPQ7wVyoOSo5fhlidfa0ndeTo
 Vv1RhbVmLS2DerSHWSO7U6G8OYguApndfWjpShePVphSLkgaaRsjSN2aYNVgneL8XzaW
 CEb5nStGXxa31IQBqG6J097Qq0pvYrtehoJawhiHkuOPq9BDqwh2iJB/nK+UONxhsgNu
 ByZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798222675; x=1798827475;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
 b=bP739zC/XUlmLzXtk+CpzxWWKGSo/HOmopFHOSKUb92D1urnv5AdsTHHVSSUmNhwCZ
 B4dtq4yfkLBZITLTFLNRgyWTO7LkFCKfUyj9meXwUj8q1X3mF7nAeHxcm+f9JH5u8M2Y
 cilhCd5Q8obYUAHCZ1YQHWXTmq/D213I3yd6A/eoJz5h9wVj6R5O/D7J22bCi5m3RqgC
 M9WmyrnV0nKdjbX675H0G6MClh4LZwtrJHgBzEgnW5MYyNjmXT7e5Aw3KrDaagEjRxn6
 40P5w0xELqhsRRm8QL8j0AR+gpc0Aa884pni1k3ww56sC+xLeq4mZerfIKWx2SmDZF9v
 gPxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFAtLZEBfAW34r7YxLfWYYTY/+Com2IobkppWO++jbJHnpdUNXORfqtWqjFRwT+/W/3Sl60QGaptH0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFdUvmCL6NuhA+KIZVpB1lgUZzt4StjYMwD5y+WzWNQ6O8GgegO
 cKV671AuzhR0VeNQ6pfW4yJu6SN45UB1hglZnnOchJNAeGB01skvmH8XpZ8J6jIg/DeLMYF3S0x
 3R7gVdnkJGH51HVQoMpsvFkdry+q/vAheVHfLDuh09HGXK4pJHm+wGo1dgKCgGDcZLBcVhh0=
X-Gm-Gg: AZFdTZdF/A4b7bwVEvEGx2Gw07HP5MZqkJMhOA1Kc/u9Mm0Qdj9jX+gA+mnJddRhzYs
 OCjRfmWc8NDPVSNGkIdw/o6mUupzP6lLfS6rZIH/W4XvRhv2LT1viKvNEHWSsK+Seh1cROoG2JS
 kDNBzEzITdxhI49i/GuJWz9vEWqemf5s/c9AxfqhtTEWvURnRJzYsWi8pcWbunqnTsR8VR1qN1a
 /nRq0ede6HcyxC3flqmSYl5shtGa5MdQysgHJuXBfpGEZVu6cH2Zz+X1xDxlPvOAoAXkphYdY55
 O+JSWslxXUqkz8EsoUWPMCntUCjD3yBMVUnX+tGbeaqBSnWJhpASuLVkGdQLEm/T1oHrWlAgaX9
 zXaUdTK08aApNcdptY7QS8EicYpkZ5MdDu7DGT88oAbn+LKDibHD4RLIR+1MNtkXSuiyhAcMJJq
 +lyofKa03gKb9aMY0jpSK7unqX4FbrR84DAKN50R7R4wYrycild328IehXf/zfdSWveaAnD4D1
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id
 af79cd13be357-9562d36e0b7mr1790301485a.76.1798222675094; 
 Fri, 25 Dec 2026 10:17:55 -0800 (PST)
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id
 af79cd13be357-9562d36e0b7mr1790299385a.76.1798222674680; 
 Fri, 25 Dec 2026 10:17:54 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27baf0sm46779461fa.16.2026.12.25.10.17.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 10:17:52 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:50 +0200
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
Message-ID: <4lut2jhxecojshrkaxqzwpgzvwsdvapz5k2hetikxl5l3rn5ly@uhnwpw7iqsla>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
 <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX60QHwpLCirKH
 ToG7Cp/7vBPqnKYGxR9gbzSGDFdMjUp6toXh2FuN2wIG92+wDZdF2rOANqRwqWLuPzpaskamGlW
 LXaHiwsDkW7ols0Whj/2S4OhJX5bKes=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2eb354 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=JtnVyXTW4uUqAZC1aK8A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: FfusG9IcTgZOkPypJ7U6-pFtN9sYQJvj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX53j/7YfPwc0w
 u6x1OpI+xiCyQOFN9kTOfyGo4IklpWW0fLBJHA4uunz3kDzeiyOFNMn+YQzZ18tsd/H9KnjIWhj
 qb6l3ooKtYh+Rr6xUt4/I/9rftje1Gu4RmwBHdUYqkDxu1LhdX+JEe1wLa5EcJu07rUWt2AAPWp
 nr9CDmp/TfwBf/0secJQviAhQ987PTqzCxAtwffNxQ33LSIZgyFB64GVXcXHzOXhS7CMw9Am3sd
 MMXkH2VqQwRqItXbpdjRkV0V6hAIDFVVHX2SEUhwYkKx6XQNx8GFU1cNuEVJ1GUpq2v0oFMAsHb
 tb+PIkFQNpB5dDLxXDgqHvESDh4e21du50wAYP1pJc3iKR4Wccw6nxkGZvGAKpPhbkSa0qWkIf+
 Q0K/eFLDyw7Qd1arUXBuohYFJFCqsWQwKeOhqdl3jSMCLQFveZ7Dp8ptJ8zuNoCp1u/FXP/GtgJ
 sbuSp9kjiowvEgpA+gw==
X-Proofpoint-ORIG-GUID: FfusG9IcTgZOkPypJ7U6-pFtN9sYQJvj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250072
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

On Mon, Dec 21, 2026 at 10:21:54AM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> > On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> >> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >>
> >> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> >> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> >> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> >> scales the rail, the top corner can ask for more than the regulator
> >> allows.
> >>
> >> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> >>
> >> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >> ---
> > 
> > This belongs in pro.dtsi instead
> 
> Oh hmm this is a spmi regulator.. perhaps we should just create
> msm8996-pm8996.dtsi like with glymur..

Or like msm8916-pm8916.

-- 
With best wishes
Dmitry
