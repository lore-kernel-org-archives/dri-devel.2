Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57806606A320
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZrvAi6h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7336110E6B7;
	Sat, 26 Dec 2026 19:07:09 +0000 (UTC)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E113110E75A
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:06:55 +0000 (UTC)
Received: by mail-dl1-f48.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so1239266c88.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312015; x=1798916815; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
 b=HZrvAi6hMGzVF4AsOSw6tBJ8v1FdcJa8xb9v6g84l6sk3Qd4J8XWV86I64++iWo+r0
 EKJx9pqfI2UgxGGwiJfKVsoX4cBwSQrLmD9ibfkUtbSootmxh3mhrslLP4nknzNJhNX+
 uAH92Yu2D6UGEWfwNanGOmX5nnCfXxgAyy0DBZyU2TpSDqztJOLgxsOYwL9Dv3KiEbyx
 Pc9Mt8JBDEHNe65eYwhO8UsxAGB/wUfAMkKDkzjK6U9LrBYvNSPoyD58OMDCgJqWLmGV
 N56TtE32xNiWEx1eeESvJwFTTeqq+wu1wFvX3KNGJQSjOAS+NZkSRaII6TsIl4dm1ALv
 TNVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312015; x=1798916815;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
 b=0kZB0dSAKxrtCWeRSF2FLbAQ1rr5ZRQAKAOKN6w3hyHqwk2iU7yxYoTbzR1x/AVzjt
 +5bcslE58q2dKbQ9V/nBthzph23ww4/SLkXjDMh7cgKdgr834M7PV/XZaC2UHuwmnLzA
 q+ewtleGsSgZR9MfV/sSZSBPJJIeLMWdzb1dlGUKacgZ0GXwcoEuDvR9FUbcJSXIwhK7
 RVq6qrU8x8xQZHxwz0hhVQZucdtbctSRoOPK6qvJqe1prMLl3TH5Lcq4ohdbTJkHa/Xq
 AaTAnl+rVBkt6KoymIQ0jemhPh3N04xnRNsll0g130nI4pPux8pk9gCmP33yw84v3sJc
 HFjw==
X-Forwarded-Encrypted: i=1;
 AL+hErF4fkGkQBnKQ8fTHLJwHVfEvVMRXhSd+N1dKkeHGI2EIOkb+IoY6NHKiS80dJB3ZdCG7VQT8s1By58=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEarfQD/bQlDYMEHtBCvIk1nDMfmrX9NfxGU03KsggPvsAyTIyS
 A1vP2xQ+ExeiUW0nPMdfws9d5MrB7+S5q0kbma2wszcK5NxzfcL+eTh0fqURhg==
X-Gm-Gg: AZFdTZdvFNYb/HZpnZEZ7kkdZjEl/msADsi2c1647/qI/eJCKRfg19yvyzPddDg7W5K
 j+FOinqTY4ITIlYh9XbHbLglSlFGIUljSPeNZlYHPKFSGUj6shxsoJX+Wl36IgveTs+x0dE+yB0
 2gSV3iD6/sDh3FRy3upUeyI5z6aRE7xiO9R/htqDEZbS20Qog2w9NGUEEecksSjEbVxaPeEd3ZX
 T4cr0l7u/2uFZcHpaapBl5xSAr6Ur3b6pZhW/bYLw99epiIIYfw5yVU4Qp+H6DzFQGMBE5XcZvW
 WPpCuRQZp6lZTX84DdAxTjm+TXm4rCsDaHzk02LoU/18exwxuSqu+/eo/W4l5DWr5oX7Zi+pSGZ
 +nFmv8MCv35CUyGAI1wAglGP+wxurP9iN1ipYlBHXkAxaQsPEDy7tD7MwRyjAZwLS07M1JzLFsv
 LVb4KiPP0e81Wh0JWrrmWEC420av6JZXodX26bfWbN/AgdAPz7k64D4O4ROeqtpZHHL7JZUBEST
 LbhGGNuOEsXdJOEj36bi4/+sKJsNaI2hOI6y8K8mSveAFN8dNjVVbrs0rtkX6ay2+3hCqWEpFcX
 y/iDYASOw8yne8dK4pK+qHVlaRWaE+gd+1iGe0d6061EECg=
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id
 5a478bee46e88-38b2785a2f5mr22542256eec.8.1798312015030; 
 Sat, 26 Dec 2026 11:06:55 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:54 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:41 +0900
Subject: [PATCH v2 6/7] drm/imagination: Fix pvr_vm_unmap_all() hang on
 unmap failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-6-fb534da51a76@gmail.com>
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

pvr_vm_unmap_all() repeatedly looks up the first VA and unmaps it. If
the unmap fails (e.g. on an allocation failure), the same VA is found
again, and if the failure persists, the loop never terminates and the
task hangs.

Unmap the whole range with a single op instead. No VA is split and no
new page table is needed then, so nothing is allocated and it cannot
fail.

Fixes: a5c4c3ba95a5 ("drm/imagination: Hold drm_gem_gpuva lock for unmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-167146@kernel.org/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
This supersedes "drm/imagination: Don't retry a failed unmap in
pvr_vm_unmap_all()" [1]. Instead of dropping a failed unmap in
software, which left either a leak or a GPU use-after-free, the unmap
can no longer fail.

[1] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com/
---
 drivers/gpu/drm/imagination/pvr_vm.c | 39 ++++++++++++++++++------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 9fe8d0f96ce4..58d8f1808a10 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -880,32 +880,33 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
  * pvr_vm_unmap_all() - Unmap all mappings associated with a VM context.
  * @vm_ctx: Target VM context.
  *
- * This function ensures that no mappings are left dangling by unmapping them
- * all in order of ascending device-virtual address.
+ * Unmaps the whole device-virtual address space at once.
  */
 void
 pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 {
-	mutex_lock(&vm_ctx->lock);
-
-	for (;;) {
-		struct pvr_gem_object *pvr_obj;
-		struct drm_gpuva *va;
-
-		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr,
-					  vm_ctx->gpuvm_mgr.mm_start,
-					  vm_ctx->gpuvm_mgr.mm_range);
-		if (!va)
-			break;
-
-		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-
-		WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-						va->va.addr, va->va.range));
-	}
+	struct pvr_mmu_op_context mmu_op_ctx;
+	struct pvr_vm_bind_op bind_op = {
+		.type = PVR_VM_BIND_TYPE_UNMAP,
+		.vm_ctx = vm_ctx,
+		.mmu_op_ctx = &mmu_op_ctx,
+		.device_addr = vm_ctx->gpuvm_mgr.mm_start,
+		.size = vm_ctx->gpuvm_mgr.mm_range,
+		.unlink_vas = LIST_HEAD_INIT(bind_op.unlink_vas),
+	};
+
+	/* The full VM range cannot split a VA or require new page tables. */
+	pvr_mmu_op_context_init(&mmu_op_ctx, vm_ctx->mmu_ctx);
 
+	mutex_lock(&vm_ctx->lock);
+	WARN_ON(pvr_vm_bind_op_exec(&bind_op));
+	pvr_vm_bind_op_sync(&bind_op);
 	mutex_unlock(&vm_ctx->lock);
 
+	pvr_mmu_op_context_fini(&mmu_op_ctx);
+	/* On the stack: fini() must not free it. */
+	bind_op.mmu_op_ctx = NULL;
+	pvr_vm_bind_op_fini(&bind_op);
 	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 

-- 
2.43.0

