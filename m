Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F76D606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CNU6rnMn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8Ppgm58
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E65E910E4BC;
	Wed, 30 Dec 2026 06:17:05 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B5B210E3EF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:54 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU4rRpi736596
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KIqK/fHelz3bGWXQgbq2/fOMDD4Y+mQpLPaY3xIxvZg=; b=CNU6rnMnwD+2+AuF
 72I1wjOf/hXnHHWz8+93EPc5koVOSWaKBNxnQXRy9MdWlEYoTZ2JNzEFmack9eQS
 wO5IC6iL/Jftkc2eREf0aNMtsPco8qzq026329OKVQ6VoThTeQQPu6RWw8qZNj4N
 LLjwym48hUg0mxOqKxC2sf1TRIbl5Xo54kTVs4x4LCYhJeCh3eCmRkeyBMvnUEx/
 h7C7hmQ5Bbr3rmYHtC6sUS3jq2kW7U0/EU5H6PnrbMNldktd76rvkFhVNQjOQFjC
 IcoGn0ZaxL5GXbYw48ut76QpWI+E+JIP7Asok0rBmjXE35Rv3gb8eujz9pcQZ4rZ
 LBh4vw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr81u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:16:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b49dd1e77cso6030865a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611413; x=1799216213;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KIqK/fHelz3bGWXQgbq2/fOMDD4Y+mQpLPaY3xIxvZg=;
 b=F8Ppgm58vu0zOFoJiphZf970jaAD+tGxPCH7SSby9aHi2l/OQkt9ayp+i5pgXm5ivV
 avNx5zppZEwAHDbDDgczaQrviIGS9N7eKjmwQrpIvNv1ch+dEfYIgW58XLsKXAzYYUnl
 EVc1AZ6iKdwt6+ec7IlKKyDmF+o0qzFwD0Q3A4Xoadw3fzAR2JmnONrptJ8A2e7x2cvN
 E+vMyKHL7NB9E4sLx5WZNC6hPU6WExIZVkUBIY2Bcfx+fpZC2HzLLCk1+Ss+PmHrssB7
 9BdFBofZ0fgRUmRWSX9kUOKN2ChkGdHMbdxtkHzA7pB8nvlZp2vgb0n/A7RW24az8FnZ
 Rwjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611413; x=1799216213;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KIqK/fHelz3bGWXQgbq2/fOMDD4Y+mQpLPaY3xIxvZg=;
 b=PdWDhnqviU+skqTOgb6OqrQltya9g2sROL24NUC0qYuWa/onZotGwKgH3X3Ugtch3i
 isJk70uavddxSDHXP1gV5UWPcnT7UItHKlDMqrIHIOR2FDHYkdt5y8PTejawnfcIsZbB
 DOP+rk0TjOS0cMXdiu19X27luNBsTR+uf2CrcF7b7MONFHtI5uGxzdBuG6go5ObARZYi
 lxZfUhj5dZKlFJenAg+DUjpKBFG+mUM8oBjMnvXeFzEoMzwswOxyPAbGbpfP0MZWFK8b
 Mn/mxqjtzAZvA3Ty7xqkuphOZVZdDeJyvJRMW6fKqXkOAY0rdtN1OFulmSw2NSCYKTfC
 Q4OQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHiaypJrt+iNhcxQFBd1RpJaKwit682tSvaJkPyQO0YOT/1dLzS++QWAuiMjjMQlOPiALjYx+QGYCo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFcGZLDCbsnZscdxhDCkQLar0sN2TiRcl/riTfmxYFgjFdrY8Pu
 JzaxkkcHpDniYC5R2UrCOAL+63Ip/IdW/3WMCzxszBTJrOOpWIJ6my5ijVTwcHyOv/nFZv7t7aB
 GHM01KehcJPvmaSBUMXlSQR6E6zO/vJgCuwtc9VsFtLhR2hGchTxy7cO+kMaZAX9ODt9wC68=
X-Gm-Gg: AZFdTZcLzfsCvKCj3BjjQrja4MPJvXZTfb2rkDwUu3TEED/tU9zr3yEivsOH0URIhx5
 Sa/pGAj8yEg1GtQp1eMMOU5BTBuzJ64jkWnMGtree+oanx8XMuA2dbFy0yRDk+A6+8togcgwk8x
 /8HP/KRvrqV6OzvXO6LGxuSJXyuWeEoH+Fff/c8MnstrldWYi2nM2u3C1YPF9VX8lCa9lSfxo6+
 a3HwN4MZyKnUOTxczv1h4RuywXO0AL6yZ6CGc5vh43unF0nS1cARfBSm1EE3jCkB4O2uwBDeE0n
 2tE0xNrPEC+5B4SiXqwVVbbJLvf7b88e6yj0+uNLRzlwm5Ftfs0sMvKA+w0PX3T1TjjsEUvV63+
 5hG7P+oIpx4ktdK/1T/L6nx4vJR9khllsUv0kPDsdd2G6BgMW057OewE62ECpBMBlgJC7kl3j9O
 +AtXS/w3wgZnclDdXhU80=
X-Received: by 2002:a17:90b:3c0c:b0:3bc:e3ff:46b with SMTP id
 98e67ed59e1d1-3bce3ff05c9mr1438575a91.29.1798611412967; 
 Tue, 29 Dec 2026 22:16:52 -0800 (PST)
X-Received: by 2002:a17:90b:3c0c:b0:3bc:e3ff:46b with SMTP id
 98e67ed59e1d1-3bce3ff05c9mr1438536a91.29.1798611412312; 
 Tue, 29 Dec 2026 22:16:52 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:16:51 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:56 +0530
Subject: [PATCH v5 22/25] drm/msm/dcp: Add DCP VirtIO driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-22-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=19336;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=hy78W/ErJBYujxTutLAjzX2r+4RBx7hWQARURvUtWNk=;
 b=H7/sttuPHrxAHUYmFnjJMvtRmuc8WYorFo9yWTEWmOYuC8UgtqneVpGMzG/82gHTUzWKSb1d2
 1q2txYJsDRfBgkX93chblU+W4ZKGM5oJHCOHf8OEa1klHeHkz+DG2+W
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5Wo9ZGU7VCKO
 pwZySkB6jyEbohG0VcUGabPlkj+hw+R+Rs1yrmIKtrzmygd8IbLyLd7EzjaAwa9XfBEi1R2Q8Ca
 Yj3WXHMU0mb82ZD9C98N3f1nzpZdDfA=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1d5 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=9pXmmnSU_Gu-68LagtkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: ACWdVmjtGNDZgtmWivb0nhUVOCngfC_n
X-Proofpoint-ORIG-GUID: ACWdVmjtGNDZgtmWivb0nhUVOCngfC_n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX9N1td/wG1t9O
 m5PH2CD7D5MElaveTQ+ZkJF4nU0GvCkJtG+uS6SObDTiNKRv7lQYH2i5bjDvV++H9wtRq6k1l3A
 vhWigRiaHpdsvDvv/YmQwXcVeirRcxVFT+auefOcc9HaWaqqRVxtKWGpJgY+KaXdaRoGKNNFkQa
 zd3v6TJBzGI0UVYM4o3E8zozOvh2ewjR9mZmaYzc65FPM6Dl8V2I51ZQLatyzszm4PYSVmAaaV0
 gK2HTTY5Dghnhabb/7Wfg/zCWpHAL2KAuopTiZzH7cJpkFJj1eonBJcPEbMgKNByC+xDvdZetSj
 wCu3aUgEiBPPRm3nvQEllBGu+FkL9ndskhjeCCjwa3p+bzGM1IKVHLVrzm8aTGOHvUH+T2WiB7W
 nzw3dhU1e97HADw0wJOdD3LbOQ4GH+0JILt5ciyu8oYTytcIwiThqwRr1LHCZK6lWxAagV5JUX6
 Tn1bAjOF46dO/JO7nNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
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

Add the DCP function driver that binds the VirtIO device to MSM DRM.
Without a function driver, Linux cannot establish HFI queues, discover
firmware capabilities, or register the firmware-owned display backend.

Set up the DCP DMA and IOMMU identity, initialize VirtIO and HFI
transport, register the MSM DRM component, and synchronize suspend,
resume, remove, and shutdown with in-flight HFI activity. Export init
and exit hooks for MSM DRM registration.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |   2 +
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c |   2 +
 drivers/gpu/drm/msm/dcp/dcp_drv.c     | 216 ++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_drv.h     |  15 ++
 drivers/gpu/drm/msm/dcp/dcp_virtio.c  | 339 ++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_virtio.h  |  12 ++
 drivers/gpu/drm/msm/msm_drv.h         |   8 +
 7 files changed, 594 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index b6b6368ea227..5e2a1f2f0e2d 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -87,6 +87,8 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_plane.o \
 	dcp/dcp_power.o \
 	dcp/dcp_encoder.o \
+	dcp/dcp_drv.o \
+	dcp/dcp_virtio.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
index c589de1f9beb..7c40066dfe64 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
@@ -766,7 +766,9 @@ int dcp_kms_init(struct drm_device *ddev)
 
 	dcp_kms->dev = ddev;
 	if (drv) {
+		down_write(&drv->hfi_cb_lock);
 		drv->kms = dcp_kms;
+		up_write(&drv->hfi_cb_lock);
 		dcp_kms->pm_dev = &drv->dcp_subsystem_dev->dev;
 	}
 
diff --git a/drivers/gpu/drm/msm/dcp/dcp_drv.c b/drivers/gpu/drm/msm/dcp/dcp_drv.c
new file mode 100644
index 000000000000..febc1cce73eb
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_drv.c
@@ -0,0 +1,216 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * DCP VirtIO driver.
+ */
+
+#include <linux/component.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/panic_notifier.h>
+#include <linux/pm_runtime.h>
+
+#define DCP_DPU_AUTOSUSPEND_DELAY_MS	5000
+
+#include "dcp_drv.h"
+#include "dcp_dpu_kms.h"
+#include "dcp_hfi.h"
+#include "dcp_power.h"
+#include "dcp_virtio.h"
+#include "msm_drv.h"
+#include "msm_kms.h"
+
+int dcp_subsystem_dev_init(struct dcp_drv *drv)
+{
+	struct virtio_device *vdev = drv->vdev;
+	struct device_node *dcp_subsystem_node;
+	struct platform_device *pdev;
+	struct device *dev;
+	char busid[32];
+	bool iommu_mapped;
+	int ret;
+
+	dcp_subsystem_node = of_node_get(vdev->dev.of_node);
+	if (!dcp_subsystem_node) {
+		dev_err(&vdev->dev, "no DCP subsystem DT node\n");
+		return -ENODEV;
+	}
+
+	snprintf(busid, sizeof(busid), "display-subsystem.%s",
+		 dev_name(vdev->dev.parent));
+
+	/*
+	 * DMA APIs accept a generic device, but MSM's component-master callbacks
+	 * still require a platform device and use its driver data. Create one for
+	 * the display-subsystem node and configure it with the display function's
+	 * IOMMU identity for DMA and msm_kms_init_vm().
+	 */
+	pdev = of_platform_device_create(dcp_subsystem_node, busid, vdev->dev.parent);
+	if (!pdev) {
+		dev_err(&vdev->dev, "dcp_subsystem_dev creation failed\n");
+		of_node_put(dcp_subsystem_node);
+		return -ENODEV;
+	}
+	dev = &pdev->dev;
+
+	dev->dma_parms = &drv->dcp_subsystem_dma_parms;
+	dma_set_max_seg_size(dev, UINT_MAX);
+
+	ret = of_dma_configure_id(dev, dcp_subsystem_node, true, NULL);
+	if (ret) {
+		dev_err(dev, "of_dma_configure_id failed: %d\n", ret);
+		goto err_destroy;
+	}
+
+	iommu_mapped = device_iommu_mapped(dev);
+	if (!iommu_mapped) {
+		dev_err(dev, "no IOMMU group attached\n");
+		ret = -ENODEV;
+		goto err_destroy;
+	}
+
+	dev_dbg(dev, "display-subsystem: iommu_mapped=%d iommu_group=%d\n",
+		iommu_mapped,
+		dev->iommu_group ? iommu_group_id(dev->iommu_group) : -1);
+
+	pm_runtime_set_active(dev);
+	pm_runtime_enable(dev);
+	pm_runtime_set_autosuspend_delay(dev, DCP_DPU_AUTOSUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+
+	drv->dcp_subsystem_dev = pdev;
+	drv->dcp_subsystem_node = dcp_subsystem_node;
+
+	return 0;
+
+err_destroy:
+	of_platform_device_destroy(dev, NULL);
+	of_node_put(dcp_subsystem_node);
+	return ret;
+}
+
+void dcp_subsystem_dev_deinit(struct dcp_drv *drv)
+{
+	if (!drv->dcp_subsystem_dev)
+		return;
+
+	pm_runtime_disable(&drv->dcp_subsystem_dev->dev);
+	of_platform_device_destroy(&drv->dcp_subsystem_dev->dev, NULL);
+	of_node_put(drv->dcp_subsystem_node);
+	drv->dcp_subsystem_dev = NULL;
+}
+
+int dcp_pm_prepare(struct device *vdev_dev)
+{
+	struct dcp_drv *drv = vdev_dev ?
+		dev_to_virtio(vdev_dev)->priv : NULL;
+
+	if (!drv || !drv->dcp_subsystem_dev)
+		return 0;
+
+	return msm_kms_pm_prepare(&drv->dcp_subsystem_dev->dev);
+}
+
+void dcp_pm_complete(struct device *vdev_dev)
+{
+	struct dcp_drv *drv = vdev_dev ?
+		dev_to_virtio(vdev_dev)->priv : NULL;
+
+	if (!drv || !drv->dcp_subsystem_dev)
+		return;
+
+	msm_kms_pm_complete(&drv->dcp_subsystem_dev->dev);
+}
+
+int dcp_component_register(struct dcp_drv *drv)
+{
+	struct device *dev = &drv->dcp_subsystem_dev->dev;
+	struct component_match *match = NULL;
+	int ret;
+
+	ret = dcp_dpu_kms_init_dsi_bridges(drv->kms, &match);
+	if (ret) {
+		dev_err(dev, "DSI host initialization failed: %d\n", ret);
+		dcp_dpu_kms_cleanup_bridges(drv->kms);
+		return ret;
+	}
+
+	/* A GPU is optional for the DCP display-only DRM device. */
+	ret = msm_add_gpu_components(dev, NULL, &match);
+	if (ret)
+		dev_err(dev, "failed to add GPU components: %d\n", ret);
+
+	ret = component_master_add_with_match(dev, &msm_drm_ops, match);
+	if (ret) {
+		dev_err(dev, "component_master_add_with_match failed: %d\n",
+			ret);
+		dcp_dpu_kms_cleanup_bridges(drv->kms);
+		return ret;
+	}
+
+	return 0;
+}
+
+void dcp_component_unregister(struct dcp_drv *drv)
+{
+	struct device *dev = &drv->dcp_subsystem_dev->dev;
+
+	component_master_del(dev, &msm_drm_ops);
+	/* Host unregister calls component_del(); do it after master unbind. */
+	dcp_dpu_kms_cleanup_bridges(drv->kms);
+}
+
+static int dcp_panic_notifier_cb(struct notifier_block *nb,
+				 unsigned long action, void *data)
+{
+	struct dcp_drv *drv = container_of(nb, struct dcp_drv, panic_notifier);
+
+	if (drv->hfi)
+		atomic_set(&drv->hfi->shutdown_in_progress, 1);
+
+	return NOTIFY_OK;
+}
+
+void dcp_panic_notifier_register(struct dcp_drv *drv)
+{
+	drv->panic_notifier.notifier_call = dcp_panic_notifier_cb;
+	atomic_notifier_chain_register(&panic_notifier_list, &drv->panic_notifier);
+}
+
+void dcp_panic_notifier_unregister(struct dcp_drv *drv)
+{
+	atomic_notifier_chain_unregister(&panic_notifier_list, &drv->panic_notifier);
+}
+
+static bool dcp_drivers_registered;
+
+void __init msm_dcp_register(void)
+{
+	int ret;
+
+	ret = dcp_virtio_register();
+	if (ret) {
+		pr_err("DCP: failed to register VirtIO driver: %d\n", ret);
+		return;
+	}
+
+	ret = dcp_power_register();
+	if (ret) {
+		dcp_virtio_unregister();
+		pr_err("DCP: failed to register power provider: %d\n", ret);
+		return;
+	}
+
+	dcp_drivers_registered = true;
+}
+
+void __exit msm_dcp_unregister(void)
+{
+	if (!dcp_drivers_registered)
+		return;
+
+	dcp_virtio_unregister();
+	dcp_power_unregister();
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_drv.h b/drivers/gpu/drm/msm/dcp/dcp_drv.h
index 4584f4edbc7e..b92875eec58f 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_drv.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_drv.h
@@ -13,7 +13,9 @@
 
 #include "dcp_hfi.h"
 
+struct virtio_device;
 struct dcp_dpu_kms;
+struct component_match;
 
 struct dcp_drv {
 	struct virtio_device	*vdev;
@@ -26,6 +28,19 @@ struct dcp_drv {
 	bool			 hfi_cb_enabled;
 	struct dcp_caps		 caps;
 	struct notifier_block	 panic_notifier;
+	bool			 vqs_allocated;
 };
 
+int dcp_subsystem_dev_init(struct dcp_drv *drv);
+void dcp_subsystem_dev_deinit(struct dcp_drv *drv);
+
+int dcp_component_register(struct dcp_drv *drv);
+void dcp_component_unregister(struct dcp_drv *drv);
+
+int dcp_pm_prepare(struct device *vdev_dev);
+void dcp_pm_complete(struct device *vdev_dev);
+
+void dcp_panic_notifier_register(struct dcp_drv *drv);
+void dcp_panic_notifier_unregister(struct dcp_drv *drv);
+
 #endif /* __DCP_DRV_H__ */
diff --git a/drivers/gpu/drm/msm/dcp/dcp_virtio.c b/drivers/gpu/drm/msm/dcp/dcp_virtio.c
new file mode 100644
index 000000000000..2c36b8ab0bac
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_virtio.c
@@ -0,0 +1,339 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * DCP VirtIO device driver.
+ */
+
+#include <linux/err.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pci_ids.h>
+#include <linux/pm_runtime.h>
+#include <linux/slab.h>
+#include <linux/virtio.h>
+#include <linux/virtio_config.h>
+#include <linux/virtio_ids.h>
+
+#include "dcp_drv.h"
+#include "dcp_dpu_kms.h"
+#include "dcp_hfi.h"
+#include "dcp_power.h"
+#include "dcp_virtio.h"
+#include "msm_drv.h"
+#include "msm_kms.h"
+
+static void dcp_virtio_hfi_cleanup(struct dcp_drv *drv);
+
+static const unsigned int dcp_virtio_features[] = {
+	VIRTIO_F_VERSION_1,
+	VIRTIO_F_NOTIFICATION_DATA,
+	VIRTIO_F_RING_RESET,
+	VIRTIO_F_ACCESS_PLATFORM,
+};
+
+static int dcp_virtio_find_vqs(struct virtio_device *vdev,
+			       struct virtqueue *vqs[DCP_NUM_VQS])
+{
+	struct virtqueue_info vqs_info[DCP_NUM_VQS] = {
+		[DCP_VQ_CMD]  = { .name = "cmd",  .callback = dcp_hfi_cmd_callback },
+		[DCP_VQ_RESP] = { .name = "resp", .callback = dcp_hfi_resp_callback },
+	};
+	int ret;
+
+	ret = virtio_find_vqs(vdev, DCP_NUM_VQS, vqs, vqs_info, NULL);
+	if (ret)
+		return ret;
+
+	ret = dcp_power_set_resp_vq(&vdev->dev, vqs[DCP_VQ_RESP]);
+	if (ret)
+		vdev->config->del_vqs(vdev);
+
+	return ret;
+}
+
+static void dcp_virtio_del_vqs(struct virtio_device *vdev)
+{
+	dcp_power_set_resp_vq(&vdev->dev, NULL);
+	vdev->config->del_vqs(vdev);
+}
+
+/*
+ * The VirtIO core owns transport discovery. This driver owns HFI setup and
+ * creates the DRM component only after firmware capabilities are available.
+ */
+static int dcp_virtio_probe(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv;
+	struct virtqueue *vqs[DCP_NUM_VQS];
+	struct dcp_dpu_kms *dcp_kms;
+	struct msm_drm_private *priv;
+	int ret;
+
+	/* The VirtIO function node identifies DCP on the generic MMIO host. */
+	if (!vdev->dev.of_node ||
+	    !of_device_is_compatible(vdev->dev.of_node, "virtio,device34"))
+		return -ENODEV;
+
+	dev_dbg(&vdev->dev, "DCP VirtIO probe started\n");
+
+	drv = devm_kzalloc(&vdev->dev, sizeof(*drv), GFP_KERNEL);
+	if (!drv)
+		return -ENOMEM;
+
+	drv->vdev = vdev;
+	init_rwsem(&drv->hfi_cb_lock);
+	vdev->priv = drv;
+
+	if (!virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
+		dev_err(&vdev->dev, "VIRTIO_F_VERSION_1 not negotiated\n");
+		return -ENODEV;
+	}
+
+	/* Access-platform is required for the firmware-visible IOVA mappings. */
+	if (!virtio_has_feature(vdev, VIRTIO_F_ACCESS_PLATFORM)) {
+		dev_err(&vdev->dev, "VIRTIO_F_ACCESS_PLATFORM not negotiated\n");
+		return -ENODEV;
+	}
+
+	ret = dcp_subsystem_dev_init(drv);
+	if (ret)
+		return ret;
+
+	ret = dcp_virtio_find_vqs(vdev, vqs);
+	if (ret) {
+		dev_err(&vdev->dev, "virtqueue allocation failed: %d\n", ret);
+		goto err_fn_dev;
+	}
+
+	drv->vqs_allocated = true;
+	ret = dcp_hfi_init(drv, vdev, vqs[DCP_VQ_CMD], vqs[DCP_VQ_RESP],
+			   vdev->dev.parent);
+	if (ret) {
+		dev_err(&vdev->dev, "HFI init failed: %d\n", ret);
+		goto err_del_vqs;
+	}
+
+	/*
+	 * Keep the device unready until HFI state and virtqueues are initialized.
+	 * KMS registration below depends on synchronous firmware initialization.
+	 */
+	virtio_device_ready(vdev);
+	virtqueue_kick(drv->hfi->resp_vq);
+
+	ret = dcp_hfi_send_device_init(drv->hfi);
+	if (ret) {
+		dev_err(&vdev->dev, "HFI DEVICE_INIT failed: %d\n", ret);
+		goto err_hfi_deinit;
+	}
+
+	ret = dcp_hfi_get_capabilities(drv->hfi, &drv->caps);
+	if (ret) {
+		dev_err(&vdev->dev, "HFI GET_CAPS failed: %d\n", ret);
+		goto err_hfi_deinit;
+	}
+
+	dev_dbg(&vdev->dev,
+		"DCP caps: %u displays, max %ux%u, %u planes\n",
+		drv->caps.num_displays, drv->caps.max_width, drv->caps.max_height,
+		drv->caps.max_planes);
+
+	dcp_kms = devm_kzalloc(&drv->dcp_subsystem_dev->dev, sizeof(*dcp_kms), GFP_KERNEL);
+	if (!dcp_kms) {
+		ret = -ENOMEM;
+		goto err_hfi_deinit;
+	}
+
+	dcp_kms->drv       = drv;
+	dcp_kms->pm_dev    = &drv->dcp_subsystem_dev->dev;
+	dcp_kms->hfi       = drv->hfi;
+	dcp_kms->caps      = &drv->caps;
+	dcp_kms->dpus_np   = drv->dcp_subsystem_node;
+	dcp_kms->iommu_dev = &drv->dcp_subsystem_dev->dev;
+	down_write(&drv->hfi_cb_lock);
+	drv->kms = dcp_kms;
+	up_write(&drv->hfi_cb_lock);
+
+	ret = msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
+	if (ret) {
+		dev_err(&vdev->dev, "msm_kms_init failed: %d\n", ret);
+		goto err_hfi_deinit;
+	}
+
+	priv = msm_drm_alloc_priv(&drv->dcp_subsystem_dev->dev);
+	if (!priv) {
+		ret = -ENOMEM;
+		goto err_hfi_deinit;
+	}
+
+	priv->kms      = &dcp_kms->base;
+	priv->kms_init = dcp_kms_init;
+
+	/* Component binding now sees initialized HFI, capabilities, and IOMMU state. */
+	ret = dcp_component_register(drv);
+	if (ret) {
+		dev_err_probe(&vdev->dev, ret, "component register failed\n");
+		goto err_hfi_deinit;
+	}
+
+	down_write(&drv->hfi_cb_lock);
+	drv->hfi_cb_enabled = true;
+	up_write(&drv->hfi_cb_lock);
+
+	dcp_panic_notifier_register(drv);
+
+	dev_dbg(&vdev->dev, "DCP VirtIO probe complete\n");
+	return 0;
+
+err_hfi_deinit:
+	dcp_virtio_hfi_cleanup(drv);
+	goto err_fn_dev;
+err_del_vqs:
+	virtio_reset_device(vdev);
+	dcp_virtio_del_vqs(vdev);
+	drv->vqs_allocated = false;
+err_fn_dev:
+	dcp_subsystem_dev_deinit(drv);
+	return ret;
+}
+
+static void dcp_virtio_hfi_cleanup(struct dcp_drv *drv)
+{
+	struct virtio_device *vdev = drv->vdev;
+
+	if (!drv->hfi)
+		return;
+
+	dcp_hfi_stop(drv->hfi);
+	virtio_reset_device(vdev);
+	virtio_synchronize_cbs(vdev);
+	if (drv->vqs_allocated) {
+		dcp_hfi_quiesce_queues(drv->hfi);
+		dcp_virtio_del_vqs(vdev);
+		drv->vqs_allocated = false;
+	}
+	drv->hfi->cmd_vq = NULL;
+	drv->hfi->resp_vq = NULL;
+	dcp_hfi_deinit(drv->hfi);
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int dcp_virtio_freeze(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+
+	dcp_hfi_stop(drv->hfi);
+	virtio_reset_device(vdev);
+	virtio_synchronize_cbs(vdev);
+	if (drv->vqs_allocated) {
+		dcp_hfi_quiesce_queues(drv->hfi);
+		dcp_virtio_del_vqs(vdev);
+		drv->vqs_allocated = false;
+	}
+	drv->hfi->cmd_vq = NULL;
+	drv->hfi->resp_vq = NULL;
+
+	return 0;
+}
+
+static int dcp_virtio_restore(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+	struct virtqueue *vqs[DCP_NUM_VQS];
+	int ret;
+
+	ret = dcp_virtio_find_vqs(vdev, vqs);
+	if (ret)
+		return ret;
+	drv->vqs_allocated = true;
+
+	ret = dcp_hfi_restore_queues(drv->hfi, vqs[DCP_VQ_CMD],
+				     vqs[DCP_VQ_RESP]);
+	if (ret) {
+		virtio_reset_device(vdev);
+		virtio_synchronize_cbs(vdev);
+		dcp_hfi_quiesce_queues(drv->hfi);
+		drv->vqs_allocated = false;
+		dcp_virtio_del_vqs(vdev);
+		drv->hfi->cmd_vq = NULL;
+		drv->hfi->resp_vq = NULL;
+		return ret;
+	}
+
+	virtio_device_ready(vdev);
+	virtqueue_kick(vqs[DCP_VQ_RESP]);
+
+	return 0;
+}
+#endif
+
+/* Remove DRM users before tearing down HFI and the VirtIO queues. */
+static void dcp_virtio_remove(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+
+	dev_dbg(&vdev->dev, "DCP VirtIO remove\n");
+
+	dcp_panic_notifier_unregister(drv);
+
+	/* Drain current callbacks and block HFI access before DRM teardown. */
+	down_write(&drv->hfi_cb_lock);
+	drv->hfi_cb_enabled = false;
+	up_write(&drv->hfi_cb_lock);
+
+	dcp_component_unregister(drv);
+	down_write(&drv->hfi_cb_lock);
+	drv->kms = NULL;
+	up_write(&drv->hfi_cb_lock);
+	dcp_virtio_hfi_cleanup(drv);
+
+	dcp_subsystem_dev_deinit(drv);
+}
+
+/* KMS shutdown must complete while the firmware transport is available. */
+static void dcp_virtio_shutdown(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+
+	pm_runtime_get_sync(&drv->dcp_subsystem_dev->dev);
+	msm_kms_shutdown(drv->dcp_subsystem_dev);
+	pm_runtime_put_noidle(&drv->dcp_subsystem_dev->dev);
+}
+
+static const struct virtio_device_id dcp_virtio_id_table[] = {
+	{ VIRTIO_ID_VENDOR, PCI_VENDOR_ID_QCOM },
+	{ 0 },
+};
+MODULE_DEVICE_TABLE(virtio, dcp_virtio_id_table);
+
+static const struct dev_pm_ops dcp_virtio_pm_ops = {
+	.prepare = dcp_pm_prepare,
+	.complete = dcp_pm_complete,
+};
+
+static struct virtio_driver dcp_virtio_driver = {
+	.driver = {
+		.name  = "qcom-dcp-hfi",
+		.owner = THIS_MODULE,
+		.pm    = &dcp_virtio_pm_ops,
+	},
+	.id_table           = dcp_virtio_id_table,
+	.feature_table      = dcp_virtio_features,
+	.feature_table_size = ARRAY_SIZE(dcp_virtio_features),
+	.probe              = dcp_virtio_probe,
+	.remove             = dcp_virtio_remove,
+	.shutdown           = dcp_virtio_shutdown,
+#ifdef CONFIG_PM_SLEEP
+	.freeze             = dcp_virtio_freeze,
+	.restore            = dcp_virtio_restore,
+#endif
+};
+
+int dcp_virtio_register(void)
+{
+	return register_virtio_driver(&dcp_virtio_driver);
+}
+
+void dcp_virtio_unregister(void)
+{
+	unregister_virtio_driver(&dcp_virtio_driver);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_virtio.h b/drivers/gpu/drm/msm/dcp/dcp_virtio.h
new file mode 100644
index 000000000000..c9cda98d4496
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_virtio.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DCP_VIRTIO_H__
+#define __DCP_VIRTIO_H__
+
+int dcp_virtio_register(void);
+void dcp_virtio_unregister(void);
+
+#endif /* __DCP_VIRTIO_H__ */
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index eb41b3d97bf2..94e38632ea24 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -420,6 +420,14 @@ static inline void msm_dpu_register(void) {}
 static inline void msm_dpu_unregister(void) {}
 #endif
 
+#ifdef CONFIG_DRM_MSM_DCP
+void msm_dcp_register(void);
+void msm_dcp_unregister(void);
+#else
+static inline void msm_dcp_register(void) {}
+static inline void msm_dcp_unregister(void) {}
+#endif
+
 #ifdef CONFIG_DRM_MSM_MDSS
 void msm_mdss_register(void);
 void msm_mdss_unregister(void);

-- 
2.43.0

