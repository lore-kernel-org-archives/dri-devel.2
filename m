Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDC0606A68D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZN+h1Bxz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwqcMRBo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38BCB1136A2;
	Fri, 18 Dec 2026 13:09:42 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 786EA1136A1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:30 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfk833727360
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ZN+h1BxzZe1NjcCE
 1lvPKyJlym7MDBaoNlNRjfXgvL3HF/kJEvMe7iUDa72DAI1oacXHAExavzACXnsc
 U3e7QDNtAYazh2D8vh18JNl8ZpvsiXx1NuYjWJMHfZOJjsKR/B4aao6BgCqKkaBZ
 24tT2Bfc4xrDGvstJQGslGtEs7NdcRIneexAQnSRtkXMCbeHS7OaEonTW9mARESQ
 EZUa2R9u2LCI3OK367mdXGXvFpfgd5WgxE+UNo/3x9XXLu7Irgc0N4+Ggd9tuFEy
 WHNbqrLG1oSjLkSR6qZ56nCofSYrvs6H8bPP8uFvh/pYLgeKqvy61pwVK09u63C1
 z+xWNQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9kh7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e263eb939aso2735016b3a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797599369; x=1798204169;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
 b=QwqcMRBo1jWqVAk3+z1iYw5gzLvsIi7+wCMeL00ZIncwSWPWyBiyi7gjcYlnlx7LE5
 fKnxurtZ9w1N5Z7jyn8xszXyjtftKilHlrFESd4o2J5DIyCEJgsLi7clSNSu/A9z9JbY
 8AJUKYGnuEulRhOPShH0LmLaL/pcddSgSCIiyVN04g2+szAsHvzVu8mmuzSUoafld7Kx
 GIF7WF2J1GVVgkTpKk4CBED7JWSf5REKe2/QRLLnvMLjuYWRNhzjCE6oRLwiBQ0/o//s
 CiF0PpNc+YkdDOoEVgf17AY7Ofu0h6EVFeifSru9ri3oCMbwq7WDKO6bORQEkEt9dICE
 VAbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599369; x=1798204169;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
 b=qCAwr5QppSVrjtxAT0FvZvONiEbPxy/+ShrE+jTZ46zbHljFSnX5ezxtbEEuBbSVkT
 B3xa4VhO8KI4fgFjFYxtJ3AZwI15AMGpDZjD+rf/fohd7B+CwjNtMQ9mGTwi+7E0Ijyo
 yehQE4A0SVVKoL7DcYzADlGhf206HjclmVOZBtka5MtcjfOnntyWuFQiZ1so7kX8yU3T
 QvLkgvV2CAOjtqmhNQkonidg35r63NiB2gV3yB+y9LXjhHDOlzCHqbT3DUwR8XsTbBak
 kYKfu0SrYo8Gd2cHoVUAXnUIrekWnWiaNhxVE/PW9WZRb4WQO/wReOelQLD+OX36HnCK
 yPKA==
X-Forwarded-Encrypted: i=1;
 AL+hErFXEFJ2KwGy2W3bG00A0ARhruw7J5IZjR8W/OSVETlXjuMhuulZ2sXunv0GkOEgl0PdCWCbYOnqYqA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/o2nYgHbCBRuaanpyehaQXvlPa3PkS9K2TGrn2AuZl7rRX/Bi
 HnV16MBU4VWMEs+m3TWZXxIwEZ3EmVR0QLAFYSm0b4SD/cUK1REm4uZ9y1QV5zxyHWVic3oUZHG
 Iy/gyTEc8KHIJEjADeMyOUucg3gbfh8YmLp/zdnGHaEqxAqEliHCwZusAVH4mdiL+dLzDYEE=
X-Gm-Gg: AZFdTZfO4mtXbKALLzQx4V0Ngtb0AphSSq91YD0q5uVXezodecFbbFrEhFfNwKi57Cu
 hzQI1sgeRdEEVktpoNytH7Pb0+GZUrW3GCl0OEe0JrBxK6EAQrvRt2rLVYP+YOq85jzhyysAXLp
 tto6csXvp5jZJ50WMpbTZl/ylTX0a/9sXVwjyM/iPgDL6rXB2LDnTInf5EKhUOiSaJ6iPmEI84F
 7CFN+3Wd1Y3cwJtYsead6J8BY+Wm9e4yL+CY9TSqqRm2t17GTQ5Y+nElxw8f6XpWGTBi7tAnyyv
 Z5K0GcO4DLVyR4o7LNfSjMnfBXGWfNU26lX05X+VgZGkdvzdBRQHFKg727OwLER3oT2ZvyCfruQ
 f9REkqiRsB0pHE8ctxVGmHn+WT1HWEv17mXxrwsPR9fOWHvpQ6JDM8ZZU6kwThwuR+VOwARiT6E
 NYKyl4Vf45TU0=
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id
 d2e1a72fcca58-8f22c5d75c1mr1723660b3a.46.1797599369082; 
 Fri, 18 Dec 2026 05:09:29 -0800 (PST)
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id
 d2e1a72fcca58-8f22c5d75c1mr1723612b3a.46.1797599368554; 
 Fri, 18 Dec 2026 05:09:28 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:09:28 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:36 +0530
Subject: [PATCH v7 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-5-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=TMnHsnD8jj1c3PLJcy4dStUezM4Ffna2mpln5CP6EtpLa3IrdMxC7mkRJWHRode2tonYdGJbx
 m6fvBYBhpBQCI8Hl7SBUTGndB6BkBolHHVRO+pAHHmt/PUdNep0Qwcf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXzet+AR0xFKLa
 42qbjacwXyWOsErSKZ572afoRyGZrEMtqEiJ1HhzsTN6UuH/qQ8pk2aT7cZMsTRrXhWjdJ9yByX
 QoA8o5CiSAl/KNZ53X27uH26WKXyCXsStp3r8N3aY1HRNF8FoSLbHefTH+iLDKaquWhKXdOkX2S
 Xc5jawYxSgx0Y9u3dKuVWE8DvN5lSMV3stKy3PMrBUkbXdQr8Eu/6/ExuLIPEPWFxQEbi9VKi3E
 DQgIIfxQlUJNxBrE8TvCwgc85iA8eQNmTDq9VWWhC+dJ7HYA9G+Kq2EjDLrcJ0i0xNrtLY5yvGX
 u7O/LFSJ9OgSGrCDGOXnNJqlCorNjaCd1dCw/G2WIx5CglsAH7Qf2mVdqCECK2alUUCQFJg01ey
 rBS1X+ozhwFF/7ngOxq1PC9YQbll3KJgHaoHSeOW8sU93Q8lqHOPufFq6mQ2rBPu7Yu1ruf155e
 UMy5iSHhgqIl/0Eb35A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253089 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: GhPahij8i8SLUmeSBVomrYhXWIKCbbPs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXz55sMtnhxTGH
 QtexsvrbQe1KcGSeABez62ZFpBuCqPsHTQaX29wUjF5Ngj3DsNhiTiWxa+fwlATiY/tSInMQVUE
 pG5UvfGWQ8b8+mhqzSCLcTB0dYI7m2Q=
X-Proofpoint-GUID: GhPahij8i8SLUmeSBVomrYhXWIKCbbPs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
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

