Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F41F606A339
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=YdyiaLum
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 860591128A0;
	Wed, 16 Dec 2026 13:04:29 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABA0211288F;
 Wed, 16 Dec 2026 13:04:17 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BG6KoGt2765584; Wed, 16 Dec 2026 13:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=S
 Lgad6Woj5NEyMBDCa5j1Rrh4EP/QgOXLTisV5NhlyI=; b=YdyiaLumfkt4vJmMp
 GHRjGE3QEuoe8ZuD/8Nxdowr1WhlCAqP/kQvLbpIw23ZxdM/LNTbSI1maUk+ulmD
 6VG4vGF94+/jd8QyqnRGIWJT32s3psI9e9s+Hx11rmMioPSTNuAdKE0wijyTs91n
 pb54bJYf3k3FrpJQjI9PH3I+LmH8D+JNy1zYhZrCWVblYw49+spmgG2KCJ40GWsw
 wduNTxKFM+l3JQBKTljNhpDV/GbJpnvt5dxeuoVbR4kUL8IRyfX8ur3A0NewlBjy
 4k258XtADOYG5fknvzHAowL0UPoa5cBeKxj7Wmmd9ihiRC57HSb1XxJaDLx+6mWG
 lGyJA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80bn7p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 16 Dec 2026 13:03:57 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 13:03:55 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 16 Dec 2026 15:03:22 +0200
Subject: [PATCH v7 1/4] drm/imagination: Limit access to the MIPS firmware
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261216-b4-simplify-mips-pte-defs-v7-1-b609c462ed84@imgtec.com>
References: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
In-Reply-To: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
CC: <linux-kernel@vger.kernel.org>, <imagination@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, Alexandru Dadu
 <alexandru.dadu@imgtec.com>, Brajesh Gupta <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797426233; l=21932;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=ISRKcuAyxWZZomxZ+VmI1eCzTmyyHCr7sLOWrsUHoDc=;
 b=EZOEohtCDvEokw9aXMk5WhnDPuTmCAyEWu0OlpyoqazZZw/X9JKIdyERVLMx4A7yQh9m5QY+R
 NEPxg9RGcRLAvb4Z7LQnDY+uFnz83WI0uqRXW2byAh2SuaJFjbtrbYO
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b228c3d cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=_C6vD7yIWngb3mRO16oA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: VyFHkYs7Pi53sQAwLlqOnRsTZHEj1Z0v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX1IFozES6HxCH
 mAtRI39AU0XrvidHM9H6tPJez0JJkKrVaKgs3B3v3L80jzv9rTWVZCCZjAQckwR5ShSSoLEgqnC
 krkX8yzSx+j7Y5/oeXXzO4RSdqQNhnR3Z6TtHpAdbUipRMSQSdlCdqYwBGi40pIw7Ep9C805oZm
 HNTFGQOUxJ9W8N4kmi9jANgVo2Zk50rKvtLQp8PwlOD3WvapWOPx8/vo0K3SK3s8KBVRHjpirqx
 S5ioPip7Md+dT40befkR0T8bSnF+3YnvMsf17ZB0Owily8Ry6PoHa55+dOo0X2wyDzeJDpKwD07
 NMhnkn8iNTY87x6yJcHZ033Z8kAvCIPFHQtYLZcaeqoMvUnVdyjiK5WkNqrNE/cANKOLj0K1aBu
 IqNCQg71EXVWrL8HYBuV4X9GF5q4jCo9vefF5V8Wrw2XB1PG/Q54OXTpn9k9NjqiPiVMF54zB0l
 Zem4RG1NmKqkWjVp9Ug==
X-Proofpoint-ORIG-GUID: VyFHkYs7Pi53sQAwLlqOnRsTZHEj1Z0v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX88Q+ycdqFJ2/
 ydN18NcYZNm9I7LlD5a2KiTN63IsGvyooDPxKIu2VWXF4rPqZooh4O9xOgIYOqlqjn0aE6ipeQk
 vqEzAPJLEemCoRcM30w9jr3+Bmx5Ypc=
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

From: Alessio Belle <alessio.belle@imgtec.com>

Ensure all accesses to the MIPS firmware interface are done using the
generic firmware interface, or the MIPS-specific VM interface.
To achieve this:

- Split struct pvr_fw_mips_data from the MIPS firmware interface header,
  which is essentially an interface between the "main" MIPS firmware
  logic and the MIPS VM logic, into two structures internal to the main
  and VM MIPS firmware logic.
- To restore the interface between main and VM MIPS firmware logic, add
  function to acquire the addresses of the MIPS firmware page table.
- Remove the MIPS firmware interface header.
- Rename the MIPS firmware processor headers adding an "internal"
  suffix.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
Reviewed-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw.h               |  11 +-
 drivers/gpu/drm/imagination/pvr_fw_mips.c          |  55 +++++----
 drivers/gpu/drm/imagination/pvr_fw_mips.h          |  49 --------
 drivers/gpu/drm/imagination/pvr_fw_riscv.c         |   1 -
 ...{pvr_rogue_mips.h => pvr_rogue_mips_internal.h} |   8 +-
 ...ips_check.h => pvr_rogue_mips_internal_check.h} |   6 +-
 drivers/gpu/drm/imagination/pvr_vm_mips.c          | 125 +++++++++++++++------
 drivers/gpu/drm/imagination/pvr_vm_mips.h          |   4 +
 8 files changed, 147 insertions(+), 112 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index e9a802be45b2..a24c6f0886c2 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.h
+++ b/drivers/gpu/drm/imagination/pvr_fw.h
@@ -336,10 +336,15 @@ struct pvr_fw_device {
 	/** @funcs: Function table for the FW processor used by this device. */
 	const struct pvr_fw_defs *defs;
 
-	/** @processor_data: Pointer to data specific to FW processor. */
+	/** @processor_data: Data specific to FW processor. */
 	union {
-		/** @mips_data: Pointer to MIPS-specific data. */
-		struct pvr_fw_mips_data *mips_data;
+		/** @mips_data: MIPS-specific data. */
+		struct {
+			/** @fw_data: Pointer to MIPS-FW-specific data. */
+			struct pvr_fw_mips_data *fw_data;
+			/** @vm_data: Pointer to MIPS-VM-specific data. */
+			struct pvr_vm_mips_data *vm_data;
+		} mips_data;
 	} processor_data;
 
 	/** @fw_heap_info: Firmware heap information. */
diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/imagination/pvr_fw_mips.c
index ec0dad1692c3..81ad9b6da511 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c
@@ -3,9 +3,8 @@
 
 #include "pvr_device.h"
 #include "pvr_fw.h"
-#include "pvr_fw_mips.h"
 #include "pvr_gem.h"
-#include "pvr_rogue_mips.h"
+#include "pvr_rogue_mips_internal.h"
 #include "pvr_vm_mips.h"
 
 #include <linux/err.h>
@@ -15,9 +14,31 @@
 #define ROGUE_FW_HEAP_MIPS_SHIFT 24 /* 16 MB */
 #define ROGUE_FW_HEAP_MIPS_RESERVED_SIZE SZ_1M
 
+/**
+ * struct pvr_fw_mips_data - MIPS-specific data
+ */
+struct pvr_fw_mips_data {
+	/** @boot_code_dma_addr: DMA address of MIPS boot code. */
+	dma_addr_t boot_code_dma_addr;
+
+	/** @boot_data_dma_addr: DMA address of MIPS boot data. */
+	dma_addr_t boot_data_dma_addr;
+
+	/** @exception_code_dma_addr: DMA address of MIPS exception code. */
+	dma_addr_t exception_code_dma_addr;
+};
+
 static int
 pvr_mips_init(struct pvr_device *pvr_dev)
 {
+	struct pvr_fw_mips_data *fw_data;
+
+	fw_data = devm_kzalloc(pvr_dev->base.dev, sizeof(*fw_data), GFP_KERNEL);
+	if (!fw_data)
+		return -ENOMEM;
+
+	pvr_dev->fw_dev.processor_data.mips_data.fw_data = fw_data;
+
 	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_MIPS_SHIFT, ROGUE_FW_HEAP_MIPS_RESERVED_SIZE);
 
 	return pvr_vm_mips_init(pvr_dev);
@@ -35,7 +56,7 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 		    u32 core_code_alloc_size)
 {
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-	struct pvr_fw_mips_data *mips_data = fw_dev->processor_data.mips_data;
+	struct pvr_fw_mips_data *fw_data = fw_dev->processor_data.mips_data.fw_data;
 	const struct pvr_fw_layout_entry *boot_code_entry;
 	const struct pvr_fw_layout_entry *boot_data_entry;
 	const struct pvr_fw_layout_entry *exception_code_entry;
@@ -56,12 +77,12 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 		return -EINVAL;
 
 	WARN_ON(pvr_gem_get_dma_addr(fw_dev->mem.code_obj->gem, boot_code_entry->alloc_offset,
-				     &mips_data->boot_code_dma_addr));
+				     &fw_data->boot_code_dma_addr));
 	WARN_ON(pvr_gem_get_dma_addr(fw_dev->mem.data_obj->gem, boot_data_entry->alloc_offset,
-				     &mips_data->boot_data_dma_addr));
+				     &fw_data->boot_data_dma_addr));
 	WARN_ON(pvr_gem_get_dma_addr(fw_dev->mem.code_obj->gem,
 				     exception_code_entry->alloc_offset,
-				     &mips_data->exception_code_dma_addr));
+				     &fw_data->exception_code_dma_addr));
 
 	stack_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_STACK);
 	if (!stack_entry)
@@ -76,14 +97,10 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 
 	boot_data->reg_base = pvr_dev->regs_resource->start;
 
-	for (u32 page_nr = 0; page_nr < ARRAY_SIZE(boot_data->pt_phys_addr); page_nr++) {
-		/* Firmware expects 4k pages, but host page size might be different. */
-		u32 src_page_nr = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) >> PAGE_SHIFT;
-		u32 page_offset = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) & ~PAGE_MASK;
-
-		boot_data->pt_phys_addr[page_nr] = mips_data->pt_dma_addr[src_page_nr] +
-						   page_offset;
-	}
+	err = pvr_vm_get_pt_phys_addrs(pvr_dev, boot_data->pt_phys_addr,
+				       ARRAY_SIZE(boot_data->pt_phys_addr));
+	if (err)
+		return err;
 
 	boot_data->pt_log2_page_size = ROGUE_MIPSFW_LOG2_PAGE_SIZE_4K;
 	boot_data->pt_num_pages = ROGUE_MIPSFW_MAX_NUM_PAGETABLE_PAGES;
@@ -96,7 +113,7 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 static int
 pvr_mips_wrapper_init(struct pvr_device *pvr_dev)
 {
-	struct pvr_fw_mips_data *mips_data = pvr_dev->fw_dev.processor_data.mips_data;
+	struct pvr_fw_mips_data *fw_data = pvr_dev->fw_dev.processor_data.mips_data.fw_data;
 	const u64 remap_settings = ROGUE_MIPSFW_BOOT_REMAP_LOG2_SEGMENT_SIZE;
 	u32 phys_bus_width;
 
@@ -119,7 +136,7 @@ pvr_mips_wrapper_init(struct pvr_device *pvr_dev)
 		       ROGUE_MIPSFW_BOOT_REMAP_PHYS_ADDR_IN |
 		       ROGUE_CR_MIPS_ADDR_REMAP1_CONFIG1_MODE_ENABLE_EN);
 	pvr_cr_write64(pvr_dev, ROGUE_CR_MIPS_ADDR_REMAP1_CONFIG2,
-		       (mips_data->boot_code_dma_addr &
+		       (fw_data->boot_code_dma_addr &
 			~ROGUE_CR_MIPS_ADDR_REMAP1_CONFIG2_ADDR_OUT_CLRMSK) | remap_settings);
 
 	if (PVR_HAS_QUIRK(pvr_dev, 63553)) {
@@ -132,7 +149,7 @@ pvr_mips_wrapper_init(struct pvr_device *pvr_dev)
 		pvr_cr_write64(pvr_dev, ROGUE_CR_MIPS_ADDR_REMAP5_CONFIG1,
 			       ROGUE_CR_MIPS_ADDR_REMAP5_CONFIG1_MODE_ENABLE_EN);
 		pvr_cr_write64(pvr_dev, ROGUE_CR_MIPS_ADDR_REMAP5_CONFIG2,
-			       (mips_data->boot_code_dma_addr &
+			       (fw_data->boot_code_dma_addr &
 				~ROGUE_CR_MIPS_ADDR_REMAP5_CONFIG2_ADDR_OUT_CLRMSK) |
 			       remap_settings);
 	}
@@ -141,14 +158,14 @@ pvr_mips_wrapper_init(struct pvr_device *pvr_dev)
 		       ROGUE_MIPSFW_DATA_REMAP_PHYS_ADDR_IN |
 		       ROGUE_CR_MIPS_ADDR_REMAP2_CONFIG1_MODE_ENABLE_EN);
 	pvr_cr_write64(pvr_dev, ROGUE_CR_MIPS_ADDR_REMAP2_CONFIG2,
-		       (mips_data->boot_data_dma_addr &
+		       (fw_data->boot_data_dma_addr &
 			~ROGUE_CR_MIPS_ADDR_REMAP2_CONFIG2_ADDR_OUT_CLRMSK) | remap_settings);
 
 	pvr_cr_write64(pvr_dev, ROGUE_CR_MIPS_ADDR_REMAP3_CONFIG1,
 		       ROGUE_MIPSFW_CODE_REMAP_PHYS_ADDR_IN |
 		       ROGUE_CR_MIPS_ADDR_REMAP3_CONFIG1_MODE_ENABLE_EN);
 	pvr_cr_write64(pvr_dev, ROGUE_CR_MIPS_ADDR_REMAP3_CONFIG2,
-		       (mips_data->exception_code_dma_addr &
+		       (fw_data->exception_code_dma_addr &
 			~ROGUE_CR_MIPS_ADDR_REMAP3_CONFIG2_ADDR_OUT_CLRMSK) | remap_settings);
 
 	/* Garten IDLE bit controlled by MIPS. */
diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.h b/drivers/gpu/drm/imagination/pvr_fw_mips.h
deleted file mode 100644
index a0c5c41c8aa2..000000000000
--- a/drivers/gpu/drm/imagination/pvr_fw_mips.h
+++ /dev/null
@@ -1,49 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
-/* Copyright (c) 2023 Imagination Technologies Ltd. */
-
-#ifndef PVR_FW_MIPS_H
-#define PVR_FW_MIPS_H
-
-#include "pvr_rogue_mips.h"
-
-#include <asm/page.h>
-#include <linux/math.h>
-#include <linux/types.h>
-
-/* Forward declaration from pvr_gem.h. */
-struct pvr_gem_object;
-
-#define PVR_MIPS_PT_PAGE_COUNT DIV_ROUND_UP(ROGUE_MIPSFW_MAX_NUM_PAGETABLE_PAGES * ROGUE_MIPSFW_PAGE_SIZE_4K, PAGE_SIZE)
-
-/**
- * struct pvr_fw_mips_data - MIPS-specific data
- */
-struct pvr_fw_mips_data {
-	/**
-	 * @pt_pages: Pages containing MIPS pagetable.
-	 */
-	struct page *pt_pages[PVR_MIPS_PT_PAGE_COUNT];
-
-	/** @pt: Pointer to CPU mapping of MIPS pagetable. */
-	u32 *pt;
-
-	/** @pt_dma_addr: DMA mappings of MIPS pagetable. */
-	dma_addr_t pt_dma_addr[PVR_MIPS_PT_PAGE_COUNT];
-
-	/** @boot_code_dma_addr: DMA address of MIPS boot code. */
-	dma_addr_t boot_code_dma_addr;
-
-	/** @boot_data_dma_addr: DMA address of MIPS boot data. */
-	dma_addr_t boot_data_dma_addr;
-
-	/** @exception_code_dma_addr: DMA address of MIPS exception code. */
-	dma_addr_t exception_code_dma_addr;
-
-	/** @cache_policy: Cache policy for this processor. */
-	u32 cache_policy;
-
-	/** @pfn_mask: PFN mask for MIPS pagetable. */
-	u32 pfn_mask;
-};
-
-#endif /* PVR_FW_MIPS_H */
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index ef2801276252..cd064194d2a6 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -4,7 +4,6 @@
 #include "pvr_device.h"
 #include "pvr_fw.h"
 #include "pvr_fw_info.h"
-#include "pvr_fw_mips.h"
 #include "pvr_gem.h"
 #define PVR_FW_RISCV_INTERNAL_H_EXPLICIT_INCLUDE
 #include "pvr_fw_riscv_internal.h"
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_mips.h b/drivers/gpu/drm/imagination/pvr_rogue_mips_internal.h
similarity index 98%
rename from drivers/gpu/drm/imagination/pvr_rogue_mips.h
rename to drivers/gpu/drm/imagination/pvr_rogue_mips_internal.h
index 41ed618fda3f..83cdc57812d7 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_mips.h
+++ b/drivers/gpu/drm/imagination/pvr_rogue_mips_internal.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef PVR_ROGUE_MIPS_H
-#define PVR_ROGUE_MIPS_H
+#ifndef PVR_ROGUE_MIPS_INTERNAL_H
+#define PVR_ROGUE_MIPS_INTERNAL_H
 
 #include <linux/bits.h>
 #include <linux/types.h>
@@ -330,6 +330,6 @@ struct rogue_mips_state {
 	struct rogue_mips_remap_entry remap[ROGUE_MIPSFW_NUMBER_OF_REMAP_ENTRIES];
 };
 
-#include "pvr_rogue_mips_check.h"
+#include "pvr_rogue_mips_internal_check.h"
 
-#endif /* PVR_ROGUE_MIPS_H */
+#endif /* PVR_ROGUE_MIPS_INTERNAL_H */
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_mips_check.h b/drivers/gpu/drm/imagination/pvr_rogue_mips_internal_check.h
similarity index 91%
rename from drivers/gpu/drm/imagination/pvr_rogue_mips_check.h
rename to drivers/gpu/drm/imagination/pvr_rogue_mips_internal_check.h
index aebf231ce90f..60bc83d7cdbc 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_mips_check.h
+++ b/drivers/gpu/drm/imagination/pvr_rogue_mips_internal_check.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef PVR_ROGUE_MIPS_CHECK_H
-#define PVR_ROGUE_MIPS_CHECK_H
+#ifndef PVR_ROGUE_MIPS_INTERNAL_CHECK_H
+#define PVR_ROGUE_MIPS_INTERNAL_CHECK_H
 
 #include "pvr_check.h"
 
@@ -32,4 +32,4 @@ OFFSET_CHECK(struct rogue_mips_state, tlb, 44);
 OFFSET_CHECK(struct rogue_mips_state, remap, 300);
 SIZE_CHECK(struct rogue_mips_state, 684);
 
-#endif /* PVR_ROGUE_MIPS_CHECK_H */
+#endif /* PVR_ROGUE_MIPS_INTERNAL_CHECK_H */
diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/imagination/pvr_vm_mips.c
index 5847a1c92bea..cb140582ff92 100644
--- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c
@@ -2,10 +2,11 @@
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
 #include "pvr_device.h"
-#include "pvr_fw_mips.h"
 #include "pvr_gem.h"
 #include "pvr_mmu.h"
-#include "pvr_rogue_mips.h"
+#define PVR_ROGUE_MIPS_INTERNAL_H_EXPLICIT_INCLUDE
+#include "pvr_rogue_mips_internal.h"
+#undef PVR_ROGUE_MIPS_INTERNAL_H_EXPLICIT_INCLUDE
 #include "pvr_vm.h"
 #include "pvr_vm_mips.h"
 
@@ -16,6 +17,31 @@
 #include <linux/types.h>
 #include <linux/vmalloc.h>
 
+#define PVR_MIPS_PT_PAGE_COUNT \
+	DIV_ROUND_UP(ROGUE_MIPSFW_MAX_NUM_PAGETABLE_PAGES * ROGUE_MIPSFW_PAGE_SIZE_4K, PAGE_SIZE)
+
+/**
+ * struct pvr_vm_mips_data - MIPS-VM-specific data
+ */
+struct pvr_vm_mips_data {
+	/**
+	 * @pt_pages: Pages containing MIPS pagetable.
+	 */
+	struct page *pt_pages[PVR_MIPS_PT_PAGE_COUNT];
+
+	/** @pt: Pointer to CPU mapping of MIPS pagetable. */
+	u32 *pt;
+
+	/** @pt_dma_addr: DMA mappings of MIPS pagetable. */
+	dma_addr_t pt_dma_addr[PVR_MIPS_PT_PAGE_COUNT];
+
+	/** @cache_policy: Cache policy for this processor. */
+	u32 cache_policy;
+
+	/** @pfn_mask: PFN mask for MIPS pagetable. */
+	u32 pfn_mask;
+};
+
 /**
  * pvr_vm_mips_init() - Initialise MIPS FW pagetable
  * @pvr_dev: Target PowerVR device.
@@ -31,7 +57,7 @@ pvr_vm_mips_init(struct pvr_device *pvr_dev)
 {
 	u32 pt_size = 1 << ROGUE_MIPSFW_LOG2_PAGETABLE_SIZE_4K(pvr_dev);
 	struct device *dev = from_pvr_device(pvr_dev)->dev;
-	struct pvr_fw_mips_data *mips_data;
+	struct pvr_vm_mips_data *vm_data;
 	u32 phys_bus_width;
 	int page_nr;
 	int err;
@@ -43,49 +69,49 @@ pvr_vm_mips_init(struct pvr_device *pvr_dev)
 	if (PVR_FEATURE_VALUE(pvr_dev, phys_bus_width, &phys_bus_width))
 		return -EINVAL;
 
-	mips_data = drmm_kzalloc(from_pvr_device(pvr_dev), sizeof(*mips_data), GFP_KERNEL);
-	if (!mips_data)
+	vm_data = drmm_kzalloc(from_pvr_device(pvr_dev), sizeof(*vm_data), GFP_KERNEL);
+	if (!vm_data)
 		return -ENOMEM;
 
 	for (page_nr = 0; page_nr < PVR_MIPS_PT_PAGE_COUNT; page_nr++) {
-		mips_data->pt_pages[page_nr] = alloc_page(GFP_KERNEL | __GFP_ZERO);
-		if (!mips_data->pt_pages[page_nr]) {
+		vm_data->pt_pages[page_nr] = alloc_page(GFP_KERNEL | __GFP_ZERO);
+		if (!vm_data->pt_pages[page_nr]) {
 			err = -ENOMEM;
 			goto err_free_pages;
 		}
 
-		mips_data->pt_dma_addr[page_nr] = dma_map_page(dev, mips_data->pt_pages[page_nr], 0,
-							       PAGE_SIZE, DMA_TO_DEVICE);
-		if (dma_mapping_error(dev, mips_data->pt_dma_addr[page_nr])) {
+		vm_data->pt_dma_addr[page_nr] = dma_map_page(dev, vm_data->pt_pages[page_nr], 0,
+							     PAGE_SIZE, DMA_TO_DEVICE);
+		if (dma_mapping_error(dev, vm_data->pt_dma_addr[page_nr])) {
 			err = -ENOMEM;
-			__free_page(mips_data->pt_pages[page_nr]);
+			__free_page(vm_data->pt_pages[page_nr]);
 			goto err_free_pages;
 		}
 	}
 
-	mips_data->pt = vmap(mips_data->pt_pages, pt_size >> PAGE_SHIFT, VM_MAP,
-			     pgprot_writecombine(PAGE_KERNEL));
-	if (!mips_data->pt) {
+	vm_data->pt = vmap(vm_data->pt_pages, pt_size >> PAGE_SHIFT, VM_MAP,
+			   pgprot_writecombine(PAGE_KERNEL));
+	if (!vm_data->pt) {
 		err = -ENOMEM;
 		goto err_free_pages;
 	}
 
-	mips_data->pfn_mask = (phys_bus_width > 32) ? ROGUE_MIPSFW_ENTRYLO_PFN_MASK_ABOVE_32BIT :
-						      ROGUE_MIPSFW_ENTRYLO_PFN_MASK;
+	vm_data->pfn_mask = (phys_bus_width > 32) ? ROGUE_MIPSFW_ENTRYLO_PFN_MASK_ABOVE_32BIT :
+						    ROGUE_MIPSFW_ENTRYLO_PFN_MASK;
 
-	mips_data->cache_policy = (phys_bus_width > 32) ? ROGUE_MIPSFW_CACHED_POLICY_ABOVE_32BIT :
-							  ROGUE_MIPSFW_CACHED_POLICY;
+	vm_data->cache_policy = (phys_bus_width > 32) ? ROGUE_MIPSFW_CACHED_POLICY_ABOVE_32BIT :
+							ROGUE_MIPSFW_CACHED_POLICY;
 
-	pvr_dev->fw_dev.processor_data.mips_data = mips_data;
+	pvr_dev->fw_dev.processor_data.mips_data.vm_data = vm_data;
 
 	return 0;
 
 err_free_pages:
 	while (--page_nr >= 0) {
 		dma_unmap_page(from_pvr_device(pvr_dev)->dev,
-			       mips_data->pt_dma_addr[page_nr], PAGE_SIZE, DMA_TO_DEVICE);
+			       vm_data->pt_dma_addr[page_nr], PAGE_SIZE, DMA_TO_DEVICE);
 
-		__free_page(mips_data->pt_pages[page_nr]);
+		__free_page(vm_data->pt_pages[page_nr]);
 	}
 
 	return err;
@@ -99,17 +125,17 @@ void
 pvr_vm_mips_fini(struct pvr_device *pvr_dev)
 {
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-	struct pvr_fw_mips_data *mips_data = fw_dev->processor_data.mips_data;
+	struct pvr_vm_mips_data *vm_data = fw_dev->processor_data.mips_data.vm_data;
 
-	vunmap(mips_data->pt);
+	vunmap(vm_data->pt);
 	for (int page_nr = PVR_MIPS_PT_PAGE_COUNT - 1; page_nr >= 0; page_nr--) {
 		dma_unmap_page(from_pvr_device(pvr_dev)->dev,
-			       mips_data->pt_dma_addr[page_nr], PAGE_SIZE, DMA_TO_DEVICE);
+			       vm_data->pt_dma_addr[page_nr], PAGE_SIZE, DMA_TO_DEVICE);
 
-		__free_page(mips_data->pt_pages[page_nr]);
+		__free_page(vm_data->pt_pages[page_nr]);
 	}
 
-	fw_dev->processor_data.mips_data = NULL;
+	fw_dev->processor_data.mips_data.vm_data = NULL;
 }
 
 static u32
@@ -145,7 +171,7 @@ int
 pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 {
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-	struct pvr_fw_mips_data *mips_data = fw_dev->processor_data.mips_data;
+	struct pvr_vm_mips_data *vm_data = fw_dev->processor_data.mips_data.vm_data;
 	struct pvr_gem_object *pvr_obj = fw_obj->gem;
 	const u64 start = fw_obj->fw_mm_node.start;
 	const u64 size = fw_obj->fw_mm_node.size;
@@ -174,7 +200,7 @@ pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 	if (pvr_obj->flags & PVR_BO_FW_FLAGS_DEVICE_UNCACHED)
 		cache_policy = ROGUE_MIPSFW_UNCACHED_CACHE_POLICY;
 	else
-		cache_policy = mips_data->cache_policy;
+		cache_policy = vm_data->cache_policy;
 
 	pte_flags = get_mips_pte_flags(true, true, cache_policy);
 
@@ -190,10 +216,10 @@ pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 			goto err_unmap_pages;
 
 		pte = ((dma_addr >> ROGUE_MIPSFW_LOG2_PAGE_SIZE_4K)
-		       << ROGUE_MIPSFW_ENTRYLO_PFN_SHIFT) & mips_data->pfn_mask;
+		       << ROGUE_MIPSFW_ENTRYLO_PFN_SHIFT) & vm_data->pfn_mask;
 		pte |= pte_flags;
 
-		WRITE_ONCE(mips_data->pt[pfn], pte);
+		WRITE_ONCE(vm_data->pt[pfn], pte);
 	}
 
 	pvr_mmu_flush_request_all(pvr_dev);
@@ -202,7 +228,7 @@ pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 
 err_unmap_pages:
 	while (--pfn >= start_pfn)
-		WRITE_ONCE(mips_data->pt[pfn], 0);
+		WRITE_ONCE(vm_data->pt[pfn], 0);
 
 	pvr_mmu_flush_request_all(pvr_dev);
 	WARN_ON(pvr_mmu_flush_exec(pvr_dev, true));
@@ -219,7 +245,7 @@ void
 pvr_vm_mips_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 {
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-	struct pvr_fw_mips_data *mips_data = fw_dev->processor_data.mips_data;
+	struct pvr_vm_mips_data *vm_data = fw_dev->processor_data.mips_data.vm_data;
 	const u64 start = fw_obj->fw_mm_node.start;
 	const u64 size = fw_obj->fw_mm_node.size;
 	const u64 end = start + size;
@@ -230,8 +256,41 @@ pvr_vm_mips_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 			    ROGUE_MIPSFW_LOG2_PAGE_SIZE_4K;
 
 	for (u32 pfn = start_pfn; pfn < end_pfn; pfn++)
-		WRITE_ONCE(mips_data->pt[pfn], 0);
+		WRITE_ONCE(vm_data->pt[pfn], 0);
 
 	pvr_mmu_flush_request_all(pvr_dev);
 	WARN_ON(pvr_mmu_flush_exec(pvr_dev, true));
 }
+
+/**
+ * pvr_vm_get_pt_phys_addrs() - Acquire the physical addresses of the MIPS FW page table pages
+ * @pvr_dev: Target PowerVR device.
+ * @phys_addrs: Output array for physical addresses of MIPS FW page table pages.
+ * @max_num_addrs: Maximum number of addresses that can be written to @phys_addrs.
+ *
+ * Returns:
+ *  * 0 on success, or
+ *  * -%EINVAL if @phys_addrs cannot accommodate all MIPS FW page table pages.
+ */
+int
+pvr_vm_get_pt_phys_addrs(struct pvr_device *pvr_dev, u64 *phys_addrs, u32 max_num_addrs)
+{
+	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
+	struct pvr_vm_mips_data *vm_data = fw_dev->processor_data.mips_data.vm_data;
+
+	static_assert(PVR_MIPS_PT_PAGE_COUNT * PAGE_SIZE >=
+		      ROGUE_MIPSFW_MAX_NUM_PAGETABLE_PAGES * ROGUE_MIPSFW_PAGE_SIZE_4K);
+
+	if (max_num_addrs < ROGUE_MIPSFW_MAX_NUM_PAGETABLE_PAGES)
+		return -EINVAL;
+
+	for (u32 page_nr = 0; page_nr < ROGUE_MIPSFW_MAX_NUM_PAGETABLE_PAGES; page_nr++) {
+		/* Firmware expects 4k pages, but host page size might be different. */
+		u32 src_page_nr = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) >> PAGE_SHIFT;
+		u32 page_offset = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) & ~PAGE_MASK;
+
+		phys_addrs[page_nr] = vm_data->pt_dma_addr[src_page_nr] + page_offset;
+	}
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.h b/drivers/gpu/drm/imagination/pvr_vm_mips.h
index 0fd59f68fb5b..f20850b265df 100644
--- a/drivers/gpu/drm/imagination/pvr_vm_mips.h
+++ b/drivers/gpu/drm/imagination/pvr_vm_mips.h
@@ -4,6 +4,8 @@
 #ifndef PVR_VM_MIPS_H
 #define PVR_VM_MIPS_H
 
+#include <linux/types.h>
+
 /* Forward declaration from pvr_device.h. */
 struct pvr_device;
 
@@ -18,5 +20,7 @@ int
 pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj);
 void
 pvr_vm_mips_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj);
+int
+pvr_vm_get_pt_phys_addrs(struct pvr_device *pvr_dev, u64 *phys_addrs, u32 max_num_addrs);
 
 #endif /* PVR_VM_MIPS_H */

-- 
2.43.0

