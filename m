Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E875606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbp9vpk6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FAB810E63D;
	Sun, 13 Dec 2026 12:31:56 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A4B210E22F
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:31:49 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f0b8a221acso3857165ad.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797165109; x=1797769909; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=py1UzRufrmdUx8B/Tj+b6LD6REjYhdWOjf9XAgYcqL8=;
 b=dbp9vpk6sJcWZ2/pRJKfAidaNy3VAXnpcXRxXdF7X+Sd678bUR0NSwkMg2PjdwZmp8
 vU/iw4ScqVwuAJFOS/oR1y9lKUyxzGN0U7ju0PsM99n8D3qX+NgqIjr6/UC2Zd35hYzY
 Dlg+5LzcJEUVTRY7HZb9lPzRgS4szzFhEV2RDJ2mqhPIZdr3q5tCz6aEEMjXcQotpwXH
 plaHa9Pr3F/4ZJh0BsENjZRF+b6qvsFPym4fKLeTSv3B8nDT5l7Pjob0dov684YWxw2+
 miTT4dOYippQlHdLI7v2T8RpSR9+AhxOdGEYWyswklyiQrfsQGj34AEvX2h0fFf76zez
 xBPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797165109; x=1797769909;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=py1UzRufrmdUx8B/Tj+b6LD6REjYhdWOjf9XAgYcqL8=;
 b=sji9ux8F727yEi+TRcI8pzD0njhgbHTDh6cV5yiDPgC22oHHl9B1yt+yMa/x8yRE7k
 Yyz9KLXtNiJfX5+K6yqd7NfLHs+PdL7qGXEbzvKvIn9NbyioYjmd8YwoxF2X1UyeLVAp
 uD7ajtKKwCeCefTqHutsmP/1Q9KhQyC2NmQGUmeQFott2936o/ELeO1qadRjle5JPfti
 BsBQqml2frp9RoAZt7ejLk1OFH8q1NS6f5ye5ljF6jAGDy4Ch6MGBnEVPV+9FQDT6URe
 Lkz2us20YDpsiCr+TBwXhU29d9hGLOZZFbH2lqnuX2IRV/dOSJO7AF0XXhwQFjXoUIax
 Raqw==
X-Forwarded-Encrypted: i=1;
 AL+hErEGIQB9nwaXQTSCQYGmhNlWtF/1B1/t/c0GDdP2VRwIuVMgi3otq/y4Bgzyz64KkVGctVKgsyl3kTY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGQQIPAv7kp6aC1sv4/PlhOkL6hy8nTo/1BsNt/OUHRPyZ0MzcV
 FTb+e3LxXYyplXagUZr4VoH/YZbW8wimNelx4o+bebLsWd3SDnm74OeX
X-Gm-Gg: AZFdTZfHy3ya0MOm8qY6PZgx3QKvzjeFU0jee688qmqCNvucrBCSSYTIj8KCvTf8rDP
 fq5IuooQp2JDsVovDXwtVmCHxEAQ9gu2Z50Icb/GChkKR5+fzdVwM+zhlRZLajnjv5V1FRiDzT/
 J4GN27YDMhhZS0xwKd4s+2RMmKZquKGSpL+ly5daBydSodsCODeO7w2mdnubXzDBAF8X4Ang74u
 YcBvDt2TSiGyFkne7BKXVodXGAwSdlR4b5Y9aSsfNbyXe+EROPFWc3Pvjjf+dqmVX0VaG56iysb
 PkZ9uWESot26Q6iELqbQCOyJLbBgRkgC2a4pE02IN/kpv7pDTfdeCOhaLfpRdPXUAjYF/cqlqbm
 C5na+GP5krDUaHnF8VbKGGulZR0u0pE3WmSoesJA0FHtd2AW6vUiorpIgr7RhQq/U0dd4NqGrQV
 VycDXhlL7N9Mk7YeN3sUqkX5RGPLhy+0wPRqnmz8CnCyRlNvRGsrZrHiqEJK81umD13BqypHEf+
 aTPRigyM58SXHHihcLgom1ZxHOL9jMG4KDQ2i6p0mJkFzro3kkfwihcumi0XJep+FY9YwbbtK0X
 EIXPwCoXkqXCgYbV7+bpHY4oc6/1BPo2ShOfCqE7mQGxN0pLPj/SBWt83QO9dsCFoYgRW/ogBOY
 zLt0=
X-Received: by 2002:a17:90b:3c09:b0:3ab:a188:b898 with SMTP id
 98e67ed59e1d1-3b8c939a39amr10483782a91.2.1797165108824; 
 Sun, 13 Dec 2026 04:31:48 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:31:48 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v9 2/7] drm/msm: Release the pins and ops of a killed VM_BIND
 job
Date: Sun, 13 Dec 2026 21:31:25 +0900
Message-ID: <20261213123131.1149-3-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_vma_job_run() applies the pgtable updates that vm_bind_job_prepare()
queued for a VM_BIND job, drops the GEM object references that
vm_op_enqueue() took for them, and unpins the BOs of the job. When the
entity of a job is killed, e.g. on SIGKILL while the process exits, the
scheduler frees the job without running it. msm_vma_job_free() then
frees the queued ops without applying them and without dropping their
references, and leaves the BOs pinned. Besides the leaks, the VM no
longer matches its pgtables: for example, the pages of a VMA that was
unmapped from the VM are still mapped.

The scheduler only frees a killed job once its dependencies have
signalled and the job queued before it on the same entity has run or
been killed, so the jobs that it depends on, and those queued before it
on its entity, have run and applied their updates by then, unless they
were killed themselves. In msm_vma_job_free(), apply the queued updates
the way msm_vma_job_run() does on error: skip the maps, but apply the
unmaps, so that the references that the ops hold are only dropped once
their pages are unmapped, and mark the VM unusable. Killed jobs can be
freed concurrently, but as they only unmap, their order does not
matter. If one of the unmaps comes before the map it undoes, which a
job of another queue has not applied yet, that map is skipped, as the
killed job marks the VM unusable under mmu_lock before it drops the
lock. Move that part of msm_vma_job_run() into a helper for this. Also
clear bos_pinned once msm_vma_job_run() has unpinned the BOs, as
msm_job_run() does for submits, and unpin the BOs of a job that still
has them pinned, taking the object lock, as the job's fence does not
keep them busy anymore.

The scheduler signals the fence of a killed job before it frees the
job, so a job that waits for it can apply its updates first. A map into
a range that the killed job still has to unmap then fails, as the pages
are still mapped, and marks the VM unusable.

msm_ioctl_vm_bind() frees the job when the ioctl fails, without waiting
for its dependencies or the previous jobs of its queue, so the queued
updates of such a job must not be applied. Move the freeing itself
into vm_bind_job_free(), and call that directly from there.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214234@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
Unchanged since v7, which no longer called msm_gem_vm_unusable() after
vm_bind_job_apply_ops(job, -ECANCELED), as that already marks the VM
unusable under mmu_lock. So the VM log, if enabled, is no longer dumped
for killed jobs, which are not failed pgtable updates.

At commit 2e6a8a1fe2b2, msm_vma_job_run() still unpinned the BOs under
the object lock, and msm_gem_vm_unusable() did not exist yet, so older
stable trees need an adapted backport.

Julius Bairaktaris' "drm/msm: Keep objects of queued VM_BIND unmaps
busy", now in msm-next, keeps the objects of queued unmaps busy with
the job's fence. For a killed job, the scheduler signals that fence
before it calls free_job(), so these objects are no longer busy for the
short time until this patch applies the unmaps. Patch 5 keeps them
pinned until then. Without this patch, the unmaps of a killed job are
never applied.

Not addressed here, as before this patch:
- The error path of msm_ioctl_vm_bind() still frees the queued ops of a
  failed job without applying them or dropping their references. Their
  unmaps could only be applied after the job's dependencies and the
  previous jobs of its queue, i.e. by queuing the job anyway.
- The issues in the error handling of vm_bind_job_prepare() that
  Sashiko listed for v2: a VMA left in the VM when vm_op_enqueue()
  fails, which a later remap of a MAP_NULL area turns into a NULL
  dereference, and the vm_bo reference in msm_gem_vm_sm_step_remap().

 drivers/gpu/drm/msm/msm_gem_vma.c | 94 ++++++++++++++++++++++++++-----
 1 file changed, 81 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 9b641fae5f1e..27aaabf8bb83 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -713,16 +713,17 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
 	.sm_step_unmap = msm_gem_vm_sm_step_unmap,
 };
 
-static struct dma_fence *
-msm_vma_job_run(struct drm_sched_job *_job)
+/*
+ * Apply the pgtable updates queued for a job, and drop the references that
+ * the ops hold.  If ret is an error, or one occurs, the remaining maps are
+ * skipped, but the unmaps are still applied, as the pages they unmap must
+ * not be freed while they are still mapped.
+ */
+static int
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
-	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
-	struct drm_gem_object *obj;
-	int ret, err;
-
-	vm_dbg("");
+	int err;
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
@@ -732,7 +733,8 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	 * pgtable updates of the VM, so that once it is set, the maps of every
 	 * job that runs later are skipped.
 	 */
-	ret = vm->unusable ? -EINVAL : 0;
+	if (vm->unusable && !ret)
+		ret = -EINVAL;
 
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
@@ -779,6 +781,21 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	vm->mmu->prealloc = NULL;
 	mutex_unlock(&vm->mmu_lock);
 
+	return ret;
+}
+
+static struct dma_fence *
+msm_vma_job_run(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+	struct drm_device *dev = job->vm->drm;
+	struct drm_gem_object *obj;
+	int ret;
+
+	vm_dbg("");
+
+	ret = vm_bind_job_apply_ops(job, 0);
+
 	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
@@ -789,16 +806,23 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	job->bos_pinned = false;
+
 	mutex_unlock(&dev->gem_lru_mutex);
 
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
+/*
+ * Free a job, whether it ran or not.  Ops that are still queued are freed
+ * without being applied.  Their object references are not dropped, as the
+ * pages of their unmaps may still be mapped, but note that this does not
+ * keep the shrinker from purging or evicting those objects.
+ */
 static void
-msm_vma_job_free(struct drm_sched_job *_job)
+vm_bind_job_free(struct msm_vm_bind_job *job)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
 
@@ -806,7 +830,20 @@ msm_vma_job_free(struct drm_sched_job *_job)
 
 	atomic_sub(job->prealloc.count, &vm->prealloc_throttle.in_flight);
 
-	drm_sched_job_cleanup(_job);
+	drm_sched_job_cleanup(&job->base);
+
+	/*
+	 * A job that was killed before it ran still has its BOs pinned.  The
+	 * job's fence does not keep them busy anymore, so take the object lock
+	 * to unpin them.
+	 */
+	if (job->bos_pinned) {
+		job_foreach_bo(obj, job) {
+			msm_gem_lock(obj);
+			msm_gem_unpin_locked(obj);
+			msm_gem_unlock(obj);
+		}
+	}
 
 	job_foreach_bo (obj, job)
 		drm_gem_object_put(obj);
@@ -832,6 +869,32 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	kfree(job);
 }
 
+static void
+msm_vma_job_free(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+
+	/*
+	 * A job that the scheduler frees without having run it was killed,
+	 * e.g. because its entity was destroyed.  Its queued updates were
+	 * already applied to the VM's address space, but not to its pgtables.
+	 * The scheduler has waited for the job's dependencies, and for the job
+	 * before it on the entity to run or be killed, so apply its unmaps now,
+	 * before the references to the unmapped objects are dropped.  This
+	 * also gives up on the VM, as its maps are skipped.  Killed jobs only
+	 * unmap, so the order in which they are freed does not matter.
+	 *
+	 * The scheduler signals the fence of a killed job before it frees the
+	 * job, so a job that waits for it can apply its updates first.  A map
+	 * into a range that this job still has to unmap then fails, and marks
+	 * the VM unusable.
+	 */
+	if (!list_empty(&job->vm_ops))
+		vm_bind_job_apply_ops(job, -ECANCELED);
+
+	vm_bind_job_free(job);
+}
+
 static const struct drm_sched_backend_ops msm_vm_bind_ops = {
 	.run_job = msm_vma_job_run,
 	.free_job = msm_vma_job_free
@@ -1672,8 +1735,13 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	}
 
 	if (!IS_ERR_OR_NULL(job)) {
+		/*
+		 * Not msm_vma_job_free(): the job's dependencies and the
+		 * previous jobs of the queue may not have completed, so its
+		 * queued updates must not be applied here.
+		 */
 		if (ret)
-			msm_vma_job_free(&job->base);
+			vm_bind_job_free(job);
 	} else {
 		/*
 		 * If the submit hasn't yet taken ownership of the queue
-- 
2.43.0

