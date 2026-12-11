Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA77606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0b0r0yN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FBCC112966;
	Fri, 11 Dec 2026 06:51:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF5131125CA;
 Fri, 11 Dec 2026 06:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796971874; x=1828507874;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=waQM9G9i0s8sOZX5laf1UNDEWLH9WhfpOmVmthLTtck=;
 b=P0b0r0yNumgYSFUgYIXQE5BCfGC6STbg7orLpmHbNfNkWKQ7lqAWEs4V
 huP9GtEk2uCgMAm4mBzGv4LwZog1kxRNSEjZh2MI2Jb3ygEFH8KtzKdLW
 iVusn8/OEiCHYCkMo3/uoZSjRybVTI1SSzFIMmQkuFZS1DARnIsKpVeAq
 hzoGy+UwfONV9B7QIYC0eHNtlX5zQqUMA2Pnb8gzVuP4lB4ShaR9Um09T
 Q3jIh0jFseaLqXpXSM9dh0yXaQFfRaZjXhCrkJZVPZtpTcMYvgbkziT7k
 ivjsyWHJsgqw9QrcPhRhNT9O5t1tcHRgWOEjZpc05RNTLTxZ6hqB/fami g==;
X-CSE-ConnectionGUID: SgHGxExfR4udnQ/ucw4X5A==
X-CSE-MsgGUID: GCc4oIuLQpi15mhDJ4tRQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912838"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912838"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:54 -0800
X-CSE-ConnectionGUID: eT3HKmGWRVa+A5K74wmJ9w==
X-CSE-MsgGUID: WSwERCL3T/iYbKezSSkObw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347255"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:52 -0800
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
Subject: [PATCH v8 17/29] drm/xe: Add Kconfig.profile options for BO defrag
 configuration
Date: Thu, 10 Dec 2026 22:50:30 -0800
Message-Id: <20261211065042.961733-18-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211065042.961733-1-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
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

Add Kconfig.profile options to make XE_BO_DEFRAG_* defines configurable:
- DRM_XE_BO_DEFRAG_SIZE_LIMIT: Maximum number of bytes to defrag per
  work run
- DRM_XE_BO_DEFRAG_INTERVAL_MS: Default delay before defrag worker runs
- DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS: Upper bound for defrag worker
  interval

Update xe_bo.c to use these Kconfig options as defaults via #ifdef
guards, maintaining backward compatibility with hardcoded values when
not configured.

Additionally, disable defrag completely when XE_BO_DEFRAG_SIZE_LIMIT is
set less than 2M by returning early from xe_bo_defrag_update() (and
xe_bo_defrag_remove()) so BOs are never added to the defrag list or the
worker kicked; xe_bo_defrag_add() and xe_bo_defrag_schedule() assert the
limit is at least 2M. A limit of 2M or more must be 2M aligned, which
is enforced with a BUILD_BUG_ON.

v4:
 - Drop DRM_XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD
 - Add BUILD_BUG_ON for a bad Kconfig (Niranjana)
v8:
 - Fix size limit comment, any value below 2M disables defrag (Sashiko)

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
 drivers/gpu/drm/xe/Kconfig.profile | 31 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_bo.c         | 33 +++++++++++++++++++++++++++++-
 2 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
index dd3985e502b8..32bc358e6968 100644
--- a/drivers/gpu/drm/xe/Kconfig.profile
+++ b/drivers/gpu/drm/xe/Kconfig.profile
@@ -101,3 +101,34 @@ config DRM_XE_SHRINKER_MIN_AGE_MS
 	  set kept younger than this is never backed up and can cause OOM.
 	  Only set if that risk is preferred over thrashing a hot working
 	  set. 0 disables.
+
+config DRM_XE_BO_DEFRAG_SIZE_LIMIT
+	int "Maximum bytes to defrag per work run"
+	default 33554432
+	range 0 1073741824
+	help
+	  Maximum number of bytes the defrag worker will process in a single run
+	  before yielding and rescheduling itself. Set to less than large page
+	  size (2M) to disable defrag, otherwise it must be 2M aligned. A
+	  defrag move synchronously reallocates and re-copies a BO's backing
+	  store, which is not free. If a large
+	  number of BOs become eligible at once, processing them all in one
+	  worker run would hold things up for a long, unbounded stretch.
+	  Instead, cap the work done per run and requeue, spreading the defrag
+	  effort out over time.
+
+config DRM_XE_BO_DEFRAG_INTERVAL_MS
+	int "Default delay before defrag worker run (ms)"
+	default 25
+	range 1 1000
+	help
+	  Default delay before (re)running the defrag worker, in milliseconds.
+
+config DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
+	int "Upper bound for defrag worker interval (ms)"
+	default 15000
+	range 100 1000000
+	help
+	  Upper bound for the (exponentially backed off) defrag worker interval,
+	  in milliseconds, so repeated failures don't push the retry arbitrarily
+	  far out. 15000 ms = 15 seconds.
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 9b21ca2b0801..5a38298d00bc 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -62,17 +62,34 @@
  * Only pages a move truly reallocates are charged; pages harvested from the old
  * backing are free, so an object larger than the budget is upgraded in
  * budget-sized slices across runs.
+ *
+ * Set below 2M to disable defrag completely, otherwise must be 2M aligned.
  */
+#ifdef CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
+#define XE_BO_DEFRAG_SIZE_LIMIT			CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
+#else
 #define XE_BO_DEFRAG_SIZE_LIMIT			SZ_32M
+#endif
+
+/* Defrag is compiled in only with a size limit of at least 2M. */
+#define XE_BO_DEFRAG_ENABLED		(XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M)
 
 /* Default delay before (re)running the defrag worker, in milliseconds. */
+#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
+#define XE_BO_DEFRAG_INTERVAL_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
+#else
 #define XE_BO_DEFRAG_INTERVAL_MS		25
+#endif
 
 /*
  * Upper bound for the (exponentially backed off) defrag worker interval, in
  * milliseconds, so repeated failures don't push the retry arbitrarily far out.
  */
+#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
+#define XE_BO_DEFRAG_INTERVAL_MAX_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
+#else
 #define XE_BO_DEFRAG_INTERVAL_MAX_MS		15000	/* 15 seconds */
+#endif
 
 static void xe_bo_defrag_worker(struct work_struct *w);
 
@@ -1258,6 +1275,10 @@ static void xe_bo_defrag_fini(void *arg)
  */
 int xe_bo_defrag_init_early(struct xe_device *xe)
 {
+	BUILD_BUG_ON(XE_BO_DEFRAG_INTERVAL_MS > XE_BO_DEFRAG_INTERVAL_MAX_MS);
+	BUILD_BUG_ON(XE_BO_DEFRAG_ENABLED &&
+		     !IS_ALIGNED(XE_BO_DEFRAG_SIZE_LIMIT, SZ_2M));
+
 	spin_lock_init(&xe->mem.defrag.lock);
 	INIT_LIST_HEAD(&xe->mem.defrag.list);
 	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
@@ -1295,6 +1316,7 @@ static void xe_bo_defrag_schedule_locked(struct xe_device *xe, bool kick)
 	unsigned long delay;
 
 	lockdep_assert_held(&xe->mem.defrag.lock);
+	xe_assert(xe, XE_BO_DEFRAG_ENABLED);
 
 	if (xe->mem.defrag.suspended)
 		return;
@@ -1394,6 +1416,8 @@ void xe_bo_defrag_kick(struct xe_device *xe)
  * xe_bo_defrag_supported() - Whether background defragmentation is usable
  * @xe: xe device instance
  *
+ * Defragmentation is not supported if XE_BO_DEFRAG_SIZE_LIMIT is less than 2M.
+ *
  * Defragmentation forces TTM moves that reallocate a BO's backing. On a VF
  * platform that requires CCS save/restore this interacts badly with CCS
  * metadata migration (which is currently broken for VF migration), so disable
@@ -1404,7 +1428,7 @@ void xe_bo_defrag_kick(struct xe_device *xe)
  */
 static bool xe_bo_defrag_supported(struct xe_device *xe)
 {
-	return !IS_VF_CCS_NEEDED(xe);
+	return XE_BO_DEFRAG_ENABLED && !IS_VF_CCS_NEEDED(xe);
 }
 
 static bool xe_bo_needs_defrag(struct xe_bo *bo)
@@ -1440,6 +1464,7 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
 
 	xe_bo_assert_held(bo);
 	xe_assert(xe, xe_bo_needs_defrag(bo));
+	xe_assert(xe, XE_BO_DEFRAG_ENABLED);
 
 	/*
 	 * Under the dma-resv lock only the dying-BO path in the worker can
@@ -1479,6 +1504,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
 {
 	xe_bo_assert_held(bo);
 
+	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
+		return;
+
 	if (list_empty(&bo->defrag_link))
 		return;
 
@@ -1498,6 +1526,9 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
 {
 	xe_bo_assert_held(bo);
 
+	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
+		return;
+
 	if (xe_bo_needs_defrag(bo))
 		xe_bo_defrag_add(bo);
 	else
-- 
2.34.1

