Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F008606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPNn9ny7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3A7B1134D1;
	Fri, 11 Dec 2026 15:47:16 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF6201134E1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:47:10 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1b3ae17c535so60520c88.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797004030; x=1797608830; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sQlY6mmZnqs+bOZ6dwNScHIeqnptHiHljlHDz6UpCZo=;
 b=zPNn9ny7Pj8sS7SoGH1EZbvoBvbj90EqKnIaLVsmfZHo5N/IThTSmO459hNXhd8sMk
 2ZEjcsOZSXR/ZtPMJAJQuICAxO6jToGhgWKWnnIiV1cX+xBPjrIef883TO0o8MZZGq5M
 oqWXwU2eRU/0dtVoJJzE3ccJE0/HR48zFN8J3axCuJy6f+Fp37Yn3RHPCX8NbQJdJIWQ
 6KhTV6BfT7U/LqEPFY5hxU2CiqPNFd7FqCUNCSBnKiNp53ML8bpm7evFPwOvdJyexGX7
 bVg0qm5HqAZnlEIVPGx2AJHViK3H2rE07+HBmV4XSknlKpVEN0YILMJiPTpUYHpcgdLT
 cG1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797004030; x=1797608830;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sQlY6mmZnqs+bOZ6dwNScHIeqnptHiHljlHDz6UpCZo=;
 b=u7YIVK2z2as0E2aPQl96e3gYCqzMTKEd+OKPzzxBTgk5hzzJTsKjh/UNGX6W9DiMWT
 xtESUojaYQe4GgnjvHFSqZ8KIiVeLQlRvaQI1qJ1G2alzpg9aqQJQ0rvwzSgBavWU7za
 4JkGn9KU52eNDWFTeJVgrzaPOmW7WncCH3msqnDFH8NjRvbXugy+dG5BWTa2GItZzGBw
 Z4iJts8aRZfiK4GOJy17Byig8KNNbl8J7irhuRLOY/oGrN3jNdLU3/5MrFViASip5/vk
 //kg83pKclmX3t5LUDoNRyD5iuw4zZctHGUlVrzxAhSJufaJvExVNfwqpEscZgLbMJYn
 qvuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHiKHvpc9xrvYEfSaeX+PUaxfxQYMU0qfBmvXCgd7sr1XomkvmAGP0F5IPUD1vJi+1M1Nh5e2GRCg8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/CRCtnfG1zjjP2kDAvHn60vRHi8fLEfSP8tMhgcIsv+4dfVlRS
 18MXPDe99sn2TTcUkCq6k1JW3P6TiVyp0ymlk/4kxwELwOSVwnv8LTe4oFtBRw==
X-Gm-Gg: AZFdTZetVXyixjDpQYIEC76yr6g3mpItQngaaS76+qHirF6oIgN1LfL7oxfNSqh7WYS
 yqjIuq61e6fCH34ITYQkbqUDsdyJaMeAt+/qSebwetwl2YLyPmbhV/c5nXdh78rU1XPgaf5crXc
 rKnUwdYAAvUoKA534a2Pzuh0KFRpuygaGg7YNhGo/7eOzBuzuoDNm98Oc/tV9g6HToiHzvEvUs0
 b2hDQy+h/9wDAWx5Qz/Ig82EM94rTy6fiV6acnD5L5x0ZMj2bAqKQUx/rOW9HAsx0msLDDCxh1g
 23XjQCaqvDSfjTNGW5ZgPHcTv1sHyelWB8wyHnaIgZO2ZAtnR/ncUqw4RueG17y+NjIRyGJctLi
 W+xUKBCtaopAGJYHvvY5tG7BSneUdpZs1L5RfJ66GiDnti5iHkIxzmu6jfKd10fkm2NXZRjJ8pJ
 GSlOUNf6sWJ+2wm2lvJ/br/G4QnyYE6ch1vbOKEvUAJxmUKnD06IN3TKSpIf4Q8QGxnDcfKRxGy
 gDwgrk0pCl1DH9oCV4I8SkiUjm3/2RF0HEebJO5FCqoZWDriNboTNHklQGrA7pj1/lUSa33QkK2
 zyKGn2eslxgbzjRlMkaevoqPVQ0iU93z28ameRTgknetrB3Gq4iBGWAFGvbOWOf2/wVy7lFYRI+
 bG4Ua
X-Received: by 2002:a05:701a:ccc6:10b0:1b5:9c14:80ac with SMTP id
 a92af1059eb24-1b614d83777mr4387410c88.2.1797004029893; 
 Fri, 11 Dec 2026 07:47:09 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.47.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:47:09 -0800 (PST)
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
Subject: [PATCH v6 3/4] drm/msm: Keep the objects of queued VM_BIND unmaps
 pinned
Date: Sat, 12 Dec 2026 00:46:48 +0900
Message-ID: <20261211154649.1780-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211154649.1780-1-arpe1618@gmail.com>
References: <20261211154649.1780-1-arpe1618@gmail.com>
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

When vm_bind_job_prepare() queues an unmap, it closes the VMA right
away, so the shrinker no longer sees that mapping when it purges or
evicts the object, and only the job removes those pages from the
pgtables. Commit dca2f1b25860 ("drm/msm: Keep objects of queued VM_BIND
unmaps busy") adds the job's fence to the object to keep the shrinker
away until then. When the entity of the job is killed, though, e.g. on
SIGKILL while the process exits, the scheduler signals that fence
before it frees the job, and msm_vma_job_free() applies the unmaps only
then, since the previous patch. In between, the object is neither busy
nor pinned, so the shrinker can purge or evict it while its pages are
still mapped.

Pin the object when its unmap is queued, and unpin it once the unmap
has been applied: in msm_vma_job_run() along with the BOs of the job,
and for a killed job in msm_vma_job_free(), taking the object lock as
vm_bind_job_free() does for the BOs. vm_bind_job_apply_ops() hands the
ops of the unmapped objects back for this, as it runs under mmu_lock.
When the ioctl fails after queuing unmaps, it frees the job without
applying them, and leaves their object references in place, as their
pages may still be mapped. The objects now stay pinned as well, so that
the shrinker cannot free those pages either.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v6.

vm_op_enqueue() runs with the objects of the unmapped VMAs locked, as
vm_bind_job_lock_objects() locks them through
drm_gpuvm_sm_{map,unmap}_exec_lock(), and the fence slot reserved there
already relies on that. An unmap is only queued for a VMA that is
marked mapped, and the shrinker clears that mark when it unmaps a VMA
before dropping the pages, so a pinned object is resident.

For a job that runs, the pin overlaps with the fence of dca2f1b25860
("drm/msm: Keep objects of queued VM_BIND unmaps busy"), which is in
msm-next with a stable tag, and this applies on top of it.

 drivers/gpu/drm/msm/msm_gem_vma.c | 79 +++++++++++++++++++++++++++----
 1 file changed, 69 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 46f91a426882..5849e19741d4 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -496,6 +496,22 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 	if (op->obj)
 		drm_gem_object_get(op->obj);
 
+	/*
+	 * The VMA of an unmapped object is closed right after this, so the
+	 * shrinker can no longer remove these pages from the pgtables.  The
+	 * job's fence keeps the object busy until the job runs, but the
+	 * scheduler signals the fence of a killed job before the job is freed
+	 * and its unmaps are applied.  So keep the object pinned until its
+	 * unmap is applied, see vm_bind_job_apply_ops().
+	 */
+	if (op->op == MSM_VM_OP_UNMAP && op->obj) {
+		struct drm_device *dev = arg->job->vm->drm;
+
+		mutex_lock(&dev->gem_lru_mutex);
+		msm_gem_pin_obj_locked(op->obj);
+		mutex_unlock(&dev->gem_lru_mutex);
+	}
+
 	return 0;
 }
 
@@ -717,10 +733,13 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
  * Apply the pgtable updates queued for a job, and drop the references that
  * the ops hold.  If ret is an error, or one occurs, the remaining maps are
  * skipped, but the unmaps are still applied, as the pages they unmap must
- * not be freed while they are still mapped.
+ * not be freed while they are still mapped.  The ops that unmapped objects
+ * are moved to @unmapped instead, for the caller to unpin those objects once
+ * mmu_lock is dropped, and then to free the ops with vm_bind_ops_free().
  */
 static int
-vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret,
+		      struct list_head *unmapped)
 {
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	int err;
@@ -762,6 +781,12 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 			err = vm_unmap_op(vm, &op->unmap);
 			if (err && !ret)
 				ret = err;
+
+			/* The object is pinned, see vm_op_enqueue(): */
+			if (op->obj) {
+				list_move_tail(&op->node, unmapped);
+				continue;
+			}
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -784,17 +809,32 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 	return ret;
 }
 
+/* Drop the object references of the ops, and free them: */
+static void
+vm_bind_ops_free(struct list_head *ops)
+{
+	struct msm_vm_op *op, *tmp;
+
+	list_for_each_entry_safe(op, tmp, ops, node) {
+		drm_gem_object_put(op->obj);
+		list_del(&op->node);
+		kfree(op);
+	}
+}
+
 static struct dma_fence *
 msm_vma_job_run(struct drm_sched_job *_job)
 {
 	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct drm_device *dev = job->vm->drm;
 	struct drm_gem_object *obj;
+	struct msm_vm_op *op;
+	LIST_HEAD(unmapped);
 	int ret;
 
 	vm_dbg("");
 
-	ret = vm_bind_job_apply_ops(job, 0);
+	ret = vm_bind_job_apply_ops(job, 0, &unmapped);
 
 	/* This also dumps the VM log: */
 	if (ret)
@@ -806,19 +846,25 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	/* The job's fence also keeps the unmapped objects busy: */
+	list_for_each_entry(op, &unmapped, node)
+		msm_gem_unpin_active(op->obj);
+
 	job->bos_pinned = false;
 
 	mutex_unlock(&dev->gem_lru_mutex);
 
+	vm_bind_ops_free(&unmapped);
+
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
 /*
  * Free a job, whether it ran or not.  Ops that are still queued are freed
- * without being applied.  Their object references are not dropped, as the
- * pages of their unmaps may still be mapped, but note that this does not
- * keep the shrinker from purging or evicting those objects.
+ * without being applied.  Their object references, and the pins of the
+ * objects that they unmap, are not dropped, as the pages of their unmaps may
+ * still be mapped.
  */
 static void
 vm_bind_job_free(struct msm_vm_bind_job *job)
@@ -880,9 +926,10 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	 * already applied to the VM's address space, but not to its pgtables.
 	 * The scheduler has waited for the job's dependencies, and for the job
 	 * before it on the entity to run or be killed, so apply its unmaps now,
-	 * before the references to the unmapped objects are dropped, and give
-	 * up on the VM, as its maps are skipped.  Killed jobs only unmap, so
-	 * the order in which they are freed does not matter.
+	 * before the unmapped objects are unpinned and their references are
+	 * dropped, and give up on the VM, as its maps are skipped.  Killed
+	 * jobs only unmap, so the order in which they are freed does not
+	 * matter.
 	 *
 	 * The scheduler signals the fence of a killed job before it frees the
 	 * job, so a job that waits for it can apply its updates first.  A map
@@ -890,8 +937,20 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	 * the VM unusable.
 	 */
 	if (!list_empty(&job->vm_ops)) {
-		vm_bind_job_apply_ops(job, -ECANCELED);
+		struct msm_vm_op *op;
+		LIST_HEAD(unmapped);
+
+		vm_bind_job_apply_ops(job, -ECANCELED, &unmapped);
 		msm_gem_vm_unusable(job->vm);
+
+		/* As for the BOs in vm_bind_job_free(): */
+		list_for_each_entry(op, &unmapped, node) {
+			msm_gem_lock(op->obj);
+			msm_gem_unpin_locked(op->obj);
+			msm_gem_unlock(op->obj);
+		}
+
+		vm_bind_ops_free(&unmapped);
 	}
 
 	vm_bind_job_free(job);
-- 
2.43.0

