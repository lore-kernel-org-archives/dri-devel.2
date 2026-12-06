Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF26606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fO3Uu3MD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBEFD10E3B4;
	Sun,  6 Dec 2026 10:10:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 192A110E3B4
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:10:10 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B66a2Ou3460791
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=SJUWLfklI85YtJVx7BFKtEfc
 zSYqsQq+hn8cMYohO+Q=; b=oR8cVUcdSBSfmUdIj6q8spGl6B8r0MbF+z7mo8kx
 PszekVic+x4b7T94HkYz5/lmgAn4lZLKRSxo3SSnfs2lDUXae2ricxwwYv9sasIe
 bZpnmE8+wyPAiSR9+F7qNsnKEfUKUmocETsEtmItlIh6mgVGgaWF74/nTXsHoQdg
 Ko7CH29xDCrWF2l7YlXE9wouzjCVwIhN8ZADbH4Yr4b1C7/1QvCUeXwGHncjbhNs
 6juvdMgbgW2JlrcK4KJ3RbI0ELZ+w0z11bDCBpeaNXqqG8nAjrFRO9Xn71xq5V9e
 FhnTjMMQQGDTtHqnj+AKLXGIe+mOKGvaURYOb5safxnbhg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs3an8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:10:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f26dd2165so651998185a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796551808; x=1797156608;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
 b=fO3Uu3MDFMnFdSL7rphFjX27OeOKhIp2p1QZCC3LDe53xJxuWUct+brS2hcDLa7Yki
 Uj/+Gsml1JCi68TjOhT7JQiEn1Ec6JMjXeMDKQhXP8eFWhoq0Y0v4nc/GO6wJJLjmtD7
 ITNSJFUr7CdCQnMS+eYhwQJF6mFeKLqh8R07D3w/MvfLhpud6VplmK4BAyOQ9DSV2Rax
 gN19djdIB2cENo8Uz1EUDCyLRkgrSGf7b8/CoaMZzZnj99CKsM/VMrKwCv0GnWaaObcf
 8YJXaMWbSg5dbO67lr1/uZmAw+XkJGwgXy8PPBzqUjlgQAEkLSAgDYTgXXgRa/BDyGGT
 sOVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796551808; x=1797156608;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
 b=PL40JaQ8zcw8GHtP00FKk7OkXcAbDIPzNvHJnqEH91diP8lAMZ12bFieZRaVdAqTHE
 qaN1gcGoed9Ym7E8GTqOet1l3qklvr+MKrqKy8dgIyjK/YXWOKoxvgEIr/IUKaPvbptj
 JwgZ0aG0mDFCot9C3rLyVqP1NIJplu2lBmJpahS41PsKU9fA5hO2s0ZFzAzJ3zWd2Mmb
 bzFwdVZQz3fr5oJRFl07UecQw3MDRzcwv/aScJ82WJwUL/vwNkL0effB1Q24adINF1gj
 poCGxtTYtaA9g7lH+eoIwavMeuHlR6BIF3y34/NS5HkwV2ioV0jMGOnjAWrZy/TpSqWZ
 WyGg==
X-Forwarded-Encrypted: i=1;
 AL+hErEfbkXBUGPrIgg1PKXOpU/yXOwdDwPLICcM4jFHoT7Sf+JE4e/tvPbU6gE5Lf92+NfuMRzoc9mvO6E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8HVM4SHER49cRZ6togbKHlz5PMMrZ4BymD8wYpYZyFLNFm8mMB
 K3+hpQduU2pA7wmcfirKcBwI+3qyK0GYs4jDRdv3Jyt6IABicO3wWO02fp09x/YxhCvdaFqzbLz
 l9m4wHMuUpRd/ilGOLtt9cNOcGX1j36PuBz2z/AmTmeEjX7JN+H+/YVAzRsdKfmwRTk14LYM=
X-Gm-Gg: AZFdTZdvRwRcKs3l0rx4V0g4pVPEZaDuqhGBuAQXlrCORBDvsjzvHnjDrKvwkBIuKY5
 Kh5pkm1D/UIeUeZEofvuNWRnuYf4N1eLXRAwmZwTt74+GkP1HHdpxluO6exT4kzSYC10SQMjLo1
 xkEirVPIMscKIhlhZPrvB6cPCHrM6qkNnIX3P5xaQqHSo5FrHbxKL/n3lQ9z+Mp9vT1k7zAU65L
 LX+eoXUirNAb0tnowP5TgT3lS3GU6oxm9h8kmMu5qZr0DDhRYpX4wiSLInlbUSVlNjezYroy/8A
 GnfSYhVCusjxJ36c/SbXRMBUwEyTzcJNwDgRoUCeTAGWxBANgWRcYypkmQXjo9LlViPBGYG5tsE
 Y2VijLZZIFQFcFHanTSlG3oyFLxb6rXNRgxB3fRh/CNOCBJh3qlzD+3G8DvrTZLa4XNvxeME9on
 dYD3pUi5pr9O7XaOrYyr5uup8v6kjXbRel0UZHfAo5CWu5V3Sc7zGrDSl5gQ5S
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id
 af79cd13be357-94a82f1198dmr1162930485a.63.1796551808354; 
 Sun, 06 Dec 2026 02:10:08 -0800 (PST)
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id
 af79cd13be357-94a82f1198dmr1162927885a.63.1796551807955; 
 Sun, 06 Dec 2026 02:10:07 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384a8a255sm2196741e87.57.2026.12.06.02.10.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:10:05 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
Message-ID: <nyo6dzsnbvllghaggdtvircfm4s4sf2c6m7mdflcacpkmluu3q@pj2u4ljm2kvs>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXx/Vqo1LgfcJM
 xF3xiYW0gnYYtGRGIgoyhpzC0ZRc9UX9dM/CcFKPjTNu2s35TrQ8/cAX+tiW/9r3WOEAllCf3EZ
 r45vRGpUOvMs4webAMTM9q6NUgBRO/+7VKGJxfFNeqj8gBRRXkJ4oQWUdLp2TZZBwTr3xI8r07Q
 JA0xo0JA27Mc9mq1m+xfYQBG2EX6ndheTYZ9MRgbMem5pgvfOHLHkng2TganauOtrWpDLz2ryoB
 +RXXkzUv/h/ntPCUzhSHtx881nON59A8n9X/tkd75lU6AIiynf+aSxWTDNQlMW2tf+g8Jwo3DSJ
 TrZgGLoHjVFrPeCCwIE7W7dX/E/fOVa42p2qEw5uL0nYEzm0yfOvGOuJ5VPJC3hwPj1KvdUyHKY
 yMNq4D/WfkKqALGoaNnY4XL3x9KyoUEBtNgPCUbnZ7bSswdSiq5eeH/aAbBAoHxfQGmNMa8aVQ1
 qJ44eSAUVIH51mZMsSA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b153481 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=cOZtzArcTNplVGBWLFYA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX/qffErhD0hrI
 2K0OtpNJu36BykwxMECsXOw/XxG3RqqF++m7VQa1AaZjNz/uL6vCvxypOu636lq/FaMEETH0H19
 af8762dxhjDRLrR5lkaEkLzs8rlRWZs=
X-Proofpoint-ORIG-GUID: mZK6YWHyoXOQYFir77ehjhEdslEi2esx
X-Proofpoint-GUID: mZK6YWHyoXOQYFir77ehjhEdslEi2esx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060033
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:06:16PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 547 insertions(+)
> 

please respond to Sashiko comments.

-- 
With best wishes
Dmitry
