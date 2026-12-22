Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC44606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=UZABgthI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A172C10FACC;
	Tue, 22 Dec 2026 13:05:35 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32C2810FACB;
 Tue, 22 Dec 2026 13:05:08 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BMCne0Z2400214; Tue, 22 Dec 2026 13:05:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=B
 I5pPf2f61y0Pe258LwlWJi2spdekdh1mEx38DSRR7o=; b=UZABgthI1VwLNPjGD
 znPaVwiLP0BcAMO2UmKpc5CYpCexRCNLaVu0+f+MpQZx26Jxd3zqGpWes2hCv48T
 2vUVrXRfG/qTCiGsM8FiAA8FliW3WhxVjOdvjGTfjXZwLUuq5BJsnpM7KTXhWDbq
 k+nGokLHTgDsvRakC4B0THhM3CEP5I6ENT3ocpEQPFyethLrNDQ28ST6lG92Imh0
 cYZfforTBDNtq9IpkW+qB5JZQpzZ64CKIsm9wGmY1EZNEll+qecJKQ7ExgpSigAX
 Kmt6FE0CHKjHaY2ZzLa/sQoNGeFpb44W24y94yxhkpY4VayZcq6pWOkO7Gr56FrL
 V3nFA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj1qc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 13:05:01 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:04:59 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 15:04:42 +0200
Subject: [PATCH v4 7/7] drm/imagination: Rename FW processor heap size defines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-7-cc32bb84806d@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944687; l=4014;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=hZVm/MOXvKXVkaGKXDOaFbfmLxM92nh8QY5TP3PajEA=;
 b=79ByIcXHGrjmFaBxVehS9ffUk+4Vo9UDjZfkBsgE7IZ5ZdJVIZZaDm1Jj1jHLGd2C2hlXzNLD
 78zPrQfDDdDA/SYoccbm1r/MOaH1M2a/Tya/wLu9O6KImEGQP87KD59
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: j_M4P4I20Wa7obOlOzEQ7Zojw-XmbUse
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a757d cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=k72maQoMBWBFsxFvAHcA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX2NNtOadzIb/X
 THaJuFjkGKf+gAA6VcVxGsS6Moea/WJVHwO+n3T7BjQtQCIPKAKvrzQlCWHlwjVlrKhaMZXOX2P
 24sABgc7j0Eb5SVkrGO8RUtYlZcwpMW2UKuaK7mn0Dz9SleNXH52chLHYykYAQjrTNPBvdffHIL
 OpNAd/dRWeZk0XuQQuSq2GwQl0lwbZcFwkmVtnj2bWGeuDcS8sCK8eJkWuayL5JHzL+yAWpc2+m
 aioVITe8HJxg5VKF19qHdRr5Ts/Be/I8wo9ib7Y/ZLySp2ARnAUiNrYFaCP+tg+8LUZEo5mTOOD
 LgJTTcQ2Jq4jUWbP8sBM69SfD3ufJi0a4xlIzT95KPc/SNa44QglQo5S7cGGhFmuRreM/7egSOe
 4R1CjuMIX7NnGndKMPI6UVdb6I03AH3mKds0VJLgJ7ijFWDZo0vF1e13SzERtAe4+Zk2K3PIWpS
 wXxjmGTMk5IEQR8R9wg==
X-Proofpoint-GUID: j_M4P4I20Wa7obOlOzEQ7Zojw-XmbUse
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfXwCizkw9byLNb
 5P0lu3ZYNs3RoNDe/taAwMJdQ7VVB1tMF90/KflArztEd24iIgej9a+PwHry7A5M/tou3iyd5EO
 AIatMTVs8mPZ61PlhgAbBxWVRnAMCJw=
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

Update the prefix for these defines from ROGUE to PVR as these do not
depend on any specific GPU architecture.

The MIPS firmware is only present on Rogue cores, but is renamed to the
PVR prefix for consistency.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c  |  4 ++--
 drivers/gpu/drm/imagination/pvr_fw_mips.c  | 10 +++++-----
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  8 ++++----
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 8f0bea285a84..328b8f4e6ca1 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -19,7 +19,7 @@
 
 #include <drm/drm_print.h>
 
-#define ROGUE_FW_HEAP_META_SHIFT 25 /* 32 MB */
+#define PVR_FW_HEAP_META_SHIFT 25 /* 32 MB */
 
 #define POLL_TIMEOUT_USEC 1000000
 
@@ -496,7 +496,7 @@ pvr_meta_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 static int
 pvr_meta_init(struct pvr_device *pvr_dev)
 {
-	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_META_SHIFT, 0);
+	pvr_fw_heap_info_init(pvr_dev, PVR_FW_HEAP_META_SHIFT, 0);
 
 	pvr_dev->kernel_vm_ctx = pvr_vm_create_context(pvr_dev, false);
 	if (IS_ERR(pvr_dev->kernel_vm_ctx))
diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/imagination/pvr_fw_mips.c
index c884952bb92e..48cef08007aa 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c
@@ -12,9 +12,9 @@
 #include <linux/err.h>
 #include <linux/types.h>
 
-#define ROGUE_FW_HEAP_MIPS_BASE 0xC0000000
-#define ROGUE_FW_HEAP_MIPS_SHIFT 24 /* 16 MB */
-#define ROGUE_FW_HEAP_MIPS_RESERVED_SIZE SZ_1M
+#define PVR_FW_HEAP_MIPS_BASE 0xC0000000
+#define PVR_FW_HEAP_MIPS_SHIFT 24 /* 16 MB */
+#define PVR_FW_HEAP_MIPS_RESERVED_SIZE SZ_1M
 
 /**
  * struct pvr_fw_mips_data - MIPS-specific data
@@ -41,7 +41,7 @@ pvr_mips_init(struct pvr_device *pvr_dev)
 
 	pvr_dev->fw_dev.processor_data.mips_data.fw_data = fw_data;
 
-	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_MIPS_SHIFT, ROGUE_FW_HEAP_MIPS_RESERVED_SIZE);
+	pvr_fw_heap_info_init(pvr_dev, PVR_FW_HEAP_MIPS_SHIFT, PVR_FW_HEAP_MIPS_RESERVED_SIZE);
 
 	return pvr_vm_mips_init(pvr_dev);
 }
@@ -187,7 +187,7 @@ pvr_mips_get_fw_addr_with_offset(struct pvr_fw_object *fw_obj, u32 offset)
 
 	/* MIPS cacheability is determined by page table. */
 	return ((fw_obj->fw_addr_offset + offset) & pvr_dev->fw_dev.fw_heap_info.offset_mask) |
-	       ROGUE_FW_HEAP_MIPS_BASE;
+	       PVR_FW_HEAP_MIPS_BASE;
 }
 
 static bool
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index 17ce3ff3c445..9a66602b973c 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -17,14 +17,14 @@
 #include <linux/ktime.h>
 #include <linux/types.h>
 
-#define ROGUE_FW_HEAP_RISCV_SHIFT 25 /* 32 MB */
-#define ROGUE_FW_HEAP_RISCV_SIZE (1u << ROGUE_FW_HEAP_RISCV_SHIFT)
+#define PVR_FW_HEAP_RISCV_SHIFT 25 /* 32 MB */
+#define PVR_FW_HEAP_RISCV_SIZE (1u << PVR_FW_HEAP_RISCV_SHIFT)
 
 static int
 pvr_riscv_wrapper_init(struct pvr_device *pvr_dev)
 {
 	const u64 common_opts =
-		((u64)(ROGUE_FW_HEAP_RISCV_SIZE
+		((u64)(PVR_FW_HEAP_RISCV_SIZE
 		       >> ROGUE_CR_FWCORE_ADDR_REMAP_CONFIGx_SIZE_ALIGNSHIFT)
 		 << ROGUE_CR_FWCORE_ADDR_REMAP_CONFIGx_SIZE_SHIFT) |
 		((u64)PVR_MMU_CONTEXT_MAPPING_FWPRIV
@@ -108,7 +108,7 @@ pvr_riscv_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 static int
 pvr_riscv_init(struct pvr_device *pvr_dev)
 {
-	pvr_fw_heap_info_init(pvr_dev, ROGUE_FW_HEAP_RISCV_SHIFT, 0);
+	pvr_fw_heap_info_init(pvr_dev, PVR_FW_HEAP_RISCV_SHIFT, 0);
 
 	pvr_dev->kernel_vm_ctx = pvr_vm_create_context(pvr_dev, false);
 	if (IS_ERR(pvr_dev->kernel_vm_ctx))

-- 
2.43.0

