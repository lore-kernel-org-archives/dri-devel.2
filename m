Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAEC606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGk77JTI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C25810EF94;
	Sat, 12 Dec 2026 00:34:54 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F77C10EF89
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 00:34:47 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8e3ec810d05so200027b3a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797035687; x=1797640487; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WzVKkjzwwoXm3h9x0mBjQXMPiSSyG8O88qY0fOuKFX4=;
 b=LGk77JTIsAuDZzZF+d1BlYnIHgeZLGnwm8DagcF3iGuNIzr9KEf0jV0x5wfVPKLA9H
 mmoFjaLrvXm5DU4G3rgi1C+SG1pRdPD+6cIzdN/nk8sDWP1mOOefGDbzfjlpOMKDUhE1
 2dkeEuzYRCHYIZ1P8xyAqlbrf9ThxhkvJyvD/cLrj7LKWlmEDSbz2rPfsCpfF067X9DC
 gkQi8eO+JoUEeY/GKuhn1OSpuxR543d3hVoJKqI8cP17I1GTlr58wt/5uRGwKJE78Map
 bUfPxnF8JDj2geq2Ts2ItSakyvtzHjnXjOEYOqfXwzsCjiIGTOnv8+Gs8OL2ETP9KgNZ
 RW0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797035687; x=1797640487;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WzVKkjzwwoXm3h9x0mBjQXMPiSSyG8O88qY0fOuKFX4=;
 b=gY1jjE31MdP3YIiz02+bT1tiwt6Yt5SBjYaxfdIPuJV9FymQyVYpWS/+nsoq512gZW
 JYkCJD4ugu0X88kK6aEa2O8J3Daple0KJa2JEIa5yx0VSh9AOogytEjbIDkXYygns/2v
 LJrW45eqqM2nlPAW14iUBDEQT7//oGujmSt3vfNabU324ptw9+xK2gIZMST1bhJi/zwZ
 I9w3/8Ftc/QMKj6mcpM+HQBIC2pGsSo9eXM7dC4FgC7FK/3FUI3Wrutesl5I1MTXOR47
 qRyFK6jPiyN1Pik30XYMy+XDM3qgO7uyb+P2rz4uiNCKX7SftzpxtDczr9ap7nlbroyp
 uVEA==
X-Forwarded-Encrypted: i=1;
 AL+hErE2j+kxz403BSZya/Yadehd1Ifet961KdOMgwoEXQSNGzW1RVls5Pv2AMu2mV8B3Gwy4QTmC4LvwxQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFWPx2smiWCUP53jlsdBXNzv3aJqqKTTwmpYLtn/EDy3D6vUMY/
 1hyhVRow00oKrE5re1t1bgJYgGcSQEeylJtnEgoMHkbK0Ku4VdI1VQWo
X-Gm-Gg: AZFdTZcI8U1VIQbvG29/vRq0DR1LnLaQLYRi+AdwAsn+kbuOA1XhhrKM2uzTtsbbPQL
 hbMzGHSE6jtdiXiSqMOh1wiQN61ip21to18q+tteo0rWYI27HQs58OBupPtzgNoL38jKffdWo/2
 NHt5PQnq8t80T3dLrnYV8K3mGhSQ0CPf36lMA1YjhFO8Rk5nOwr940i0XfHckQjEPa0GXeW90T8
 O3jyDKZrbTDQy4sYP2Ylki5lsRTR0UdI2Z5nC/OksGoVcbc4y+3CTU3/1ku6U9TIryW9vksgRIN
 7FsAafKQZD+9dzv2kwoHthuXoGd21xe9k2iXgkfQBFINGwzd9Z2krBRm/PC11XlJtt5U5NriYFo
 8TcXCBnVYq8jLVx/TfqAIX8HaiTcg4BvNR4USL+rN+qruH+yuDN0m8/J2Kf56wpomb9L53+e0em
 rvHsMV0PBHGTsJAn011UMshCPrPlqnx7Bt98LlvIuCO+7wjJcL7dixOkbhv5y0zIxwwCFzecpil
 Vk2FHUlsLu20ecAL/JlGW19XHLpPcj7lMZrS4z6DOUswYZAET+eNR5Q0jiicikBLGHp3EJgrCn7
 7/cLkEzUpdcOyNXuLRD94wehT4tefGsMCGEKPDtBR4FCOpGeeFLdIIayI4AqAwxbWYrka18jD2m
 DhXo=
X-Received: by 2002:a05:6a00:1a8a:b0:8e2:a1bd:5cdd with SMTP id
 d2e1a72fcca58-8e93f5c6512mr1405863b3a.2.1797035686722; 
 Fri, 11 Dec 2026 16:34:46 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f2a3606dsm2714396b3a.54.2026.12.11.16.34.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 16:34:46 -0800 (PST)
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
Subject: [PATCH v7 3/4] drm/msm: Keep the objects of queued VM_BIND unmaps
 pinned
Date: Sat, 12 Dec 2026 09:34:22 +0900
Message-ID: <20261212003423.999-4-arpe1618@gmail.com>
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

Pin the objects of the queued unmaps once vm_bind_job_prepare() has
returned, while they are still locked, in one go under gem_lru_mutex,
as vm_bind_job_pin_objects() does for the BOs of the job. Unpin them
once their unmaps have been applied: in msm_vma_job_run() along with
the BOs of the job, and for a killed job in msm_vma_job_free(), taking
the object lock as vm_bind_job_free() does for the BOs.
vm_bind_job_apply_ops() hands the ops of the unmapped objects back for
this, as it runs under mmu_lock. When the ioctl fails after queuing
unmaps, it frees the job without applying them, and leaves their object
references in place, as their pages may still be mapped. The objects of
those unmaps are pinned as well, also when vm_bind_job_prepare() itself
failed, and stay pinned, so that the shrinker cannot free those pages
either.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
v7: the objects are pinned in one go once vm_bind_job_prepare() has
returned, instead of under gem_lru_mutex for each unmap that
vm_op_enqueue() queues.

The objects of the unmapped VMAs stay locked from
vm_bind_job_lock_objects(), which locks them through
drm_gpuvm_sm_{map,unmap}_exec_lock(), until drm_exec_fini(), and the
shrinker only trylocks objects, so it cannot get to them between the
closing of their VMAs and the pin. An unmap is only queued for a VMA
that is marked mapped, and the shrinker clears that mark when it unmaps
a VMA before dropping the pages, so a pinned object is resident.

For a job that runs, the pin overlaps with the fence of dca2f1b25860
("drm/msm: Keep objects of queued VM_BIND unmaps busy"), which is in
msm-next with a stable tag, and this applies on top of it.

 drivers/gpu/drm/msm/msm_gem_vma.c | 93 +++++++++++++++++++++++++++----
 1 file changed, 82 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..e6a31eb15871 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -717,10 +717,13 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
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
@@ -762,6 +765,12 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 			err = vm_unmap_op(vm, &op->unmap);
 			if (err && !ret)
 				ret = err;
+
+			/* Pinned, see vm_bind_job_pin_unmapped(): */
+			if (op->obj) {
+				list_move_tail(&op->node, unmapped);
+				continue;
+			}
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -784,17 +793,32 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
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
@@ -806,19 +830,25 @@ msm_vma_job_run(struct drm_sched_job *_job)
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
@@ -880,17 +910,31 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	 * already applied to the VM's address space, but not to its pgtables.
 	 * The scheduler has waited for the job's dependencies, and for the job
 	 * before it on the entity to run or be killed, so apply its unmaps now,
-	 * before the references to the unmapped objects are dropped.  This
-	 * also gives up on the VM, as its maps are skipped.  Killed jobs only
-	 * unmap, so the order in which they are freed does not matter.
+	 * before the unmapped objects are unpinned and their references are
+	 * dropped.  This also gives up on the VM, as its maps are skipped.
+	 * Killed jobs only unmap, so the order in which they are freed does
+	 * not matter.
 	 *
 	 * The scheduler signals the fence of a killed job before it frees the
 	 * job, so a job that waits for it can apply its updates first.  A map
 	 * into a range that this job still has to unmap then fails, and marks
 	 * the VM unusable.
 	 */
-	if (!list_empty(&job->vm_ops))
-		vm_bind_job_apply_ops(job, -ECANCELED);
+	if (!list_empty(&job->vm_ops)) {
+		struct msm_vm_op *op;
+		LIST_HEAD(unmapped);
+
+		vm_bind_job_apply_ops(job, -ECANCELED, &unmapped);
+
+		/* As for the BOs in vm_bind_job_free(): */
+		list_for_each_entry(op, &unmapped, node) {
+			msm_gem_lock(op->obj);
+			msm_gem_unpin_locked(op->obj);
+			msm_gem_unlock(op->obj);
+		}
+
+		vm_bind_ops_free(&unmapped);
+	}
 
 	vm_bind_job_free(job);
 }
@@ -1433,6 +1477,29 @@ vm_bind_job_pin_objects(struct msm_vm_bind_job *job)
 	return 0;
 }
 
+/*
+ * Pin the objects of the unmaps that vm_bind_job_prepare() queued, also when
+ * it failed after queuing some of them.  Their VMAs are closed already, so the
+ * shrinker can no longer remove these pages from the pgtables, but it cannot
+ * get to the objects yet, as they are still locked.  The job's fence keeps
+ * them busy until the job runs, but the scheduler signals the fence of a
+ * killed job before the job is freed and its unmaps are applied.  So keep the
+ * objects pinned until their unmaps are applied, see vm_bind_job_apply_ops().
+ */
+static void
+vm_bind_job_pin_unmapped(struct msm_vm_bind_job *job)
+{
+	struct drm_device *dev = job->vm->drm;
+	struct msm_vm_op *op;
+
+	mutex_lock(&dev->gem_lru_mutex);
+	list_for_each_entry(op, &job->vm_ops, node) {
+		if (op->op == MSM_VM_OP_UNMAP && op->obj)
+			msm_gem_pin_obj_locked(op->obj);
+	}
+	mutex_unlock(&dev->gem_lru_mutex);
+}
+
 /*
  * Unpin GEM objects.  Normally this is done after the bind job is run.
  */
@@ -1674,6 +1741,10 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		goto out;
 
 	ret = vm_bind_job_prepare(job);
+
+	/* Also on error, as some unmaps may have been queued already: */
+	vm_bind_job_pin_unmapped(job);
+
 	if (ret)
 		goto out;
 
-- 
2.43.0

