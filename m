Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1B4606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=bis1t4kV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 986E510FAC6;
	Tue, 22 Dec 2026 13:05:23 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0FAA10FAC9;
 Tue, 22 Dec 2026 13:05:05 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BMCXicb2371617; Tue, 22 Dec 2026 13:04:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=p
 MJAYFNHsIj82BmBNhJgUX6w4kd/bSW4IeOREBKzrq8=; b=bis1t4kV/EldaQGGE
 n8iK9YKBuvOevvSuOKw3651a1ysyyP5tU/j9jp/RsW2tqUzE1yb0vHSkPtUB1Yxv
 8WsJJkpkB/TblrlSin+PynQEGeZ0+B5QaTZILC1d+utHqBGVXQUwOgaphB5aYZB6
 iJSfwefkeSkSPYYMQwne0wQETLIxkeyoEy3/xFUmZwfZ1s/65OMNtY+p15AiJT5t
 zwvZX5oDrk9TBliwof6c4cbMBXKgaNpTamPcJlvNs90h1GjtS3J8MPWSWK7N2a9V
 UEYtXDgMAZ4sIxEmqDZkQO0kRle8+VxVssq6E9LhK9JngUrSLW6jJ392WBhQ96i4
 n00fg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj1qb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 13:04:57 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:04:56 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 15:04:40 +0200
Subject: [PATCH v4 5/7] drm/imagination: Drop remaining Rogue prefixes from
 firmware defines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-5-cc32bb84806d@imgtec.com>
References: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
In-Reply-To: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944687; l=8849;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=XoaeHsSX+evq8S5AeFI6yqv+BK+bDDKy2ZRBnRPP51g=;
 b=QjwlArKXdo4/sXjD1q3BHcyUjv8EFPI7KeAV6noR7IznXa5jUOz0b9ghugKIB+YfYVHeiR7rv
 7NGfG4yGR4BAsd4jJWrfVAV5DmGZamx5Wh5rMTQgA2ZjiI5K8fhRlcf
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: bbhXnpgSOi4Xw5qFB7S0S4MMCFdeWlu4
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a757a cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=VEESnxPEEExZjjYgq2wA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX9uuwW9yleq07
 IdEVUZXWATyEyBd0rrLjfpsxk9tXbjzk1RN5Rf2eb5MIRGZmzBOg4tv8tTkO26/OFtfMJq0KDZW
 TQQIWVgkN/YDi/L+YMpuXu6cqsoCqAVk7aaMbbU1nGYaRVB7V2mPA+GZKOYbA/SqaffkrCAuILA
 MWZ3F/QmHsSn9dsrwujrws/GIXvEuPXwA0ywJ0ywrGWPnNma1Q2htCrDBTP7GHQBjDC3eo+2Khf
 6edwBL2Bff7vwSHRm+KNAJNovU8YOjx5Xq5SEIRLaKWoTTJ0v5j2V7GVmD022vioqLsYnd3efuW
 etKENmu4EMb1df2usyY90MOnLXFy/KvNACmEpbZzTj0NtRrMwlQYnxiVdkAWlC90Yxy8+QJBjqt
 pZ9Ner9/kT0f8Dsd+kzCn9P/rNZ+9c3KiFwwZUf0WQQi4ZqPwFKgo07VJIpJYaPCVLyPjKrfZmZ
 lBqMWR6tDhZGm+dSG7w==
X-Proofpoint-GUID: bbhXnpgSOi4Xw5qFB7S0S4MMCFdeWlu4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX6bkZPNY7pmZP
 BllhWwhYFrK0nI68MJQhSi4bWe8+Si0b2HVthXsJ2oAjnz2IxVbcW9h+lJiU67UVta2rb84+3sE
 V4O5xTiSug/lcU8BVLTsJNsmw7X1aWw=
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

These are all architecture independent.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_ccb.c         |  4 +--
 drivers/gpu/drm/imagination/pvr_fw.c          | 42 +++++++++++++--------------
 drivers/gpu/drm/imagination/pvr_fw.h          |  7 +++--
 drivers/gpu/drm/imagination/pvr_heap_config.h |  2 +-
 drivers/gpu/drm/imagination/pvr_vm_mips.c     |  8 ++---
 5 files changed, 33 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_ccb.c b/drivers/gpu/drm/imagination/pvr_ccb.c
index 7043b491fe54..3702d8d77901 100644
--- a/drivers/gpu/drm/imagination/pvr_ccb.c
+++ b/drivers/gpu/drm/imagination/pvr_ccb.c
@@ -540,7 +540,7 @@ void pvr_kccb_fini(struct pvr_device *pvr_dev)
 int
 pvr_kccb_init(struct pvr_device *pvr_dev)
 {
-	const u32 num_slots_log2 = ROGUE_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT;
+	const u32 num_slots_log2 = PVR_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT;
 	const u32 num_slots = 1 << num_slots_log2;
 	u32 rtn_size;
 	int err;
@@ -687,6 +687,6 @@ int
 pvr_fwccb_init(struct pvr_device *pvr_dev)
 {
 	return pvr_ccb_init(pvr_dev, &pvr_dev->fwccb,
-			    ROGUE_FWIF_FWCCB_NUMCMDS_LOG2,
+			    PVR_FWIF_FWCCB_NUMCMDS_LOG2,
 			    sizeof(struct rogue_fwif_fwccb_cmd));
 }
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index 5bed98881713..90c9a9ef4348 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -29,20 +29,20 @@
 #define FW_BOOT_TIMEOUT_USEC 5000000
 
 /* Config heap occupies top 192k of the firmware heap. */
-#define PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY SZ_64K
-#define PVR_ROGUE_FW_CONFIG_HEAP_SIZE (3 * PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY)
+#define PVR_FW_CONFIG_HEAP_GRANULARITY SZ_64K
+#define PVR_FW_CONFIG_HEAP_SIZE (3 * PVR_FW_CONFIG_HEAP_GRANULARITY)
 
 /* Main firmware allocations should come from the remainder of the heap. */
-#define PVR_ROGUE_FW_MAIN_HEAP_BASE ROGUE_FW_HEAP_BASE
+#define PVR_FW_MAIN_HEAP_BASE PVR_FW_HEAP_BASE
 
 /* Offsets from start of configuration area of FW heap. */
-#define PVR_ROGUE_FWIF_CONNECTION_CTL_OFFSET 0
-#define PVR_ROGUE_FWIF_OSINIT_OFFSET \
-	(PVR_ROGUE_FWIF_CONNECTION_CTL_OFFSET + PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY)
-#define PVR_ROGUE_FWIF_SYSINIT_OFFSET \
-	(PVR_ROGUE_FWIF_OSINIT_OFFSET + PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY)
+#define PVR_FWIF_CONNECTION_CTL_OFFSET 0
+#define PVR_FWIF_OSINIT_OFFSET \
+	(PVR_FWIF_CONNECTION_CTL_OFFSET + PVR_FW_CONFIG_HEAP_GRANULARITY)
+#define PVR_FWIF_SYSINIT_OFFSET \
+	(PVR_FWIF_OSINIT_OFFSET + PVR_FW_CONFIG_HEAP_GRANULARITY)
 
-#define PVR_ROGUE_FAULT_PAGE_SIZE SZ_4K
+#define PVR_FAULT_PAGE_SIZE SZ_4K
 
 #define PVR_SYNC_OBJ_SIZE sizeof(u32)
 
@@ -322,7 +322,7 @@ fw_fault_page_init(void *cpu_ptr, void *priv)
 {
 	u32 *fault_page = cpu_ptr;
 
-	for (int i = 0; i < PVR_ROGUE_FAULT_PAGE_SIZE / sizeof(*fault_page); i++)
+	for (int i = 0; i < PVR_FAULT_PAGE_SIZE / sizeof(*fault_page); i++)
 		fault_page[i] = 0xdeadbee0;
 }
 
@@ -375,7 +375,7 @@ fw_sysinit_init(void *cpu_ptr, void *priv)
 	       sizeof(fwif_sysinit->bvnc_km_feature_flags));
 }
 
-#define ROGUE_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB 4
+#define PVR_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB 4
 
 static void
 fw_sysdata_init(void *cpu_ptr, void *priv)
@@ -387,7 +387,7 @@ fw_sysdata_init(void *cpu_ptr, void *priv)
 
 	WARN_ON(PVR_FEATURE_VALUE(pvr_dev, slc_size_in_kilobytes, &slc_size_in_kilobytes));
 
-	if (slc_size_in_kilobytes < ROGUE_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB)
+	if (slc_size_in_kilobytes < PVR_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB)
 		config_flags |= ROGUE_FWIF_INICFG_DISABLE_DM_OVERLAP;
 
 	fwif_sysdata->config_flags = config_flags;
@@ -430,7 +430,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 
 	err = pvr_fw_object_create_offset(pvr_dev,
 					  fw_dev->fw_heap_info.config_offset +
-					  PVR_ROGUE_FWIF_CONNECTION_CTL_OFFSET,
+					  PVR_FWIF_CONNECTION_CTL_OFFSET,
 					  sizeof(struct rogue_fwif_connection_ctl),
 					  PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 					  NULL, NULL,
@@ -479,7 +479,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 		goto err_release_mmucache_sync_obj;
 	}
 
-	err = pvr_fw_object_create(pvr_dev, PVR_ROGUE_FAULT_PAGE_SIZE,
+	err = pvr_fw_object_create(pvr_dev, PVR_FAULT_PAGE_SIZE,
 				   PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 				   fw_fault_page_init, NULL, &fw_mem->fault_page_obj);
 	if (err) {
@@ -520,7 +520,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 
 	err = pvr_fw_object_create_offset(pvr_dev,
 					  fw_dev->fw_heap_info.config_offset +
-					  PVR_ROGUE_FWIF_OSINIT_OFFSET,
+					  PVR_FWIF_OSINIT_OFFSET,
 					  sizeof(struct rogue_fwif_osinit),
 					  PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 					  fw_osinit_init, pvr_dev, &fw_mem->osinit_obj);
@@ -532,7 +532,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 	fw_dev->fwif_sysinit =
 		pvr_fw_object_create_and_map_offset(pvr_dev,
 						    fw_dev->fw_heap_info.config_offset +
-						    PVR_ROGUE_FWIF_SYSINIT_OFFSET,
+						    PVR_FWIF_SYSINIT_OFFSET,
 						    sizeof(*fw_dev->fwif_sysinit),
 						    PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 						    fw_sysinit_init, pvr_dev, &fw_mem->sysinit_obj);
@@ -868,15 +868,15 @@ pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_si
 {
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
 
-	fw_dev->fw_heap_info.gpu_addr = PVR_ROGUE_FW_MAIN_HEAP_BASE;
+	fw_dev->fw_heap_info.gpu_addr = PVR_FW_MAIN_HEAP_BASE;
 	fw_dev->fw_heap_info.log2_size = log2_size;
 	fw_dev->fw_heap_info.reserved_size = reserved_size;
 	fw_dev->fw_heap_info.raw_size = 1 << fw_dev->fw_heap_info.log2_size;
 	fw_dev->fw_heap_info.offset_mask = fw_dev->fw_heap_info.raw_size - 1;
 	fw_dev->fw_heap_info.config_offset = fw_dev->fw_heap_info.raw_size -
-					     PVR_ROGUE_FW_CONFIG_HEAP_SIZE;
+					     PVR_FW_CONFIG_HEAP_SIZE;
 	fw_dev->fw_heap_info.size = fw_dev->fw_heap_info.raw_size -
-				    (PVR_ROGUE_FW_CONFIG_HEAP_SIZE + reserved_size);
+				    (PVR_FW_CONFIG_HEAP_SIZE + reserved_size);
 }
 
 /**
@@ -935,8 +935,8 @@ pvr_fw_init(struct pvr_device *pvr_dev)
 	if (err)
 		return err;
 
-	drm_mm_init(&fw_dev->fw_mm, ROGUE_FW_HEAP_BASE, fw_dev->fw_heap_info.raw_size);
-	fw_dev->fw_mm_base = ROGUE_FW_HEAP_BASE;
+	drm_mm_init(&fw_dev->fw_mm, PVR_FW_HEAP_BASE, fw_dev->fw_heap_info.raw_size);
+	fw_dev->fw_mm_base = PVR_FW_HEAP_BASE;
 	spin_lock_init(&fw_dev->fw_mm_lock);
 
 	INIT_LIST_HEAD(&fw_dev->fw_objs.list);
diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index a24c6f0886c2..6f2b1ead4c22 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.h
+++ b/drivers/gpu/drm/imagination/pvr_fw.h
@@ -19,9 +19,12 @@ struct pvr_file;
 /* Forward declaration from "pvr_vm.h". */
 struct pvr_vm_context;
 
-#define ROGUE_FWIF_FWCCB_NUMCMDS_LOG2 5
+/* Forward declaration from <linux/firmware.h> */
+struct firmware;
 
-#define ROGUE_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT 7
+#define PVR_FWIF_FWCCB_NUMCMDS_LOG2 5
+
+#define PVR_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT 7
 
 /**
  * struct pvr_fw_object - container for firmware memory allocations
diff --git a/drivers/gpu/drm/imagination/pvr_heap_config.h b/drivers/gpu/drm/imagination/pvr_heap_config.h
index 280bf1ed523b..5d9690514432 100644
--- a/drivers/gpu/drm/imagination/pvr_heap_config.h
+++ b/drivers/gpu/drm/imagination/pvr_heap_config.h
@@ -84,7 +84,7 @@
 
 /* 0xE1_C000_0000 - 0xE1_FFFF_FFFF */
 /* 903 GiB to 904 GiB, reserved 1 GiB, : FIRMWARE_HEAP */
-#define ROGUE_FW_HEAP_BASE 0xE1C0000000ull
+#define PVR_FW_HEAP_BASE 0xE1C0000000ull
 
 /* 0xE2_0000_0000 - 0xE3_FFFF_FFFF */
 /* 904 GiB to 912 GiB, size of 8 GiB : FREE */
diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/imagination/pvr_vm_mips.c
index 243caf242cdd..66b3915f204c 100644
--- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c
@@ -188,10 +188,10 @@ pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 	if (check_add_overflow(start, size - 1, &end))
 		return -EINVAL;
 
-	if (start < ROGUE_FW_HEAP_BASE ||
-	    start >= ROGUE_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
-	    end < ROGUE_FW_HEAP_BASE ||
-	    end >= ROGUE_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
+	if (start < PVR_FW_HEAP_BASE ||
+	    start >= PVR_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
+	    end < PVR_FW_HEAP_BASE ||
+	    end >= PVR_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
 	    (start & PVR_MIPSFW_PAGE_MASK_4K) ||
 	    ((end + 1) & PVR_MIPSFW_PAGE_MASK_4K))
 		return -EINVAL;

-- 
2.43.0

