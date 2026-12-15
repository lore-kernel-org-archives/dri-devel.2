Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CBC606A339
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=McH3PT6G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1A8010FD03;
	Tue, 15 Dec 2026 09:46:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 399AC10FD02
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:43 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF4tmRc1465266
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=; b=Rq7toguDPtAOJZP1
 ZCaWu9uwOxQbRMJ2QPG9X1ORGxy4BDqz2K6M9jUrzBkozJ9yJai2/otiWzd+eCc6
 xd/Kw2MawyX1mGIT2pl+fsRa0mpCD7Y2N/GcqHVGDCWxey5xmaxKW8nnI8SFq4Pl
 pSrcvhNR3baRU7KN2VjuxE5q9e6Pb3leZ+dUjSGtypb2B5zCLkDEtMVbY2IxaGaW
 KetbOfB3HFyXYtv/xOT7wQkXD5+nCWedVE5t2cWj1XhOW9WUXwMZyTeN+NV6HCWH
 DFgSp2HS3bCVnKusoK/T1pODwfP+0/d1qv3VyblMsn5UlkFYkKWi4Ji3U0kPhcZI
 eEnOPg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy414xt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:46:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5360b8cf8f5so1077021cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328002; x=1797932802;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
 b=McH3PT6GM/3lbSHfqQpi0JOmiOmMVKZ+DhJIoxaCp0PHGvAFRUao9mbNy18qvrfb0r
 4CBJ0Rt3qwZ1Q7ojZnsWBuXhspHzcqKUjANzFEcKlv0cptLAf8HyqXJJRvg4Iyh6i3O2
 qLmiQjY4e9eZZzisLYv6xo3jjmu9gvklX8QngMdthJo6GCg8yuXGj7iYO7AwWRPC31X3
 gq+R3gXJWyWSwSMLIDAR0Sr4N2Fw49WgGoNvtZxOo/V9TZ+eNFmiKqaOTIRix7nrYO6q
 Vahdklw3d02bjsKqfj/T0O8g9JjSwVoZ54s16I7tBS17lsNsANwjl+eW1HtsQUFcR2gg
 kLfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328002; x=1797932802;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
 b=0tZkqoy3nODLrO8JL5Ox2wN0g14arbxrjQ+mGCtv+S46/Zg5BNAsZ6mA9ngDNf1iNf
 yerpviUnyr6Llr+zls63P9CqrYt7a6YMrie4g4J3/hTJww6yb7MYjw99UzSlNXKHBVZx
 jqO3BpjKnHfaaAqSJ2UkgAFaUpIlR0d7NyLXcVWYUrBlkWfg0U3mupc5HNkWuP14rzRK
 gk5ra9eDJEIeLjR9wGwogtGHzZwfAaBagXRsiwyZOA8inqG4SaeVoJMRK3lKttD+MtER
 Q++RUdYtdW3RGuoPFP5jFxRDyMG09ACZ4sMA4TpoombeNFWaTx74ZyGQjZ+XxuSv5ZuR
 ELRw==
X-Forwarded-Encrypted: i=1;
 AL+hErGoQFLbR5dDpG5qsSWWaTgEZasbL4GYmpj8rRDILhkCdg1sxZTocPmVQ0QbjhbWTZCqDGjv0zSILG0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+YKxr3cleF2loo0XMbyPKd18vu0U1xvPV++zd+ddUWSbrxuwnV
 Mxc+1VnMFM67GXthnjhnu+hiz0SCO3oXB/S5o55b0B8qM66qFGyZDDfWNPKgs2F3mBell4N0G4t
 cqh1hbpDz3jd8vMQ31uNDyfQrocmmlko39R2PY5c1fy9DQ9V8LWy0hFcu//5fcDs1wTwKyfU=
X-Gm-Gg: AZFdTZf0m6kjTlDQSLH0F53Iw2fVRqDzUH/Qg6U+LqbJb9IhA24qUglPMQ3mswBDmop
 tJEKoIPQbyyQbuF/iW1iMInUmol/d/jpBdv9H4R7wxwwhXgLVxK1JeJ6s2GOhMBF1jhgrGZ0Lt2
 kAzOqWXgghe4ICya0i6Sc6H1nh0/ACXJTk0KpX4+Q/T21ZZ0EKzV23t1hfU0hv9i7soL+IptNhb
 mQOqx9zPRMOkiKnD/Ag78MsZ9WTS6qDxdDrx6KZ6qmCuOmTWGOqs+KrO982wJuf5jm3T7lYGVeN
 YzrpNuTEX/5f2gALZctZuJ+NkHo52yJeDVKePCjokmJ1xzhY0jTt6f3C/YXm1CP/xCo8vVTB3K4
 kjI5IWQjtwizQCr43yYJaafEK43mJKgX0wASe0Cmw2GjR6RiJbE+nenoZrL4rTiA6opz+a9c=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-5602fa29c80mr33052861cf.0.1797328001473; 
 Tue, 15 Dec 2026 01:46:41 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-5602fa29c80mr33052501cf.0.1797328000894; 
 Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657363e80sm39857966b.7.2026.12.15.01.46.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Message-ID: <3b40bb93-e3b6-407c-afcb-b6b12fa3773c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:35 +0100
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b210c82 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OuZLqq7tAAAA:8 a=S0lA9zPEKkImxuqWPN4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: 5P4GJgxqHmmnAKqlUP-DBsmBZxN28tyc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXy+xUN9UQVojQ
 tDiAQzwrfmkx42EJOG14Hunh5YnZKPef8ux/LfyFC95j+bZuCrBSf+VZ85pCNZCXrMBNr33s54U
 JBky1sc48V2OkAnDoe4ku+0gSyrTT/vtPZLa916SXStaJ5q/4IyFBDI8Pz0O+vJ3OfV0I59NirS
 tivhHMG2eJhBdyYDkKWfHqA848Vs4ytLkr4pUWONnZQxOSqFFsXAWOoxnpkEVuYlwEnwS0dVEoc
 DmrnxQvd8HY6W+9UaYJ8qLXIbfvTRwqgUIYybJrQXTlBUhVxw2mjf85l5PIzOHSCmMvbNUO909e
 0B8LZvSVvprmxwVBsUkoJhcaMeXRMD+a1Gtf0ijj0MM6jvWO3bwuJJHRuTtYiyA8adQum3AMfgb
 Rm76MByutnL2osE/t60Jete+r1MwVFX3vQlmoma+2seKFm2Sc3zfvNwXpyd7T29/HuI3eNXRvj9
 W91ACpG2rbzJ+nUqeTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXwiCMXFLv6gXq
 kXbjcyRRHM0VPDSBaD55tnpyBzltSmyQKvkoe0vYzqZYx3ILyLaFavOKGAb8srwm0IcM8N5k2qr
 JUajtABugz1vf4lFUVYYeMZz/Rn4a/c=
X-Proofpoint-GUID: 5P4GJgxqHmmnAKqlUP-DBsmBZxN28tyc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038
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
[...]

> +		usb_hs_phy: phy@6c000 {
> +			compatible = "qcom,usb-hs-28nm-femtophy";
> +			reg = <0x0006c000 0x200>;
> +			#phy-cells = <0>;
> +			clocks = <&xo_board>,

This should be the RPM XO

Konrad
