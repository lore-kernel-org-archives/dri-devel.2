Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E89606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DPek2Jze
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B318F10E0A5;
	Fri, 11 Dec 2026 06:51:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5099D112816;
 Fri, 11 Dec 2026 06:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796971881; x=1828507881;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hacCHvmx1zcMOhPfuJn5pvI755k/JMpzYim99eGKon0=;
 b=DPek2JzeLFsqZRkb6dyU137Eh3W2Nkoo3zSo9gZF6imNQPJBWiBCLlml
 pLfgtT9Fm2Vrqx/nWOBgWJx6DtV4DsX3DDLDwsSWuM3ixBcyv5wT4oXg4
 Bp/7STB22hFHd8i586asV7VGSYRgyviQeRUABdAXH77aJxkmCQxkPl9DL
 zYLgcoyPnmNtJgqLqq8Xqw+BBstDSOX33HZwytRbeqyNG0Cn7Zk997GUH
 qak0pYJ81gLheP8U8HTseZeQ0pi+jg7uSAL8fOXQBfQfUEz+N5B9nWRAj
 kDbmRDn1l9E+lz9E3HGTKAHsqDh89GEknKDFxfzAkYceeEpLhFZbdUlMU g==;
X-CSE-ConnectionGUID: gQLmleZcSFGAXm1ycXmCWg==
X-CSE-MsgGUID: L2Q2t0MzT8mQkNuyFYBRFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912882"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912882"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:54 -0800
X-CSE-ConnectionGUID: qMveXjlPTXapB192RPzLpw==
X-CSE-MsgGUID: BwtiNaN5RJ6wicFT9LYZmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347273"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:53 -0800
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
Subject: [PATCH v8 23/29] drm/xe: Add per-device dependency scheduler for IOVA
 defrag finalize
Date: Thu, 10 Dec 2026 22:50:36 -0800
Message-Id: <20261211065042.961733-24-matthew.brost@intel.com>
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

A future patch performs the destination DMA mapping of a defrag move in
two stages when the BO is IOVA mapped: a temporary contiguous mapping of
just that changed pages used for the GPU copy, followed by a post-copy
finalize step that tears that mapping down and links the new backing
into the (transferred) IOVA reservation. The finalize step must run only
after the GPU copy it depends on has completed, so it is dispatched as
an xe_dep_job.

Add a per-device xe_dep_scheduler dedicated to these finalize jobs,
created in xe_bo_defrag_init() (after the migrate contexts are up) and
torn down in xe_bo_defrag_fini(). No users yet; the job itself is added
in a later patch.

v4:
 -Gate dep scheduler creation on use_dma_iommu (Niranjana)
v8:
 - Run the scheduler on a private ordered workqueue and drain it
   before tearing the scheduler down (Sashiko)
 - Only create the scheduler if defrag is supported (Sashiko)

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
 drivers/gpu/drm/xe/xe_bo.c           | 40 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_device_types.h | 16 +++++++++++
 2 files changed, 55 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 08a3d242c919..d3658f5ac4e7 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -30,6 +30,7 @@
 #include <trace/events/gpu_mem.h>
 
 #include "xe_device.h"
+#include "xe_dep_scheduler.h"
 #include "xe_dma_buf.h"
 #include "xe_drm_client.h"
 #include "xe_ggtt.h"
@@ -1550,9 +1551,24 @@ static void xe_bo_defrag_fini(void *arg)
 	 * ghost, which eviction at unbind can't find. With the worker disabled,
 	 * all such ghosts have already been queued for delayed destruction, so
 	 * flush it to tear down the old tt's DMA mappings before the device
-	 * goes away.
+	 * goes away, while the IOVA finalize scheduler can still signal the
+	 * fences it waits on.
 	 */
 	flush_workqueue(xe->ttm.wq);
+
+	if (xe->mem.defrag.iova_sched) {
+		/*
+		 * Every finalize job has run by now, but the scheduler may not
+		 * have freed the last ones yet. Nothing queues new jobs anymore
+		 * and the workqueue is private to the scheduler, so drain it
+		 * rather than tear the scheduler down with jobs pending.
+		 */
+		drain_workqueue(xe->mem.defrag.iova_wq);
+		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
+		xe->mem.defrag.iova_sched = NULL;
+		destroy_workqueue(xe->mem.defrag.iova_wq);
+		xe->mem.defrag.iova_wq = NULL;
+	}
 }
 
 /**
@@ -1592,6 +1608,28 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
  */
 int xe_bo_defrag_init(struct xe_device *xe)
 {
+	if (xe_bo_defrag_supported(xe) && use_dma_iommu(xe->drm.dev)) {
+		struct xe_dep_scheduler *iova_sched;
+		struct workqueue_struct *wq;
+
+		wq = alloc_ordered_workqueue("xe-iova-defrag-wq",
+					     WQ_MEM_RECLAIM);
+		if (!wq)
+			return -ENOMEM;
+
+#define XE_BO_MAX_IOVA_DEFRAG_JOBS	16	/* Picking a reasonable value */
+		iova_sched = xe_dep_scheduler_create(xe, wq, "xe_iova_defrag",
+						     XE_BO_MAX_IOVA_DEFRAG_JOBS);
+#undef XE_BO_MAX_IOVA_DEFRAG_JOBS
+		if (IS_ERR(iova_sched)) {
+			destroy_workqueue(wq);
+			return PTR_ERR(iova_sched);
+		}
+
+		xe->mem.defrag.iova_wq = wq;
+		xe->mem.defrag.iova_sched = iova_sched;
+	}
+
 	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
 }
 
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 3c6c09401f74..9daec7120b6b 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -41,6 +41,7 @@
 
 struct drm_pagemap_shrinker;
 struct intel_display;
+struct xe_dep_scheduler;
 struct intel_dg_nvm_dev;
 struct xe_cpu_bind;
 struct xe_ggtt;
@@ -364,6 +365,21 @@ struct xe_device {
 			 * @mem.defrag.lock.
 			 */
 			unsigned int suspended;
+			/**
+			 * @mem.defrag.iova_sched: Dependency scheduler used to
+			 * run the post-copy IOVA finalize job for defrag moves
+			 * of IOVA-mapped BOs. The job tears down the temporary
+			 * copy-step IOVA mapping and links the new backing into
+			 * the (transferred) reservation once the GPU copy that
+			 * its dependencies gate has completed.
+			 */
+			struct xe_dep_scheduler *iova_sched;
+			/**
+			 * @mem.defrag.iova_wq: Ordered workqueue private to
+			 * @mem.defrag.iova_sched, so it can be drained of
+			 * finished jobs before the scheduler is torn down.
+			 */
+			struct workqueue_struct *iova_wq;
 		} defrag;
 	} mem;
 
-- 
2.34.1

