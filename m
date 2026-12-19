Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEE7606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luhZ5QsY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74E8110E58F;
	Sat, 19 Dec 2026 07:39:27 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC4D910E59D
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:39:17 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso19201095ad.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797665957; x=1798270757; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o+Fm1YNn6OvAUuiC9ypb1qCFCQ6XjuINnnGnnXh33QA=;
 b=luhZ5QsYWJPI5y1ebjGJbuxLpsXTH6RbE205W5HNQQ4iFrv2P5UTmTKagHYwlGe15l
 bfRLiwo3GSAxGDUCK809cR7BpfRpFL98Vfv0jeByfwj8MlSMliDppqxRgio+JNz6A79M
 xCokiHM5KmCo9B9CsQVlUA2Vu0eV2Z1Hw68m8L5waDZdhYbv2ZvzBcItXbbUnafKtRzO
 XS+jaHKRV8s9is5EIpFFaM5PTEh28IfVb8Vg3Z+t3eWPUnWu/6k6O9q/RSgGVdmX082O
 0y0rplJwkTOXvahBGuYtSOQMNoOZhjYnpSYeivlOnRo8vXTXHzwc+51eT6Mf4j9JoVZA
 hktQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797665957; x=1798270757;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o+Fm1YNn6OvAUuiC9ypb1qCFCQ6XjuINnnGnnXh33QA=;
 b=EA9KN/o8KHiGVFRDJ7iOa9LD5YXEuOiYxz2iDE2ECO3TObe0TUxVjyYGahWRfxmhfl
 OooIYEF+qy7BaGEbvV4ubR9QyioegwOBI18+zd9wwKCSMTpfNmO8VnPhgEo7nNxigi+b
 LnBqWK9hAMsMv07xzdWuK5F7tqsBTzyQcCHu9u6juwwAPxp3gKhyb88AvIZS2ekvXCaQ
 eCCE5vLTmmZGNxWZ51FLYvWyfEFcuncGdYA5lWxiZbcjSOeSsVFihAUlJn3wO7HP/I/i
 r5+2UW2DLna5O/kmFq7zIigBeh2XI7H5e/m0x72NpOyLgUJtWuQyt+u3FXOR1MBUKWuB
 qyfw==
X-Forwarded-Encrypted: i=1;
 AL+hErGVdp6fSyslGTo9EokQKkb4b6Qxg3DlOIBryLwHgcf293L9EoXCnijktXAJRnhJe937yyDk9xBiMWw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAlGtTMdYCYXI+iOwH7mD+n50PWQRUkDKSbslH2rFc3qADv+y4
 WdSkFar46c/MvitPoBjm9aCkypjWIQYrMMNC9/P2e4ZVE++ZKHDy1dkw
X-Gm-Gg: AZFdTZdAsx55c1gleWzov/0RJKVtZd8XdvDnWg5TWEerjvU4CQViwbP89UFSFLmW6Rc
 bVh71ORms5EowyCWTfulqVpBIqwPTcQUHI+qKbuZvoWvCY2rj8YZBfaAGmawSmPgS0D+R1JiAuc
 Wzi25t70t3uVbDikWemKhsTvNK5A2hD5Xw90qiKFMiiNtCJrxeTj/GeI+ekpNRl+raBLjYtWCXM
 7vveHQD2WHCzjI/NSAmSJ49a8tEWcLXkUWxq0ucWiksC90VOGHfEOcrUz+tEOXK3qkicIGqPBxe
 zZ8LCxxev7AWr2tTBW6zoAkbXvJPz6pmp/kFqMP7H9/JiXzw1dZmHteXvO/ti4toDJBBX4XcJVY
 aW1c4Y3GZvYE1dd+LXkRmOWpPexZSfpCfxJZtmxVkRDMgyr1JmtKP1UQZxJmeM1q8IS2WIcNvaP
 kM0vzDIH2r/1qpgW4dsRD6cDLryOWpsi3uYVV/j2JST9HIEkEAqEOu3umA28czXrCv25aFqlnZA
 9VcSgVCdT/fZLEOqErEdkGHUce6bXytwnxLHHNxGr2mpRJWBJgFSvV6YLDsC4kvieEcI20k8m3D
 6DMNoflT2WanG/yEwVLLHQWSTXsAWnJM8fGwcO5De0GIfMI=
X-Received: by 2002:a17:902:cf42:b0:2ed:3e3d:f0ea with SMTP id
 d9443c01a7336-2f58cfc7537mr8291585ad.20.1797665957032; 
 Fri, 18 Dec 2026 23:39:17 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 23:39:16 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:06 +0900
Subject: [PATCH 1/7] drm/imagination: Sync and flush the MMU before
 releasing bind resources
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-1-fc2a400f9e83@gmail.com>
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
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
 linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
 Gyeyoung Baek <gye976@gmail.com>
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

Call the sync and the flush right after exec, under the lock.

Calling fini() under the lock and moving destroy() to its start would
be enough to fix both. However, the fence signalling path of the
upcoming asynchronous VM_BIND cannot release resources and must only
sync and flush, so split the two jobs of destroy().

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-203589@kernel.org/
Closes: https://lore.kernel.org/r/sashiko-outbox-203590@kernel.org/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_mmu.c | 17 ++++++-----------
 drivers/gpu/drm/imagination/pvr_mmu.h |  1 +
 drivers/gpu/drm/imagination/pvr_vm.c  | 11 +++++++++++
 3 files changed, 18 insertions(+), 11 deletions(-)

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
index 7b9701466c1fd..7640867ed276a 100644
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
@@ -733,6 +742,7 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 		goto err_cleanup;
 
 	err = pvr_vm_bind_op_exec(&bind_op);
+	pvr_vm_bind_op_sync(&bind_op);
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 
@@ -789,6 +799,7 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 		goto err_cleanup;
 
 	err = pvr_vm_bind_op_exec(&bind_op);
+	pvr_vm_bind_op_sync(&bind_op);
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 

-- 
2.43.0

