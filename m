Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB42606A331
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ls0WIgzU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4FFF10E747;
	Sat, 26 Dec 2026 19:06:42 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0698710E719
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:06:34 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38abd922fc3so6425054eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798311993; x=1798916793; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4NKieAk31sydIcrM+b2FLNW9Yl6sVKEIJvFfmlmhoYE=;
 b=ls0WIgzUQ7dP7Hl9WNtLJYWnsVRUCHqteHltZwUDCrNh9DIx+E4NG6lZkw1XKyQE5Z
 57dpEwRe0drkjgCgKLXy0apM0etAmKfySkfG/9/bZ0Rifhqfio23F1qdhTi9jtGgYZaf
 k30KXgk6bOOuboQQVi3rQa/dKkiFfl4AuscwKffPUTcf7csnC6eUQys/qCzaDat1MSaZ
 mWFYcKskabaqOyvMco8nKfWBAe6LbcGnpm/rfqSYUzQpiKp4ilCK/tJtX+akOKMxPejY
 2emZpVl8vNrs6ZXIYeBu7yOxQ1rGDL1YMetlOmHvva/KBuBp/6apA4e9iyiYcdnZr/JL
 iA9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311993; x=1798916793;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4NKieAk31sydIcrM+b2FLNW9Yl6sVKEIJvFfmlmhoYE=;
 b=kzbXjI1rIt0ZH+hpIEk+Jm2/jk+wLrc3ZPjEU7Du1dL/yzIcstQiynXRhQIhXA1Ygi
 h++xvEWdhq9nz1to9tahbpqY838VFdIOnqYMJa5JFsO8r0Gu8q3ObKS64zxGYswiDb7n
 qDZ5mjc+xltUJWUu1F4lyDkUINtY7YBahdOg5ZvbkB8nbb1KlAgmpw+rLeITQ9G4W2ja
 Bk70s+9KDNeqpHZCFY5YL1k1+ZWc8WKDhcKJDJIWnXpkvoU7R+PFsQJW6SZBNIeqMF8a
 eTSMPLSal4m/nBzwZnfn6em5wwImszQ0W9oBAdlGy837inKcQTEY485mzN3lreKF7Atb
 2A4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGMfGp0hg0FUZzqYIVnGKMCfanjjKzWng0Ih+HLiJCj3AOCGQux3ykyZZiUMyagqETULR7xkEZ2vOs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG/HRCxvy2G2gviXItrWZ2Mg45JJdZwVpiSXoiY8FtvLa14pPtj
 Uwv4RQrhDGN1jQ0ylf3jjbTdz+S11Acam7vxVL0OH8KNkuLxNsSG0ZVY
X-Gm-Gg: AZFdTZexKyNHBvT0WJzISt7U51tymcMfvSbjcqtloQGtD6d7bXwXRva00YeuMdnbGiq
 rl2vikGiLoBLcEJZ3KeSBzjX5RyG+0e+Lje62H5dbmcsGQyBpUVGiPqaEDuqrfZBfHIU/hgxd2o
 yr7WupT5dVhnJ5v3z6aRzS9WDcTfegLYg4q2984QokiZYdZ+rJQdwzAIiJN0Vx2UZXF1SPPapL4
 6D6UyvZGsJbD9f1MnmEqdNa4zd996M24Dc3he6I4Zv2RmVnPMunWNKy5ze6GzyMhS7A6V+dQKWL
 1FGOqGoDi+8lnAGAit7H7fXM06HLX9gqln28jvNv7KJfeH5yVmZGwH7RTZCMi6AG5TNq7ZU/z5B
 DVJOONFI7ZT+nFIZ2uMAvnLU6b2gA4RFkOye7cOxm5x8gHcXCNOkxOqk3bEL1oj4tSGjs9jXuy+
 igAuqV4TDTqJjUtSB6yS+2Ejr4+rNCOYJt7JbTZPLVsw1smvDYHtEaXWAI7yAxk4LGq2PvCsEHD
 WBEYoEy3DoG6Zc2VcwxqRkUK86FOshYlAq9KHcroIejd5FC2LKJPg7Y1Hb7zQYNwydQaih5BtbT
 uCBTsB5BRYQPCBcWt0dkLBAiS1if4LXVjvZRgBL+/nRo8JFdAzQnmUg6gH3O5K3RJ3xx
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id
 5a478bee46e88-38b27845c59mr20886003eec.10.1798311993183; 
 Sat, 26 Dec 2026 11:06:33 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:32 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:36 +0900
Subject: [PATCH v2 1/7] drm/imagination: Sync and flush the MMU before
 releasing bind resources
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-1-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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

pvr_mmu_op_context_destroy() syncs the page tables, and flushes the MMU
for an unmap, before releasing its resources. As it is called at the
end of pvr_vm_bind_op_fini(), this causes two problems:

1. Sync outside the lock (page table UAF): the page tables are shared
   by all threads using the same VM, so the sync must be done under
   vm_ctx->lock. However, pvr_vm_map() drops the lock before fini().
2. Flush after release (UAF by the GPU): if the pages are released
   before the flush, the GPU can still reach them through its TLB.
   However, fini() drops the GEM reference before calling destroy().

Call the sync and the flush right after exec, under vm_ctx->lock.

Calling fini() under the lock and moving destroy() to its start would
be enough to fix both. However, the fence signalling path of the
upcoming asynchronous VM_BIND cannot release resources and must only
sync and flush, so split the two jobs of destroy().

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-203589@kernel.org/
Closes: https://lore.kernel.org/r/sashiko-outbox-203590@kernel.org/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_mmu.c | 17 ++++++-----------
 drivers/gpu/drm/imagination/pvr_mmu.h |  1 +
 drivers/gpu/drm/imagination/pvr_vm.c  | 13 +++++++++++++
 3 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_mmu.c b/drivers/gpu/drm/imagination/pvr_mmu.c
index d1442515553b7..15d7ec27a9479 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.c
+++ b/drivers/gpu/drm/imagination/pvr_mmu.c
@@ -1998,7 +1998,7 @@ pvr_mmu_op_context_sync_partial(struct pvr_mmu_op_context *op_ctx,
  * that subsequent calls to this function will be no-ops unless @op_ctx is
  * otherwise updated.
  */
-static void
+void
 pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx)
 {
 	pvr_mmu_op_context_sync_manual(op_ctx, op_ctx->sync_level_required);
@@ -2266,17 +2266,13 @@ pvr_page_destroy(struct pvr_mmu_op_context *op_ctx)
 /**
  * pvr_mmu_op_context_destroy() - Destroy an MMU op context.
  * @op_ctx: Target MMU op context.
+ *
+ * Only releases what the op context holds. It does not sync the page tables
+ * or flush the MMU.
  */
 void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
 {
-	const bool flush_caches =
-		op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE;
-
-	pvr_mmu_op_context_sync(op_ctx);
-
-	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
-	if (flush_caches && !op_ctx->map.sgt)
-		pvr_mmu_flush_exec(op_ctx->mmu_ctx->pvr_dev, true);
+	WARN_ON(op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE);
 
 	while (op_ctx->map.l0_prealloc_tables) {
 		struct pvr_page_table_l0 *tmp = op_ctx->map.l0_prealloc_tables;
@@ -2602,8 +2598,7 @@ int pvr_mmu_map(struct pvr_mmu_op_context *op_ctx, u64 size, u64 flags,
 			break;
 
 		/*
-		 * Flag the L0 page table as requiring a flush when the MMU op
-		 * context is destroyed.
+		 * Mark the L0 table for sync before releasing the context.
 		 */
 		pvr_mmu_op_context_require_sync(op_ctx, PVR_MMU_SYNC_LEVEL_0);
 
diff --git a/drivers/gpu/drm/imagination/pvr_mmu.h b/drivers/gpu/drm/imagination/pvr_mmu.h
index ddf175eb5f943..73475578515b8 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.h
+++ b/drivers/gpu/drm/imagination/pvr_mmu.h
@@ -97,6 +97,7 @@ void pvr_mmu_context_destroy(struct pvr_mmu_context *ctx);
 dma_addr_t pvr_mmu_get_root_table_dma_addr(struct pvr_mmu_context *ctx);
 
 void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx);
+void pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx);
 struct pvr_mmu_op_context *
 pvr_mmu_op_context_create(struct pvr_mmu_context *ctx,
 			  struct sg_table *sgt, u64 device_addr, u64 sgt_offset, u64 size);
diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 7b9701466c1fd..7b5d24c0208bb 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -212,6 +212,15 @@ static int pvr_vm_bind_op_exec(struct pvr_vm_bind_op *bind_op)
 	return -EINVAL;
 }
 
+static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
+{
+	pvr_mmu_op_context_sync(op->mmu_op_ctx);
+
+	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
+	if (op->type == PVR_VM_BIND_TYPE_UNMAP)
+		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
+}
+
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
 	drm_gpuvm_bo_put(bind_op->gpuvm_bo);
@@ -736,6 +745,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 
+	pvr_vm_bind_op_sync(&bind_op);
+
 err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
@@ -792,6 +803,8 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 
+	pvr_vm_bind_op_sync(&bind_op);
+
 err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 

-- 
2.43.0

