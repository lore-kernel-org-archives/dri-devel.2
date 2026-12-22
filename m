Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DABE606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=HLxLI6IH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F36310E886;
	Tue, 22 Dec 2026 08:19:04 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB8C810E9D0;
 Tue, 22 Dec 2026 08:18:20 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BM7tjG81858952; Tue, 22 Dec 2026 08:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=+
 DWt99G/JXGSlJEF4NEEGKlNEqN92/6CWFWnODN6Fz4=; b=HLxLI6IH/3oshXPR5
 zq2ZJfVdXj3T3u7VGLVKam8TTX73WsksPyu+ejapU26QXrfbHYk0xiYAOo315pc/
 fidUPb1scvwhyUHmcKS28RJaxTj+h/rQSKiUK3X5lJQJjidSA0gsZNATYKLJhYTd
 X6YXxIL27Y3P08zx+lOB1JV30Ye452HrTNwBX5gC4Rv9ppD+TEmt4aMjodrHxffK
 eJ0HTAP2mJZYDdKdBv2GNIFNpN/MI9tWWbx1llQTFUFlQ7K8scG0Uv5l3WttALLJ
 ug60Q/tgHTEKNSC6Qien/LWCyK7VkrSlIbkEEontnOKTNrSJnC0SBErFMDmRY5Y7
 dKxXg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whvaa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 08:18:12 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 08:18:11 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 10:17:48 +0200
Subject: [PATCH v3 6/7] drm/imagination: Move and rename non-register
 hardware defines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-6-b62ef6c09a6d@imgtec.com>
References: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com>
In-Reply-To: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>,
 Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927483; l=17154;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=IQS9KYJHHVDr7H/JhWXabuWhLgb53rtdtue+k+sklrI=;
 b=+kg4VhqqRShHWBH8MUT/JcPqjICnJ5Xl9eJz0EkBVfQkTG36Iz6NDDIoqn+hlmHSTMccmgg7o
 c2/Egmlonk2Dg+jmymJVSsLawlHGG+o8q7xiLR0Qlz2eHkjbH9qmFhX
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: aXZT-JoLvw5lhpZNW1gdJBdX4fxHFieA
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a3245 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=y_rc-lfE7L_wmYuTvMAA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX5+X5gpv6SJRz
 ubBdQUDHxoWeqYcbcStUPZiXYyqJPnOUsVRGYANpiMFKrAICuLogpCzbqQ0KRNRtodsperzfqwe
 xPfncAhsI4il+7hC2lZZvVIkJpE1+0Q6L5zFUvGVFXWbaSnQ5ey85rn7KKXmMkleXWKH45UJHgL
 9BzC6uBMiU0KrRWmPyuj2CfjLqU9pBWGT+3GukVZytjAY0v1LHtqxqvqzllBLzMMF2NHylpl3uW
 gvnGZ+nV/RYCzjCslrTwOFGnrkC4ng5ZbCL6CvjLkIFd0/NVnFNO9WfW0I0K4+Iw01EA+JHKPBs
 HizgeHJQnWc6U4KxskzWxZBomiteCvMcgjpF651zgLogMl3mCsS9OwNyW3IUOHiWfkxTplZcTp/
 1koAi3/+j8TGMXYsufI7fYyrt8o+lnmPSMJI5BR0cNc3yJZ+Ei4CKahw2cUCdR+OYhXtrVuKZdj
 zqqnnlNBiSoc683xKkQ==
X-Proofpoint-GUID: aXZT-JoLvw5lhpZNW1gdJBdX4fxHFieA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX4UMjpiG/K53u
 iSxEvapkQFp06eL7qhVXRPcQOPLOp8HqQH1WRVEIUCE7wiTA2fMgqq9c2np4rFA4/V4EyXEDJl1
 JDLql/vBJSTNGln/vYt27IQenvZmZIw=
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

From: Matt Coster <matt.coster@imgtec.com>

While pvr_*_cr_defs.h are generated from register definitions, this is
not the case for pvr_rogue_defs.h. Many of the definitions in this file
are common between GPU architectures, so rename it down to pvr_defs.h
and give any unified defines a PVR_ prefix instead of an arch-specific
one.
Remove some unused defines.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_defs.h         | 102 ++++++++++++++++
 drivers/gpu/drm/imagination/pvr_drv.c          |   4 +-
 drivers/gpu/drm/imagination/pvr_free_list.c    |  15 ++-
 drivers/gpu/drm/imagination/pvr_fw_meta.c      |   8 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c     |   2 +-
 drivers/gpu/drm/imagination/pvr_fw_startstop.c |   4 +-
 drivers/gpu/drm/imagination/pvr_rogue_defs.h   | 161 -------------------------
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h   |   6 +-
 8 files changed, 121 insertions(+), 181 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_defs.h b/drivers/gpu/drm/imagination/pvr_defs.h
new file mode 100644
index 000000000000..999cde88276b
--- /dev/null
+++ b/drivers/gpu/drm/imagination/pvr_defs.h
@@ -0,0 +1,102 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+/* Copyright (c) 2023 Imagination Technologies Ltd. */
+
+#ifndef PVR_DEFS_H
+#define PVR_DEFS_H
+
+#include "pvr_rogue_cr_defs.h"
+
+#include <linux/bitops.h>
+#include <linux/sizes.h>
+
+#define PVR_FW_MAX_NUM_OSIDS (8U)
+#define PVR_FW_HOST_DRIVER_ID (0U)
+#define PVR_FW_GUEST_DRIVER_ID_START (1U)
+
+#define PVR_FW_THREAD_0 (0U)
+#define PVR_FW_THREAD_1 (1U)
+
+#define PVR_GET_CACHE_LINE_SIZE(x) ((((s32)(x)) > 0) ? ((x) / 8) : (0))
+
+#define PVR_MAX_HW_GEOM_FRAG_CONTEXTS 2U
+
+#define ROGUE_CR_SOFT_RESET_DUST_n_CORE_EN    \
+	(ROGUE_CR_SOFT_RESET_DUST_A_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_B_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_C_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_D_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_E_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_F_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_G_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_H_CORE_EN)
+
+/* SOFT_RESET Rascal and DUSTs bits */
+#define ROGUE_CR_SOFT_RESET_RASCALDUSTS_EN    \
+	(ROGUE_CR_SOFT_RESET_RASCAL_CORE_EN | \
+	 ROGUE_CR_SOFT_RESET_DUST_n_CORE_EN)
+
+/* SOFT_RESET steps as defined in the TRM */
+#define ROGUE_S7_SOFT_RESET_DUSTS (ROGUE_CR_SOFT_RESET_DUST_n_CORE_EN)
+
+#define ROGUE_S7_SOFT_RESET_JONES                                 \
+	(ROGUE_CR_SOFT_RESET_PM_EN | ROGUE_CR_SOFT_RESET_VDM_EN | \
+	 ROGUE_CR_SOFT_RESET_ISP_EN)
+
+#define ROGUE_S7_SOFT_RESET_JONES_ALL                             \
+	(ROGUE_S7_SOFT_RESET_JONES | ROGUE_CR_SOFT_RESET_BIF_EN | \
+	 ROGUE_CR_SOFT_RESET_SLC_EN | ROGUE_CR_SOFT_RESET_GARTEN_EN)
+
+#define ROGUE_S7_SOFT_RESET2                                                  \
+	(ROGUE_CR_SOFT_RESET2_BLACKPEARL_EN | ROGUE_CR_SOFT_RESET2_PIXEL_EN | \
+	 ROGUE_CR_SOFT_RESET2_CDM_EN | ROGUE_CR_SOFT_RESET2_VERTEX_EN)
+
+#define PVR_BIF_PM_PHYSICAL_PAGE_SIZE SZ_4K
+#define PVR_BIF_PM_PHYSICAL_PAGE_ALIGNSHIFT __ffs(PVR_BIF_PM_PHYSICAL_PAGE_SIZE)
+
+#define PVR_BIF_PM_VIRTUAL_PAGE_SIZE SZ_16K
+#define PVR_BIF_PM_VIRTUAL_PAGE_ALIGNSHIFT __ffs(PVR_BIF_PM_VIRTUAL_PAGE_SIZE)
+
+#define ROGUE_BIF_PM_FREELIST_BASE_ADDR_ALIGNSIZE (16U)
+
+/*
+ * To get the number of required Dusts, divide the number of
+ * clusters by 2 and round up
+ */
+#define PVR_REQ_NUM_DUSTS(CLUSTERS) (((CLUSTERS) + 1U) / 2U)
+
+/*
+ * To get the number of required Bernado/Phantom(s), divide
+ * the number of clusters by 4 and round up
+ */
+#define PVR_REQ_NUM_PHANTOMS(CLUSTERS) (((CLUSTERS) + 3U) / 4U)
+#define PVR_REQ_NUM_BERNADOS(CLUSTERS) (((CLUSTERS) + 3U) / 4U)
+#define PVR_REQ_NUM_BLACKPEARLS(CLUSTERS) (((CLUSTERS) + 3U) / 4U)
+
+/*
+ * FW MMU contexts
+ */
+#define PVR_MMU_CONTEXT_MAPPING_FWPRIV (0x0) /* FW code/private data */
+#define PVR_MMU_CONTEXT_MAPPING_FWIF (0x0) /* Host/FW data */
+
+#define PVR_CR_REPEAT_X(REG, N) \
+	((REG##_REPEAT_BASE) + (N) * (REG##_REPEAT_OFFSET))
+
+#define ROGUE_MAX_COMPUTE_SHARED_REGISTERS (2 * 1024)
+#define ROGUE_MAX_VERTEX_SHARED_REGISTERS 1024
+#define ROGUE_MAX_PIXEL_SHARED_REGISTERS 1024
+#define ROGUE_CSRM_LINE_SIZE_IN_DWORDS (64 * 4 * 4)
+
+#define ROGUE_CDMCTRL_USC_COMMON_SIZE_ALIGNSIZE 64
+#define ROGUE_CDMCTRL_USC_COMMON_SIZE_UPPER 256
+
+/*
+ * The maximum amount of local memory which can be allocated by a single kernel
+ * (in dwords/32-bit registers).
+ *
+ * ROGUE_CDMCTRL_USC_COMMON_SIZE_ALIGNSIZE is in bytes so we divide by four.
+ */
+#define ROGUE_MAX_PER_KERNEL_LOCAL_MEM_SIZE_REGS    \
+	((ROGUE_CDMCTRL_USC_COMMON_SIZE_ALIGNSIZE * \
+	  ROGUE_CDMCTRL_USC_COMMON_SIZE_UPPER) >> 2)
+
+#endif /* PVR_DEFS_H */
diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 2d522a8e46ad..1e298716c3b3 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -3,6 +3,7 @@
 
 #include "pvr_context.h"
 #include "pvr_debugfs.h"
+#include "pvr_defs.h"
 #include "pvr_device.h"
 #include "pvr_drv.h"
 #include "pvr_free_list.h"
@@ -12,7 +13,6 @@
 #include "pvr_job.h"
 #include "pvr_mmu.h"
 #include "pvr_power.h"
-#include "pvr_rogue_defs.h"
 #include "pvr_rogue_fwif_client.h"
 #include "pvr_rogue_fwif_shared.h"
 #include "pvr_trace.h"
@@ -281,7 +281,7 @@ rogue_get_num_phantoms(struct pvr_device *pvr_dev)
 
 	PVR_FEATURE_VALUE(pvr_dev, num_clusters, &num_clusters);
 
-	return ROGUE_REQ_NUM_PHANTOMS(num_clusters);
+	return PVR_REQ_NUM_PHANTOMS(num_clusters);
 }
 
 static inline u32
diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index 43b6829fe086..69879b813a78 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -235,13 +235,12 @@ pvr_free_list_insert_pages_locked(struct pvr_free_list *free_list,
 	/* clang-format off */
 	for_each_sgtable_dma_page(sgt, &dma_iter, 0) {
 		dma_addr_t dma_addr = sg_page_iter_dma_address(&dma_iter);
-		u64 dma_pfn = dma_addr >>
-			       ROGUE_BIF_PM_PHYSICAL_PAGE_ALIGNSHIFT;
+		u64 dma_pfn = dma_addr >> PVR_BIF_PM_PHYSICAL_PAGE_ALIGNSHIFT;
 
-		BUILD_BUG_ON(ROGUE_BIF_PM_PHYSICAL_PAGE_SIZE > PAGE_SIZE);
+		BUILD_BUG_ON(PVR_BIF_PM_PHYSICAL_PAGE_SIZE > PAGE_SIZE);
 
 		for (u32 dma_addr_offset = 0; dma_addr_offset < PAGE_SIZE;
-		     dma_addr_offset += ROGUE_BIF_PM_PHYSICAL_PAGE_SIZE) {
+		     dma_addr_offset += PVR_BIF_PM_PHYSICAL_PAGE_SIZE) {
 			WARN_ON_ONCE(dma_pfn >> 32);
 
 			page_list[offset++] = (u32)dma_pfn;
@@ -316,10 +315,10 @@ pvr_free_list_grow(struct pvr_free_list *free_list, u32 num_pages)
 	free_list_node->num_pages = num_pages;
 	free_list_node->free_list = free_list;
 
-	free_list_node->mem_obj = pvr_gem_object_create(pvr_dev,
-							num_pages <<
-							ROGUE_BIF_PM_PHYSICAL_PAGE_ALIGNSHIFT,
-							PVR_BO_FW_FLAGS_DEVICE_CACHED);
+	free_list_node->mem_obj =
+		pvr_gem_object_create(pvr_dev,
+				      num_pages << PVR_BIF_PM_PHYSICAL_PAGE_ALIGNSHIFT,
+				      PVR_BO_FW_FLAGS_DEVICE_CACHED);
 	if (IS_ERR(free_list_node->mem_obj)) {
 		err = PTR_ERR(free_list_node->mem_obj);
 		goto err_free;
diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 41f5e9ddc7f0..8f0bea285a84 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -86,7 +86,7 @@ pvr_meta_wrapper_init(struct pvr_device *pvr_dev)
 	garten_config &=
 		ROGUE_CR_MTS_GARTEN_WRAPPER_CONFIG_FENCE_PC_BASE_CLRMSK;
 	garten_config |=
-		(u64)MMU_CONTEXT_MAPPING_FWPRIV
+		(u64)PVR_MMU_CONTEXT_MAPPING_FWPRIV
 		<< ROGUE_CR_MTS_GARTEN_WRAPPER_CONFIG_FENCE_PC_BASE_SHIFT;
 
 	/* Set SLC DM=META. */
@@ -369,10 +369,10 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
 	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
 	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
-	u64 seg_out_addr_top;
+	u64 seg_out_addr_top = 0ULL;
 
-	seg_out_addr_top =
-		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
+	seg_out_addr_top |=
+		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(PVR_MMU_CONTEXT_MAPPING_FWPRIV,
 					      PVR_FW_SEGMMU_META_BIFDM_ID);
 
 	for (u32 i = 0; i < num_layout_entries; i++) {
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index ef2801276252..be17478ccd94 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -28,7 +28,7 @@ pvr_riscv_wrapper_init(struct pvr_device *pvr_dev)
 		((u64)(ROGUE_FW_HEAP_RISCV_SIZE
 		       >> ROGUE_CR_FWCORE_ADDR_REMAP_CONFIGx_SIZE_ALIGNSHIFT)
 		 << ROGUE_CR_FWCORE_ADDR_REMAP_CONFIGx_SIZE_SHIFT) |
-		((u64)MMU_CONTEXT_MAPPING_FWPRIV
+		((u64)PVR_MMU_CONTEXT_MAPPING_FWPRIV
 		 << ROGUE_CR_FWCORE_ADDR_REMAP_CONFIGx_CBASE_SHIFT);
 
 	u64 code_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.code_obj);
diff --git a/drivers/gpu/drm/imagination/pvr_fw_startstop.c b/drivers/gpu/drm/imagination/pvr_fw_startstop.c
index 40af04a64b0c..c05d63301fd5 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_startstop.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_startstop.c
@@ -47,7 +47,7 @@ rogue_bif_init(struct pvr_device *pvr_dev)
 
 	pvr_cr_write64(pvr_dev,
 		       PVR_CR_REPEAT_X(ROGUE_CR_BIF_CAT_BASE,
-				       MMU_CONTEXT_MAPPING_FWPRIV),
+				       PVR_MMU_CONTEXT_MAPPING_FWPRIV),
 		       pc_addr);
 
 	if (pvr_dev->fw_dev.processor_type == PVR_FW_PROCESSOR_TYPE_RISCV) {
@@ -58,7 +58,7 @@ rogue_bif_init(struct pvr_device *pvr_dev)
 
 		pvr_cr_write64(pvr_dev,
 			       PVR_CR_REPEAT_X(ROGUE_CR_FWCORE_MEM_CAT_BASE,
-					       MMU_CONTEXT_MAPPING_FWPRIV),
+					       PVR_MMU_CONTEXT_MAPPING_FWPRIV),
 			       pc_addr);
 	}
 }
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_defs.h b/drivers/gpu/drm/imagination/pvr_rogue_defs.h
deleted file mode 100644
index f09ab85e590a..000000000000
--- a/drivers/gpu/drm/imagination/pvr_rogue_defs.h
+++ /dev/null
@@ -1,161 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
-/* Copyright (c) 2023 Imagination Technologies Ltd. */
-
-#ifndef PVR_ROGUE_DEFS_H
-#define PVR_ROGUE_DEFS_H
-
-#include "pvr_rogue_cr_defs.h"
-
-#include <linux/bits.h>
-
-/*
- ******************************************************************************
- * ROGUE Defines
- ******************************************************************************
- */
-
-#define ROGUE_FW_MAX_NUM_OS (8U)
-#define ROGUE_FW_HOST_OS (0U)
-#define ROGUE_FW_GUEST_OSID_START (1U)
-
-#define ROGUE_FW_THREAD_0 (0U)
-#define ROGUE_FW_THREAD_1 (1U)
-
-#define GET_ROGUE_CACHE_LINE_SIZE(x) ((((s32)(x)) > 0) ? ((x) / 8) : (0))
-
-#define MAX_HW_GEOM_FRAG_CONTEXTS 2U
-
-#define ROGUE_CR_CLK_CTRL_ALL_ON \
-	(0x5555555555555555ull & ROGUE_CR_CLK_CTRL_MASKFULL)
-#define ROGUE_CR_CLK_CTRL_ALL_AUTO \
-	(0xaaaaaaaaaaaaaaaaull & ROGUE_CR_CLK_CTRL_MASKFULL)
-#define ROGUE_CR_CLK_CTRL2_ALL_ON \
-	(0x5555555555555555ull & ROGUE_CR_CLK_CTRL2_MASKFULL)
-#define ROGUE_CR_CLK_CTRL2_ALL_AUTO \
-	(0xaaaaaaaaaaaaaaaaull & ROGUE_CR_CLK_CTRL2_MASKFULL)
-
-#define ROGUE_CR_SOFT_RESET_DUST_n_CORE_EN    \
-	(ROGUE_CR_SOFT_RESET_DUST_A_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_B_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_C_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_D_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_E_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_F_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_G_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_H_CORE_EN)
-
-/* SOFT_RESET Rascal and DUSTs bits */
-#define ROGUE_CR_SOFT_RESET_RASCALDUSTS_EN    \
-	(ROGUE_CR_SOFT_RESET_RASCAL_CORE_EN | \
-	 ROGUE_CR_SOFT_RESET_DUST_n_CORE_EN)
-
-/* SOFT_RESET steps as defined in the TRM */
-#define ROGUE_S7_SOFT_RESET_DUSTS (ROGUE_CR_SOFT_RESET_DUST_n_CORE_EN)
-
-#define ROGUE_S7_SOFT_RESET_JONES                                 \
-	(ROGUE_CR_SOFT_RESET_PM_EN | ROGUE_CR_SOFT_RESET_VDM_EN | \
-	 ROGUE_CR_SOFT_RESET_ISP_EN)
-
-#define ROGUE_S7_SOFT_RESET_JONES_ALL                             \
-	(ROGUE_S7_SOFT_RESET_JONES | ROGUE_CR_SOFT_RESET_BIF_EN | \
-	 ROGUE_CR_SOFT_RESET_SLC_EN | ROGUE_CR_SOFT_RESET_GARTEN_EN)
-
-#define ROGUE_S7_SOFT_RESET2                                                  \
-	(ROGUE_CR_SOFT_RESET2_BLACKPEARL_EN | ROGUE_CR_SOFT_RESET2_PIXEL_EN | \
-	 ROGUE_CR_SOFT_RESET2_CDM_EN | ROGUE_CR_SOFT_RESET2_VERTEX_EN)
-
-#define ROGUE_BIF_PM_PHYSICAL_PAGE_ALIGNSHIFT (12U)
-#define ROGUE_BIF_PM_PHYSICAL_PAGE_SIZE \
-	BIT(ROGUE_BIF_PM_PHYSICAL_PAGE_ALIGNSHIFT)
-
-#define ROGUE_BIF_PM_VIRTUAL_PAGE_ALIGNSHIFT (14U)
-#define ROGUE_BIF_PM_VIRTUAL_PAGE_SIZE BIT(ROGUE_BIF_PM_VIRTUAL_PAGE_ALIGNSHIFT)
-
-#define ROGUE_BIF_PM_FREELIST_BASE_ADDR_ALIGNSIZE (16U)
-
-/*
- * To get the number of required Dusts, divide the number of
- * clusters by 2 and round up
- */
-#define ROGUE_REQ_NUM_DUSTS(CLUSTERS) (((CLUSTERS) + 1U) / 2U)
-
-/*
- * To get the number of required Bernado/Phantom(s), divide
- * the number of clusters by 4 and round up
- */
-#define ROGUE_REQ_NUM_PHANTOMS(CLUSTERS) (((CLUSTERS) + 3U) / 4U)
-#define ROGUE_REQ_NUM_BERNADOS(CLUSTERS) (((CLUSTERS) + 3U) / 4U)
-#define ROGUE_REQ_NUM_BLACKPEARLS(CLUSTERS) (((CLUSTERS) + 3U) / 4U)
-
-/*
- * FW MMU contexts
- */
-#define MMU_CONTEXT_MAPPING_FWPRIV (0x0) /* FW code/private data */
-#define MMU_CONTEXT_MAPPING_FWIF (0x0) /* Host/FW data */
-
-/* Utility macro for accessing instances of repeated registers */
-#define PVR_CR_REPEAT_X(REG, N) ((REG##_REPEAT_BASE) + (N) * (REG##_REPEAT_OFFSET))
-
-#define ROGUE_MAX_COMPUTE_SHARED_REGISTERS (2 * 1024)
-#define ROGUE_MAX_VERTEX_SHARED_REGISTERS 1024
-#define ROGUE_MAX_PIXEL_SHARED_REGISTERS 1024
-#define ROGUE_CSRM_LINE_SIZE_IN_DWORDS (64 * 4 * 4)
-
-#define ROGUE_CDMCTRL_USC_COMMON_SIZE_ALIGNSIZE 64
-#define ROGUE_CDMCTRL_USC_COMMON_SIZE_UPPER 256
-
-/*
- * The maximum amount of local memory which can be allocated by a single kernel
- * (in dwords/32-bit registers).
- *
- * ROGUE_CDMCTRL_USC_COMMON_SIZE_ALIGNSIZE is in bytes so we divide by four.
- */
-#define ROGUE_MAX_PER_KERNEL_LOCAL_MEM_SIZE_REGS ((ROGUE_CDMCTRL_USC_COMMON_SIZE_ALIGNSIZE * \
-						   ROGUE_CDMCTRL_USC_COMMON_SIZE_UPPER) >> 2)
-
-/*
- ******************************************************************************
- * WA HWBRNs
- ******************************************************************************
- */
-
-/* GPU CR timer tick in GPU cycles */
-#define ROGUE_CRTIME_TICK_IN_CYCLES (256U)
-
-/* for nohw multicore return max cores possible to client */
-#define ROGUE_MULTICORE_MAX_NOHW_CORES (4U)
-
-/*
- * If the size of the SLC is less than this value then the TPU bypasses the SLC.
- */
-#define ROGUE_TPU_CACHED_SLC_SIZE_THRESHOLD (128U * 1024U)
-
-/*
- * If the size of the SLC is bigger than this value then the TCU must not be
- * bypassed in the SLC.
- * In XE_MEMORY_HIERARCHY cores, the TCU is bypassed by default.
- */
-#define ROGUE_TCU_CACHED_SLC_SIZE_THRESHOLD (32U * 1024U)
-
-/*
- * Register used by the FW to track the current boot stage (not used in MIPS)
- */
-#define ROGUE_FW_BOOT_STAGE_REGISTER (ROGUE_CR_POWER_ESTIMATE_RESULT)
-
-/*
- * Virtualisation definitions
- */
-#define ROGUE_VIRTUALISATION_REG_SIZE_PER_OS \
-	(ROGUE_CR_MTS_SCHEDULE1 - ROGUE_CR_MTS_SCHEDULE)
-
-/*
- * Macro used to indicate which version of HWPerf is active
- */
-#define ROGUE_FEATURE_HWPERF_ROGUE
-
-/*
- * Maximum number of cores supported by TRP
- */
-#define ROGUE_TRP_MAX_NUM_CORES (4U)
-
-#endif /* PVR_ROGUE_DEFS_H */
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif.h b/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
index b8cb34403568..d23af28e4531 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
+++ b/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
@@ -10,8 +10,8 @@
 #include <linux/kernel.h>
 #include <linux/types.h>
 
+#include "pvr_defs.h"
 #include "pvr_fwif_common.h"
-#include "pvr_rogue_defs.h"
 #include "pvr_rogue_fwif_shared.h"
 
 /*
@@ -248,7 +248,7 @@ struct rogue_fwif_sysdata {
 	u32 last_drop_ordinal;
 	/* State flags for each Operating System mirrored from Fw coremem */
 	struct rogue_fwif_os_runtime_flags
-		os_runtime_flags_mirror[ROGUE_FW_MAX_NUM_OS];
+		os_runtime_flags_mirror[PVR_FW_MAX_NUM_OSIDS];
 
 	struct rogue_fw_fault_info fault_info[ROGUE_FWIF_FWFAULTINFO_MAX];
 	u32 fw_faults;
@@ -1695,7 +1695,7 @@ struct rogue_fwif_runtime_cfg {
 	/* The watchdog period in microseconds */
 	u32 wdg_period_us;
 	/* Array of priorities per OS */
-	u32 osid_priority[ROGUE_FW_MAX_NUM_OS];
+	u32 osid_priority[PVR_FW_MAX_NUM_OSIDS];
 	/* On-demand allocated HWPerf buffer address, to be passed to the FW */
 	u32 hwperf_buf_fw_addr;
 

-- 
2.43.0

