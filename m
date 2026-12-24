Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B99606A339
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bW18KE1c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZYL2nG2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD4BB10F053;
	Thu, 24 Dec 2026 06:00:18 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C07F110EF7F
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:06 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SMSu3721818
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=bW18KE1c1ILUIPU4
 k0+oHoIHmxJZInh9X3JNmqVqhC2twDVaHdmWw3jr7qXAIdR4yFyPZChLJ4tKv26e
 ACPlK6VIDkOsaijAqV2Eb5fraArsFaZT8lXy4XWaaVcg2NBQQFnO/BKE1jUvz6NA
 XJozFNf5BhFLAzha8Qjea0ovSjEdDWKf5zcR1Up6zGqn7r51/N34n6keHsQR410H
 JDzRbHl4vE2GcnJbGtL2gRK18RpNN+bAtYq8R8odcG2ezU2fmVuSYjPNrGcrBTz1
 TNLrXh+bcA8tEuyGew1u5K+viFA6+ZEgSCauKp91+eqpkrVc3pxsL4P31U9A4pbM
 UKuqjA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctgpq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:05 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8f250cd2241so1479823b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092005; x=1798696805;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
 b=AZYL2nG2PURmdVMKthJZMFJXjWCY/niD/Gap9FqzL3eA470vgqiCzGerVrLOmHkgfP
 laib4H/Gq3Fja1bDUZGTwVv2oNEur8TqE1XQ+A3TDTSlhOPWWAxqGUCqnhtZL2tEyHDx
 CAT5CYYFiU4Qmooa1kbe8Mo+uBmrK6Bz+snBTUuWIsc+h6pfKD0PeiwKQRigwGI2KjeP
 CqeeOq8kjYam4UgapHBNg1frB3Q9DF7MBYlxS4UPhr3EEeBcxc3QaRZszEqZUrUdjqkL
 tYI43CTIR4HHXVd2X0WNaIHdd41lSh+W2/qOU7Rl6g0XaEylDnCa6IbyDPbNHykQP2QF
 re0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092005; x=1798696805;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
 b=RcM2WQJj1r+/6h7zEn2syxleslIqbT0TNOcskVSFPdMVVo85GCqB4SZ9/jQGW5rNY3
 I/OSH/JuXqCpjRzPF8syLStFbsOR9lilv7Vjr6moAj2bRtJktUD6W5XO4aeAtj6uZo1+
 UP+o/i2kGxqjRQBjHN+cSe44nGDPA6O9ca+gf4eyFL3T1y+ndpGXcq0N9izjdIw+HrWQ
 +7VuWtj/FGSF03myB9aJQuiqs5ozVYtrrkDi7wWy10GlUpb8W6MvKa1VqaYjMlWzLjPm
 V0AWj2gyigxnCOpGN8pgy9H6BS5LwC+bzpp398zeX0HrMPfEKHuVOZ3qruaTsk4ExyKo
 z4cQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEMsloqlWR+yHKiGP+InllZM91kmKS0gXVQhbOCTx/H7i/zc1kY+5Cx3O/Tc9PC9rte5O0uBoRTKyw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrOZQOvfFXufXQwaTIFVGV243hAxAhnaGhzTMf0W+vuEMffw1e
 KKdRGQiowVRfBcXmKgYx0GS8P31h2Z8GaVslC+sXWIbSN5p02if3JAd4nHKaVdlAxbERECwt+sZ
 A7hxcS+QP2n9xjkfltJPm0mOSIfXuq3qIE/UtT/OuPVrypkYlnQkYQPk6BNP/c8kUCW463Oo=
X-Gm-Gg: AZFdTZctQBJ0D8G8MNRDkUH4XK/0bYcZls0+FWAmG1QwAuRolsUb8gljnONpIOYheiF
 cLq2SeMLkOrf+ZPtEX6WXL0/C5WlKidT4pHFeexkf+PkHyOi/huFqM19nLxlMDFqYr+nOVatlXd
 AvIprReNDPAzxrnIrQNlGsZZs60VxT7Svh2evC7bAzf6w26eu2BC+mPPAnJLK/uux4qyVB8O9rW
 88IVtYRhQ/A0Fj82LqkUBbhx9yIkHm/UCg9SABgfYCvz4GhEpeZIF5fwXpQcAQXRwAfrhFdBxUC
 YmIu4r7BAQDFkVs4GIW0StR2hkuBpi6JRpLngovfV11hpxcpg3m3Dk8BrdHQGBrd8+vYO7B7KGt
 cIY7C9V9Mai3/kLVDHBoXd53G6dcXaUkVj1qeLHByHMchaZaSuskgguHqsfY9mMQE3beGtal1yg
 1rQtsQxn/0o5Bi8swJKrE=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id
 d2e1a72fcca58-8f274dadf1emr5919768b3a.47.1798092004619; 
 Wed, 23 Dec 2026 22:00:04 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id
 d2e1a72fcca58-8f274dadf1emr5919707b3a.47.1798092003969; 
 Wed, 23 Dec 2026 22:00:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:00:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:15 +0530
Subject: [PATCH v4 15/25] drm/msm/dcp: Add DCP encoder
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=KCESAFknFjb+sBN7akqDoxsPzSQ2d+AhdMeH79qh0AQcKXGqS7y60WE4PO5nasjXWvAFFb5O5
 lw3aSbXnbEADFpxLgR4+6d0gUeHMI2XCcsmrDNKkL+i2jd7LkWHxa29
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxGOZ7HKNoWnl
 Ia3/udpThXS+s75PmmV3Rei0mZnKs4b5K+dqAudPWqtLEyaU0UFXDQ9xSbSLtvhMQBLogUAQPyU
 bJYhQDoskjEGrq8H7Xjwzzvc52agkRI=
X-Proofpoint-ORIG-GUID: woTX01efP1nlb34W3R7jn76NFECus1sn
X-Proofpoint-GUID: woTX01efP1nlb34W3R7jn76NFECus1sn
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb4e5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX1n1wcWrkYmR1
 Q5j6JJcgEzzDMviKqwAR66ffxUUd/D+Z5s7UaoTw0CToDiTGJmyALLdx0YTfMbHmY7Ikpurz5Q/
 cqQKsByuBW5w9w0labdRTlwNmOImpF8ftAx+zzo3Acc8ZQmJEZPHvAoK4+d68ZQrLueM4Fyw50P
 Kx+qk9YREHW3F+Fq+1ySEbIl5FpBg96kIb3rOvnxUtE8iRjkDyW5WyCOGSfbR9D9h4TnX5UKvPg
 oW12zAhhRu40F34WJm6b7HiAdp8KssFj+b1nKx6TSDNwW7IBsbRYDVofuF9YqxPbPdajliZBdPn
 Ki3v2TeQpY2R2mpCCcGIVYWhkDzVF9BZfe2peEJxD/Z27yAVla239xLe7ltbwJDnSyGGpvRV4oI
 aSQzHUKYQBUUfsr65UF2YTwHu+mihjBALOZQJdclcg/5+UhgKLOGPeN9ZK9wUME17v9/k9p7Gwt
 ZH+d9TF/VR8ADnBcNjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023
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

