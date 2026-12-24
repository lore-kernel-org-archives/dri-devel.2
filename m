Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BD1606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vt60i3PV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7r02ho2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72C2A10F0F6;
	Thu, 24 Dec 2026 06:01:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C7F810F0F6
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:11 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5Sbr1742477
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Jv7nnEzr05Jy+UZP4G1WvAshj4jDkCPlaRAHxz4Dctw=; b=Vt60i3PVWo/dft7x
 GbcVEcCqtF2fgxi6o4F91WtShahJkTqW+hyXzukbntfZeNH+gCfst3y3NfDYXXww
 ms8JVTxUl4uLPTFfrgW2rfKfEUL47soIKTPsaD+Qh+5uCvV4cqAqYhtalPD4AbiX
 AT57fVeJhEzL64v8mA2e5Rmk+WuTzoW6G07g1VFQ8hXo1ItiZFQPtrxZXnz2a23j
 kpttY/DZ03G8juR3ayVVuNW4E0PnXZFIABkcGMIx6+tirak3MPJ1kPxEKNjObCaS
 8Z/GiQVCag12mZO9IZ4Fdhxz82+1BVv0+Zq3EO1uEfqL8uTGW9Kqq3M4nYK49yo2
 ipzCwg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjcbw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8f13f7adbaeso2405216b3a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092070; x=1798696870;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jv7nnEzr05Jy+UZP4G1WvAshj4jDkCPlaRAHxz4Dctw=;
 b=C7r02ho24+guWFKucfdw+73+3P19v99h/0mhHxWIi+QZ+j2/zYkVeNVUXzgZ+LWnJi
 AIwLYKTwTrbbn5POgWzKKrrbERmivgRG3wUxAtq+1LJWU9yKCGw1yqxlWxrIofkSJvKq
 4DBQpBL7iwI+98rGE8GyD6y8ClWcybZxDhxyATPVrulouYQPFoL27e4tzy3FOKtDonVQ
 yksKv18IObL0XNFSvmAyleVHS93XbzKrcm5FBC85Sci1m1Lqz96Ts5rOrnPHhhlkmEw7
 yPIoXoNFjEEp3IhV5P6frRm4y4KGxm7xC55KHqEHjfbw+ekSJ8j+kno1GA8BHSoBAgEm
 eK6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092070; x=1798696870;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jv7nnEzr05Jy+UZP4G1WvAshj4jDkCPlaRAHxz4Dctw=;
 b=fIv/XyQVpToriYeQPztwOcfsY65z9S+ntszvsaRgBi4VsZ+t0I2jAMIC3RFBERXnud
 i2W5SM4aS7eYZWeANQB98FV1aTxgBkD1yiYKMLAha0ZMUSLi1mCe5K0NyvQKlLD03CQG
 eTBTrXnfWll9hJJRdEQrHCSCt5E1P7M6mveeKI2Kk71DS6eEjyljRVmdY9nyP+TL6KRB
 SSl7MO58iMMRTWoVTYASVJNQbSCmfZ+ycGu3hBHTuUZqPqqI7inoXxC3+XAxitLIewUg
 e5wLzhoRliPT+hm/G2L4kOh4DipPVeGwwB48Fkbh43hZVvkAqgYsVecxPnBFz6/Mg+Rg
 DrGw==
X-Forwarded-Encrypted: i=1;
 AL+hErEA3RkKgt9uCXaqiRpFIG+54HqeyVPe4WPsuATfOTzpbmtvSTZye3K6AVy9462iuB7pbM3YiGfzVsE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHupWgwf+/HY0e5ejVOCOni6alQnrqrcupNUJGi/ry6obomz8F/
 l+J2jGvrW6B9X5wXu+RuxEZxQkeoIS40CQDc5LCLE7etUtGaoI1w1/gSohq3E+Qe/qhj5WWzuEr
 8G0w5K4VoRCcuE0NT+G+BTbxW3CibDk8bdR7p/gLeQHTiUnk1Ezol9uMh1CPYPiM1/cNA1vw=
X-Gm-Gg: AZFdTZfMaUAk2JtkqT25afEmk+ateY3G9m0UqY9jcrEzl6tkXeFyjwbHtPO1VSmeuDB
 23tIA3mYweyuiMcZ2ToighybvqglmbRB0tg1+WoYKdi0R1nmpL1FBrGyUN/gvTQ95ED/60rm2Kf
 DzVxvRwMs6Cm21iofghtlWJzfgYbaWhj/6jYbyLFfMFojWWAFrYeFyLQC2NGbdUSLir2SYRQuQx
 W6EBT+GV1PzFHUyYwoS8dddU1UqWIo6nH779mJsmiEFk7c3nWTnBeVXR/bp6HfTifMjPBPe57r+
 7kfc6C/epkYkoRQkvHfFBJtTBLSh4lwpALqQcKpMzpejQt9TsBnJRsdc0RvF8rOgQIfRdte+XZ5
 otkGXegzcZNL0A1ZoTy5yW4Id6SeYv+C3KBAcHDVo0ae9hpahdAJIzvdjtGvJBjUZic2L0eTqye
 /TqXLuA1MOwpSPBTAzu8I=
X-Received: by 2002:a05:6a00:3409:b0:8f2:4952:ad11 with SMTP id
 d2e1a72fcca58-8f274d9266amr6870439b3a.42.1798092069858; 
 Wed, 23 Dec 2026 22:01:09 -0800 (PST)
X-Received: by 2002:a05:6a00:3409:b0:8f2:4952:ad11 with SMTP id
 d2e1a72fcca58-8f274d9266amr6870403b3a.42.1798092069338; 
 Wed, 23 Dec 2026 22:01:09 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:01:09 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:21 +0530
Subject: [PATCH v4 21/25] drm/msm/dcp: Add DCP power provider
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-21-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=12047;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=JXrzoTR0attpQNI2aksGIgO4ubcLCllyZ8Vj2vsfavQ=;
 b=zPpF19wAa1EyP9H3NoGtH4GRq0Y3plofWFkhqvKsJuASyxjzbXS350oo3XotB6aHFLxF88xFJ
 SbMar9CnCgQBIQXG49xgTbNp2MNUyJnIvMZ1JEgvedx3oesTV7k9v7H
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: 5UL4_G135RbzlCGRMcMoUUDHm-FH7bjj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX0yn+q+5WaRkw
 JrSK44qRQGlT+yOrbzygtJZmFOLVSQfqM6qDgWkUTrfpqCgPJM5MiFL/rX6457TiRYoV+ryhe9C
 2ZTphURIc9eWBnMVMRh6d6p7UuJahHfuKYL/RhtYZozhFSPb39CXvOnQ3A4TPnzuB/0JX6dUKNq
 7eWHNP6cnQ1Pr11fdOdEAwlLoG74DARihjwUyQ9py7YaT/kA3SYhd7MRFmob8/jDM8ub6PAPR8a
 syUVUn2FzgwLn/0xykIEJMwRL5/RfTsHMWeSxYRfcEhgxAQx6cpacmGSOco3kUxlVayPn8m+5YX
 /iwW+N3CXlvqxWv/M8lY5nduaU7Jy9fZwUfIOt42ygO2J14t3qqKElA7E52oSWDbTjMuGswGuBw
 Qp2dbmVGoE6SPsx1xRINhlS/uKCpJ+5qwUlcn5on6a8aB9F+zeJUv4+/L6v/1P5MJK60UnJ2UDS
 Xlx7vGedYUt7x0SzU4w==
X-Proofpoint-ORIG-GUID: 5UL4_G135RbzlCGRMcMoUUDHm-FH7bjj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX4gc+dNa5cpQq
 YLK66iXbMufkBLuDAYWGo3LrSJz4UMrPdihjZca6DGA6FhEk20UXqIrLOAkY6ImZf8oD1th7Z7x
 J+NVk+exrHNybRlG6cGNRfF5RggSCCY=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cb526 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Q2OJCK97k_zmqEAZYrsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

Add the platform driver for DCP IPCC power notifications, generic
power-domain setup, and suspend coordination. Build it under
DRM_MSM_DCP with the required mailbox support; the VirtIO function
driver and provider registration follow in the next patch.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Kconfig         |   2 +-
 drivers/gpu/drm/msm/Makefile        |   1 +
 drivers/gpu/drm/msm/dcp/dcp_power.c | 358 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_power.h |  17 ++
 4 files changed, 377 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
index 4d678a8074fc..8a320d0a30e2 100644
--- a/drivers/gpu/drm/msm/Kconfig
+++ b/drivers/gpu/drm/msm/Kconfig
@@ -117,7 +117,7 @@ config DRM_MSM_DPU
 config DRM_MSM_DCP
 	bool "Enable DCP firmware-delegated display support in MSM DRM driver"
 	depends on DRM_MSM
-	depends on VIRTIO_MMIO=y && QCOM_IPCC=y
+	depends on VIRTIO_MMIO=y && QCOM_IPCC=y && MAILBOX
 	select DRM_MSM_KMS
 	select DRM_BRIDGE_CONNECTOR
 	select DRM_MIPI_DSI
diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index ddda5f665462..b6b6368ea227 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -85,6 +85,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_power.o \
 	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.c b/drivers/gpu/drm/msm/dcp/dcp_power.c
new file mode 100644
index 000000000000..55b27256029d
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.c
@@ -0,0 +1,358 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Qualcomm DCP power and IPCC notification support.
+ */
+
+#include <linux/completion.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/jiffies.h>
+#include <linux/mailbox_client.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/pm_domain.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/virtio.h>
+#include <linux/virtio_ring.h>
+
+#include "dcp_power.h"
+
+#define DCP_POWER_NOTIFY_TIMEOUT_MS	10000
+
+struct dcp_power {
+	struct device *dev;
+	struct platform_device *virtio_pdev;
+	struct generic_pm_domain genpd;
+	struct mbox_client client;
+	struct mbox_chan *power_chan;
+	struct completion power_notify_done;
+	/* Serializes power notifications and their completion waits. */
+	struct mutex power_notify_lock;
+	/* Protects shutdown and response-queue state shared with IRQ callbacks. */
+	spinlock_t irq_lock;
+	struct virtqueue *resp_vq;
+	int power_notify_irq;
+	bool irq_wake_enabled;
+	bool system_suspended;
+	bool shutting_down;
+};
+
+static void dcp_power_mbox_release(void *data)
+{
+	mbox_free_channel(data);
+}
+
+static void dcp_power_handle_rx(struct dcp_power *power)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (!power->shutting_down) {
+		complete(&power->power_notify_done);
+		if (power->resp_vq)
+			vring_interrupt(0, power->resp_vq);
+	}
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+}
+
+static void dcp_power_rx_callback(struct mbox_client *client, void *data)
+{
+	struct dcp_power *power = container_of(client, struct dcp_power, client);
+
+	dcp_power_handle_rx(power);
+}
+
+static irqreturn_t dcp_power_irq(int irq, void *data)
+{
+	struct dcp_power *power = data;
+
+	dcp_power_handle_rx(power);
+
+	return IRQ_HANDLED;
+}
+
+static int dcp_power_send_notify(struct dcp_power *power)
+{
+	unsigned long timeout;
+	int ret;
+
+	mutex_lock(&power->power_notify_lock);
+	reinit_completion(&power->power_notify_done);
+
+	ret = mbox_send_message(power->power_chan, NULL);
+	if (ret < 0) {
+		dev_err(power->dev, "IPCC power notification failed: %d\n", ret);
+		goto out_unlock;
+	}
+
+	mbox_client_txdone(power->power_chan, ret);
+	timeout = wait_for_completion_timeout(&power->power_notify_done,
+					      msecs_to_jiffies(DCP_POWER_NOTIFY_TIMEOUT_MS));
+	if (!timeout) {
+		dev_err(power->dev, "IPCC power notification timed out\n");
+		ret = -ETIMEDOUT;
+	} else {
+		ret = 0;
+	}
+
+out_unlock:
+	mutex_unlock(&power->power_notify_lock);
+	return ret;
+}
+
+static int dcp_power_domain_on(struct generic_pm_domain *genpd)
+{
+	struct dcp_power *power = container_of(genpd, struct dcp_power, genpd);
+
+	/* System resume notifies from the parent after device IRQs are restored. */
+	if (power->system_suspended)
+		return 0;
+
+	return dcp_power_send_notify(power);
+}
+
+static struct dcp_power *dcp_power_get_from_vdev(struct device *dev)
+{
+	struct device *power_dev;
+	struct dcp_power *power;
+
+	if (!dev->parent || !dev->parent->parent)
+		return ERR_PTR(-ENODEV);
+
+	power_dev = dev->parent->parent;
+	power = dev_get_drvdata(power_dev);
+	if (!power)
+		return ERR_PTR(-EPROBE_DEFER);
+
+	return power;
+}
+
+int dcp_power_notify(struct device *dev)
+{
+	struct dcp_power *power = dcp_power_get_from_vdev(dev);
+
+	if (IS_ERR(power))
+		return PTR_ERR(power);
+
+	return dcp_power_send_notify(power);
+}
+
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq)
+{
+	struct dcp_power *power = dcp_power_get_from_vdev(dev);
+	unsigned long flags;
+
+	if (IS_ERR(power))
+		return PTR_ERR(power);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (power->shutting_down) {
+		spin_unlock_irqrestore(&power->irq_lock, flags);
+		return -ESHUTDOWN;
+	}
+	power->resp_vq = vq;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	return 0;
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int dcp_power_suspend(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = enable_irq_wake(power->power_notify_irq);
+	if (ret)
+		return ret;
+	power->irq_wake_enabled = true;
+
+	ret = dcp_power_send_notify(power);
+	if (ret) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	power->system_suspended = !ret;
+	return ret;
+}
+
+static int dcp_power_resume(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = dcp_power_send_notify(power);
+	power->system_suspended = false;
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	return ret;
+}
+#endif
+
+static const struct dev_pm_ops dcp_power_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(dcp_power_suspend, dcp_power_resume)
+};
+
+static int dcp_power_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *virtio_np;
+	struct dcp_power *power;
+	int ret;
+
+	power = devm_kzalloc(dev, sizeof(*power), GFP_KERNEL);
+	if (!power)
+		return -ENOMEM;
+
+	power->dev = dev;
+	init_completion(&power->power_notify_done);
+	mutex_init(&power->power_notify_lock);
+	spin_lock_init(&power->irq_lock);
+
+	power->client.dev = dev;
+	power->client.tx_block = false;
+	power->client.tx_tout = 0;
+	power->client.knows_txdone = true;
+	power->client.rx_callback = dcp_power_rx_callback;
+
+	power->power_chan =
+		mbox_request_channel_byname(&power->client,
+					    "dcp-power-tx");
+	if (IS_ERR(power->power_chan))
+		return dev_err_probe(dev, PTR_ERR(power->power_chan),
+				     "failed to get DCP power mailbox\n");
+
+	ret = devm_add_action_or_reset(dev, dcp_power_mbox_release,
+				       power->power_chan);
+	if (ret)
+		return ret;
+
+	power->power_notify_irq = platform_get_irq_byname(pdev, "dcp-power-rx");
+	if (power->power_notify_irq < 0)
+		return dev_err_probe(dev, power->power_notify_irq,
+				     "failed to get DCP power notification IRQ\n");
+
+	ret = devm_request_irq(dev, power->power_notify_irq, dcp_power_irq, 0,
+			       dev_name(dev), power);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to request DCP power notification IRQ\n");
+
+	power->genpd.name = dev_name(dev);
+	power->genpd.power_on = dcp_power_domain_on;
+	ret = pm_genpd_init(&power->genpd, NULL, true);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize DCP power domain\n");
+
+	ret = of_genpd_add_provider_simple(dev->of_node, &power->genpd);
+	if (ret)
+		goto err_genpd_remove;
+
+	platform_set_drvdata(pdev, power);
+
+	/*
+	 * Do not let virtio-mmio enumerate its registers until the power-domain
+	 * provider is available. Attaching the child to this genpd performs the
+	 * initial IPCC handshake before the virtio-mmio probe runs.
+	 */
+	if (of_get_available_child_count(dev->of_node) != 1) {
+		dev_err(dev, "expected exactly one VirtIO-MMIO child\n");
+		ret = -EINVAL;
+		goto err_del_provider;
+	}
+
+	virtio_np = of_get_next_available_child(dev->of_node, NULL);
+	if (!virtio_np) {
+		ret = -ENODEV;
+		goto err_del_provider;
+	}
+
+	if (!of_device_is_compatible(virtio_np, "virtio,mmio")) {
+		dev_err(dev, "DCP child must be compatible with virtio,mmio\n");
+		ret = -EINVAL;
+		goto err_put_node;
+	}
+
+	power->virtio_pdev = of_platform_device_create(virtio_np, NULL, dev);
+	of_node_put(virtio_np);
+	if (!power->virtio_pdev) {
+		dev_err(dev, "failed to create VirtIO-MMIO child device\n");
+		ret = -ENODEV;
+		goto err_del_provider;
+	}
+
+	return 0;
+
+err_put_node:
+	of_node_put(virtio_np);
+err_del_provider:
+	platform_set_drvdata(pdev, NULL);
+	of_genpd_del_provider(dev->of_node);
+err_genpd_remove:
+	pm_genpd_remove(&power->genpd);
+	return ret;
+}
+
+static void dcp_power_remove(struct platform_device *pdev)
+{
+	struct dcp_power *power = platform_get_drvdata(pdev);
+	unsigned long flags;
+	int ret;
+
+	/* Unbind VirtIO and its function driver while IPCC is still available. */
+	if (power->virtio_pdev)
+		of_platform_device_destroy(&power->virtio_pdev->dev, NULL);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	power->shutting_down = true;
+	power->resp_vq = NULL;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	of_genpd_del_provider(pdev->dev.of_node);
+	ret = pm_genpd_remove(&power->genpd);
+	if (ret)
+		dev_err(&pdev->dev, "failed to remove DCP power domain: %d\n", ret);
+}
+
+static const struct of_device_id dcp_power_of_match[] = {
+	{ .compatible = "qcom,dcp-power" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, dcp_power_of_match);
+
+static struct platform_driver dcp_power_driver = {
+	.probe = dcp_power_probe,
+	.remove = dcp_power_remove,
+	.driver = {
+		.name = "qcom-dcp-power",
+		.of_match_table = dcp_power_of_match,
+		.pm = pm_sleep_ptr(&dcp_power_pm_ops),
+	},
+};
+
+int dcp_power_register(void)
+{
+	return platform_driver_register(&dcp_power_driver);
+}
+
+void dcp_power_unregister(void)
+{
+	platform_driver_unregister(&dcp_power_driver);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.h b/drivers/gpu/drm/msm/dcp/dcp_power.h
new file mode 100644
index 000000000000..9fd8575f3dfe
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DCP_POWER_H__
+#define __DCP_POWER_H__
+
+struct device;
+struct virtqueue;
+
+int dcp_power_register(void);
+void dcp_power_unregister(void);
+int dcp_power_notify(struct device *dev);
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq);
+
+#endif /* __DCP_POWER_H__ */

-- 
2.43.0

