Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9976606A337
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMfydog0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F45A10E670;
	Sat, 19 Dec 2026 07:40:01 +0000 (UTC)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C209B10E677
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:39:36 +0000 (UTC)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f47a86637fso15058065ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797665976; x=1798270776; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dnHkXT7sFmnHrdaQKhJTqOYtcTvsPr3pkR+uz3IC9fo=;
 b=NMfydog0l/tepTv6h3xqpEz6YDrsVSPQ/pQ2iVnQeHhpQ/Jj91LLDAu8MsuYFFEwnq
 pLu5+rgXDQekM4l09zoMQR04ygIIhK4kOk3a8N70K1y+C+zuwhKhzWPEqCJ6FynkIO5m
 KU+3Uf+2mCvpaXWDMtW3ZRbXBnGbePyvfNCPEOaNxE0brNnVGs1FbHB8FjA8Lb3jf+Hd
 VzEqojJ5AOQ/HT4LNkkfXZOh62KzT4opj92ld4Mzzae9gi2BKBzV4mf0tEWW82JeZQe6
 BMAB/zRJN3yiZ9ZxZ00ZXtR/0Gy7UEZqqIANfHdDBCfNgejD2FOJ1DzprLT4TGNcpLWw
 8jNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797665976; x=1798270776;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dnHkXT7sFmnHrdaQKhJTqOYtcTvsPr3pkR+uz3IC9fo=;
 b=r2SR4dWyBm5jtIaINAfj1HG5slyIk4wHDDIr1ngaKhEMsIsinOxbtfEYxJFFnwvDty
 zAGkZxzB+vMpVUxiPi9I8iSA/ds0Yr1LQ0Tg4tzCfA7sVTqpqgv4RMjqvLoGsM+miJZu
 EBkdgpgNsWl5uuGaLyICJz5ywbHkfoLdx0fFXBnduzcMBH31S/uRHsRaUe7NQqUA6nwR
 6eh/o8kYKKRh4x3MwKE/1D1QAfUzdZ+BWYe+tGgPy6vuy2Ux9xxWW3jaJsyVsHQ13uEg
 CKnJBkbN4yVe768pTkhPMSPgP4HYRoAX7e/zYKk7P3vAayXwYXp9iiuTYzUFkPhE5SEV
 CP0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGpS8426UlkNVjdGgVQhbAQXaPLmR1qtmxVtLucBn+ysHUi9aFFyi1++T1hLNxkEczABdt+R6LGBYc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGJPGncEoy7wKiOH0bOQZZczwbS4TDbU02FPu+rBZIiVEaugepZ
 Wo+ubOIS25Y9He0qW6yFClzkrJ9Lng8/MSD6un45yPE9gm5yu81EJB4f
X-Gm-Gg: AZFdTZcZ9UKDRv+2CcegElTQ0BuoxBUQxSPY/Nr++xsmSstgyB/JDRbAjwqjVnjoJeG
 3/jUn4dfkqH+vcoPYkeahVcqo/U2CcSJnY+pHoakvTxGNFHsqRe9dFVjRYJriTyo8/r2J52pr0N
 boh0M83NS3P7Y3BkARNZZ4zQxE2Di/Ux4s1VVlfyKTvwgj1AwwoUlcmE2QnrYlpx3wjLC4G/u2g
 Sbr4Eso3k2YGHM9XJOgEXbQ9l7LIipD/Osa7HyxLyVsw7VYQbaMJxR25pzMsdTxzhkEFfCb8R1P
 ScywHyzCOWIyaIGNdm3qAQB3hOSjQcz5IPI5DXbxlqEbyN6a87Wo2q/ZzoHNVXUGlWCVSNQctEQ
 t5ajMFfKH8w41ZVd+DUICYaT7zse7qZPeflPij0LtrPrhaSiuQ/E4DCvLDKQiWcc4fm1MVqURR+
 1uAclyeu6+adasBddfsl/Bt2IUrlWLsD6+8aGXeHljdovhVyfXuYz67+7hKPEuObpv312PIr9m5
 ToBeZF5teYWcXnS5f2/iUU3X2Gd5ad/VckuHZIIBXOmiE95UWNIZEj3FJdfWXGCZKysheWlfPtv
 IoeUcK6mSs9hqPd4QKGaMWGlM8TEs3vXSiJgQvHikWw4Yiw=
X-Received: by 2002:a17:902:ea01:b0:2f1:9311:2da5 with SMTP id
 d9443c01a7336-2f590f21d80mr7331365ad.45.1797665976305; 
 Fri, 18 Dec 2026 23:39:36 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 23:39:36 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:11 +0900
Subject: [PATCH 6/7] drm/imagination: Fix pvr_vm_unmap_all() hang on unmap
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-6-fc2a400f9e83@gmail.com>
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
---
This supersedes "drm/imagination: Don't retry a failed unmap in
pvr_vm_unmap_all()" [1]. Instead of dropping a failed unmap in
software, which left either a leak or a GPU use-after-free, the unmap
can no longer fail.

[1] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com/
---
 drivers/gpu/drm/imagination/pvr_vm.c | 38 ++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 286934e294da4..43f0f5786a23f 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -881,32 +881,32 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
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
+	bind_op.mmu_op_ctx = NULL;
+	pvr_vm_bind_op_fini(&bind_op);
 	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 

-- 
2.43.0

