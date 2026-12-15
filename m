Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A49606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BCwjao/2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA7C2112001;
	Tue, 15 Dec 2026 15:42:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6881F112074
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:42:13 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1A691238324
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:42:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=; b=OeKeR+Nb6TVEJI0c
 O4ZIA/4TyKc0I6zc3mn6NwZp2zei6XII7J/pJ522F573oJO3BtTq9KCWKlZ3t7Bc
 Kqh6hzJ9uTlgiwE0jVvTJd9VB11vxsrzAz9hTHFX4RuFVFuNeWvOPRPOxoVJhbGx
 XkQ4EqnhkPOOl+5n6J/Gal7TOU2VvJIRtAnfXmQ8Stitod+X9PNpIfdP0mkKjfrM
 9qcGBGRztzIonyhPbMrTs39PXVXQQ0qzlr1oQbQaomKczKCiy7hGf6bpPXRpgmcv
 p2JAW1VvGxUzWhICyzyGiVmbFQr8KCrB5Yfk+hi6f3TFeeLjnlH95hzNNXDd5hgq
 ARILmg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjpub-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:42:12 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f01662579cso54699e0c.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797349332; x=1797954132;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
 b=BCwjao/2dnlpE8p6SN/GcIg8Wh2foQKOILFYteQ8a/ee3cPN07B32hfZR5DidLzGY0
 u6fcVxI6q56d8UT6F3sEoU4Sv2lQmYtnnD/ODhbPrlS39x3xDXXP+GNx5abH3sTHviAI
 wgm3n7NZ7nPH8s9xBquT6e9Jf0sh1vt3BSfQkMpFXGUCidIC1ORarwO4Bpd1mg3ltKuy
 rtFLvfG+AYIIxzQIN4T/V1a1MuKNUamVn6RK82nqptnBXb5lkAn0PFcONvc0t/PB9lYr
 qV2oHhq7IeRTpLrDgYqvwQn3dZgGwMFouKkfhVkSNyul2IyMafwvvqF49CCoPyZMXR34
 Suow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349332; x=1797954132;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
 b=cabl32wt5vlww/gNPb/NHtyc1wYrvIGoJPpje1ctu/DaSzYhKliRffO5UmSw42spnG
 3yTJTf+3rYLHx2L6Y8lHy7CLqi/HbhFxqjHWJ9l1SgAi8DMOH/SZ2kjyDisWe3ntnuA+
 WmbCPjG4ccj51ZOQh8h0l7q2At0ii+tXmY3CDAJ+LS5N5wVzzdXIwiufcOKbvEXkKNt8
 5byxrIOiepWDxqqVqyC7w0Wkq4tbY9FZgCQDqPpQPGmuhUcPWEBvdKshVM308UME+A5g
 kli2l6x1NO9FTa6imFCMvTooNFGxCIaYcX4YcLyx6M56rQw+c3JONHe4BEpx6GyHpjCa
 0wOA==
X-Forwarded-Encrypted: i=1;
 AL+hErE98jy+R+WoWGEZvoJVsYDQQiW/TvMLDKfnliPTaIMPnP1Rj41cC5iQI/097qA7ZfjrxSf/CdIfG9s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkE2fRctVp9d+75W4VL8eyuckM6DUWaV3BPfkczeQbdF8cQUsW
 U73DMOkcDLnhyJctvihRoXS+Vz2T4B8FoKht78KGiOC+ASboDzbvcuzlG/oC42Dy563DkqYgteK
 VXG3587U9R8fyEnsekddvlAP1YefF3CzcPz9le/OX/jQSLESI0Gall401cazYRtWNseXkZak=
X-Gm-Gg: AZFdTZfodeApMfsxjrJlTyroASoqDeGLnGipqVFX4Dldluw91UC2WE5PvdsjE9+948v
 0YSsXZkVgLPSaoLC+Ipn/DRSYRgEUhOT+0IDwsBUYPNTVlu3nNHeUR4RDVfWukzfj1VB0PFAVZx
 zUYVZ9sFreY4YeI+4G8SzM24w0cxrL6iSoLO7TBCBSFEgL6NOL7MFORMNBlaYFDCYxyA8tDyPcU
 x+A8hbEzIg75pHK45b/J4KlC3PgZnX1qY/cTdIrJ+QT4ETOYmsKPgb/cY/oZZhlMp2vuwMouJu9
 j6ZMHkkKFrMheyDRibUrf/dYkiChE8Fa9Qvjw/KSxVXfakl+jWxfYx8OrbjcEwEnDTJF5Q92jce
 0jCCwkOZWkIwpVfZIENKoUOeSFUb4MNd4BSx9nPJLOWvChNymQk9YqJV425PGu0szGAqE9KY=
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id
 ada2fe7eead31-7db7c0ce964mr6837831137.0.1797349331732; 
 Tue, 15 Dec 2026 07:42:11 -0800 (PST)
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id
 ada2fe7eead31-7db7c0ce964mr6837797137.0.1797349331216; 
 Tue, 15 Dec 2026 07:42:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8060f8c32sm838625a12.28.2026.12.15.07.42.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:42:10 -0800 (PST)
Message-ID: <78d5ee66-9747-4138-8f7f-28091310d19d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/17] arm64: dts: qcom: maili: Add GPU support
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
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
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
 Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XAme-9piBdUeLkoUyMDCqZ3I_XuanERF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX9oVsseHUBE5e
 u6c5bYtBupH8B4znJEkGbbAzwEllUguggjZxm/E4lqqPFl/Ry+rn9Y9gKK9rI09aiXDuWy1YE3R
 g6Z2JowdI50xwzjM0YLl400uIgkJaqp54EZt9+/FCD6ewMKbTu1Cq7Dih5ghYZpuFlN/Zf+6gCk
 /FUJDaXs401bhH6eNzB3/pctZglUk2yM87Juw9i92Q9wTIu3HOGgsEFi6Pv9hBxdKSEdXIerwPs
 nnawilnGOwp+fS1FlZ0CWKbtjbiNrcwazslCDutxEYAPibhtInxA/5/gllARLFhI+XoWFZkrsGc
 3N0ZENYpAIJ/NoSgeFroOfuU0MSGG8xl6CNJ6eT8HGkh8EE28R257RRBh1cVrgTFG7US14q4S+j
 ucHCJ5yQ1/rbQ/sT+I4yqiO/uoGggXcKhDVjSKZLkiaPjRJZiZBTjPid86FCatAiT0U32W/vSlR
 EOLIOLCOeBgYMbUbIyA==
X-Proofpoint-ORIG-GUID: XAme-9piBdUeLkoUyMDCqZ3I_XuanERF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX1EKhFvnImSdF
 sfLn+G9CCirwFRWuCjOvMr5B5zvqLeZLzlyFgg6e/gj7XPv5ZhOz+Uvf+NEkNkaFZuPtjOYy7Iv
 MMKzrtUi1DaRWUQ2C7WAu9IDGVcfTDI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b215fd4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=vvAB8UJDfwUDwcetaRYA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062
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

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the GPU and GMU nodes describing the register maps, interrupts,
> clocks, power domains, IOMMU, interconnect paths and the OPP tables.
> The GPU node is left disabled here and is enabled by the board
> devicetrees.

[...]

> +				opp-1450000000 {
> +					opp-hz = /bits/ 64 <1450000000>;
> +					opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3_1>;
> +					opp-peak-kBps = <20832031>;
> +					opp-supported-hw = <0x0f>;
> +					qcom,opp-acd-level = <0x88295ffd>;
> +				};

Sashiko is concerned about all bins having all frequencies
available on all speedbins

Konrad
