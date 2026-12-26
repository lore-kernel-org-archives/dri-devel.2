Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3973A606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/prFxpk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9733A10E75A;
	Sat, 26 Dec 2026 19:07:22 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 591FC10E6B7
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:07:00 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38d03109f4cso3278343eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312020; x=1798916820; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bcQ3OAMFZfnN31xLy4oBK7iWHZzaeiNNXImK+XxywRQ=;
 b=l/prFxpkZjFXtrvHVJlkSkz5iAOG+xxVtFlzaOjh5oX0eHuT7+aPMWv6p7dnJGVFtH
 ZAPa262FQdZvuD/4IZmR+R+ssDp3g20ZtCoWjlVqHfZJlxIa5Do+FZfcJpFUeGZa6/9Z
 7uUjjMGBnMSQhW+PMlfcMHQAKvf/Qw9K2DIAQV3VZ/DmPu6qrtzsIhUBdBqhGWS4lJlo
 2rnF4qqpruEjuAGhT6eyPtKJ8NIUdRGWBy1zoeExpansbJRG+v6DNKEv/Gzk32X+mH55
 XmBs/xD8rpOm0Z3jUeO6OPU12/9nOUhMGcjxudMpOy2gkALpNDUXShcdGR0cp3eFSBZM
 1C3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312020; x=1798916820;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bcQ3OAMFZfnN31xLy4oBK7iWHZzaeiNNXImK+XxywRQ=;
 b=oFNTM3hD9dQWwHB0JMIYKqFZUObD2ZungVlUP6KQxf8CJiBYRLV2gcYjJogjRRUqst
 xd4GzGLsPlePf0eEVgRuFnCjwmHEgLwP2DzrjHpk5FEoo7htSmWJbGAT3858Noe5XhXS
 CWa6vKdhqASmjwT4008IXfdSLWkAXBWQ46Y4Y7fdNWk8TfFeXnv1VaxYWgInuyBZ3/jH
 jhjCaRn3WzoQaiB+kXGkq2OIk2CassakVG1c3LUkU2sfc7Se9TkXeI6OqC9Fv8Epa6Pg
 WnDEh5/XJIFvEa3A1QoXx6C5P5J1izYr+rr9T+D8F1gI4t1pHktkx+eYDGaMgN/wB1Ow
 Ix7w==
X-Forwarded-Encrypted: i=1;
 AL+hErGjNsCEonkiWcQH0A1ieBOCcYi7GwdlEo0BcF1pTT+Fz8r+ocr/EH6uKUq6Wsjj/Clkv2WxcsCMxNA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF2q85jfpWHzz78jYPK7R8anCeL+/THgOur6Yslw4wOla/pH06s
 320roFAvNPaNAvOdqEp047/3XZB+HkBYGCln9dyS5lcyssyGKe9+DFd1
X-Gm-Gg: AZFdTZfwRcV5R2KjAhIYUGMhQXg03Z2ie8HxzoeqO5zCc4tqh51lM7MsCP8LIe3Mnnn
 GxzTOBoquo/6YSXjq0i5RoB17TlMUv++ytClAmMKywdltW2HhvqRYZVcXdvA2LNlgm/IN6f5Asp
 S62MFIT2zQfyIZKJNVIDyWHR7O1YCRIoVGOgY+AOdPHPeQ1T0pApNl3SlQvBPa8i9QybtA/tW52
 YnGqrVBsqXiGMNd8QwnwjHh78MPI4C+eccRamh6lwYDVgWQH7EcnamelWg++BNsySEqAGRo7c2l
 Fms+hPrax0qVsboG+zJUjw5r9oQeWxYV4MEMWzrONYBvw4NawvTkPRlHjmSg8FnjKrm77z0L2dq
 xCRATqpjWuDVFeHbJ4yrGjOP23YRhTdc8sZEK/G5j3AA19xzaLlTI7fSAUo/ozTptAGlf7v8a1/
 Z9cQYme3qW8XIccRgLoBI7Cj3lpbEAIZpjgyZItrqE5X3XoKGtqAvfu4Zak5hs9s7TtsdtKpCyx
 G1ee1lxbhCK4TWtvtc106Xp5iFuTF/jjjE1pMYygICpV06FFeMlyX/TpAdW2n8W+GUlTeV5a4Y7
 Q5xZXQqTMwfw0ZdBPRhGZzRdYz181h9foK3sKMR/i9Ta0iY=
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id
 5a478bee46e88-38b1fc8a16emr28309194eec.22.1798312019370; 
 Sat, 26 Dec 2026 11:06:59 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:58 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:42 +0900
Subject: [PATCH v2 7/7] drm/imagination: Consolidate map and unmap into one
 bind path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-7-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Map, unmap and unmap_all each have their own code to allocate, lock,
execute and release, and the order differs between them. For example,
map allocates and releases outside the lock, but unmap does both inside
it.

Make them all share three stages: init, apply and fini.

- The order is now the same on every path. The use-after-frees fixed by
  the previous commits also came from allocation, execution and release
  being mixed together.
- This prepares the VM layer for asynchronous VM_BIND. Its run_job() is
  in the fence signalling path, where it cannot allocate or release
  anything. So allocation has to go to init and release to fini, leaving
  only apply to run in run_job(). (apply does not meet all the rules of
  the signalling path yet. The asynchronous series will do the rest.)

Before:

  pvr_meta_vm_map() ----+
  pvr_riscv_vm_map() ---+--> pvr_vm_map()
  pvr_ioctl_vm_map() ---+    init -> lock -> exec -> sync -> unlock -> fini

  pvr_meta_vm_unmap() --+
  pvr_riscv_vm_unmap() -+--> pvr_vm_unmap_obj()
                             lock -> init -> exec -> sync -> fini -> unlock

  pvr_ioctl_vm_unmap() ----> pvr_vm_unmap()
                             lock -> find -> init -> exec -> sync -> fini
                             -> unlock

  pvr_vm_unmap_all() ------> init -> lock -> exec -> sync
                             -> unlock -> fini

After:

  pvr_meta_vm_map() ----+
  pvr_riscv_vm_map() ---+--> pvr_vm_map() -----+
  pvr_ioctl_vm_map() ---+                      |
                                               |
  pvr_meta_vm_unmap() --+                      +--> init -> lock -> apply
  pvr_riscv_vm_unmap() -+--> pvr_vm_unmap() ---+    -> unlock -> fini
  pvr_ioctl_vm_unmap() -+                      |
                                               |
  pvr_vm_unmap_all() --------------------------+

A bind has three stages:
- init (outside the lock): does all the allocation.
- apply (under the lock): updates and syncs the page tables, then
  flushes the MMU if needed.
- fini (outside the lock): only releases.

Other changes:
- pvr_vm_unmap() sets the exact flag, since VM_UNMAP only removes a
  mapping that exactly matches the range. Unmaps without the exact flag
  remove everything in the range.
- A batch is not atomic: it stops at the first error, and a failed op
  is still synced. The MMU is flushed once per batch.
- The only userspace-visible change: VM_UNMAP returns -EINVAL instead
  of -ENOENT for an invalid address or size.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c  |   6 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   6 +-
 drivers/gpu/drm/imagination/pvr_vm.c       | 342 +++++++++++++++++------------
 drivers/gpu/drm/imagination/pvr_vm.h       |   3 -
 4 files changed, 207 insertions(+), 150 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 41f5e9ddc7f0e..321cf499e9aa8 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -541,10 +541,8 @@ pvr_meta_vm_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 static void
 pvr_meta_vm_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 {
-	struct pvr_gem_object *pvr_obj = fw_obj->gem;
-
-	pvr_vm_unmap_obj(pvr_dev->kernel_vm_ctx, pvr_obj,
-			 fw_obj->fw_mm_node.start, fw_obj->fw_mm_node.size);
+	pvr_vm_unmap(pvr_dev->kernel_vm_ctx, fw_obj->fw_mm_node.start,
+		     fw_obj->fw_mm_node.size);
 }
 
 static bool
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index cd064194d2a6b..f9c731c5f81d5 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -150,10 +150,8 @@ pvr_riscv_vm_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 static void
 pvr_riscv_vm_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 {
-	struct pvr_gem_object *pvr_obj = fw_obj->gem;
-
-	pvr_vm_unmap_obj(pvr_dev->kernel_vm_ctx, pvr_obj,
-			 fw_obj->fw_mm_node.start, fw_obj->fw_mm_node.size);
+	pvr_vm_unmap(pvr_dev->kernel_vm_ctx, fw_obj->fw_mm_node.start,
+		     fw_obj->fw_mm_node.size);
 }
 
 static bool
diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 58d8f1808a10f..445adbe047d86 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -120,11 +120,45 @@ struct pvr_vm_gpuva {
 
 #define to_pvr_vm_gpuva(va) container_of_const(va, struct pvr_vm_gpuva, base)
 
+/**
+ * enum pvr_vm_bind_type - Type of a &struct pvr_vm_bind_desc.
+ * @PVR_VM_BIND_TYPE_MAP: Map @pvr_vm_bind_desc.obj into a device-virtual range.
+ * @PVR_VM_BIND_TYPE_UNMAP: Unmap a device-virtual range.
+ */
 enum pvr_vm_bind_type {
 	PVR_VM_BIND_TYPE_MAP,
 	PVR_VM_BIND_TYPE_UNMAP,
 };
 
+/**
+ * struct pvr_vm_bind_desc - A bind operation for pvr_vm_bind_ops_run().
+ */
+struct pvr_vm_bind_desc {
+	/** @type: Map or unmap. */
+	enum pvr_vm_bind_type type;
+
+	/**
+	 * @obj: Object to map. Map only; must be %NULL for an unmap.
+	 * pvr_vm_bind_ops_run() does not consume the caller's reference.
+	 */
+	struct pvr_gem_object *obj;
+
+	/** @offset: Offset into @obj to begin mapping from. Map only. */
+	u64 offset;
+
+	/**
+	 * @exact: Fail with -%ENOENT unless a single mapping spans exactly
+	 * the range. Unmap only.
+	 */
+	bool exact;
+
+	/** @device_addr: Device-virtual address at the start of the range. */
+	u64 device_addr;
+
+	/** @size: Size of the range. */
+	u64 size;
+};
+
 /**
  * struct pvr_vm_bind_op - Context of a map/unmap operation.
  */
@@ -135,6 +169,9 @@ struct pvr_vm_bind_op {
 	/** @pvr_obj: Object associated with mapping (map only). */
 	struct pvr_gem_object *pvr_obj;
 
+	/** @exact: See &pvr_vm_bind_desc.exact. */
+	bool exact;
+
 	/**
 	 * @vm_ctx: VM context where the mapping will be created or destroyed.
 	 */
@@ -188,6 +225,7 @@ struct pvr_vm_bind_op {
  *
  * Returns:
  *  * 0 on success,
+ *  * -ENOENT if @bind_op is an exact unmap and no mapping matches its range,
  *  * Any error code returned by drm_gpuva_sm_map(), drm_gpuva_sm_unmap(), or
  *    a callback function.
  */
@@ -207,6 +245,11 @@ static int pvr_vm_bind_op_exec(struct pvr_vm_bind_op *bind_op)
 	}
 
 	case PVR_VM_BIND_TYPE_UNMAP:
+		if (bind_op->exact &&
+		    !drm_gpuva_find(&bind_op->vm_ctx->gpuvm_mgr,
+				    bind_op->device_addr, bind_op->size))
+			return -ENOENT;
+
 		return drm_gpuvm_sm_unmap(&bind_op->vm_ctx->gpuvm_mgr,
 					  bind_op, bind_op->device_addr,
 					  bind_op->size);
@@ -220,16 +263,30 @@ static int pvr_vm_bind_op_exec(struct pvr_vm_bind_op *bind_op)
 	return -EINVAL;
 }
 
-static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
+static int pvr_vm_bind_ops_apply(struct pvr_vm_context *vm_ctx,
+				 struct pvr_vm_bind_op *ops, u32 count)
 {
-	pvr_mmu_op_context_sync(op->mmu_op_ctx);
+	bool flush = false;
+	int err = 0;
+
+	lockdep_assert_held(&vm_ctx->lock);
+
+	for (u32 i = 0; i < count && !err; i++) {
+		err = pvr_vm_bind_op_exec(&ops[i]);
+
+		/* A failed op may already have changed page tables. */
+		pvr_mmu_op_context_sync(ops[i].mmu_op_ctx);
+		flush |= !list_empty(&ops[i].unlink_vas);
+	}
 
 	/*
 	 * Removing a mapping, by an unmap or by an overlapping map, must be
 	 * flushed immediately. Flushes for pure maps can be deferred.
 	 */
-	if (!list_empty(&op->unlink_vas))
-		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
+	if (flush)
+		pvr_mmu_flush_exec(vm_ctx->pvr_dev, true);
+
+	return err;
 }
 
 /**
@@ -249,29 +306,42 @@ static void pvr_vm_bind_op_unlink_vas(struct pvr_vm_bind_op *bind_op)
 	}
 }
 
-static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
+/**
+ * pvr_vm_bind_ops_fini() - Release what an array of bind ops holds.
+ * @bind_ops: Array of initialized bind ops, executed or not.
+ * @count: Number of entries in @bind_ops.
+ *
+ * Release prepared and executed ops alike. The apply stage must finish
+ * syncing all modified tables under the VM lock before dropping it.
+ * Does not free @bind_ops itself, which can be a single op on the stack.
+ */
+static void pvr_vm_bind_ops_fini(struct pvr_vm_bind_op *bind_ops, u32 count)
 {
-	pvr_vm_bind_op_unlink_vas(bind_op);
+	for (u32 i = 0; i < count; i++) {
+		struct pvr_vm_bind_op *bind_op = &bind_ops[i];
 
-	drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
+		pvr_vm_bind_op_unlink_vas(bind_op);
 
-	kfree(bind_op->new_va);
-	kfree(bind_op->prev_va);
-	kfree(bind_op->next_va);
+		drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
 
-	if (bind_op->pvr_obj)
-		pvr_gem_object_put(bind_op->pvr_obj);
+		kfree(bind_op->new_va);
+		kfree(bind_op->prev_va);
+		kfree(bind_op->next_va);
 
-	if (bind_op->mmu_op_ctx)
-		pvr_mmu_op_context_destroy(bind_op->mmu_op_ctx);
+		if (bind_op->pvr_obj)
+			pvr_gem_object_put(bind_op->pvr_obj);
+
+		if (bind_op->mmu_op_ctx)
+			pvr_mmu_op_context_destroy(bind_op->mmu_op_ctx);
+	}
 }
 
 static int
 pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 			struct pvr_vm_context *vm_ctx,
-			struct pvr_gem_object *pvr_obj, u64 offset,
-			u64 device_addr, u64 size)
+			const struct pvr_vm_bind_desc *desc)
 {
+	struct pvr_gem_object *pvr_obj = desc->obj;
 	struct drm_gem_object *obj = gem_from_pvr_gem(pvr_obj);
 	const bool is_user = vm_ctx != vm_ctx->pvr_dev->kernel_vm_ctx;
 	const u64 pvr_obj_size = pvr_gem_object_size(pvr_obj);
@@ -281,17 +351,19 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 
 	INIT_LIST_HEAD(&bind_op->unlink_vas);
 
-	if (check_add_overflow(offset, size, &offset_plus_size))
+	if (check_add_overflow(desc->offset, desc->size, &offset_plus_size))
 		return -EINVAL;
 
 	if (is_user &&
-	    !pvr_find_heap_containing(vm_ctx->pvr_dev, device_addr, size)) {
+	    !pvr_find_heap_containing(vm_ctx->pvr_dev, desc->device_addr,
+				      desc->size)) {
 		return -EINVAL;
 	}
 
-	if (!pvr_device_addr_and_size_are_valid(vm_ctx, device_addr, size) ||
-	    offset & ~PAGE_MASK || size & ~PAGE_MASK ||
-	    offset >= pvr_obj_size || offset_plus_size > pvr_obj_size)
+	if (!pvr_device_addr_and_size_are_valid(vm_ctx, desc->device_addr,
+						desc->size) ||
+	    desc->offset & ~PAGE_MASK || desc->size & ~PAGE_MASK ||
+	    desc->offset >= pvr_obj_size || offset_plus_size > pvr_obj_size)
 		return -EINVAL;
 
 	bind_op->type = PVR_VM_BIND_TYPE_MAP;
@@ -317,7 +389,9 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 		goto err_bind_op_fini;
 
 	bind_op->mmu_op_ctx =
-		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, sgt, device_addr, offset, size);
+		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, sgt,
+					  desc->device_addr, desc->offset,
+					  desc->size);
 	err = PTR_ERR_OR_ZERO(bind_op->mmu_op_ctx);
 	if (err) {
 		bind_op->mmu_op_ctx = NULL;
@@ -325,17 +399,16 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 	}
 
 	bind_op->pvr_obj = pvr_obj;
+	pvr_gem_object_get(pvr_obj);
 	bind_op->vm_ctx = vm_ctx;
-	bind_op->device_addr = device_addr;
-	bind_op->size = size;
-	bind_op->offset = offset;
+	bind_op->device_addr = desc->device_addr;
+	bind_op->size = desc->size;
+	bind_op->offset = desc->offset;
 
 	return 0;
 
 err_bind_op_fini:
-	pvr_vm_bind_op_fini(bind_op);
-	/* Drain what fini() deferred. */
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+	pvr_vm_bind_ops_fini(bind_op, 1);
 
 	return err;
 }
@@ -343,14 +416,14 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 static int
 pvr_vm_bind_op_unmap_init(struct pvr_vm_bind_op *bind_op,
 			  struct pvr_vm_context *vm_ctx,
-			  struct pvr_gem_object *pvr_obj,
-			  u64 device_addr, u64 size)
+			  const struct pvr_vm_bind_desc *desc)
 {
 	int err;
 
 	INIT_LIST_HEAD(&bind_op->unlink_vas);
 
-	if (!pvr_device_addr_and_size_are_valid(vm_ctx, device_addr, size))
+	if (!pvr_device_addr_and_size_are_valid(vm_ctx, desc->device_addr,
+						desc->size))
 		return -EINVAL;
 
 	bind_op->type = PVR_VM_BIND_TYPE_UNMAP;
@@ -363,22 +436,23 @@ pvr_vm_bind_op_unmap_init(struct pvr_vm_bind_op *bind_op,
 	}
 
 	bind_op->mmu_op_ctx =
-		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, NULL, device_addr, 0, 0);
+		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, NULL,
+					  desc->device_addr, 0, 0);
 	err = PTR_ERR_OR_ZERO(bind_op->mmu_op_ctx);
 	if (err) {
 		bind_op->mmu_op_ctx = NULL;
 		goto err_bind_op_fini;
 	}
 
-	bind_op->pvr_obj = pvr_obj;
 	bind_op->vm_ctx = vm_ctx;
-	bind_op->device_addr = device_addr;
-	bind_op->size = size;
+	bind_op->exact = desc->exact;
+	bind_op->device_addr = desc->device_addr;
+	bind_op->size = desc->size;
 
 	return 0;
 
 err_bind_op_fini:
-	pvr_vm_bind_op_fini(bind_op);
+	pvr_vm_bind_ops_fini(bind_op, 1);
 
 	return err;
 }
@@ -726,154 +800,145 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
 }
 
 /**
- * pvr_vm_map() - Map a section of physical memory into a section of
- * device-virtual memory.
+ * pvr_vm_bind_ops_init() - Prepare an array of bind operations.
  * @vm_ctx: Target VM context.
- * @pvr_obj: Target PowerVR memory object.
- * @pvr_obj_offset: Offset into @pvr_obj to map from.
- * @device_addr: Virtual device address at the start of the requested mapping.
- * @size: Size of the requested mapping.
+ * @bind_ops: Zeroed array to prepare, provided by the caller.
+ * @descs: Descriptions of the operations.
+ * @count: Number of entries in @bind_ops and @descs.
  *
- * No handle is returned to represent the mapping. Instead, callers should
- * remember @device_addr and use that as a handle.
+ * Performs every allocation the operations need, so that applying them cannot
+ * fail for want of memory. On failure, nothing is left to release.
  *
- * Return:
- *  * 0 on success,
- *  * -%EINVAL if @device_addr is not a valid page-aligned device-virtual
- *    address; the region specified by @pvr_obj_offset and @size does not fall
- *    entirely within @pvr_obj, or any part of the specified region of @pvr_obj
- *    is not device-virtual page-aligned,
- *  * Any error encountered while performing internal operations required to
- *    destroy the mapping (returned from pvr_vm_gpuva_map or
- *    pvr_vm_gpuva_remap).
+ * Return: 0 on success, or a negative error code on failure.
  */
-int
-pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
-	   u64 pvr_obj_offset, u64 device_addr, u64 size)
+static int
+pvr_vm_bind_ops_init(struct pvr_vm_context *vm_ctx,
+		     struct pvr_vm_bind_op *bind_ops,
+		     const struct pvr_vm_bind_desc *descs, u32 count)
 {
-	struct pvr_vm_bind_op bind_op = {0};
-
-	int err = pvr_vm_bind_op_map_init(&bind_op, vm_ctx, pvr_obj,
-					  pvr_obj_offset, device_addr,
-					  size);
-
-	if (err)
-		return err;
-
-	pvr_gem_object_get(pvr_obj);
+	int err;
 
-	mutex_lock(&vm_ctx->lock);
-	err = pvr_vm_bind_op_exec(&bind_op);
-	pvr_vm_bind_op_sync(&bind_op);
-	mutex_unlock(&vm_ctx->lock);
-	pvr_vm_bind_op_fini(&bind_op);
+	for (u32 prepared = 0; prepared < count; prepared++) {
+		const struct pvr_vm_bind_desc *desc = &descs[prepared];
+		struct pvr_vm_bind_op *bind_op = &bind_ops[prepared];
+
+		switch (desc->type) {
+		case PVR_VM_BIND_TYPE_MAP:
+			if (WARN_ON(!desc->obj || desc->exact))
+				err = -EINVAL;
+			else
+				err = pvr_vm_bind_op_map_init(bind_op, vm_ctx, desc);
+			break;
+
+		case PVR_VM_BIND_TYPE_UNMAP:
+			if (WARN_ON(desc->obj))
+				err = -EINVAL;
+			else
+				err = pvr_vm_bind_op_unmap_init(bind_op, vm_ctx, desc);
+			break;
+
+		default:
+			err = -EINVAL;
+		}
 
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+		if (err) {
+			pvr_vm_bind_ops_fini(bind_ops, prepared);
+			/* Release the vm_bos that fini() deferred. */
+			drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+			return err;
+		}
+	}
 
-	return err;
+	return 0;
 }
 
 /**
- * pvr_vm_unmap_obj_locked() - Unmap an already mapped section of device-virtual
- * memory.
+ * pvr_vm_bind_ops_run() - Apply a batch of bind operations to a VM context.
  * @vm_ctx: Target VM context.
- * @pvr_obj: Target PowerVR memory object.
- * @device_addr: Virtual device address at the start of the target mapping.
- * @size: Size of the target mapping.
+ * @bind_ops: Zeroed array to hold the operations, provided by the caller.
+ * @descs: Operations to apply, in array order.
+ * @count: Number of entries in @bind_ops and @descs.
  *
- * Return:
- *  * 0 on success,
- *  * -%EINVAL if @device_addr is not a valid page-aligned device-virtual
- *    address,
- *  * Any error encountered while performing internal operations required to
- *    destroy the mapping (returned from pvr_vm_gpuva_unmap or
- *    pvr_vm_gpuva_remap).
+ * Not atomic: if an operation fails, the earlier ones stay applied.
  *
- * The vm_ctx->lock must be held when calling this function.
+ * Return:
+ *  * 0 on success, or
+ *  * A negative error code on failure.
  */
 static int
-pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
-			struct pvr_gem_object *pvr_obj,
-			u64 device_addr, u64 size)
+pvr_vm_bind_ops_run(struct pvr_vm_context *vm_ctx,
+		    struct pvr_vm_bind_op *bind_ops,
+		    const struct pvr_vm_bind_desc *descs, u32 count)
 {
-	struct pvr_vm_bind_op bind_op = {0};
+	int err;
 
-	int err = pvr_vm_bind_op_unmap_init(&bind_op, vm_ctx, pvr_obj,
-					    device_addr, size);
+	err = pvr_vm_bind_ops_init(vm_ctx, bind_ops, descs, count);
 	if (err)
 		return err;
 
-	pvr_gem_object_get(pvr_obj);
-
-	err = pvr_vm_bind_op_exec(&bind_op);
-	pvr_vm_bind_op_sync(&bind_op);
+	mutex_lock(&vm_ctx->lock);
+	err = pvr_vm_bind_ops_apply(vm_ctx, bind_ops, count);
+	mutex_unlock(&vm_ctx->lock);
 
-	pvr_vm_bind_op_fini(&bind_op);
+	pvr_vm_bind_ops_fini(bind_ops, count);
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 
 	return err;
 }
 
 /**
- * pvr_vm_unmap_obj() - Unmap an already mapped section of device-virtual
- * memory.
+ * pvr_vm_map() - Map part of an object into a VM context.
  * @vm_ctx: Target VM context.
  * @pvr_obj: Target PowerVR memory object.
- * @device_addr: Virtual device address at the start of the target mapping.
- * @size: Size of the target mapping.
+ * @pvr_obj_offset: Offset into @pvr_obj to map from.
+ * @device_addr: Virtual device address at the start of the requested mapping.
+ * @size: Size of the requested mapping.
  *
- * Return:
- *  * 0 on success,
- *  * Any error encountered by pvr_vm_unmap_obj_locked.
+ * A wrapper around pvr_vm_bind_ops_run() with a single map operation.
+ *
+ * Return: 0 on success, or a negative error code.
  */
 int
-pvr_vm_unmap_obj(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
-		 u64 device_addr, u64 size)
+pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
+	   u64 pvr_obj_offset, u64 device_addr, u64 size)
 {
-	int err;
-
-	mutex_lock(&vm_ctx->lock);
-	err = pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, device_addr, size);
-	mutex_unlock(&vm_ctx->lock);
-
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+	const struct pvr_vm_bind_desc desc = {
+		.type = PVR_VM_BIND_TYPE_MAP,
+		.obj = pvr_obj,
+		.offset = pvr_obj_offset,
+		.device_addr = device_addr,
+		.size = size,
+	};
+	struct pvr_vm_bind_op bind_op = {};
 
-	return err;
+	return pvr_vm_bind_ops_run(vm_ctx, &bind_op, &desc, 1);
 }
 
 /**
- * pvr_vm_unmap() - Unmap an already mapped section of device-virtual memory.
+ * pvr_vm_unmap() - Remove a mapping from a VM context.
  * @vm_ctx: Target VM context.
  * @device_addr: Virtual device address at the start of the target mapping.
  * @size: Size of the target mapping.
  *
+ * A wrapper around pvr_vm_bind_ops_run() with a single exact unmap operation.
+ *
  * Return:
  *  * 0 on success,
- *  * Any error encountered by drm_gpuva_find,
- *  * Any error encountered by pvr_vm_unmap_obj_locked.
+ *  * -%ENOENT if no mapping starts at @device_addr and spans exactly @size, or
+ *  * Any other error returned by pvr_vm_bind_ops_run().
  */
 int
 pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
 {
-	struct pvr_gem_object *pvr_obj;
-	struct drm_gpuva *va;
-	int err;
-
-	mutex_lock(&vm_ctx->lock);
-
-	va = drm_gpuva_find(&vm_ctx->gpuvm_mgr, device_addr, size);
-	if (va) {
-		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-		err = pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-					      va->va.addr, va->va.range);
-	} else {
-		err = -ENOENT;
-	}
-
-	mutex_unlock(&vm_ctx->lock);
-
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+	const struct pvr_vm_bind_desc desc = {
+		.type = PVR_VM_BIND_TYPE_UNMAP,
+		.exact = true,
+		.device_addr = device_addr,
+		.size = size,
+	};
+	struct pvr_vm_bind_op bind_op = {};
 
-	return err;
+	return pvr_vm_bind_ops_run(vm_ctx, &bind_op, &desc, 1);
 }
 
 /**
@@ -899,14 +964,13 @@ pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 	pvr_mmu_op_context_init(&mmu_op_ctx, vm_ctx->mmu_ctx);
 
 	mutex_lock(&vm_ctx->lock);
-	WARN_ON(pvr_vm_bind_op_exec(&bind_op));
-	pvr_vm_bind_op_sync(&bind_op);
+	WARN_ON(pvr_vm_bind_ops_apply(vm_ctx, &bind_op, 1));
 	mutex_unlock(&vm_ctx->lock);
 
 	pvr_mmu_op_context_fini(&mmu_op_ctx);
 	/* On the stack: fini() must not free it. */
 	bind_op.mmu_op_ctx = NULL;
-	pvr_vm_bind_op_fini(&bind_op);
+	pvr_vm_bind_ops_fini(&bind_op, 1);
 	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 
diff --git a/drivers/gpu/drm/imagination/pvr_vm.h b/drivers/gpu/drm/imagination/pvr_vm.h
index 266d39f5c4442..1664db1bf3108 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.h
+++ b/drivers/gpu/drm/imagination/pvr_vm.h
@@ -36,9 +36,6 @@ struct pvr_vm_context *pvr_vm_create_context(struct pvr_device *pvr_dev,
 int pvr_vm_map(struct pvr_vm_context *vm_ctx,
 	       struct pvr_gem_object *pvr_obj, u64 pvr_obj_offset,
 	       u64 device_addr, u64 size);
-int pvr_vm_unmap_obj(struct pvr_vm_context *vm_ctx,
-		     struct pvr_gem_object *pvr_obj,
-		     u64 device_addr, u64 size);
 int pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size);
 void pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx);
 

-- 
2.43.0

