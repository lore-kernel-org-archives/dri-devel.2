Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06CA606A689
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuwylxuB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45B3C10E3FA;
	Wed, 30 Dec 2026 06:15:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2737010E3FA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:38 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNbNFb402842
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=LzndK2x+PtnzTX1+
 bCIlBEgtpWH8IYc/Nyb35scOyF/U5MtlOs/aJnVH8YS2Ns/alu1TZxXS9BfvoPdz
 OQ/ukS6wnRR79mnmBfAeMegvVTfLjM4jpGUXeg47pBoDaHs8RYgHQdfXKpVRnAEv
 dSye6ZD2HYNOYOaNF9W3SVlvxzAv7NnLUiJRCwWPwIouxSJjFI0+CAfNSerzeyiO
 /Y8jbbaOpjRhvbWySyRMGSiU6IXPbalLjvHOtdFAahVsmPHvkvyjSpzoHPr1ahl+
 SvzZS9XNFwNpKykNCJXpOXdeORHMt1IEQ6YPC2y/I2DMHaypC7Lt0uxcYsxkEc9W
 PV2P3A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm1n3y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:15:37 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bbb2d6174aso9192438a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611336; x=1799216136;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
 b=WuwylxuBwZpIyJySPzoyVElx2ldRuYD+heRbbwOTyfYynX7g+uH/1zan9QuKv7lPjg
 5hce2QW006Fzve2xArcXetIJ/DcH/h9c+8I1bpY3eHBQx8sr07yu9IP71XmPUDidYaQX
 s7m2iZW2IA7nu3VnrzSB160qUyOzbWSUp7hbk7p98h40dmSBO9wrQaq0Et/BpJK6kNGQ
 GPtBeOq+JtzYppTTLw4+nVjwh/0ES27dxG/qLSARv+9OyG++7nYgbsL/EzSGuavZAAls
 Ip96G94L1/POCL6phQWXGvRcs8GsCgcjzWKZAIA/16RgPUp/X17RCTXGIWIbXqS989hl
 nPzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611336; x=1799216136;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
 b=ddXqj7fUGbPYF5Y7vlqWxg3v1L6yDnSLmPm/s7P5HZC+YbGezuBrvFXtqYvFRAwjxD
 BOZOyrG5SgR0pXk5a9wGnV/jy7hOA6/JW8q7yKMLTrNXcJHYTPhnYVMgHanX0yHinH3i
 lxZ+1tdFKb0/qENy2XKEzDTPmaTmiYl/mYS9aUYjkAJ048Sbc3s41WbObvdyQCdAzbgJ
 csTdZW0b53WHO8VetFWIGmtObUs4iqdudk1UtWc31yXZ5oGadosb+O2IQS8YuCLXCJkj
 FTyUAjO1CGIwQz5pwUx6g1f7A3H7MSDlKSUrYPrGpu4OhHjaBH3QiXsDnZ/grNspIlZP
 RB5g==
X-Forwarded-Encrypted: i=1;
 AL+hErE6k6n7vBzTsrnlY9FJztVNxsn9tf8LSwW9eSn8v1hW6AnJ6PoR+T/hULHKfR9HMN19hj8EdJrqJ9g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZrfv1ZsBNPq12ZbVNvcwwrFslC1IH9slrg+lvRrGBSjWyuuIz
 eH8wsYKErwLpLQX2cjp6WX5utlRHRPDmrQ/MBjl/6+hRjzo5k/HJiFaP3gYHDhtvS3B48Iku5V1
 e8IVH7hYtoTPUP1huwF98FaUt06PYAk5/xpjgUysVkTg/jj1WFfqGjw/Ez+BLXKtbDJ7rtZU=
X-Gm-Gg: AZFdTZek+l5xm/fXdW+UU/rOkzVuHbBVnkVrRDDHDjcRxWUzaCA3hhIi2/Q5ZKH1xyf
 jpmM8YV3eyxbuuoInn58sqAboV0KQ6Bhd9odpM3XIKTq2+KF7RiTJ23WnGFxoh5bQhtPCpxlIL5
 VHPr5w0k6Esdtz+iCIiLVtGVlgEus5qIrfunNEW4VRMaKjzBvPPl8aVAYXcXR+Ff9y570bn4Qgf
 VFCtHxAWE8WIjkc4KJsOo9Am4kZQHRHfHBPHMNS9CIwc/k4LYKo6OGqNPKKMHo+ujqbKrC3Ik+f
 Vjspkw9sWTz+Jro73FWV+KbBgFfIT7gWZgYUe79zaE3/F9BZWGnJ4OUBcNYiHh9bbDOc/4neo7e
 3yXWyfobkrnM76fOlVxkekgOBLIVTLrcuWv6Dz8oc3SML4Pbob+c+/eV6SdAVasCe4nNfQkDWaw
 cH3QebfNkSyWlS4eL/ky8=
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id
 98e67ed59e1d1-3bbf0479f2dmr17154022a91.59.1798611336106; 
 Tue, 29 Dec 2026 22:15:36 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id
 98e67ed59e1d1-3bbf0479f2dmr17153971a91.59.1798611335615; 
 Tue, 29 Dec 2026 22:15:35 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:15:35 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:49 +0530
Subject: [PATCH v5 15/25] drm/msm/dcp: Add DCP encoder
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-15-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=EoTzhNjsP0XqxLJrUGWDFRawNgzBC6r/BkEMu356vjj+sWDy2xyJy2CN3ag+T40xe30rtZE5g
 hYGSYFpDbRKAccKicmIsJSONMBsOmHOFsh3r0Mb/YOCTIHamzDsVeXy
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXwU7/X2wTGWou
 1tPRyPJ6JED1d2GZUynBFCgG/tMqwmRrXHUbrl3c9ehDlGDS3eK0tbCrJO/duGR3Rw9KL1p6m//
 xuDTnDyQbH3IJNSvj08FkMKvRf/YI7g=
X-Proofpoint-ORIG-GUID: tsqqE5o8SIaEzQUbNjudNp99csPHUFaL
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34a189 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: tsqqE5o8SIaEzQUbNjudNp99csPHUFaL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX8YyZmmgKtD46
 zwdiDwxVYb4CUVxWP9CUKhOWvEKi0moB7qR5ywcEmuwG+LBHaVn0IFt7uEFyj+6L1wiTb9L9fpM
 BruoHECrD2GSiGePgpMyLZ3yHQFz4kIGUTY7oNDwFTfenkaC3PlZekAzn2c6RNFoqfVRBypD0vL
 3TbwiLqAt5YbNz4Z8PjV4y+64YJsV9TGzcAACvLhZnfWSBSm5RPGKzwFEwObSyts4drgwtN/BTF
 /2ydJG9aRVadUKtvZik/ks+duaLPWq1Z2FSzykEjwSI/bChzf7KWi42Z9EGN3FC9oSKhD4ieH6W
 TaMCG4iC39cA9hJtcIVE+SZktilU5Er8DCGBjUR/JBI6X8zWvCUdNrac8v6eZSkX7+pcjuM8qBG
 6PteO5goeCmuKj+nMSEk/35Txc3EX6jDUoLCRl8uDkweoeMubHDnX1Tj0Qceyoovx+DYMOw11bE
 t4rq1dygxF2GoPePCtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create the DRM encoder required to connect a DCP CRTC to its
firmware-backed output bridge. The encoder must fit the existing MSM
DRM object model while remaining independent of bridge discovery and
KMS registration.

Implement the DCP encoder wrapper, allocation, and DRM object
initialization.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |  1 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_encoder.h | 16 ++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 2c3fe86322e5..795f70f65b22 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -84,6 +84,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
new file mode 100644
index 000000000000..e7a64c960bdc
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder wrapper for the CRTC-to-bridge connection.
+ * Hardware programming and mode sequencing are handled by the bridge and HFI.
+ */
+
+#include <drm/drm_encoder.h>
+#include <drm/drm_managed.h>
+
+#include "dcp_encoder.h"
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type)
+{
+	struct drm_encoder *encoder;
+	int ret;
+
+	encoder = drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
+	if (!encoder)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
+				dev->mode_config.num_encoder);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return encoder;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.h b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
new file mode 100644
index 000000000000..de40c9bca4bb
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder interface between the CRTC and bridge chain.
+ * Hardware programming is delegated to DCP firmware.
+ */
+
+#ifndef __DCP_ENCODER_H__
+#define __DCP_ENCODER_H__
+
+#include <drm/drm_encoder.h>
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type);
+
+#endif /* __DCP_ENCODER_H__ */

-- 
2.43.0

