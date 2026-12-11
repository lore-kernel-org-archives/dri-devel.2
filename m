Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A548C606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NaFPesBO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1312113131;
	Fri, 11 Dec 2026 01:58:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68C7E113132;
 Fri, 11 Dec 2026 01:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796954278; x=1828490278;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3RI6WZrmlcEXiCta1abdnI4SGdAV3QKTmFfXIiCwf7w=;
 b=NaFPesBOmPagQUorOPDMQwKT1EzFiyR6E0jNKaLiH6xex5GXjdIh1ih4
 F8yGoes6nYV4NWGtISIEBh/BTenGQQ/HjN0K3otU9HuiiRAhan31ZB3do
 kiEb0EAQlsxBZFcXVUUW4/UZcQqHG6wPTG5Nhxthe+sWk2fckmFVynzYT
 K/DXb92MEwNCLMRL3Q1gL80COSwXlFmyFNqas3JgN/IAj2KImWYOoJxvb
 WrBwVL7bzu+QR+M90w5F2ytZ/riApDzsWp1bCOKv7xZDR0RUqV2qVmhSl
 lAWN+weG0zn2fg52ml1ZSBFU59DjPHDw3QUnYKCREyCDJX8Z0Zi36KhO0 Q==;
X-CSE-ConnectionGUID: pN1SrRLmTAyjMRF8GOmu3w==
X-CSE-MsgGUID: ubckwVsEScSWLjSTZM1eqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958261"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958261"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:57:37 -0800
X-CSE-ConnectionGUID: EZgcKWqISrGLkETu+S2Deg==
X-CSE-MsgGUID: 6M89U+HZQQySPZCoc7DyMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228846"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:57:35 -0800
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
Subject: [PATCH v7 18/30] drm/xe: Add defrag profiling tracepoints
Date: Thu, 10 Dec 2026 17:57:16 -0800
Message-Id: <20261211015728.724000-19-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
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

Add two tracepoints to profile the page defragmentation worker:

 - xe_bo_defrag_worker: emitted on worker entry and exit with the
   bytes processed in the run.
 - xe_bo_defrag_one: emitted per BO with the run budget, the prealloc
   fill ratio (got/want) and the lock-held, lock-wait and prealloc
   durations, plus the bytes consumed and the result.

These break down the cost of a defrag attempt into its locked vs
unlocked phases, making it possible to confirm that the expensive
beneficial-order allocation and cpu cache mode change happen outside
the BO dma-resv lock and that the residual lock-held time is copy-bound
(with the tail dominated by lock-wait behind active rendering).

v4:
 - Drop count from trace point
 - Add phase 1 to lockwait_us (Niranjana)
v5:
 - Reword commit (Sashiko)
 - Use pp.count rather than used (Sashiko)
 - Record prealloc_ns regardless of failure (Sashiko)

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
 drivers/gpu/drm/xe/xe_bo.c       | 17 ++++++++++-
 drivers/gpu/drm/xe/xe_trace_bo.h | 52 ++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 4f7f81ff3997..6782ee379d5c 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1541,8 +1541,10 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 	struct ttm_pool *pool = &ttm_bo->bdev->pool;
 	struct ttm_pool_prealloc pp = {};
 	enum ttm_caching caching;
-	unsigned int order, want;
+	unsigned int order, want = 0;
+	u64 lock_ns = 0, prealloc_ns = 0, lockwait_ns = 0;
 	pgoff_t suboptimal;
+	ktime_t t0;
 	int ret = 0;
 
 	*consumed = 0;
@@ -1550,7 +1552,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 
 	order = ttm_pool_prealloc_order(pool);
 
+	t0 = ktime_get();
 	xe_bo_lock(bo, false);
+	lockwait_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
 	if (!xe_bo_needs_defrag(bo))
 		goto remove;
 
@@ -1568,7 +1572,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 		goto remove;
 	xe_bo_unlock(bo);
 
+	t0 = ktime_get();
 	ret = ttm_pool_prealloc_fill(pool, caching, &pp, want);
+	prealloc_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
 	if (ret)
 		goto out;
 	if (!pp.count) {
@@ -1576,7 +1582,10 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 		goto out;
 	}
 
+	t0 = ktime_get();
 	xe_bo_lock(bo, false);
+	lockwait_ns += ktime_to_ns(ktime_sub(ktime_get(), t0));
+	t0 = ktime_get();
 	if (!xe_bo_needs_defrag(bo))
 		goto remove;
 
@@ -1607,6 +1616,7 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 				 XE_GT_STATS_ID_DEFRAG_MB_MOVED,
 				 *consumed >> 20);
 	xe_bo_unlock(bo);
+	lock_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
 	goto out;
 
 remove:
@@ -1616,6 +1626,8 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
 	if (ret)
 		xe_gt_stats_incr(xe_root_mmio_gt(xe),
 				 XE_GT_STATS_ID_DEFRAG_FAILED_COUNT, 1);
+	trace_xe_bo_defrag_one(bo, budget, want, pp.count, lock_ns,
+			       prealloc_ns, lockwait_ns, *consumed, ret);
 	ttm_pool_prealloc_fini(pool, &pp);
 	return ret;
 }
@@ -1644,6 +1656,8 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 		return;
 	}
 
+	trace_xe_bo_defrag_worker(xe, 0, true);
+
 	/*
 	 * A wedged device (declared wedged or prepared for a PCI reset) skips
 	 * GPU submission, so a defrag move would commit uncopied backing and
@@ -1765,6 +1779,7 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 out:
 	xe_pm_runtime_put(xe);
 	drm_dev_exit(idx);
+	trace_xe_bo_defrag_worker(xe, defrag_bytes, false);
 }
 
 static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
diff --git a/drivers/gpu/drm/xe/xe_trace_bo.h b/drivers/gpu/drm/xe/xe_trace_bo.h
index 36fc7eb65882..d3c06fd4c7dd 100644
--- a/drivers/gpu/drm/xe/xe_trace_bo.h
+++ b/drivers/gpu/drm/xe/xe_trace_bo.h
@@ -90,6 +90,58 @@ TRACE_EVENT(xe_bo_move,
 		      __get_str(new_placement_name), __get_str(device_id))
 );
 
+TRACE_EVENT(xe_bo_defrag_worker,
+	    TP_PROTO(struct xe_device *xe, u64 defrag_bytes, bool enter),
+	    TP_ARGS(xe, defrag_bytes, enter),
+	    TP_STRUCT__entry(__string(dev, dev_name(xe->drm.dev))
+		     __field(u64, defrag_bytes)
+		     __field(bool, enter)
+		     ),
+	    TP_fast_assign(__assign_str(dev);
+		   __entry->defrag_bytes = defrag_bytes;
+		   __entry->enter = enter;
+		   ),
+	    TP_printk("dev=%s %s defrag_bytes=%llu",
+		      __get_str(dev), __entry->enter ? "enter" : "exit",
+		      __entry->defrag_bytes)
+);
+
+TRACE_EVENT(xe_bo_defrag_one,
+	    TP_PROTO(struct xe_bo *bo, u64 budget, unsigned int prealloc_want,
+		     unsigned int prealloc_got, u64 lock_ns, u64 prealloc_ns,
+		     u64 lockwait_ns, u64 consumed, int ret),
+	    TP_ARGS(bo, budget, prealloc_want, prealloc_got, lock_ns,
+		    prealloc_ns, lockwait_ns, consumed, ret),
+	    TP_STRUCT__entry(__string(dev, __dev_name_bo(bo))
+		     __field(size_t, size)
+		     __field(u64, budget)
+		     __field(unsigned int, prealloc_want)
+		     __field(unsigned int, prealloc_got)
+		     __field(u64, lock_us)
+		     __field(u64, prealloc_us)
+		     __field(u64, lockwait_us)
+		     __field(u64, consumed)
+		     __field(int, ret)
+		     ),
+	    TP_fast_assign(__assign_str(dev);
+		   __entry->size = xe_bo_size(bo);
+		   __entry->budget = budget;
+		   __entry->prealloc_want = prealloc_want;
+		   __entry->prealloc_got = prealloc_got;
+		   __entry->lock_us = div_u64(lock_ns, 1000);
+		   __entry->prealloc_us = div_u64(prealloc_ns, 1000);
+		   __entry->lockwait_us = div_u64(lockwait_ns, 1000);
+		   __entry->consumed = consumed;
+		   __entry->ret = ret;
+		   ),
+	    TP_printk("dev=%s size=%zu budget=%llu prealloc=%u/%u lock_us=%llu lockwait_us=%llu prealloc_us=%llu consumed=%llu ret=%d",
+		      __get_str(dev), __entry->size, __entry->budget,
+		      __entry->prealloc_got, __entry->prealloc_want,
+		      __entry->lock_us, __entry->lockwait_us,
+		      __entry->prealloc_us, __entry->consumed,
+		      __entry->ret)
+);
+
 DECLARE_EVENT_CLASS(xe_vma,
 		    TP_PROTO(struct xe_vma *vma),
 		    TP_ARGS(vma),
-- 
2.34.1

