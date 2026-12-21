Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09251606A6B1
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=cTP9xLXQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2234A10F65F;
	Mon, 21 Dec 2026 13:58:29 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63AA210F661;
 Mon, 21 Dec 2026 13:58:21 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BLCxros3974869; Mon, 21 Dec 2026 13:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=W
 T2mnn9ju78OU9YOplAh0OUQC0ikF/bpiNTjkQaQ78M=; b=cTP9xLXQQRy1hEW/e
 VBLf0FLf4Vraz2ztYRDQVwc/PtuuyBtqYbM8nCsCY38lToBDLevenDtR/+7+AQgq
 IyE3zFX2PKWahLn74Y4dLaw9RVx87vKOcBl0tTGmAzxc8ShJfc5zdFNw9wjs7CYc
 J2xiORTTU2oqBiNC6WujQaZUGy5wUudFk5BhnPiTY1HC5KjTuPP34XV6hwyHhyLT
 gwh6HSvCdUQWmUEB5pH+LNxSKqiMAdZwgkOGhyo/09I1TYy7jDoj1232K0bDoxGg
 1lF9Ei9nbViKCWoHAE/5u41EwQ1JYzN7qCdfp9Lx1uXI42Ei8surKCIxSJ5arrhX
 upIAA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whbpt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Mon, 21 Dec 2026 13:58:09 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 13:58:07 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 21 Dec 2026 15:57:49 +0200
Subject: [PATCH v9 3/6] drm/imagination: Save metadata from firmware
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261221-b4-commonize-fw-segment-loading-v9-3-814d2f42b8a7@imgtec.com>
References: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
In-Reply-To: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <linux-hardening@vger.kernel.org>, Alexandru Dadu
 <alexandru.dadu@imgtec.com>, Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797861481; l=36186;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=LjYnDpiSd87NkhT4SvRmRlaNnB0nx0uRYrYMcBhgTNA=;
 b=kplCIgCDmnFb9riVl5VcfVoMFMSN9VwIEbwtncde8Zj+Yq4IGJ9QfuUusOKlMFtcND3/5mva5
 eJI70XbLoZLAelC1MV/OFJDWhwQMLptX/VhM5YCoG2WIEOoeMl88LSw
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: tYLIu4BdgdFhSGbd1NHAXPDbLTY0uTTW
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b293071 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=lq00ibsSrNVZE3nmIhkA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX0ZJ+7W/91Mhd
 NUZQzesI+rBtoe18B4RQGW/ti40Y0YtpbMCNsjb9UvciJJjb7tvNJ78RYIuKub466zTQChMEQMA
 e7bO3u3n79dbPR9sOWegeVuAKOKkPJXeG56tqFkQeAGOJbpXUQw7ULC41BII5C0CF629EqP4Zus
 K0hV/Z2BdOXduSWGrFId5QPF4Gj0igHlGzlhq85FaEm/AQLs6qWJoRUW8Rbn1llBK35LIGTEPuD
 hAl7Pl3KpJA3tm2Gh+2R0BjOw8RKMm5xB2G3OR0BoLFvJaprZwrAm8FRQldTAGMpK8cGd+0cZed
 Dn/UMOflKX6mk3Lw3Fj8DjSTx95drNP/cT5eh39AnPV+sfVcpsZS03XJ03oFmhV+jN4y/FaSVXo
 Wlc772HTFTQLLdvjIfO6KsDs0geZZ/Qj13Rrt6/ReYiZcxG9N3b8z2odlXauR6Zd/GMxNDzNiPN
 9h4Bz8H5EY2W85UejQQ==
X-Proofpoint-GUID: tYLIu4BdgdFhSGbd1NHAXPDbLTY0uTTW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4lmT7hhZ9uLT
 gPVE3osJoKkrRaMaIxlYS+6P3TTCKMgT6OA8jjS5sOHTi3iMihpT2yMCXg7kUTu4e1p1jlVyd6P
 RqHkLq+QMQVq5APyTAolU52hL16Y6I0=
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

We only need a small amount of metadata from firmware files to stick
around (besides the actual loaded code and data segments). To prepare
for supporting multiple versions of the binary metadata format used in
the firmware headers, extract this information and store it in a
kernel-internal fashion.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/Makefile       |   1 +
 drivers/gpu/drm/imagination/pvr_device.c   |   5 +-
 drivers/gpu/drm/imagination/pvr_device.h   |  15 --
 drivers/gpu/drm/imagination/pvr_fw.c       | 228 +++----------------
 drivers/gpu/drm/imagination/pvr_fw.h       |  94 +++++++-
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 348 +++++++++++++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_meta.c  |  19 +-
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  26 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   1 -
 9 files changed, 489 insertions(+), 248 deletions(-)

diff --git a/drivers/gpu/drm/imagination/Makefile b/drivers/gpu/drm/imagination/Makefile
index a5c5e386f16a..9ff9694b2235 100644
--- a/drivers/gpu/drm/imagination/Makefile
+++ b/drivers/gpu/drm/imagination/Makefile
@@ -11,6 +11,7 @@ powervr-y := \
 	pvr_dump.o \
 	pvr_free_list.o \
 	pvr_fw.o \
+	pvr_fw_info.o \
 	pvr_fw_meta.o \
 	pvr_fw_mips.o \
 	pvr_fw_riscv.o \
diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 992509d95d28..0c4832d2cce1 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -693,7 +693,7 @@ pvr_device_info_validate(struct pvr_device *pvr_dev)
  *  * 0 on success,
  *  * -%ENODEV if the GPU is not supported,
  *  * Any error returned by pvr_request_firmware(),
- *  * Any error returned by pvr_fw_validate_init_device_info(),
+ *  * Any error returned by pvr_fw_load_metadata_and_device_info(),
  *  * Any error returned by pvr_device_info_validate(),
  *  * Any error returned by pvr_set_dma_info(), or
  *  * Any error returned by pvr_fw_init().
@@ -711,7 +711,7 @@ pvr_device_gpu_init(struct pvr_device *pvr_dev)
 	if (err)
 		return err;
 
-	err = pvr_fw_validate_init_device_info(pvr_dev);
+	err = pvr_fw_load_metadata_and_device_info(pvr_dev);
 	if (err)
 		return err;
 
@@ -745,6 +745,7 @@ static void
 pvr_device_gpu_fini(struct pvr_device *pvr_dev)
 {
 	pvr_fw_fini(pvr_dev);
+	pvr_fw_free_metadata_and_device_info(pvr_dev);
 }
 
 /**
diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index c246122b4caf..30b101bb0a49 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -33,9 +33,6 @@
 /* Forward declaration from <linux/clk.h>. */
 struct clk;
 
-/* Forward declaration from <linux/firmware.h>. */
-struct firmware;
-
 /* Forward declaration from <linux/pwrseq/consumer.h> */
 struct pwrseq_desc;
 
@@ -53,15 +50,6 @@ struct pvr_gpu_id {
 	u16 b, v, n, c;
 };
 
-/**
- * struct pvr_fw_version - Firmware version information
- * @major: Major version number.
- * @minor: Minor version number.
- */
-struct pvr_fw_version {
-	u16 major, minor;
-};
-
 /**
  * struct pvr_device_data - Platform specific data associated with a compatible string.
  * @pwr_ops: Pointer to a structure with platform-specific power functions.
@@ -108,9 +96,6 @@ struct pvr_device {
 	 */
 	struct pvr_device_enhancements enhancements;
 
-	/** @fw_version: Firmware version detected at runtime. */
-	struct pvr_fw_version fw_version;
-
 	/** @device_data: Pointer to platform-specific data. */
 	const struct pvr_device_data *device_data;
 
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index d620141b5df0..29b84e72488b 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -3,10 +3,8 @@
 
 #include "pvr_ccb.h"
 #include "pvr_device.h"
-#include "pvr_device_info.h"
 #include "pvr_drv.h"
 #include "pvr_fw.h"
-#include "pvr_fw_info.h"
 #include "pvr_fw_startstop.h"
 #include "pvr_fw_trace.h"
 #include "pvr_gem.h"
@@ -22,10 +20,9 @@
 #include <linux/firmware.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
+#include <linux/overflow.h>
 #include <linux/sizes.h>
 
-#define FW_MAX_SUPPORTED_MAJOR_VERSION 1
-
 #define FW_BOOT_TIMEOUT_USEC 5000000
 
 /* Config heap occupies top 192k of the firmware heap. */
@@ -46,153 +43,20 @@
 
 #define PVR_SYNC_OBJ_SIZE sizeof(u32)
 
-const struct pvr_fw_layout_entry *
-pvr_fw_find_layout_entry(struct pvr_device *pvr_dev, enum pvr_fw_section_id id)
+const struct pvr_fw_section_desc *
+pvr_fw_get_section_desc(struct pvr_device *pvr_dev, enum pvr_fw_section_name section)
 {
-	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
-	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
-
-	for (u32 entry = 0; entry < num_layout_entries; entry++) {
-		if (layout_entries[entry].id == id)
-			return &layout_entries[entry];
+	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
+		if (desc->name == section)
+			return desc;
 	}
 
 	return NULL;
 }
 
-static const struct pvr_fw_layout_entry *
-pvr_fw_find_private_data(struct pvr_device *pvr_dev)
-{
-	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
-	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
-
-	for (u32 entry = 0; entry < num_layout_entries; entry++) {
-		if (layout_entries[entry].id == META_PRIVATE_DATA ||
-		    layout_entries[entry].id == MIPS_PRIVATE_DATA ||
-		    layout_entries[entry].id == RISCV_PRIVATE_DATA)
-			return &layout_entries[entry];
-	}
-
-	return NULL;
-}
-
-#define DEV_INFO_MASK_SIZE(x) DIV_ROUND_UP(x, 64)
-
-/**
- * pvr_fw_validate() - Parse firmware header and check compatibility
- * @pvr_dev: Device pointer.
- *
- * Returns:
- *  * 0 on success, or
- *  * -EINVAL if firmware is incompatible.
- */
-static int
-pvr_fw_validate(struct pvr_device *pvr_dev)
-{
-	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
-	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
-	const struct pvr_fw_layout_entry *layout_entries;
-	const struct pvr_fw_info_header *header;
-	const u8 *fw = firmware->data;
-	u32 fw_offset = firmware->size - SZ_4K;
-	u32 layout_table_size;
-
-	if (firmware->size < SZ_4K || (firmware->size % FW_BLOCK_SIZE))
-		return -EINVAL;
-
-	header = (const struct pvr_fw_info_header *)&fw[fw_offset];
-
-	if (header->info_version != PVR_FW_INFO_VERSION) {
-		drm_err(drm_dev, "Unsupported fw info version %u\n",
-			header->info_version);
-		return -EINVAL;
-	}
-
-	if (header->header_len != sizeof(struct pvr_fw_info_header) ||
-	    header->layout_entry_size != sizeof(struct pvr_fw_layout_entry) ||
-	    header->layout_entry_num > PVR_FW_INFO_MAX_NUM_ENTRIES) {
-		drm_err(drm_dev, "FW info format mismatch\n");
-		return -EINVAL;
-	}
-
-	if (!(header->flags & PVR_FW_FLAGS_OPEN_SOURCE) ||
-	    header->fw_version_major > FW_MAX_SUPPORTED_MAJOR_VERSION ||
-	    header->fw_version_major == 0) {
-		drm_err(drm_dev, "Unsupported FW version %u.%u (build: %u%s)\n",
-			header->fw_version_major, header->fw_version_minor,
-			header->fw_version_build,
-			(header->flags & PVR_FW_FLAGS_OPEN_SOURCE) ? " OS" : "");
-		return -EINVAL;
-	}
-
-	if (pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id) != header->bvnc) {
-		struct pvr_gpu_id fw_gpu_id;
-
-		packed_bvnc_to_pvr_gpu_id(header->bvnc, &fw_gpu_id);
-		drm_err(drm_dev, "FW built for incorrect GPU ID %i.%i.%i.%i (expected %i.%i.%i.%i)\n",
-			fw_gpu_id.b, fw_gpu_id.v, fw_gpu_id.n, fw_gpu_id.c,
-			pvr_dev->gpu_id.b, pvr_dev->gpu_id.v, pvr_dev->gpu_id.n, pvr_dev->gpu_id.c);
-		return -EINVAL;
-	}
-
-	fw_offset += header->header_len;
-	layout_table_size =
-		header->layout_entry_size * header->layout_entry_num;
-	if ((fw_offset + layout_table_size) > firmware->size)
-		return -EINVAL;
-
-	layout_entries = (const struct pvr_fw_layout_entry *)&fw[fw_offset];
-	for (u32 entry = 0; entry < header->layout_entry_num; entry++) {
-		u32 start_addr = layout_entries[entry].base_addr;
-		u32 end_addr = start_addr + layout_entries[entry].alloc_size;
-
-		if (start_addr >= end_addr)
-			return -EINVAL;
-	}
-
-	fw_offset = (firmware->size - SZ_4K) - header->device_info_size;
-
-	drm_info(drm_dev, "FW version v%u.%u (build %u OS)\n", header->fw_version_major,
-		 header->fw_version_minor, header->fw_version_build);
-
-	pvr_dev->fw_version.major = header->fw_version_major;
-	pvr_dev->fw_version.minor = header->fw_version_minor;
-
-	pvr_dev->fw_dev.header = header;
-	pvr_dev->fw_dev.layout_entries = layout_entries;
-
-	return 0;
-}
-
-static int
-pvr_fw_get_device_info(struct pvr_device *pvr_dev)
-{
-	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
-	struct pvr_fw_device_info_header *header;
-	const u8 *fw = firmware->data;
-	const u64 *dev_info;
-	u32 fw_offset;
-
-	fw_offset = (firmware->size - SZ_4K) - pvr_dev->fw_dev.header->device_info_size;
-
-	header = (struct pvr_fw_device_info_header *)&fw[fw_offset];
-	dev_info = (u64 *)(header + 1);
-
-	pvr_device_info_set_quirks(pvr_dev, dev_info, header->brn_mask_size);
-	dev_info += header->brn_mask_size;
-
-	pvr_device_info_set_enhancements(pvr_dev, dev_info, header->ern_mask_size);
-	dev_info += header->ern_mask_size;
-
-	return pvr_device_info_set_features(pvr_dev, dev_info, header->feature_mask_size,
-					    header->feature_param_size);
-}
-
 static void
 layout_get_sizes(struct pvr_device *pvr_dev)
 {
-	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
-	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
 	struct pvr_fw_mem *fw_mem = &pvr_dev->fw_dev.mem;
 
 	fw_mem->code_alloc_size = 0;
@@ -201,23 +65,21 @@ layout_get_sizes(struct pvr_device *pvr_dev)
 	fw_mem->core_data_alloc_size = 0;
 
 	/* Extract section sizes from FW layout table. */
-	for (u32 entry = 0; entry < num_layout_entries; entry++) {
-		switch (layout_entries[entry].type) {
-		case FW_CODE:
-			fw_mem->code_alloc_size += layout_entries[entry].alloc_size;
+	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
+		switch (desc->segment) {
+		case PVR_FW_SEGMENT_CODE:
+			fw_mem->code_alloc_size += desc->size;
 			break;
-		case FW_DATA:
-			fw_mem->data_alloc_size += layout_entries[entry].alloc_size;
+		case PVR_FW_SEGMENT_DATA:
+			fw_mem->data_alloc_size += desc->size;
 			break;
-		case FW_COREMEM_CODE:
-			fw_mem->core_code_alloc_size +=
-				layout_entries[entry].alloc_size;
+		case PVR_FW_SEGMENT_CORE_CODE:
+			fw_mem->core_code_alloc_size += desc->size;
 			break;
-		case FW_COREMEM_DATA:
-			fw_mem->core_data_alloc_size +=
-				layout_entries[entry].alloc_size;
+		case PVR_FW_SEGMENT_CORE_DATA:
+			fw_mem->core_data_alloc_size += desc->size;
 			break;
-		case NONE:
+		default:
 			break;
 		}
 	}
@@ -228,34 +90,32 @@ pvr_fw_find_mmu_segment(struct pvr_device *pvr_dev, u32 addr, u32 size, void *fw
 			void *fw_data_ptr, void *fw_core_code_ptr, void *fw_core_data_ptr,
 			void **host_addr_out)
 {
-	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
-	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
-	u32 end_addr = addr + size;
+	u32 end_addr;
 
 	/* Ensure requested range is not zero, and size is not causing addr to overflow. */
-	if (end_addr <= addr)
+	if (!size || check_add_overflow(addr, size, &end_addr))
 		return -EINVAL;
 
-	for (int entry = 0; entry < num_layout_entries; entry++) {
-		u32 entry_start_addr = layout_entries[entry].base_addr;
-		u32 entry_end_addr = entry_start_addr + layout_entries[entry].alloc_size;
+	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
+		u32 entry_start_addr = desc->base_addr;
+		u32 entry_end_addr = entry_start_addr + desc->size;
 
 		if (addr >= entry_start_addr && addr < entry_end_addr &&
 		    end_addr > entry_start_addr && end_addr <= entry_end_addr) {
-			switch (layout_entries[entry].type) {
-			case FW_CODE:
+			switch (desc->segment) {
+			case PVR_FW_SEGMENT_CODE:
 				*host_addr_out = fw_code_ptr;
 				break;
 
-			case FW_DATA:
+			case PVR_FW_SEGMENT_DATA:
 				*host_addr_out = fw_data_ptr;
 				break;
 
-			case FW_COREMEM_CODE:
+			case PVR_FW_SEGMENT_CORE_CODE:
 				*host_addr_out = fw_core_code_ptr;
 				break;
 
-			case FW_COREMEM_DATA:
+			case PVR_FW_SEGMENT_CORE_DATA:
 				*host_addr_out = fw_core_data_ptr;
 				break;
 
@@ -263,8 +123,8 @@ pvr_fw_find_mmu_segment(struct pvr_device *pvr_dev, u32 addr, u32 size, void *fw
 				return -EINVAL;
 			}
 			/* Direct Mem write to mapped memory */
-			addr -= layout_entries[entry].base_addr;
-			addr += layout_entries[entry].alloc_offset;
+			addr -= desc->base_addr;
+			addr += desc->alloc_offset;
 
 			/*
 			 * Add offset to pointer to FW allocation only if that
@@ -617,7 +477,7 @@ pvr_fw_process(struct pvr_device *pvr_dev)
 	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
 	struct pvr_fw_mem *fw_mem = &pvr_dev->fw_dev.mem;
 	const u8 *fw = pvr_dev->fw_dev.firmware->data;
-	const struct pvr_fw_layout_entry *private_data;
+	const struct pvr_fw_section_desc *private_data;
 	u8 *fw_code_ptr;
 	u8 *fw_data_ptr;
 	u8 *fw_core_code_ptr;
@@ -626,7 +486,7 @@ pvr_fw_process(struct pvr_device *pvr_dev)
 
 	layout_get_sizes(pvr_dev);
 
-	private_data = pvr_fw_find_private_data(pvr_dev);
+	private_data = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_PRIVATE_DATA);
 	if (!private_data)
 		return -EINVAL;
 
@@ -879,28 +739,6 @@ pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_si
 				    (PVR_ROGUE_FW_CONFIG_HEAP_SIZE + reserved_size);
 }
 
-/**
- * pvr_fw_validate_init_device_info() - Validate firmware and initialise device information
- * @pvr_dev: Target PowerVR device.
- *
- * This function must be called before querying device information.
- *
- * Returns:
- *  * 0 on success, or
- *  * -%EINVAL if firmware validation fails.
- */
-int
-pvr_fw_validate_init_device_info(struct pvr_device *pvr_dev)
-{
-	int err;
-
-	err = pvr_fw_validate(pvr_dev);
-	if (err)
-		return err;
-
-	return pvr_fw_get_device_info(pvr_dev);
-}
-
 /**
  * pvr_fw_init() - Initialise and boot firmware
  * @pvr_dev: Target PowerVR device
@@ -1548,8 +1386,8 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
 	if (fw_info._padding_4)
 		return -EINVAL;
 
-	fw_info.major_version = pvr_dev->fw_version.major;
-	fw_info.minor_version = pvr_dev->fw_version.minor;
+	fw_info.major_version = pvr_dev->fw_dev.metadata->version.major;
+	fw_info.minor_version = pvr_dev->fw_dev.metadata->version.minor;
 
 	err = PVR_UOBJ_SET(args->pointer, args->size, fw_info);
 	if (err < 0)
diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index e9a802be45b2..cd3ad9c647ee 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.h
+++ b/drivers/gpu/drm/imagination/pvr_fw.h
@@ -4,7 +4,6 @@
 #ifndef PVR_FW_H
 #define PVR_FW_H
 
-#include "pvr_fw_info.h"
 #include "pvr_fw_trace.h"
 #include "pvr_gem.h"
 
@@ -23,6 +22,28 @@ struct pvr_vm_context;
 
 #define ROGUE_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT 7
 
+/**
+ * struct pvr_fw_version - Firmware version information
+ * @major: Major version number.
+ * @minor: Minor version number.
+ * @build: Build number. This is informative only.
+ * @open_source: Whether this firmware was built with open-source driver
+ *               compatibility enabled.
+ */
+struct pvr_fw_version {
+	u16 major;
+	u16 minor;
+	u32 build;
+	bool open_source;
+};
+
+#define PVR_FW_VERSION_FMT "v%u.%u (build %u%s)"
+#define PVR_FW_VERSION_FMT_ARGS(fw_version) \
+	(fw_version)->major, (fw_version)->minor, (fw_version)->build, \
+	(fw_version)->open_source ? " OS" : ""
+
+#define PVR_FW_MAX_SUPPORTED_MAJOR_VERSION 1
+
 /**
  * struct pvr_fw_object - container for firmware memory allocations
  */
@@ -59,6 +80,57 @@ struct pvr_fw_object {
 	struct list_head node;
 };
 
+enum pvr_fw_section_name {
+	PVR_FW_SECTION_CODE = 0,
+	PVR_FW_SECTION_PRIVATE_DATA,
+	PVR_FW_SECTION_RODATA,
+	PVR_FW_SECTION_COREMEM_CODE,
+	PVR_FW_SECTION_COREMEM_DATA,
+	PVR_FW_SECTION_EXCEPTIONS_CODE,
+	PVR_FW_SECTION_BOOT_CODE,
+	PVR_FW_SECTION_BOOT_DATA,
+	PVR_FW_SECTION_STACK,
+	PVR_FW_SECTION_UNCACHED_CODE,
+	PVR_FW_SECTION_CACHED_CODE,
+
+	PVR_FW_SECTION_COUNT,
+	PVR_FW_SECTION_INVALID = -1,
+};
+
+enum pvr_fw_segment_name {
+	PVR_FW_SEGMENT_CODE = 0,
+	PVR_FW_SEGMENT_DATA,
+	PVR_FW_SEGMENT_CORE_CODE,
+	PVR_FW_SEGMENT_CORE_DATA,
+
+	PVR_FW_SEGMENT_COUNT,
+	PVR_FW_SEGMENT_INVALID = -1,
+};
+
+struct pvr_fw_section_desc {
+	enum pvr_fw_section_name name;
+	enum pvr_fw_segment_name segment;
+	u32 base_addr;
+	u32 size;
+	u32 alloc_offset;
+};
+
+#define pvr_for_each_fw_section_desc(fw_metadata, name) \
+	for (const struct pvr_fw_section_desc *name = (fw_metadata)->sections; \
+	     name < (fw_metadata)->sections + (fw_metadata)->num_sections; \
+	     name++)
+
+struct pvr_fw_metadata {
+	/** @version: Version of the loaded firmware file. */
+	struct pvr_fw_version version;
+
+	/** @num_sections: Number of section descriptors in @sections. */
+	u32 num_sections;
+
+	/** @sections: Section descriptors loaded from firmware header. */
+	struct pvr_fw_section_desc sections[] __counted_by(num_sections);
+};
+
 /**
  * struct pvr_fw_defs - FW processor function table and static definitions
  */
@@ -312,11 +384,8 @@ struct pvr_fw_device {
 	/** @firmware: Handle to the firmware loaded into the device. */
 	const struct firmware *firmware;
 
-	/** @header: Pointer to firmware header. */
-	const struct pvr_fw_info_header *header;
-
-	/** @layout_entries: Pointer to firmware layout. */
-	const struct pvr_fw_layout_entry *layout_entries;
+	/** @metadata: Metadata loaded from firmware headers. */
+	const struct pvr_fw_metadata *metadata;
 
 	/** @mem: Structure containing objects representing firmware memory allocations. */
 	struct pvr_fw_mem mem;
@@ -411,7 +480,6 @@ extern const struct pvr_fw_defs pvr_fw_defs_meta;
 extern const struct pvr_fw_defs pvr_fw_defs_mips;
 extern const struct pvr_fw_defs pvr_fw_defs_riscv;
 
-int pvr_fw_validate_init_device_info(struct pvr_device *pvr_dev);
 int pvr_fw_init(struct pvr_device *pvr_dev);
 void pvr_fw_fini(struct pvr_device *pvr_dev);
 
@@ -425,8 +493,8 @@ void pvr_fw_mts_schedule(struct pvr_device *pvr_dev, u32 val);
 void
 pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_size);
 
-const struct pvr_fw_layout_entry *
-pvr_fw_find_layout_entry(struct pvr_device *pvr_dev, enum pvr_fw_section_id id);
+const struct pvr_fw_section_desc *
+pvr_fw_get_section_desc(struct pvr_device *pvr_dev, enum pvr_fw_section_name section);
 int
 pvr_fw_find_mmu_segment(struct pvr_device *pvr_dev, u32 addr, u32 size, void *fw_code_ptr,
 			void *fw_data_ptr, void *fw_core_code_ptr, void *fw_core_data_ptr,
@@ -511,6 +579,14 @@ pvr_fw_obj_get_object_size(struct pvr_fw_object *fw_obj)
 	return pvr_gem_object_size(fw_obj->gem);
 }
 
+/*
+ * Declared in pvr_fw_info.c, these functions represent the entire bridge
+ * between the types defined above (and in pvr_device_info.h) and the ABI types
+ * defined in pvr_fw_info.h.
+ */
+int pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev);
+void pvr_fw_free_metadata_and_device_info(struct pvr_device *pvr_dev);
+
 /* Util functions defined in pvr_fw_util.c. These are intended for use in pvr_fw_<arch>.c files. */
 int
 pvr_fw_process_elf_command_stream(struct pvr_device *pvr_dev, const u8 *fw, u8 *fw_code_ptr,
diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/imagination/pvr_fw_info.c
new file mode 100644
index 000000000000..30101a8e25b4
--- /dev/null
+++ b/drivers/gpu/drm/imagination/pvr_fw_info.c
@@ -0,0 +1,348 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/* Copyright (c) 2026 Imagination Technologies Ltd. */
+
+#include "pvr_device.h"
+#include "pvr_device_info.h"
+#include "pvr_fw.h"
+#include "pvr_fw_info.h"
+
+#include <drm/drm_print.h>
+
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/firmware.h>
+#include <linux/overflow.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+
+/* Forward declaration from <drm/drm_device.h> */
+struct drm_device;
+
+static enum pvr_fw_section_name
+pvr_fw_section_for_section_id(enum pvr_fw_section_id section_id)
+{
+	switch (section_id) {
+	case META_CODE:
+	case MIPS_CODE:
+		return PVR_FW_SECTION_CODE;
+	case META_PRIVATE_DATA:
+	case MIPS_PRIVATE_DATA:
+	case RISCV_PRIVATE_DATA:
+		return PVR_FW_SECTION_PRIVATE_DATA;
+	case META_COREMEM_CODE:
+	case RISCV_COREMEM_CODE:
+		return PVR_FW_SECTION_COREMEM_CODE;
+	case META_COREMEM_DATA:
+	case RISCV_COREMEM_DATA:
+		return PVR_FW_SECTION_COREMEM_DATA;
+	case MIPS_EXCEPTIONS_CODE:
+		return PVR_FW_SECTION_EXCEPTIONS_CODE;
+	case MIPS_BOOT_CODE:
+		return PVR_FW_SECTION_BOOT_CODE;
+	case MIPS_BOOT_DATA:
+		return PVR_FW_SECTION_BOOT_DATA;
+	case MIPS_STACK:
+		return PVR_FW_SECTION_STACK;
+	case RISCV_UNCACHED_CODE:
+		return PVR_FW_SECTION_UNCACHED_CODE;
+	case RISCV_CACHED_CODE:
+		return PVR_FW_SECTION_CACHED_CODE;
+	default:
+		return PVR_FW_SECTION_INVALID;
+	}
+}
+
+static enum pvr_fw_segment_name
+pvr_fw_segment_for_section_type(enum pvr_fw_section_type section_type)
+{
+	switch (section_type) {
+	case FW_CODE:
+		return PVR_FW_SEGMENT_CODE;
+	case FW_DATA:
+		return PVR_FW_SEGMENT_DATA;
+	case FW_COREMEM_CODE:
+		return PVR_FW_SEGMENT_CORE_CODE;
+	case FW_COREMEM_DATA:
+		return PVR_FW_SEGMENT_CORE_DATA;
+	default:
+		return PVR_FW_SEGMENT_INVALID;
+	}
+}
+
+static int
+pvr_fw_section_desc_for_layout_entry(struct pvr_device *pvr_dev,
+				     const struct pvr_fw_layout_entry *entry,
+				     struct pvr_fw_section_desc *section_out)
+{
+	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
+	enum pvr_fw_segment_name segment;
+	enum pvr_fw_section_name name;
+	bool invalid = false;
+	u32 end_addr;
+
+	name = pvr_fw_section_for_section_id(entry->id);
+	if (name == PVR_FW_SECTION_INVALID) {
+		drm_err(drm_dev, "Firmware section with unknown id (%u)\n",
+			entry->id);
+		invalid = true;
+	}
+
+	segment = pvr_fw_segment_for_section_type(entry->type);
+	if (segment == PVR_FW_SEGMENT_INVALID) {
+		drm_err(drm_dev, "Firmware section with unknown type (%u)\n",
+			entry->type);
+		invalid = true;
+	}
+
+	if (entry->alloc_size == 0) {
+		drm_err(drm_dev, "Firmware section is empty\n");
+		invalid = true;
+	}
+
+	if (entry->max_size < entry->alloc_size) {
+		drm_err(drm_dev, "Firmware section size mismatch (max=0x%x < alloc=0x%x)\n",
+			entry->max_size, entry->alloc_size);
+		invalid = true;
+	}
+
+	if (check_add_overflow(entry->base_addr, entry->alloc_size, &end_addr)) {
+		drm_err(drm_dev, "Firmware section size overflow (end would be 0x%llx)\n",
+			(u64)entry->base_addr + (u64)entry->alloc_size);
+		invalid = true;
+	}
+
+	if (invalid)
+		return -EINVAL;
+
+	*section_out = (struct pvr_fw_section_desc){
+		.name = name,
+		.segment = segment,
+		.base_addr = entry->base_addr,
+		.size = entry->alloc_size,
+		.alloc_offset = entry->alloc_offset,
+	};
+
+	return 0;
+}
+
+static bool
+pvr_fw_load_version(struct pvr_device *pvr_dev,
+		    const struct pvr_fw_info_header *header,
+		    struct pvr_fw_version *version_out)
+{
+	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
+	bool invalid = false;
+
+	struct pvr_fw_version version = {
+		.major = header->fw_version_major,
+		.minor = header->fw_version_minor,
+		.build = header->fw_version_build,
+		.open_source = header->flags & PVR_FW_FLAGS_OPEN_SOURCE,
+	};
+
+	if (!version.open_source) {
+		drm_err(drm_dev, "Firmware is not open-source compatible (found version " PVR_FW_VERSION_FMT ")\n",
+			PVR_FW_VERSION_FMT_ARGS(&version));
+		invalid = true;
+	}
+
+	if (version.major == 0 || version.major > PVR_FW_MAX_SUPPORTED_MAJOR_VERSION) {
+		drm_err(drm_dev, "Firmware version is unsupported (known range is 1..%u inclusive, found "
+				 PVR_FW_VERSION_FMT ")\n",
+			PVR_FW_MAX_SUPPORTED_MAJOR_VERSION,
+			PVR_FW_VERSION_FMT_ARGS(&version));
+		invalid = true;
+	}
+
+	if (invalid)
+		return false;
+
+	*version_out = version;
+	return true;
+}
+
+static int
+pvr_fw_info_header_validate(struct pvr_device *pvr_dev,
+			    const struct pvr_fw_info_header *header,
+			    struct pvr_fw_version *fw_version_out)
+{
+	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
+	bool invalid = false;
+
+	if (header->info_version != PVR_FW_INFO_VERSION) {
+		drm_err(drm_dev,
+			"Firmware version is unsupported (known version is %u, found %u)\n",
+			PVR_FW_INFO_VERSION, header->info_version);
+		return -EINVAL;
+	}
+
+	if (header->header_len != sizeof(struct pvr_fw_info_header)) {
+		drm_err(drm_dev, "Firmware header size mismatch (found=%u, expected=%zu)\n",
+			header->header_len, sizeof(struct pvr_fw_info_header));
+		return -EINVAL;
+	}
+
+	if (!header->layout_entry_num || !header->layout_entry_size) {
+		drm_err(drm_dev, "Firmware layout table missing\n");
+		invalid = true;
+	} else if (header->layout_entry_size != sizeof(struct pvr_fw_layout_entry)) {
+		drm_err(drm_dev,
+			"Firmware layout table entry size mismatch (found=%u, expected=%zu)\n",
+			header->layout_entry_size, sizeof(struct pvr_fw_layout_entry));
+		invalid = true;
+	} else if (header->layout_entry_num > PVR_FW_INFO_MAX_NUM_ENTRIES) {
+		drm_err(drm_dev, "Firmware layout table is too large (found=%u, max=%u)\n",
+			header->layout_entry_num, PVR_FW_INFO_MAX_NUM_ENTRIES);
+		invalid = true;
+	} else if (header->layout_entry_size * header->layout_entry_num >
+		   FW_BLOCK_SIZE - header->header_len) {
+		drm_err(drm_dev, "Firmware layout table is too large (computed=0x%x, max=0x%x)\n",
+			header->layout_entry_size * header->layout_entry_num,
+			FW_BLOCK_SIZE - header->header_len);
+		invalid = true;
+	}
+
+	if (pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id) != header->bvnc) {
+		struct pvr_gpu_id fw_gpu_id;
+
+		packed_bvnc_to_pvr_gpu_id(header->bvnc, &fw_gpu_id);
+		drm_err(drm_dev,
+			"Firmware built for incorrect GPU ID %u.%u.%u.%u"
+			" (expected %u.%u.%u.%u)\n",
+			fw_gpu_id.b,
+			fw_gpu_id.v,
+			fw_gpu_id.n,
+			fw_gpu_id.c,
+			pvr_dev->gpu_id.b,
+			pvr_dev->gpu_id.v,
+			pvr_dev->gpu_id.n,
+			pvr_dev->gpu_id.c);
+		invalid = true;
+	}
+
+	if (!pvr_fw_load_version(pvr_dev, header, fw_version_out))
+		invalid = true;
+
+	if (invalid)
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct pvr_fw_metadata *
+pvr_fw_load_metadata(struct pvr_device *pvr_dev, size_t *device_info_offset_out)
+{
+	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
+	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
+	const struct pvr_fw_layout_entry *layout_entries;
+	const struct pvr_fw_info_header *header;
+	struct pvr_fw_version fw_version;
+	const void *fw = firmware->data;
+	struct pvr_fw_metadata *meta;
+	size_t header_offset;
+	size_t device_info_offset;
+	int err;
+
+	if (check_sub_overflow(firmware->size, FW_BLOCK_SIZE, &header_offset)) {
+		drm_err(drm_dev, "Firmware is smaller than one block\n");
+		return ERR_PTR(-EINVAL);
+	}
+
+	if (firmware->size % FW_BLOCK_SIZE) {
+		drm_err(drm_dev, "Firmware size is not block-aligned\n");
+		return ERR_PTR(-EINVAL);
+	}
+
+	header = fw + header_offset;
+
+	err = pvr_fw_info_header_validate(pvr_dev, header, &fw_version);
+	if (err)
+		return ERR_PTR(err);
+
+	if (check_sub_overflow(header_offset, header->device_info_size,
+			       &device_info_offset)) {
+		drm_err(drm_dev, "Device info is outside firmware image\n");
+		return ERR_PTR(-EINVAL);
+	}
+
+	layout_entries = fw + header_offset + header->header_len;
+
+	meta = kzalloc_flex(*meta, sections, header->layout_entry_num);
+	if (!meta)
+		return ERR_PTR(-ENOMEM);
+
+	meta->version = fw_version;
+	meta->num_sections = header->layout_entry_num;
+
+	for (int i = 0; i < header->layout_entry_num; i++) {
+		err = pvr_fw_section_desc_for_layout_entry(pvr_dev,
+							   &layout_entries[i],
+							   &meta->sections[i]);
+		if (err)
+			goto err_free_meta;
+	}
+
+	*device_info_offset_out = device_info_offset;
+
+	drm_info(drm_dev, "Loaded firmware " PVR_FW_VERSION_FMT "\n",
+		 PVR_FW_VERSION_FMT_ARGS(&meta->version));
+
+	return meta;
+
+err_free_meta:
+	kfree(meta);
+
+	return ERR_PTR(err);
+}
+
+static int
+pvr_fw_get_device_info(struct pvr_device *pvr_dev, const void *device_info_ptr)
+{
+	const struct pvr_fw_device_info_header *header = device_info_ptr;
+	const u64 *dev_info = (const u64 *)(header + 1);
+
+	pvr_device_info_set_quirks(pvr_dev, dev_info, header->brn_mask_size);
+	dev_info += header->brn_mask_size;
+
+	pvr_device_info_set_enhancements(pvr_dev, dev_info, header->ern_mask_size);
+	dev_info += header->ern_mask_size;
+
+	return pvr_device_info_set_features(pvr_dev, dev_info, header->feature_mask_size,
+					    header->feature_param_size);
+}
+
+/**
+ * pvr_fw_load_metadata_and_device_info() - Parse the firmware version and
+ * section layout from the requested image, and initialise the device's
+ * quirks, enhancements and features from its device information block.
+ * Call this after requesting the firmware and before selecting the firmware
+ * processor or initialising the firmware.
+ * @pvr_dev: Target PowerVR device.
+ *
+ * Returns:
+ *  * 0 on success, or
+ *  * -%EINVAL if firmware metadata or device information is invalid, or
+ *  * -%ENOMEM if metadata allocation fails.
+ */
+int
+pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev)
+{
+	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
+	const struct pvr_fw_metadata *metadata;
+	size_t device_info_offset = 0;
+
+	metadata = pvr_fw_load_metadata(pvr_dev, &device_info_offset);
+	if (IS_ERR(metadata))
+		return PTR_ERR(metadata);
+
+	pvr_dev->fw_dev.metadata = metadata;
+
+	return pvr_fw_get_device_info(pvr_dev, firmware->data + device_info_offset);
+}
+
+void
+pvr_fw_free_metadata_and_device_info(struct pvr_device *pvr_dev)
+{
+	kfree(pvr_dev->fw_dev.metadata);
+	pvr_dev->fw_dev.metadata = NULL;
+}
diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 7b29c2f4257e..575b3be7e4a5 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -3,7 +3,6 @@
 
 #include "pvr_device.h"
 #include "pvr_fw.h"
-#include "pvr_fw_info.h"
 #include "pvr_gem.h"
 #define PVR_FW_META_INTERNAL_H_EXPLICIT_INCLUDE
 #include "pvr_fw_meta_internal.h"
@@ -359,32 +358,26 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
 static void
 configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
-	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
-	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
-	u64 seg_out_addr_top;
-
-	seg_out_addr_top =
+	u64 seg_out_addr_top =
 		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
 					      PVR_FW_SEGMMU_META_BIFDM_ID);
 
-	for (u32 i = 0; i < num_layout_entries; i++) {
+	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
 		/*
 		 * FW code is using the bootloader segment which is already
 		 * configured on boot. FW coremem code and data don't use the
 		 * segment MMU. Only the FW data segment needs to be configured.
 		 */
-		if (layout_entries[i].type == FW_DATA) {
+		if (desc->segment == PVR_FW_SEGMENT_DATA) {
 			u32 seg_id = PVR_FW_SEGMMU_DATA_ID;
 			u64 seg_out_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
 
-			seg_out_addr += layout_entries[i].alloc_offset;
+			seg_out_addr += desc->alloc_offset;
 			seg_out_addr |= seg_out_addr_top;
 
 			/* Write the sequence to the bootldr. */
-			configure_seg_id(seg_out_addr,
-					 layout_entries[i].base_addr,
-					 layout_entries[i].alloc_size, seg_id,
-					 boot_conf_ptr);
+			configure_seg_id(seg_out_addr, desc->base_addr,
+					 desc->size, seg_id, boot_conf_ptr);
 
 			break;
 		}
diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/imagination/pvr_fw_mips.c
index ec0dad1692c3..ff1bb31b2879 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c
@@ -35,11 +35,11 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 		    u32 core_code_alloc_size)
 {
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-	struct pvr_fw_mips_data *mips_data = fw_dev->processor_data.mips_data;
-	const struct pvr_fw_layout_entry *boot_code_entry;
-	const struct pvr_fw_layout_entry *boot_data_entry;
-	const struct pvr_fw_layout_entry *exception_code_entry;
-	const struct pvr_fw_layout_entry *stack_entry;
+	struct pvr_fw_mips_data *fw_data = fw_dev->processor_data.mips_data;
+	const struct pvr_fw_section_desc *boot_code_entry;
+	const struct pvr_fw_section_desc *boot_data_entry;
+	const struct pvr_fw_section_desc *exception_code_entry;
+	const struct pvr_fw_section_desc *stack_entry;
 	struct rogue_mipsfw_boot_data *boot_data;
 	dma_addr_t dma_addr;
 	int err;
@@ -49,21 +49,21 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 	if (err)
 		return err;
 
-	boot_code_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_BOOT_CODE);
-	boot_data_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_BOOT_DATA);
-	exception_code_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_EXCEPTIONS_CODE);
+	boot_code_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_BOOT_CODE);
+	boot_data_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_BOOT_DATA);
+	exception_code_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_EXCEPTIONS_CODE);
 	if (!boot_code_entry || !boot_data_entry || !exception_code_entry)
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
 
-	stack_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_STACK);
+	stack_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_STACK);
 	if (!stack_entry)
 		return -EINVAL;
 
@@ -81,7 +81,7 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 		u32 src_page_nr = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) >> PAGE_SHIFT;
 		u32 page_offset = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) & ~PAGE_MASK;
 
-		boot_data->pt_phys_addr[page_nr] = mips_data->pt_dma_addr[src_page_nr] +
+		boot_data->pt_phys_addr[page_nr] = fw_data->pt_dma_addr[src_page_nr] +
 						   page_offset;
 	}
 
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index ef2801276252..06ea74b8c0e5 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -3,7 +3,6 @@
 
 #include "pvr_device.h"
 #include "pvr_fw.h"
-#include "pvr_fw_info.h"
 #include "pvr_fw_mips.h"
 #include "pvr_gem.h"
 #define PVR_FW_RISCV_INTERNAL_H_EXPLICIT_INCLUDE

-- 
2.43.0

