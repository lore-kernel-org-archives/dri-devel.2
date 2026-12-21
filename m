Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADB5606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pPO0aVdv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4723710F9DD;
	Mon, 21 Dec 2026 19:38:53 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE96410F9E0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 19:38:41 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c566cf8359cso24885266b.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797881920; x=1798486720; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wiyv8pofbwEAHjMb7RaENnNt6rBeCHVf4fpiC3muPaE=;
 b=pPO0aVdvWY6lSnZctLhXa78QGlyOvF4WUdxsXSlk7QpXExnHY2QkkXipVhdQbCo224
 Byhi3RSn2Xau6KkAXT0aWxFAVOlfpcAH0+mdUy39SIkJDLPWCilYjJRYQzSYFDn4upoS
 upIuRHqTybbw3Lh9i2YmD4998qRuE/Sh5xkNQT2F+W72htSnit8m1z/Kl1LsaSemT0+p
 p2sYhnNIepJ0alsa/54xzpAq1k9JQtq/5ccw+3aR+hyjdPMlhHPUjLUGlhuOsIkRWNms
 dqMx4X8SJL6SMPck6yzQFv10teLUvIZR7T6pC5fQkIqM74R14mrylaPbUyOx0BrOV+dq
 iQrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881920; x=1798486720;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wiyv8pofbwEAHjMb7RaENnNt6rBeCHVf4fpiC3muPaE=;
 b=DLDC+P4eg1PJteEIewvGvvDQIR46jF4WF8FvowdVYhd9pvHHqeaSwbsuVz8YM8dIDO
 B4IWB6h7wQMRU393J9LhZY0H57lQ51G14Xyr+DJY7b40hyZgHllRmT0WPLd7ikCopfau
 s/hKcfW53BHY6JDivyX7rpyCKB2J4Bn+eF78paWvtwkGnIK3VWpSILq9L0mkB7z+zmGf
 AnpckPQNDfpyQkhe0srroEa+hVQnKliGwYEigocUCh71WXXEoLLL9i5Ej3as0PgvmGKr
 w8VOVoUdmVncr9XL7f2hggDQubehpou0uTWu7jeAgGFuYrf9Bjwpx2UmvDe113sJ/sBz
 RUPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH1WXNXZ5kCnY/izOTzi2kyBgMgdZAppJdYKU28loFYS8p3sPF+3YipiZ75LYjQqyUYdWHGly8lmiM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHeW0xBary3BbkIxzjxHSxUL43kx06C/xf6Y5JJOgsTrAOF/fMS
 o1evj/orl+LETHcZ5SrNYhk5e31b8bQLwz/BuANw1a51WL55K0C5WjKT
X-Gm-Gg: AZFdTZet5QSFEWjARd13kh1Lf+mRW6t4utbkZQuA7F10DU1adymBt52ALJl2uFniAWq
 CSIncYpl0EzxuneI5Ucgd6dwU82mZUdP79+ZBuYGvNm2d5sgwHNot97Ue/VXa+1JKVJ3v++q790
 t5xf9Dvi16guqoKWQjGOBLDk+UABQIvVxBwTApc9A2ouDU5jUNHhjFQnDzURdetZmxmSSd9HnCg
 YrAiwCEYjXTe8I3Cwpjmk+/TG5mIi0iQPDm0471jGNypPwTIAilwGVyoDNnweNpz1Sz0xqwtoOm
 PYHFTVttiWmmiQH/696LCyMkmSRE2JVuWM643gwXj0OqY1xzkaqdQfmH8HfFH/OBY4VN1uchy0n
 evjd2N/tBe+3DqyLQ94aR+ZgF9JBW8niwQKZsBXAVw9YGd5MCY/jkyXpz+mrsbW5oRw6UXEiYDx
 UhaVxqOhmRdRnE0pa2gqLgqV3EY0TzLN3UCYwTLPc5TmjYykpS0uxT8AO5tHGLIMv6cpIO1beMV
 CwWZPWm6T6mWXoBRPorJX7X2hrmvhII8l8Ifcc9BWkmsb8ryJGZnLrtmB1RM69y2gKCrEuYL0cC
 O6BQh5ElIVAvHPPqQS6UbhzoxwZRWZRLl8iym04QxSTVBj4QcqfQ8OTm10m0lEHW75GhEVoizsh
 yMaZYXMdS2ErmNCQPx71tMu2yY7/FxkbLGjyFlmopm5C9tSo=
X-Received: by 2002:a17:907:72c3:b0:c51:5f6:cf70 with SMTP id
 a640c23a62f3a-c599c2007aamr439210466b.1.1797881919960; 
 Mon, 21 Dec 2026 11:38:39 -0800 (PST)
Received: from localhost ([178.214.243.78]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca76bsm186874266b.19.2026.12.21.11.38.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:38:39 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: alexander.deucher@amd.com, phasta@kernel.org, sumit.semwal@linaro.org,
 Chong.Li@amd.com, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org
Subject: [RFC PATCH 2/2] drm/amdgpu: Prune signaled TLB fences from a per-VM
 worker
Date: Tue, 22 Dec 2026 00:38:33 +0500
Message-ID: <20261221193833.208416-3-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
References: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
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

When each page table update encounters a busy predecessor, the walk
in amdgpu_vm_tlb_flush() leaves completed predecessors linked in
vm->last_seq_flush. The first update after a pause can then spend
milliseconds releasing fences accumulated during the burst.

Checking the latest head from a worker can run into the same busy
predecessor over and over. Instead, take a reference to the head and
revisit it about 8 ms later. This lets the worker start behind newer
updates even while the VM is busy.

Check whether to queue the worker every 128th update, and only if
the synchronous walk found a predecessor. Limit each pass to 256
unlink attempts. On budget exhaustion, requeue the work with the
same starting node. Otherwise, sample the head again and stop if
it hasn't moved. Disable the work synchronously before dropping the
worker's reference and releasing the VM's chain.

Keep the synchronous walk and amdgpu_vm_tlb_seq() unchanged. A busy
predecessor can still defer cleanup to the next update or VM teardown.

On an RX 7900 XTX, four clients repeatedly mapped and unmapped a
4 KiB GTT buffer for 1.7 seconds per burst. After pauses of 20 to
150 ms, 59 of 84 first UNMAPs took at least 1 ms. With background
pruning none did. The maximum fell from 19.111 ms to 0.942 ms.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 58 +++++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h |  5 +++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 6aebb5524a94..1e93381ea162 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -30,6 +30,7 @@
 #include <linux/dma-fence-chain.h>
 #include <linux/interval_tree_generic.h>
 #include <linux/idr.h>
+#include <linux/jiffies.h>
 #include <linux/dma-buf.h>
 
 #include <drm/amdgpu_drm.h>
@@ -1010,6 +1011,53 @@ uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm)
 	return tlb_seq;
 }
 
+/* Sample busy chains occasionally and give the older updates time to finish. */
+#define AMDGPU_VM_TLB_GC_INTERVAL	128
+#define AMDGPU_VM_TLB_GC_BATCH		256
+#define AMDGPU_VM_TLB_GC_DELAY		msecs_to_jiffies(8)
+
+static void amdgpu_vm_tlb_gc(struct work_struct *work)
+{
+	struct amdgpu_vm *vm = container_of(to_delayed_work(work),
+					    struct amdgpu_vm, tlb_gc_work);
+	struct dma_fence *anchor = vm->tlb_gc_anchor;
+	struct dma_fence_chain *chain;
+	struct dma_fence *head;
+
+	/* Resume at the same node until we reach a busy link or the end. */
+	if (anchor && dma_fence_chain_prune(anchor, AMDGPU_VM_TLB_GC_BATCH)) {
+		queue_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work, 0);
+		return;
+	}
+
+	/*
+	 * The latest predecessor may still be busy on every update. Keep a
+	 * reference to this head so the next pass can start behind new work.
+	 * Stop sampling if the head has not moved.
+	 */
+	rcu_read_lock();
+	head = dma_fence_get_rcu_safe(&vm->last_seq_flush);
+	rcu_read_unlock();
+
+	chain = to_dma_fence_chain(head);
+	if (head != anchor && chain && rcu_access_pointer(chain->prev)) {
+		vm->tlb_gc_anchor = head;
+		/* Defer any concurrent kick from the submission path, too. */
+		mod_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work,
+				 AMDGPU_VM_TLB_GC_DELAY);
+	} else {
+		vm->tlb_gc_anchor = NULL;
+		dma_fence_put(head);
+	}
+	dma_fence_put(anchor);
+}
+
+static void amdgpu_vm_tlb_gc_fini(struct amdgpu_vm *vm)
+{
+	disable_delayed_work_sync(&vm->tlb_gc_work);
+	dma_fence_put(vm->tlb_gc_anchor);
+}
+
 /**
  * amdgpu_vm_tlb_flush - prepare TLB flush
  *
@@ -1034,7 +1082,11 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
 	rcu_assign_pointer(vm->last_seq_flush, dma_fence_get(&chain->base));
 
 	/* Unlink chain nodes which have already signaled and drop initial ref */
-	dma_fence_put(dma_fence_chain_walk(&chain->base));
+	prev = dma_fence_chain_walk(&chain->base);
+	if (prev && !(vm->tlb_seq % AMDGPU_VM_TLB_GC_INTERVAL) &&
+	    !delayed_work_pending(&vm->tlb_gc_work))
+		queue_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work, 0);
+	dma_fence_put(prev);
 
 	/* Prepare a TLB flush fence to be attached to PTs */
 	/* The check for need_tlb_fence should be dropped once we
@@ -2680,6 +2732,8 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	vm->last_update = dma_fence_get_stub();
 	vm->last_unlocked = dma_fence_get_stub();
 	vm->last_seq_flush = dma_fence_get_stub();
+	vm->tlb_gc_anchor = NULL;
+	INIT_DELAYED_WORK(&vm->tlb_gc_work, amdgpu_vm_tlb_gc);
 	vm->last_tlb_inv = dma_fence_get_stub();
 	vm->generation = amdgpu_vm_generation(adev, NULL);
 
@@ -2723,6 +2777,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	amdgpu_bo_unref(&root_bo);
 
 error_free_delayed:
+	amdgpu_vm_tlb_gc_fini(vm);
 	dma_fence_put(vm->last_update);
 	dma_fence_put(vm->last_seq_flush);
 	dma_fence_put(vm->last_tlb_inv);
@@ -2878,6 +2933,7 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
 	bool prt_fini_needed = !!adev->gmc.gmc_funcs->set_prt;
 	struct amdgpu_bo *root;
 	int i;
 
 	amdgpu_amdkfd_gpuvm_destroy_cb(adev, vm);
+	amdgpu_vm_tlb_gc_fini(vm);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index f0ffa3206c92..839263a480b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -31,6 +31,7 @@
 #include <drm/drm_file.h>
 #include <drm/ttm/ttm_bo.h>
 #include <linux/sched/mm.h>
+#include <linux/workqueue.h>
 
 #include "amdgpu_sync.h"
 #include "amdgpu_ring.h"
@@ -335,6 +336,10 @@ struct amdgpu_vm {
 	uint64_t		tlb_fence_context;
 	struct dma_fence	*last_tlb_inv;
 
+	/* Only the worker accesses the saved head until VM teardown. */
+	struct delayed_work	tlb_gc_work;
+	struct dma_fence	*tlb_gc_anchor;
+
 	/* How many times we had to re-generate the page tables */
 	uint64_t		generation;
 
-- 
2.56.1

