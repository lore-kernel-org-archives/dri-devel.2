Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C280D606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=R5S6z/j1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 253DC10FAC9;
	Tue, 22 Dec 2026 13:05:30 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74D1C10FAD1;
 Tue, 22 Dec 2026 13:05:07 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BMCeEoO2541968; Tue, 22 Dec 2026 13:05:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=W
 c0jP3xZynTk5zW2M5CjrK+nwq+gZY2ZipOIxgkpZjk=; b=R5S6z/j1rr0Spy9eY
 KJAC2qbofAWsdoGNEyhoxNMBC2jjiaqvbqBJCPj6DDUVtGLdvekyd0l1q24Eddkj
 zojrMXWd9yn57NiCcFwLKFXYvubtxQHVZq/zVlkzHcNHjFkRVOD6wqq0UOdi43o9
 +rf9GTtJXhR0wti3nUkgVbWjE4E4bgYsvXa6j66n/zYSOMz4hg6tnahkg0jxOKiK
 VsDhIYzhjs1CwLnnJ3AC5N2ph4M/Jdhh+Kr8jrfGWbhuALV99BMmmGFq4JwtO7kz
 Mk3sgwyT6ZmEveONIo7Lm+98tlC6IUQy3PxPgjpEq8Fj+kXxXgjXfcdn71ufyA2K
 QY6yw==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw129np-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 13:04:59 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:04:57 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 15:04:41 +0200
Subject: [PATCH v4 6/7] drm/imagination: Move and rename non-register
 hardware defines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-6-cc32bb84806d@imgtec.com>
References: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
In-Reply-To: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>,
 Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944687; l=17154;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=Tr/RgQ6yqhDgbxwjs+q0/hL4UHZlDa0v5D3u5Ngc8Kg=;
 b=xJA5d8wYbuft+rFmbprzw1ukRoxU2Go8bGExjwUgESwjT5yespKKka49tB5DS3YsM+G3n1tce
 aJsVodJb3cLAcptO59Utmv6xByDodWZqIbRGeTyIXHIx7LRTXkUGjg3
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX8/INGg5ktnz3
 ofVxuhiCQvO0eutn9EtLU9CPvbeLh5KRUFOBidFggKo+LbDIYx2gYVI7b2NInO05FEJ/4ok/SvW
 JhydyDKNWoED512/Ebe0RLJK1ZRpQUn4C2I1QK+Mj5VAlV+FbK1QtJZrW92OYfxQtjIW5C1COmq
 OoyzkAOc9LMVALE2RdLzf8vXCKyTpFORnKEzLd5H319bvBoLePl3IQxJkULMUuUJGf+CnN/FN0a
 JKj3VQSwnDHRvvXtijgKFzIvqBai8qgE13Qiak6EvywmQMnnvUCz02Xo+p/Qj0FCplm7ytaeBge
 UI5FNobHr3Q1oEMf284UuiamB4UC0OWusMh8LrEo02sNXHdUkJhWpbcUXSTgbP8qtRb8GQ3ZOYN
 1OGd9fxTH6joNvtInduigpOFEoWz/YFRF86OAaz8decbBSrcCzrC1tMt88GJtbV4xkU1dcGU3Rf
 IWHOyWwHJsDB8j3XaRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX9NiJQQO8ZK13
 /dAUERZK/ibUffEHymJM4YgRZP2/oV6bvwfUYbXyW+bitm5rD15bC7mIF8nP08x6501bgHjvKlV
 SdurSHwNkvYg6AZVqJ4g2DfcDfb4wYY=
X-Proofpoint-GUID: M5RXVWYtV6jno7jtY36xIDht9-_a-OoA
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b2a757b cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=y_rc-lfE7L_wmYuTvMAA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: M5RXVWYtV6jno7jtY36xIDht9-_a-OoA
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
index cd064194d2a6..17ce3ff3c445 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -27,7 +27,7 @@ pvr_riscv_wrapper_init(struct pvr_device *pvr_dev)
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

