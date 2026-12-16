Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25871606A33C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FNdji81H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CBFF10F7E0;
	Wed, 16 Dec 2026 05:45:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49EE210F7E0;
 Wed, 16 Dec 2026 05:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399893; x=1828935893;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=tbaqpb955sle259LwaSihhSOLRnKsVmkSCUa8yb3XPc=;
 b=FNdji81HHNAbtFYUbsxPtkICRdjgXFI1aq2iq36RXcAfa1xMhkKmE2Ps
 0rFUxjyE571YCg8GAeYmB0I+2+3dsrCmZOjzycSIfqM0QR/fE4QnksoSS
 VhKCNAOIK9d5M+K9QkUJ8dUCJHzId+deK7XiM/qq0uGURbGKIb/w3yazB
 ZvdGFM3E72qbYIvrRcd2L4PPEuo8IixaJLQZOdEKieKcvFhmWrcwXyzjc
 JZ9NSwBnGf0hXecm2EcrBK4d2iHy3Cgh5XSNkyKgoXJbDpEXNqt8eBMEx
 aA0Zdir8bxOEc/dof3AvZKNpbi+2r152MPTiZ6NKDSJs/5Ae+emxTxydY g==;
X-CSE-ConnectionGUID: xZpSejIDQS2QtmG/1axiwA==
X-CSE-MsgGUID: ud74zclfQrW+82+bGfQOEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354564"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354564"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: lE2nq/khQ0+iY9toxvVQSw==
X-CSE-MsgGUID: SCKS5W5RS3eDZt0ThLAk1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339206"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:36 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 11/29] drm/xe: Track BOs backed at a sub-optimal page order
Date: Tue, 15 Dec 2026 21:44:11 -0800
Message-Id: <20261216054429.1443990-12-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216054429.1443990-1-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add per-device tracking of BOs whose backing TT pages were allocated
below the pool's beneficial order, as reported by
ttm_tt_is_beneficial_order_failed(). These BOs are future candidates for
a defragmentation pass that reallocates their pages at the beneficial
order.

Add a mem.defrag sub-struct (lock, list) to struct
xe_device and a defrag_link to struct xe_bo, initialised at BO create
and device init. Membership is updated from xe_bo_move() via
xe_bo_defrag_update(): a BO is added when it is a populated, needed,
non-pinned ttm_bo_type_device object with sub-optimal pages
(ttm_tt_is_beneficial_order_failed()), and removed otherwise. BOs are also
removed on pin, on purge, moved to dontneed, and at destroy.

Only ttm_bo_type_device BOs are tracked.

Defragmentation is disabled on VF platforms requiring CCS save/restore
(IS_VF_CCS_NEEDED, a static platform check that, unlike IS_VF_CCS_READY,
does not change during probe), where reallocating BO backing would
interfere with CCS metadata migration (currently broken for VF
migration);
xe_bo_defrag_supported() gates such BOs out of the tracking list.

v4:
 - Drop defrag count in favor of only defrag sets reclaim bits
 - Call xe_bo_defrag_update on CPU fault (Niranjana)
 - Add comment about dma-resv to __xe_bo_defrag_remove (Niranjana)
 - Hook pin/unpin tracking into xe_bo_(un)pin_account() so display fb
   pins are covered (Sashiko)
 - Leave list membership untouched on a failed move (Sashiko)
 - Only update on CPU fault when the fault populated the tt, and skip the
   lock for already-linked BOs (Sashiko)
 - Gate on static IS_VF_CCS_NEEDED rather than IS_VF_CCS_READY
v5:
 - Drop mention of count in commit message (Sashiko)
 - Try not to contend on defrag list lock on CPU faults (Sashiko)
 - Make sure FB pin works with defrag (Sashiko)
 - Only update defrag list on successful move (Sashiko)
v6:
 - Drop no-op xe_bo_defrag_update() on CPU fault, a populated BO is in
   SYSTEM and gets tracked on its SYSTEM->TT move (Sashiko)
 - Only track BOs with system placement, excludes DG2 FlatCCS TT pages
   (Sashiko)
v8:
 - Adjust commit message for TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED removal
   (Sashiko)
 - Don't track purged BOs (Sashiko)

Cc: Carlos Santa <carlos.santa@intel.com>
Cc: Ryan Neph <ryanneph@google.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c           | 146 +++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_bo.h           |   1 +
 drivers/gpu/drm/xe/xe_bo_types.h     |   6 ++
 drivers/gpu/drm/xe/xe_device.c       |   2 +
 drivers/gpu/drm/xe/xe_device_types.h |  14 +++
 drivers/gpu/drm/xe/xe_sriov_vf_ccs.c |  17 +---
 drivers/gpu/drm/xe/xe_sriov_vf_ccs.h |  23 +++++
 7 files changed, 193 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index d55cddaa529a..3d8d251992a1 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -586,6 +586,9 @@ static void xe_bo_account_unpin(struct xe_bo *bo)
 		xe_ttm_tt_account_add(xe, bo->ttm.ttm);
 }
 
+static void xe_bo_defrag_update(struct xe_bo *bo);
+static void xe_bo_defrag_remove(struct xe_bo *bo);
+
 /**
  * xe_bo_pin_account() - Pin a bo and account its pages for the shrinker
  * @bo: The buffer object to pin.
@@ -599,6 +602,7 @@ void xe_bo_pin_account(struct xe_bo *bo)
 {
 	ttm_bo_pin(&bo->ttm);
 	xe_bo_account_pin(bo);
+	xe_bo_defrag_remove(bo);
 }
 
 /**
@@ -613,6 +617,7 @@ void xe_bo_unpin_account(struct xe_bo *bo)
 {
 	xe_bo_account_unpin(bo);
 	ttm_bo_unpin(&bo->ttm);
+	xe_bo_defrag_update(bo);
 }
 
 static void update_global_total_pages(struct ttm_device *ttm_dev,
@@ -1113,6 +1118,7 @@ void xe_bo_set_purgeable_state(struct xe_bo *bo,
 
 	bo->purgeable.state = new_state;
 	xe_bo_set_purgeable_shrinker(bo, new_state);
+	xe_bo_defrag_update(bo);
 }
 
 /**
@@ -1162,6 +1168,126 @@ int xe_ttm_bo_purge(struct ttm_buffer_object *ttm_bo, struct ttm_operation_ctx *
 	return 0;
 }
 
+/**
+ * xe_bo_defrag_init_early() - Initialize the device defrag BO tracking
+ * @xe: The xe device
+ *
+ * Initialize the list and lock used to track BOs whose backing TT
+ * pages were allocated at a sub-optimal order.
+ */
+void xe_bo_defrag_init_early(struct xe_device *xe)
+{
+	spin_lock_init(&xe->mem.defrag.lock);
+	INIT_LIST_HEAD(&xe->mem.defrag.list);
+}
+
+/*
+ * xe_bo_defrag_supported() - Whether background defragmentation is usable
+ * @xe: xe device instance
+ *
+ * Defragmentation forces TTM moves that reallocate a BO's backing. On a VF
+ * platform that requires CCS save/restore this interacts badly with CCS
+ * metadata migration (which is currently broken for VF migration), so disable
+ * it there: gate BOs out of the defrag list and skip the up-front reclaim
+ * backoff that assumes a later in-place upgrade. This is a static platform
+ * check so the answer can't change during probe, after BOs have been
+ * allocated or tracked.
+ */
+static bool xe_bo_defrag_supported(struct xe_device *xe)
+{
+	return !IS_VF_CCS_NEEDED(xe);
+}
+
+static bool xe_bo_needs_defrag(struct xe_bo *bo)
+{
+	struct ttm_buffer_object *ttm_bo = &bo->ttm;
+	struct ttm_tt *tt = ttm_bo->ttm;
+
+	xe_bo_assert_held(bo);
+
+	/*
+	 * Only BOs that may live in system memory: a BO without system
+	 * placement in TT is merely evicted and will return to VRAM, so
+	 * defragging its backing is wasted work. On pre-Xe2 DGFX this also
+	 * excludes the BOs whose tt carries trailing FlatCCS backup pages,
+	 * which the defrag copy does not preserve.
+	 *
+	 * A purged BO stays purged even if a framebuffer pin repopulates it,
+	 * so it is never worth defragmenting.
+	 */
+	return xe_bo_defrag_supported(xe_bo_device(bo)) &&
+		ttm_bo->type == ttm_bo_type_device && tt &&
+		(bo->flags & XE_BO_FLAG_SYSTEM) &&
+		!xe_bo_madv_is_dontneed(bo) && !xe_bo_is_purged(bo) &&
+		ttm_tt_is_populated(tt) &&
+		ttm_tt_is_beneficial_order_failed(tt) &&
+		ttm_bo->resource && ttm_bo->resource->mem_type == XE_PL_TT &&
+		!xe_bo_is_pinned(bo);
+}
+
+static void xe_bo_defrag_add(struct xe_bo *bo)
+{
+	struct xe_device *xe = xe_bo_device(bo);
+
+	xe_bo_assert_held(bo);
+	xe_assert(xe, xe_bo_needs_defrag(bo));
+
+	/*
+	 * Under the dma-resv lock only the dying-BO path in the worker can
+	 * unlink @bo without it, so an already-linked BO needs no locking.
+	 */
+	if (!list_empty(&bo->defrag_link))
+		return;
+
+	scoped_guard(spinlock, &xe->mem.defrag.lock) {
+		if (list_empty(&bo->defrag_link))
+			list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
+	}
+}
+
+static void __xe_bo_defrag_remove(struct xe_bo *bo)
+{
+	struct xe_device *xe = xe_bo_device(bo);
+
+	/*
+	 * dma-resv optional version, should only be directly when BO being
+	 * destroyed
+	 */
+
+	guard(spinlock)(&xe->mem.defrag.lock);
+	if (!list_empty(&bo->defrag_link))
+		list_del_init(&bo->defrag_link);
+}
+
+static void xe_bo_defrag_remove(struct xe_bo *bo)
+{
+	xe_bo_assert_held(bo);
+
+	if (list_empty(&bo->defrag_link))
+		return;
+
+	__xe_bo_defrag_remove(bo);
+}
+
+/**
+ * xe_bo_defrag_update() - Update defrag list membership for a BO
+ * @bo: The buffer object
+ *
+ * Add @bo to the device defrag list when it is a ttm_bo_type_device BO resident
+ * in XE_PL_TT with a populated TT whose pages were allocated at a sub-optimal
+ * order (ttm_tt_is_beneficial_order_failed()) and it isn't pinned. Otherwise
+ * ensure it is removed from the list.
+ */
+static void xe_bo_defrag_update(struct xe_bo *bo)
+{
+	xe_bo_assert_held(bo);
+
+	if (xe_bo_needs_defrag(bo))
+		xe_bo_defrag_add(bo);
+	else
+		xe_bo_defrag_remove(bo);
+}
+
 static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 		      struct ttm_operation_ctx *ctx,
 		      struct ttm_resource *new_mem,
@@ -1414,6 +1540,14 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 	if (!ret && ttm_bo->resource && ttm_bo->resource->mem_type == XE_PL_TT)
 		bo->lru_stamp = jiffies;
 
+	/*
+	 * On failure TTM restores the BO's previous backing (for a defrag move
+	 * only after we return, while bo->ttm is still the new tt), so leave
+	 * the defrag list membership untouched.
+	 */
+	if (!ret)
+		xe_bo_defrag_update(bo);
+
 	return ret;
 }
 
@@ -1530,6 +1664,15 @@ static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
 	if (lret > 0) {
 		xe_ttm_tt_account_subtract(xe, bo->ttm);
 		update_global_total_pages(bo->bdev, -(long)tt->num_pages);
+
+		/*
+		 * The pages are gone, so a tracked BO no longer needs defrag.
+		 * This shrinker purge path frees pages without going through
+		 * xe_bo_move(), so drop any stale defrag list entry here. Ghost
+		 * bos are never tracked, so guard for real xe bos.
+		 */
+		if (xe_bo_is_xe_bo(bo))
+			xe_bo_defrag_remove(ttm_to_xe_bo(bo));
 	}
 
 	return lret;
@@ -2172,6 +2315,8 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 		list_del(&bo->vram_userfault_link);
 	mutex_unlock(&xe->mem_access.vram_userfault.lock);
 
+	__xe_bo_defrag_remove(bo);
+
 	kfree(bo);
 }
 
@@ -2690,6 +2835,7 @@ struct xe_bo *xe_bo_init_locked(struct xe_device *xe, struct xe_bo *bo,
 	bo->ttm.base.funcs = &xe_gem_object_funcs;
 	bo->ttm.priority = XE_BO_PRIORITY_NORMAL;
 	INIT_LIST_HEAD(&bo->pinned_link);
+	INIT_LIST_HEAD(&bo->defrag_link);
 #ifdef CONFIG_PROC_FS
 	INIT_LIST_HEAD(&bo->client_link);
 #endif
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 6a1ae07d2904..4ec3a2dbaf68 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -231,6 +231,7 @@ void xe_bo_unpin_external(struct xe_bo *bo);
 void xe_bo_unpin(struct xe_bo *bo);
 void xe_bo_pin_account(struct xe_bo *bo);
 void xe_bo_unpin_account(struct xe_bo *bo);
+void xe_bo_defrag_init_early(struct xe_device *xe);
 int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 		   struct drm_exec *exec);
 
diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
index beae25d3ad4b..dc5b12316bf0 100644
--- a/drivers/gpu/drm/xe/xe_bo_types.h
+++ b/drivers/gpu/drm/xe/xe_bo_types.h
@@ -78,6 +78,12 @@ struct xe_bo {
 	struct ttm_bo_kmap_obj kmap;
 	/** @pinned_link: link to present / evicted list of pinned BO */
 	struct list_head pinned_link;
+	/**
+	 * @defrag_link: link into @xe_device.mem.defrag.list for BOs whose
+	 * backing TT pages were allocated at a sub-optimal order. Protected by
+	 * @xe_device.mem.defrag.lock.
+	 */
+	struct list_head defrag_link;
 #ifdef CONFIG_PROC_FS
 	/**
 	 * @client: @xe_drm_client which created the bo
diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 9de9bff05fce..562ff2725e98 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -609,6 +609,8 @@ int xe_device_init_early(struct xe_device *xe)
 	if (err)
 		return err;
 
+	xe_bo_defrag_init_early(xe);
+
 	xe->preempt_fence_wq = alloc_ordered_workqueue("xe-preempt-fence-wq",
 						       WQ_MEM_RECLAIM);
 	xe->rebind_wq = alloc_workqueue("xe-rebind-wq", WQ_UNBOUND, 0);
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index fd163510c8e2..48a544dc93ff 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -331,6 +331,20 @@ struct xe_device {
 		 */
 		long __percpu *dma_mapped_pages_svm;
 #endif
+		/**
+		 * @mem.defrag: Tracking of BOs whose backing TT pages were
+		 * allocated at a sub-optimal (smaller than beneficial) order.
+		 *
+		 * Such BOs are candidates for a future defragmentation pass that
+		 * tries to reallocate their pages at the device's beneficial
+		 * order. Only ttm_bo_type_device BOs are tracked.
+		 */
+		struct {
+			/** @mem.defrag.lock: Protects @mem.defrag.list. */
+			spinlock_t lock;
+			/** @mem.defrag.list: List of struct xe_bo defrag_link. */
+			struct list_head list;
+		} defrag;
 	} mem;
 
 	/** @sriov: device level virtualization data */
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c
index a54138461f44..40ede31107dc 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c
@@ -272,21 +272,6 @@ int xe_sriov_vf_ccs_register_context(struct xe_device *xe)
 	return err;
 }
 
-/*
- * Whether GuC requires CCS copy BBs for VF migration.
- * @xe: the &xe_device instance.
- *
- * Only selected platforms require VF KMD to maintain CCS copy BBs and linked LRCAs.
- *
- * Return: true if VF driver must participate in the CCS migration, false otherwise.
- */
-static bool vf_migration_ccs_bb_needed(struct xe_device *xe)
-{
-	xe_assert(xe, IS_SRIOV_VF(xe));
-
-	return !IS_DGFX(xe) && xe_device_has_flat_ccs(xe);
-}
-
 /*
  * Check for disable migration due to no CCS BBs support in GuC FW.
  * @xe: the &xe_device instance.
@@ -345,7 +330,7 @@ int xe_sriov_vf_ccs_init(struct xe_device *xe)
 	xe_assert(xe, IS_SRIOV_VF(xe));
 
 	if (!xe_sriov_vf_migration_supported(xe) ||
-	    !vf_migration_ccs_bb_needed(xe) ||
+	    !xe_sriov_vf_ccs_needed(xe) ||
 	    !vf_migration_ccs_bb_support_check(xe))
 		return 0;
 
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h
index e1034d852104..572cd2c42702 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h
+++ b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h
@@ -34,4 +34,27 @@ static inline bool xe_sriov_vf_ccs_ready(struct xe_device *xe)
 	IS_SRIOV_VF(xe__) && xe_sriov_vf_ccs_ready(xe__); \
 	})
 
+/**
+ * xe_sriov_vf_ccs_needed() - Whether GuC requires CCS copy BBs for VF migration
+ * @xe: the &xe_device instance.
+ *
+ * Only selected platforms require VF KMD to maintain CCS copy BBs and linked
+ * LRCAs. Unlike xe_sriov_vf_ccs_ready(), this is a static platform property,
+ * valid from probe onwards and independent of whether CCS save/restore was
+ * actually set up.
+ *
+ * Return: true if VF driver must participate in the CCS migration, false
+ * otherwise.
+ */
+static inline bool xe_sriov_vf_ccs_needed(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_VF(xe));
+	return !IS_DGFX(xe) && xe->info.has_flat_ccs;
+}
+
+#define IS_VF_CCS_NEEDED(xe) ({ \
+	struct xe_device *xe__ = (xe); \
+	IS_SRIOV_VF(xe__) && xe_sriov_vf_ccs_needed(xe__); \
+	})
+
 #endif
-- 
2.34.1

