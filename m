Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9219606A33B
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOrOCdVn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E37210E575;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com
 [209.85.222.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 774B310E470
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:52 +0000 (UTC)
Received: by mail-qk1-f177.google.com with SMTP id
 af79cd13be357-94f7bb4890dso241613085a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625371; x=1798230171; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aJ5vDBJhBhWPLegNhXQ729DdEcIrB8uGuL4U41Zr7qM=;
 b=uOrOCdVnM7bUHuvLCvvkp/CmRIDkzFZUgH+HK49eQC7HN3tHr/8nFXpD+S9kI+WNbI
 xgR4WRmmi8kCLdwLYd88JBDspgP3BmGxzt+Kp8VengPT5XcylBKU9Mv+d9+ykHR28Wis
 ROebajIZUq7Ft2age2Fnxfuge34n5FeVzlcN0WVGxjOQrn5mLo+/TERqIiMXFdDS1WKz
 Qn4GKB7DcNKAjSW0pmhpWxmYHY8e2Weda7ZunUZ2bs2/NflqYZts1UYxobkDkEdLHpQY
 xxyAXx0M7Qa+Rjiwh3vL7A0sMYAwy8ChXgJsvfIz71jHgJ8X2ohnWcjSW47e5Ox0D3LX
 TDXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625371; x=1798230171;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aJ5vDBJhBhWPLegNhXQ729DdEcIrB8uGuL4U41Zr7qM=;
 b=MqDK8xrDYdkqzkrTcrslszSBMticay8FI21uWvKsbr+FNMScBSbe4W2QnhTLWjd6xb
 lXCsgCCEMQtxLxINRtC3SPQ7wKTFwKhP1FARl9H+iLNJiv3kXv5HATb0gT6mitdA075p
 EqkQfNdKvP2FSs8xpsPXSWjy2WaV79em5L5Vh03EyV+IJzkeSdZ2MIPbJEgUheegnWmc
 FZ9Nj//0I3k3EQZjTa8aZRR0dOl0qv3fscD9jd2QWM0DG++jpH+0rb3aWk6B9mT8L4Ba
 2A1TquqaVMxX1zZaBMvHYXix2ToQOGdqc3Knli4Q3yHZh+pa4DlUd83vW+xejgjgJkpX
 GF9g==
X-Forwarded-Encrypted: i=1;
 AL+hErFLRM/iqXwKEY1H5Pi0K5t8SqYlYMs8w+rdywB0OycGfXJVKWF+/xSOa11My0uPiMOXtndA0MBmJ9M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHBIW5as6aQE3VsfGRhgaY6ebw8acZlj9QqZHbktQjwU4TPKxc
 +7bBVLXvHPqABAwAZYLe/aiu+akIZy/J4/q3OSFeJwjMhxgqKffVtU5O
X-Gm-Gg: AZFdTZeNmd1RV673e4enJXNix+aOWcHf6Yycxe9K7LW5JpWbjVzExchJBaNneXyHPjZ
 qGTfjHB0/OO+KX1nfTXE/22KNzA0cSjuwCjBS2B/9nmSNzOrOSWHljAv4kM9XZrhsBx9wrY9lu9
 pPuG69NYcuy3pbnjOBbllXDPnOcMXGO3S8k6RuqognyNOVn47RozxbFNbWaMd4NbXwJ0HnChNjz
 g7EhtUvEZ0Vw6C4cRs2l2z4oviKMwMRnqg9rhwUnugIKR+9czdbkA/OptjEUYb6yy8BH8nT58NP
 oqfw1ZVrT0bKhD1IKFicn5A5ZhvbQz/KhTnOtV6WOHEmpRKWB++vErCfC5hxX44+TteaXkBpnmc
 nvWFBK2Ol8Y1aqkHo0HPShm3iO9vZvB1j9v+zWlcvLpsT3AoUfgdZKGj8IBrJ3imq5/DE+SNUY+
 H7cOPFNi6qmAZMqxBwO+y8zZXBHLCWhpqlxNyoPM2yFr6FdEHtH6t4aRy8oep3dH5K2jGrw721d
 ETw2RzrXv84mvBu8J95r1T91fdb/FJo7HLkeivNdDb0TLAnKbtKtUKlzRJX3xsmiANwDd2Bg3ch
 uSBdAkhqLhGUoGbqYbIqYQSKcMf9+gM0G2eRyMkoaN9oJl6oilxT8TofDQPDA2yw3LIoQWr70Eb
 expmta4UdiPf1l4kr+V6O4j19TNOWRMGGvMgZI56oI7ismzqvdWNLyFnm26uXfPG2PnEgdCQ=
X-Received: by 2002:a05:620a:a8c3:20b0:94d:1827:bf86 with SMTP id
 af79cd13be357-94f129af5a1mr910438985a.48.1797625371201; 
 Fri, 18 Dec 2026 12:22:51 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:50 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 5/5] drm/amdgpu: restart the schedulers of a failed GPU
 recovery
Date: Fri, 18 Dec 2026 16:22:32 -0400
Message-ID: <20261218202232.1584120-6-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_halt_activities() stops the scheduler of every ready ring
with drm_sched_wqueue_stop() before the reset.
amdgpu_device_sched_resume() starts them again. When the ASIC reset or
the reinitialization fails, amdgpu_device_gpu_recover() goes to
reset_unlock and amdgpu_device_sched_resume() does not run, so the
schedulers stay stopped.

The fences of the jobs that were queued on these schedulers then never
signal, and processes that wait for them do not return. The finished
jobs of a stopped scheduler are not freed, and drm_sched_job_timedout()
puts the timed-out job back on the pending list, so the timeout fires
again for a job that the reset already completed. Before commit
11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover"), a
failed ASIC reset fell through to the scheduler restart.

On the failure path, start the schedulers that the recovery stopped.
The previous patch stores the failure in reset_res first, so user jobs
complete with -ENODEV instead of running. Kernel jobs run on rings that
are ready. On a ring that is not ready, amdgpu_ib_schedule() rejects
every job, and the fence signals with an error. For the rings that
serve TTM buffer moves and clears (mman.buffer_funcs_scheds) or VM page
table updates (vm_manager.vm_pte_scheds), that would let TTM and the VM
code take memory operations that never ran as done: stale VRAM handed
out as cleared, or pages freed while page table entries still point at
them. These rings are not started while they are not ready, and their
jobs stay pending until a recovery makes the ring ready again. Other
rings that are not ready (VCN, JPEG, GFX, compute) are started: their
jobs are user jobs, which are skipped, or ring and IB tests.

The barrier before the restart orders the reset_res store before the
write of pause_submit in drm_sched_wqueue_start(). A run_job work item
queued on another CPU by drm_sched_wakeup(), which reads pause_submit
before it calls queue_work(), then also sees the store.

A failed reset can leave a ring not ready, for example after a failed
ring test. Such a ring is skipped by the stop and start loops of the
next recovery. A new flag, sched_stopped_for_reset, marks the rings that
the recovery stopped. The halt and resume of later recoveries also stop
and start rings that keep the flag, and the flag is cleared only when the
ring is ready again. Without it, a ring whose test failed in one
recovery would stay stopped after the next one, even if that one
succeeds, and on the next failure it would not be stopped before the
reset. Rings that a per-ring or engine reset left stopped and not ready,
outside a full recovery, are not flagged and are not changed.

Note for backports: the Fixes tag names the commit that removed the
restart, but this patch depends on the previous one, which keeps user
work off the failed device. Without it, the restarted schedulers would
run user jobs on hardware that did not come back. Kernels up to v7.0 also
stop the schedulers with drm_sched_stop(), which detaches the pending
jobs, and need drm_sched_start() instead. The patch does not apply to
them as is.

Testing: the series was tested as a backport to RHEL 9
(5.14.0-741.29.1.el9_9), not on mainline or amd-staging, on a Ryzen 5
7600X (Raphael iGPU, VCN 3.1.2), single runs. 5.14 stops the schedulers
with drm_sched_stop(), so the backport restarts with
drm_sched_start(sched, -ENODEV) and keeps stop and start paired per
ring. On a ring kept stopped, the jobs that were on the hardware stay
pending there instead of being force-completed. The
drm_sched_wqueue_start() restart and the force-completed fences of this
version were not exercised. Results:

 - Real MODE2 failure (per-ring reset skipped by a test-only patch):
   one recovery, no second ring reset, no lockup.
 - vcn_dec_0 marked not ready by a test-only patch before an injected
   failure: decoding worked after each of the next two successful
   recoveries.
 - sdma0, the TTM buffer and VM page table ring on this iGPU, marked not
   ready the same way: no job was scheduled on sdma0 or completed
   without running, and the next successful recovery brought it back. A
   running encode client blocked until then.

Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 85 +++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  8 ++
 2 files changed, 90 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 0453a5e80..d65d36e48 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5644,6 +5644,45 @@ static void amdgpu_device_recovery_put_reset_lock(struct amdgpu_device *adev,
 	amdgpu_device_unlock_reset_domain(tmp_adev->reset_domain);
 }
 
+/*
+ * The schedulers that a GPU recovery stops and starts again: those of ready
+ * rings, and those that an earlier recovery stopped while the ring is not
+ * ready (see amdgpu_ring.sched_stopped_for_reset).
+ */
+static bool amdgpu_device_ring_sched_for_reset(struct amdgpu_ring *ring)
+{
+	if (amdgpu_ring_sched_ready(ring))
+		return true;
+
+	return ring && !ring->no_scheduler && ring->sched_stopped_for_reset;
+}
+
+/*
+ * A ring that is not ready and that serves TTM buffer moves and clears or VM
+ * page table updates stays stopped. amdgpu_ib_schedule() rejects its jobs, so
+ * their fences would signal with an error, and TTM and the VM code would take
+ * a move, clear or page table update that never ran as done. Its jobs stay
+ * pending until a recovery makes the ring ready again.
+ */
+static bool amdgpu_device_ring_keep_stopped(struct amdgpu_ring *ring)
+{
+	struct amdgpu_device *adev = ring->adev;
+	unsigned int i;
+
+	if (amdgpu_ring_sched_ready(ring))
+		return false;
+
+	for (i = 0; i < adev->mman.num_buffer_funcs_scheds; i++)
+		if (adev->mman.buffer_funcs_scheds[i] == &ring->sched)
+			return true;
+
+	for (i = 0; i < adev->vm_manager.vm_pte_num_scheds; i++)
+		if (adev->vm_manager.vm_pte_scheds[i] == &ring->sched)
+			return true;
+
+	return false;
+}
+
 static void amdgpu_device_halt_activities(struct amdgpu_device *adev,
 					  struct amdgpu_job *job,
 					  struct amdgpu_reset_context *reset_context,
@@ -5659,10 +5698,11 @@ static void amdgpu_device_halt_activities(struct amdgpu_device *adev,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
-			if (!amdgpu_ring_sched_ready(ring))
+			if (!amdgpu_device_ring_sched_for_reset(ring))
 				continue;
 
 			drm_sched_wqueue_stop(&ring->sched);
+			ring->sched_stopped_for_reset = true;
 
 			if (need_emergency_restart)
 				amdgpu_job_stop_all_jobs_on_sched(&ring->sched);
@@ -5823,10 +5863,13 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
-			if (!amdgpu_ring_sched_ready(ring))
+			if (!amdgpu_device_ring_sched_for_reset(ring) ||
+			    amdgpu_device_ring_keep_stopped(ring))
 				continue;
 
 			drm_sched_wqueue_start(&ring->sched);
+			if (amdgpu_ring_sched_ready(ring))
+				ring->sched_stopped_for_reset = false;
 		}
 
 		if (!drm_drv_uses_atomic_modeset(adev_to_drm(tmp_adev)) && !job_signaled)
@@ -5888,6 +5931,40 @@ static void amdgpu_device_display_reset_failed(struct list_head *device_list)
 #endif
 }
 
+/*
+ * A failed recovery returns without restarting the schedulers that
+ * amdgpu_device_halt_activities() stopped. Jobs queued on them never run and
+ * their fences never signal, so processes waiting on them do not return.
+ * Finished jobs are not freed, and the timed-out job that
+ * drm_sched_job_timedout() puts back on the pending list keeps the timeout
+ * armed. Start the stopped schedulers again, including those whose ring is
+ * no longer ready, except the memory management rings that
+ * amdgpu_device_ring_keep_stopped() keeps stopped. The caller has stored the
+ * failure in reset_res, so amdgpu_job_run() does not run user jobs on the
+ * device.
+ */
+static void amdgpu_device_sched_reset_failed(struct list_head *device_list)
+{
+	struct amdgpu_device *tmp_adev = NULL;
+	int i;
+
+	/* Order the reset_res store, see amdgpu_device_sched_resume() */
+	smp_wmb();
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+			struct amdgpu_ring *ring = tmp_adev->rings[i];
+
+			if (!ring || ring->no_scheduler ||
+			    !ring->sched_stopped_for_reset ||
+			    amdgpu_device_ring_keep_stopped(ring))
+				continue;
+
+			drm_sched_wqueue_start(&ring->sched);
+		}
+	}
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -6056,8 +6133,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	 */
 	if (r || !(job_signaled || need_emergency_restart))
 		atomic_set(&adev->reset_domain->reset_res, r);
-	if (r)
+	if (r) {
 		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
+		amdgpu_device_sched_reset_failed(&device_list);
+	}
 	amdgpu_device_display_reset_failed(&device_list);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 6224a9f94..01702ab6b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -312,6 +312,14 @@ struct amdgpu_ring {
 	uint32_t		*ring_backup;
 	unsigned int		ring_backup_entries_to_copy;
 	bool			reemit;
+	/*
+	 * Set when amdgpu_device_halt_activities() stops the scheduler for a
+	 * GPU recovery, cleared when a successful recovery starts it again
+	 * while the ring is ready. A ring that is not ready keeps the flag, so
+	 * that every later recovery stops it before the reset and starts it
+	 * again afterwards.
+	 */
+	bool			sched_stopped_for_reset;
 	struct amdgpu_fence	*guilty_fence;
 	unsigned		rptr_offs;
 	u64			rptr_gpu_addr;
-- 
2.52.1

