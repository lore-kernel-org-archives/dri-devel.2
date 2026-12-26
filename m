Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8490606A31F
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADt2/L6E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA3EE10E78E;
	Sat, 26 Dec 2026 19:07:03 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D894210E6B7
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:06:46 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-3282db206d3so5788455eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312006; x=1798916806; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0tM6LZxZNOBXGg8KixHjTV9LTvJOwn0AHTZv9qqD0M4=;
 b=ADt2/L6E0YkBzgDXwEJjPNOmjmT8wpovEYrBrO4VLSMVi13OBnSSU0dpdQ+yBewRBc
 VvEtXV6bWKyBiUyfRUIgZm6yvTERmFhSHyKLAHDed/qNDelhfy6oHeYBNn7lIXM88iqY
 pvudHD+QYZRAeXCvx0uKxn8fuo8Z1gDN+0wmELjGpqI3YZl3LYJNDcmhFBxhdQbPK47R
 J/VAmhxTbU+atomrFm24EyJJztudJvbwNzFNieR4enSgOFJKfirPJ65ARb/YkFUL0Rj1
 rsyXsQifg2DmjZ4PjFll5ng6wjUAAIDFrw02bYdvH/O8s+3gyufO4IjPLPb+0001VoD2
 JIEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312006; x=1798916806;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0tM6LZxZNOBXGg8KixHjTV9LTvJOwn0AHTZv9qqD0M4=;
 b=dd3zhf8uX14CI/ErwueqKbHa7F2vC3ETUdoAarygmVl3saJ6LWOMh2P+WgbOHoiOcl
 e/Ebot/BnJH4UKdG/259sMMM0st9/I+v1In6JVw4hJMyJnBNOUp6ZOymnpYs6FeWAnMz
 ZeITPPqgNgllqNRiERREULxF4V9nngV+4WaQRyw6okEwtvTYqL2v1wF4HyxV4pAi7z0N
 IETZu+HV+dyD/3PVj90sJLrteW+LcCv1Ij6T7w9Jv7QcJQ/ouVm5+eezE1BT9iixL854
 j3/7e7QMdLInWW2/wjlMWPOgvn3OHofwLatvX1YJLiPmeX4ExQ8sZRUajITctYdUvyfq
 cG4A==
X-Forwarded-Encrypted: i=1;
 AL+hErFv+DeqbdngBSwZKL3CdUg8YwpWqKwenT+IEXE6bTR9JDX+lXHskfOGFiMOp3XEPRYKPKZo4GC20CA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLqmzsUnjv+oKcE8lUN1Xj2Rhp04O2c8M9+S26X99LH3etl+KE
 FBX6iLTqwqFnuLfuX8jc2VntBz3qvMRN2jWuchEpNywelUWunnP3fjUQ
X-Gm-Gg: AZFdTZdDtBkimIHulvBAbgHCE7BG3tYjRUeIZA29xF7MJdeyJh+m4YSgL1cdcU3/7oV
 YND7/UEyWUF0vwvqd8aEYMDKkV2vM6Ma0ow/ImMAf0Zv2tl31/gbY7X/pPMY0hDEE/wTtOFB7YF
 ovhjuCfmSuO08IV9COhPoo6dHoqgyWkB7us+H8X1kNkoprHx6vHuL5kezs8a1vp7O6MD7NKUB7w
 S6Eh4w4WC7UODU4cHwMTMk/mfIhnXO1O9vdSqNoNX2gNBeBT5JSOMQUvkvD4MBTmIb6+VIP8G1x
 T03H4XzTCC22j7DzBoUwoF/vSC1RqNUOlqVGwc3nQQH24WN97M8Xm67b3lL+ZxAyBLUStpsifqA
 NnxUSB+rj8e3qyaQQYWSe+QeNkMbTm/3oPXkmO8O9iaQeuyI2sbNfyMz0W+aC7HaZ3X5bUwyKWf
 QvZ9YKEVx0ooxt9MlP0qszvmss+GG2uvnB7z+5/l6iKs3uaeUZDR92Goxpbzc+VsPc8oTvxI67d
 fs1y+mp7T54QuWv2JQL3hFmSOPfSRUmXyj3yzsWUVMQF7DYWEvdI8T6AnNQzOZuLVQEAwoHNAbv
 X4WSzW9lVz18Be6yU8XpmYpFL+w8qB/U2lVeB7gZDygFM3iAoGcyka6Plz9hHyAd09tS
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id
 5a478bee46e88-38b2790fa5fmr22526772eec.15.1798312006088; 
 Sat, 26 Dec 2026 11:06:46 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:45 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:39 +0900
Subject: [PATCH v2 4/7] drm/imagination: Fix UAF of GEMs freed before the
 MMU flush
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-4-fb534da51a76@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jiwoo Kim <arpe1618@gmail.com>, 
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

When a VA is removed, its GEM must not be freed until the MMU has been
flushed. Otherwise, the GPU can still access it through the TLB (UAF).
Two cases break this order:

1. Whether to flush right away is decided by the op type, so only
   unmaps are. However, a map that overlaps existing mappings also
   removes VAs, and its flush is deferred until the next job submission.
2. drm_gpuva_unlink_defer() in the callbacks puts the vm_bo on the
   deferred cleanup list before the flush. The list is shared by the
   whole VM, so drm_gpuvm_bo_deferred_cleanup() on another thread can
   free the GEM before the flush.

Fix them as follows:

1. Decide by whether the op actually removed any VA, not by its type.
2. Only collect the removed VAs on a per-op list in the callbacks, and
   unlink them in fini(), after the flush.

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-203591@kernel.org/
Reported-by: Jiwoo Kim <arpe1618@gmail.com>
Link: https://lore.kernel.org/r/20261114062448.1513-1-arpe1618@gmail.com/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_vm.c | 46 +++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 9cac9a99a895..9fe8d0f96ce4 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -113,6 +113,9 @@ struct dma_resv *pvr_vm_get_dma_resv(struct pvr_vm_context *vm_ctx)
 struct pvr_vm_gpuva {
 	/** @base: The wrapped drm_gpuva object. */
 	struct drm_gpuva base;
+
+	/** @unlink_entry: Entry in &pvr_vm_bind_op.unlink_vas. */
+	struct list_head unlink_entry;
 };
 
 #define to_pvr_vm_gpuva(va) container_of_const(va, struct pvr_vm_gpuva, base)
@@ -163,6 +166,12 @@ struct pvr_vm_bind_op {
 	 */
 	struct pvr_vm_gpuva *next_va;
 
+	/**
+	 * @unlink_vas: Mappings removed by this op, unlinked by
+	 * pvr_vm_bind_op_unlink_vas() after the MMU flush.
+	 */
+	struct list_head unlink_vas;
+
 	/** @offset: Offset into @pvr_obj to begin mapping from. */
 	u64 offset;
 
@@ -215,13 +224,35 @@ static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
 {
 	pvr_mmu_op_context_sync(op->mmu_op_ctx);
 
-	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
-	if (op->type == PVR_VM_BIND_TYPE_UNMAP)
+	/*
+	 * Removing a mapping, by an unmap or by an overlapping map, must be
+	 * flushed immediately. Flushes for pure maps can be deferred.
+	 */
+	if (!list_empty(&op->unlink_vas))
 		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
 }
 
+/**
+ * pvr_vm_bind_op_unlink_vas() - Unlink the mappings removed by a bind op.
+ * @bind_op: Bind op context.
+ *
+ * Must only be called after the MMU flush.
+ */
+static void pvr_vm_bind_op_unlink_vas(struct pvr_vm_bind_op *bind_op)
+{
+	struct pvr_vm_gpuva *va, *tmp;
+
+	list_for_each_entry_safe(va, tmp, &bind_op->unlink_vas, unlink_entry) {
+		list_del(&va->unlink_entry);
+		drm_gpuva_unlink_defer(&va->base);
+		kfree(va);
+	}
+}
+
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
+	pvr_vm_bind_op_unlink_vas(bind_op);
+
 	drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
 
 	kfree(bind_op->new_va);
@@ -248,6 +279,8 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 	u64 offset_plus_size;
 	int err;
 
+	INIT_LIST_HEAD(&bind_op->unlink_vas);
+
 	if (check_add_overflow(offset, size, &offset_plus_size))
 		return -EINVAL;
 
@@ -315,6 +348,8 @@ pvr_vm_bind_op_unmap_init(struct pvr_vm_bind_op *bind_op,
 {
 	int err;
 
+	INIT_LIST_HEAD(&bind_op->unlink_vas);
+
 	if (!pvr_device_addr_and_size_are_valid(vm_ctx, device_addr, size))
 		return -EINVAL;
 
@@ -410,8 +445,7 @@ pvr_vm_gpuva_unmap(struct drm_gpuva_op *op, void *op_ctx)
 		return err;
 
 	drm_gpuva_unmap(&op->unmap);
-	drm_gpuva_unlink_defer(op->unmap.va);
-	kfree(to_pvr_vm_gpuva(op->unmap.va));
+	list_add_tail(&to_pvr_vm_gpuva(op->unmap.va)->unlink_entry, &ctx->unlink_vas);
 
 	return 0;
 }
@@ -463,8 +497,8 @@ pvr_vm_gpuva_remap(struct drm_gpuva_op *op, void *op_ctx)
 		ctx->next_va = NULL;
 	}
 
-	drm_gpuva_unlink_defer(op->remap.unmap->va);
-	kfree(to_pvr_vm_gpuva(op->remap.unmap->va));
+	list_add_tail(&to_pvr_vm_gpuva(op->remap.unmap->va)->unlink_entry,
+		      &ctx->unlink_vas);
 
 	return 0;
 }

-- 
2.43.0

