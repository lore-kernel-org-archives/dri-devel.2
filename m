Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F56606A6A8
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 00:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJ9txE94
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85AD010E8E6;
	Thu, 31 Dec 2026 23:59:58 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB90110E8E2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:59:46 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so5761287c88.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761586; x=1799366386; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bi9sSIuxcQk3D0Nxv8DRvKEWDoeLVjhfAZAOkTfAklU=;
 b=QJ9txE94hSQofTzWlcls51LLINfdA3BtxweaMTfYdCTznDzDaUXRXn7MMCVdm0pqy6
 sLtunEHb9M97YVFjqKibxg3Kh9/oPdkC83PO/RwRu4YJC0tsVJhhYOtJPI4zCJJKqvNx
 lAWfQt7YoSIwsuZEDGPouGX1Ae1qFawUTfm94wpwhbQfrxIJYr4GzJiov3R00xBfczub
 DVkGvvWzRdSVouCsxGRSJkkOv/ryhoEO66nRH9xbLhZ0girn9VqyHx2Jb4Qe2ZkgpkWD
 hEc9tDWg1V1x3uG5qkHEX1afOWBJu27PQcUV0RXbZ2QqyS9YN7VuFTsgRn81/Addeu/x
 thGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761586; x=1799366386;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bi9sSIuxcQk3D0Nxv8DRvKEWDoeLVjhfAZAOkTfAklU=;
 b=V9T66GpVTEFkVtiwopPM7HOuW/1lyROIRErd3pZvzQHX1VGcVtnQg63YDI9Hp+vEtS
 ZbghuWDkOC/K8ro3TF8ooGE4dS1pwnZbepz957DKEuF1ZwKVGHeQklvQj4IZfTTaHEq5
 XcvHCxJ2mmOCu4z/Vn4HR353mzuDCMxmqgMfZfmxfJFOY0YJlfoPeYCLdFnpPXFSaKKi
 ClzGid0wnCJvFAv7NtuIjYmKfAIbLypF6o1b2ek7l2hjGJSEIjD/VYAsCovdGyX1iWKJ
 2q0SAwVDQYDoPXCxTO6ZcI9eoN9ZOWXC1H9qjS48C7tUPYiXNXumrKgMamQLMyI/Hl2K
 j7LQ==
X-Gm-Message-State: AB4q+uHRPfo3ULfp/U/7x3lf+z0vLi8QuaE6uAZacPQnCTd4jhT6G2Gb
 dcqioRCF6QXiTd6RfHKomS54W9au3JGx+FtM8r7JVk1v9G/UD1pp13G9lBY7e5yS
X-Gm-Gg: AZFdTZek4Kdc/z9VW6I0EVeWWgtPYrsMpYrdoSf4/Z8ibuHGkPWoYd7c0F7E5Ohqwy6
 AYBiZhbfVARoSj5RszBVG9/8cD2o/eh1RKR0cRbLQbjfoSG1WcNvAQ6+4K92FGzXjT9nABdK1KH
 7rMCP5qYu59jvmkUM04yd4C3xHKCJfDDAiyRF4c8DYNzHZVCq6LG3pbTIyz7A89Mj5tG+MtD0fw
 nKoS0K4rAcfBIIqX1BvMn9OcvV3N+9HhWa+odS/sHTSq6k8v3IgZrSwHIhXvLEaoUJRr56VCMXs
 iD69qbIG8eUocGrj1RNNJPUxYMZnvASJh9QvPLHPSaUU0tKdYpU3N+xzaKGUtd7m3/EzIh13wkY
 kKc4ZxisiK0MzXYuCQc0kXVIEcWFnUrqwqa6f+N8NIdFFWRGNVYjFBIYBLgzPR8dKodspd85vrh
 /W1Z12J/TvprWpu3VjsmoLfboeD8G3QC3njGyDjMIgmCHtTTgI0+Hz8uSW3/M43LlUhhDhy4y3S
 8/1JLwZNepdKl3FcI9+b1fIYQfaIJ855OcTWmBKmsA2mxoYzRGJ6aeNpBU7zMJsZ/dZL2xElYc8
 7UqBU0yqPp1KysLa+Icyt01BbL3p9oYccc3nTOU+TaNZXROfKOaBB9XeBCiHrZhQLZWuBGsDtvf
 eCeag4Y/9N4g0zA==
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id
 5a478bee46e88-38b181e7623mr48325379eec.1.1798761586079; 
 Thu, 31 Dec 2026 15:59:46 -0800 (PST)
Received: from localhost.localdomain
 ([2804:1254:20a2:ce00:88cb:af9b:d45c:814b])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3c078a3dsm68974685eec.26.2026.12.31.15.59.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 15:59:45 -0800 (PST)
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Gabriel Gama <operatingsystemsdepression@gmail.com>
Subject: [PATCH 2/2] drm/gma500: Register passive Poulsbo video decoder
 resource
Date: Thu, 31 Dec 2026 20:59:23 -0300
Message-ID: <20261231235923.18841-3-operatingsystemsdepression@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
References: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register a passive auxiliary child only for the identified D1 device
and a sufficiently sized existing BAR. Keep the option default-off.
Use the auxiliary device core for allocation and release, with IDs
retired after child removal. No hardware pointer, driver, IRQ, firmware,
DMA, submission or video node is provided, so this change cannot start
the video engine or leave an in-flight DMA job during removal. An active
provider requires a separate qualified teardown contract before it
can be proposed. Existing KMS power callbacks are unchanged.

ChatGPT/Codex assisted substantially with drafting and review.

Signed-off-by: Gabriel Gama <operatingsystemsdepression@gmail.com>
---
 drivers/gpu/drm/gma500/Kconfig      | 12 +++++
 drivers/gpu/drm/gma500/Makefile     |  2 +
 drivers/gpu/drm/gma500/msvdx.h      | 22 +++++++++
 drivers/gpu/drm/gma500/msvdx_core.c | 69 +++++++++++++++++++++++++++++
 drivers/gpu/drm/gma500/psb_drv.c    |  6 +++
 drivers/gpu/drm/gma500/psb_drv.h    |  4 ++
 6 files changed, 115 insertions(+)
 create mode 100644 drivers/gpu/drm/gma500/msvdx.h
 create mode 100644 drivers/gpu/drm/gma500/msvdx_core.c

diff --git a/drivers/gpu/drm/gma500/Kconfig b/drivers/gpu/drm/gma500/Kconfig
index dc4c566..33ea1c7 100644
--- a/drivers/gpu/drm/gma500/Kconfig
+++ b/drivers/gpu/drm/gma500/Kconfig
@@ -16,3 +16,15 @@ config DRM_GMA500
 	  Say yes for an experimental 2D KMS framebuffer driver for the
 	  Intel GMA500 (Poulsbo), Intel GMA600 (Moorestown/Oak Trail) and
 	  Intel GMA3600/3650 (Cedar Trail).
+
+config DRM_GMA500_MTX
+	bool "Poulsbo hardware video decoder resource identification"
+	depends on DRM_GMA500
+	select AUXILIARY_BUS
+	default n
+	help
+	  Identify the internal video decoder aperture on supported Poulsbo
+	  devices and register a passive auxiliary device for review.
+	  No firmware, interrupt handler, DMA or video node is enabled.
+	  The graphics driver remains responsible for PCI and display resources.
+	  Say N unless developing or reviewing the video decoder infrastructure.
diff --git a/drivers/gpu/drm/gma500/Makefile b/drivers/gpu/drm/gma500/Makefile
index 58fed80..91b67c9 100644
--- a/drivers/gpu/drm/gma500/Makefile
+++ b/drivers/gpu/drm/gma500/Makefile
@@ -39,4 +39,6 @@ gma500_gfx-y += \
 gma500_gfx-$(CONFIG_ACPI) +=  opregion.o
 gma500_gfx-$(CONFIG_DRM_FBDEV_EMULATION) +=  fbdev.o
 
+gma500_gfx-$(CONFIG_DRM_GMA500_MTX) += msvdx_core.o
+
 obj-$(CONFIG_DRM_GMA500) += gma500_gfx.o
diff --git a/drivers/gpu/drm/gma500/msvdx.h b/drivers/gpu/drm/gma500/msvdx.h
new file mode 100644
index 0000000..bda2122
--- /dev/null
+++ b/drivers/gpu/drm/gma500/msvdx.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef GMA500_MSVDX_H
+#define GMA500_MSVDX_H
+
+#include <linux/kconfig.h>
+
+struct drm_device;
+
+#if IS_ENABLED(CONFIG_DRM_GMA500_MTX)
+int gma500_msvdx_init(struct drm_device *dev);
+void gma500_msvdx_fini(struct drm_device *dev);
+#else
+static inline int gma500_msvdx_init(struct drm_device *dev)
+{
+	return 0;
+}
+
+static inline void gma500_msvdx_fini(struct drm_device *dev)
+{
+}
+#endif
+#endif
diff --git a/drivers/gpu/drm/gma500/msvdx_core.c b/drivers/gpu/drm/gma500/msvdx_core.c
new file mode 100644
index 0000000..54b2b45
--- /dev/null
+++ b/drivers/gpu/drm/gma500/msvdx_core.c
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/auxiliary_bus.h>
+#include <linux/idr.h>
+#include <linux/ioport.h>
+#include <linux/pci.h>
+
+#include <drm/drm_device.h>
+
+#include "msvdx.h"
+#include "psb_drv.h"
+
+static_assert(PSB_MSVDX_OFFSET + PSB_MSVDX_SIZE <= PSB_VDC_SIZE);
+
+static DEFINE_IDA(msvdx_ids);
+
+/*
+ * Describe only the passive child. No MMIO mapping, platform data,
+ * driver, work item, IRQ or submission interface is provided here.
+ */
+int gma500_msvdx_init(struct drm_device *dev)
+{
+	struct drm_psb_private *dev_priv = to_drm_psb_private(dev);
+	struct pci_dev *pdev = to_pci_dev(dev->dev);
+	struct auxiliary_device *auxdev;
+	int id;
+
+	if (pdev->vendor != PCI_VENDOR_ID_INTEL || pdev->device != 0x8108 ||
+	    pdev->revision != 6)
+		return 0;
+
+	if (!(pci_resource_flags(pdev, PSB_MMIO_RESOURCE) & IORESOURCE_MEM) ||
+	    pci_resource_len(pdev, PSB_MMIO_RESOURCE) <
+			PSB_MSVDX_OFFSET + PSB_MSVDX_SIZE || !dev_priv->vdc_reg)
+		return -ENODEV;
+
+	id = ida_alloc(&msvdx_ids, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	auxdev = auxiliary_device_create(&pdev->dev, KBUILD_MODNAME, "mtx",
+					 NULL, id);
+	if (!auxdev) {
+		ida_free(&msvdx_ids, id);
+		return -ENODEV;
+	}
+
+	dev_priv->msvdx_auxdev = auxdev;
+	return 0;
+}
+
+void gma500_msvdx_fini(struct drm_device *dev)
+{
+	struct drm_psb_private *dev_priv = to_drm_psb_private(dev);
+	struct auxiliary_device *auxdev = dev_priv->msvdx_auxdev;
+	int id;
+
+	if (!auxdev)
+		return;
+
+	/*
+	 * This child cannot issue DMA or acquire a hardware lease. Remove
+	 * its identity before parent teardown. A future active driver must
+	 * establish a remove/shutdown contract before exposing hardware.
+	 */
+	id = auxdev->id;
+	dev_priv->msvdx_auxdev = NULL;
+	auxiliary_device_destroy(auxdev);
+	ida_free(&msvdx_ids, id);
+}
diff --git a/drivers/gpu/drm/gma500/psb_drv.c b/drivers/gpu/drm/gma500/psb_drv.c
index d17cb5b..bd628af 100644
--- a/drivers/gpu/drm/gma500/psb_drv.c
+++ b/drivers/gpu/drm/gma500/psb_drv.c
@@ -35,6 +35,7 @@
 #include "psb_drv.h"
 #include "psb_intel_reg.h"
 #include "psb_irq.h"
+#include "msvdx.h"
 #include "psb_reg.h"
 
 static const struct drm_driver driver;
@@ -476,6 +477,10 @@ static int psb_pci_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (ret)
 		return ret;
 
+	ret = gma500_msvdx_init(dev);
+	if (ret)
+		drm_warn(dev, "MSVDX resource unavailable: %d\n", ret);
+
 	drm_client_setup(dev, NULL);
 
 	return 0;
@@ -485,6 +490,7 @@ static void psb_pci_remove(struct pci_dev *pdev)
 {
 	struct drm_device *dev = pci_get_drvdata(pdev);
 
+	gma500_msvdx_fini(dev);
 	drm_dev_unregister(dev);
 }
 
diff --git a/drivers/gpu/drm/gma500/psb_drv.h b/drivers/gpu/drm/gma500/psb_drv.h
index 38429ba..ecc47ea 100644
--- a/drivers/gpu/drm/gma500/psb_drv.h
+++ b/drivers/gpu/drm/gma500/psb_drv.h
@@ -371,6 +371,7 @@ struct psb_save_area {
 };
 
 struct psb_ops;
+struct auxiliary_device;
 
 #define PSB_NUM_PIPE		3
 
@@ -378,6 +379,9 @@ struct intel_scu_ipc_dev;
 
 struct drm_psb_private {
 	struct drm_device dev;
+#if IS_ENABLED(CONFIG_DRM_GMA500_MTX)
+	struct auxiliary_device *msvdx_auxdev;
+#endif
 
 	struct pci_dev *aux_pdev; /* Currently only used by mrst */
 	struct pci_dev *lpc_pdev; /* Currently only used by mrst */
-- 
2.56.1

