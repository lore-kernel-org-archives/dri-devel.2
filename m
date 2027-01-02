Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B374C606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDpXYuGW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21CF410E0D4;
	Sat,  2 Jan 2027 11:46:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F74510E0D4
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 11:46:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0014D60CBF;
 Sat,  2 Jan 2027 11:46:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798890382;
 b=gYVedzNVBauvwGY44DUbTpC99Ko9H5h42kqDeGFFjvmaxd1L+vlbCM7L4tChiyxt44JN
 M5OYNlyRbgURkqr+IRCbtmACXpkaxx+VRky4oS9ta31VkW98IWy4EEft4WF/cqovfvHJt
 tJSIEaeqP5MrP8Oqr+z7t7r68rMmqzDzChYJkho9F2cBzgagBOhu0CP04adEb7wdCNpg4
 UhvoPlu6t1SSecLa1WW1o55366pKPldaW4dP4mdbION7biEM5abZ2MVj6YxCshknmk1zD
 znX6Hc8vVFTfmY5FlVad/UDmFMUUu6rybXmNBJkuqi2S9HhtLw42NDB8EBpywgecFQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798890382;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=TJVthaJ+HmNpP3U3HtUOyts0IZm+MJ8PgKAoylO2Y54=;
 b=sb3sc1TZRETTPurHN/8+XarDNiOOkpupeAfB6maMXmgCA1nAUz5Wa9QxTuZsdTwKnuyq
 HEvoFHyCL6+qkEF2KHZyiAaLEfT2s5tnBUGdxu9alXg0wnxfL18p3DkN+sxPxnXMEDTOx
 y62tp3lZt7ytFGkTZrV7sA6X6nmDpJEcbkKEt2aAIagUjYD5Dn9dLkZaFahoKssHqahyk
 dnU7S7Q1NPtiVisC2kChYdGlcLcdVV7FVLNZzYKPwjQ4uw6bsbOJ1hY9vpKU/xeFp29py
 8DuwROCY6SjpzHIGfDSbbDNYcvMDF5mgaiuah9DPlGqZpHnyt0sQBonNZCnvSn+AfJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2D2751F000C4;
 Sat,  2 Jan 2027 11:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798890382;
 bh=TJVthaJ+HmNpP3U3HtUOyts0IZm+MJ8PgKAoylO2Y54=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=cDpXYuGW4G2cYexjB/J/M9vKD8KvX90hNaHigJJhivPiYijFOExKRbyAe6B/abH8Q
 mCNN4FJLTMuTAbXVwyuIewL9qgGjEZWhhc8vaPwLt5HghVSWTEyMkA7cs0QeynFDJ5
 dmRiAsYi5PLMo10R20TbU6gO7sT5ZcL5CHLthQLj4omDAHqeUoJNeVZi/7HQch8Z6U
 k+hW5mPC/Uu4+tEW8G3OW5QZrtfWhsGYcM55k2hXSsm0+LI9TJIpIhv6/RKtd/lJ+y
 NP/mc7VISVxtbhy9CRgxdUyejwB2gPJI5DzUwCiJJQ9SirYzk27VL8S/Q+LmZ0KyEu
 yQijERTBT09SA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B63B359549;
 Sat,  2 Jan 2027 11:46:21 +0000 (UTC)
From: Evgenii Smirnov via B4 Relay <devnull+for.e.smirnov.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 17:16:21 +0530
Subject: [PATCH RFC] accel/ivpu: expose per-client drm-engine-compute usage
 in fdinfo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-rfc-ivpu-fdinfo-engine-npu-v1-1-a979da06c0c8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOw6DMBBF0a2gVzOSP0U+LRILoI1SEDMmk2JAd
 kCREHuPScp7i7MhcxLOuFYbEq+SZdIStq4Qnr2OTDKUhjPuZKxxlGIgWeeF4iAaJ2IdRZn0OD0
 7f/YX471FAebEUT4//IaubXD/z7w8XhzeB4t9/wI3erAOgwAAAA==
X-Change-ID: 20270102-rfc-ivpu-fdinfo-engine-npu-fae238390331
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com, 
 dawid.osuchowski@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Evgenii Smirnov <for.e.smirnov@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890380; l=6749;
 i=for.e.smirnov@gmail.com; s=20270102; h=from:subject:message-id;
 bh=Aj3cDWr5IosrCvTqYx13yOLpJhlsnkT7iw111w7DEms=;
 b=NSTlEkIHTIGOnCb+S5G7qZu7OW8DAUjRXwd/dlTBNkZyRyTNLlBvSI1WOgCm1YFhYK8TlQnBv
 NNCmcQdqEtbCZJDt4l0buaIS9GMs1ehz9ceofJsSS5NLjMj5YFBxQ4O
X-Developer-Key: i=for.e.smirnov@gmail.com; a=ed25519;
 pk=/P88LPsTe1QV/+4dEdJwudr7OWwh4+aI1t3x/1kqTmU=
X-Endpoint-Received: by B4 Relay for for.e.smirnov@gmail.com/20270102 with
 auth_id=2093
X-Original-From: Evgenii Smirnov <for.e.smirnov@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: for.e.smirnov@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Evgenii Smirnov <for.e.smirnov@gmail.com>

Add per-client busy-time accounting to ivpu_file_priv and emit
`drm-engine-compute: <ns> ns` from ivpu_show_fdinfo() alongside the
existing drm_show_memory_stats() output, using the `compute` engine key
matching DRM_IVPU_ENGINE_COMPUTE.

All busy_time updates run under file_priv->busy_lock (plain spin_lock,
since submit/remove/show_fdinfo execute in process/workqueue context
under submitted_jobs_lock mutex or procfs read), reading ktime_get()
inside the lock to avoid backwards jumps on concurrent idle transitions.
Track job->busy_accounted per job so toggling IVPU_TEST_MODE_NULL_HW
mid-flight cannot desync active_jobs. Clamp output with max_t(s64, 0, ...)
before casting to u64.

Caveat (RFC): vpu_ipc_msg_payload_job_done currently carries no firmware
execution timestamps, so this patch tracks host submission-to-completion
wall time while at least one job is in flight for a client. With
concurrent clients sharing the NPU, per-client wall time can overcount
relative to true hardware execution time. Feedback is welcome on whether
this host-side approximation is acceptable as an interim metric or
whether firmware timestamp support should be pursued instead.

Signed-off-by: Evgenii Smirnov <for.e.smirnov@gmail.com>
---
 drivers/accel/ivpu/ivpu_drv.c | 22 +++++++++++++++++++++-
 drivers/accel/ivpu/ivpu_drv.h |  6 ++++++
 drivers/accel/ivpu/ivpu_job.c | 34 ++++++++++++++++++++++++++++++----
 drivers/accel/ivpu/ivpu_job.h |  2 ++
 4 files changed, 59 insertions(+), 5 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6..a103407 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -379,6 +379,7 @@ static int ivpu_open(struct drm_device *dev, struct drm_file *file)
 	kref_init(&file_priv->ref);
 	mutex_init(&file_priv->lock);
 	mutex_init(&file_priv->ms_lock);
+	spin_lock_init(&file_priv->busy_lock);
 
 	mutex_lock(&vdev->context_list_lock);
 
@@ -633,6 +634,25 @@ static int ivpu_gem_prime_handle_to_fd(struct drm_device *dev, struct drm_file *
 	return drm_gem_prime_handle_to_fd(dev, file_priv, handle, flags, prime_fd);
 }
 
+#ifdef CONFIG_PROC_FS
+static void ivpu_show_fdinfo(struct drm_printer *p, struct drm_file *file)
+{
+	struct ivpu_file_priv *file_priv = file->driver_priv;
+	ktime_t busy_time;
+
+	drm_show_memory_stats(p, file);
+
+	spin_lock(&file_priv->busy_lock);
+	busy_time = file_priv->busy_time;
+	if (file_priv->active_jobs)
+		busy_time = ktime_add(busy_time, ktime_sub(ktime_get(), file_priv->busy_start_ts));
+	spin_unlock(&file_priv->busy_lock);
+
+	drm_printf(p, "drm-engine-compute:\t%llu ns\n",
+		   (u64)max_t(s64, 0, ktime_to_ns(busy_time)));
+}
+#endif
+
 static const struct drm_driver driver = {
 	.driver_features = DRIVER_GEM | DRIVER_COMPUTE_ACCEL,
 
@@ -647,7 +667,7 @@ static const struct drm_driver driver = {
 	.num_ioctls = ARRAY_SIZE(ivpu_drm_ioctls),
 	.fops = &ivpu_fops,
 #ifdef CONFIG_PROC_FS
-	.show_fdinfo = drm_show_memory_stats,
+	.show_fdinfo = ivpu_show_fdinfo,
 #endif
 
 	.name = DRIVER_NAME,
diff --git a/drivers/accel/ivpu/ivpu_drv.h b/drivers/accel/ivpu/ivpu_drv.h
index 9b24d6c..fbb22ea 100644
--- a/drivers/accel/ivpu/ivpu_drv.h
+++ b/drivers/accel/ivpu/ivpu_drv.h
@@ -13,8 +13,10 @@
 #include <drm/drm_print.h>
 
 #include <linux/hashtable.h>
+#include <linux/ktime.h>
 #include <linux/llist.h>
 #include <linux/pci.h>
+#include <linux/spinlock.h>
 #include <linux/xarray.h>
 #include <uapi/drm/ivpu_accel.h>
 
@@ -214,6 +216,10 @@ struct ivpu_file_priv {
 	u32 job_id_next;
 	struct xa_limit cmdq_limit;
 	u32 cmdq_id_next;
+	spinlock_t busy_lock; /* Protects active_jobs, busy_start_ts, busy_time */
+	unsigned int active_jobs;
+	ktime_t busy_start_ts;
+	ktime_t busy_time;
 	bool has_mmu_faults;
 	bool bound;
 	bool aborted;
diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 4624d7c..162d090 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -592,9 +592,26 @@ static struct ivpu_job *ivpu_job_remove_from_submitted_jobs(struct ivpu_device *
 	lockdep_assert_held(&vdev->submitted_jobs_lock);
 
 	job = xa_erase(&vdev->submitted_jobs_xa, job_id);
-	if (xa_empty(&vdev->submitted_jobs_xa) && job) {
-		vdev->busy_time = ktime_add(ktime_sub(ktime_get(), vdev->busy_start_ts),
-					    vdev->busy_time);
+	if (job) {
+		struct ivpu_file_priv *file_priv = job->file_priv;
+		ktime_t now;
+
+		spin_lock(&file_priv->busy_lock);
+		now = ktime_get();
+		if (job->busy_accounted) {
+			job->busy_accounted = false;
+			if (file_priv->active_jobs && --file_priv->active_jobs == 0) {
+				ktime_t elapsed = ktime_sub(now, file_priv->busy_start_ts);
+
+				file_priv->busy_time = ktime_add(elapsed, file_priv->busy_time);
+			}
+		}
+		spin_unlock(&file_priv->busy_lock);
+
+		if (xa_empty(&vdev->submitted_jobs_xa)) {
+			vdev->busy_time = ktime_add(ktime_sub(now, vdev->busy_start_ts),
+						    vdev->busy_time);
+		}
 	}
 
 	return job;
@@ -795,9 +812,18 @@ retry:
 		cmdq->jobq->header.head = cmdq->jobq->header.tail;
 		wmb(); /* Flush WC buffer for jobq header */
 	} else {
+		ktime_t now;
+
 		ivpu_cmdq_ring_db(vdev, cmdq);
+		spin_lock(&file_priv->busy_lock);
+		now = ktime_get();
+		if (file_priv->active_jobs++ == 0)
+			file_priv->busy_start_ts = now;
+		job->busy_accounted = true;
+		spin_unlock(&file_priv->busy_lock);
+
 		if (is_first_job)
-			vdev->busy_start_ts = ktime_get();
+			vdev->busy_start_ts = now;
 	}
 
 	trace_job("submit", job);
diff --git a/drivers/accel/ivpu/ivpu_job.h b/drivers/accel/ivpu/ivpu_job.h
index 6e32fea..4c41f55 100644
--- a/drivers/accel/ivpu/ivpu_job.h
+++ b/drivers/accel/ivpu/ivpu_job.h
@@ -57,6 +57,7 @@ struct ivpu_cmdq {
  * @job_status:          Status reported by firmware for this job
  * @primary_preempt_buf: Primary preemption buffer for job
  * @secondary_preempt_buf: Secondary preemption buffer for job (optional)
+ * @busy_accounted:      True if this job incremented file_priv->active_jobs
  * @bo_count:            Number of buffer objects associated with this job
  * @bos:                 Array of buffer objects used by the job (batch buffer is at index 0)
  */
@@ -72,6 +73,7 @@ struct ivpu_job {
 	u32 job_status;
 	struct ivpu_bo *primary_preempt_buf;
 	struct ivpu_bo *secondary_preempt_buf;
+	bool busy_accounted;
 	size_t bo_count;
 	struct ivpu_bo *bos[] __counted_by(bo_count);
 };

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-rfc-ivpu-fdinfo-engine-npu-fae238390331

Best regards,
--  
Evgenii Smirnov <for.e.smirnov@gmail.com>


