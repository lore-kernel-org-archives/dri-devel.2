Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DD8606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViNVa1N+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DR1w/TGn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF0D610F68B;
	Mon, 21 Dec 2026 14:04:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3BF110F684
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:03 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVbZm1290225
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=; b=ViNVa1N+8XYidPOV
 9bbv81Sdwtpy32bQVFPcMQqpkn4Xv+QYBzsaREJGoMpNwIetxZbhnfo+ZGB+902r
 Eg/avnkMpSQ7vUX1t4/ZZTglaGWToH7h+ulWJoAo60w2gjTyU7+Eea09fm3eTjv1
 BPSMvrL8dr8latX1bYejIyJ7qDQbp8OKGfLuHnyClYJeb6iLQga/0Mt99Wj8WAmC
 Lxlg81LzALPjFazs4gmPKzb8Hi4wbMHYz1WCi+E++Yn+jTG2a0DjbeiTKMMvh/Ib
 /cfCkvnjdEtFGn3kNcLGC4CWngNwkUbDgOzmeXX0y4GLBrR3POJyRvv0ph+8RAPo
 jhojyQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx91rm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:03 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7dd81fdcbc9so2444138137.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861842; x=1798466642;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=;
 b=DR1w/TGn453MqCYSu4uOBuaer0+jgGrOou2dtwIivlQFlt6NEfbkjVSjArHOQCSe9s
 KRisnPD64bC1BwG3aQu0mUuJmm2a1DqKV8sFbxxAWzUHT/zxhvO8eA+yX3vWXWG/ddMX
 YczsMg5wtk/y0Peb/03kvdGKkCM9cIXT5k4LfYxVFSxAABq7F/mQ32TtFfCrGARBsW6/
 W1V/8N0BRFfvTKJCk+lql0rWNJ9KdjeYUmnMhw+FJ12xjRrIFyoNdVBTe1sPqSoLSrTJ
 tDMLpZfprakwBwhJKwijqbX+34cC0+lCJ1eqgCpjwL1+fkR8lMGHyE0zjJJXMONKgV4u
 NPig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861842; x=1798466642;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=;
 b=G3YXAksqJCwfoJcxAfBzZ/SI5GQzsp02PyxBfKvvvL92kva0U0YMytjD4bI0KE+WW8
 1ve+oqJ3cnm+HBauI/uEuXgFT6WHXlHBjLdPMEOoxh2eOFlZJhTyCPgtg9gT0hTsZvAA
 W7Grv114XX34HAXvsVYCN+BJVf7fpFQOSj8+7irKX6LcktFaTZ5FFpKVyC6x0uRxQLk1
 UFkARdxTnbvHhNKFipbr7kmIO0V7CZ77P1DwSx6U4t+926AmtEpRtlaCvCBRFni7mSC0
 gDnRBSimT4AqJ+af9g3DCvx7oooAeZQqF2Sw6YNNndOyPm/WHKH8fCaJkGzpSPD6WkG+
 htDw==
X-Forwarded-Encrypted: i=1;
 AL+hErHyPF/5IonieVqiPqI8uLevBgtOvcTk+QhevAqOADW88tBMyMEdgZ+5KiFjw4ngc5zaSXPQUL6j+ao=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGK+Lqr/cTKSusdz7flXWjGlpsPmqDnX/Y9F9yluEFozfQxRSzh
 NBuJcVDCaq7JkekOEp6sxQYl/4xQtSsGichbINXzXJ6/8O2xCxHrUUhvt4BPylyXMmbQABnUJUx
 P5iMGt2EqyGN5BRSipgdWcUC3SLxoeIyOrzZKW41AStQ+u+VHPba3/S1N/MmxweeMnZfOmZs=
X-Gm-Gg: AZFdTZerDoEX/8/jFKdFJan6bgYFrlthGnv72SPWWMsyq9rXe5kHp3ZLs5BjsoL6efA
 NGgxP5I0nnWKFLh2cQyD7i8ZZ/evWWsoCmWI+L/zmhRBEWChiFhBpkELjP8hG2+FKe2U7prgUEi
 xgemLio7Rap0b0JtFF6wvqUUgeS+HG4dZe1OJfQry0qvUCjsgpj9bUfzuosenRaZP6eg8vYvCSn
 uGllUqmBEzc7fxLYOsa30tdpfMpyoHRUDgAuWqRWrQLTVSoKvhL1ZcLZXZyH5kpHoPK0dYN+/6R
 y3gZ1fgdyssYFDciTBcrWmeSdfhZjkfD4eB9vG6MJbuQbqUIsBVdVuVcRNiYkmUrXMWn5dVy/+B
 WjwCTD/cphCwz8JtPCAk8AhBXtzs2A3LpvzPV0tpiao7oZACJ/Rf9TVLXknzkFfg7/X73MgfNbU
 gkexW9yA==
X-Received: by 2002:a05:6102:390c:b0:7db:2e75:9dbf with SMTP id
 ada2fe7eead31-7dd908b9090mr2318121137.17.1797861841972; 
 Mon, 21 Dec 2026 06:04:01 -0800 (PST)
X-Received: by 2002:a05:6102:390c:b0:7db:2e75:9dbf with SMTP id
 ada2fe7eead31-7dd908b9090mr2318081137.17.1797861841482; 
 Mon, 21 Dec 2026 06:04:01 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf86e05b8fsm1341269a12.0.2026.12.21.06.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:28 +0100
Subject: [PATCH v3 3/9] drm/msm/dpu: Add INTF9-11 for Eliza SoC and other
 variants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-3-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2320;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=wGzpA/84Q/Q+8C/WoPpwNjBcH/N48wd/Ejh1aA6DIRs=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG/f0YbuqvXOVnnKWg4/W2qSM0rzs+KuffNE
 3hHgeVJY4eJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvwAKCRDBN2bmhouD
 17J4D/0fY25WutYKoMpMJkSazlTb/FoemJsvyE/ChOBC+D2Pu+CFP9nuSLeYzCEKhOn4V1ZkliL
 gIVvJpXiWKZzc5yM87iG99wTAnhWL8IaS/P6S34hYfL5T83XbONbtSTP0bWAQqc9rtY7cYRCfda
 iZ4XP9tU7Pu7RCe+XbNlqNeNvwqJkpTf3WZngk+c2VCvIE5G0iVVHbPLhiB53ZHYFuV2EvUT3LK
 bJfROINEsfv+XO4IPvM5jI6s094beUlZVzolpuMLDVWBOCQdLvLOJHcBLFaSv5gJRnAb/Xd/zkc
 AHoE9uxggpbBwP2no1gniVJZa7vECTnicvwzolsmvofaP5pGt2VFYAks5SNlpNDHoiJXl5j8vee
 0wiY6hUku1NWKgoQo7bKO6RdyXUCMPryptr0mqHeIE/k5Kd6HE58H0h31WHkBxIoNx/odi9Antb
 hVSTcZpVSESZ/EVO8F3WXyJZsFx3RET2s3Dn/6w4l7ikB9BdMFFrAfTUB0VG2+Qb9xec1UwyNF8
 3jy8srlOR/QLJtc/O1i6zsqWUCY4Y3D5qbUHG78FtLLqKb3mWFf0xVcDvRDkBqLYqA4b4qNcaNO
 0+zd0Ru58S294eu/I5HMqPPDVEC6RwpdUycBtoUDE3JLXFMK9Ftgy/uVbaOfqa/5MNpyWlvuwHl
 7ogOdBzXaHdLQ1A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX6fw8MyxhOsKu
 w56zWjRdFgjS4tQdsE1VCctKm1r2WIAPnOFKPBE/Q++rZkAml7bjPheO7yfyAQWEUVWjtQZUFrq
 oF6yIcmB04bAMfuyRnFth70zMO0ATXM=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2931d3 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=NQTCnAHhZfjL7tFg0p8A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: WnBKTMfdrgfXMGDrPXrn9RPZhnNsNYnb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+6E04tF/sQux
 XAotEwbzHtlBO3gdjAIaf5ZFSi2USJxReWGvGNkzQdNQZ3wPmKNrbiE7zskRspCny8NY1/TnkTn
 /FMJyy4WNal9ULUcSJ7jlZfn06a0UupBKZaYOXcJeYEEC0b05ad1qTXIzW1zyrvRFV/K4T63fH0
 sKe6XbJuNcZIuTekpApJ8cpF1qrZiljHnSlHVNIsN9db1OIjYoyG5g6EfIh8bYqbpXCzgZM0kOv
 0/1YQANBh9gg6lYkiI/+wh2Sgm5FwIJGrUZ7YF23aJn5vf8f+q96J3Jbbnh+taE4VQETnjPmywV
 nbzBc5VEal87vaQ6rsasobuCD/WN2nx3jHBsHInLhIVBMiONn/FIlriQMQ7f1QiKqXmcFhKJzpl
 ErMpb82Ezf4eTkpUMPw3H8xmzCj3CDOOAZ8USsX3BPDRPPH6gZBdy1N/5Zv0mCWBaYuC2m3Hd7R
 T1x4dW4jbADAw2m+nrw==
X-Proofpoint-ORIG-GUID: WnBKTMfdrgfXMGDrPXrn9RPZhnNsNYnb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eliza SoC has INTF9-11 interrupts, Nord SoC 9 and 10.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Changes in v3:
1. Split patch. This was part of my v1 of HDMI set, sent first time in
   August 2026.

https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 15 +++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  3 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  3 +++
 3 files changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..f6d1f944f4ba 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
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
+	[MDP_INTF11_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
+		MDP_INTF_REV_7xxx_INTR_EN(11),
+		MDP_INTF_REV_7xxx_INTR_STATUS(11)
+	},
 };
 
 /*
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..231809607be1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,9 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
+	MDP_INTF11_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..bdcc0caa4e4f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,9 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
+	INTF_11,
 	INTF_MAX
 };
 

-- 
2.53.0

