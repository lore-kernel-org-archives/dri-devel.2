Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E8E606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C++L2Uoq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMUFwlM7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A018110E5A4;
	Thu,  3 Dec 2026 10:37:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28BF010E58C
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:37:23 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGV7n2692330
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 10:37:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=; b=C++L2UoqUDjIziyi
 9MmdcN/aUex6FDUNXSb1EEweRB34J5U93AxKF0t3ilaL+ywmRv0LgFLjZ71MHCVr
 Z9cPueTdDQyKwHm0IwBaRE8ZY20kLn5aX+I9Oqe+xPAZd8DfMaLSsEd9PGDzrlG4
 ZxSiTYlgTwvpX0/EVZ1y4nzr0kwepSqRUOYpR0OlKFTnDvCG0AGx0Vano3qtLzJ4
 t/dmg0NJs+mVgsvXf5OgmISUZE/Q55FAlNundSpU1bcXQkzasDQL4FooTIz8BoNJ
 kJo4mem9P5dMGNH1H22lvA54mvg4MVMPDDLrjibqvIq6sBRkbZTqAEH5P/y2+cl3
 vwmXyw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9avm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:37:22 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8b69d1f2a18so801541b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796294242; x=1796899042;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
 b=VMUFwlM7DOe3hvAmnGN9YcjebZofworYBllSgogXkcqD9yuDuSAMfNFMlrUn+a1BsI
 MA9A6I/dZA8vocJbpKCiQzuKz9MXjbhEOBavuQfig+DeyxW4j1ejqSiX0CBVOm66vN/x
 GK+ie0N521EH9uTUFoUaWLP3S9iiGdcmPWk4f6eUleDP7hQaAcW8fx0ikZd8lcYbYeib
 DekUv6cLLkZev+KC/DI11WTEUTakn8C0sebdrYRztEH6Ni92icnI/EgmnkN7qfPgGyM1
 Dv8RUCQhBjHWETuZtEhQnGyY2AWmjEsIj071XEpDtBR00Oa33FDLiXDo2tq1XLtZtWAt
 oLzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294242; x=1796899042;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
 b=Xgime/cVs5/HNYWGh/v4W7SickMdbTVImX0ihmQgrfPnwXr9PeepSNzEUgK4QHytNK
 7usiWsXStoRltKCnJLdLD29BnHOTVf+xPZ0n9KK9xwUG0pgjnxAxyVmvbmMKByLDS2Z3
 MM5pBklGdKY4uVK3M+WNyxeOVGkf/BKcouKrQINKXTrpXrN1K0R+tzrvK3W6gW3eBNeZ
 5O8CdrKAyHkQzV9/uY35lq1WJV1nQNC/Z+IDYHpWBuTBw9EB/JY0QJgrMW9qZYMsH8QN
 wrTOJtAwK8AHNyHmqNQhRcxtVXehrHetZehpjt5EUROSJHV18gCW/v782mHshKo+5TMC
 cIwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFi8Jc2z4IrqfWaGsLCPMhnUEKqOdLZpjO2Q7sQeuaS0+kaig6XuVVgDAbzJz/1TvymGcNrDOva6eI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8fJ+mvexi2R7vlrWMXf9Aw2S2OGT3YYI75lv/VYNb88J8tRdWB
 QhXXdWMxH+qkEP61RwS3evjsUlV+fv3b+gt+yOi/5y79prO1nF3ZwmR7Uc9WXyK6TLJOi2qQi5H
 6iIqishCbDAh7Ku6lElFrLrnOD9u2mwWdDNpJFrQFuxEISOtngctS+OGWzxarzei8BGcgZxE=
X-Gm-Gg: AZFdTZf0fbG0mWSoBaoT601QrA9pfg2xYQIRFX/n7vBYdIJgetIiMSyQ/yec9lEpX5F
 pgujbDONwl9l0XJ+cAFYnrwO099XT5j4tzAAbFESlpzx62/7c11ZnrcyxyEP3hkIWKUFN6hgqrB
 uO7G30eMFAkLSs0AS+LfzQxqPbs8VWSwhSoUjV79RKAedUNx1lU8EM5sX+IqGWliz3qts3w5I4M
 LbH/dgveatXe95IqEyB3EsPDHZrmiUttv+hVI2o7DqStkgV5+d5Dx41b79+HCaWVIqG5VnMMF2c
 AwoyO+J6ZWoQggPk4bi5RF7W6Zb1QiVwg6tveTKxSbSqWb4fAPHocVkE0qUKfMZY38ftVM2ZWxJ
 02F3KyHXruo9U/1bGGse4TmsSJQzHqi5mc1FkeUgixwQw0j+JAVhvmI15JURtexGdFJUh/zSNfN
 tR
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id
 d2e1a72fcca58-8dccc21871emr1083013b3a.28.1796294241975; 
 Thu, 03 Dec 2026 02:37:21 -0800 (PST)
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id
 d2e1a72fcca58-8dccc21871emr1082983b3a.28.1796294241484; 
 Thu, 03 Dec 2026 02:37:21 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:37:21 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:15 +0530
Subject: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=3056;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=tNJZcT1SgyiVCTR5tI3Rgit0As7OaoMsLm8aGW6FkJY=;
 b=Taq31LEVnuMWz1Zdg5EfweO7kzePefDmR5XxjThVSfefaYdttdL+aIXKwA5jk+KkBrFzj7lt2
 CntNwwty/0LBW2tOm03bkI3l6NPOw0H9lm30BMLCe8WRC/YenzzhJaI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: Bh3uXwTWiorhLu-ys40XZ5nDwBL5JhV1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXx4xuMZHXCqFs
 /EYFjkr+JjrTLY7NsXNl664jX8eLjtfGaCgb7v8qHyQivre9s8VGcbqvfMObcTHpV2wILL1Xd1x
 2SmtL+AEOr4Kzse2sriSWwo2fyR42jRRH1XltcGy48XsHBrknqt8sY+CEf+/13ppOv6A9jwW1I3
 HYjTIVH2mF2chcqTpq/nvHEBVKSzGhwkAC2W5JlT9LuEnn3uh+ILT4YGpSFc+42bVyKpuVLRd2I
 T31ujrLXzgJvHvmfKVqh5yfDyG2LspSUx1mlqiBFwFHsDprPxYkFx3/kTrDPzcUDzJVscYQjB61
 1NxJP944G4QqcAxL8Q9wrQ50mfv5X8DetoU3uXtZEI8TV0edXpXEWCLGZXYO5oRxMEXaipcykg4
 pYAa8dSRIkhVKCCMm4zQhDr3O1WhzgogcYUwK3Rvbh3Vj36wy97/Z+JvuCUQilXzD5pCcmCSvew
 pjIJzSmZpGikhY0nZww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX9p8cNGc6iLiM
 tjC3YgTwxQC9xROqD4CGhbfdBlXLdaOv/dXnQiM3RLxW5CiUW9PICzmR7oYajnF8r9KCgf7GRuO
 bpOpev14usoy+ypryZUFwsDgmFXWg70=
X-Proofpoint-GUID: Bh3uXwTWiorhLu-ys40XZ5nDwBL5JhV1
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b114662 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
on all MDP_INTFn_INTR entries being sequential — MDP_INTFn_INTR() macro
computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
Appending INTF_9 and INTF_10 after the tear entries would break this
assumption, causing DSI tear interrupts on existing platforms to map to
wrong interrupt registers.

Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before
MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
block intact. Add the corresponding register entries to
dpu_intr_set_7xxx and dpu_intr_set_13xx.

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

