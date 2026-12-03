Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B545606A32D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ95w2X0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AB4410E68B;
	Thu,  3 Dec 2026 02:04:28 +0000 (UTC)
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED47310E68B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 02:04:21 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4b9fde3044dso100515515e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 18:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796263460; x=1796868260;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lx5mjigH8S6fPhNnnS5Ny1ftyd25EVX9w2lnGQ3JLS4=;
 b=ZJ95w2X0UrNpCkFiU/YZq1JBLixV/q6//ORXRl18wyOKIExD+vAfMYe2KZ/xHEGy37
 Tu1sQoWttLPo+b6fodlG1eyvQlRNmiPBMA1Y1Dx7owtymqa5BaLvaBpuFvoJPM7umWv1
 t1JJjZhGAD69BfxpPOVm0F32oaooVpJjOTtMVmcf0drV7dwiWpbvLCn4etyC9M4l7iTm
 A3u5XdQJpHhn8w9SCsiR+73D11X6WM01Sxcqjl+FM68c4oFHtUS8y7VrT+djBcCSEuMT
 6RccnGu0sISnzBJ830GG5tV1L6z+dGoalRdmfIHWvKNG8+Almj8BiBs2IJuZvjOGwcB6
 GHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796263460; x=1796868260;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lx5mjigH8S6fPhNnnS5Ny1ftyd25EVX9w2lnGQ3JLS4=;
 b=u03hDSyeXvojbQ81mUTtJYDAfa0+lmuqspQgMzrw44ITDsIQs4jj4tp07Z9zA0er6Z
 irTzJO/WSHnXgdyUgNKhJw75sBcYqPxhRObs0pGwe0xYVXBc6o9xbEDKLTloyQJP+mIo
 im8HC9Renes1X4umiBVQhD9KVPkmCajDwwk9dPUqo1n+jpUomDycp2BbyR44Pu632rgi
 g/vjB1P62CGqoCom8xSN6KJE2gqVhm14qwnVslrNMIZe1NudyaONkXEsESzNAZNru/KR
 2j2MXMj5t0ucjciyYczGE2xqGf0msM6rLN59V4aOfZvcfqwFI1RWuVadydiWcEVO8v9v
 2D7g==
X-Gm-Message-State: APuU4Z8wxYEQL9mViwaFo2tnQKgRSNCZCpl2jLcLmHfKei513wfaXhOn
 jA1cdSygxN7s55NrGGfBmzTxtmymVRuOh25iv1OjoU+CNmY2uJQP1whSb8/CQfEJfjjvE0mNNQ=
 =
X-Received: from wmbjd22.prod.google.com
 ([2002:a05:600c:68d6:b0:4bb:5200:da9e])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4f4e:b0:4bb:6c71:b268
 with SMTP id 5b1f17b1804b1-4bb8882672fmr860150155e9.6.1796263459869; Wed, 02
 Dec 2026 18:04:19 -0800 (PST)
Date: Thu,  3 Dec 2026 02:04:18 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.663.g77904e546d
Message-ID: <20261203020418.3571762-1-dmnk@google.com>
Subject: [PATCH] drm/panthor: Check DMA scatterlist for huge page unmap
 alignment
From: Dominik Maier <dmnk@google.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>
Cc: dri-devel@lists.freedesktop.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

panthor_gpu_init() sets the maximum DMA segment size to UINT_MAX, so
contiguous base pages coalesce into 2 MiB scatterlist segments mapped
with block PTEs. However, iova_mapped_as_huge_page() only checks the
backing folio size, which stays at PAGE_SIZE and is NULL on imported
DMA-BUF objects.

Splitting such a mapping skips 2 MiB alignment and causes io-pgtable to
reject the partial block unmap while drm_gpuvm still unlinks the VMAs.
This leaves freed physical pages mapped read-write in the GPU page
tables after the buffer object is closed, and dereferences NULL on
imported buffers.

Check the pre-split VMA range and walk bo->dmap.sgt in
iova_mapped_as_huge_page() to test whether the 2 MiB region is backed by
an aligned DMA segment.

Fixes: 8e7460eac786 ("drm/panthor: Support partial unmaps of huge pages")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
Found with an AI-assisted code review tool (ARTIST) and verified in an
ARM64 QEMU guest by splitting a coalesced 2 MiB shmem mapping.

 drivers/gpu/drm/panthor/panthor_mmu.c | 42 +++++++++++++++++++++------
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index 86d0b8f..195b418 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -2294,16 +2294,40 @@ static int panthor_gpuva_sm_step_map(struct drm_gpuva_op *op, void *priv)
 }
 
 static bool
-iova_mapped_as_huge_page(struct drm_gpuva_op_map *op, u64 addr)
+iova_mapped_as_huge_page(const struct drm_gpuva *va, u64 addr)
 {
-	struct panthor_gem_object *bo = to_panthor_bo(op->gem.obj);
-	const struct page *pg;
-	pgoff_t bo_offset;
+	u64 aligned_va = ALIGN_DOWN(addr, SZ_2M);
+	struct panthor_gem_object *bo;
+	struct scatterlist *sgl;
+	struct sg_table *sgt;
+	unsigned int count;
+	u64 bo_offset;
+
+	if (!va->gem.obj || aligned_va < va->va.addr ||
+	    va->va.addr + va->va.range - aligned_va < SZ_2M)
+		return false;
 
-	bo_offset = addr - op->va.addr + op->gem.offset;
-	pg = bo->backing.pages[bo_offset >> PAGE_SHIFT];
+	bo = to_panthor_bo(va->gem.obj);
+	sgt = bo->dmap.sgt;
+	if (!sgt)
+		return false;
+
+	bo_offset = aligned_va - va->va.addr + va->gem.offset;
+	for_each_sgtable_dma_sg(sgt, sgl, count) {
+		dma_addr_t paddr = sg_dma_address(sgl);
+		size_t len = sg_dma_len(sgl);
+
+		if (len <= bo_offset) {
+			bo_offset -= len;
+			continue;
+		}
+
+		paddr += bo_offset;
+		len -= bo_offset;
+		return IS_ALIGNED(paddr, SZ_2M) && len >= SZ_2M;
+	}
 
-	return folio_size(page_folio(pg)) >= SZ_2M;
+	return false;
 }
 
 static void
@@ -2327,7 +2351,7 @@ unmap_hugepage_align(const struct drm_gpuva_op_remap *op,
 	 */
 	if (op->prev && aligned_unmap_start < *unmap_start &&
 	    op->prev->va.addr <= aligned_unmap_start &&
-	    (is_sparse || iova_mapped_as_huge_page(op->prev, *unmap_start))) {
+	    (is_sparse || iova_mapped_as_huge_page(op->unmap->va, *unmap_start))) {
 		*unmap_range += *unmap_start - aligned_unmap_start;
 		*unmap_start = aligned_unmap_start;
 	}
@@ -2337,7 +2361,7 @@ unmap_hugepage_align(const struct drm_gpuva_op_remap *op,
 	 */
 	if (op->next && aligned_unmap_end > unmap_end &&
 	    op->next->va.addr + op->next->va.range >= aligned_unmap_end &&
-	    (is_sparse || iova_mapped_as_huge_page(op->next, unmap_end - 1))) {
+	    (is_sparse || iova_mapped_as_huge_page(op->unmap->va, unmap_end - 1))) {
 		*unmap_range += aligned_unmap_end - unmap_end;
 	}
 }

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1.911.g883d8bcb20-goog

