Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AA3606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BXdSQfN4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93B7311353F;
	Fri, 11 Dec 2026 17:35:53 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 2FA2E10EE3E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:35:40 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1755C1764;
 Fri, 11 Dec 2026 09:35:37 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 02FA93F7B4;
 Fri, 11 Dec 2026 09:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797010539; bh=MRZWD74U8rjzZnfE+d74uQTgqQRBtYtJQc7/eQdtag4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=BXdSQfN4MkePnlUqEbq9ciqfIeSR1evuG5YR/O4CNWrKQU6RoLTpRmV/7meuQN6Qa
 MS1T46oI90sYrkAabQ9hfCtatOlonHPQ9ww7JEGWxy4e52F8sPH/Zk1QTUUqq5RZQW
 g0NUDz7/V+QDhM2YFsmdlmx9hBtUIfjE8t27R8zY=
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
Subject: [RFC PATCH 4/5] drm/panthor: Add support for dynamic firmware
 sections.
Date: Fri, 11 Dec 2026 17:35:07 +0000
Message-ID: <20261211173508.259296-5-liviu.dudau@arm.com>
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

Future Mali GPU firmware introduces the concept of dynamic sections:
memory shared with the kernel driver that gets backed on demand,
rather than being pre-allocated at firmware load time. Add support
for firmware sections being covered by sparse backing objects and
pre-allocate only the VA range in the FW space.

Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_fw.c | 278 +++++++++++++++++++++------
 1 file changed, 221 insertions(+), 57 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
index c1c93737f88ca..1528488f7a669 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.c
+++ b/drivers/gpu/drm/panthor/panthor_fw.c
@@ -105,6 +105,8 @@ enum panthor_fw_binary_entry_type {
 #define CSF_FW_BINARY_IFACE_ENTRY_CACHE_MODE_CACHED_COHERENT		(3 << 3)
 #define CSF_FW_BINARY_IFACE_ENTRY_CACHE_MODE_MASK			GENMASK(4, 3)
 #define CSF_FW_BINARY_IFACE_ENTRY_PROT					BIT(5)
+#define CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC				BIT(28)
+#define CSF_FW_BINARY_IFACE_ENTRY_FULLY_BACKED				BIT(29)
 #define CSF_FW_BINARY_IFACE_ENTRY_SHARED				BIT(30)
 #define CSF_FW_BINARY_IFACE_ENTRY_ZERO					BIT(31)
 
@@ -114,6 +116,8 @@ enum panthor_fw_binary_entry_type {
 	 CSF_FW_BINARY_IFACE_ENTRY_EX |					\
 	 CSF_FW_BINARY_IFACE_ENTRY_CACHE_MODE_MASK |			\
 	 CSF_FW_BINARY_IFACE_ENTRY_PROT |				\
+	 CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC |				\
+	 CSF_FW_BINARY_IFACE_ENTRY_FULLY_BACKED |			\
 	 CSF_FW_BINARY_IFACE_ENTRY_SHARED  |				\
 	 CSF_FW_BINARY_IFACE_ENTRY_ZERO)
 
@@ -166,6 +170,22 @@ struct panthor_fw_binary_iter {
 	size_t offset;
 };
 
+/**
+ * struct panthor_fw_section_mem - FW section memory mappings
+ */
+struct panthor_fw_section_mem {
+	/**
+	 * @node: Used to keep track of dynamic allocations of
+	 * firmware memory sections.
+	 */
+	struct list_head node;
+
+	/**
+	 * @kbo: The kernel buffer object backing the section.
+	 */
+	struct panthor_kernel_bo *kbo;
+};
+
 /**
  * struct panthor_fw_section - FW section
  */
@@ -176,8 +196,16 @@ struct panthor_fw_section {
 	/** @flags: Section flags, as encoded in the FW binary. */
 	u32 flags;
 
-	/** @mem: Section memory. */
-	struct panthor_kernel_bo *mem;
+	/** @vm_map_flags: VM mapping flags used for this section */
+	u32 vm_map_flags;
+
+	/** @mem_mappings: Section's memory mappings. */
+	struct list_head mem_mappings;
+
+	/**
+	 * @va_range: VA space allocated for this section.
+	 */
+	struct drm_mm_node va_range;
 
 	/**
 	 * @name: Name of the section, as specified in the binary.
@@ -281,6 +309,32 @@ struct panthor_vm *panthor_fw_vm(struct panthor_device *ptdev)
 	return ptdev->fw->vm;
 }
 
+static void *get_first_shared_section_addr(struct panthor_device *ptdev)
+{
+	struct panthor_fw_section_mem *mem;
+
+	mem = list_first_entry_or_null(&ptdev->fw->shared_section->mem_mappings,
+				       struct panthor_fw_section_mem, node);
+
+	if (mem && mem->kbo)
+		return mem->kbo->kmap;
+
+	return NULL;
+}
+
+static u64 get_first_shared_section_size(struct panthor_device *ptdev)
+{
+	struct panthor_fw_section_mem *mem;
+
+	mem = list_first_entry_or_null(&ptdev->fw->shared_section->mem_mappings,
+				       struct panthor_fw_section_mem, node);
+
+	if (mem && mem->kbo)
+		return panthor_kernel_bo_size(mem->kbo);
+
+	return 0;
+}
+
 /**
  * panthor_fw_get_glb_iface() - Get the global interface
  * @ptdev: Device.
@@ -466,25 +520,32 @@ static int panthor_fw_binary_sub_iter_init(struct panthor_device *ptdev,
 static void panthor_fw_init_section_mem(struct panthor_device *ptdev,
 					struct panthor_fw_section *section)
 {
-	bool was_mapped = !!section->mem->kmap;
+	struct panthor_fw_section_mem *mem;
 	int ret;
 
 	if (!section->data.size &&
 	    !(section->flags & CSF_FW_BINARY_IFACE_ENTRY_ZERO))
 		return;
 
-	ret = panthor_kernel_bo_vmap(section->mem);
-	if (drm_WARN_ON(&ptdev->base, ret))
+	if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC)
 		return;
 
-	memcpy(section->mem->kmap, section->data.buf, section->data.size);
-	if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_ZERO) {
-		memset(section->mem->kmap + section->data.size, 0,
-		       panthor_kernel_bo_size(section->mem) - section->data.size);
-	}
+	list_for_each_entry(mem, &section->mem_mappings, node) {
+		bool was_mapped = !!mem->kbo->kmap;
+
+		ret = panthor_kernel_bo_vmap(mem->kbo);
+		if (drm_WARN_ON(&ptdev->base, ret))
+			return;
 
-	if (!was_mapped)
-		panthor_kernel_bo_vunmap(section->mem);
+		memcpy(mem->kbo->kmap, section->data.buf, section->data.size);
+		if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_ZERO) {
+			memset(mem->kbo->kmap + section->data.size, 0,
+			       panthor_kernel_bo_size(mem->kbo) - section->data.size);
+		}
+
+		if (!was_mapped)
+			panthor_kernel_bo_vunmap(mem->kbo);
+	}
 }
 
 /**
@@ -630,7 +691,8 @@ static int panthor_fw_load_section_entry(struct panthor_device *ptdev,
 	if (!section)
 		return -ENOMEM;
 
-	list_add_tail(&section->node, &ptdev->fw->sections);
+	INIT_LIST_HEAD(&section->mem_mappings);
+
 	section->flags = hdr.flags;
 	section->data.size = data_size;
 
@@ -658,14 +720,15 @@ static int panthor_fw_load_section_entry(struct panthor_device *ptdev,
 	if (section_size) {
 		u32 cache_mode = hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_CACHE_MODE_MASK;
 		struct panthor_gem_object *bo;
-		u32 vm_map_flags = 0;
+		struct panthor_vm *vm = panthor_fw_vm(ptdev);
 		u64 va = hdr.va.start;
+		struct panthor_fw_section_mem *mem;
 
 		if (!(hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_WR))
-			vm_map_flags |= DRM_PANTHOR_VM_BIND_OP_MAP_READONLY;
+			section->vm_map_flags |= DRM_PANTHOR_VM_BIND_OP_MAP_READONLY;
 
 		if (!(hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_EX))
-			vm_map_flags |= DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC;
+			section->vm_map_flags |= DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC;
 
 		/* TODO: CSF_FW_BINARY_IFACE_ENTRY_CACHE_MODE_*_COHERENT are mapped to
 		 * non-cacheable for now. We might want to introduce a new
@@ -675,33 +738,60 @@ static int panthor_fw_load_section_entry(struct panthor_device *ptdev,
 		 * of IO-coherent systems.
 		 */
 		if (cache_mode != CSF_FW_BINARY_IFACE_ENTRY_CACHE_MODE_CACHED)
-			vm_map_flags |= DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED;
+			section->vm_map_flags |= DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED;
 
-		section->mem = panthor_kernel_bo_create(ptdev, panthor_fw_vm(ptdev),
-							section_size,
-							DRM_PANTHOR_BO_NO_MMAP,
-							vm_map_flags, false, va, "FW section");
-		if (IS_ERR(section->mem))
-			return PTR_ERR(section->mem);
+		if (!(hdr.flags & CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC)) {
+			/* only one object covering the whole section_size */
+			mem = kzalloc_obj(*mem);
 
-		if (drm_WARN_ON(&ptdev->base, section->mem->va_node.start != hdr.va.start))
-			return -EINVAL;
+			if (!mem)
+				return -ENOMEM;
+
+			mem->kbo = panthor_kernel_bo_create(ptdev, vm, section_size,
+							    DRM_PANTHOR_BO_NO_MMAP,
+							    section->vm_map_flags,
+							    false, va, "FW section");
+
+			if (IS_ERR(mem->kbo))
+				return PTR_ERR(mem->kbo);
 
-		if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_SHARED) {
-			ret = panthor_kernel_bo_vmap(section->mem);
-			if (ret)
+			if (drm_WARN_ON(&ptdev->base, mem->kbo->va_node.start != hdr.va.start))
+				return -EINVAL;
+
+			list_add_tail(&mem->node, &section->mem_mappings);
+
+			if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_SHARED) {
+				ret = panthor_kernel_bo_vmap(mem->kbo);
+				if (ret)
+					return ret;
+			}
+
+			section->va_range.start = panthor_kernel_bo_gpuva(mem->kbo);
+			section->va_range.size = panthor_kernel_bo_size(mem->kbo);
+		} else {
+			/* For dynamic sections, allocate the VA, but not the backing object(s) */
+			size_t size = ALIGN(section_size, vm_pgsz);
+
+			ret = panthor_vm_alloc_va(vm, va, size, &section->va_range);
+			if (ret)  {
+				drm_err(&ptdev->base, "panthor_vm_alloc_va returned %d\n", ret);
 				return ret;
+			}
+
 		}
 
 		panthor_fw_init_section_mem(ptdev, section);
+		list_add_tail(&section->node, &ptdev->fw->sections);
 
-		bo = to_panthor_bo(section->mem->obj);
+		list_for_each_entry(mem, &section->mem_mappings, node) {
+			bo = to_panthor_bo(mem->kbo->obj);
 
-		/* An sgt should have been requested when the kernel BO was GPU-mapped. */
-		if (drm_WARN_ON_ONCE(&ptdev->base, !bo->dmap.sgt))
-			return -EINVAL;
+			/* An sgt should have been requested when the kernel BO was GPU-mapped. */
+			if (drm_WARN_ON_ONCE(&ptdev->base, !bo->dmap.sgt))
+				return -EINVAL;
 
-		dma_sync_sgtable_for_device(ptdev->base.dev, bo->dmap.sgt, DMA_TO_DEVICE);
+			dma_sync_sgtable_for_device(ptdev->base.dev, bo->dmap.sgt, DMA_TO_DEVICE);
+		}
 	}
 
 	if (hdr.va.start == CSF_MCU_SHARED_REGION_START)
@@ -754,6 +844,7 @@ static void
 panthor_reload_fw_sections(struct panthor_device *ptdev, bool full_reload)
 {
 	struct panthor_fw_section *section;
+	struct panthor_fw_section_mem *mem;
 
 	list_for_each_entry(section, &ptdev->fw->sections, node) {
 		struct sg_table *sgt;
@@ -761,12 +852,17 @@ panthor_reload_fw_sections(struct panthor_device *ptdev, bool full_reload)
 		if (!full_reload && !(section->flags & CSF_FW_BINARY_IFACE_ENTRY_WR))
 			continue;
 
+		if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC)
+			continue;
+
 		panthor_fw_init_section_mem(ptdev, section);
 
-		/* An sgt should have been requested when the kernel BO was GPU-mapped. */
-		sgt = to_panthor_bo(section->mem->obj)->dmap.sgt;
-		if (!drm_WARN_ON_ONCE(&ptdev->base, !sgt))
-			dma_sync_sgtable_for_device(ptdev->base.dev, sgt, DMA_TO_DEVICE);
+		list_for_each_entry(mem, &section->mem_mappings, node) {
+			/* An sgt should have been requested when the kernel BO was GPU-mapped. */
+			sgt = to_panthor_bo(mem->kbo->obj)->dmap.sgt;
+			if (!drm_WARN_ON_ONCE(&ptdev->base, !sgt))
+				dma_sync_sgtable_for_device(ptdev->base.dev, sgt, DMA_TO_DEVICE);
+		}
 	}
 }
 
@@ -886,24 +982,82 @@ static int panthor_fw_load(struct panthor_device *ptdev)
  * iface_fw_to_cpu_addr() - Turn an MCU address into a CPU address
  * @ptdev: Device.
  * @mcu_va: MCU address.
- * @size: Size of the object pointed to by @mcu_va.
+ * @size: Size of the object pointed at by @mcu_va.
+ *
+ * Return a CPU address for an MCU address in a SHARED or DYNAMIC section.
+ * If the MCU address is in a dynamic section of the firmware, allocate memory for the
+ * section and map it into the firmware's VMA.
  *
- * Return: NULL if the object is not part of the shared section, non-NULL otherwise.
+ * Return: NULL if the object is not part of a shared section, non-NULL otherwise.
  */
 static void *iface_fw_to_cpu_addr(struct panthor_device *ptdev, u32 mcu_va, size_t size)
 {
-	u64 shared_mem_start = panthor_kernel_bo_gpuva(ptdev->fw->shared_section->mem);
-	size_t shared_mem_size = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
-	u64 offset;
+	struct panthor_fw_section *section = NULL;
+	void *addr = NULL;
 
-	if (mcu_va < shared_mem_start)
-		return NULL;
+	list_for_each_entry(section, &ptdev->fw->sections, node) {
+		u64 shared_mem_start = section->va_range.start;
+		size_t shared_mem_size = section->va_range.size;
+		struct panthor_fw_section_mem *mem = NULL;
+		u64 offset;
 
-	offset = mcu_va - shared_mem_start;
-	if (offset > shared_mem_size || size > shared_mem_size - offset)
-		return NULL;
+		if (mcu_va < shared_mem_start)
+			continue;
+
+		offset = mcu_va - shared_mem_start;
+		if (offset > shared_mem_size || size > shared_mem_size - offset)
+			continue;
+
+		list_for_each_entry(mem, &section->mem_mappings, node) {
+			shared_mem_start = panthor_kernel_bo_gpuva(mem->kbo);
+			shared_mem_size = panthor_kernel_bo_size(mem->kbo);
 
-	return ptdev->fw->shared_section->mem->kmap + offset;
+			if (mcu_va < shared_mem_start)
+				continue;
+
+			offset = mcu_va - shared_mem_start;
+			if (offset > shared_mem_size || size > shared_mem_size - offset)
+				continue;
+
+			addr = mem->kbo->kmap;
+			if (addr)
+				break;
+		}
+
+		if (!addr && (section->flags & CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC)) {
+			/* allocate a new memory chunk for the dynamic sections */
+			size_t align_size = ALIGN(size, panthor_vm_page_size(panthor_fw_vm(ptdev)));
+
+			mem = kzalloc_obj(*mem);
+			if (!mem)
+				return NULL;
+
+			mem->kbo = panthor_kernel_bo_create(ptdev, panthor_fw_vm(ptdev),
+							    align_size, DRM_PANTHOR_BO_NO_MMAP,
+							    section->vm_map_flags, true,
+							    mcu_va, "Dynamic FW section");
+
+			if (IS_ERR(mem->kbo)) {
+				kfree(mem);
+				return NULL;
+			}
+
+			list_add_tail(&mem->node, &section->mem_mappings);
+			if (panthor_kernel_bo_vmap(mem->kbo))
+				return NULL;
+
+			if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_ZERO)
+				memset(mem->kbo->kmap, 0, size);
+
+			addr = mem->kbo->kmap;
+			offset = 0;
+		}
+
+		if (addr)
+			return addr + offset;
+	}
+
+	return addr;
 }
 
 static int panthor_init_cs_iface(struct panthor_device *ptdev,
@@ -912,7 +1066,7 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
 	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, csg_idx);
 	struct panthor_fw_cs_iface *cs_iface;
-	u64 shared_section_sz = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
+	u64 shared_section_sz = get_first_shared_section_size(ptdev);
 	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
 			   ((u64)csg_idx * glb_iface->control->group_stride) +
 			   CSF_STREAM_CONTROL_OFFSET +
@@ -929,7 +1083,7 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 		return -ENOMEM;
 
 	spin_lock_init(&cs_iface->lock);
-	cs_iface->control = ptdev->fw->shared_section->mem->kmap + iface_offset;
+	cs_iface->control = get_first_shared_section_addr(ptdev) + iface_offset;
 	cs_iface->input = iface_fw_to_cpu_addr(ptdev, cs_iface->control->input_va,
 					       sizeof(*cs_iface->input));
 	cs_iface->output = iface_fw_to_cpu_addr(ptdev, cs_iface->control->output_va,
@@ -983,7 +1137,7 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
 	struct panthor_fw_csg_iface *csg_iface;
-	u64 shared_section_sz = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
+	u64 shared_section_sz = get_first_shared_section_size(ptdev);
 	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
 			   ((u64)csg_idx * glb_iface->control->group_stride);
 	unsigned int i;
@@ -998,7 +1152,7 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 		return -ENOMEM;
 
 	spin_lock_init(&csg_iface->lock);
-	csg_iface->control = ptdev->fw->shared_section->mem->kmap + iface_offset;
+	csg_iface->control = get_first_shared_section_addr(ptdev) + iface_offset;
 	csg_iface->input = iface_fw_to_cpu_addr(ptdev, csg_iface->control->input_va,
 						sizeof(*csg_iface->input));
 	csg_iface->output = iface_fw_to_cpu_addr(ptdev, csg_iface->control->output_va,
@@ -1051,17 +1205,17 @@ static u32 panthor_get_instr_features(struct panthor_device *ptdev)
 static int panthor_fw_init_ifaces(struct panthor_device *ptdev)
 {
 	struct panthor_fw_global_iface *glb_iface = &ptdev->fw->iface.global;
-	u64 shared_section_sz = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
+	u64 shared_section_sz = get_first_shared_section_size(ptdev);
 	unsigned int i;
 
-	if (!ptdev->fw->shared_section->mem->kmap)
+	if (!get_first_shared_section_addr(ptdev))
 		return -EINVAL;
 
 	if (sizeof(*glb_iface->control) > shared_section_sz)
 		return -EINVAL;
 
 	spin_lock_init(&glb_iface->lock);
-	glb_iface->control = ptdev->fw->shared_section->mem->kmap;
+	glb_iface->control = get_first_shared_section_addr(ptdev);
 
 	if (!glb_iface->control->version) {
 		drm_err(&ptdev->base, "Firmware version is 0. Firmware may have failed to boot");
@@ -1352,6 +1506,7 @@ int panthor_fw_post_reset(struct panthor_device *ptdev)
 void panthor_fw_unplug(struct panthor_device *ptdev)
 {
 	struct panthor_fw_section *section;
+	struct panthor_fw_section_mem *mem;
 
 	disable_delayed_work_sync(&ptdev->fw->watchdog.ping_work);
 
@@ -1361,8 +1516,17 @@ void panthor_fw_unplug(struct panthor_device *ptdev)
 		panthor_fw_stop(ptdev);
 	}
 
-	list_for_each_entry(section, &ptdev->fw->sections, node)
-		panthor_kernel_bo_destroy(section->mem);
+	list_for_each_entry(section, &ptdev->fw->sections, node) {
+		struct panthor_fw_section_mem *tmp;
+
+		list_for_each_entry_safe(mem, tmp, &section->mem_mappings, node) {
+			list_del(&mem->node);
+			panthor_kernel_bo_destroy(mem->kbo);
+			kfree(mem);
+		}
+		if (section->flags & CSF_FW_BINARY_IFACE_ENTRY_DYNAMIC)
+			panthor_vm_free_va(panthor_fw_vm(ptdev), &section->va_range);
+	}
 
 	/* We intentionally don't call panthor_vm_idle() and let
 	 * panthor_mmu_unplug() release the AS we acquired with
-- 
2.56.1

