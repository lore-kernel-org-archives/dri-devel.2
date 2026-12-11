Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E011606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L6XG3CUG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06AF8113313;
	Fri, 11 Dec 2026 10:54:56 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 720A5113313
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:45 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pD0n2380360
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ljV7gIyFh7go2JqT
 fOYsXWt2bsoLKO+n4cYYbA1Y/s4Nr86MbILAWXO3l3njaPrQnKHmfbiAB71VQ8eM
 dP2ul9Zn6KGVNKZN6NGLu4Bo1TRh+lko3EcOfZh1dNgs6Qmhwq5Dy0KM2jpm9Tpc
 4DoTwKwXnU1sKmKakQ+kYpE2LX8cKWAuOnbZkwP2aPJX9hpQSESDRJN23uBeJLRz
 hHC1vOU8iabDV9L2baddHtF5dI0G49g79oIKUvy6L+KGC+STu3k0UAofjMLH6DIa
 Lya/qOxnzDEjvIi8xJbqY/S2JD5qQ+pjm9nzZyz7NdsNeZrdopRqt0SE+1aRhdPi
 jXTHFA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba2g3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:44 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so613738a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986484; x=1797591284;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
 b=L6XG3CUG6UjayNCK4RZHuqsg+VzXs+SFHUNILICqYzDWbsIJR67HfbC/n+BE+Qs+i1
 Ivi6V6Jx1EvhWcrQldWsBrXpjvQSAScjVAcAESEh5nXtYsWBdwdqeqXQsJTPfScKlsGr
 hEKe+fmOcLz65FU/hQzjYSKGdYjkNwvefwxKhpO7++49jdF6TKAWNmqbwvbQ6YCPflj8
 jQIccZvIyK7YBK+eoY/UG0/8Bd89cnOzjNnTjdCk8P2fqC0lH0n9+fu4CKIExpShgGNY
 wMzII05Ls4ohQnXHvGVi8Bz6eslx9cssA8VKZnTDc6pdYv/MGaU4CBRZXwYxpZjMWfko
 7PMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986484; x=1797591284;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
 b=0BL3zlUE/Iyr1+SsCtD2r2O4djHtShrW3d6MQKTcRahJG7rz52GRNNK7NwDZoXxse2
 tD97MaCmmA4644jed6g9rjThRYldjeyosS4O8lpM4JoL3IYQmZc0cdZR4fVwVkSkqvNT
 Dp4k6Do7tOfz+GCPXVvWr9rYfHLt0HmtRJXoCFuwThnM71EBmHaKrCyy3Xb6PglXC16a
 ds805hWU7g5oJVh8TDn8MbnYCK102fshhRrrltC3tx4WqId5OWgroezqpAUF84uM9FN7
 DuuDSF4XZIu4rYiKPWz7PjLlqiHJdxicG5NvS3rY+IY2Y5SnhwkKypaZFY2QiPPAVc39
 QjEw==
X-Forwarded-Encrypted: i=1;
 AL+hErERJmrLiUTT33kxBK6qfF88nPDmWmIhpy4uOVUF34j2/794/CCQyAgbQa1GQZDvoVxeaQZvo0vdYks=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYq2timii8TXE3A4fcvpz+729e7wOyTL6W9uWRjk2Wcm2Pkal2
 FpyWno+Pc7u9zcjv5rWi1+jyk9R8Mdn+DitlfxA2bS86jiJzxd2Op4PRgkUTigzv1K3Fn6KwxvJ
 DeHLfuy2A9U9HtqaEXbRmNEtkWkDA9edWPItOE+R+EYPzMbkT0o7Lsm9X1Vkb+KIQPc3pejc=
X-Gm-Gg: AZFdTZc+NVs76YlJCgAq9pgJ+cX6yElwGdUEqXbrzlRCKc4MxFdoXJBcm/30oQ6DSeo
 mTUf3nNr1IzGTi0wnM88SsGcT6jrwN+uGsi+Sbu6egdewDp1MqzRNP/mV5vQsoRPqY4M46jfnRt
 Szr7z3lVzqNncM3eX4qkeoDxUwMEQkrL5CrUuYT2k7GpyuXjX+8ZsYljUSmzMAmNHNTtx1Q/P95
 Dx+brr0IbSofECwRiJb/YOqJWzx44oLt9QR/nneXseIw7ErmONrnhNews76UHQzaD97zf98H06h
 8k38B8lyRWRqzQpuE+MfP46mFj6j5VQ22tzcyNU690mHkD7CAWzfToZk2O3pHpq+JshGLtZsG4s
 0HgX6M27DlwKOJNnB9FOtRCT1S9b1OBergqw8rwfGCh5n/xFEm7HJghEZWq90FitPHUK/Aod/Xe
 w=
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id
 98e67ed59e1d1-3b8ba810f43mr1849046a91.18.1796986483939; 
 Fri, 11 Dec 2026 02:54:43 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id
 98e67ed59e1d1-3b8ba810f43mr1849028a91.18.1796986483493; 
 Fri, 11 Dec 2026 02:54:43 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:54:43 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:49 +0530
Subject: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=j3qpfY8NvCPMnu+C9c5hUrzZ7lcEKbWprRYaImHlsPePTdwp9veSsBlndFPq1EyT4sp/XfPon
 sv92h5SFb7iBNDMixWAcxY+F0BHMOeAluIGMrUlmZ7WcrfgQmBuuhlC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxDrvurDiEfnI
 zkIiD5v/kXMQjNZXrh+nJeJgfH6IifegaGA5+2s8m6dv4Uhifk3NKKObsSOCK7FNxRa68D/F7Ci
 lJBET9rO4ctd8cChb37fmKZDq4JMrTQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX6yKnJEAvWd2e
 oFopgxjQMrQt7KGj0T2HPavqoThhyZuOFWYLe5afxUVuZL2E6/bY8WgbkmyiDj2prN/qSKpFQjD
 eqFL3JtZt8tJvvPFf3oCRRN+n4MVIiOl9kqpt9s4Sy5EtFeBtzhSf8w4pI9gf/pPaBhslCEmSWw
 bua17hoXhTRCAB4ezQYyoC/YnBlszTZQyHpCyTkmwSOpCcSX1OSWiCtR1Hg6Jy7Em44dbeNkNkb
 WiQhr+wOC4x/3GPMQi3mRXNx5WSJPLUMkx/qLf/xWJu5BvwliIjSWnz8CjZx3e/gAOLe0XaHBfa
 +z0bAlvYKVnKwiUbIwryEpRo15ihXlKlMcCREoa/a566S5z4lxAScvVuC6LJ/sjBYcHIwOuSX2/
 ngcB8bAX7BQtuw9914RTK01yquDl59Ytlgtys1g6TVxNmUe5Gqd7k9jf22qYaAfqJF43EAsigJu
 Vl/S7dd738ODTe5zEsQ==
X-Proofpoint-ORIG-GUID: JSVzgRwoj7vw3tLrSlGdLSi8ax5TcdwV
X-Proofpoint-GUID: JSVzgRwoj7vw3tLrSlGdLSi8ax5TcdwV
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bd674 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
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

