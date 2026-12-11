Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4ED606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H5UCT7K1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A17610E99A;
	Fri, 11 Dec 2026 19:46:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1156910EEAE;
 Fri, 11 Dec 2026 19:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018403; x=1828554403;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/qDzs2wNLV9rLchxtz7w7OuqT3GF1txSIC6sXuIA/mw=;
 b=H5UCT7K1qd7i7Bcu7bY3Djg5vFxGTOttA2Smo9YcBY7wk6jwppgMNs9r
 3ONWaLcds1QaBsmWeqC9AEbxGj07OFR4WGsQhN4Cyj6jzx3yWofvqwb4x
 MPM5SjsZyKXWdAdh/RxyMADOSq8YN4jliGB6eCpyiJT8A1j7w6pVbQSe1
 nX1p0ywEzKrpVS5+nV/cCH461WKuF8R9GDSWLJZxPPzEiDByJBa89MMXq
 o/B54CCY2c75Zs/iaBU9oOd9IFRohYwnHSMojf3q2HnHjoQ3AfWnIrk9d
 mcFWbh2zYbiUGyAAzMpQh4AP1Vz/OGQUX6lOqaZj3OPvk5Kz/7lWtf7eq Q==;
X-CSE-ConnectionGUID: YzlanvreROCriDVrtXmZEA==
X-CSE-MsgGUID: LBmP2pdYT6uKdNA7qcGhbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5898934"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5898934"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:46:42 -0800
X-CSE-ConnectionGUID: Z9QYvRTqQOqnrP98/s1n0A==
X-CSE-MsgGUID: PyQpBZ/jScurSpmdEbJYbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15910060"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:46:41 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH v4 1/3] drm/gpuvm: Allow deferring the final free to a driver
 workqueue
Date: Sat, 12 Dec 2026 01:11:21 +0530
Message-ID: <7979d6ed47577ae278e6ad965ed15d0e575dcca6.1797012992.git.sanjay.kumar.yadav@intel.com>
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

drm_gpuvm_free() calls &drm_gpuvm_ops.vm_free and then drops the
&drm_device reference taken in drm_gpuvm_init(), both in the context of
the last drm_gpuvm_put(). That put may come from atomic context, or from
a driver worker that the &drm_device release path waits for, in which
case dropping the last device reference there deadlocks.

Deferring the driver's teardown from vm_free to a worker doesn't help,
as drm_gpuvm_free() still drops the device reference in the caller right
after vm_free returns, which is the last one if that worker completes
first.

Add drm_gpuvm_set_free_wq(), which lets a driver opt into running the
whole final teardown, vm_free and the device put, from a work item on a
driver provided workqueue.

Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Alice Ryhl <aliceryhl@google.com>
Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
---
 drivers/gpu/drm/drm_gpuvm.c | 55 +++++++++++++++++++++++++++++++++++--
 include/drm/drm_gpuvm.h     | 22 ++++++++++++++-
 2 files changed, 73 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_gpuvm.c b/drivers/gpu/drm/drm_gpuvm.c
index 027773266ed3..7762f2f54994 100644
--- a/drivers/gpu/drm/drm_gpuvm.c
+++ b/drivers/gpu/drm/drm_gpuvm.c
@@ -1246,9 +1246,8 @@ drm_gpuvm_fini(struct drm_gpuvm *gpuvm)
 }
 
 static void
-drm_gpuvm_free(struct kref *kref)
+__drm_gpuvm_free(struct drm_gpuvm *gpuvm)
 {
-	struct drm_gpuvm *gpuvm = container_of(kref, struct drm_gpuvm, kref);
 	struct drm_device *drm = gpuvm->drm;
 
 	drm_gpuvm_fini(gpuvm);
@@ -1260,11 +1259,61 @@ drm_gpuvm_free(struct kref *kref)
 	drm_dev_put(drm);
 }
 
+static void
+drm_gpuvm_free_work_func(struct work_struct *work)
+{
+	struct drm_gpuvm *gpuvm = container_of(work, struct drm_gpuvm,
+					       free.work);
+
+	__drm_gpuvm_free(gpuvm);
+}
+
+static void
+drm_gpuvm_free(struct kref *kref)
+{
+	struct drm_gpuvm *gpuvm = container_of(kref, struct drm_gpuvm, kref);
+
+	if (gpuvm->free.wq)
+		queue_work(gpuvm->free.wq, &gpuvm->free.work);
+	else
+		__drm_gpuvm_free(gpuvm);
+}
+
+/**
+ * drm_gpuvm_set_free_wq() - defer the final teardown of a &drm_gpuvm
+ * @gpuvm: the &drm_gpuvm
+ * @wq: the workqueue to run the final teardown on
+ *
+ * Opt-in mode in which dropping the last reference of @gpuvm does not tear
+ * it down synchronously. Instead, the teardown of @gpuvm, including the call
+ * to &drm_gpuvm_ops.vm_free and the release of the &drm_device reference
+ * taken in drm_gpuvm_init(), is executed from a work item queued on @wq.
+ *
+ * This allows &drm_gpuvm_ops.vm_free to sleep regardless of the context the
+ * last reference is dropped from, and guarantees the &drm_device outlives
+ * &drm_gpuvm_ops.vm_free.
+ *
+ * Since the final drm_dev_put() is executed from @wq, @wq must not be a
+ * workqueue that is destroyed or flushed from the &drm_device release path,
+ * and must outlive all &drm_gpuvm instances using it.
+ *
+ * Must be called after drm_gpuvm_init() and before the last reference to
+ * @gpuvm can be dropped.
+ */
+void
+drm_gpuvm_set_free_wq(struct drm_gpuvm *gpuvm, struct workqueue_struct *wq)
+{
+	INIT_WORK(&gpuvm->free.work, drm_gpuvm_free_work_func);
+	gpuvm->free.wq = wq;
+}
+EXPORT_SYMBOL_GPL(drm_gpuvm_set_free_wq);
+
 /**
  * drm_gpuvm_put() - drop a struct drm_gpuvm reference
  * @gpuvm: the &drm_gpuvm to release the reference of
  *
- * This releases a reference to @gpuvm.
+ * This releases a reference to @gpuvm. If a free workqueue was set with
+ * drm_gpuvm_set_free_wq(), the final teardown is deferred to that workqueue.
  *
  * This function may be called from atomic context.
  */
diff --git a/include/drm/drm_gpuvm.h b/include/drm/drm_gpuvm.h
index 33a69d771eee..a8db066f67ea 100644
--- a/include/drm/drm_gpuvm.h
+++ b/include/drm/drm_gpuvm.h
@@ -30,6 +30,7 @@
 #include <linux/llist.h>
 #include <linux/rbtree.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 
 #include <drm/drm_device.h>
 #include <drm/drm_gem.h>
@@ -348,6 +349,23 @@ struct drm_gpuvm {
 	 * @bo_defer: structure holding vm_bos that need to be destroyed
 	 */
 	struct llist_head bo_defer;
+
+	/**
+	 * @free: structure holding the deferred free state
+	 */
+	struct {
+		/**
+		 * @free.wq: optional driver provided workqueue the final
+		 * teardown of the GPUVM is deferred to, see
+		 * drm_gpuvm_set_free_wq()
+		 */
+		struct workqueue_struct *wq;
+
+		/**
+		 * @free.work: work item used to run the deferred teardown
+		 */
+		struct work_struct work;
+	} free;
 };
 
 void drm_gpuvm_init(struct drm_gpuvm *gpuvm, const char *name,
@@ -376,6 +394,8 @@ drm_gpuvm_get(struct drm_gpuvm *gpuvm)
 }
 
 void drm_gpuvm_put(struct drm_gpuvm *gpuvm);
+void drm_gpuvm_set_free_wq(struct drm_gpuvm *gpuvm,
+			   struct workqueue_struct *wq);
 
 bool drm_gpuvm_range_valid(struct drm_gpuvm *gpuvm, u64 addr, u64 range);
 bool drm_gpuvm_interval_empty(struct drm_gpuvm *gpuvm, u64 addr, u64 range);
@@ -1274,7 +1294,7 @@ static inline void drm_gpuva_init_from_op(struct drm_gpuva *va,
 struct drm_gpuvm_ops {
 	/**
 	 * @vm_free: called when the last reference of a struct drm_gpuvm is
-	 * dropped
+	 * dropped, or from the workqueue set with drm_gpuvm_set_free_wq()
 	 *
 	 * This callback is mandatory.
 	 */
-- 
2.43.0

