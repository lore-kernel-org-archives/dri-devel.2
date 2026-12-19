Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D5A606A331
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALncyvHt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9013410E5C1;
	Sat, 19 Dec 2026 07:39:38 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77D1110E62A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:39:29 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f58417f925so3370965ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797665969; x=1798270769; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cey9COYgW9ZEN1hQfntmOzCAAZkjnO0Qwu+IE1uM7G0=;
 b=ALncyvHtDSSdx30JO56vl0M9bjYXpvH83KMIyld3QTa/oGjz9cLl7WKDRVv8VWMwj+
 idykNMdNcuKxaxjzz8rjcRQBRVWQ3Y8iEDeT5RHEQOo1xbDKbXmgillrgNcwvg03aN8n
 ZT8H87YXcEf5TDW2J6CGivpqBGnhrmYTPPKKZV9usAbhdqkJq8gzWOUPQ2X2I0nb6M04
 dMmnlKyBAxxpNVM4aEXOE09IvRluJEdcxqh27PTEQsWq+kN0SH2acLq7lFV914U6BbkB
 nljqNXR2oSe8U5lU6TgmS7N04WW1KiHqDp7s9md00ZMVICB2btjGq/X4e3emrv5Wa0MJ
 22Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797665969; x=1798270769;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cey9COYgW9ZEN1hQfntmOzCAAZkjnO0Qwu+IE1uM7G0=;
 b=XbxoQSxMMA1SNH3gzYt1ekhMqj3Rrgfox5Qgoi73heZyL1cxZIjjGV4i6Zt2rO8HuV
 a0paULr+ojx5n7GmCrwaSQkMTS7oMm5SEm//cT6wN5Ev/HAKYUje+Lp0RZHM7ZfEgSPq
 07UO0EHf23POsnnt9UnuYkAEsRgTXmN32+7srmnsZue4b/VD4L1KNc3RXJkuTUpsEEUd
 lqiqJuxyMo8s2jvRJkmN9/5gKPK3CbafP+1SWxP7yhnU4JbmIjDXWm32/u8Isx1yWaBj
 4rZYIouulqoYA4yAg9J/TnomThIHVRFSLhCzBp4F6XcZOo8I88oxK/OjBMLMziQQbhBA
 N58g==
X-Forwarded-Encrypted: i=1;
 AL+hErFlFKfkTUhNsRGYpe7ax0+A2g+IhwK9yhP6aCnYIyRiUXkzSyuZUGXOr58oJMQnMS5AUpJlmaZBolI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEe7oqCVfduHpU/PuHaWGnvyPwFE6lt5w36qizmeb66eVBAzWMb
 YgVhJ/sgUX1FjEvBIyF86ST6rSLGX2fWaaqX98IUiGAgiFgdKW8jlmm1wrKg4Q==
X-Gm-Gg: AZFdTZfK3XIdp6Jta7iBTk6FhHE7n49DGu0PWQK9a7XkrSM5XVRGcM76DmpXUXIneLk
 ROvRTUwGcW5PcmsqNuwvuuqKhaLuv3PDwi7juE3cNkQC3SDbp8LBwgAD5E3PSzXE4e9FZbz1zsi
 pBvNSUWQmr12dJ+F7IdVjVyhynU5YrLfuR6/Xgv20v6E1Fm32RA1Lhf71WjUsk7WMlMuzX6T9jY
 x4AOOhmtEfJ4Ok0rcsTqffV27XdtvSHGhBeL2s8u+dpZHpymgxidD5Mra12MeAYbOMCi9Y9njVM
 LrVkgqZJWx/OXEA7NURf5My+K+r7RvNJrBfcLrhswsk4uk4z9lu8IizbO0cETvshd6+OyrhEsLZ
 mrjWKBQoejEpGheQHtLYx28ICCx8v9PPaBD14Lwbaf7u+QRrOcw1Z776SBxCVCWpVo53CyXyc8p
 Qm4MKQrPu12jjLWuodV4MT5mTHnIxR9qZxOm+Z0vIGYOgU1HIIpDFzgYudlCm3q6yaYtIhVLNRd
 ieGnNuJydK2Gij/xoM9BbfAKjvN0uw2Afp7+YakD8eZrouGXEfsQyiJOzTqTmUMvaWLYUK+yD0E
 fI4y7jBTpTOBYmwsxZwy34zV+WwofcDmdh9Y61CSznAaRKw=
X-Received: by 2002:a17:903:35c6:b0:2f5:3b72:cab0 with SMTP id
 d9443c01a7336-2f58cff0990mr7790665ad.27.1797665968863; 
 Fri, 18 Dec 2026 23:39:28 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 23:39:28 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:09 +0900
Subject: [PATCH 4/7] drm/imagination: Fix UAF of removed VAs before the MMU
 flush
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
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
 Jiwoo Kim <arpe1618@gmail.com>, Gyeyoung Baek <gye976@gmail.com>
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

The unmap and remap callbacks unlink the removed VA right away. The
problem is when that VA holds the last reference to its vm_bo: the vm_bo
and the GEM pages can be freed as soon as it is unlinked. But the
callbacks run before the MMU flush, so the GPU TLB still holds
translations to those pages. The GPU can therefore reach the freed pages
(use-after-free). Defer the unlink to fini(), the release stage after
the flush: collect the VAs on a per-op list in the callbacks and unlink
them all in fini().

Also fix a missing flush for maps that overwrite existing mappings. A
map can also need an immediate flush: when it overlaps existing
mappings, the overlapped parts are removed. However, the flush
condition only checked for unmaps, so the flush of such a map was
deferred until the next job submission. In the meantime, the GPU could
hit a use-after-free. Flush such maps immediately as well.

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-203591@kernel.org/
Reported-by: Jiwoo Kim <arpe1618@gmail.com>
Link: https://lore.kernel.org/r/20261114062448.1513-1-arpe1618@gmail.com/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_vm.c | 46 +++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 887de2ce274b8..286934e294da4 100644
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
+	if (op->type == PVR_VM_BIND_TYPE_UNMAP || !list_empty(&op->unlink_vas))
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

