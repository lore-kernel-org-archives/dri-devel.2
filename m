Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3AF606A685
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DTIeSh5I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HBl+/cp4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9600110EDBF;
	Thu, 31 Dec 2026 05:01:13 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 820AD10EDBF
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:01:01 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV27UTK402591
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iuKvMs+QJFdDxv3W7mkaMN7i5LW3ignHzVrHMKBKyKw=; b=DTIeSh5IfM7Es8vp
 qV0v9V1GlJ8r7MztL0UOSZv+BDkoV3kmblDZclcjLJ/lrKHYpGiEwnKsR7HY4lIu
 oO0weMw8rnUKl6WD7FbeFpXa22dLEjXBKSd2sSp2WYwAX5phBYO/GB9QwdbdN+l6
 hdzfSRN899b4Z8GEkjAcCfHGjT1POzkHOppPJfQkKR54qV7Cb2B+ZfRRJ6POfbM1
 oD0tQdABEcN04asVaiYTVTu+Z7aP1pBYLEM3zxd1rXZ1tDii1LkIoTOgmJAMJx3M
 MtLliCUwhFuZE2u3EGa+5LlOLpJYNbxWWHGj3qvCyZlbmv7VPdjb/QYb9+xxhzrJ
 H6KEeA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5jx48-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:01:00 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bbf18761e5so4751051a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693259; x=1799298059;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iuKvMs+QJFdDxv3W7mkaMN7i5LW3ignHzVrHMKBKyKw=;
 b=HBl+/cp4nwocsNPmyCCw1ijLlfRQpQvVlPGmccdboAcoOVkOM954StMVtTQXE5U5bQ
 6DXDx3UmS4SZ6/T0oisGBc6pQKHD8EtkVx4Apc8On61v38+2W3xVlqOIo7ZEATqBjtwE
 3jrGpD/UcGD9bCCNF+JLd1k12TlWRwK1lnpJzqaXVYq2FoC68Aw2zVJ4vXZ2FjUl6otw
 z4n2AdAIxUAfMjXjXKIW0lQhCtr1RHtLo1Oo6poij4CAutVu6wN/LVARHW4hbOxEvqFc
 mXEmn/oXsAYY75viAVksfoj7bho95cyvF2WCMQvW20UNtDN7zU4e8z3P061QRMjcD2XD
 x1Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693259; x=1799298059;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iuKvMs+QJFdDxv3W7mkaMN7i5LW3ignHzVrHMKBKyKw=;
 b=2jP/CxEDMnPfUlyjbBKBO71PJwXrV7S/e8Oc6HtYUJLPFi2EtKDESCYdh+zJjyFIK0
 ebBeuZ+YVg7R29TNmNFo/ivENWYjHQNUN4THDwYLzrpku7VgyEIHK+ZaG3/lJnyR0D+O
 5F5cSOJIS8FN2YmeEOymXnIsQ+tKPoHVABXKrtVcD835XKYWwHYHjNQQtSaLDK4TFl4J
 BqYsiSi621gvanP/XhOzdlNOq9tcKU5hBU+Vr9OuhJBYDiepHV34lQ1Pu0blSbwDvC+e
 oBjqjmOn1jolC34uNSpra8qfXmZKHZIYFn0OIGujrw+Sa9v37ToY4Hisra4yVQu0NTy1
 DVBA==
X-Forwarded-Encrypted: i=1;
 AL+hErEsNRn3Q94tfpQqGqx5m5nDvowuYAAU1OfP7CqzZjnHdmTsmxxqIPAzL7QeSk7yYxfAb/3sRQB9aDg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF24cSaXRJXd4+y9U+xpfr0Kq60PAPmS+oBRIod0Uxmoq5wfjRR
 NyXF1fIdonFdN6PCkUKR0KBNkvXRKpMgnuYoUEKyfipJQhOlK2YVERtzQYsogsTiVPchJeSvEMX
 95NAuDhn2cfVRZ0NxUZu1vIUmJwhhnAJ3po+wxRWxRCeilZLUAG369IaRcSESzCvo315X8gk=
X-Gm-Gg: AZFdTZe3B0uRnS5PLwQ75xUbMLz/UuaiOQXdZYeV0Qx7fq+bo/wbJ8Tjd6CGbkKoDCj
 fvnZj2eZPFnoL1j1PWgivuHHxsr0wH2ZlDVVni16Y8qwW9s17VBZGcnSMSaB61hYTmNcMcYydLO
 ioDW5y0RJ1ro0rN6Sk2MeIzp3/EpbN1iGzvnbRpK8ZQ50LSoAgJehkp2rD59Dt41ACCSEr4nfZU
 mGKP1w4W/cWHR3aILWG4LGyLQZS0CR3r4bsyPC3vtcOkBfOhQtNkZ25pLINbt0ZmXJ8ymySc6+N
 Hvqsg+MrGZ6obfcZHUngJVkkPROTrbY507oy3IBReRNIcZ3amEnrXVt6rn4H8GeewwOXZi0mYPm
 k4qWqNAqrJd+VgT9SDoqFE6OyLyeJMZtxIWIYX8Q+YEfwLU0QcHJ3xxUXyqsx3UMuWSUOuIRSbW
 2EAZFCiwE=
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id
 98e67ed59e1d1-3bbbb4a87a5mr21769542a91.42.1798693259117; 
 Wed, 30 Dec 2026 21:00:59 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id
 98e67ed59e1d1-3bbbb4a87a5mr21769519a91.42.1798693258583; 
 Wed, 30 Dec 2026 21:00:58 -0800 (PST)
Received: from [192.168.1.7] ([106.222.229.105])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcaa9cb2bfsm15617236a91.3.2026.12.30.21.00.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 21:00:58 -0800 (PST)
Message-ID: <201ca5a9-41ee-44b5-8bf3-7d0cd39ab085@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:30:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] drm/msm: Support for secondary GPU (A735) in Nord
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 Shivam Rawat <shivrawa@qti.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: TfFdcgdMridN17F1w1tiUC85tlQV0L_f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX68XuBFtkP4zA
 b+TI42HMGu8Yms0ZlMmrZcstb2ps/0rpUhOOqXkqb0AbVSJUdSsMatVymDayZNqwwEGvq6g1l+2
 glOp9GLNqUMWmY4arau+T/2ogZBsIIk=
X-Proofpoint-ORIG-GUID: TfFdcgdMridN17F1w1tiUC85tlQV0L_f
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b35e18c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Cmjjbik2D8U3HP66gifx1Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=e5mUnYsNAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lzQMcrWMri8b-x75wL4A:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX93eOoXcf3JcD
 tzeaTM9phF/hO3FNqlOJ2TYIhTX/WUfXXJ+ONwL4dZf/vt929ej76QRorCVjZnbLgzHhUAHkttm
 sEXgjVlva3Mzhr+ON5oxXaOp2HfvSpOkri64dX+ZvJMdZKP471HEvnORtYZlJHYslvxEdSq8ued
 U/05W6mCCbYND571ho7b22xVsyX7Pu1GtRCgBtPUMfvI1e0fAXZsJfFDDkgWEC7aHXu84/vI5kc
 nTUxDP+9Enj9GSQ6qmZ5FIuu583lMe8BMTimZeAKB5Fq4TfXrpReekEED6wtSUTqHC2az7wB7+J
 OdzzG+ht3/65daKf8G92Gr51qV8fXSmYyrXL2xOEu/mC/+bQkvvpBgqafDylcYvLrimv1k4XV+p
 0rYhgO8h8V8GbP/6ct9uee1jJArW+dKG3edGzqB8EnXtCeYZCrkoZ2B1nLJzPtnFAjStkGdhKB1
 8FWCMcFgJ97vZk2l/zA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/2026 10:26 AM, Akhil P Oommen wrote:
> This series adds support for the 2nd GPU present in the Nord Chipset.
> Adreno 735 is very similar to the GPU present in Purwa (X1-45). Some of
> the external resources like GX rail, PAS ID etc are different compared to
> the primary GPU (A753). So, introduce a new ADRENO_QUIRK to detect and use
> the alternate resources for this GPU.
> 
> Initial patches in this series are a few fixes to move static variables to
> per-device GPU states. The remaining patches adds driver and devicetree
> support for the A735 GPU.
> 
> Mesa & linux firmware support will be upstreamed soon.

Both Mesa and linux-firmware support have already been merged:

1. Mesa: https://gitlab.freedesktop.org/mesa/mesa/-/commit/19c877f9b75a65baf736b5ceda7445617a1b019c
2. Linux firmware: https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/qcom?h=main&id=0bee5f744b964755f446bc2b1afe30b598d97325

-Akhil.
> 
> The driver and dt-binding doc patches are for Rob Clark and the
> remaining DT patches are for Bjorn to pick up.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---
> Haritha S K (1):
>       arm64: dts: qcom: nord: Add Adreno a735 GPU cooling
> 
> Shivam Rawat (9):
>       drm/msm/adreno: Track zap shader state per GPU
>       drm/msm/adreno: Add a quirk to identify the secondary GPU
>       drm/msm/adreno: Use a different zap shader PAS ID for the secondary GPU
>       drm/msm/adreno: Use a separate Gx rail for the secondary GPU
>       drm/msm/adreno: Add support for Adreno a735 GPU
>       dt-bindings: display/msm: Document Adreno a735 GPU and GMU
>       arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU nodes
>       arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
>       arm64: dts: qcom: nord-ride-embedded: Enable GPUs
> 
>  .../devicetree/bindings/display/msm/gmu.yaml       |   5 +-
>  .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 103 +++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/nord-ride-embedded.dts    |  24 +++++
>  arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 +++
>  arch/arm64/boot/dts/qcom/nord.dtsi                 |  87 +++++++++++++++--
>  drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |   4 +-
>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  21 +++--
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |  11 +--
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |   1 +
>  drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  95 +++++++++++++++++++
>  drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |   2 -
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c            |  22 +++--
>  drivers/gpu/drm/msm/adreno/adreno_gpu.h            |  15 ++-
>  14 files changed, 367 insertions(+), 36 deletions(-)
> ---
> base-commit: 546307c6c6473bcfb27624f046b71dad4f017313
> change-id: 20261231-nord-gpu-2-a157851c7df9
> prerequisite-message-id: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
> prerequisite-patch-id: 19eae4ebba9eb7c93da0e670d079d6bfe2f7abe5
> prerequisite-patch-id: c5132007b9278401875f21851fb16c96c6b079f1
> prerequisite-patch-id: 01f6f94a2887d2217b5e27b84638f8ee375070ee
> 
> Best regards,

