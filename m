Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077CD606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CIjuZDUJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5522A10E9FB;
	Fri, 11 Dec 2026 19:46:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A53C310E9FB;
 Fri, 11 Dec 2026 19:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018410; x=1828554410;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pWPqLeVoSQL/EMn0+m06oGs/yJHSlK7mJHIs1U4oMHA=;
 b=CIjuZDUJtOgk/X8oUVsQ1bODJPZKNKc7M1gfk7aUdSpKusq4e6tmax96
 jvikWZqJNMNVFiSdplAWSNPx2KXFQP1wXkz0OnohoA4IVUwaGJB+Iwiy8
 5JTwqDHbW8gHBrmEfdQEmNgXb6JdsToxFDpnqPvLyI7wgL3Hxv3akdpHR
 7LZfMFTijUsA9NqPI3gdPQyB6ECPJmwBK8Sa0VrGU79pJ50uMOYm8KXjt
 eg0BP7l8qcJSsunC9ra7of8XBeBn7PojRB9oOXQNPw/VRTNfrH2QmipIR
 sFjKMtEZOOhI5lQ9boWaTgF3CWLKdv9MSpVY8htdeAyzX+C2xFEq00YVM Q==;
X-CSE-ConnectionGUID: jxU/++U6SwK481EIW2KqEg==
X-CSE-MsgGUID: n7u3B/INTDOBQ2BS7S1cJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5898943"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5898943"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:46:50 -0800
X-CSE-ConnectionGUID: E3dYIBcTTo+jEQ0T+m2YkQ==
X-CSE-MsgGUID: kfZmmn6gQJmCYWyWq8g17A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15910084"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:46:49 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v4 2/3] drm/xe/vm: Defer the final VM free to xe_destroy_wq
Date: Sat, 12 Dec 2026 01:11:22 +0530
Message-ID: <75210eb59ec224cdaf2df6706ee473dd0b664c35.1797012992.git.sanjay.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since drm_gpuvm holds a device reference, the last VM put can run
device teardown in a worker that teardown itself waits for, like the
async BO free worker:

  WARNING: possible recursive locking detected
  kworker/7:0/50249 is trying to acquire lock:
  ((work_completion)(&bo_dev->async_free)), at: __flush_work+0x25d/0x640
  but task is already holding lock:
  ((work_completion)(&bo_dev->async_free)), at: process_one_work+0x26d/0x890
  ...
  Workqueue: events xe_bo_dev_work_func [xe]
  Call Trace:
   flush_work+0x2d/0x40
   xe_bo_dev_fini+0xe/0x20 [xe]
   xe_device_destroy+0x19/0xa0 [xe]
   drm_managed_release+0x8b/0x170
   drm_dev_put+0x69/0x90
   drm_gpuvm_free+0xc2/0x2e0 [drm_gpuvm]
   drm_gpuvm_put+0x48/0x80 [drm_gpuvm]
   xe_ttm_bo_destroy+0xfa/0x320 [xe]
   ttm_bo_release+0x70/0x310 [ttm]
   ttm_bo_fini+0x3c/0x70 [ttm]
   xe_gem_object_free+0x1a/0x30 [xe]
   drm_gem_object_free+0x1d/0x40
   xe_bo_dev_work_func+0x3a/0x60 [xe]

The TTM delayed delete worker can hit the same via ttm_device_fini().

Deferring only the VM destroy isn't enough, as drm_gpuvm_free() drops
the device reference in the caller after vm_free() returns. Use
drm_gpuvm_set_free_wq() to run the whole final free on the
module-lifetime xe_destroy_wq, and drop destroy_work. xe->destroy_wq
can't be used, as device teardown destroys it.

v4:
- Defer the final free in drm_gpuvm (Matt).
- Split out the xe_ttm_bo_destroy() put reordering.

v3:
- Defer the final VM put from BO destroy, also covering TTM delayed
  delete (Sashiko).
- Drop the inline free in xe_bo_dev_fini() (Sashiko).
- Add Fixes: c2d72717e0a9.

Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")
Fixes: 0e33330f1238 ("drm/xe: Add struct xe_pt_job_ops")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_module.c   | 13 +++++++++++++
 drivers/gpu/drm/xe/xe_module.h   |  2 ++
 drivers/gpu/drm/xe/xe_vm.c       | 27 ++++++++-------------------
 drivers/gpu/drm/xe/xe_vm_types.h |  7 -------
 4 files changed, 23 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
index 897724cb5cfb..88c53c03e5de 100644
--- a/drivers/gpu/drm/xe/xe_module.c
+++ b/drivers/gpu/drm/xe/xe_module.c
@@ -127,6 +127,19 @@ bool xe_destroy_wq_queue(struct work_struct *work)
 	return queue_work(xe_destroy_wq, work);
 }
 
+/**
+ * xe_destroy_wq_get() - Get the destroy workqueue
+ *
+ * See xe_destroy_wq_queue() for the lifetime guarantees of the returned
+ * workqueue.
+ *
+ * Return: the module-wide destroy workqueue.
+ */
+struct workqueue_struct *xe_destroy_wq_get(void)
+{
+	return xe_destroy_wq;
+}
+
 /**
  * xe_destroy_wq_flush() - Flush the destroy workqueue
  *
diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
index 6272d9e41207..a8aca07846fb 100644
--- a/drivers/gpu/drm/xe/xe_module.h
+++ b/drivers/gpu/drm/xe/xe_module.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 
 struct work_struct;
+struct workqueue_struct;
 
 /* Module modprobe variables */
 struct xe_modparam {
@@ -30,6 +31,7 @@ struct xe_modparam {
 extern struct xe_modparam xe_modparam;
 
 bool xe_destroy_wq_queue(struct work_struct *work);
+struct workqueue_struct *xe_destroy_wq_get(void);
 void xe_destroy_wq_flush(void);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..882d1c855f7e 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1646,8 +1646,6 @@ static const struct xe_pt_ops xelp_pt_ops = {
 	.pde_encode_bo = xelp_pde_encode_bo,
 };
 
-static void vm_destroy_work_func(struct work_struct *w);
-
 /**
  * xe_vm_create_scratch() - Setup a scratch memory pagetable tree for the
  * given tile and vm.
@@ -1788,8 +1786,6 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 
 	ttm_lru_bulk_move_init(&vm->lru_bulk_move);
 
-	INIT_WORK(&vm->destroy_work, vm_destroy_work_func);
-
 	INIT_LIST_HEAD(&vm->preempt.exec_queues);
 	for (id = 0; id < XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE; ++id)
 		INIT_LIST_HEAD(&vm->exec_queues.list[id]);
@@ -1828,6 +1824,12 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 
 	drm_gpuvm_init(&vm->gpuvm, "Xe VM", DRM_GPUVM_RESV_PROTECTED, &xe->drm,
 		       vm_resv_obj, 0, vm->size, 0, 0, &gpuvm_ops);
+	/*
+	 * The last VM put may come from atomic context or from a worker that
+	 * device teardown waits for, and may drop the last device reference.
+	 * xe->destroy_wq can't be used, as device teardown destroys it.
+	 */
+	drm_gpuvm_set_free_wq(&vm->gpuvm, xe_destroy_wq_get());
 
 	drm_gem_object_put(vm_resv_obj);
 
@@ -2102,10 +2104,9 @@ void xe_vm_close_and_put(struct xe_vm *vm)
 	xe_vm_put(vm);
 }
 
-static void vm_destroy_work_func(struct work_struct *w)
+static void xe_vm_free(struct drm_gpuvm *gpuvm)
 {
-	struct xe_vm *vm =
-		container_of(w, struct xe_vm, destroy_work);
+	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
 	struct xe_device *xe = vm->xe;
 	struct xe_tile *tile;
 	u8 id;
@@ -2134,18 +2135,6 @@ static void vm_destroy_work_func(struct work_struct *w)
 	kfree(vm);
 }
 
-static void xe_vm_free(struct drm_gpuvm *gpuvm)
-{
-	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
-
-	/*
-	 * To destroy the VM we need to be able to sleep.
-	 * drm_gpuvm keeps at least one device reference at this
-	 * point so xe->destroy_wq must still be alive.
-	 */
-	queue_work(vm->xe->destroy_wq, &vm->destroy_work);
-}
-
 struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id)
 {
 	struct xe_vm *vm;
diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
index 9e11c1142c3c..9b61e8bf86d5 100644
--- a/drivers/gpu/drm/xe/xe_vm_types.h
+++ b/drivers/gpu/drm/xe/xe_vm_types.h
@@ -314,13 +314,6 @@ struct xe_vm {
 	 */
 	struct list_head rebind_list;
 
-	/**
-	 * @destroy_work: worker to destroy VM, needed as a dma_fence signaling
-	 * from an irq context can be last put and the destroy needs to be able
-	 * to sleep.
-	 */
-	struct work_struct destroy_work;
-
 	/**
 	 * @rftree: range fence tree to track updates to page table structure.
 	 * Used to implement conflict tracking between independent bind engines.
-- 
2.43.0

