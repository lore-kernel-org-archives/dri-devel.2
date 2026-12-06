Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889E0606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VejPkxsu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWEP2kz7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2D5B10E636;
	Sun,  6 Dec 2026 10:28:18 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A820310E636
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:28:07 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6ALBkL1063139
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=aAYExVLpLaR8GHNs/esQPp7v
 ochUI0HgPTHlHGqhf/s=; b=VejPkxsu5WHqA6xmL+O/tTEywQgZDxXaDj1zvxeb
 EhFgw8lRpOJTo5PS25MfDCZ0QmKZmhF0DGeLsZgUNKoO6nI0UcovyYYjz5m+9rsp
 TlX3FY8o0KBC/k5NW34JSq6SX38usrVidCUNAXN7bCGl/8Smjxp40mWrl1KthQWo
 qgkHrQ6S6xT/YIQBY17ixhpLFyqPqA0NKnFkc1pE32tDZnkNbOAGg4xrmSJbA3M1
 HJnJmFL3olG0pTYZsiyUvQx8MP8cbeRVXfIrVpDhA3ba1hJjhgggxmDvco1wggO2
 1Hnt4XVcEVDRHfBlULQ7rO0yeU9slkzah3hGwBwnDSQGdA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwucbr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:28:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9496ff065bcso245996185a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796552886; x=1797157686;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
 b=VWEP2kz7OIqcC+ZP6erhRz0VXAawmvGb5Kz1WG70aQR2YeOKxLn3Tlhcghf8D+ARj9
 oUOOI2CiZZtdaDgm81W9/pozAg66f5ZvQh6QQvaftx+sI7Yv5/Z314kXOeKGOufh5nOA
 LwAS2vQGe2x9gikcrXZ+bWBAGD1ViM2NzcocvNnArVu9WF2sXYqOHQYvx5oG7HLxHvUX
 gRQtTrkQnYbt9ELY0z1+70QeYE/S14O7jqVUgzQHicBKXNnuM0Q6jpsOCuSR8VTz+lTp
 MtYzIm/87YfA92ExiBweyx/PZ2YBO5s2qgvqh3tSreID6EXmBQlXgG1UBodHwd/izFDF
 tFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796552886; x=1797157686;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aAYExVLpLaR8GHNs/esQPp7vochUI0HgPTHlHGqhf/s=;
 b=YY8HL7IlroKXm482Ik7uTqzJnwoCwHA6MQo6p8TH4+HaCHIekSFUJZRbcJ8O3bAhBn
 op7ZgG3SXvHJmYdGAarFaYKxe67bpMlDLR0RxR3O4qjZIf1wGafr3ldHZfO7I8R8c/HQ
 v4tIkLNF8qFTfjwc10/nN7APwikE5GT2uiVaEQ+R0d8HJQR32QNsCdWvsiwqSSNDn0Lr
 YDedjgvPULhQ4LcZmMCuE/CeKwSW0dx6xUgyYtjCkYGFQV7moHZra+geMtG40P3GSmGe
 Tr6xqi2K09q+a4zCcP4NZG3GZ5rCThyvc0gZBxwha5815vB2IkncJmTEHznX2XJdn5qC
 4WhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGnuvMYr3zMEdOA/2PIaRiGP4/g2grjldhGC6Gi4qCvHj07j9NtlWoqjZdrn5W94tWUbwcUCdV8ELQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+T3XozSSMDhG8IK5YMlTN+n5busgsSiYjANpdpUrFs2jLBoF4y
 vWDc01KSLi6ZlpkyAkwnRrD+RKh1FjqJ6egdiQuPq8GR2S2UVs2k0BRStVAEzZQdsbySmbUHaw5
 gvO0RIfbEs9gLScmuJuxSJUccz167QC2KhN4Mz+gh6fObPlcJUsZdGqD40KfCuQ8qng3m5tk=
X-Gm-Gg: AZFdTZfyfM52YsY4GyHfU9ynZFgqChxToHfL1sCXtXj8iBis4RMcuS0rh/iwgjgC8Hj
 zPJX79p+ZwbQHFE7DG2CnBUcXffUy9J0Q37qbgW+lCBkXpzRvo4AGJ5R31l9HmHnkA4D8LbFn6a
 TYQDH78IUzudS4mZr5pOwd5BM+hyxslHkA6szOau2Lv9V2ZxLfvr0WKUJd9cfocXvb4w3+vCgK/
 MivNhCCKCsohsUKC8j+pCGr9Sc9bI/iphlwXFBjhsY4vb3DEFckcWR+D8iNAhFkC4okf5SzDvPM
 60QscVda6sf1ImGRd50SwpNy6y7bsL/Xz7CsPHcdbSh7TvliA3Ohuz6MNPse7u6xToWcLDiv9YC
 BmIGXD09zJCQAcVnzp7bxgu/ywXsTDwD7V5QtV68Hj1DxmiXmTz9WDzL340i6J5f7vQ7WW3C4ph
 VRE7Qmd981aA8WEl0vGgKxl6FXVq8vk7s1rRT+tWE1QcWBnzXW9eaNwOcCPL4h
X-Received: by 2002:a05:620a:468d:b0:949:7b15:95c9 with SMTP id
 af79cd13be357-94a82dd939fmr1133403285a.39.1796552885991; 
 Sun, 06 Dec 2026 02:28:05 -0800 (PST)
X-Received: by 2002:a05:620a:468d:b0:949:7b15:95c9 with SMTP id
 af79cd13be357-94a82dd939fmr1133400785a.39.1796552885496; 
 Sun, 06 Dec 2026 02:28:05 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b02561aab5sm954611fa.19.2026.12.06.02.28.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:28:02 -0800 (PST)
Date: Sun, 6 Dec 2026 12:28:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] drm/mipi-dsi: add multi-message batch transfer support
Message-ID: <gkeiv4bjhikjv7yivlwbhm3hzhl7oc22nsa34narb3zq3vlwwg@6hcaanxhizuc>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-2-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129130026.581466-2-vlwwwwww@gmail.com>
X-Proofpoint-GUID: QafY2AXxUNfYK_ccygIz9h8cC2oe-FOc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX4Fq7DyUGD2Jc
 IAsF253/xbYLj+dfbZ0GFyabZFn5ZIrbvf4nNO3NxnIQ6Uhm9OYyCYGtgSxFthb6GhR+aEAm85L
 c+3XeNq8YrOrCvzxR+8uG8BxrOFVrao=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b1538b6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=RPW_Jz2yqdamE6R7XVgA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX6Q4dV4n14u5R
 dQbZs28NDTAGWTfye21nLaidQG/8+Z/QR3hcwfEyJ8EAJVny6ihTmDcGJIKI4+ihywuFtT6YIi/
 myXXDBIEZI2AxSG16DB17aNcSfCglsQp2AYW9iM4cyVJvyOgBtwyIU702bdd+MhnVfK9DtXGoTP
 cS0u9sv0IYFK/nbRQY7EOHSVjRwjHCmhWqmsphR78zghaOkhCu9ubuFlu6fkKk+ma5O2PVYELkn
 cx9Y7ljkS1Fvq5z63F3aqv+aHerBEMBlNYzkqFpPgmlsePp+19nVpOE1j7rn/jYBznUvlBf2ueF
 4x4FyzKDVx2Z9wW0kilfP4jQlSNyNmIj2XV3IZWAdCYBBPz50PNSb+VVs1tUxfYBppXrHpaGS5F
 r9eVRUjxxRfxCE+HRNn8pcaop+wkBn34xtELXBVMVVbKOKyO1W9odkthVug49eUz2ATPAiK5o8E
 L/G0KVGW2Basnn6wf6w==
X-Proofpoint-ORIG-GUID: QafY2AXxUNfYK_ccygIz9h8cC2oe-FOc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034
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

On Sun, Nov 29, 2026 at 04:00:22PM +0300, Vladimir Bely wrote:
> Add an optional .transfer_batch() callback to struct mipi_dsi_host_ops
> and a mipi_dsi_dcs_write_batch() helper (analogous to i2c_transfer() and
> spi_sync_transfer()) so panel drivers can submit a sequence of DCS
> commands together.
> 
> When a DSI host implements .transfer_batch(), its hardware can pack
> multiple command packets into a single DMA transfer and transmit them
> atomically within one blanking interval.  Hosts that do not implement
> .transfer_batch() fall back transparently to sequential .transfer()
> calls.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/gpu/drm/drm_mipi_dsi.c | 98 ++++++++++++++++++++++++++++++++++
>  include/drm/drm_mipi_dsi.h     | 21 ++++++++
>  2 files changed, 119 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
