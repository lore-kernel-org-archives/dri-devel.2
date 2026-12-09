Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EC8606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=TuzdspFd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8F2011204F;
	Wed,  9 Dec 2026 08:31:07 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7E19112052;
 Wed,  9 Dec 2026 08:30:58 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B96nLjU916628; Wed, 9 Dec 2026 08:30:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=N
 GqT3GEvOCghV+yfgsaRfZm40HDWAvexj+E4MJzR3dU=; b=TuzdspFd2WPIDYSM5
 btYaGsL/3f0Dsuwded/NWUWruMrYI/INbqstqz3+IxE7sCRpsqReWmiDG/EVVDt4
 BNHR9xXxjq+wl7hBpZ4oeG8hU75LW3aXYwEEZzpp3kWN4+UsK1EroSQohNg/Xjza
 VQRTdvCteOTYxWcOhutqnQ412cKh0TmOZ3hWeyWjj5Nuyr8xQV4VvMCK6g/kQBTe
 3zn7gvB23/+CsbNEgjxRsbBulTwf9WQd0sdHUxfrRGHw269CwQWe+5/Uj8f6ctqK
 gPyuQHpSSKpcyHEV6U05aA8HRwFIQ3go73RIUEkAU2JP367YsP7Oz1hyrcT87wHH
 3wRWg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff188q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 09 Dec 2026 08:30:51 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 08:30:50 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 10:30:29 +0200
Subject: [PATCH 5/5] drm/imagination: Drop remaining Rogue prefixes from
 firmware defines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-5-29dcdbe2042b@imgtec.com>
References: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
In-Reply-To: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796805043; l=8617;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=pFIBrqC2XXTc6GZ/MPn42Wp/U+AbXL+a9Qg/fmnOrcg=;
 b=WDCWDsVrGTujbyTxC5KTV48ww6GysV8LJQ7kon1aCK2oQrVgHZoVIbm3k0bUp90jQfv/SnMeS
 jYyHQH4pS6bAMFpl3Ep/qEWxTJZUWRnHRwFZAZQnfjf9c4mU9n2z4Kg
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1911bb cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=VEESnxPEEExZjjYgq2wA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX41LQEoh5XtR1
 i08xemmZZmIU9gMkeELWhDJr7in/Q9dnsc94oauVbpsk5byS4Wx0CFZJ9S+b6zwgPaGWbh6byfQ
 t3R9a2nkbDl3koL2c2jt0QL2hOSX+GmvleHiLIl8OmsHjHYHDxI119jd0AOql82lNoViKkNAKf5
 218ALa80XBaSv7vHYJzfd1M8HizslqPAaptS933bwsJu9TXxVNlWNs3DdmSO/e66e19oyFtmPcU
 pw7KsMPODjlat/r4SvW258o3EZA924Bad/zXFcCnxVSF1BXFlHp6+tXyKrwVmjvESoXOgUP5X3I
 oAuoRGOUqGfwZsdi5pJ1j4ZQsLEhxlWjLkGYPe/F9EvPvoh0x1pm0EiaXZuvvFl/HGWFGxm7oFn
 45voRl98uqAmHDZnPuGLIoyr0UVyJTU7V4tSbCiSBSdXvogMo5tkXvCuzt6j5T9pspwRf5UOH89
 XyrZtCO1EdcTKV7NRHw==
X-Proofpoint-GUID: K6QtLwE3pM3r5_Mt1ZnMxtuDirBJQv-Z
X-Proofpoint-ORIG-GUID: K6QtLwE3pM3r5_Mt1ZnMxtuDirBJQv-Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXxgRE9IJMqtBY
 nw9jYGuCRNQl5OVVzMy0PThwKUVoEbKVBWizuf66q6ON5zeLp08kIZLPeuhCkkQTKP6ENNjvAEQ
 hmpeMthmmFbG7rfjwysip/kJeIvRwrE=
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
 drivers/gpu/drm/imagination/pvr_ccb.c              |  4 +--
 drivers/gpu/drm/imagination/pvr_fw.c               | 40 +++++++++++-----------
 drivers/gpu/drm/imagination/pvr_fw.h               |  7 ++--
 .../gpu/drm/imagination/pvr_rogue_heap_config.h    |  2 +-
 drivers/gpu/drm/imagination/pvr_vm_mips.c          |  8 ++---
 5 files changed, 32 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_ccb.c b/drivers/gpu/drm/imagination/pvr_ccb.c
index e408df74853d..f94331be2e04 100644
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
index 212b96e043ca..91972d08cd19 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -30,20 +30,20 @@
 #define FW_BOOT_TIMEOUT_USEC 5000000
 
 /* Config heap occupies top 192k of the firmware heap. */
-#define PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY SZ_64K
-#define PVR_ROGUE_FW_CONFIG_HEAP_SIZE (3 * PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY)
+#define PVR_FW_CONFIG_HEAP_GRANULARITY SZ_64K
+#define PVR_FW_CONFIG_HEAP_SIZE (3 * PVR_FW_CONFIG_HEAP_GRANULARITY)
 
 /* Main firmware allocations should come from the remainder of the heap. */
-#define PVR_ROGUE_FW_MAIN_HEAP_BASE ROGUE_FW_HEAP_BASE
+#define PVR_ROGUE_FW_MAIN_HEAP_BASE PVR_FW_HEAP_BASE
 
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
 
@@ -323,7 +323,7 @@ fw_fault_page_init(void *cpu_ptr, void *priv)
 {
 	u32 *fault_page = cpu_ptr;
 
-	for (int i = 0; i < PVR_ROGUE_FAULT_PAGE_SIZE / sizeof(*fault_page); i++)
+	for (int i = 0; i < PVR_FAULT_PAGE_SIZE / sizeof(*fault_page); i++)
 		fault_page[i] = 0xdeadbee0;
 }
 
@@ -376,7 +376,7 @@ fw_sysinit_init(void *cpu_ptr, void *priv)
 	       sizeof(fwif_sysinit->bvnc_km_feature_flags));
 }
 
-#define ROGUE_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB 4
+#define PVR_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB 4
 
 static void
 fw_sysdata_init(void *cpu_ptr, void *priv)
@@ -388,7 +388,7 @@ fw_sysdata_init(void *cpu_ptr, void *priv)
 
 	WARN_ON(PVR_FEATURE_VALUE(pvr_dev, slc_size_in_kilobytes, &slc_size_in_kilobytes));
 
-	if (slc_size_in_kilobytes < ROGUE_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB)
+	if (slc_size_in_kilobytes < PVR_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB)
 		config_flags |= ROGUE_FWIF_INICFG_DISABLE_DM_OVERLAP;
 
 	fwif_sysdata->config_flags = config_flags;
@@ -431,7 +431,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 
 	err = pvr_fw_object_create_offset(pvr_dev,
 					  fw_dev->fw_heap_info.config_offset +
-					  PVR_ROGUE_FWIF_CONNECTION_CTL_OFFSET,
+					  PVR_FWIF_CONNECTION_CTL_OFFSET,
 					  sizeof(struct rogue_fwif_connection_ctl),
 					  PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 					  NULL, NULL,
@@ -480,7 +480,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 		goto err_release_mmucache_sync_obj;
 	}
 
-	err = pvr_fw_object_create(pvr_dev, PVR_ROGUE_FAULT_PAGE_SIZE,
+	err = pvr_fw_object_create(pvr_dev, PVR_FAULT_PAGE_SIZE,
 				   PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 				   fw_fault_page_init, NULL, &fw_mem->fault_page_obj);
 	if (err) {
@@ -521,7 +521,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 
 	err = pvr_fw_object_create_offset(pvr_dev,
 					  fw_dev->fw_heap_info.config_offset +
-					  PVR_ROGUE_FWIF_OSINIT_OFFSET,
+					  PVR_FWIF_OSINIT_OFFSET,
 					  sizeof(struct rogue_fwif_osinit),
 					  PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 					  fw_osinit_init, pvr_dev, &fw_mem->osinit_obj);
@@ -533,7 +533,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 	fw_dev->fwif_sysinit =
 		pvr_fw_object_create_and_map_offset(pvr_dev,
 						    fw_dev->fw_heap_info.config_offset +
-						    PVR_ROGUE_FWIF_SYSINIT_OFFSET,
+						    PVR_FWIF_SYSINIT_OFFSET,
 						    sizeof(*fw_dev->fwif_sysinit),
 						    PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 						    fw_sysinit_init, pvr_dev, &fw_mem->sysinit_obj);
@@ -875,9 +875,9 @@ pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_si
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
@@ -936,8 +936,8 @@ pvr_fw_init(struct pvr_device *pvr_dev)
 	if (err)
 		return err;
 
-	drm_mm_init(&fw_dev->fw_mm, ROGUE_FW_HEAP_BASE, fw_dev->fw_heap_info.raw_size);
-	fw_dev->fw_mm_base = ROGUE_FW_HEAP_BASE;
+	drm_mm_init(&fw_dev->fw_mm, PVR_FW_HEAP_BASE, fw_dev->fw_heap_info.raw_size);
+	fw_dev->fw_mm_base = PVR_FW_HEAP_BASE;
 	spin_lock_init(&fw_dev->fw_mm_lock);
 
 	INIT_LIST_HEAD(&fw_dev->fw_objs.list);
diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index dab8292a8479..ff683ebf12a8 100644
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
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_heap_config.h b/drivers/gpu/drm/imagination/pvr_rogue_heap_config.h
index 5c33b342dda5..498ac0628041 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_heap_config.h
+++ b/drivers/gpu/drm/imagination/pvr_rogue_heap_config.h
@@ -84,7 +84,7 @@
 
 /* 0xE1_C000_0000 - 0xE1_FFFF_FFFF */
 /* 903 GiB to 904 GiB, reserved 1 GiB, : FIRMWARE_HEAP */
-#define ROGUE_FW_HEAP_BASE 0xE1C0000000ull
+#define PVR_FW_HEAP_BASE 0xE1C0000000ull
 
 /* 0xE2_0000_0000 - 0xE3_FFFF_FFFF */
 /* 904 GiB to 912 GiB, size of 8 GiB : FREE */
diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/imagination/pvr_vm_mips.c
index 5847a1c92bea..b9356f3390ce 100644
--- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c
@@ -160,10 +160,10 @@ pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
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
 	    (start & ROGUE_MIPSFW_PAGE_MASK_4K) ||
 	    ((end + 1) & ROGUE_MIPSFW_PAGE_MASK_4K))
 		return -EINVAL;

-- 
2.43.0

