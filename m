Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9280606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bi0xgMv3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bg1UHNDS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24D6510E90E;
	Sun,  6 Dec 2026 11:15:22 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62AFE10E90E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:15:10 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6ALNjY1937483
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 11:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=tDgXQckK5CdA8xB34mlbaC++
 mEsKoiCxfMozDde7Wa0=; b=Bi0xgMv3C1qXY69R06yPdG+92oqrW64Z5ACOH3Nc
 f3Nq7bZ3UUgvzP4KYt/6/Qia30PnzYuU8Tk59RDY4+mAJfeKUlvz8nM613biNaOT
 tUPcDsR8Ipjgjf1w6GLhZqbf7mmYRimFOn9zwY+ncbzMM63Ry9YIoXyRgcZ3OZox
 VBxBRMaqP3ZYTYVETRKQPQ1PYSJy7t3Mw3s55r4o0CZOZ9rNdG5bKkfvhByxvYW1
 id+kN1vjwRwJi77RNpRmj3mc+4wtmDxipT8t4Yt9j+EJsreqN6j+wyqVjbZA8wDF
 X+BzGZ9RBiX+YMvBsJFIOQkNCnkovh490HhwtQzgzJb0UQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr3b02-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 11:15:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9495af07676so358305785a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 03:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796555709; x=1797160509;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
 b=Bg1UHNDSVFxnJiy7tJvOIrRsJ44HWLYgb9WdVIQSRypr4n7JDOqjohVISp8gl7iZCD
 Mfu0PCCZi5Vj+XNKc/uOgeiTGF71dHFbxGeNnNnc4LanTXp6SZA/PCvnOmrgK9/kEjpa
 q8RRAR3njlysJwAbJ117+swbyJPmuXd/A4trASHKtK6w2w4+wSYITmUOn/4YFjzdgVkE
 Irz4VEGU+AWFZUy2mAjnr/PXVawMlo7bsr2Kx9aVhHcsQvs9OcSUwHDpUJv1WVkpCc4q
 bPCbibdwNhQbsInn0rcovBIQyiXJb659jfhdHOSnw5KpC4n9ckeWpSwDljgTE425KZle
 KNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796555709; x=1797160509;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
 b=LB/9zt76BekZ1RJ86Ap4QzGKsDa6K2rcUFtKga7THPi+Q5qySCFIDbD84eDATnBZf0
 QKJ8m5lT2yil1ZjzccGzaQYJ60A4YC5O1Pe0AdaDwxrl7ahFfQt41Qh2i/RPHgs+fdRE
 v6hWyhWLEtPnl0ylY/YlRtNZKEHos4UlaE2TkzOfMcbrJSVnQ2TWbWa71MQuQkHSd4wJ
 tEkBZGKOREB0CN0pYY1DvwHGo+pJaeDJyVoaZWbW9YKiGwWMshz/bA+nyNGgk36Ncd2c
 tWgjYflbGE1B+PKlepomwDhkJF8rI2F6tef9Dcb5D2xtj8yHEMAWPMr9x1Cd/rnriUJ5
 7cfA==
X-Forwarded-Encrypted: i=1;
 AL+hErEMokD2N5hOL0J302K9zyTdZwok5IQwOA2DGavGtCe6cE6+7sIW6Tklq6AYhb9ksk/Gy9woQeNUjTU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9/hBzqPH66uKtv40fXMIKly5WonXohQOHnTyYeOx3MzGmOUVIL
 p513WIMBzen0pogAwfyNX6bFom29Twrf6/y7igg+uHJC5FF6jeXdAP4hGUSC2cQl/in/eJMIARb
 Jib741Uvy9M6F1dLdcA9r3FjZCJg58sO69nlkUSAdkANroHTdbtTGHdj734TKyEbdUm1XKpA=
X-Gm-Gg: AZFdTZc6zi1R+t9ENreSYaiPDpjPSTsiFQuvt1T5K3/OBO1ZJykbJO10orqHoHLrNTc
 BSBuU0uj4ykhMJ8cjCQgIgKzhbxtdUbA++Na6kSoZVd80+kt4W1yx2jjUFFSsQIZaod+M9NNeqT
 9Q96WyoaaqU2eyGry99Qzn05+9K3HSgo8MwpaBhyZkj3ElfJReCRyeJX4IJJ1G0m6EzjZIcOanB
 RfkWR+JoJjFJhR0wfJSUDe7Y2QgPIFrAm0eZGl2jZ90JvNuH6FWYtQLVJQfS0W4j4wbfRVrG167
 KpASJxEEJu8CivljYB6A+xHgby6KbQvjYlC7YzaCpCaZ4vygsVvDvYvUs9Pm3p+bLWPX266B8ud
 b0hkTGzYX9udBqNvHCoyJo0ym00k7wjgcM2q6ArAfxrxY/Dxj/9w3feG207tcme7JrtoK1dSK41
 qNkDEQ6AgmgVJTNAFzc0cIRQ9ho63Wzr5pWlfVJ7D60acjjfTz8bCb4PK3oV4Q
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id
 af79cd13be357-94a82ddad0emr1152335585a.59.1796555708718; 
 Sun, 06 Dec 2026 03:15:08 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id
 af79cd13be357-94a82ddad0emr1152332185a.59.1796555708285; 
 Sun, 06 Dec 2026 03:15:08 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b0037ffb49sm26664891fa.40.2026.12.06.03.15.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:15:06 -0800 (PST)
Date: Sun, 6 Dec 2026 13:15:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Krishna Manikandan <quic_mkrishn@quicinc.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/6] drm/msm/dpu: Add SM7250 support
Message-ID: <qjrzuqxusohakyeadebrwhwnx5ioucfrjollebutwpeqzbdgwu@fckmrcog4gfk>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
X-Proofpoint-ORIG-GUID: swZRT-fgz8kFcnzEobbqDzZQpI9oRK6M
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b1543bd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Jal6vLO4qNuLzgKlUnIA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX4JBqjll0ZSfK
 hGOtn2c16cAYaVrdhQono0tNA6THld5KZtuN9ugsKG6kml7eTNqr8mcQhFkENfSzwcah+Png6Zr
 1A2zMecNH9EL89qChFgdwr4EfLznxQWfDwbvYtyQwVb1ppOO7UD8viI9k/7fbf0Cm+Q4fRddssN
 0SX1VcVcWovsfLbs2ir/BqP1EOxD6F+u89RDg4Gy04lKDRaZnnDMeZAYpWPBi4rXq6DwSCxkX7q
 t5SaeVvuN+vgUt+exzWvvaO5RPMSkvFMSIx24lUM7NS6p69sqZDZrobm3zD1zFeMylmIUDdELI/
 R2QIz1Df6q8Q0OCIp1MVwPNHjqn5EXFEGaFgG7jUTIW+dnC5apnFrwZz7WNQSev9VaTVCRFvUu/
 wqMoVp3HUjiqYGIkoS3Dl8OVlKrBefKMt8dT4R6pGI6ekOh2zTVmQ8PIoOrlhaADTyrX1rLQ+ym
 QE/tcOu3zpmaTZrE8vA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX4cUIIJbkWB2l
 4RMmBgNINNgvQxoMNWJHtxjyLoepSZ2x7i/vk8m10ENs6DjDvFhWNBgkZ3jeMz6m0mAvSpY5r1d
 ely5W19uo91NCfZMQR2FvkaMkpPNo9g=
X-Proofpoint-GUID: swZRT-fgz8kFcnzEobbqDzZQpI9oRK6M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035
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

On Fri, Nov 13, 2026 at 11:26:38AM +0530, Ishu Brar wrote:
> Add definitions for the display hardware (DPU 6.1) used on the Qualcomm
> SM7250 platform. The values come from the downstream lito devicetree.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h | 309 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 312 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
