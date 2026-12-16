Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD1F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaQczpWd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62BA3112D4E;
	Thu, 17 Dec 2026 08:04:24 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46F1E112915
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:59:50 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-55f19d45cf4so20820341cf.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797429589; x=1798034389; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EXergXctv9vbOyKdqLHEVBbqXV9fl6FPxFKX8ORCsNU=;
 b=MaQczpWdnBFu9lUagYtDaafZ3Ctdthat6mGiAFV+oRPAlYXGZnR8C518sabzRpKXTH
 44Yk8xoixqBixnSwmwt1ZzTCMiRJycn8VCwke4kdNh92z+/R/PvY1G0d0JqMi/gVTnuy
 aiYl9YovD40QrkbN+tRW8J98K9smg7Ny5puR4J/s1TDPLLGoKL8ELoVmT37Ujf9Ra9kJ
 b39Ggizw5L3twRnHGAskPHIzJzNZ25T14a1FreL1yo3QNTbh0qVPrRdQnd50MzVIAgvW
 gKZMwBXVWaTa1nLj4lrD0kVQgyUJ6W5aSqzk/yIUjtcHcrbGQJbckA2WQZJBewpgKg4V
 OhGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429589; x=1798034389;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EXergXctv9vbOyKdqLHEVBbqXV9fl6FPxFKX8ORCsNU=;
 b=esuyze0V8sIN6CVC8SjseoWGJZCBAvz41BBrJLNpWx3qIdbbJRaEPPxn9AW2L7QkD7
 7Ay9nT8CPurxWnzppAerV19rjNXlHTubR6egbwgYsI0fl+hyEPpVTdnNDSMsMArBj5Df
 +6KQF94ON3df1Fyp/drIWIkFA56DgVhgpQ5A6PWWgiQZNh1wEvOso51r6ZuJm3n+tSTf
 pp+338nuTYCBAWd1oVHXroUi+p6CD5uZLRW2Y2tckZUCwL+2kXogfFkIKPGBqqSYrUbL
 QxZsVgnS/dwiUKMA4mbzV/ggJCHLCrC8gTHdFvvro/qB+AhZplflwULk1TaF6IPUwjFB
 vuoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHKoMYiou6CnpSwCu++2rJ7K76tIcXnQL8MXCjQLWNy6spokMQXWzOTvjO7W+Ia+3YsynBfeg/clHk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFY3XpoyIsJyrhFYSzEKTmrPa4mc4Cx6OU6mcAvy4pZTIwfG8hO
 xfXyPJcn48UEALQFRgNDywIgG2XxY47ijnTOjQllHSSdghCZOYM50w7eXgU5PnfpAPw9YQ==
X-Gm-Gg: AZFdTZd1b7olRZ+1CdkQv6HFT5+WSVS0gr4KA3QmksasPUlMiHgtBc1ONliuo6mDq6f
 x63PTJJlWXr5e/ib+t/O5t/oXSJgd/41G/fw9cKi43AUN3CSzqCZ0xqErt+A+qy1BW0KFn8OS5b
 tzS3UK4ZWxZP9+kO4964hGgUAkAajeS84m92iRAUSyqwe0lFTsBk58mMCVb8PKvOnaUp5XMEOKB
 r35k+A5nl3k/1ySXvI3r5WtHbQgoBq78B0jDP2rhULfFYKCgDYkEKjafXVMk25nLvFlARpmZ8Si
 V8t/Jfdz6V2TMGw5dGEJKJ7jqK+5toWLqcNaXfYafLOjcSuWSq/InI2JG8TaxGNWcAACAlUU8EQ
 LBV5yZORKfEjHD33tp4KitF2xIk3gTXTi+5eN1Wc18kJNoazh+XKtPRJVI+7FwffK1e1sOlOmXu
 ZqJ5fIuEWV0E72Zvu0q9flYsEPoIGu3DqWBRVvPmNZF9Sa8DIsC1jH2VSXwnMNmy7roAhiYBlwZ
 3oYF6WR7WkQoBbeWmnuwe7ypxF6A5UG/FiZbI7CNompNJ2Cd+RJjVlx4XpQ9uCjrc0Qu+haE7aF
 pa6m14uFB5H6SuLC0mR66rW8qt8GCPiHjmbG4PdADIyoTbt8ioHCVLFKD9rxXy8M8+fCTH0Vl7X
 QNuxHS/2wjs7kEnc1tdwrGyRoTpCv9pEE5V/IKKvcISVSAVZjxY3P2bvKXmd4tpfVZoXk3Q==
X-Received: by 2002:ac8:5fd6:0:b0:560:472f:591d with SMTP id
 d75a77b69052e-560472f5b96mr8753151cf.44.1797429588977; 
 Wed, 16 Dec 2026 05:59:48 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e08703asm19696581cf.5.2026.12.16.05.59.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:59:48 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH 3/3] drm/amdgpu: signal the jobs of a failed GPU recovery
Date: Wed, 16 Dec 2026 09:59:41 -0400
Message-ID: <20261216135941.1116114-4-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
References: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a GPU recovery fails after drm_sched_stop() and before the matching
drm_sched_start(), the jobs that drm_sched_stop() detached from their
hardware fences stay on pending_list with unsignaled finished fences.
Nothing signals them, so processes waiting on those fences do not return.
For example, amdgpu_vm_fini() waits without a timeout on vm->last_unlocked
and vm->last_tlb_flush, which can be such fences.

On the failure path, set reset_res to -ENODEV for every device of the
reset domain, then restart each scheduler that is still stopped with
-ENODEV. drm_sched_start() then completes the detached jobs with that
error through the normal path. The restart runs only on the failure path
(the "if (r)" at reset_unlock), and only for schedulers that
drm_sched_stop() left stopped. A scheduler that drm_sched_start() has
already restarted is not started again.

drm_sched_start() also resumes submission on those schedulers.
amdgpu_job_run() checks reset_res and completes a job submitted after the
failed recovery with -ENODEV, so the job is not run on the failed
hardware. Jobs skipped after a failed reset, including kernel jobs such as
buffer moves and page table updates, complete with -ENODEV without running.
The buffer contents and page tables those jobs would have written are not
updated.

Syncobj waits do not report fence errors, so userspace that waits through
syncobjs sees these jobs as completed. Only DRM_AMDGPU_WAIT_CS returns the
error.

Before the schedulers restart on a successful recovery,
amdgpu_device_sched_resume() clears reset_res. Without this, a job that
runs between the restart and the end of that recovery fails with -ENODEV.
The PCI error recovery path calls amdgpu_device_sched_resume() but does
not write reset_res at its end, so without the clearing, every job would
fail after a failed recovery followed by a successful PCI error recovery.

Testing: RHEL 9 backport of this series (5.14.0-741.29.1.el9_9), not
mainline, on a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with an RX 5700
XT dGPU. A test-only patch skipped the per-ring reset, so a full MODE2
reset ran and failed on the hardware (vcn_dec_0 ring test, -110).
With patches 2 and 3 (8 runs, 4 of them with patch 1), 67 jobs were
completed with -ENODEV, no second ring reset ran, and a manual
recovery through debugfs returned -110 at once. Without this patch
(patch 1, patch 2, or both; 12 runs), the timeout re-armed and a second
ring reset ran against the dead VCN. 8 of the 12 runs panicked after a
soft lockup in the reset worker; the other 4 left kworkers in D state,
with no job skipped. With all three patches, after a suspend to RAM and
a later successful recovery (see patch 1), a VA-API encode completed
normally (3 of 3).

The reset_res clearing in amdgpu_device_sched_resume() was tested only
with an injected failure status on healthy hardware: in a test window,
widened to 3000 ms, after the schedulers restarted in a successful
recovery that followed a failed one, 50 fences were emitted on sdma0
and no job was skipped. Without the clearing, reset_res was still -110
and 47 jobs were skipped. In an earlier run with the skip in
amdgpu_job_run() switched off, a job reached the dead encode ring after
a real failed reset, vcn_enc_0.0 timed out, and a second recovery also
failed (-110).

On v7.0 the change compiles with DRM_AMD_DC on and off; it was not run
there.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 56 ++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c    |  8 ++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 6ee158d9c..f76dcf1ea 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6403,8 +6403,22 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 			      bool   job_signaled)
 {
 	struct amdgpu_device *tmp_adev = NULL;
+	bool reset_failed = false;
 	int i, r = 0;
 
+	list_for_each_entry(tmp_adev, device_list, reset_list)
+		if (tmp_adev->asic_reset_res)
+			reset_failed = true;
+
+	/*
+	 * Clear reset_res before the schedulers restart. amdgpu_job_run() fails
+	 * new jobs while reset_res is set, so a successful recovery must clear
+	 * the error of an earlier failed one first.
+	 */
+	if (!reset_failed)
+		list_for_each_entry(tmp_adev, device_list, reset_list)
+			atomic_set(&tmp_adev->reset_domain->reset_res, 0);
+
 	/* Post ASIC reset for all devs .*/
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
 
@@ -6482,6 +6496,47 @@ static void amdgpu_device_display_reset_failed(struct list_head *device_list)
 #endif
 }
 
+/*
+ * A failed recovery returns after drm_sched_stop() and before the matching
+ * drm_sched_start(). The jobs detached by drm_sched_stop() keep unsignaled
+ * finished fences, and processes waiting on them do not return. Restart each
+ * scheduler that is still stopped with -ENODEV. drm_sched_start() then signals
+ * those jobs with that error and frees them.
+ *
+ * drm_sched_is_stopped() reports schedulers with submission paused. On this
+ * path those are the schedulers stopped by amdgpu_device_halt_activities().
+ * amdgpu_ring_sched_ready() is not used: the ring test in the reset path sets
+ * sched.ready, so the flag does not match the stop state. A scheduler that
+ * drm_sched_start() has already restarted reads as not stopped and is not
+ * started again. Called only from the failure path of
+ * amdgpu_device_gpu_recover().
+ */
+static void amdgpu_device_sched_reset_failed(struct list_head *device_list)
+{
+	struct amdgpu_device *tmp_adev = NULL;
+	int i;
+
+	/*
+	 * Mark the reset domain as failed before any scheduler is restarted:
+	 * amdgpu_job_run() then fails the jobs submitted from now on with
+	 * -ENODEV instead of running them on the failed device. The final
+	 * atomic_set() in amdgpu_device_gpu_recover() stores the real error.
+	 */
+	list_for_each_entry(tmp_adev, device_list, reset_list)
+		atomic_set(&tmp_adev->reset_domain->reset_res, -ENODEV);
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+			struct amdgpu_ring *ring = tmp_adev->rings[i];
+
+			if (!ring || !drm_sched_is_stopped(&ring->sched))
+				continue;
+
+			drm_sched_start(&ring->sched, -ENODEV);
+		}
+	}
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -6620,6 +6675,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r) {
 		amdgpu_device_clear_asic_reset_res(&device_list);
 		amdgpu_device_display_reset_failed(&device_list);
+		amdgpu_device_sched_reset_failed(&device_list);
 	}
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index d7c1ffbf7..9c099f63b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -442,6 +442,14 @@ static struct dma_fence *amdgpu_job_run(struct drm_sched_job *sched_job)
 	    (job->job_run_counter && job->gang_submit))
 		dma_fence_set_error(finished, -ECANCELED);
 
+	/*
+	 * The last GPU recovery of this reset domain failed: do not run the
+	 * job on the failed device. The error makes the skip below complete
+	 * the job at once.
+	 */
+	if (atomic_read(&adev->reset_domain->reset_res))
+		dma_fence_set_error(finished, -ENODEV);
+
 	if (finished->error < 0) {
 		dev_dbg(adev->dev, "Skip scheduling IBs in ring(%s)",
 			ring->name);
-- 
2.52.0

