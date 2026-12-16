Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A78C606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PyzuXlFC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30ADE10FF4C;
	Wed, 16 Dec 2026 05:46:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1FDA10F695;
 Wed, 16 Dec 2026 05:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399908; x=1828935908;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sOHjIXz3SSNRmCPaGPeSnSleUM3MXgFdaWWyeWQB/sk=;
 b=PyzuXlFCQl9PmqSNCnyQzQtHmJyqBxtIE9K3zp7ZmdbHUkO4+DLQ9UrD
 Kjm3CS5Fus9OgcP9iVTb7JKaU33ybgQBloAf2gfr1MyTcA7fM1sSVAOYv
 x05XP574vHiDGybWhn3qfrSoRSIEoah/vxuYcY7s64JffMRVDPHFSqN8p
 Fre3rRpvWY3wE9mXRxjrrUxShib9qhACHtAQerN3P7fBR8brk2ihYyyF2
 uiFm3kLkvxr64oibnJv60Y5c7MPl72BB1FGC2KMfQH3B0QSd/7UcJwCiS
 TRGF2zDUayk/XM716CGVQrrJem0+TKAhVIJJhpGQtC0SB38WaLqVJ8dAZ g==;
X-CSE-ConnectionGUID: h3hmv8fcRV6sVEOzxzzhPw==
X-CSE-MsgGUID: OVHT1F8PRmiyNdknlB7Qkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354653"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354653"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:38 -0800
X-CSE-ConnectionGUID: tZsT/yMbQiicyVKS4g6PUg==
X-CSE-MsgGUID: tJ/DzTUfT++bgykj4eGITg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339246"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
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
Subject: [PATCH v9 23/29] drm/xe: Add per-device dependency scheduler for IOVA
 defrag finalize
Date: Tue, 15 Dec 2026 21:44:23 -0800
Message-Id: <20261216054429.1443990-24-matthew.brost@intel.com>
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
index f234f89146e2..f80526b6e968 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -31,6 +31,7 @@
 #include <trace/events/gpu_mem.h>
 
 #include "xe_device.h"
+#include "xe_dep_scheduler.h"
 #include "xe_dma_buf.h"
 #include "xe_drm_client.h"
 #include "xe_ggtt.h"
@@ -1553,9 +1554,24 @@ static void xe_bo_defrag_fini(void *arg)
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
@@ -1595,6 +1611,28 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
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

