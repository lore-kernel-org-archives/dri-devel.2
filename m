Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06244606A334
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IJVc0Saa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 708E2112053;
	Wed,  9 Dec 2026 08:38:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F4BB11203E;
 Wed,  9 Dec 2026 08:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796805497; x=1828341497;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AMaxhWIISzyl+eokd7jQKT7uFUQmMNsBTmWMfHuc04Y=;
 b=IJVc0SaafrJyzeJ0l5T90bJgjRP+q84JiYk9luTl3rpkWoRVU5euZMQP
 NLUldqW6goeYSdbRvE1xIQrXYjL5eHt9P+zQx3NvnyXUEn+8/1V6YwG1B
 ltWdikZFEmsBw7pdna8OvBIFaoRkarODEFCyl6Ga43U3FFochsAGtl2gz
 t/mZYuxQZ43NbJ76zPmp5loTT+Yjmg0O2BSKzCk6QELc/KpHuA/Pm6K17
 A4kfkKc72iJPtxeLkRZtvsA0aRUomdPfFT4dcqGRtiHG9RMVfYLwKpwIj
 o/Q0GEU7lkV4KHuusqY51hlQ5xwYVxUVbaEdTY7Fmwe1tXmu7JS7XOG6n w==;
X-CSE-ConnectionGUID: myIAdV/PT4CJ+S58SLUm3g==
X-CSE-MsgGUID: TpFrdRwmT/Cu8Z6jo0iGOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5786147"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5786147"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:16 -0800
X-CSE-ConnectionGUID: YzNn7bs8QrSWVfaE2coIwQ==
X-CSE-MsgGUID: Tir9aTg+S9GvADfmVH8euA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15311161"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:15 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: matthew.brost@intel.com, himal.prasad.ghimiray@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v2 1/3] drm/xe: Add reference counting to VMAs
Date: Wed,  9 Dec 2026 14:07:53 +0530
Message-ID: <20261209083755.3298600-2-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209083755.3298600-1-arvind.yadav@intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add xe_vma_get() and xe_vma_put() so readers can keep a VMA alive
after it is removed from the VM.

Initialize each VMA with one reference and drop it through the
existing destruction paths. Free the VMA and release its attributes
when the last reference is dropped.

This prepares fault service and SVM prefetch to hold references
while SVM garbage collection replaces VMAs.

Fixes: 941bcc1a4bbf ("drm/xe: Fine grained page fault locking")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c       | 24 ++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_vm.h       | 18 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_vm_types.h |  6 ++++++
 3 files changed, 44 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..132c46142f58 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1286,12 +1286,14 @@ static struct xe_vma *xe_vma_create(struct xe_vm *vm,
 	}
 
 	mutex_init(&vma->fault_lock);
+	kref_init(&vma->refcount);
 
 	return vma;
 }
 
-static void xe_vma_destroy_late(struct xe_vma *vma)
+static void xe_vma_release(struct kref *ref)
 {
+	struct xe_vma *vma = container_of(ref, struct xe_vma, refcount);
 	struct xe_vm *vm = xe_vma_vm(vma);
 	struct xe_bo *bo = xe_vma_bo(vma);
 
@@ -1315,12 +1317,26 @@ static void xe_vma_destroy_late(struct xe_vma *vma)
 	xe_vma_free(vma);
 }
 
+/**
+ * xe_vma_put() - Drop a VMA reference
+ * @vma: The VMA, or NULL
+ *
+ * Must be called from sleepable context.
+ */
+void xe_vma_put(struct xe_vma *vma)
+{
+	might_sleep();
+
+	if (vma)
+		kref_put(&vma->refcount, xe_vma_release);
+}
+
 static void vma_destroy_work_func(struct work_struct *w)
 {
 	struct xe_vma *vma =
 		container_of(w, struct xe_vma, destroy_work);
 
-	xe_vma_destroy_late(vma);
+	xe_vma_put(vma);
 }
 
 static void vma_destroy_cb(struct dma_fence *fence,
@@ -1374,10 +1390,10 @@ static void xe_vma_destroy(struct xe_vma *vma, struct dma_fence *fence)
 
 		if (ret) {
 			XE_WARN_ON(ret != -ENOENT);
-			xe_vma_destroy_late(vma);
+			xe_vma_put(vma);
 		}
 	} else {
-		xe_vma_destroy_late(vma);
+		xe_vma_put(vma);
 	}
 }
 
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index ed590bad892c..74140ef6cf21 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -186,6 +186,24 @@ static inline bool xe_vma_is_userptr(struct xe_vma *vma)
 
 struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr);
 
+/**
+ * xe_vma_get() - Acquire a VMA reference
+ * @vma: VMA whose lifetime is already protected
+ *
+ * The caller must hold a reference or a lock that prevents final release.
+ * This reference does not independently pin the VM. Callers must keep
+ * the VM alive while accessing it through the VMA.
+ *
+ * Return: The referenced VMA.
+ */
+static inline struct xe_vma *xe_vma_get(struct xe_vma *vma)
+{
+	kref_get(&vma->refcount);
+	return vma;
+}
+
+void xe_vma_put(struct xe_vma *vma);
+
 int xe_vma_need_vram_for_atomic(struct xe_device *xe, struct xe_vma *vma, bool is_atomic);
 
 int xe_vm_alloc_madvise_vma(struct xe_vm *vm, uint64_t addr, uint64_t size);
diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
index 9e11c1142c3c..4df49b803d9e 100644
--- a/drivers/gpu/drm/xe/xe_vm_types.h
+++ b/drivers/gpu/drm/xe/xe_vm_types.h
@@ -113,6 +113,12 @@ struct xe_vma {
 	/** @gpuva: Base GPUVA object */
 	struct drm_gpuva gpuva;
 
+	/**
+	 * @refcount: Creation reference, dropped on destroy, plus references
+	 * held by fault service and SVM prefetch.
+	 */
+	struct kref refcount;
+
 	/**
 	 * @combined_links: links into lists which are mutually exclusive.
 	 * Locking: vm lock in write mode OR vm lock in read mode and the vm's
-- 
2.43.0

