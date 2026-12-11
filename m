Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01344606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AGXE6UTX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4749710EE3E;
	Fri, 11 Dec 2026 17:35:59 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 99D3A10EE3E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:35:52 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 676BF1476;
 Fri, 11 Dec 2026 09:35:49 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 1A9573F7B4;
 Fri, 11 Dec 2026 09:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797010542; bh=KRtEwREyBDagIgx1699ZHTZ64g5V1WYZWooxjLdng7g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=AGXE6UTXfdaOMGzTEEcVnQf1/u41w2mTfKcDSH8+fO6oD7vOk452ajskxvMCc/w73
 H3jZ7KT3tAMhje6TqGRU4rJiI/oRqi9l0mFlBUp9+aE/0ZqS9aa7B0zyIoIU7URE1A
 k0Hm+aQ06mWI+rNtsICW31w+tUY6RiUeLJW/V8SI=
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Florent Tomasin <florent.tomasin@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Laura Nao <laura.nao@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/5] drm/panthor: Add support for FW2.0
Date: Fri, 11 Dec 2026 17:35:08 +0000
Message-ID: <20261211173508.259296-6-liviu.dudau@arm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211173508.259296-1-liviu.dudau@arm.com>
References: <20261211173508.259296-1-liviu.dudau@arm.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the new type of firmware interface, available from
Arch15 GPUs. This extends the number of jobs that can be submitted
to the GPU and introduces a firmware-based scheduler.

Together with the new interface comes a different way of allocating
sync buffers. Add a new uAPI that allows for user space to request
blocks of sync objects that can then be used by the app.

Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c      |    8 +-
 drivers/gpu/drm/panthor/panthor_fw.c       | 1224 ++++++++++++++++++--
 drivers/gpu/drm/panthor/panthor_fw.h       |  299 ++++-
 drivers/gpu/drm/panthor/panthor_gem.c      |    3 +-
 drivers/gpu/drm/panthor/panthor_mmu.c      |   57 +-
 drivers/gpu/drm/panthor/panthor_mmu.h      |    1 +
 drivers/gpu/drm/panthor/panthor_mmu_regs.h |    1 +
 drivers/gpu/drm/panthor/panthor_sched.c    |  727 ++++++++----
 include/uapi/drm/panthor_drm.h             |   16 +
 9 files changed, 1969 insertions(+), 367 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 5ab62981461d1..971d10a909ae9 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -1352,6 +1352,11 @@ static int panthor_ioctl_vm_bind_async(struct drm_device *ddev,
 	if (ret)
 		goto out_put_vm;
 
+	if (jobs_args->flags & DRM_PANTHOR_VM_BIND_OP_SYNCBUF) {
+		ret = -EINVAL;
+		goto out_free_jobs_args;
+	}
+
 	ret = panthor_submit_ctx_init(&ctx, file, args->ops.count);
 	if (ret)
 		goto out_free_jobs_args;
@@ -1791,6 +1796,7 @@ static void panthor_debugfs_init(struct drm_minor *minor)
  *       - adds DRM_PANTHOR_VM_BIND_OP_MAP_SPARSE flag
  * - 1.10 - adds thread_num_active_granularity, gpu_rev_wide, l2_features_wide,
  *          and gpu_id_wide to drm_panthor_gpu_info
+ * - 1.11 - adds DRM_PANTHOR_VM_BIND_OP_SYNCBUF flag
  */
 static const struct drm_driver panthor_drm_driver = {
 	.driver_features = DRIVER_RENDER | DRIVER_GEM | DRIVER_SYNCOBJ |
@@ -1804,7 +1810,7 @@ static const struct drm_driver panthor_drm_driver = {
 	.name = "panthor",
 	.desc = "Panthor DRM driver",
 	.major = 1,
-	.minor = 10,
+	.minor = 11,
 
 	.gem_prime_import_sg_table = panthor_gem_prime_import_sg_table,
 	.gem_prime_import = panthor_gem_prime_import,
diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
index 1528488f7a669..a94e1bb254e79 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.c
+++ b/drivers/gpu/drm/panthor/panthor_fw.c
@@ -16,6 +16,7 @@
 
 #include <drm/drm_drv.h>
 #include <drm/drm_managed.h>
+#include <drm/drm_mm.h>
 #include <drm/drm_print.h>
 
 #include "panthor_device.h"
@@ -50,7 +51,6 @@ struct panthor_fw_binary_hdr {
 
 	/** @major: Major FW version. */
 	u8 major;
-#define CSF_FW_BINARY_HEADER_MAJOR_MAX		0
 
 	/** @padding1: MBZ. */
 	u16 padding1;
@@ -65,6 +65,72 @@ struct panthor_fw_binary_hdr {
 	u32 size;
 };
 
+/**
+ * struct panthor_fw_binary_hdr_v2 - Firmware binary header v2.
+ */
+struct panthor_fw_binary_hdr_v2 {
+	/** @magic: Magic value to check binary validity. */
+	u32 magic;	/* same value as previous header version */
+
+	/** @minor: Minor FW version. */
+	u8 minor;
+
+	/** @major: Major FW version. */
+	u8 major;
+#define CSF_FW_BINARY_HEADER_MAJOR_MAX		1
+
+	/** @padding1: MBZ. */
+	u8 padding1;
+
+	/** @iface_compat: interface compatibility version byte. */
+	u8 iface_compat;
+#define FW_HDR_IFACE_COMPAT(x)		(((x) >> 7) & 0x1)
+
+	/** @version_offset: Offset to the FW version fields. */
+	u32 version_offset;
+
+	/** @end_offset: Offset to the end of the binary image header fields. */
+	u32 end_offset;
+};
+
+/**
+ * struct panthor_fw_binary_info - Firmware binary info
+ */
+struct panthor_fw_binary_info {
+	/** @fw_type: Firmware type (initial one 1, current 2) */
+	u8 fw_type;
+
+	/** @fw_interface_version: Version of the FW <-> host driver interface */
+	u8 fw_interface_version[3];
+#define FW_IFACE_COMPAT_GENERATION(x)	((x)->fw_interface_version[0])
+#define FW_IFACE_MAJOR(x)		((x)->fw_interface_version[1])
+#define FW_IFACE_MINOR(x)		((x)->fw_interface_version[2])
+
+	/** @fw_rev_major: Firmware revision major number */
+	u8 fw_rev_major;
+
+	/** @fw_rev_minor: Firmware revision minor number */
+	u8 fw_rev_minor;
+
+	/** @hw_spec_major: HW architecture spec this firmware is
+	 * compatible with, major number.
+	 */
+	u8 hw_spec_major;
+
+	/** @hw_spec_minor: HW architecture spec this firmware is
+	 * compatible with, minor number.
+	 */
+	u8 hw_spec_minor;
+
+	/** @hw_spec_patch: HW architecture spec this firmware is
+	 * compatible with, patch number.
+	 */
+	u8 hw_spec_patch;
+
+	/** @sha: Git commit SHA-2 of the source used to build this binary */
+	u8 sha[41];
+};
+
 /**
  * enum panthor_fw_binary_entry_type - Firmware binary entry type
  */
@@ -233,12 +299,17 @@ struct panthor_fw_section {
 
 #define MIN_CS_PER_CSG				8
 #define MIN_CSGS				3
+#define MAX_CTXS				4096
+#define MAX_CTX_SYNC_NODES			32
+#define MAX_SETS				4096
 
 #define CSF_IFACE_VERSION(major, minor, patch)	\
 	(((major) << 24) | ((minor) << 16) | (patch))
-#define CSF_IFACE_VERSION_MAJOR(v)		((v) >> 24)
+#define CSF_IFACE_VERSION_NEW_IFACE(v)		((v) >> 31)
+#define CSF_IFACE_VERSION_MAJOR(v)		(((v) >> 24) & 0x7f)
 #define CSF_IFACE_VERSION_MINOR(v)		(((v) >> 16) & 0xff)
 #define CSF_IFACE_VERSION_PATCH(v)		((v) & 0xffff)
+#define CSF_IFACE_VERSION_FW_TYPE(v)		(((v) >> 32) & 0xff)
 
 #define CSF_GROUP_CONTROL_OFFSET		0x1000
 #define CSF_STREAM_CONTROL_OFFSET		0x40
@@ -246,6 +317,8 @@ struct panthor_fw_section {
 
 #define GROUP_REGISTERED			XA_MARK_1
 #define STREAM_REGISTERED			XA_MARK_1
+#define CTX_REGISTERED				XA_MARK_1
+#define SET_REGISTERED				XA_MARK_1
 
 /**
  * struct panthor_fw_iface - FW interfaces
@@ -259,6 +332,76 @@ struct panthor_fw_iface {
 
 	/** @streams: Command stream slot interfaces. */
 	struct xarray streams;
+
+	/** @contexts: Context slot interfaces */
+	struct xarray contexts;
+
+	/** @sets: Set slot interfaces */
+	struct xarray sets;
+};
+
+/**
+ * struct panthor_fw_context - Context interface
+ */
+struct panthor_fw_context {
+	/**
+	 * @bo: Kernel BO used for context input.
+	 */
+	struct panthor_kernel_bo *bo;
+
+	/**
+	 * @priv_bo: Kernel BO used for context input private data.
+	 */
+	struct panthor_kernel_bo *priv_bo;
+
+	/**
+	 * @sync_buffers: Array of sync buffers used for sync object allocation.
+	 */
+	struct panthor_kernel_bo *sync_buffers[MAX_CTX_SYNC_NODES];
+
+	/**
+	 * @sync_buf_count: Number of entries in use in the @sync_buffers array.
+	 */
+	u32 sync_buf_count;
+
+	/**
+	 * @sync_mm: Memory management object tracking sync object allocation.
+	 *
+	 * Used to allocate offsets inside sync buffers for objects that are
+	 * used by this VM.
+	 */
+	struct drm_mm sync_mm;
+
+	/**
+	 * @sync_buf_lock: Lock protecting the @sync_mm, @sync_buffers
+	 * and @sync_buf_count fields
+	 */
+	struct mutex sync_buf_lock;
+};
+
+/**
+ * struct panthor_fw_set - Set interface
+ */
+struct panthor_fw_set {
+	/**
+	 * @bo: Kernel BO used for set input.
+	 */
+	struct panthor_kernel_bo *bo;
+
+	/**
+	 * @priv_bo: Kernel BO used for set input private data.
+	 */
+	struct panthor_kernel_bo *priv_bo;
+
+	/**
+	 * @refcount: Number of reference to this set.
+	 */
+	refcount_t refcount;
+
+	/**
+	 * @priority: Priority of this set.
+	 */
+	u8 priority;
 };
 
 /**
@@ -277,6 +420,9 @@ struct panthor_fw {
 	/** @shared_section: The section containing the FW interfaces. */
 	struct panthor_fw_section *shared_section;
 
+	/** @fw_info: Firmware binary info */
+	struct panthor_fw_binary_info fw_info;
+
 	/** @iface: FW interfaces. */
 	struct panthor_fw_iface iface;
 
@@ -309,6 +455,46 @@ struct panthor_vm *panthor_fw_vm(struct panthor_device *ptdev)
 	return ptdev->fw->vm;
 }
 
+static void *iface_fw_to_cpu_addr(struct panthor_device *ptdev,
+				  u32 mcu_va, size_t size);
+
+u8 panthor_fw_get_type(struct panthor_device *ptdev)
+{
+	return ptdev->fw->fw_info.fw_type;
+}
+
+#define GLB_FEATURE_MAX_GRANULE(x)	(((x) & GENMASK(7, 6)) >> 6)
+
+static u32 panthor_fw_page_size(struct panthor_device *ptdev)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 1) {
+		return panthor_vm_page_size(panthor_fw_vm(ptdev));
+	} else if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control;
+		u32 max_granule;
+
+		if (!ptdev->fw->iface.global.control)
+			return SZ_16K;
+
+		control = ptdev->fw->iface.global.control;
+		max_granule = GLB_FEATURE_MAX_GRANULE(control->features);
+		switch (max_granule) {
+		case 0:
+			return SZ_4K;
+		case 1:
+			return SZ_16K;
+		case 2:
+			return SZ_64K;
+		default:
+			return 0;
+		}
+	}
+
+	return 0;
+}
+
 static void *get_first_shared_section_addr(struct panthor_device *ptdev)
 {
 	struct panthor_fw_section_mem *mem;
@@ -347,6 +533,55 @@ panthor_fw_get_glb_iface(struct panthor_device *ptdev)
 	return &ptdev->fw->iface.global;
 }
 
+u32 panthor_fw_get_num_groups(struct panthor_device *ptdev)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	u32 group_num = MAX_CSGS;
+
+	if (fw_type == 1) {
+		const struct panthor_fw_global_control_iface *control =
+			ptdev->fw->iface.global.control;
+		group_num = control->group_num;
+	} else if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control =
+			ptdev->fw->iface.global.control;
+		group_num = control->group_num;
+	}
+
+	return group_num;
+}
+
+u32 panthor_fw_get_num_streams(struct panthor_device *ptdev)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 1) {
+		struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, 0);
+		return csg_iface->control->stream_num;
+	} else if (fw_type == 2) {
+		struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
+		const struct panthor_fw_global_control_iface_v2 *control = glb_iface->control;
+		return control->stream_num;
+	}
+
+	return MAX_CS_PER_CSG;
+}
+
+u32 panthor_fw_get_cs_num_sbs(struct panthor_device *ptdev)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 1) {
+		struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, 0, 0);
+		return CS_FEATURES_SCOREBOARDS(cs_iface->control->features);
+	} else if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control = ptdev->fw->iface.global.control;
+		return CS_FEATURES_SCOREBOARDS(control->cs_features);
+	}
+
+	return 0;
+}
+
 /**
  * panthor_fw_get_csg_iface() - Get a command stream group slot interface
  * @ptdev: Device.
@@ -357,14 +592,15 @@ panthor_fw_get_glb_iface(struct panthor_device *ptdev)
 struct panthor_fw_csg_iface *
 panthor_fw_get_csg_iface(struct panthor_device *ptdev, u32 csg_slot)
 {
+	u32 num_groups = panthor_fw_get_num_groups(ptdev);
 	struct panthor_fw_csg_iface *csg_iface;
 	unsigned long csg_handle = csg_slot;
 
-	if (drm_WARN_ON(&ptdev->base, csg_slot >= MAX_CSGS))
+	if (drm_WARN_ON(&ptdev->base, csg_slot >= num_groups))
 		return NULL;
 
 	xa_lock(&ptdev->fw->iface.groups);
-	csg_iface = xa_find(&ptdev->fw->iface.groups, &csg_handle, MAX_CSGS, GROUP_REGISTERED);
+	csg_iface = xa_find(&ptdev->fw->iface.groups, &csg_handle, num_groups, GROUP_REGISTERED);
 	xa_unlock(&ptdev->fw->iface.groups);
 	return csg_iface;
 }
@@ -382,12 +618,16 @@ panthor_fw_get_cs_iface(struct panthor_device *ptdev, u32 csg_slot, u32 cs_slot)
 {
 	struct panthor_fw_cs_iface *cs_iface;
 	unsigned long cs_handle, max_ifaces;
+	u32 num_groups, num_streams;
 
-	if (drm_WARN_ON(&ptdev->base, csg_slot >= MAX_CSGS || cs_slot >= MAX_CS_PER_CSG))
+	num_groups = panthor_fw_get_num_groups(ptdev);
+	num_streams = panthor_fw_get_num_streams(ptdev);
+
+	if (drm_WARN_ON(&ptdev->base, csg_slot >= num_groups || cs_slot >= num_streams))
 		return NULL;
 
-	cs_handle = csg_slot * MAX_CS_PER_CSG + cs_slot;
-	max_ifaces = (MAX_CSGS + 1) * MAX_CS_PER_CSG;
+	cs_handle = csg_slot * num_streams + cs_slot;
+	max_ifaces = (num_groups + 1) * num_streams;
 
 	xa_lock(&ptdev->fw->iface.streams);
 	cs_iface = xa_find(&ptdev->fw->iface.streams, &cs_handle, max_ifaces, STREAM_REGISTERED);
@@ -398,15 +638,31 @@ panthor_fw_get_cs_iface(struct panthor_device *ptdev, u32 csg_slot, u32 cs_slot)
 static bool panthor_fw_has_glb_state(struct panthor_device *ptdev)
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 1) {
+		const struct panthor_fw_global_control_iface *control =
+			glb_iface->control;
+
+		return control->version >= CSF_IFACE_VERSION(4, 1, 0);
+	}
 
-	return glb_iface->control->version >= CSF_IFACE_VERSION(4, 1, 0);
+	return true;
 }
 
 static bool panthor_fw_has_64bit_ep_req(struct panthor_device *ptdev)
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 1) {
+		const struct panthor_fw_global_control_iface *control =
+			glb_iface->control;
 
-	return glb_iface->control->version >= CSF_IFACE_VERSION(4, 0, 0);
+		return control->version >= CSF_IFACE_VERSION(4, 0, 0);
+	}
+
+	return true;
 }
 
 u64 panthor_fw_csg_endpoint_req_get(struct panthor_device *ptdev,
@@ -438,6 +694,26 @@ void panthor_fw_csg_endpoint_req_update(struct panthor_device *ptdev,
 				       lower_32_bits(mask));
 }
 
+void panthor_fw_enable_group(struct panthor_device *ptdev, u32 csg_id)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 2) {
+		struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
+		set_bit(csg_id, (unsigned long *)glb_iface->input->group_present_n);
+	}
+}
+
+void panthor_fw_disable_group(struct panthor_device *ptdev, u32 csg_id)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 2) {
+		struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
+		clear_bit(csg_id, (unsigned long *)glb_iface->input->group_present_n);
+	}
+}
+
 /**
  * panthor_fw_conv_timeout() - Convert a timeout into a cycle-count
  * @ptdev: Device.
@@ -598,21 +874,557 @@ panthor_fw_alloc_queue_iface_mem(struct panthor_device *ptdev,
 	return mem;
 }
 
+/**
+ * panthor_fw_alloc_ctx_iface() - Initialize the context specific interfaces.
+ * @ptdev: Device.
+ *
+ * Return: a zero or positive value as context ID for the interface,
+ * a negative value if an error occurs.
+ */
+int panthor_fw_alloc_ctx_iface(struct panthor_device *ptdev)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	struct panthor_fw_context *ctx;
+	u64 gpu_va, aligned_size;
+	u32 ctx_id;
+	int ret;
+
+	ctx = drmm_kzalloc(&ptdev->base, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+
+	mutex_init(&ctx->sync_buf_lock);
+	drm_mm_init(&ctx->sync_mm, 0, SZ_4G);
+
+	ret = xa_alloc(&ptdev->fw->iface.contexts, &ctx_id, ctx, XA_LIMIT(0, MAX_CTXS),
+		       GFP_KERNEL);
+	if (ret)
+		goto err_ctx_free;
+
+	if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control;
+		struct panthor_vm *fw_vm = panthor_fw_vm(ptdev);
+		struct panthor_fw_global_iface *glb_iface;
+
+		glb_iface = panthor_fw_get_glb_iface(ptdev);
+		control = glb_iface->control;
+
+		/* allocate a new context input structure */
+		gpu_va = control->ctx_input_va + control->ctx_input_stride * ctx_id;
+		aligned_size = ALIGN(control->ctx_input_size, panthor_fw_page_size(ptdev));
+		ctx->bo = panthor_kernel_bo_create(ptdev, fw_vm, aligned_size,
+						   DRM_PANTHOR_BO_NO_MMAP,
+						   DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
+						   DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
+						   true, gpu_va, "CTX input");
+		if (IS_ERR(ctx->bo)) {
+			ret = PTR_ERR(ctx->bo);
+			goto err_ctx_free_id;
+		}
+
+		ret = panthor_kernel_bo_vmap(ctx->bo);
+		if (ret)
+			goto err_ctx_map;
+
+		gpu_va = control->ctx_private_va + control->ctx_private_stride * ctx_id;
+		aligned_size = ALIGN(control->ctx_private_size, panthor_fw_page_size(ptdev));
+		ctx->priv_bo = panthor_kernel_bo_create(ptdev, fw_vm, aligned_size,
+							DRM_PANTHOR_BO_NO_MMAP,
+							DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
+							DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
+							true, gpu_va, "CTX private input");
+		if (IS_ERR(ctx->priv_bo)) {
+			ret = PTR_ERR(ctx->priv_bo);
+			goto err_ctx_map;
+		}
+
+		ret = panthor_kernel_bo_vmap(ctx->priv_bo);
+		if (ret)
+			goto err_ctx_priv_map;
+	}
+
+	xa_set_mark(&ptdev->fw->iface.contexts, ctx_id, CTX_REGISTERED);
+
+	return ctx_id;
+
+err_ctx_priv_map:
+	panthor_kernel_bo_destroy(ctx->priv_bo);
+err_ctx_map:
+	panthor_kernel_bo_destroy(ctx->bo);
+err_ctx_free_id:
+	xa_erase(&ptdev->fw->iface.contexts, ctx_id);
+err_ctx_free:
+	drm_mm_takedown(&ctx->sync_mm);
+	drmm_kfree(&ptdev->base, ctx);
+
+	return ret;
+}
+
+/**
+ * panthor_fw_free_ctx_iface() - Free the context specific interfaces.
+ * @ptdev: Device.
+ * @ctx_id: ID of the context.
+ */
+void panthor_fw_free_ctx_iface(struct panthor_device *ptdev, u32 ctx_id)
+{
+	struct panthor_fw_ctx_input_iface *ctx_input = NULL;
+	unsigned long ctx_handle = ctx_id;
+	struct panthor_fw_context *ctx;
+	int i;
+
+	xa_lock(&ptdev->fw->iface.contexts);
+	ctx = xa_find(&ptdev->fw->iface.contexts, &ctx_handle, MAX_CTXS, CTX_REGISTERED);
+	if (ctx)
+		ctx = __xa_erase(&ptdev->fw->iface.contexts, ctx_handle);
+	xa_unlock(&ptdev->fw->iface.contexts);
+
+	if (!ctx)
+		return;
+
+	if (ctx->bo)
+		ctx_input = ctx->bo->kmap;
+
+	/* ToDo: Check that there are no allocated sync nodes still in use and issue a warning */
+
+	if (ctx_input) {
+		// ToDo: this needs the actual group id of one of the groups
+		// associated with the context
+		struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, 0);
+
+		ctx_input->sync_blk_count = ctx->sync_buf_count = 0;
+
+		/* Notify FW that the sync block count has shrunk */
+		panthor_fw_toggle_reqs(csg_iface, req, ack, CSG_SAMPLE_SYNC_BLK_CNT);
+
+		for (i = 0; i < MAX_CTX_SYNC_NODES; i++)
+			ctx_input->sync_buf_n[i] = 0;
+	}
+
+	/* cleanup sync_buffers */
+	for (i = 0; i < MAX_CTX_SYNC_NODES; i++) {
+		if (ctx->sync_buffers[i]) {
+			panthor_kernel_bo_destroy(ctx->sync_buffers[i]);
+			ctx->sync_buffers[i] = NULL;
+		}
+	}
+
+	drm_mm_takedown(&ctx->sync_mm);
+	panthor_kernel_bo_destroy(ctx->priv_bo);
+	panthor_kernel_bo_destroy(ctx->bo);
+	drmm_kfree(&ptdev->base, ctx);
+}
+
+static struct panthor_fw_context *
+panthor_fw_get_ctx_iface(struct panthor_device *ptdev, u32 ctx_id)
+{
+	struct panthor_fw_context *ctx;
+	unsigned long ctx_handle = ctx_id;
+
+	xa_lock(&ptdev->fw->iface.contexts);
+	ctx = xa_find(&ptdev->fw->iface.contexts, &ctx_handle, MAX_CTXS, CTX_REGISTERED);
+	xa_unlock(&ptdev->fw->iface.contexts);
+
+	return ctx;
+}
+
+static int get_syncbuf_idx(u64 offset, size_t block_size)
+{
+	int idx = fls64((offset / block_size) + 1) - 1;
+
+	if (idx >= MAX_CTX_SYNC_NODES)
+		return -EINVAL;
+
+	return idx;
+}
+
+/**
+ * panthor_fw_alloc_ctx_syncbuf() - Allocate a context-specific sync buffer.
+ * @ptdev: Device
+ * @vm: VM for which the sync buffer is allocated.
+ * @size: size of the buffer.
+ *
+ * Newer GPU firmware uses a pool of sync blocks from where sync objects
+ * can be allocated. The blocks are of fixed sizes: each new block is
+ * double the size of the previous block, with block zero being the
+ * size of the FW page size.
+ *
+ * We use the drm_mm code to allocate addresses for sync buffers.
+ *
+ * Return: A valid pointer in case of success, an ERR_PTR() otherwise.
+ */
+struct panthor_kernel_bo *
+panthor_fw_alloc_ctx_syncbuf(struct panthor_device *ptdev,
+			     struct panthor_vm *vm,
+			     size_t size)
+{
+	struct panthor_fw_context *ctx;
+	struct panthor_vm *fw_vm = panthor_fw_vm(ptdev);
+	u32 block_size = panthor_fw_page_size(ptdev);
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	struct panthor_kernel_bo *kbo = NULL;
+	u32 ctx_id = panthor_vm_ctxid(vm);
+	struct panthor_kernel_bo *buf;
+	int ret, idx;
+
+	if (fw_type == 1) {
+		buf = panthor_kernel_bo_create(ptdev, vm, size,
+					       DRM_PANTHOR_BO_NO_MMAP,
+					       DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
+					       DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
+					       false, PANTHOR_VM_KERNEL_AUTO_VA,
+					       "Group sync objects");
+		if (IS_ERR(buf))
+			return buf;
+
+		ret = panthor_kernel_bo_vmap(buf);
+		if (ret) {
+			panthor_kernel_bo_destroy(buf);
+			return ERR_PTR(ret);
+		}
+
+		memset(buf->kmap, 0, size);
+
+		return buf;
+	} else if (fw_type != 2)
+		return ERR_PTR(-EINVAL);
+
+	ctx = panthor_fw_get_ctx_iface(ptdev, ctx_id);
+	if (!ctx)
+		return ERR_PTR(-EINVAL);
+
+	buf = kzalloc_obj(*buf);
+	if (!buf)
+		return ERR_PTR(-ENOMEM);
+
+	/* generate an offset for the sync buffer */
+	mutex_lock(&ctx->sync_buf_lock);
+	ret = drm_mm_insert_node_in_range(&ctx->sync_mm, &buf->va_node, size, 0, 0,
+					  0, SZ_4G, DRM_MM_INSERT_LOW);
+	mutex_unlock(&ctx->sync_buf_lock);
+
+	if (ret) {
+		kfree(buf);
+		drm_err(&ptdev->base, "Failed to alloc %lu address space: %d", size, ret);
+		return ERR_PTR(ret);
+	}
+
+	/* find in which bucket of sync buffers this node belongs */
+	idx = get_syncbuf_idx(buf->va_node.start, block_size);
+	if (idx < 0) {
+		ret = idx;
+		goto err_syncbuf_idx;
+	}
+
+	kbo = ctx->sync_buffers[idx];
+
+	if (!kbo) {
+		u32 buf_size = (1 << idx) * block_size;
+		struct panthor_gem_object *bo;
+
+		kbo = panthor_kernel_bo_create(ptdev, fw_vm, buf_size,
+					       DRM_PANTHOR_BO_NO_MMAP,
+					       DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
+					       DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
+					       false, PANTHOR_VM_KERNEL_AUTO_VA,
+					       "VM sync buffers");
+		if (IS_ERR(kbo)) {
+			panthor_fw_free_ctx_syncbuf(ptdev, vm, buf);
+			return ERR_CAST(kbo);
+		}
+
+		ret = panthor_kernel_bo_vmap(kbo);
+		if (ret) {
+			panthor_kernel_bo_destroy(kbo);
+			goto err_syncbuf_idx;
+		}
+
+		memset(kbo->kmap, 0, buf_size);
+		bo = to_panthor_bo(kbo->obj);
+		dma_sync_sgtable_for_device(ptdev->base.dev, bo->dmap.sgt, DMA_TO_DEVICE);
+		ctx->sync_buffers[idx] = kbo;
+
+		if (fw_type == 2) {
+			/* Update FW2.0 about the new blocks */
+			struct panthor_fw_ctx_input_iface *ctx_input = ctx->bo->kmap;
+
+			ctx_input->sync_buf_n[idx] = panthor_kernel_bo_gpuva(kbo);
+			ctx_input->sync_blk_count += (1 << idx);
+		}
+	}
+
+	buf->kmap = kbo->kmap + (buf->va_node.start - ((1UL << idx) - 1) * block_size);
+	return buf;
+
+err_syncbuf_idx:
+	panthor_fw_free_ctx_syncbuf(ptdev, vm, buf);
+	return ERR_PTR(ret);
+}
+
+/**
+ * panthor_fw_free_ctx_syncbuf() - Free a buffer used for group sync objects.
+ * @ptdev: device
+ * @ctx_id: ID of the context owning the sync buffer.
+ * @buf: Buffer object.
+ */
+void panthor_fw_free_ctx_syncbuf(struct panthor_device *ptdev,
+				 struct panthor_vm *vm,
+				 struct panthor_kernel_bo *buf)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (IS_ERR_OR_NULL(buf))
+		return;
+
+	if (fw_type == 1) {
+		panthor_kernel_bo_destroy(buf);
+	} else if (fw_type == 2) {
+		u32 ctx_id = panthor_vm_ctxid(vm);
+		struct panthor_fw_context *ctx;
+
+		ctx = panthor_fw_get_ctx_iface(ptdev, ctx_id);
+		if (!ctx)
+			return;
+
+		mutex_lock(&ctx->sync_buf_lock);
+		drm_mm_remove_node(&buf->va_node);
+		mutex_unlock(&ctx->sync_buf_lock);
+
+		// ToDo: shrink unused ctx->sync_buffers
+		kfree(buf);
+	}
+}
+
+
+/**
+ * panthor_fw_alloc_set_iface() - Initialize the set specific interfaces.
+ * @ptdev: Device.
+ *
+ * Return: A valid pointer to the allocated set if success, or an
+ * ERR_PTR() otherwise.
+ */
+static struct panthor_fw_set *
+panthor_fw_alloc_set_iface(struct panthor_device *ptdev, u32 set_id)
+{
+	const struct panthor_fw_global_control_iface_v2 *control;
+	struct panthor_vm *fw_vm = panthor_fw_vm(ptdev);
+	struct panthor_fw_global_iface *glb_iface;
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	unsigned long set_handle = set_id;
+	struct panthor_fw_set *set;
+	u64 gpu_va, aligned_size;
+	int ret;
+
+	if (fw_type != 2)
+		return ERR_PTR(-EINVAL);
+
+	if (set_id >= MAX_SETS)
+		return ERR_PTR(-EINVAL);
+
+	glb_iface = panthor_fw_get_glb_iface(ptdev);
+	control = glb_iface->control;
+
+	/* allocate a new set input structure */
+	set = drmm_kzalloc(&ptdev->base, sizeof(*set), GFP_KERNEL);
+	if (!set)
+		return ERR_PTR(-ENOMEM);
+
+	refcount_set(&set->refcount, 0);
+
+	ret = xa_err(xa_store(&ptdev->fw->iface.sets, set_handle, set, GFP_KERNEL));
+	if (ret)
+		goto err_set_free;
+
+	gpu_va = control->group_set_input_va + control->group_set_input_stride * set_id;
+	aligned_size = ALIGN(control->group_set_input_size, control->group_set_input_stride);
+	set->bo = panthor_kernel_bo_create(ptdev, fw_vm, aligned_size,
+					   DRM_PANTHOR_BO_NO_MMAP,
+					   DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
+					   DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
+					   true, gpu_va, "SET input");
+	if (IS_ERR(set->bo)) {
+		ret = PTR_ERR(set->bo);
+		goto err_set_free_id;
+	}
+
+	ret = panthor_kernel_bo_vmap(set->bo);
+	if (ret)
+		goto err_set_map;
+
+	/* allocate a new context private structure */
+	gpu_va = control->group_set_private_va + control->group_set_private_stride * set_id;
+	aligned_size = ALIGN(control->group_set_private_size, control->group_set_private_stride);
+	set->priv_bo = panthor_kernel_bo_create(ptdev, fw_vm, aligned_size,
+					   DRM_PANTHOR_BO_NO_MMAP,
+					   DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
+					   DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
+					   true, gpu_va, "SET private input");
+	if (IS_ERR(set->priv_bo)) {
+		ret = PTR_ERR(set->priv_bo);
+		goto err_set_map;
+	}
+
+	ret = panthor_kernel_bo_vmap(set->priv_bo);
+	if (ret)
+		goto err_set_priv_map;
+
+	xa_set_mark(&ptdev->fw->iface.sets, set_id, SET_REGISTERED);
+
+	return set;
+
+err_set_priv_map:
+	panthor_kernel_bo_destroy(set->priv_bo);
+err_set_map:
+	panthor_kernel_bo_destroy(set->bo);
+err_set_free_id:
+	xa_erase(&ptdev->fw->iface.sets, set_id);
+err_set_free:
+	drmm_kfree(&ptdev->base, set);
+
+	return ERR_PTR(ret);
+}
+
+/**
+ * panthor_fw_set_get() - Increment the reference count of a set.
+ * If the set does not exist, create a new one.
+ * @ptdev: Device.
+ * @set_id: ID of the set to be reference counted.
+ */
+void panthor_fw_set_get(struct panthor_device *ptdev, u32 set_id)
+{
+	unsigned long set_handle = set_id;
+	struct panthor_fw_set *set;
+
+	set = xa_load(&ptdev->fw->iface.sets, set_handle);
+	if (!set) {
+		set = panthor_fw_alloc_set_iface(ptdev, set_id);
+		if (IS_ERR(set))
+			return;
+		refcount_set(&set->refcount, 1);
+	} else
+		refcount_inc(&set->refcount);
+}
+
+/**
+ * panthor_fw_set_put() - Decrement the reference count of a set.
+ * If the reference count reaches zero, free the set.
+ * @ptdev: Device.
+ * @set_id: ID of the set to be dereferenced.
+ */
+void panthor_fw_set_put(struct panthor_device *ptdev, u32 set_id)
+{
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	unsigned long set_handle = set_id;
+	struct panthor_fw_set *set;
+
+	if (fw_type != 2)
+		return;
+
+	xa_lock(&ptdev->fw->iface.sets);
+	set = xa_find(&ptdev->fw->iface.sets, &set_handle, MAX_SETS, SET_REGISTERED);
+	if (set && (refcount_read(&set->refcount) == 1))
+		set = __xa_erase(&ptdev->fw->iface.sets, set_handle);
+	xa_unlock(&ptdev->fw->iface.sets);
+
+	if (set && refcount_dec_and_test(&set->refcount)) {
+		panthor_kernel_bo_destroy(set->priv_bo);
+		panthor_kernel_bo_destroy(set->bo);
+	}
+}
+
+/**
+ * panthor_fw_get_csg_suspend_buffer() - Return the GPU VA and size for a suspend buffer
+ * @ptdev: Device.
+ * @csg_slot: Command stream group ID.
+ * @protected: true if the suspend buffer is used for groups using protected memory.
+ * @hw: true if the suspend buffer is for HW private data.
+ * @gpu_va: Address of the corresponding suspend buffer, filled on return
+ * @size: size of the suspend buffer, filled on return.
+ *
+ * Return: zero if no error, a negative value otherwise
+ */
+int panthor_fw_get_csg_suspend_buffer(struct panthor_device *ptdev, u32 csg_slot,
+				      bool protected, bool hw, u64 *gpu_va, u32 *size)
+{
+	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, csg_slot);
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (!gpu_va || !size)
+		return -EINVAL;
+
+	*gpu_va = PANTHOR_VM_KERNEL_AUTO_VA;
+
+	if (fw_type == 1) {
+		if (hw)
+			return -EINVAL;
+
+		if (protected)
+			*size = csg_iface->control->protm_suspend_size;
+		else
+			*size = csg_iface->control->suspend_size;
+	} else if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control;
+		u32 stride;
+
+		control = ptdev->fw->iface.global.control;
+		if (protected) {
+			if (hw) {
+				*size = control->group_prot_private_hw_size;
+				stride = control->group_prot_private_hw_stride;
+				*gpu_va = control->group_prot_private_hw_va;
+			} else {
+				*size = control->group_prot_private_size;
+				stride = control->group_prot_private_stride;
+				*gpu_va = control->group_prot_private_va;
+			}
+		} else {
+			if (hw) {
+				*size = control->group_private_hw_size;
+				stride = control->group_private_hw_stride;
+				*gpu_va = control->group_private_hw_va;
+			} else {
+				*size = control->group_private_size;
+				stride = control->group_private_stride;
+				*gpu_va = control->group_private_va;
+			}
+		}
+
+		*gpu_va += csg_slot * stride;
+	}
+
+	return 0;
+}
+
 /**
  * panthor_fw_alloc_suspend_buf_mem() - Allocate a suspend buffer for a command stream group.
  * @ptdev: Device.
+ * @gpuva: Address in the FW VA for the buffer, PANTHOR_VM_KERNEL_AUTO_VA for auto allocation
  * @size: Size of the suspend buffer.
  *
  * Return: A valid pointer in case of success, an ERR_PTR() otherwise.
  */
 struct panthor_kernel_bo *
-panthor_fw_alloc_suspend_buf_mem(struct panthor_device *ptdev, size_t size)
+panthor_fw_alloc_suspend_buf_mem(struct panthor_device *ptdev, u64 gpu_va, size_t size)
 {
-	return panthor_kernel_bo_create(ptdev, panthor_fw_vm(ptdev), size,
+	bool skip = (gpu_va != PANTHOR_VM_KERNEL_AUTO_VA);
+	struct panthor_kernel_bo *mem;
+	int ret;
+
+	mem = panthor_kernel_bo_create(ptdev, panthor_fw_vm(ptdev), size,
 					DRM_PANTHOR_BO_NO_MMAP,
-					DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC,
-					false, PANTHOR_VM_KERNEL_AUTO_VA,
-					"FW suspend buffer");
+					DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
+					DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
+					skip, gpu_va, "FW suspend buffer");
+
+	if (IS_ERR(mem))
+		return mem;
+
+	ret = panthor_kernel_bo_vmap(mem);
+	if (ret) {
+		panthor_kernel_bo_destroy(mem);
+		return ERR_PTR(ret);
+	}
+
+	return mem;
 }
 
 static int panthor_fw_load_section_entry(struct panthor_device *ptdev,
@@ -919,7 +1731,10 @@ static int panthor_fw_load(struct panthor_device *ptdev)
 	const struct firmware *fw = NULL;
 	struct panthor_fw_binary_iter iter = {};
 	struct panthor_fw_binary_hdr hdr;
+	struct panthor_fw_binary_hdr_v2 hdr_v2;
+	struct panthor_fw_binary_info *fw_info = &ptdev->fw->fw_info;
 	char fw_path[128];
+	u32 fw_hdr_size;
 	int ret;
 
 	snprintf(fw_path, sizeof(fw_path), "arm/mali/arch%d.%d/%s",
@@ -946,22 +1761,63 @@ static int panthor_fw_load(struct panthor_device *ptdev)
 		goto out;
 	}
 
-	if (hdr.major != CSF_FW_BINARY_HEADER_MAJOR_MAX) {
+	if (hdr.major > CSF_FW_BINARY_HEADER_MAJOR_MAX) {
 		ret = -EINVAL;
 		drm_err(&ptdev->base, "Unsupported firmware binary header version %d.%d (expected %d.x)\n",
 			hdr.major, hdr.minor, CSF_FW_BINARY_HEADER_MAJOR_MAX);
 		goto out;
 	}
 
-	if (hdr.size > iter.size) {
-		ret = -EINVAL;
-		drm_err(&ptdev->base, "Firmware image is truncated\n");
-		goto out;
+	if (!hdr.major) {
+		/* Old (v1) firmware header) */
+		if (hdr.size > iter.size) {
+			ret = -EINVAL;
+			drm_err(&ptdev->base, "Firmware image is truncated\n");
+			goto out;
+		}
+
+		iter.size = hdr.size;
+		fw_hdr_size = hdr.size;
+		/* fill in the fw_info data manually */
+		fw_info->fw_type = 1;
+		fw_info->fw_rev_major = hdr.major;
+		fw_info->fw_rev_minor = hdr.minor;
+		fw_info->hw_spec_major = ptdev->gpu_id.arch_major;
+		fw_info->hw_spec_minor = ptdev->gpu_id.arch_minor;
+	} else if (hdr.major == 1) {
+		/* New (v2) firmware header */
+		struct panthor_fw_binary_iter ver_iter;
+
+		memcpy(&hdr_v2, &hdr, sizeof(hdr_v2));   /* hdr_v2 is smaller than hdr */
+
+		if (!FW_HDR_IFACE_COMPAT(hdr_v2.iface_compat)) {
+			drm_err(&ptdev->base, "Incompatible firmware header\n");
+			ret = -EINVAL;
+			goto out;
+		}
+
+		/* point the iterator at the FW binary info data */
+		iter.offset = hdr_v2.version_offset;
+
+		ret = panthor_fw_binary_sub_iter_init(ptdev, &iter, &ver_iter, sizeof(*fw_info));
+		ret = (ret == 0) ? panthor_fw_binary_iter_read(ptdev, &ver_iter,
+							       fw_info, sizeof(*fw_info)) : ret;
+		if (ret) {
+			drm_err(&ptdev->base, "Failed to read FW binary info\n");
+			goto out;
+		}
+		/* point iterator offset at the end of the new header */
+		iter.offset = sizeof(hdr_v2);
+
+		fw_hdr_size = hdr_v2.end_offset;
 	}
 
-	iter.size = hdr.size;
+	drm_info(&ptdev->base, "Found firmware header v%d.%d, IF %d.%d.%d (rev %d.%d) for arch%d.%d.%d\n",
+		 hdr.major, hdr.minor, FW_IFACE_COMPAT_GENERATION(fw_info), FW_IFACE_MAJOR(fw_info),
+		 FW_IFACE_MINOR(fw_info), fw_info->fw_rev_major, fw_info->fw_rev_minor,
+		 fw_info->hw_spec_major, fw_info->hw_spec_minor, fw_info->hw_spec_patch);
 
-	while (iter.offset < hdr.size) {
+	while (iter.offset < fw_hdr_size) {
 		ret = panthor_fw_load_entry(ptdev, fw, &iter);
 		if (ret)
 			goto out;
@@ -1026,7 +1882,7 @@ static void *iface_fw_to_cpu_addr(struct panthor_device *ptdev, u32 mcu_va, size
 
 		if (!addr && (section->flags & CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC)) {
 			/* allocate a new memory chunk for the dynamic sections */
-			size_t align_size = ALIGN(size, panthor_vm_page_size(panthor_fw_vm(ptdev)));
+			size_t align_size = ALIGN(size, panthor_fw_page_size(ptdev));
 
 			mem = kzalloc_obj(*mem);
 			if (!mem)
@@ -1067,49 +1923,65 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, csg_idx);
 	struct panthor_fw_cs_iface *cs_iface;
 	u64 shared_section_sz = get_first_shared_section_size(ptdev);
-	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
-			   ((u64)csg_idx * glb_iface->control->group_stride) +
-			   CSF_STREAM_CONTROL_OFFSET +
-			   ((u64)cs_idx * csg_iface->control->stream_stride);
-	u32 idx;
+	unsigned int stream_num = MAX_CS_PER_CSG;
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	u32 idx, reg_count;
 	int ret;
 
-	if (iface_offset > shared_section_sz ||
-	    sizeof(*cs_iface->control) > shared_section_sz - iface_offset)
-		return -EINVAL;
-
 	cs_iface = drmm_kzalloc(&ptdev->base, sizeof(*cs_iface), GFP_KERNEL);
 	if (!cs_iface)
 		return -ENOMEM;
 
 	spin_lock_init(&cs_iface->lock);
-	cs_iface->control = get_first_shared_section_addr(ptdev) + iface_offset;
-	cs_iface->input = iface_fw_to_cpu_addr(ptdev, cs_iface->control->input_va,
-					       sizeof(*cs_iface->input));
-	cs_iface->output = iface_fw_to_cpu_addr(ptdev, cs_iface->control->output_va,
-						sizeof(*cs_iface->output));
+
+	if (fw_type == 1) {
+		const struct panthor_fw_global_control_iface *control = glb_iface->control;
+		u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
+				   ((u64)csg_idx * control->group_stride) +
+				   CSF_STREAM_CONTROL_OFFSET +
+				   ((u64)cs_idx * csg_iface->control->stream_stride);
+
+		if (iface_offset > shared_section_sz ||
+		    sizeof(*cs_iface->control) > shared_section_sz - iface_offset)
+			return -EINVAL;
+
+		cs_iface->control = get_first_shared_section_addr(ptdev) + iface_offset;
+		cs_iface->input = iface_fw_to_cpu_addr(ptdev, cs_iface->control->input_va,
+						       sizeof(*cs_iface->input));
+		cs_iface->output = iface_fw_to_cpu_addr(ptdev, cs_iface->control->output_va,
+							sizeof(*cs_iface->output));
+		stream_num = csg_iface->control->stream_num;
+		reg_count = CS_FEATURES_WORK_REGS(cs_iface->control->features);
+
+		if (csg_idx >= 0 && cs_idx > 0) {
+			struct panthor_fw_cs_iface *first_cs_iface =
+				panthor_fw_get_cs_iface(ptdev, 0, 0);
+
+			if (cs_iface->control->features != first_cs_iface->control->features) {
+				drm_err(&ptdev->base, "Expecting identical CS slots");
+				return -EINVAL;
+			}
+		}
+	} else if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control = glb_iface->control;
+		cs_iface->input = &csg_iface->input->cs_input_block_n[cs_idx];
+		cs_iface->output = &csg_iface->output->cs_output_block_n[cs_idx];
+		stream_num = control->stream_num;
+		reg_count = CS_FEATURES_WORK_REGS(control->cs_features);
+	}
 
 	if (!cs_iface->input || !cs_iface->output) {
 		drm_err(&ptdev->base, "Invalid stream control interface input/output VA");
 		return -EINVAL;
 	}
 
-	if (csg_idx >= 0 && cs_idx > 0) {
-		struct panthor_fw_cs_iface *first_cs_iface =
-			panthor_fw_get_cs_iface(ptdev, 0, 0);
-
-		if (cs_iface->control->features != first_cs_iface->control->features) {
-			drm_err(&ptdev->base, "Expecting identical CS slots");
-			return -EINVAL;
-		}
-	} else {
-		u32 reg_count = CS_FEATURES_WORK_REGS(cs_iface->control->features);
-
+	if (cs_idx == 0) {
+		/* first interface */
 		ptdev->csif_info.cs_reg_count = reg_count;
 		ptdev->csif_info.unpreserved_cs_reg_count = CSF_UNPRESERVED_REG_COUNT;
 	}
 
-	idx = csg_idx * MAX_CS_PER_CSG + cs_idx;
+	idx = csg_idx * stream_num + cs_idx;
 	ret = xa_err(xa_store(&ptdev->fw->iface.streams, idx, cs_iface, GFP_KERNEL));
 	if (ret)
 		return ret;
@@ -1138,13 +2010,11 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
 	struct panthor_fw_csg_iface *csg_iface;
 	u64 shared_section_sz = get_first_shared_section_size(ptdev);
-	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
-			   ((u64)csg_idx * glb_iface->control->group_stride);
-	unsigned int i;
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	u32 i, num_streams, num_groups = panthor_fw_get_num_groups(ptdev);
 	int ret;
 
-	if (iface_offset > shared_section_sz ||
-	    sizeof(*csg_iface->control) > shared_section_sz - iface_offset)
+	if (csg_idx > num_groups)
 		return -EINVAL;
 
 	csg_iface = drmm_kzalloc(&ptdev->base, sizeof(*csg_iface), GFP_KERNEL);
@@ -1152,14 +2022,54 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 		return -ENOMEM;
 
 	spin_lock_init(&csg_iface->lock);
-	csg_iface->control = get_first_shared_section_addr(ptdev) + iface_offset;
-	csg_iface->input = iface_fw_to_cpu_addr(ptdev, csg_iface->control->input_va,
-						sizeof(*csg_iface->input));
-	csg_iface->output = iface_fw_to_cpu_addr(ptdev, csg_iface->control->output_va,
-						 sizeof(*csg_iface->output));
-
-	if (csg_iface->control->stream_num < MIN_CS_PER_CSG ||
-	    csg_iface->control->stream_num > MAX_CS_PER_CSG)
+
+	if (fw_type == 1) {
+		const struct panthor_fw_global_control_iface *control = glb_iface->control;
+		u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
+				   ((u64)csg_idx * control->group_stride);
+
+		if (iface_offset > shared_section_sz ||
+		    sizeof(*csg_iface->control) > shared_section_sz - iface_offset)
+			return -EINVAL;
+
+		csg_iface->control = get_first_shared_section_addr(ptdev) + iface_offset;
+		csg_iface->input = iface_fw_to_cpu_addr(ptdev, csg_iface->control->input_va,
+							sizeof(*csg_iface->input));
+		csg_iface->output = iface_fw_to_cpu_addr(ptdev, csg_iface->control->output_va,
+							 sizeof(*csg_iface->output));
+		num_streams = csg_iface->control->stream_num;
+
+		if (csg_idx > 0) {
+			struct panthor_fw_csg_iface *first_csg_iface =
+				panthor_fw_get_csg_iface(ptdev, 0);
+
+			if (!compare_csg(first_csg_iface->control, csg_iface->control)) {
+				drm_err(&ptdev->base, "Expecting identical CSG slots");
+				return -EINVAL;
+			}
+		}
+	} else if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control = glb_iface->control;
+		csg_iface->input = iface_fw_to_cpu_addr(ptdev,
+							control->group_input_va +
+							(csg_idx * control->group_input_stride),
+							control->group_input_size);
+		csg_iface->output = iface_fw_to_cpu_addr(ptdev,
+							 control->group_output_va +
+							 (csg_idx * control->group_output_stride),
+							 control->group_output_size);
+		csg_iface->csg_user_input = iface_fw_to_cpu_addr(ptdev,
+								 control->group_user_input_va +
+								 (csg_idx * control->group_user_input_stride),
+								 control->group_user_input_size);
+		csg_iface->csg_user_output = iface_fw_to_cpu_addr(ptdev,
+								  control->group_user_output_va +
+								  (csg_idx * control->group_user_output_stride),
+								  control->group_user_output_size);
+		num_streams = control->stream_num;
+	}
+
+	if (num_streams < MIN_CS_PER_CSG || num_streams > MAX_CS_PER_CSG)
 		return -EINVAL;
 
 	if (!csg_iface->input || !csg_iface->output) {
@@ -1167,14 +2077,9 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 		return -EINVAL;
 	}
 
-	if (csg_idx > 0) {
-		struct panthor_fw_csg_iface *first_csg_iface =
-			panthor_fw_get_csg_iface(ptdev, 0);
-
-		if (!compare_csg(first_csg_iface->control, csg_iface->control)) {
-			drm_err(&ptdev->base, "Expecting identical CSG slots");
-			return -EINVAL;
-		}
+	if (fw_type == 2 && (!csg_iface->csg_user_input || !csg_iface->csg_user_output)) {
+		drm_err(&ptdev->base, "Invalid group user interface input/output VA");
+		return -EINVAL;
 	}
 
 	ret = xa_err(xa_store(&ptdev->fw->iface.groups, csg_idx, csg_iface, GFP_KERNEL));
@@ -1182,7 +2087,7 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 		return ret;
 	xa_set_mark(&ptdev->fw->iface.groups, csg_idx, GROUP_REGISTERED);
 
-	for (i = 0; i < csg_iface->control->stream_num; i++) {
+	for (i = 0; i < num_streams; i++) {
 		int ret = panthor_init_cs_iface(ptdev, csg_idx, i);
 
 		if (ret)
@@ -1195,61 +2100,130 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 static u32 panthor_get_instr_features(struct panthor_device *ptdev)
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	u64 version;
+	u32 features;
+
+	if (fw_type == 1) {
+		const struct panthor_fw_global_control_iface *control = glb_iface->control;
+		version = control->version;
+		features = control->instr_features;
+	} else if (fw_type == 2) {
+		const struct panthor_fw_global_control_iface_v2 *control = glb_iface->control;
+		version = control->version;
+		features = control->instr_features;
+	}
 
-	if (glb_iface->control->version < CSF_IFACE_VERSION(1, 1, 0))
+	if (version < CSF_IFACE_VERSION(1, 1, 0))
 		return 0;
 
-	return glb_iface->control->instr_features;
+	return features;
+}
+
+static int panthor_fw_get_ifaces_version(struct panthor_device *ptdev)
+{
+	u32 version;
+	void *shared_section_addr = get_first_shared_section_addr(ptdev);
+
+	if (!shared_section_addr)
+		return -EINVAL;
+
+	version = gpu_read(shared_section_addr, 0);
+	if (!version) {
+		drm_err(&ptdev->base, "Firmware version is 0. Firmware may have failed to boot");
+		return -EINVAL;
+	}
+
+	return CSF_IFACE_VERSION_NEW_IFACE(version);
 }
 
 static int panthor_fw_init_ifaces(struct panthor_device *ptdev)
 {
-	struct panthor_fw_global_iface *glb_iface = &ptdev->fw->iface.global;
+	struct panthor_fw_global_iface *glb_iface;
+	struct panthor_fw_iface *fw_iface = &ptdev->fw->iface;
+	int if_version = panthor_fw_get_ifaces_version(ptdev);
 	u64 shared_section_sz = get_first_shared_section_size(ptdev);
 	unsigned int i;
 
-	if (!get_first_shared_section_addr(ptdev))
-		return -EINVAL;
+	if (if_version < 0)
+		return if_version;
 
 	if (sizeof(*glb_iface->control) > shared_section_sz)
 		return -EINVAL;
 
+	glb_iface = &fw_iface->global;
 	spin_lock_init(&glb_iface->lock);
 	glb_iface->control = get_first_shared_section_addr(ptdev);
 
-	if (!glb_iface->control->version) {
-		drm_err(&ptdev->base, "Firmware version is 0. Firmware may have failed to boot");
-		return -EINVAL;
-	}
+	if (if_version == 0) {
+		/* Legacy firmware */
+		const struct panthor_fw_global_control_iface *control = glb_iface->control;
 
-	glb_iface->input = iface_fw_to_cpu_addr(ptdev, glb_iface->control->input_va,
-						sizeof(*glb_iface->input));
-	glb_iface->output = iface_fw_to_cpu_addr(ptdev, glb_iface->control->output_va,
-						 sizeof(*glb_iface->output));
-	if (!glb_iface->input || !glb_iface->output) {
-		drm_err(&ptdev->base, "Invalid global control interface input/output VA");
-		return -EINVAL;
-	}
+		drm_info(&ptdev->base, "CSF FW using interface v%d.%d.%d, Features %#x Instrumentation features %#x",
+			 CSF_IFACE_VERSION_MAJOR(control->version),
+			 CSF_IFACE_VERSION_MINOR(control->version),
+			 CSF_IFACE_VERSION_PATCH(control->version),
+			 control->features,
+			 panthor_get_instr_features(ptdev));
 
-	if (glb_iface->control->group_num > MAX_CSGS ||
-	    glb_iface->control->group_num < MIN_CSGS) {
-		drm_err(&ptdev->base, "Invalid number of control groups");
-		return -EINVAL;
-	}
+		glb_iface->input = iface_fw_to_cpu_addr(ptdev, control->input_va,
+							sizeof(*glb_iface->input));
+		glb_iface->output = iface_fw_to_cpu_addr(ptdev, control->output_va,
+							 sizeof(*glb_iface->output));
+
+		if (!glb_iface->input || !glb_iface->output) {
+			drm_err(&ptdev->base, "Invalid global control interface input/output VA");
+			return -EINVAL;
+		}
 
-	for (i = 0; i < glb_iface->control->group_num; i++) {
-		int ret = panthor_init_csg_iface(ptdev, i);
+		if (control->group_num > MAX_CSGS ||
+		    control->group_num < MIN_CSGS) {
+			drm_err(&ptdev->base, "Invalid number of control groups");
+			return -EINVAL;
+		}
 
-		if (ret)
-			return ret;
+		for (i = 0; i < control->group_num; i++) {
+			int ret = panthor_init_csg_iface(ptdev, i);
+
+			if (ret)
+				return ret;
+		}
+	} else if (if_version == 1) {
+		/* FW2.0 */
+		const struct panthor_fw_global_control_iface_v2 *control = glb_iface->control;
+
+		drm_info(&ptdev->base, "CSF FW type %llu using interface v%llu.%llu.%llu, Features %#x Instrumentation features %#x",
+			 CSF_IFACE_VERSION_MAJOR(control->version),
+			 CSF_IFACE_VERSION_MINOR(control->version),
+			 CSF_IFACE_VERSION_PATCH(control->version),
+			 CSF_IFACE_VERSION_FW_TYPE(control->version),
+			 control->features,
+			 panthor_get_instr_features(ptdev));
+
+		glb_iface->input = iface_fw_to_cpu_addr(ptdev, control->input_va,
+							control->input_size);
+		glb_iface->output = iface_fw_to_cpu_addr(ptdev, control->output_va,
+							 control->output_size);
+		glb_iface->user_output = iface_fw_to_cpu_addr(ptdev, control->user_output_va,
+							      control->user_output_size);
+		/* ToDo: Set interface needs a new uAPI to manage. For now we use only one set */
+		glb_iface->set_input = iface_fw_to_cpu_addr(ptdev, control->group_set_input_va,
+							    control->group_set_input_size);
+
+		if (!glb_iface->input || !glb_iface->output || !glb_iface->set_input) {
+			drm_err(&ptdev->base, "Invalid global input/output/set_input VAs");
+			return -EINVAL;
+		}
+
+		/* we only instantiate MAX_CSGS for now */
+		for (i = 0; i < MAX_CSGS; i++) {
+			int ret = panthor_init_csg_iface(ptdev, i);
+
+			if (ret)
+				return ret;
+		}
 	}
 
-	drm_info(&ptdev->base, "CSF FW using interface v%d.%d.%d, Features %#x Instrumentation features %#x",
-		 CSF_IFACE_VERSION_MAJOR(glb_iface->control->version),
-		 CSF_IFACE_VERSION_MINOR(glb_iface->control->version),
-		 CSF_IFACE_VERSION_PATCH(glb_iface->control->version),
-		 glb_iface->control->features,
-		 panthor_get_instr_features(ptdev));
 	return 0;
 }
 
@@ -1329,16 +2303,16 @@ static int panthor_fw_start(struct panthor_device *ptdev)
 	struct panthor_fw *fw = ptdev->fw;
 	bool timedout = false;
 
-	ptdev->fw->booted = false;
-	panthor_irq_enable_events(&ptdev->fw->irq, ~0);
-	panthor_irq_resume(&ptdev->fw->irq);
+	fw->booted = false;
+	panthor_irq_enable_events(&fw->irq, ~0);
+	panthor_irq_resume(&fw->irq);
 	gpu_write(fw->iomem, MCU_CONTROL, MCU_CONTROL_AUTO);
 
-	if (!wait_event_timeout(ptdev->fw->req_waitqueue,
-				(ptdev->fw->booted ||
+	if (!wait_event_timeout(fw->req_waitqueue,
+				(fw->booted ||
 				 !panthor_aw_has_gpu_access(ptdev)),
 				msecs_to_jiffies(1000))) {
-		if (!ptdev->fw->booted && panthor_aw_has_gpu_access(ptdev) &&
+		if (!fw->booted && panthor_aw_has_gpu_access(ptdev) &&
 		    !(gpu_read(fw->irq.iomem, INT_STAT) & JOB_INT_GLOBAL_IF))
 			timedout = true;
 	}
@@ -1528,6 +2502,11 @@ void panthor_fw_unplug(struct panthor_device *ptdev)
 			panthor_vm_free_va(panthor_fw_vm(ptdev), &section->va_range);
 	}
 
+	xa_destroy(&ptdev->fw->iface.streams);
+	xa_destroy(&ptdev->fw->iface.groups);
+	xa_destroy(&ptdev->fw->iface.contexts);
+	xa_destroy(&ptdev->fw->iface.sets);
+
 	/* We intentionally don't call panthor_vm_idle() and let
 	 * panthor_mmu_unplug() release the AS we acquired with
 	 * panthor_vm_active() so we don't have to track the VM active/idle
@@ -1653,17 +2632,31 @@ void panthor_fw_ring_doorbell(struct panthor_device *ptdev, u32 doorbell_id)
 /**
  * panthor_fw_ring_csg_doorbells() - Ring command stream group doorbells.
  * @ptdev: Device.
- * @csg_mask: Bitmask encoding the command stream group doorbells to ring.
+ * @csg_id: ID of the command stream group doorbell to ring.
  *
  * This function is toggling bits in the doorbell_req and ringing the
  * global doorbell. It doesn't require a user doorbell to be attached to
  * the group.
  */
-void panthor_fw_ring_csg_doorbells(struct panthor_device *ptdev, u32 csg_mask)
+void panthor_fw_ring_csg_doorbells(struct panthor_device *ptdev, u32 csg_id)
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
-
-	panthor_fw_toggle_reqs(glb_iface, doorbell_req, doorbell_ack, csg_mask);
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
+	if (fw_type == 1)
+		panthor_fw_toggle_reqs(glb_iface, doorbell_req, doorbell_ack, BIT(csg_id));
+	else if (fw_type == 2) {
+		u32 csg_db_block = csg_id >> 6;
+		u32 csg_db_bit = csg_id % 64;
+
+		panthor_fw_toggle_reqs64(glb_iface, group_doorbell_req_n[csg_db_block],
+					 group_doorbell_ack_n[csg_db_block], BIT(csg_db_bit));
+		if ((glb_iface->input->group_doorbell_blk_req & BIT(csg_db_block)) ==
+		    (glb_iface->output->group_doorbell_blk_ack & BIT(csg_db_block))) {
+			panthor_fw_toggle_reqs64(glb_iface, group_doorbell_blk_req,
+						 group_doorbell_blk_ack, BIT(csg_db_block));
+		}
+	}
 	panthor_fw_ring_doorbell(ptdev, CSF_GLB_DOORBELL_ID);
 }
 
@@ -1713,6 +2706,8 @@ int panthor_fw_init(struct panthor_device *ptdev)
 	INIT_DELAYED_WORK(&fw->watchdog.ping_work, panthor_fw_ping_work);
 	xa_init_flags(&fw->iface.groups, XA_FLAGS_ALLOC);
 	xa_init_flags(&fw->iface.streams, XA_FLAGS_ALLOC);
+	xa_init_flags(&fw->iface.contexts, XA_FLAGS_ALLOC);
+	xa_init_flags(&fw->iface.sets, XA_FLAGS_ALLOC);
 
 	irq = platform_get_irq_byname(to_platform_device(ptdev->base.dev), "job");
 	if (irq <= 0)
@@ -1754,14 +2749,11 @@ int panthor_fw_init(struct panthor_device *ptdev)
 
 	ret = panthor_fw_init_ifaces(ptdev);
 	if (ret)
-		goto err_destroy_ifaces;
+		goto err_unplug_fw;
 
 	panthor_fw_init_global_iface(ptdev);
 	return 0;
 
-err_destroy_ifaces:
-	xa_destroy(&ptdev->fw->iface.streams);
-	xa_destroy(&ptdev->fw->iface.groups);
 err_unplug_fw:
 	panthor_fw_unplug(ptdev);
 	return ret;
diff --git a/drivers/gpu/drm/panthor/panthor_fw.h b/drivers/gpu/drm/panthor/panthor_fw.h
index a99a9b6f4825c..90a30817cb92e 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.h
+++ b/drivers/gpu/drm/panthor/panthor_fw.h
@@ -5,6 +5,7 @@
 #define __PANTHOR_MCU_H__
 
 #include <linux/types.h>
+#include <linux/spinlock.h>
 
 struct panthor_device;
 struct panthor_kernel_bo;
@@ -28,6 +29,7 @@ struct panthor_fw_cs_control_iface {
 #define CS_FEATURES_COMPUTE			BIT(16)
 #define CS_FEATURES_FRAGMENT			BIT(17)
 #define CS_FEATURES_TILER			BIT(18)
+#define CS_FEATURES_NEURAL			BIT(19)
 	u32 features;
 	u32 input_va;
 	u32 output_va;
@@ -60,7 +62,7 @@ struct panthor_fw_cs_input_iface {
 
 #define CS_CONFIG_PRIORITY(x)			((x) & GENMASK(3, 0))
 #define CS_CONFIG_DOORBELL(x)			(((x) << 8) & GENMASK(15, 8))
-	u32 config;
+	u32 config;			/* deprecated in FW2.0 */
 	u32 reserved1;
 	u32 ack_irq_mask;
 	u64 ringbuf_base;
@@ -68,8 +70,8 @@ struct panthor_fw_cs_input_iface {
 	u32 reserved2;
 	u64 heap_start;
 	u64 heap_end;
-	u64 ringbuf_input;
-	u64 ringbuf_output;
+	u64 ringbuf_input;		/* deprecated in FW2.0 */
+	u64 ringbuf_output;		/* deprecated in FW2.0 */
 	u32 instr_config;
 	u32 instrbuf_size;
 	u64 instrbuf_base;
@@ -96,7 +98,7 @@ struct panthor_fw_cs_output_iface {
 	u32 status_req_resource;
 	u64 status_wait_sync_ptr;
 	u32 status_wait_sync_value;
-	u32 status_scoreboards;
+	u32 status_scoreboards;		/* swapped with status_wait_sync_value_hi in FW2.0 */
 
 #define CS_STATUS_BLOCKED_REASON_UNBLOCKED	0
 #define CS_STATUS_BLOCKED_REASON_SB_WAIT	1
@@ -107,7 +109,7 @@ struct panthor_fw_cs_output_iface {
 #define CS_STATUS_BLOCKED_REASON_FLUSH		6
 #define CS_STATUS_BLOCKED_REASON_MASK		GENMASK(3, 0)
 	u32 status_blocked_reason;
-	u32 status_wait_sync_value_hi;
+	u32 status_wait_sync_value_hi;	/* swapped with status_scoreboards in FW2.0 */
 	u32 reserved2[6];
 
 #define CS_EXCEPTION_TYPE(x)			((x) & GENMASK(7, 0))
@@ -116,12 +118,23 @@ struct panthor_fw_cs_output_iface {
 	u32 fatal;
 	u64 fault_info;
 	u64 fatal_info;
-	u32 reserved3[10];
+	u32 reserved3[2];
+	/* Added in FW2.0 */
+	u32 fault_trace_id0;
+	u32 fault_trace_id1;
+	u32 fault_trace_task;
+	u32 reserved4;
+	u32 fatal_trace_id0;
+	u32 fatal_trace_id1;
+	u32 fatal_trace_task;
+	u32 reserved5;
+	/* Since FW1.0 */
 	u32 heap_vt_start;
 	u32 heap_vt_end;
-	u32 reserved4;
+	u32 reserved6;
 	u32 heap_frag_end;
 	u64 heap_address;
+	u32 reserved7[10];
 };
 
 struct panthor_fw_csg_control_iface {
@@ -142,6 +155,8 @@ struct panthor_fw_csg_input_iface {
 #define CSG_STATE_RESUME			3
 #define CSG_ENDPOINT_CONFIG			BIT(4)
 #define CSG_STATUS_UPDATE			BIT(5)
+#define CSG_SAMPLE_SYNC_BLK_CNT			BIT(6)
+#define CSG_LOAD_AS				BIT(26)
 #define CSG_SYNC_UPDATE				BIT(28)
 #define CSG_IDLE				BIT(29)
 #define CSG_DOORBELL				BIT(30)
@@ -152,12 +167,16 @@ struct panthor_fw_csg_input_iface {
 #define CSG_EVT_MASK				(CSG_SYNC_UPDATE | \
 						 CSG_IDLE | \
 						 CSG_PROGRESS_TIMER_EVENT)
+#define CSG_EVT_MASK_V2				(CSG_LOAD_AS | \
+						 CSG_SYNC_UPDATE | \
+						 CSG_PROGRESS_TIMER_EVENT)
 	u32 req;
 	u32 ack_irq_mask;
 
 	u32 doorbell_req;
 	u32 cs_irq_ack;
-	u32 reserved1[4];
+	u32 reserved1[2];
+	u64 allow_neural;		/* added in FW2.0 */
 	u64 allow_compute;
 	u64 allow_fragment;
 	u32 allow_other;
@@ -172,25 +191,44 @@ struct panthor_fw_csg_input_iface {
 #define CSG_EP_REQ_PRIORITY_GET(x)		(((x) & CSG_EP_REQ_PRIORITY_MASK) >> 28)
 	u32 endpoint_req;
 	u64 endpoint_req2;
-	u64 suspend_buf;
-	u64 protm_suspend_buf;
+	u64 suspend_buf;		/* deprecated in FW2.0 */
+	u64 protm_suspend_buf;		/* deprecated in FW2.0 */
+#define CSG_CONFIG_PRIORITY(x)			((x) & GENMASK(3, 0))
+#define CSG_CONFIG_CSG_SET_ID(x)		(((x) << 4) & GENMASK(15, 4))
+#define CSG_CONFIG_CTX_ID(x)			(((x) << 16) & GENMASK(27, 16))
+#define CSG_CONFIG_NUM_CS(x)			(((x) << 28) & GENMASK(31, 28))
 	u32 config;
 	u32 iter_trace_config;
+
+	/* Added in FW2.0 */
+	u32 endpoint_task_limit;
+	u32 reserved2;
+	u64 dvs_buf;
+	u32 reserved3[37];
+	u32 host_override;
+	struct panthor_fw_cs_input_iface cs_input_block_n[8];
 };
 
 struct panthor_fw_csg_output_iface {
 	u32 ack;
-	u32 reserved1;
+	u32 empty_status;		/* defined in FW2.0 */
 	u32 doorbell_ack;
 	u32 cs_irq_req;
 	u32 status_endpoint_current;
 	u32 status_endpoint_req;
 
 #define CSG_STATUS_STATE_IS_IDLE		BIT(0)
-	u32 status_state;
-	u32 resource_dep;
+	u32 status_state;		/* deprecated in FW2.0 */
+	/* Added in FW2.0 */
+	u32 progress_timer_state;
+	u32 suspend_info;
+#define CSG_LOAD_AS_GET_ID(x)			((x) & GENMASK(3, 0))
+	u32 load_as_config;
+	u32 reserved2[54];
+	struct panthor_fw_cs_output_iface cs_output_block_n[8];
 };
 
+/* deprecated in FW2.0 */
 struct panthor_fw_global_control_iface {
 	u32 version;
 	u32 features;
@@ -222,6 +260,10 @@ struct panthor_fw_global_input_iface {
 #define   GLB_STATE_SUSPEND			3
 #define   GLB_STATE(x)				(((x) << 12) & GLB_STATE_MASK)
 #define   GLB_STATE_GET(x)			(((x) & GLB_STATE_MASK) >> 12)
+#define GLB_YIELD_ENABLE			BIT(15)
+#define GLB_CFG_EVICTION_TIMER			BIT(16)
+#define GLB_EMPTY_REPORTING_EN			BIT(18)
+#define GLB_CSG_ROTATION_ENABLE			BIT(19)
 #define GLB_INACTIVE_COMPUTE			BIT(20)
 #define GLB_INACTIVE_FRAGMENT			BIT(21)
 #define GLB_INACTIVE_TILER			BIT(22)
@@ -235,7 +277,7 @@ struct panthor_fw_global_input_iface {
 #define GLB_EVT_MASK				GENMASK(26, 20)
 	u32 req;
 	u32 ack_irq_mask;
-	u32 doorbell_req;
+	u32 doorbell_req;		/* deprecated in FW2.0 */
 	u32 reserved1;
 	u32 progress_timer;
 
@@ -244,20 +286,50 @@ struct panthor_fw_global_input_iface {
 	u32 poweroff_timer;
 	u64 core_en_mask;
 	u32 reserved2;
-	u32 perfcnt_as;
+	u32 perfcnt_as;			/* deprecated in FW2.0 */
 	u64 perfcnt_base;
 	u32 perfcnt_extract;
 	u32 reserved3[3];
+#define GLB_PERFCNT_CONFIG_SIZE(x)		((x) & GENMASK(7, 0))
+#define GLB_PERFCNT_CONFIG_SET(x)		(((x) & GENMASK(1, 0)) << 8)
+#define GLB_PERFCONT_METADATA_ENABLE		BIT(10)
 	u32 perfcnt_config;
-	u32 perfcnt_csg_select;
+	u32 perfcnt_csg_select;		/* deprecated in FW2.0 */
 	u32 perfcnt_fw_enable;
-	u32 perfcnt_csg_enable;
+	u32 perfcnt_csg_enable;		/* deprecated in FW2.0 */
 	u32 perfcnt_csf_enable;
 	u32 perfcnt_shader_enable;
 	u32 perfcnt_tiler_enable;
 	u32 perfcnt_mmu_l2_enable;
 	u32 reserved4[8];
 	u32 idle_timer;
+
+	/* Added in FW2.0 */
+#define GLB_IDLE_TIMER_CONFIG_NO_MODIFIER	BIT(0)
+#define GLB_IDLE_TIMER_CONFIG_YIELD_ON_IDLE	BIT(8)
+#define GLB_IDLE_TIMER_CONFIG_SLEEP_ON_IDLE	BIT(9)
+#define GLB_IDLE_TIMER_CONFIG_PROTM_PENDING	BIT(16)
+#define GLB_IDLE_TIMER_CONFIG_SYNC_WAIT_SYSTEM	BIT(17)
+	u32 idle_timer_config;
+	u32 poweroff_timer_config;
+	u32 reserved7;
+	u32 eviction_timer;
+	u32 eviction_timer_config;
+	u64 reserved8;
+	u32 empty_reporting_config;
+#define GLB_GROUP_ROTATION_TIMEOUT_BASE(x)	((x) & GENMASK(30, 0))
+#define GLB_GROUP_ROTATION_TIMEOUT_SOURCE(x)	((x << 31) & BIT(31))
+	u32 group_rotation_timer;
+#define GLB_GROUP_ROTATION_TIMER_CONFIG_NO_MODIFIER	BIT(0)
+	u32 group_rotation_timer_config;
+	u32 reserved9[21];
+	u64 group_doorbell_blk_req;
+	u64 reserved10;
+	u64 blk_irq_ack;
+	u32 reserved11[58];
+	u64 group_doorbell_req_n[64];
+	u64 group_irq_ack_n[64];
+	u64 group_present_n[64];
 };
 
 enum panthor_fw_halt_status {
@@ -269,13 +341,120 @@ enum panthor_fw_halt_status {
 struct panthor_fw_global_output_iface {
 	u32 ack;
 	u32 reserved1;
-	u32 doorbell_ack;
+	u32 doorbell_ack;		/* deprecated in FW2.0 */
 	u32 reserved2;
 	u32 halt_status;
-	u32 perfcnt_status;
+	u32 reserved3;
 	u32 perfcnt_insert;
+	u32 reserved4;
+	u32 halt_info;
+
+	/* Added in FW2.0 */
+#define GLB_EMPTY_GROUPS_FLAG_GET(x)		((x) & BIT(0))
+	u32 group_status;
+	u32 reserved5[53];
+	u64 group_doorbell_blk_ack;
+	u64 reserved6;
+	u64 blk_irq_req;
+	u32 reserved7[58];
+	u64 group_doorbell_ack_n[64];
+	u64 group_irq_req_n[64];
+};
+
+
+/*
+ * FW2.0 interfaces
+ */
+struct panthor_fw_csg_set_input_iface {
+#define CSG_SET_PRIORITY_MASK			GENMASK(7, 0)
+#define CSG_SET_PRIORITY(x)			((x) & CSG_SET_PRIORITY_MASK)
+	u32 set_config;
+	u32 reserved[15];
 };
 
+struct panthor_fw_global_user_output_iface {
+#define DOORBELL_CONNECTED			BIT(0)
+	u32 doorbell_status;
+	u32 reserved[15];
+};
+
+struct panthor_fw_ctx_input_iface {
+	u64 sync_buf_n[32];
+	u32 sync_blk_count;
+	u32 reserved1[3];
+	u64 dsync_set_buf;
+	u32 dsync_set_buf_size;
+	u32 reserved2;
+	u64 dsync_wait_buf;
+	u32 dsync_wait_buf_size;
+	u32 reserved3[5];
+};
+
+struct panthor_fw_csg_user_input_iface {
+	/* Total size for this struct is 64 bytes */
+	struct {
+		struct panthor_fw_ringbuf_input_iface user_input;
+		u32 reserved[12];
+	} cs_user_input_n[8];
+};
+
+struct panthor_fw_csg_user_output_iface {
+	/* Total size for this struct is 64 bytes */
+	struct {
+		struct panthor_fw_ringbuf_output_iface user_output;
+		u32 reserved[13];
+	} cs_user_output_n[8];
+};
+
+#define GLB_CTRL_ARRAY(__name) \
+	u32 __name ## _va; \
+	u32 reserved_ ## __name; \
+	u32 __name ## _size; \
+	u32 __name ## _stride
+
+struct panthor_fw_global_control_iface_v2 {
+	u64 version;
+	u32 features;
+	u32 reserved1;
+	u32 cs_features;
+	u32 instr_features;
+	u32 prfcnt_features;
+	u32 prfcnt_size;
+	u32 group_num;
+	u32 stream_num;
+	u64 reserved2;
+	u32 input_va;
+	u32 reserved3;
+	u32 input_size;
+	u32 reserved4;
+	u32 output_va;
+	u32 reserved5;
+	u32 output_size;
+	u32 reserved6;
+	u32 user_output_va;
+	u32 reserved7;
+	u32 user_output_size;
+	u32 reserved8;
+	GLB_CTRL_ARRAY(group_input);
+	GLB_CTRL_ARRAY(group_output);
+	GLB_CTRL_ARRAY(group_user_input);
+	GLB_CTRL_ARRAY(group_user_output);
+	GLB_CTRL_ARRAY(group_private);
+	GLB_CTRL_ARRAY(group_private_hw);
+	GLB_CTRL_ARRAY(group_prot_private);
+	GLB_CTRL_ARRAY(group_prot_private_hw);
+	u32 reserved9[8];
+	GLB_CTRL_ARRAY(group_set_input);
+	u32 reserved10[4];
+	GLB_CTRL_ARRAY(group_set_private);
+	u32 reserved11[4];
+	GLB_CTRL_ARRAY(ctx_input);
+	u32 reserved12[4];
+	GLB_CTRL_ARRAY(ctx_private);
+};
+
+#define CSG_ID(blk, i)		((((blk) << 6) | i) & GENMASK(12, 0))
+
 /**
  * struct panthor_fw_cs_iface - Firmware command stream slot interface
  */
@@ -362,6 +541,24 @@ struct panthor_fw_csg_iface {
 	 * This interface is read-only.
 	 */
 	const struct panthor_fw_csg_output_iface *output;
+
+	/**
+	 * @csg_user_input: Command stream group user input interface (FW2.0)
+	 *
+	 * Command stream ringbuffer pointers are now grouped into an 'user' input
+	 * array.
+	 */
+	struct panthor_fw_csg_user_input_iface *csg_user_input;
+
+	/**
+	 * @csg_user_output: Command stream group user output interface (FW2.0)
+	 *
+	 * Command stream ringbuffer pointers are now grouped into an 'user' output
+	 * array.
+	 *
+	 * This interface is read-only.
+	 */
+	const struct panthor_fw_csg_user_output_iface *csg_user_output;
 };
 
 /**
@@ -389,7 +586,7 @@ struct panthor_fw_global_iface {
 	 *
 	 * This interface is read-only.
 	 */
-	const struct panthor_fw_global_control_iface *control;
+	const void *control;
 
 	/**
 	 * @input: Global input interface.
@@ -406,6 +603,23 @@ struct panthor_fw_global_iface {
 	 * This interface is read-only.
 	 */
 	const struct panthor_fw_global_output_iface *output;
+
+	/**
+	 * @user_output: Global 'user' output interface.
+	 *
+	 * Used for FW to expose the presence of the doorbell functionality.
+	 *
+	 * This interface is read-only.
+	 */
+	const struct panthor_fw_global_user_output_iface *user_output;
+
+	/**
+	 * @set_input: Global set input interface.
+	 *
+	 * Used to define global sets of fixed priorities that groups
+	 * can then be associated with.
+	 */
+	struct panthor_fw_csg_set_input_iface *set_input;
 };
 
 /**
@@ -440,6 +654,17 @@ struct panthor_fw_global_iface {
 		spin_unlock(&(__iface)->lock); \
 	} while (0)
 
+#define panthor_fw_toggle_reqs64(__iface, __in_reg, __out_reg, __mask) \
+	do { \
+		u64 __cur_val, __new_val, __out_val; \
+		spin_lock(&(__iface)->lock); \
+		__cur_val = READ_ONCE((__iface)->input->__in_reg); \
+		__out_val = READ_ONCE((__iface)->output->__out_reg); \
+		__new_val = ((__out_val ^ (__mask)) & (__mask)) | (__cur_val & ~(__mask)); \
+		WRITE_ONCE((__iface)->input->__in_reg, __new_val); \
+		spin_unlock(&(__iface)->lock); \
+	} while (0)
+
 /**
  * panthor_fw_update_reqs() - Update bits to reflect a configuration change
  * @__iface: The interface to operate on.
@@ -484,6 +709,18 @@ panthor_fw_get_csg_iface(struct panthor_device *ptdev, u32 csg_slot);
 struct panthor_fw_cs_iface *
 panthor_fw_get_cs_iface(struct panthor_device *ptdev, u32 csg_slot, u32 cs_slot);
 
+u32 panthor_fw_get_num_groups(struct panthor_device *ptdev);
+u32 panthor_fw_get_num_streams(struct panthor_device *ptdev);
+u32 panthor_fw_get_cs_num_sbs(struct panthor_device *ptdev);
+
+int panthor_fw_get_csg_suspend_buffer(struct panthor_device *ptdev,
+				      u32 csg_slot, bool protected,
+				      bool hw, u64 *gpu_va, u32 *size);
+
+struct panthor_kernel_bo *
+panthor_fw_alloc_suspend_buf_mem(struct panthor_device *ptdev, u64 gpu_va,
+				 size_t size);
+
 u64 panthor_fw_csg_endpoint_req_get(struct panthor_device *ptdev,
 				    struct panthor_fw_csg_iface *csg_iface);
 
@@ -508,11 +745,25 @@ panthor_fw_alloc_queue_iface_mem(struct panthor_device *ptdev,
 				 struct panthor_fw_ringbuf_input_iface **input,
 				 const struct panthor_fw_ringbuf_output_iface **output,
 				 u32 *input_fw_va, u32 *output_fw_va);
-struct panthor_kernel_bo *
-panthor_fw_alloc_suspend_buf_mem(struct panthor_device *ptdev, size_t size);
 
 struct panthor_vm *panthor_fw_vm(struct panthor_device *ptdev);
 
+int panthor_fw_alloc_ctx_iface(struct panthor_device *ptdev);
+void panthor_fw_free_ctx_iface(struct panthor_device *ptdev, u32 ctx_id);
+
+struct panthor_kernel_bo *
+panthor_fw_alloc_ctx_syncbuf(struct panthor_device *ptdev, struct panthor_vm *vm,
+			     size_t size);
+void panthor_fw_free_ctx_syncbuf(struct panthor_device *ptdev,
+				 struct panthor_vm *vm,
+				 struct panthor_kernel_bo *buf);
+
+void panthor_fw_set_get(struct panthor_device *ptdev, u32 set_id);
+int panthor_fw_set_assign_priority(struct panthor_device *ptdev, u32 set_id,
+				   u8 priority);
+int panthor_fw_set_get_priority(struct panthor_device *ptdev, u32 set_id);
+void panthor_fw_set_put(struct panthor_device *ptdev, u32 set_id);
+
 void panthor_fw_pre_reset(struct panthor_device *ptdev, bool on_hang);
 int panthor_fw_post_reset(struct panthor_device *ptdev);
 
@@ -529,4 +780,8 @@ static inline int panthor_fw_resume(struct panthor_device *ptdev)
 int panthor_fw_init(struct panthor_device *ptdev);
 void panthor_fw_unplug(struct panthor_device *ptdev);
 
+u8 panthor_fw_get_type(struct panthor_device *ptdev);
+void panthor_fw_enable_group(struct panthor_device *ptdev, u32 csg_id);
+void panthor_fw_disable_group(struct panthor_device *ptdev, u32 csg_id);
+
 #endif
diff --git a/drivers/gpu/drm/panthor/panthor_gem.c b/drivers/gpu/drm/panthor/panthor_gem.c
index e0eee7164cb58..17b69015ef9f7 100644
--- a/drivers/gpu/drm/panthor/panthor_gem.c
+++ b/drivers/gpu/drm/panthor/panthor_gem.c
@@ -1262,7 +1262,8 @@ void panthor_kernel_bo_destroy(struct panthor_kernel_bo *bo)
 	drm_WARN_ON(bo->obj->dev,
 		    to_panthor_bo(bo->obj)->exclusive_vm_root_gem != panthor_vm_root_gem(vm));
 	panthor_vm_unmap_range(vm, bo->va_node.start, bo->va_node.size);
-	panthor_vm_free_va(vm, &bo->va_node);
+	if (drm_mm_node_allocated(&bo->va_node))
+		panthor_vm_free_va(vm, &bo->va_node);
 	if (vm == panthor_fw_vm(ptdev))
 		panthor_gem_unpin(to_panthor_bo(bo->obj));
 	drm_gem_object_put(bo->obj);
diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index b986daf5de2a2..cea51a690ce71 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -31,6 +31,7 @@
 #include <linux/sizes.h>
 
 #include "panthor_device.h"
+#include "panthor_fw.h"
 #include "panthor_gem.h"
 #include "panthor_gpu.h"
 #include "panthor_gpu_regs.h"
@@ -302,6 +303,9 @@ struct panthor_vm {
 	/** @mm_lock: Lock protecting the @mm field. */
 	struct mutex mm_lock;
 
+	/** @ctx_id: Context ID for this VM */
+	u32 ctx_id;
+
 	/** @kernel_auto_va: Automatic VA-range for kernel BOs. */
 	struct {
 		/** @kernel_auto_va.start: Start of the automatic VA-range for kernel BOs. */
@@ -751,6 +755,17 @@ int panthor_vm_active(struct panthor_vm *vm, u32 as_id)
 		goto out_make_active;
 	}
 
+	/* If the VM was already assigned to an AS but we want to move it
+	 * to 'as_id', then disable the old AS
+	 */
+	if ((as_id > 0) && (as > 0) && (as != as_id)) {
+		drm_WARN_ON(&ptdev->base, ptdev->mmu->as.slots[as].vm != vm);
+		ret = panthor_mmu_as_disable(ptdev, as);
+		if (ret)
+			goto out_unlock;
+		panthor_vm_release_as_locked(vm);
+	}
+
 	/* Check for a free AS */
 	if (vm->for_mcu) {
 		drm_WARN_ON(&ptdev->base, ptdev->mmu->as.alloc_mask & BIT(0));
@@ -886,6 +901,17 @@ int panthor_vm_as(struct panthor_vm *vm)
 	return vm->as.id;
 }
 
+/**
+ * panthor_vm_ctxid() - Get the context ID associated with a VM
+ * @vm: VM to get the context ID of.
+ *
+ * Return: the context ID of the VM.
+ */
+u32 panthor_vm_ctxid(struct panthor_vm *vm)
+{
+	return vm->ctx_id;
+}
+
 static size_t get_pgsize(u64 addr, size_t size, size_t *count)
 {
 	/*
@@ -1615,6 +1641,17 @@ int panthor_vm_pool_create_vm(struct panthor_device *ptdev,
 		return ret;
 	}
 
+	vm->ctx_id = panthor_fw_alloc_ctx_iface(ptdev);
+	if (vm->ctx_id < 0) {
+		panthor_vm_pool_destroy_vm(pool, id);
+		return vm->ctx_id;
+	}
+
+	/* ToDo: Set priority management. This call needs to be moved
+	 * to csg_slot_prog_locked()
+	 */
+	panthor_fw_set_get(ptdev, 0);
+
 	args->user_va_range = kernel_va_start;
 	return id;
 }
@@ -2064,6 +2101,9 @@ static void panthor_vm_free(struct drm_gpuvm *gpuvm)
 	drm_sched_entity_destroy(&vm->entity);
 	drm_sched_fini(&vm->sched);
 
+	panthor_fw_free_ctx_iface(ptdev, vm->ctx_id);
+	panthor_fw_set_put(ptdev, 0);
+
 	mutex_lock(&vm->op_lock);
 	mutex_lock(&ptdev->mmu->as.slots_lock);
 	if (vm->as.id >= 0) {
@@ -2979,7 +3019,7 @@ panthor_vm_create(struct panthor_device *ptdev, bool for_mcu,
 static int
 panthor_vm_bind_prepare_op_ctx(struct drm_file *file,
 			       struct panthor_vm *vm,
-			       const struct drm_panthor_vm_bind_op *op,
+			       struct drm_panthor_vm_bind_op *op,
 			       struct panthor_vm_op_ctx *op_ctx)
 {
 	ssize_t vm_pgsz = panthor_vm_page_size(vm);
@@ -2996,7 +3036,16 @@ panthor_vm_bind_prepare_op_ctx(struct drm_file *file,
 
 	switch (op->flags & DRM_PANTHOR_VM_BIND_OP_TYPE_MASK) {
 	case DRM_PANTHOR_VM_BIND_OP_TYPE_MAP:
-		if (!(op->flags & DRM_PANTHOR_VM_BIND_OP_MAP_SPARSE)) {
+		if (op->flags & DRM_PANTHOR_VM_BIND_OP_SYNCBUF) {
+			struct panthor_kernel_bo *sync_buf;
+
+			sync_buf = panthor_fw_alloc_ctx_syncbuf(vm->ptdev, vm,
+								op->size);
+			if (IS_ERR(sync_buf))
+				return PTR_ERR(sync_buf);
+			op->va = panthor_kernel_bo_gpuva(sync_buf);
+			return 0;
+		} else if (!(op->flags & DRM_PANTHOR_VM_BIND_OP_MAP_SPARSE)) {
 			gem = drm_gem_object_lookup(file, op->bo_handle);
 		} else {
 			gem = &vm->dummy->base;
@@ -3073,7 +3122,9 @@ panthor_vm_bind_job_create(struct drm_file *file,
 	if (!job)
 		return ERR_PTR(-ENOMEM);
 
-	ret = panthor_vm_bind_prepare_op_ctx(file, vm, op, &job->ctx);
+	ret = panthor_vm_bind_prepare_op_ctx(file, vm,
+					     (struct drm_panthor_vm_bind_op *)op,
+					     &job->ctx);
 	if (ret) {
 		kfree(job);
 		return ERR_PTR(ret);
diff --git a/drivers/gpu/drm/panthor/panthor_mmu.h b/drivers/gpu/drm/panthor/panthor_mmu.h
index 3e369124e04b5..96bc29d2f0f05 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.h
+++ b/drivers/gpu/drm/panthor/panthor_mmu.h
@@ -34,6 +34,7 @@ int panthor_vm_active(struct panthor_vm *vm, u32 as_id);
 void panthor_vm_idle(struct panthor_vm *vm);
 u32 panthor_vm_page_size(struct panthor_vm *vm);
 int panthor_vm_as(struct panthor_vm *vm);
+u32 panthor_vm_ctxid(struct panthor_vm *vm);
 
 struct panthor_heap_pool *
 panthor_vm_get_heap_pool(struct panthor_vm *vm, bool create);
diff --git a/drivers/gpu/drm/panthor/panthor_mmu_regs.h b/drivers/gpu/drm/panthor/panthor_mmu_regs.h
index 82661283b46ab..7880eb3197666 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu_regs.h
+++ b/drivers/gpu/drm/panthor/panthor_mmu_regs.h
@@ -42,6 +42,7 @@
 #define AS_FAULTADDRESS					0x20
 #define AS_STATUS					0x28
 #define   AS_STATUS_AS_ACTIVE				BIT(0)
+#define   AS_STATUS_AS_ACTIVE_INT			BIT(1)
 #define AS_TRANSCFG					0x30
 #define   AS_TRANSCFG_ADRMODE_UNMAPPED			(1 << 0)
 #define   AS_TRANSCFG_ADRMODE_IDENTITY			(2 << 0)
diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
index aa32820f97819..0d7abf33efbdf 100644
--- a/drivers/gpu/drm/panthor/panthor_sched.c
+++ b/drivers/gpu/drm/panthor/panthor_sched.c
@@ -255,7 +255,7 @@ struct panthor_scheduler {
 	 * The group binding may therefore be read while holding either lock.
 	 * Other slot fields are protected by panthor_scheduler::lock.
 	 */
-	struct panthor_csg_slot csg_slots[MAX_CSGS];
+	struct panthor_csg_slot *csg_slots;
 
 	/** @csg_slot_count: Number of command stream group slots exposed by the FW. */
 	u32 csg_slot_count;
@@ -392,6 +392,22 @@ struct panthor_queue {
 	/** @ringbuf: Command stream ring-buffer. */
 	struct panthor_kernel_bo *ringbuf;
 
+	/**
+	 * @insert: Ring-buffer insert offset.
+	 *
+	 * FW2.0 only. Holds the insert offset while the queue is not bound to a slot
+	 * and is loaded into slot's user input block when bound.
+	 */
+	u64 insert;
+
+	/**
+	 * @extract: Ring-buffer extract offset.
+	 *
+	 * FW2.0 only. Holds the extract offset while the queue is not bound to a slot
+	 * and is loaded into slot's user input block when bound.
+	 */
+	u64 extract;
+
 	/** @iface: Firmware interface. */
 	struct {
 		/** @iface.mem: FW memory allocated for this interface. */
@@ -578,7 +594,7 @@ struct panthor_group {
 	u32 queue_count;
 
 	/** @queues: Queues owned by this group. */
-	struct panthor_queue *queues[MAX_CS_PER_CSG];
+	struct panthor_queue *queues[MAX_CS_PER_CSG];    // <--- remove hardcoded value?
 
 	/**
 	 * @csg_id: ID of the FW group slot.
@@ -669,6 +685,16 @@ struct panthor_group {
 	 */
 	struct panthor_kernel_bo *suspend_buf;
 
+	/**
+	 * @suspend_hw_buf: Suspend HW buffer.
+	 *
+	 * Stores the state of the HW when a group is suspended.
+	 * Used at resume time to restore the group in its previous state.
+	 *
+	 * The size of the HW suspend buffer is exposed through the FW interface.
+	 */
+	struct panthor_kernel_bo *suspend_hw_buf;
+
 	/**
 	 * @protm_suspend_buf: Protection mode suspend buffer.
 	 *
@@ -682,6 +708,19 @@ struct panthor_group {
 	 */
 	struct panthor_kernel_bo *protm_suspend_buf;
 
+	/**
+	 * @protm_suspend_hw_buf: Protected mode suspend HW buffer.
+	 *
+	 * Stores the state of the HW when a group that's in protected
+	 * mode is suspended.
+	 *
+	 * Used at resume time to restore the group in its previous state.
+	 *
+	 * The size of the protected suspend HW buffer is exposed through the
+	 * FW interface.
+	 */
+	struct panthor_kernel_bo *protm_suspend_hw_buf;
+
 	/** @tiler_oom_work: Work used to process tiler OOM events happening on this group. */
 	struct work_struct tiler_oom_work;
 
@@ -954,9 +993,8 @@ static void group_release_work(struct work_struct *work)
 	for (i = 0; i < group->queue_count; i++)
 		group_free_queue(group, group->queues[i]);
 
-	panthor_kernel_bo_destroy(group->suspend_buf);
-	panthor_kernel_bo_destroy(group->protm_suspend_buf);
-	panthor_kernel_bo_destroy(group->syncobjs);
+	panthor_fw_free_ctx_syncbuf(group->ptdev, group->vm,
+				    group->syncobjs);
 
 	panthor_vm_put(group->vm);
 	kfree(group);
@@ -1109,26 +1147,42 @@ cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
 {
 	struct panthor_queue *queue = ptdev->scheduler->csg_slots[csg_id].group->queues[cs_id];
 	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
+	u8 fw_type = panthor_fw_get_type(ptdev);
 
 	lockdep_assert_held(&ptdev->scheduler->lock);
 
-	queue->iface.input->extract = queue->iface.output->extract;
+	if (fw_type == 2) {
+		struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
+
+		queue->iface.input = &csg_iface->csg_user_input->cs_user_input_n[cs_id].user_input;
+		queue->iface.output = &csg_iface->csg_user_output->cs_user_output_n[cs_id].user_output;
+		queue->iface.input->insert = queue->insert;
+		queue->iface.input->extract = queue->extract;
+	} else {
+		queue->iface.input->extract = queue->iface.output->extract;
+	}
+
 	drm_WARN_ON(&ptdev->base, queue->iface.input->insert < queue->iface.input->extract);
 
+	// ToDo: ringbuf_base needs to be in sync with LOAD_AS event
 	cs_iface->input->ringbuf_base = panthor_kernel_bo_gpuva(queue->ringbuf);
 	cs_iface->input->ringbuf_size = panthor_kernel_bo_size(queue->ringbuf);
-	cs_iface->input->ringbuf_input = queue->iface.input_fw_va;
-	cs_iface->input->ringbuf_output = queue->iface.output_fw_va;
-	cs_iface->input->config = CS_CONFIG_PRIORITY(queue->priority) |
-				  CS_CONFIG_DOORBELL(queue->doorbell_id);
 	cs_iface->input->ack_irq_mask = ~0;
-	panthor_fw_update_reqs(cs_iface, req,
-			       CS_IDLE_SYNC_WAIT |
-			       CS_IDLE_EMPTY |
-			       CS_STATE_START,
-			       CS_IDLE_SYNC_WAIT |
-			       CS_IDLE_EMPTY |
-			       CS_STATE_MASK);
+	if (fw_type == 1) {
+		cs_iface->input->ringbuf_input = queue->iface.input_fw_va;
+		cs_iface->input->ringbuf_output = queue->iface.output_fw_va;
+		cs_iface->input->config = CS_CONFIG_PRIORITY(queue->priority) |
+					  CS_CONFIG_DOORBELL(queue->doorbell_id);
+
+		panthor_fw_update_reqs(cs_iface, req,
+				       CS_IDLE_SYNC_WAIT |
+				       CS_IDLE_EMPTY |
+				       CS_STATE_START,
+				       CS_IDLE_SYNC_WAIT |
+				       CS_IDLE_EMPTY |
+				       CS_STATE_MASK);
+	}
+
 	if (queue->iface.input->insert != queue->iface.input->extract)
 		queue_resume_timeout(queue);
 }
@@ -1150,12 +1204,12 @@ cs_slot_reset_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
 	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
 	struct panthor_group *group = ptdev->scheduler->csg_slots[csg_id].group;
 	struct panthor_queue *queue = group->queues[cs_id];
+	u8 fw_type = panthor_fw_get_type(ptdev);
 
 	lockdep_assert_held(&ptdev->scheduler->lock);
 
-	panthor_fw_update_reqs(cs_iface, req,
-			       CS_STATE_STOP,
-			       CS_STATE_MASK);
+	if (fw_type == 1)
+		panthor_fw_update_reqs(cs_iface, req, CS_STATE_STOP, CS_STATE_MASK);
 
 	queue_suspend_timeout(queue);
 
@@ -1200,13 +1254,19 @@ cs_slot_sync_queue_state_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs
 	struct panthor_queue *queue = group->queues[cs_id];
 	struct panthor_fw_cs_iface *cs_iface =
 		panthor_fw_get_cs_iface(group->ptdev, csg_id, cs_id);
-
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	u32 scoreboards;
 	u32 status_wait_cond;
 
+	if (fw_type == 1)
+		scoreboards = cs_iface->output->status_scoreboards;
+	else if (fw_type == 2)
+		scoreboards = cs_iface->output->status_wait_sync_value_hi;
+
 	switch (cs_iface->output->status_blocked_reason) {
 	case CS_STATUS_BLOCKED_REASON_UNBLOCKED:
 		if (queue->iface.input->insert == queue->iface.output->extract &&
-		    cs_iface->output->status_scoreboards == 0)
+		    scoreboards == 0)
 			group->idle_queues |= BIT(cs_id);
 		break;
 
@@ -1219,7 +1279,7 @@ cs_slot_sync_queue_state_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs
 		/* The queue is only blocked if there's no deferred operation
 		 * pending, which can be checked through the scoreboard status.
 		 */
-		if (!cs_iface->output->status_scoreboards)
+		if (!scoreboards)
 			group->blocked_queues |= BIT(cs_id);
 
 		queue->syncwait.gpu_va = cs_iface->output->status_wait_sync_ptr;
@@ -1227,7 +1287,12 @@ cs_slot_sync_queue_state_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs
 		status_wait_cond = cs_iface->output->status_wait & CS_STATUS_WAIT_SYNC_COND_MASK;
 		queue->syncwait.gt = status_wait_cond == CS_STATUS_WAIT_SYNC_COND_GT;
 		if (cs_iface->output->status_wait & CS_STATUS_WAIT_SYNC_64B) {
-			u64 sync_val_hi = cs_iface->output->status_wait_sync_value_hi;
+			u64 sync_val_hi;
+
+			if (fw_type == 1)
+				sync_val_hi = cs_iface->output->status_wait_sync_value_hi;
+			else if (fw_type == 2)
+				sync_val_hi = cs_iface->output->status_scoreboards;
 
 			queue->syncwait.sync64 = true;
 			queue->syncwait.ref |= sync_val_hi << 32;
@@ -1338,6 +1403,7 @@ csg_slot_sync_state_locked(struct panthor_device *ptdev, u32 csg_id)
 static int
 csg_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 priority)
 {
+	u8 fw_type = panthor_fw_get_type(ptdev);
 	struct panthor_fw_csg_iface *csg_iface;
 	struct panthor_csg_slot *csg_slot;
 	struct panthor_group *group;
@@ -1358,6 +1424,11 @@ csg_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 priority)
 		return 0;
 
 	csg_iface = panthor_fw_get_csg_iface(group->ptdev, csg_id);
+	if (!csg_iface) {
+		drm_err(&ptdev->base, "%s failed to find interface for group %d",
+			__func__, csg_id);
+		return -EINVAL;
+	}
 
 	for (i = 0; i < group->queue_count; i++) {
 		if (group->queues[i]) {
@@ -1371,26 +1442,37 @@ csg_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 priority)
 	csg_iface->input->allow_other = group->tiler_core_mask;
 	endpoint_req = CSG_EP_REQ_COMPUTE(group->max_compute_cores) |
 		       CSG_EP_REQ_FRAGMENT(group->max_fragment_cores) |
-		       CSG_EP_REQ_TILER(group->max_tiler_cores) |
-		       CSG_EP_REQ_PRIORITY(priority);
-	panthor_fw_csg_endpoint_req_set(ptdev, csg_iface, endpoint_req);
-
-	csg_iface->input->config = panthor_vm_as(group->vm);
-
-	if (group->suspend_buf)
-		csg_iface->input->suspend_buf = panthor_kernel_bo_gpuva(group->suspend_buf);
-	else
-		csg_iface->input->suspend_buf = 0;
+		       CSG_EP_REQ_TILER(group->max_tiler_cores);
+
+	if (fw_type == 1) {
+		endpoint_req |= CSG_EP_REQ_PRIORITY(priority);
+		csg_iface->input->config = panthor_vm_as(group->vm);
+		if (group->suspend_buf)
+			csg_iface->input->suspend_buf =
+				panthor_kernel_bo_gpuva(group->suspend_buf);
+		else
+			csg_iface->input->suspend_buf = 0;
 
-	if (group->protm_suspend_buf) {
-		csg_iface->input->protm_suspend_buf =
-			panthor_kernel_bo_gpuva(group->protm_suspend_buf);
-	} else {
-		csg_iface->input->protm_suspend_buf = 0;
+		if (group->protm_suspend_buf) {
+			csg_iface->input->protm_suspend_buf =
+				panthor_kernel_bo_gpuva(group->protm_suspend_buf);
+		} else {
+			csg_iface->input->protm_suspend_buf = 0;
+		}
+	} else if (fw_type == 2) {
+		csg_iface->input->config = CSG_CONFIG_NUM_CS(group->queue_count);
+		csg_iface->input->config |= CSG_CONFIG_PRIORITY(priority);
+		csg_iface->input->config |= CSG_CONFIG_CTX_ID(panthor_vm_ctxid(group->vm));
+		csg_iface->input->config |= CSG_CONFIG_CSG_SET_ID(0);  // ToDo: CSG Set management
+		// ToDo: add DVS buffer support
 	}
 
+	panthor_fw_csg_endpoint_req_set(ptdev, csg_iface, endpoint_req);
+
 	csg_iface->input->ack_irq_mask = ~0;
+	panthor_fw_enable_group(ptdev, csg_id);
 	panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, queue_mask);
+	panthor_fw_ring_csg_doorbells(ptdev, csg_id);
 	return 0;
 }
 
@@ -1563,7 +1645,7 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
 		cs_iface->input->heap_end = new_chunk_va;
 		panthor_fw_update_reqs(cs_iface, req, cs_iface->output->ack, CS_TILER_OOM);
 		panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, BIT(cs_id));
-		panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
+		panthor_fw_ring_csg_doorbells(ptdev, csg_id);
 	}
 	mutex_unlock(&sched->lock);
 
@@ -1763,6 +1845,31 @@ static void csg_slot_sync_update_locked(struct panthor_device *ptdev,
 	sched_queue_work(ptdev->scheduler, sync_upd);
 }
 
+static void csg_slot_process_load_as_event_locked(struct panthor_device *ptdev,
+						  u32 csg_id)
+{
+	struct panthor_csg_slot *csg_slot = &ptdev->scheduler->csg_slots[csg_id];
+	struct panthor_group *group = csg_slot->group;
+	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
+
+	lockdep_assert_held(&ptdev->scheduler->lock);
+
+	if (group) {
+		int ret;
+		u32 id;
+
+		id = CSG_LOAD_AS_GET_ID(csg_iface->output->load_as_config);
+		ret = panthor_vm_active(group->vm, id);
+
+		if (ret) {
+			drm_err(&ptdev->base, "Failed to activate AS %d: %d",
+				id, ret);
+		}
+	}
+
+	sched_queue_delayed_work(ptdev->scheduler, tick, 0);
+}
+
 static void
 csg_slot_process_progress_timer_event_locked(struct panthor_device *ptdev, u32 csg_id)
 {
@@ -1789,7 +1896,8 @@ static void sched_process_csg_irq_locked(struct panthor_device *ptdev, u32 csg_i
 {
 	u32 req, ack, cs_irq_req, cs_irq_ack, cs_irqs, csg_events;
 	struct panthor_fw_csg_iface *csg_iface;
-	u32 ring_cs_db_mask = 0;
+	u32 ring_cs_db_mask = 0, event_mask = CSG_EVT_MASK;
+	u8 fw_type = panthor_fw_get_type(ptdev);
 
 	lockdep_assert_held(&ptdev->scheduler->events_lock);
 
@@ -1797,11 +1905,16 @@ static void sched_process_csg_irq_locked(struct panthor_device *ptdev, u32 csg_i
 		return;
 
 	csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
+	if (fw_type == 1)
+		event_mask = CSG_EVT_MASK;
+	else if (fw_type == 2)
+		event_mask = CSG_EVT_MASK_V2;
+
 	req = READ_ONCE(csg_iface->input->req);
 	ack = READ_ONCE(csg_iface->output->ack);
 	cs_irq_req = READ_ONCE(csg_iface->output->cs_irq_req);
 	cs_irq_ack = READ_ONCE(csg_iface->input->cs_irq_ack);
-	csg_events = (req ^ ack) & CSG_EVT_MASK;
+	csg_events = (req ^ ack) & event_mask;
 
 	/* There may not be any pending CSG/CS interrupts to process */
 	if (req == ack && cs_irq_req == cs_irq_ack)
@@ -1815,10 +1928,10 @@ static void sched_process_csg_irq_locked(struct panthor_device *ptdev, u32 csg_i
 	 */
 	csg_iface->input->cs_irq_ack = cs_irq_req;
 
-	panthor_fw_update_reqs(csg_iface, req, ack,
-			       CSG_SYNC_UPDATE |
-			       CSG_IDLE |
-			       CSG_PROGRESS_TIMER_EVENT);
+	panthor_fw_update_reqs(csg_iface, req, ack, event_mask);
+
+	if ((fw_type == 2) && (csg_events & CSG_LOAD_AS))
+		csg_slot_process_load_as_event_locked(ptdev, csg_id);
 
 	if (csg_events & CSG_IDLE)
 		csg_slot_process_idle_event_locked(ptdev, csg_id);
@@ -1842,7 +1955,7 @@ static void sched_process_csg_irq_locked(struct panthor_device *ptdev, u32 csg_i
 	if (ring_cs_db_mask)
 		panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, ring_cs_db_mask);
 
-	panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
+	panthor_fw_ring_csg_doorbells(ptdev, csg_id);
 }
 
 static void sched_process_idle_event_locked(struct panthor_device *ptdev)
@@ -1882,6 +1995,8 @@ static void sched_process_global_irq_locked(struct panthor_device *ptdev)
  */
 void panthor_sched_report_fw_events(struct panthor_device *ptdev, u32 events)
 {
+	u8 fw_type = panthor_fw_get_type(ptdev);
+
 	if (!ptdev->scheduler)
 		return;
 
@@ -1895,11 +2010,39 @@ void panthor_sched_report_fw_events(struct panthor_device *ptdev, u32 events)
 		events &= ~JOB_INT_GLOBAL_IF;
 	}
 
-	while (events) {
-		u32 csg_id = ffs(events) - 1;
+	if (fw_type == 1) {
+		while (events) {
+			u32 csg_id = ffs(events) - 1;
+
+			sched_process_csg_irq_locked(ptdev, csg_id);
+			events &= ~BIT(csg_id);
+		}
+	} else if (fw_type == 2) {
+		/* Only BIT(0) is used to tell driver that the new CSG IRQ block
+		 * has events to be processed
+		 */
+		if (!(events & JOB_INT_CSG_IF(0)))
+			return;
+
+		struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
+		u64 blk_irq_ack = READ_ONCE(glb_iface->input->blk_irq_ack);
+		u64 blk_irq_req = READ_ONCE(glb_iface->output->blk_irq_req);
+		unsigned long csg_blks = (blk_irq_req ^ blk_irq_ack);
+		u32 blk;
 
-		sched_process_csg_irq_locked(ptdev, csg_id);
-		events &= ~BIT(csg_id);
+		panthor_fw_update_reqs64(glb_iface, blk_irq_ack, blk_irq_req, csg_blks);
+
+		for_each_set_bit(blk, &csg_blks, 64) {
+			u64 csg_irq_ack = READ_ONCE(glb_iface->input->group_irq_ack_n[blk]);
+			u64 csg_irq_req = READ_ONCE(glb_iface->output->group_irq_req_n[blk]);
+			unsigned long csgs = (csg_irq_req ^ csg_irq_ack);
+			u32 csg;
+
+			panthor_fw_update_reqs64(glb_iface, group_irq_ack_n[blk], csg_irq_req, csgs);
+			for_each_set_bit(csg, &csgs, 64) {
+				sched_process_csg_irq_locked(ptdev, CSG_ID(blk, csg));
+			}
+		}
 	}
 }
 
@@ -1914,7 +2057,10 @@ static int
 group_bind_locked(struct panthor_group *group, u32 csg_id)
 {
 	struct panthor_device *ptdev = group->ptdev;
+	u8 fw_type = panthor_fw_get_type(ptdev);
+	u32 suspend_size;
 	int ret;
+	u64 gpu_va;
 
 	lockdep_assert_held(&ptdev->scheduler->lock);
 
@@ -1926,6 +2072,58 @@ group_bind_locked(struct panthor_group *group, u32 csg_id)
 	if (ret)
 		return ret;
 
+	ret = panthor_fw_get_csg_suspend_buffer(ptdev, csg_id, false, false,
+						&gpu_va, &suspend_size);
+	if (ret)
+		goto err_suspend;
+
+	group->suspend_buf = panthor_fw_alloc_suspend_buf_mem(ptdev, gpu_va, suspend_size);
+	if (IS_ERR(group->suspend_buf)) {
+		ret = PTR_ERR(group->suspend_buf);
+		group->suspend_buf = NULL;
+		goto err_suspend;
+	}
+
+	ret = panthor_fw_get_csg_suspend_buffer(ptdev, csg_id, true, false,
+						&gpu_va, &suspend_size);
+	if (ret)
+		goto err_suspend;
+
+	group->protm_suspend_buf = panthor_fw_alloc_suspend_buf_mem(ptdev, gpu_va, suspend_size);
+	if (IS_ERR(group->protm_suspend_buf)) {
+		ret = PTR_ERR(group->protm_suspend_buf);
+		group->protm_suspend_buf = NULL;
+		goto err_suspend;
+	}
+
+	if (fw_type == 2) {
+		ret = panthor_fw_get_csg_suspend_buffer(ptdev, csg_id, false, true,
+							&gpu_va, &suspend_size);
+		if (ret)
+			goto err_suspend;
+
+		group->suspend_hw_buf = panthor_fw_alloc_suspend_buf_mem(ptdev, gpu_va,
+									 suspend_size);
+		if (IS_ERR(group->suspend_hw_buf)) {
+			ret = PTR_ERR(group->suspend_hw_buf);
+			group->suspend_hw_buf = NULL;
+			goto err_suspend;
+		}
+
+		ret = panthor_fw_get_csg_suspend_buffer(ptdev, csg_id, true, true,
+							&gpu_va, &suspend_size);
+		if (ret)
+			goto err_suspend;
+
+		group->protm_suspend_hw_buf = panthor_fw_alloc_suspend_buf_mem(ptdev, gpu_va,
+									       suspend_size);
+		if (IS_ERR(group->protm_suspend_hw_buf)) {
+			ret = PTR_ERR(group->protm_suspend_hw_buf);
+			group->protm_suspend_hw_buf = NULL;
+			goto err_suspend;
+		}
+	}
+
 	group_get(group);
 
 	/* Dummy doorbell allocation: doorbell is assigned to the group and
@@ -1944,6 +2142,20 @@ group_bind_locked(struct panthor_group *group, u32 csg_id)
 	}
 
 	return 0;
+
+err_suspend:
+	if (fw_type == 2) {
+		panthor_kernel_bo_destroy(group->protm_suspend_hw_buf);
+		group->protm_suspend_hw_buf = NULL;
+		panthor_kernel_bo_destroy(group->suspend_hw_buf);
+		group->suspend_hw_buf = NULL;
+	}
+	panthor_kernel_bo_destroy(group->protm_suspend_buf);
+	group->protm_suspend_buf = NULL;
+	panthor_kernel_bo_destroy(group->suspend_buf);
+	group->suspend_buf = NULL;
+	panthor_vm_idle(group->vm);
+	return ret;
 }
 
 /**
@@ -1956,6 +2168,7 @@ static int
 group_unbind_locked(struct panthor_group *group)
 {
 	struct panthor_device *ptdev = group->ptdev;
+	u8 fw_type = panthor_fw_get_type(ptdev);
 
 	lockdep_assert_held(&ptdev->scheduler->lock);
 
@@ -1979,8 +2192,28 @@ group_unbind_locked(struct panthor_group *group)
 	if (cancel_work(&group->tiler_oom_work))
 		group_put(group);
 
-	for (u32 i = 0; i < group->queue_count; i++)
+	for (u32 i = 0; i < group->queue_count; i++) {
+		struct panthor_queue *queue = group->queues[i];
+
+		if (fw_type == 2) {
+			queue->insert = queue->iface.input->insert;
+			queue->extract = queue->iface.output->extract;
+			queue->iface.input = NULL;
+			queue->iface.output = NULL;
+		}
 		group->queues[i]->doorbell_id = -1;
+	}
+
+	if (fw_type == 2) {
+		panthor_kernel_bo_destroy(group->protm_suspend_hw_buf);
+		group->protm_suspend_hw_buf = NULL;
+		panthor_kernel_bo_destroy(group->suspend_hw_buf);
+		group->suspend_hw_buf = NULL;
+	}
+	panthor_kernel_bo_destroy(group->protm_suspend_buf);
+	group->protm_suspend_buf = NULL;
+	panthor_kernel_bo_destroy(group->suspend_buf);
+	group->suspend_buf = NULL;
 
 	group_put(group);
 	return 0;
@@ -2002,17 +2235,51 @@ static const struct dma_fence_ops panthor_queue_fence_ops = {
 };
 
 struct panthor_csg_slots_upd_ctx {
-	u32 update_mask;
-	u32 timedout_mask;
+	unsigned long *update_mask;
+	unsigned long *timedout_mask;
 	struct {
 		u32 value;
 		u32 mask;
-	} requests[MAX_CSGS];
+	} *requests;
 };
 
-static void csgs_upd_ctx_init(struct panthor_csg_slots_upd_ctx *ctx)
+static int csgs_upd_ctx_init(struct panthor_csg_slots_upd_ctx *ctx,
+			     unsigned int max_csgs)
 {
 	memset(ctx, 0, sizeof(*ctx));
+	ctx->update_mask = bitmap_zalloc(max_csgs, GFP_KERNEL);
+	if (!ctx->update_mask)
+		goto err_update_mask;
+	ctx->timedout_mask = bitmap_zalloc(max_csgs, GFP_KERNEL);
+	if (!ctx->timedout_mask)
+		goto err_timedout_mask;
+	ctx->requests = kcalloc(max_csgs, sizeof(*ctx->requests), GFP_KERNEL);
+	if (!ctx->requests)
+		goto err_requests;
+
+	return 0;
+
+err_requests:
+	bitmap_free(ctx->timedout_mask);
+err_timedout_mask:
+	bitmap_free(ctx->update_mask);
+err_update_mask:
+	return -ENOMEM;
+}
+
+static void csgs_upd_ctx_reset(struct panthor_csg_slots_upd_ctx *ctx,
+			       unsigned int max_csgs)
+{
+	memset(ctx->requests, 0, max_csgs * sizeof(*ctx->requests));
+	bitmap_zero(ctx->timedout_mask, max_csgs);
+	bitmap_zero(ctx->update_mask, max_csgs);
+}
+
+static void csgs_upd_ctx_fini(struct panthor_csg_slots_upd_ctx *ctx)
+{
+	kfree(ctx->requests);
+	bitmap_free(ctx->timedout_mask);
+	bitmap_free(ctx->update_mask);
 }
 
 static void csgs_upd_ctx_queue_reqs(struct panthor_device *ptdev,
@@ -2025,43 +2292,30 @@ static void csgs_upd_ctx_queue_reqs(struct panthor_device *ptdev,
 
 	ctx->requests[csg_id].value = (ctx->requests[csg_id].value & ~mask) | (value & mask);
 	ctx->requests[csg_id].mask |= mask;
-	ctx->update_mask |= BIT(csg_id);
+	set_bit(csg_id, ctx->update_mask);
 }
 
 static int csgs_upd_ctx_apply_locked(struct panthor_device *ptdev,
 				     struct panthor_csg_slots_upd_ctx *ctx)
 {
 	struct panthor_scheduler *sched = ptdev->scheduler;
-	u32 update_slots = ctx->update_mask;
+	u32 csg_id;
 
 	lockdep_assert_held(&sched->lock);
 
-	if (!ctx->update_mask)
+	if (bitmap_empty(ctx->update_mask, sched->csg_slot_count))
 		return 0;
 
-	while (update_slots) {
-		struct panthor_fw_csg_iface *csg_iface;
-		u32 csg_id = ffs(update_slots) - 1;
+	for_each_set_bit(csg_id, ctx->update_mask, sched->csg_slot_count) {
+		struct panthor_fw_csg_iface *csg_iface =
+			panthor_fw_get_csg_iface(ptdev, csg_id);
+		u32 req_mask = ctx->requests[csg_id].mask, acked;
+		int ret;
 
-		update_slots &= ~BIT(csg_id);
-		csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
 		panthor_fw_update_reqs(csg_iface, req,
 				       ctx->requests[csg_id].value,
 				       ctx->requests[csg_id].mask);
-	}
-
-	panthor_fw_ring_csg_doorbells(ptdev, ctx->update_mask);
-
-	update_slots = ctx->update_mask;
-	while (update_slots) {
-		struct panthor_fw_csg_iface *csg_iface;
-		u32 csg_id = ffs(update_slots) - 1;
-		u32 req_mask = ctx->requests[csg_id].mask, acked;
-		int ret;
-
-		update_slots &= ~BIT(csg_id);
-		csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
-
+		panthor_fw_ring_csg_doorbells(ptdev, csg_id);
 		ret = panthor_fw_csg_wait_acks(ptdev, csg_id, req_mask, &acked, 100);
 		if (ret && !panthor_aw_has_gpu_access(ptdev))
 			ret = 0;
@@ -2078,11 +2332,11 @@ static int csgs_upd_ctx_apply_locked(struct panthor_device *ptdev,
 		if (ret && acked != req_mask &&
 		    ((csg_iface->input->req ^ csg_iface->output->ack) & req_mask) != 0) {
 			drm_err(&ptdev->base, "CSG %d update request timedout", csg_id);
-			ctx->timedout_mask |= BIT(csg_id);
+			set_bit(csg_id, ctx->timedout_mask);
 		}
 	}
 
-	if (ctx->timedout_mask)
+	if (!bitmap_empty(ctx->timedout_mask, sched->csg_slot_count))
 		return -ETIMEDOUT;
 
 	return 0;
@@ -2097,7 +2351,7 @@ struct panthor_sched_tick_ctx {
 	u32 as_count;
 	bool immediate_tick;
 	bool stop_tick;
-	u32 csg_upd_failed_mask;
+	unsigned long *csg_upd_failed_mask;
 };
 
 static bool
@@ -2195,7 +2449,18 @@ tick_ctx_init(struct panthor_scheduler *sched,
 	u32 i;
 
 	memset(ctx, 0, sizeof(*ctx));
-	csgs_upd_ctx_init(&upd_ctx);
+	ctx->csg_upd_failed_mask = bitmap_zalloc(sched->csg_slot_count, GFP_KERNEL);
+	if (!ctx->csg_upd_failed_mask) {
+		drm_err(&ptdev->base, "Failed to create failed mask bitmap");
+		return;
+	}
+
+	ret = csgs_upd_ctx_init(&upd_ctx, sched->csg_slot_count);
+	if (ret) {
+		drm_err(&ptdev->base, "Failed to init update context");
+		bitmap_free(ctx->csg_upd_failed_mask);
+		return;
+	}
 
 	ctx->stop_tick = true;
 	for (i = 0; i < ARRAY_SIZE(ctx->groups); i++) {
@@ -2235,8 +2500,11 @@ tick_ctx_init(struct panthor_scheduler *sched,
 	ret = csgs_upd_ctx_apply_locked(ptdev, &upd_ctx);
 	if (ret) {
 		panthor_device_schedule_reset(ptdev);
-		ctx->csg_upd_failed_mask |= upd_ctx.timedout_mask;
+		bitmap_or(ctx->csg_upd_failed_mask, ctx->csg_upd_failed_mask,
+			  upd_ctx.timedout_mask, sched->csg_slot_count);
 	}
+
+	csgs_upd_ctx_fini(&upd_ctx);
 }
 
 static void
@@ -2310,7 +2578,7 @@ tick_ctx_cleanup(struct panthor_scheduler *sched,
 			/* If everything went fine, we should only have groups
 			 * to be terminated in the old_groups lists.
 			 */
-			drm_WARN_ON(&ptdev->base, !ctx->csg_upd_failed_mask &&
+			drm_WARN_ON(&ptdev->base, bitmap_empty(ctx->csg_upd_failed_mask, sched->csg_slot_count) &&
 				    group_can_run(group));
 
 			if (!group_can_run(group)) {
@@ -2334,7 +2602,8 @@ tick_ctx_cleanup(struct panthor_scheduler *sched,
 		 * be empty.
 		 */
 		drm_WARN_ON(&ptdev->base,
-			    !ctx->csg_upd_failed_mask && !list_empty(&ctx->groups[i]));
+			    bitmap_empty(ctx->csg_upd_failed_mask, sched->csg_slot_count) &&
+			    !list_empty(&ctx->groups[i]));
 
 		list_for_each_entry_safe(group, tmp, &ctx->groups[i], run_node) {
 			if (group->csg_id >= 0) {
@@ -2348,6 +2617,8 @@ tick_ctx_cleanup(struct panthor_scheduler *sched,
 			group_put(group);
 		}
 	}
+
+	bitmap_free(ctx->csg_upd_failed_mask);
 }
 
 static void
@@ -2361,7 +2632,11 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 	struct panthor_csg_slots_upd_ctx upd_ctx;
 	int ret;
 
-	csgs_upd_ctx_init(&upd_ctx);
+	ret = csgs_upd_ctx_init(&upd_ctx, sched->csg_slot_count);
+	if (ret) {
+		drm_err(&ptdev->base, "Failed to init update context");
+		return;
+	}
 
 	for (prio = PANTHOR_CSG_PRIORITY_COUNT - 1; prio >= 0; prio--) {
 		/* Suspend or terminate evicted groups. */
@@ -2398,9 +2673,10 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 			panthor_fw_csg_endpoint_req_update(ptdev, csg_iface,
 							   CSG_EP_REQ_PRIORITY(new_csg_prio),
 							   CSG_EP_REQ_PRIORITY_MASK);
-			csgs_upd_ctx_queue_reqs(ptdev, &upd_ctx, csg_id,
-						csg_iface->output->ack ^ CSG_ENDPOINT_CONFIG,
-						CSG_ENDPOINT_CONFIG);
+			if (panthor_fw_get_type(ptdev) == 1)
+				csgs_upd_ctx_queue_reqs(ptdev, &upd_ctx, csg_id,
+							csg_iface->output->ack ^ CSG_ENDPOINT_CONFIG,
+							CSG_ENDPOINT_CONFIG);
 			new_csg_prio--;
 		}
 	}
@@ -2408,8 +2684,9 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 	ret = csgs_upd_ctx_apply_locked(ptdev, &upd_ctx);
 	if (ret) {
 		panthor_device_schedule_reset(ptdev);
-		ctx->csg_upd_failed_mask |= upd_ctx.timedout_mask;
-		return;
+		bitmap_or(ctx->csg_upd_failed_mask, ctx->csg_upd_failed_mask,
+			  upd_ctx.timedout_mask, sched->csg_slot_count);
+		goto tick_ctx_apply_cleanup;
 	}
 
 	/* Unbind evicted groups. */
@@ -2423,13 +2700,13 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 			free_csg_slots |= BIT(i);
 	}
 
-	csgs_upd_ctx_init(&upd_ctx);
+	csgs_upd_ctx_reset(&upd_ctx, sched->csg_slot_count);
 	new_csg_prio = MAX_CSG_PRIO;
 
 	/* Start new groups. */
 	for (prio = PANTHOR_CSG_PRIORITY_COUNT - 1; prio >= 0; prio--) {
 		list_for_each_entry(group, &ctx->groups[prio], run_node) {
-			int csg_id = group->csg_id;
+			int csg_id = group->csg_id, ret;
 			struct panthor_fw_csg_iface *csg_iface;
 
 			if (csg_id >= 0) {
@@ -2446,8 +2723,8 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 			ret = group_bind_locked(group, csg_id);
 			if (ret) {
 				panthor_device_schedule_reset(ptdev);
-				ctx->csg_upd_failed_mask |= BIT(csg_id);
-				return;
+				set_bit(csg_id, ctx->csg_upd_failed_mask);
+				goto tick_ctx_apply_cleanup;
 			}
 
 			csg_slot_prog_locked(ptdev, csg_id, new_csg_prio--);
@@ -2455,9 +2732,10 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 						group->state == PANTHOR_CS_GROUP_SUSPENDED ?
 						CSG_STATE_RESUME : CSG_STATE_START,
 						CSG_STATE_MASK);
-			csgs_upd_ctx_queue_reqs(ptdev, &upd_ctx, csg_id,
-						csg_iface->output->ack ^ CSG_ENDPOINT_CONFIG,
-						CSG_ENDPOINT_CONFIG);
+			if (panthor_fw_get_type(ptdev) == 1)
+				csgs_upd_ctx_queue_reqs(ptdev, &upd_ctx, csg_id,
+							csg_iface->output->ack ^ CSG_ENDPOINT_CONFIG,
+							CSG_ENDPOINT_CONFIG);
 			free_csg_slots &= ~BIT(csg_id);
 		}
 	}
@@ -2465,8 +2743,9 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 	ret = csgs_upd_ctx_apply_locked(ptdev, &upd_ctx);
 	if (ret) {
 		panthor_device_schedule_reset(ptdev);
-		ctx->csg_upd_failed_mask |= upd_ctx.timedout_mask;
-		return;
+		bitmap_or(ctx->csg_upd_failed_mask, ctx->csg_upd_failed_mask,
+			  upd_ctx.timedout_mask, sched->csg_slot_count);
+		goto tick_ctx_apply_cleanup;
 	}
 
 	for (prio = PANTHOR_CSG_PRIORITY_COUNT - 1; prio >= 0; prio--) {
@@ -2502,6 +2781,9 @@ tick_ctx_apply(struct panthor_scheduler *sched, struct panthor_sched_tick_ctx *c
 
 	sched->used_csg_slot_count = ctx->group_count;
 	sched->might_have_idle_groups = ctx->idle_group_count > 0;
+
+tick_ctx_apply_cleanup:
+	csgs_upd_ctx_fini(&upd_ctx);
 }
 
 static u64
@@ -2559,7 +2841,7 @@ static void tick_work(struct work_struct *work)
 		goto out_unlock;
 
 	tick_ctx_init(sched, &ctx);
-	if (ctx.csg_upd_failed_mask)
+	if (!bitmap_empty(ctx.csg_upd_failed_mask, sched->csg_slot_count))
 		goto out_cleanup_ctx;
 
 	if (!full_tick) {
@@ -2620,7 +2902,7 @@ static void tick_work(struct work_struct *work)
 	}
 
 	tick_ctx_apply(sched, &ctx);
-	if (ctx.csg_upd_failed_mask)
+	if (!bitmap_empty(ctx.csg_upd_failed_mask, sched->csg_slot_count))
 		goto out_cleanup_ctx;
 
 	if (ctx.idle_group_count == ctx.group_count) {
@@ -2840,6 +3122,9 @@ static void panthor_group_stop(struct panthor_group *group)
 	for (u32 i = 0; i < group->queue_count; i++)
 		queue_stop(group->queues[i], NULL);
 
+	if (group->csg_id >= 0)
+		panthor_fw_disable_group(group->ptdev, group->csg_id);
+
 	group_get(group);
 	list_move_tail(&group->run_node, &sched->reset.stopped_groups);
 }
@@ -2864,6 +3149,7 @@ static void panthor_group_start(struct panthor_group *group)
 		group_queue_work(group, term);
 	}
 
+	panthor_fw_enable_group(group->ptdev, group->csg_id);
 	group_put(group);
 }
 
@@ -2901,12 +3187,32 @@ void panthor_sched_resume(struct panthor_device *ptdev)
 void panthor_sched_suspend(struct panthor_device *ptdev)
 {
 	struct panthor_scheduler *sched = ptdev->scheduler;
-	struct panthor_csg_slots_upd_ctx upd_ctx;
-	u32 suspended_slots;
-	u32 i;
+	struct panthor_csg_slots_upd_ctx upd_ctx, temp_ctx;
+	unsigned long *suspended_slots = bitmap_zalloc(sched->csg_slot_count, GFP_KERNEL);
+	bool flush_caches_failed = false;
+	u32 i, csg_id;
+	int ret;
+
+	if (!suspended_slots) {
+		drm_err(&ptdev->base, "Failed to allocate temp bitmap");
+		return;
+	}
+
+	ret = csgs_upd_ctx_init(&upd_ctx, sched->csg_slot_count);
+	if (ret) {
+		drm_err(&ptdev->base, "Failed to init update context");
+		return;
+	}
+
+	ret = csgs_upd_ctx_init(&temp_ctx, sched->csg_slot_count);
+	if (ret) {
+		drm_err(&ptdev->base, "Failed to init temp context");
+		csgs_upd_ctx_fini(&upd_ctx);
+		return;
+	}
 
 	mutex_lock(&sched->lock);
-	csgs_upd_ctx_init(&upd_ctx);
+
 	for (i = 0; i < sched->csg_slot_count; i++) {
 		struct panthor_csg_slot *csg_slot = &sched->csg_slots[i];
 
@@ -2918,76 +3224,64 @@ void panthor_sched_suspend(struct panthor_device *ptdev)
 		}
 	}
 
-	suspended_slots = upd_ctx.update_mask;
+	bitmap_copy(suspended_slots, upd_ctx.update_mask, sched->csg_slot_count);
 
 	csgs_upd_ctx_apply_locked(ptdev, &upd_ctx);
-	suspended_slots &= ~upd_ctx.timedout_mask;
+	bitmap_andnot(suspended_slots, suspended_slots, upd_ctx.timedout_mask, sched->csg_slot_count);
 
-	if (upd_ctx.timedout_mask) {
-		u32 slot_mask = upd_ctx.timedout_mask;
+	for_each_set_bit(csg_id, upd_ctx.timedout_mask, sched->csg_slot_count) {
+		struct panthor_csg_slot *csg_slot = &sched->csg_slots[csg_id];
 
 		drm_err(&ptdev->base, "CSG suspend failed, escalating to termination");
-		csgs_upd_ctx_init(&upd_ctx);
-		while (slot_mask) {
-			u32 csg_id = ffs(slot_mask) - 1;
-			struct panthor_csg_slot *csg_slot = &sched->csg_slots[csg_id];
 
-			/* If the group was still usable before that point, we consider
-			 * it innocent.
-			 */
-			if (group_can_run(csg_slot->group))
-				csg_slot->group->innocent = true;
+		/* If the group was still usable before that point, we consider
+		 * it innocent.
+		 */
+		if (group_can_run(csg_slot->group))
+			csg_slot->group->innocent = true;
 
-			/* We consider group suspension failures as fatal and flag the
-			 * group as unusable by setting timedout=true.
-			 */
-			atomic_set(&csg_slot->group->timedout, true);
+		/* We consider group suspension failures as fatal and flag the
+		 * group as unusable by setting timedout=true.
+		 */
+		atomic_set(&csg_slot->group->timedout, true);
 
-			csgs_upd_ctx_queue_reqs(ptdev, &upd_ctx, csg_id,
-						CSG_STATE_TERMINATE,
-						CSG_STATE_MASK);
-			slot_mask &= ~BIT(csg_id);
-		}
+		csgs_upd_ctx_queue_reqs(ptdev, &upd_ctx, csg_id,
+					CSG_STATE_TERMINATE,
+					CSG_STATE_MASK);
+	}
 
+	if (!bitmap_empty(upd_ctx.timedout_mask, sched->csg_slot_count))
 		csgs_upd_ctx_apply_locked(ptdev, &upd_ctx);
 
-		slot_mask = upd_ctx.timedout_mask;
-		while (slot_mask) {
-			u32 csg_id = ffs(slot_mask) - 1;
-			struct panthor_csg_slot *csg_slot = &sched->csg_slots[csg_id];
-			struct panthor_group *group = csg_slot->group;
+	for_each_set_bit(csg_id, temp_ctx.timedout_mask, sched->csg_slot_count) {
+		struct panthor_csg_slot *csg_slot = &sched->csg_slots[csg_id];
+		struct panthor_group *group = csg_slot->group;
 
-			/* Terminate command timedout, but the soft-reset will
-			 * automatically terminate all active groups, so let's
-			 * force the state to halted here.
+		/* Terminate command timedout, but the soft-reset will
+		 * automatically terminate all active groups, so let's
+		 * force the state to halted here.
+		 */
+		if (group->state != PANTHOR_CS_GROUP_TERMINATED) {
+			group->state = PANTHOR_CS_GROUP_TERMINATED;
+
+			/* Reset the queue slots manually if the termination
+			 * request failed.
 			 */
-			if (group->state != PANTHOR_CS_GROUP_TERMINATED) {
-				group->state = PANTHOR_CS_GROUP_TERMINATED;
-
-				/* Reset the queue slots manually if the termination
-				 * request failed.
-				 */
-				for (i = 0; i < group->queue_count; i++) {
-					if (group->queues[i])
-						cs_slot_reset_locked(ptdev, csg_id, i);
-				}
+			for (i = 0; i < group->queue_count; i++) {
+				if (group->queues[i])
+					cs_slot_reset_locked(ptdev, csg_id, i);
 			}
-			slot_mask &= ~BIT(csg_id);
 		}
 	}
 
 	/* Flush L2 and LSC caches to make sure suspend state is up-to-date.
 	 * If the flush fails, flag all queues for termination.
 	 */
-	if (suspended_slots) {
-		bool flush_caches_failed = false;
-		u32 slot_mask = suspended_slots;
-
+	if (!bitmap_empty(suspended_slots, sched->csg_slot_count)) {
 		if (panthor_gpu_flush_caches(ptdev, CACHE_CLEAN, CACHE_CLEAN, 0))
 			flush_caches_failed = true;
 
-		while (slot_mask) {
-			u32 csg_id = ffs(slot_mask) - 1;
+		for_each_set_bit(csg_id, suspended_slots, sched->csg_slot_count) {
 			struct panthor_csg_slot *csg_slot = &sched->csg_slots[csg_id];
 
 			if (flush_caches_failed) {
@@ -2996,8 +3290,6 @@ void panthor_sched_suspend(struct panthor_device *ptdev)
 				guard(spinlock)(&sched->events_lock);
 				csg_slot_sync_update_locked(ptdev, csg_id);
 			}
-
-			slot_mask &= ~BIT(csg_id);
 		}
 	}
 
@@ -3026,6 +3318,9 @@ void panthor_sched_suspend(struct panthor_device *ptdev)
 		group_put(group);
 	}
 	mutex_unlock(&sched->lock);
+	csgs_upd_ctx_fini(&temp_ctx);
+	csgs_upd_ctx_fini(&upd_ctx);
+	bitmap_free(suspended_slots);
 }
 
 void panthor_sched_pre_reset(struct panthor_device *ptdev)
@@ -3333,7 +3628,7 @@ queue_run_job(struct drm_sched_job *sched_job)
 	if (queue->profiling.seqno == queue->profiling.slot_count)
 		queue->profiling.seqno = 0;
 
-	job->ringbuf.start = queue->iface.input->insert;
+	job->ringbuf.start = panthor_fw_get_type(ptdev) == 2 ? queue->insert : queue->iface.input->insert;
 
 	get_job_cs_params(job, &cs_params);
 	prepare_job_instrs(&cs_params, &instrs);
@@ -3350,8 +3645,11 @@ queue_run_job(struct drm_sched_job *sched_job)
 	 */
 	wmb();
 
-	queue->iface.input->extract = queue->iface.output->extract;
-	queue->iface.input->insert = job->ringbuf.end;
+	queue->insert = job->ringbuf.end;
+	if (queue->iface.input) {
+		queue->iface.input->extract = queue->iface.output->extract;
+		queue->iface.input->insert = job->ringbuf.end;
+	}
 
 	if (group->csg_id < 0) {
 		group_schedule_locked(group, BIT(job->queue_idx));
@@ -3498,6 +3796,7 @@ group_create_queue(struct panthor_group *group,
 	};
 	struct drm_gpu_scheduler *drm_sched;
 	struct panthor_queue *queue;
+	u8 fw_type;
 	int ret;
 
 	if (args->pad[0] || args->pad[1] || args->pad[2])
@@ -3538,14 +3837,17 @@ group_create_queue(struct panthor_group *group,
 	if (ret)
 		goto err_free_queue;
 
-	queue->iface.mem = panthor_fw_alloc_queue_iface_mem(group->ptdev,
-							    &queue->iface.input,
-							    &queue->iface.output,
-							    &queue->iface.input_fw_va,
-							    &queue->iface.output_fw_va);
-	if (IS_ERR(queue->iface.mem)) {
-		ret = PTR_ERR(queue->iface.mem);
-		goto err_free_queue;
+	fw_type = panthor_fw_get_type(group->ptdev);
+	if (fw_type == 1) {
+		queue->iface.mem = panthor_fw_alloc_queue_iface_mem(group->ptdev,
+								    &queue->iface.input,
+								    &queue->iface.output,
+								    &queue->iface.input_fw_va,
+								    &queue->iface.output_fw_va);
+		if (IS_ERR(queue->iface.mem)) {
+			ret = PTR_ERR(queue->iface.mem);
+			goto err_free_queue;
+		}
 	}
 
 	queue->profiling.slot_count =
@@ -3614,20 +3916,21 @@ static void add_group_kbo_sizes(struct panthor_device *ptdev,
 	if (drm_WARN_ON(&ptdev->base, ptdev != group->ptdev))
 		return;
 
-	group->fdinfo.kbo_sizes += group->suspend_buf->obj->size;
-	group->fdinfo.kbo_sizes += group->protm_suspend_buf->obj->size;
-	group->fdinfo.kbo_sizes += group->syncobjs->obj->size;
+	if (group->suspend_buf)
+		group->fdinfo.kbo_sizes += group->suspend_buf->obj->size;
+	if (group->protm_suspend_buf)
+		group->fdinfo.kbo_sizes += group->protm_suspend_buf->obj->size;
+	group->fdinfo.kbo_sizes += panthor_kernel_bo_size(group->syncobjs);
 
 	for (i = 0; i < group->queue_count; i++) {
 		queue =	group->queues[i];
 		group->fdinfo.kbo_sizes += queue->ringbuf->obj->size;
-		group->fdinfo.kbo_sizes += queue->iface.mem->obj->size;
+		if (queue->iface.mem)
+			group->fdinfo.kbo_sizes += queue->iface.mem->obj->size;
 		group->fdinfo.kbo_sizes += queue->profiling.slots->obj->size;
 	}
 }
 
-#define MAX_GROUPS_PER_POOL		128
-
 int panthor_group_create(struct panthor_file *pfile,
 			 const struct drm_panthor_group_create *group_args,
 			 const struct drm_panthor_queue_create *queue_args,
@@ -3636,9 +3939,8 @@ int panthor_group_create(struct panthor_file *pfile,
 	struct panthor_device *ptdev = pfile->ptdev;
 	struct panthor_group_pool *gpool = pfile->groups;
 	struct panthor_scheduler *sched = ptdev->scheduler;
-	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, 0);
 	struct panthor_group *group = NULL;
-	u32 gid, i, suspend_size;
+	u32 gid, i;
 	int ret;
 
 	if (group_args->pad)
@@ -3686,55 +3988,19 @@ int panthor_group_create(struct panthor_file *pfile,
 	group->vm = panthor_vm_pool_get_vm(pfile->vms, group_args->vm_id);
 	if (!group->vm) {
 		ret = -EINVAL;
-		goto err_put_group;
-	}
-
-	suspend_size = csg_iface->control->suspend_size;
-	group->suspend_buf = panthor_fw_alloc_suspend_buf_mem(ptdev, suspend_size);
-	if (IS_ERR(group->suspend_buf)) {
-		ret = PTR_ERR(group->suspend_buf);
-		group->suspend_buf = NULL;
-		goto err_put_group;
-	}
-
-	suspend_size = csg_iface->control->protm_suspend_size;
-	group->protm_suspend_buf = panthor_fw_alloc_suspend_buf_mem(ptdev, suspend_size);
-	if (IS_ERR(group->protm_suspend_buf)) {
-		ret = PTR_ERR(group->protm_suspend_buf);
-		group->protm_suspend_buf = NULL;
-		goto err_put_group;
+		goto err_get_group_vm;
 	}
 
-	group->syncobjs = panthor_kernel_bo_create(ptdev, group->vm,
-						   group_args->queues.count *
-						   sizeof(struct panthor_syncobj_64b),
-						   DRM_PANTHOR_BO_NO_MMAP,
-						   DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
-						   DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
-						   false, PANTHOR_VM_KERNEL_AUTO_VA,
-						   "Group sync objects");
-	if (IS_ERR(group->syncobjs)) {
-		ret = PTR_ERR(group->syncobjs);
-		goto err_put_group;
-	}
-
-	ret = panthor_kernel_bo_vmap(group->syncobjs);
-	if (ret)
-		goto err_put_group;
-
-	memset(group->syncobjs->kmap, 0,
-	       group_args->queues.count * sizeof(struct panthor_syncobj_64b));
-
 	ret = xa_alloc(&gpool->xa, &gid, group, XA_LIMIT(1, MAX_GROUPS_PER_POOL), GFP_KERNEL);
 	if (ret)
-		goto err_put_group;
+		goto err_gid_alloc;
 
 	for (i = 0; i < group_args->queues.count; i++) {
 		group->queues[i] = group_create_queue(group, &queue_args[i], drm_client_id, gid, i);
 		if (IS_ERR(group->queues[i])) {
 			ret = PTR_ERR(group->queues[i]);
 			group->queues[i] = NULL;
-			goto err_erase_gid;
+			goto err_alloc_buf;
 		}
 
 		group->queue_count++;
@@ -3742,6 +4008,15 @@ int panthor_group_create(struct panthor_file *pfile,
 
 	group->idle_queues = GENMASK(group->queue_count - 1, 0);
 
+	/*
+	 * Move the sync objects buffer creation here to use the actual
+	 * group->queue_count rather than caller provided group_args->queues.count
+	 */
+	group->syncobjs = panthor_fw_alloc_ctx_syncbuf(ptdev,
+						       group->vm,
+						       group->queue_count *
+						       sizeof(struct panthor_syncobj_64b));
+
 	mutex_lock(&sched->reset.lock);
 	if (atomic_read(&sched->reset.in_progress)) {
 		panthor_group_stop(group);
@@ -3762,10 +4037,11 @@ int panthor_group_create(struct panthor_file *pfile,
 
 	return gid;
 
-err_erase_gid:
+err_alloc_buf:
 	xa_erase(&gpool->xa, gid);
-
-err_put_group:
+err_gid_alloc:
+	panthor_vm_put(group->vm);
+err_get_group_vm:
 	group_put(group);
 	return ret;
 }
@@ -4091,9 +4367,6 @@ static void panthor_sched_fini(struct drm_device *ddev, void *res)
 
 int panthor_sched_init(struct panthor_device *ptdev)
 {
-	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
-	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, 0);
-	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, 0, 0);
 	struct panthor_scheduler *sched;
 	u32 gpu_as_count, num_groups;
 	int prio, ret;
@@ -4102,10 +4375,11 @@ int panthor_sched_init(struct panthor_device *ptdev)
 	if (!sched)
 		return -ENOMEM;
 
-	/* The highest bit in JOB_INT_* is reserved for globabl IRQs. That
-	 * leaves 31 bits for CSG IRQs, hence the MAX_CSGS clamp here.
+	/* For now we clamp the maximum number of groups to MAX_CSGS, even
+	 * if the firmware supports more groups, to keep backwards
+	 * compatibility with user space.
 	 */
-	num_groups = min_t(u32, MAX_CSGS, glb_iface->control->group_num);
+	num_groups = min_t(u32, MAX_CSGS, panthor_fw_get_num_groups(ptdev));
 
 	/* The FW-side scheduler might deadlock if two groups with the same
 	 * priority try to access a set of resources that overlaps, with part
@@ -4127,10 +4401,15 @@ int panthor_sched_init(struct panthor_device *ptdev)
 		return -EINVAL;
 	}
 
+	sched->csg_slots = drmm_kcalloc(&ptdev->base, num_groups,
+					sizeof(*sched->csg_slots), GFP_KERNEL);
+	if (!sched->csg_slots)
+		return -ENOMEM;
+
 	sched->ptdev = ptdev;
-	sched->sb_slot_count = CS_FEATURES_SCOREBOARDS(cs_iface->control->features);
 	sched->csg_slot_count = num_groups;
-	sched->cs_slot_count = csg_iface->control->stream_num;
+	sched->cs_slot_count = panthor_fw_get_num_streams(ptdev);
+	sched->sb_slot_count = panthor_fw_get_cs_num_sbs(ptdev);
 	sched->as_slot_count = gpu_as_count;
 	ptdev->csif_info.csg_slot_count = sched->csg_slot_count;
 	ptdev->csif_info.cs_slot_count = sched->cs_slot_count;
diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_drm.h
index da9f8f82413cf..63719d1db4a58 100644
--- a/include/uapi/drm/panthor_drm.h
+++ b/include/uapi/drm/panthor_drm.h
@@ -645,6 +645,22 @@ enum drm_panthor_vm_bind_op_flags {
 	 */
 	DRM_PANTHOR_VM_BIND_OP_MAP_SPARSE = 1 << 3,
 
+	/**
+	 * @DRM_PANTHOR_VM_BIND_OP_SYNCBUF: The operation is targeting the syncbuf
+	 * address space.
+	 *
+	 * When this flag is set and the operation is a map, the
+	 * drm_panthor_vm_bind_op::va must be zero, and an address
+	 * in the syncbuf address space will be selected and returned through this
+	 * field.
+	 *
+	 * This flag can't be set if the VM_BIND is asynchronous
+	 * (drm_panthor_vm_bind_op::syncs array not empty).
+	 *
+	 * This flag is only supported on v15+.
+	 */
+	DRM_PANTHOR_VM_BIND_OP_SYNCBUF = 1 << 4,
+
 	/**
 	 * @DRM_PANTHOR_VM_BIND_OP_TYPE_MASK: Mask used to determine the type of operation.
 	 */
-- 
2.56.1

