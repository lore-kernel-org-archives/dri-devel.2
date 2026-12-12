Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3895E606A684
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8ufNXIh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C0AF10EF07;
	Sat, 12 Dec 2026 00:34:44 +0000 (UTC)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B363610EF07
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 00:34:37 +0000 (UTC)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cdec7d572bdso127129a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797035677; x=1797640477; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
 b=X8ufNXIh1qXzNn/dlwb385rbzkiwQ5Zx90C/S9AUiWq4HxA4V+937PwVuyQsALduzP
 kU7M+lLB6nfAMX2IT8BMY4WHoSSTMx8/Gaws5Mwl4lgPVmXv+hc8VErxpoEExsTYzdNs
 6ySW8kVrM8Ir/xeyOa9RDBaoBIN3eT32v9D6gXfcR3O3kAmpxoZMTyl4o2CgAgBSm9WI
 bO9m87s+pmmHCmXWeZMzBVN3827mrYpU2ljHrz0agihyNiYyFeq2Z8aEURm5zA2U20L1
 ZfURmetQ+Nefsag5YcEihRVUEgPU5LmzGFvPsIhNtjIk7HLM9l7D9lGBWsN6hMG5/SUK
 wqtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797035677; x=1797640477;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
 b=mIBA9jnPxZKrQjdefDMxomDh+S6PGLhpy8hv6BgwZIQmXJC37qkrJ01WrlHWvWN2xf
 e9Xl8OQZaJH7BhbkJIzqMcfmnvG6hIYWRA/6T6ZfwGrUWvnHCs058ElnCPsy+SzGj4MF
 P35O1VzSjoqGajJOMfSifz/j/bcvuRk0OMgMAkxUBHsjWppnA4ywZSC1Ps/eSTI06kte
 yG74/fCJsSt5xx8/eLAAVBMgoGKn0ZHeGfZrPYYmxXnZNJtyqG0A6MzO76jAtSpF+yq8
 momEAcw/rsuhpPbdlw0x4uFcFFMZQQbFvYYT3LFpJmJzw90ExkdfvtGhorkBZ8MQ9xfF
 Qhcg==
X-Forwarded-Encrypted: i=1;
 AL+hErHnBcSU4Q/DKJUSY5NfaafpXkmqnNaHrxQrKfY/fQ3Nm4QFmwmAMB2eh1CtPkoKg4tJ5UbVFObfDfk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEo+lcKOm+XiDY6mu5M9KF+5Bqy9eHntErHpKLB+eIrw44zpelE
 k5hxThijjdk3nqvX5uYpllBJ2ovZQTs4cayFNAeKbJ74AwyOyuqx+XCZ
X-Gm-Gg: AZFdTZdUgLZ3vbkcjkrBQ8Py+s6vxSKxw0xAHrtfkVYxBWw3A38tM7yWNAzaIrbLnLN
 dpEBoPZyI/TKmnr9asfUEkFjVnBrcjLp6psv8W1MxLCveX0HL6yDlTUsdCgywMR6IqsWe0j/XHv
 ovr6du76eVgBd3zLsSVdXps0sgGWRwE8MlrhtjD+rqKHutiotShgGBYkHcTlADPe+9YfvPM80M+
 TG/PvTWW80DGEu+IPJ3dL5zzw/uWAY/zYvnIu7nsvQx5MFUlFwRLiM5IZz5pADcVEowWNp4I4Rr
 d8143OT0DKYekWhtb9N4+pvZmnJyJ/0EYGwEV3gnIpM5YJWqTNbHnzo1QDjDPRQOI7BmFzZd5Ly
 0OiPkQd9qEVqc/yf+8ECeDFolnc1F4hwuXizeBTCTiokREvs/b9SpsbcB/RRprZ2/EXLhj8rl+n
 orMObPDbArCxFsBcnbx7D7rrp9q2L5luAw7GvM9UgaGDr7DhhXA2+iM1uYOWNuXY5BMRtuew3TR
 WH8NWnsnK/qLbAZi2liA6wb4sb+WwMJNb44+IWtoOHwsVXxTUy+y7/lhCpitEO3qUgTpjEHc/Ih
 yXF7QT2DQOt9/kQDQAtjxWqaM7fGKClf6gyZge7BMToy8hvb/Col9i9TozhBIeHtbxF6Gy6c8Z5
 6CM0=
X-Received: by 2002:a05:6a00:3beb:b0:8a0:92ec:5f1c with SMTP id
 d2e1a72fcca58-8e893a79e1dmr3102194b3a.0.1797035677028; 
 Fri, 11 Dec 2026 16:34:37 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f2a3606dsm2714396b3a.54.2026.12.11.16.34.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 16:34:35 -0800 (PST)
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
Subject: [PATCH v7 1/4] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Sat, 12 Dec 2026 09:34:20 +0900
Message-ID: <20261212003423.999-2-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212003423.999-1-arpe1618@gmail.com>
References: <20261212003423.999-1-arpe1618@gmail.com>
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

msm_ioctl_vm_bind() updates the VMAs of the VM right away, and queues
the matching pgtable updates on the job, but the VM_BIND jobs of
different queues are not ordered against each other. If userspace does
not order them, a job can unmap a range before the job of another queue
that maps it has run. If nothing is mapped in the range at that point,
the unmap finds nothing mapped, and the map that runs after it leaves
pages mapped that no VMA tracks and that nothing keeps alive.

msm_iommu already returns an error when part of the range to unmap is
not mapped, but vm_unmap_op() ignores it. Return the error, and handle
it in msm_vma_job_run() like a failed map: skip the remaining maps of
the job and mark the VM unusable, after which SUBMIT and VM_BIND fail
with -EPIPE. Check and set vm->unusable under mmu_lock, which
serializes the pgtable updates of the VM, so that the maps of every job
that runs later are skipped, including a map that was queued before
the unmap but runs after it. msm_gem_vm_unusable() is also called
outside of the jobs, so set it under mmu_lock there as well.

This does not catch an unmap that runs while the range still holds the
pages of an older mapping, e.g. one whose own unmap is queued on a
third queue: that unmap succeeds, and so does the map that runs after
it.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214650@kernel.org
Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
Link: https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
Unchanged since v5, where it was reworked as Rob suggested. The
tracking of whether the map that an unmap undoes has been applied is
gone. v4 also marked the VM unusable when msm_ioctl_vm_bind() failed
after queuing pgtable updates, which that tracking required; that is
left out as well, so the ioctl error path is as in msm-next. The cover
letter lists what remains open.

VMAs that the shrinker unmapped are no longer marked mapped, so no unmap
is queued for them, and a VMA whose map has been applied is fully
mapped, as VM_BIND pgtables only use single-page granules. So the new
error should not trigger for userspace that orders its VM_BIND jobs.

 drivers/gpu/drm/msm/msm_gem_vma.c | 49 +++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index b31b0e4bb84b..9b641fae5f1e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -183,14 +183,18 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 	uint32_t nr_vm_logs;
 	int first;
 
+	guard(mutex)(&vm->mmu_lock);
+
+	/*
+	 * Set under mmu_lock, as msm_vma_job_run() checks it under mmu_lock
+	 * before it applies the maps of a job.
+	 */
 	vm->unusable = true;
 
 	/* Bail if no log, or empty log: */
 	if (!vm->log || !vm->log[0].op)
 		return;
 
-	mutex_lock(&vm->mmu_lock);
-
 	/*
 	 * log_idx is the next entry to overwrite, meaning it is the oldest, or
 	 * first, entry (other than the special case handled below where the
@@ -218,8 +222,6 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 		       e->op, e->queue_id, e->iova,
 		       e->iova + e->range);
 	}
-
-	mutex_unlock(&vm->mmu_lock);
 }
 
 static void
@@ -243,7 +245,7 @@ vm_log(struct msm_gem_vm *vm, const char *op, uint64_t iova, uint64_t range, int
 	vm->log_idx = (vm->log_idx + 1) & ((1 << vm->log_shift) - 1);
 }
 
-static void
+static int
 vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 {
 	const char *reason = op->reason;
@@ -253,7 +255,7 @@ vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 
 	vm_log(vm, reason, op->iova, op->range, op->queue_id);
 
-	vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
+	return vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
 }
 
 static int
@@ -718,13 +720,20 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
-	int ret = vm->unusable ? -EINVAL : 0;
+	int ret, err;
 
 	vm_dbg("");
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
 
+	/*
+	 * vm->unusable is checked and set under mmu_lock, which serializes the
+	 * pgtable updates of the VM, so that once it is set, the maps of every
+	 * job that runs later are skipped.
+	 */
+	ret = vm->unusable ? -EINVAL : 0;
+
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
@@ -740,7 +749,17 @@ msm_vma_job_run(struct drm_sched_job *_job)
 				ret = vm_map_op(vm, &op->map);
 			break;
 		case MSM_VM_OP_UNMAP:
-			vm_unmap_op(vm, &op->unmap);
+			/*
+			 * An unmap that finds part of its range not mapped
+			 * means that the pgtables no longer match the VM, e.g.
+			 * because it runs before the map that it undoes, which
+			 * userspace queued on another VM_BIND queue without
+			 * ordering the two.  Handle it like a failed map, so
+			 * that such a map is skipped when it runs.
+			 */
+			err = vm_unmap_op(vm, &op->unmap);
+			if (err && !ret)
+				ret = err;
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -748,13 +767,19 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		kfree(op);
 	}
 
-	vm->mmu->prealloc = NULL;
-	mutex_unlock(&vm->mmu_lock);
-
 	/*
 	 * We failed to perform at least _some_ of the pgtable updates, so
-	 * now the VM is in an undefined state.  Game over!
+	 * now the VM is in an undefined state.  Game over!  Mark it unusable
+	 * before dropping mmu_lock, so that the maps of the jobs that run
+	 * after this one are skipped.
 	 */
+	if (ret)
+		vm->unusable = true;
+
+	vm->mmu->prealloc = NULL;
+	mutex_unlock(&vm->mmu_lock);
+
+	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
 
-- 
2.43.0

