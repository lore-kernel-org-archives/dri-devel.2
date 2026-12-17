Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DD5606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fBsnyGOy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B0B911307B;
	Thu, 17 Dec 2026 13:38:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 449E910EFCB;
 Thu, 17 Dec 2026 13:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797514693; x=1829050693;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=acQEGppe6quXUVYz3JFtbPgLd7bXgcfuYuCYiaVbprA=;
 b=fBsnyGOy5isoGgBDY/nkEKC+RUTJbu/rwotzCvEjEgTPyBmqoCv9qJH4
 TLh3j5Z4l6YCl9P9ISmEIBaTCMa6JRd440pdolT7ajVL5j8ggT5v5tVL0
 Ruy461wAFm6wi7yF+poxgOafqEVhPKH00GN19hxjnuIPpMhASIL/mos6W
 XrS/rZyqoCEC4Khk78dpQLeKqzkTFc5O5VbsIwePcuyk022u5qTwp1B3y
 Z1aOd6F2rJV0Awe0weqTHk2uZFeq9Q3l1oY2e3eluu7orUenrT1SMlwIV
 Ia70V0k0EKqYIpWhADE0Qn0wkxrrhcJgmdVSz9r29R6XfJC/hQxLg1Xge A==;
X-CSE-ConnectionGUID: eDrE/ZnhQRqidi1/vVU8Sg==
X-CSE-MsgGUID: 4Tugl90BTdGzeBgC+prNNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6594117"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594117"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:38:13 -0800
X-CSE-ConnectionGUID: k6dK63LmQvutQHqDgYzsdQ==
X-CSE-MsgGUID: w3ZmZrHPRT6LMLjq4G2qdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17734036"
Received: from slindbla-desk.ger.corp.intel.com (HELO fedora)
 ([10.245.245.162])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:38:11 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v2 6/6] drm/xe: Only defer shrinker work a more capable
 context might do
Date: Thu, 17 Dec 2026 14:37:35 +0100
Message-ID: <20261217133735.39501-7-thomas.hellstrom@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The xe shrinkers return SHRINK_STOP if they didn't scan any pages, and
otherwise report the actual number of pages scanned, even if the walk
ran out of shrinkable bos or backup memory before reaching
nr_to_scan. In both cases the core defers the remaining scan work to
subsequent shrinker invocations, capped at twice the shrinker count.
However, the count includes all populated, unpinned bos, also those
that can't currently be shrunk, so the deferred work can grow very
large and cause excessive shrinking later.

Deferring work is only useful if a more capable reclaim context might
be able to do it. So if the walk ends early, return SHRINK_STOP only if
the last walk pass skipped bos because
- the context doesn't allow waiting for the gpu, or
- the device was runtime suspended and couldn't be woken, or
- backup ran out of memory without may_writeback, so that kernel
  reserves couldn't be used.

Otherwise report all shrinkable (or purgeable) pages as scanned, which
ends the core's scan loop without deferring any work.

Have xe_bo_shrink() return -EAGAIN rather than 0 when skipping a bo
because the device is runtime suspended, so that the walk can tell.

Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c       |   9 ++-
 drivers/gpu/drm/xe/xe_shrinker.c | 112 ++++++++++++++++++++++++++-----
 2 files changed, 101 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 724c8710929a..559a3b266efb 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1572,7 +1572,9 @@ xe_bo_eviction_valuable(struct ttm_buffer_object *bo, const struct ttm_place *pl
  * is updated.
  *
  * Return: The number of pages shrunken or purged, or negative error
- * code on failure.
+ * code on failure. In particular, -EBUSY if the bo can't be shrunk at this
+ * point, -EAGAIN if the bo can't be shrunk since the device is runtime
+ * suspended, and -ENOMEM if out of backup memory.
  */
 long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		  const struct xe_bo_shrink_flags flags,
@@ -1611,8 +1613,11 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 	/* System CCS needs gpu copy when moving PL_TT -> PL_SYSTEM */
 	needs_rpm = (!IS_DGFX(xe) && bo->resource->mem_type != XE_PL_SYSTEM &&
 		     xe_bo_needs_ccs_pages(xe_bo));
-	if (needs_rpm && !xe_pm_runtime_get_if_active(xe))
+	if (needs_rpm && !xe_pm_runtime_get_if_active(xe)) {
+		/* The shrinker may wake the device in a later call. */
+		lret = -EAGAIN;
 		goto out_unref;
+	}
 
 	old_remaining = ttm_tt_remaining_pages(tt);
 	*scanned += old_remaining;
diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shrinker.c
index 28dbc0291a7a..b1b2bf0c5812 100644
--- a/drivers/gpu/drm/xe/xe_shrinker.c
+++ b/drivers/gpu/drm/xe/xe_shrinker.c
@@ -104,12 +104,28 @@ static void xe_shrinker_runtime_pm_put(struct xe_shrinker *shrinker, bool runtim
 		xe_pm_runtime_put(shrinker->xe);
 }
 
+/*
+ * Whether @bo is unsuitable for shrinking only because @ctx doesn't allow
+ * waiting for the gpu.
+ */
+static bool xe_shrinker_needs_wait(struct ttm_buffer_object *bo,
+				   struct ttm_operation_ctx *ctx)
+{
+	struct ttm_operation_ctx wait_ctx = *ctx;
+
+	if (!ctx->no_wait_gpu)
+		return false;
+
+	wait_ctx.no_wait_gpu = false;
+	return ttm_bo_shrink_suitable(bo, &wait_ctx);
+}
+
 static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 			      struct ttm_operation_ctx *ctx,
 			      const struct xe_bo_shrink_flags flags,
 			      unsigned long min_age,
 			      unsigned long to_scan, unsigned long *scanned,
-			      unsigned long *freed)
+			      unsigned long *freed, bool *defer)
 {
 	struct xe_device *xe = shrinker->xe;
 	unsigned int mem_type;
@@ -117,6 +133,7 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 	int ret = 0;
 	s64 lret;
 
+	*defer = false;
 	for (mem_type = XE_PL_SYSTEM; mem_type <= XE_PL_TT; ++mem_type) {
 		struct ttm_resource_manager *man = ttm_manager_type(&xe->ttm, mem_type);
 		struct ttm_bo_lru_cursor curs;
@@ -131,8 +148,10 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 
 		if (mem_type != XE_PL_SYSTEM && !rpm &&
 		    xe_device_is_l2_flush_optimized(xe)) {
-			if (!__xe_shrinker_runtime_pm_get(shrinker))
+			if (!__xe_shrinker_runtime_pm_get(shrinker)) {
+				*defer = true;
 				break;
+			}
 			rpm = true;
 		}
 
@@ -150,14 +169,30 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 				continue;
 			}
 
-			if (!ttm_bo_shrink_suitable(ttm_bo, ctx))
+			if (!ttm_bo_shrink_suitable(ttm_bo, ctx)) {
+				*defer |= xe_shrinker_needs_wait(ttm_bo, ctx);
 				continue;
+			}
 
 			lret = xe_bo_shrink(ctx, ttm_bo, flags, scanned);
 			/* Like the TTM LRU walk, skip bos we can't shrink now. */
 			if (lret == -EBUSY)
 				continue;
+			/* A more capable reclaim context might shrink this bo. */
+			if (lret == -EAGAIN) {
+				*defer = true;
+				continue;
+			}
 			if (lret < 0) {
+				/*
+				 * Out of backup memory, so skipped bos don't
+				 * matter. Only with may_writeback could a
+				 * backup use the kernel reserves. If it
+				 * already did, no context can do better, so
+				 * override any earlier defer.
+				 */
+				if (lret == -ENOMEM)
+					*defer = !flags.may_writeback;
 				ret = lret;
 				goto out;
 			}
@@ -182,13 +217,16 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
  * add writeback. This avoids stalls and explicit writebacks with light or
  * moderate memory pressure. If allowed by @flags, backups dipping into the
  * kernel reserves are written back also in the earlier passes.
+ *
+ * On return, @defer is set if the last pass skipped bos that a more capable
+ * reclaim context might be able to shrink.
  */
 static int xe_shrinker_walk(struct xe_shrinker *shrinker,
 			    struct ttm_operation_ctx *ctx,
 			    const struct xe_bo_shrink_flags flags,
 			    unsigned long min_age,
 			    unsigned long to_scan, unsigned long *scanned,
-			    unsigned long *freed)
+			    unsigned long *freed, bool *defer)
 {
 	bool no_wait_gpu = true;
 	struct xe_bo_shrink_flags save_flags = flags;
@@ -197,21 +235,21 @@ static int xe_shrinker_walk(struct xe_shrinker *shrinker,
 	swap(no_wait_gpu, ctx->no_wait_gpu);
 	save_flags.force_writeback = false;
 	ret = __xe_shrinker_walk(shrinker, ctx, save_flags, min_age,
-				 to_scan, scanned, freed);
+				 to_scan, scanned, freed, defer);
 	swap(no_wait_gpu, ctx->no_wait_gpu);
 	if (ret || *scanned >= to_scan)
 		return ret;
 
 	if (!ctx->no_wait_gpu) {
 		ret = __xe_shrinker_walk(shrinker, ctx, save_flags, min_age,
-					 to_scan, scanned, freed);
+					 to_scan, scanned, freed, defer);
 		if (ret || *scanned >= to_scan)
 			return ret;
 	}
 
 	if (flags.force_writeback)
 		ret = __xe_shrinker_walk(shrinker, ctx, flags, min_age,
-					 to_scan, scanned, freed);
+					 to_scan, scanned, freed, defer);
 
 	return ret;
 }
@@ -404,6 +442,42 @@ static bool xe_shrinker_runtime_pm_get(struct xe_shrinker *shrinker)
 	return __xe_shrinker_runtime_pm_get(shrinker);
 }
 
+/*
+ * Complete a scan. If the walk ended before scanning sc->nr_to_scan pages,
+ * because it ran out of shrinkable bos or backup memory, only return
+ * SHRINK_STOP, which makes the core defer the remaining scan work, if
+ * @defer indicates that a more capable reclaim context might do better.
+ * Otherwise, report all shrinkable (or with @purge, purgeable) pages as
+ * scanned, ending the core's scan loop without deferring work: the count
+ * includes bos that can't currently be shrunk and would otherwise inflate
+ * the deferred work.
+ */
+static unsigned long xe_shrinker_scan_done(struct xe_shrinker *shrinker,
+					   struct shrink_control *sc, int ret,
+					   unsigned long nr_scanned,
+					   unsigned long freed, bool defer,
+					   bool purge)
+{
+	long population;
+
+	if (!ret && nr_scanned >= sc->nr_to_scan) {
+		sc->nr_scanned = nr_scanned;
+		return freed;
+	}
+
+	if (defer)
+		return SHRINK_STOP;
+
+	read_lock(&shrinker->lock);
+	population = purge ? shrinker->purgeable_pages :
+		shrinker->shrinkable_pages;
+	read_unlock(&shrinker->lock);
+
+	sc->nr_scanned = max3(nr_scanned, sc->nr_to_scan,
+			      (unsigned long)max(population, 0L));
+	return freed;
+}
+
 static unsigned long xe_shrinker_scan_purgeable(struct shrinker *shrink,
 						struct shrink_control *sc)
 {
@@ -416,13 +490,14 @@ static unsigned long xe_shrinker_scan_purgeable(struct shrinker *shrink,
 	struct xe_bo_shrink_flags shrink_flags = {
 		.purge = true,
 	};
+	bool defer;
+	int ret;
 
-	xe_shrinker_walk(shrinker, &ctx, shrink_flags, 0, nr_to_scan, &nr_scanned,
-			 &freed);
-
-	sc->nr_scanned = nr_scanned;
+	ret = xe_shrinker_walk(shrinker, &ctx, shrink_flags, 0, nr_to_scan,
+			       &nr_scanned, &freed, &defer);
 
-	return nr_scanned ? freed : SHRINK_STOP;
+	return xe_shrinker_scan_done(shrinker, sc, ret, nr_scanned, freed,
+				     defer, true);
 }
 
 static unsigned long xe_shrinker_scan(struct shrinker *shrink, struct shrink_control *sc)
@@ -439,19 +514,20 @@ static unsigned long xe_shrinker_scan(struct shrinker *shrink, struct shrink_con
 		.may_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
 		.force_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
 	};
-	bool runtime_pm;
+	bool runtime_pm, defer;
+	int ret;
 
 	/* Might need runtime PM to access backed-up or CCS-compressed data. */
 	runtime_pm = xe_shrinker_runtime_pm_get(shrinker);
 
-	xe_shrinker_walk(shrinker, &ctx, shrink_flags,
-			 xe_shrinker_min_age(shrinker), nr_to_scan, &nr_scanned,
-			 &freed);
+	ret = xe_shrinker_walk(shrinker, &ctx, shrink_flags,
+			       xe_shrinker_min_age(shrinker), nr_to_scan,
+			       &nr_scanned, &freed, &defer);
 
-	sc->nr_scanned = nr_scanned;
 	xe_shrinker_runtime_pm_put(shrinker, runtime_pm);
 
-	return nr_scanned ? freed : SHRINK_STOP;
+	return xe_shrinker_scan_done(shrinker, sc, ret, nr_scanned, freed,
+				     defer, false);
 }
 
 /* Wake up the device for shrinking. */
-- 
2.56.1

