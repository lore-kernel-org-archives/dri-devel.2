Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ADD606A68D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ah7b9NAv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CyFtfvQj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C26111365C;
	Fri, 18 Dec 2026 12:36:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 718CE113652
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:34 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICS3Zn1633362
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ah7b9NAv46HqnVPf
 JbQGoTiETeRJnggULHQBxuX1P1iBM8fWGsvAVl8obaff896REYPNXtoo/Q4laRY7
 N68VuogS7iR2j3zPACmpGtSv+oHot9hR21zIzlouAKd5qiZxTS9zGBwIl9OcVF3h
 QDoXEYG6w4wDnXprW1+oWkTzkDR8iimoxqcaeKylC4jRlqFQdvLMFwEEM0i6DdTC
 k6uFx+mzmoiJuMzMtjwGqoKjSVq7BWeyIm44Pty/HB+b2KlQ2z4Q2uQiUkL1BwKS
 DH9nQsHYW69cgNgHPiB5XTBktbyhBdCVccb1GWfuVWpUoMw3tvDIYZgjU7j4+mht
 hCh/Og==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r1ds-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:33 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so2807549a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797597393; x=1798202193;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
 b=CyFtfvQjtZ7hXVPaL8zqIDWyOZyd+NyRRWclNXYita1vwAR0lmrOaSnHi0BCYA3Vhx
 lXlaLC+Sb4U0x3/TlajdK6odseurhZMFliGB5kU8isknc4VJA0hCjj289dbPjERN6Igg
 Tck/9OCQaQ+IMsefJdapp4bseMBMsyLqoYOZMw5bFbGl76d6KS53nO6Wz5ILB1lK+yKm
 tvnmaEc0La1zNh5vNIfHIcL8O9WtGtGnCNRclqsuWTAzS2yJWjKiazW+RJBb06PxJD1E
 hbtpgJRRDexXxE0soByRv+x8SGTHc+TrTcKX4huN7B6kcehX5f+YudVZ3bADMGbDYDgu
 y+Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597393; x=1798202193;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
 b=0njy3x9jbM+fOf3oUQld63NhDYbmVDpIU4lFNuqHzhTnkZM9D37JDOrRJnOswUWQJp
 /NsBB4COkk/kWsqEymSNXrKRYyOmf1rH4Iwpxmp7O1jZAcM1oo+L0WjpjZSLQm61BlYo
 W4+c9D9cKNFrsi/qVkC46bQxgWTlF2wkiEEzzHwDkKW6zb84c2WnLwYPR4lOOXxyCvBt
 Hf1tSTPdrniq/yDRQYwFidX9hS9RHznepqKetEuUxl8QcBqwlm67r0U0HQcI4C8Fz2Z7
 2N5bGkiVBl1CrhsVFhB2hLQ9mJBsyW4CNRKiu/H2qqdbaqRcAecxgomKtPrK5E/Fb0qO
 xo9A==
X-Forwarded-Encrypted: i=1;
 AL+hErHLrNtvTSrAqFPaFSKxN5xktSG/D7cilYK+BWxJkCTnWqs7u3QyaX8HboxINKc9Spqqh8HK0MkVUio=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFgDVJ/r2BAHR/rzlFlDnIU3FB0CgSXhiEx4naPpGM8Hdw8HJlj
 eITt8TQzCW6zMnugGrVBSC9xRi3APchaQOHeY2HL9LO2uU8e2BCq9NTTHRbJOvQAlBUVWtdyodQ
 Ir6gu/Ep6z6aPz8rtng8bbn8DT/48EzbP93QztQLlrlhVP0eNGR7pB3mODAOHfbrc3tI6c6A=
X-Gm-Gg: AZFdTZcyyOsD+lEi42OCTzOzzk1cGzCGe7Oxw4Sy0Hk2ZNCYnr6pS+m0Aopb8Z2b0mN
 YNY0suJJvsa9H3/V7akddQs8hJsdQV23t8xHQGzPEhUaO+8x54xuBKOc/p34wEG5ECoLqFNkFCZ
 PDAkCtXXdaGd7jldrS70Xfw+cJ8RA3aeG9oKx8qkrNmwJbIjxOXgxGGlpA3Lhoj0iCv20KSTyxx
 JjZvrqdFa0oW/+3455+LiDS0fQR3701T0VwpUXnqtnLV5DTlRGTG+iy+h4SgG8p2es5ZeN2BX8X
 oaKAEXKgwNpV7FKzlKRkm8Ylpvb/Le2XbactQMyjLrgJs10eIFdrsSh45cma+z2XL61el9Os47g
 VBbVzj0c6ZwZ4eAVxGpDr6I0qk2p0IGWVVs4QcuURzSC5jkgjOBxEd6hGfAt0EetSuzk7zvd/my
 uLFeIKaGrVLQs=
X-Received: by 2002:a17:90b:42:b0:3b9:5fc7:2af9 with SMTP id
 98e67ed59e1d1-3b96f55b4a3mr4261744a91.7.1797597393195; 
 Fri, 18 Dec 2026 04:36:33 -0800 (PST)
X-Received: by 2002:a17:90b:42:b0:3b9:5fc7:2af9 with SMTP id
 98e67ed59e1d1-3b96f55b4a3mr4261710a91.7.1797597392705; 
 Fri, 18 Dec 2026 04:36:32 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:36:32 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:40 +0530
Subject: [PATCH v6 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v6-5-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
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
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=btT1J8j9imcxvg5b2PA7hW8FR9WlGAT+v67XVtret45i+P+vdaqJVts9vF/8CHBHiXWG9Cocp
 TPfFNgKB/soCY/syJSb/mc3X+hknFRh0ZIEn3+6+Hnjshey+TWlZBjF
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: YcXvLYkXrM5XJ4e5MxOCZYDhs0LdK1KH
X-Proofpoint-GUID: YcXvLYkXrM5XJ4e5MxOCZYDhs0LdK1KH
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b2528d1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX+MXDlAYKJZ/M
 S4O5jXdYY/l8uBFnoJCfxrpgEU608MaFJgqDpCD6e2G39UIxzxowUanmBLYy3S5G3ECCgPkLHIc
 jAFCPEKVIHGsSQgnBJw4kjeEKOX+T7GA/WyCd0i5NacXZZ58kO149vmml0niNdhxp9mqf1kFwEt
 jCZM6N3PO2YI6petcvwxkwvS1d23sMB+TMBZvsDigZHYMssGhQp3uiRWKvDFN9p2dCZ0S9fSrBk
 XN757gYdf05XZOd6NceQ7gMmOaTfJbOA7HI9uLBV6DviZx2sFKNrYqSn5y2WJc+0VpWGAWC3yEC
 8+t86gPUkUtk6ELp6unKjQl/Vxl0Z2I+3Kz+YmmzC5aw9Vh8rp/gjyL2L57h1zgA8WLdH/yIeBU
 gMw12MlGokuTY1oXSO6tqEvVflSr5ZurHgP6miFgGJmAhI77xH2/nfmPMLxq+aEwLHRJDcEHyhq
 Oux/JnmS5wwtxKCWn+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX9D074eg99Fk+
 til2lDyBycGF1fYEMr5IKgLL9SlsrkQCH6H8s0wTmc/RsSOUlwBrI8PA50LOg2ReU3fBEsgA+E9
 5fwLOFEAPGvzrgQHc7RSNIVhbPq7Nxc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
MDSS revisions used by Nord.

This adds:
- INTF_9 and INTF_10 to enum dpu_intf
- matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
- interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx

The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
which matches how MDP_INTFn_INTR(intf) derives the index.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..c9c297ca080c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
 };
 
 /*
@@ -282,6 +292,16 @@ static const struct dpu_intr_reg dpu_intr_set_13xx[] = {
 		MDP_INTF_REV_13xx_INTR_EN(8),
 		MDP_INTF_REV_13xx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(9),
+		MDP_INTF_REV_13xx_INTR_EN(9),
+		MDP_INTF_REV_13xx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(10),
+		MDP_INTF_REV_13xx_INTR_EN(10),
+		MDP_INTF_REV_13xx_INTR_STATUS(10)
+	},
 };
 
 #define DPU_IRQ_MASK(irq_idx)	(BIT(DPU_IRQ_BIT(irq_idx)))
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..7b8a04f8d209 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..7eccb4d2c65e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,8 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
 	INTF_MAX
 };
 

-- 
2.34.1

