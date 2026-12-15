Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D03B606A339
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRVcF0rm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71A2710E5F3;
	Tue, 15 Dec 2026 14:53:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB3FA10E8E2;
 Tue, 15 Dec 2026 14:53:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C2D1B4536E;
 Tue, 15 Dec 2026 14:53:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797346428;
 b=AAjjNsp7DYmwsgxVCWG4AqUGiIwHCVg+9XLCBzZyFWir7cJvVWIWzRT10PHlofCOr1qV
 K7kk5HwKUlCjHxO6GzvGYe9XXK0mtwKEkOIyPOfrcBtV2SppVW1d1Ib8rkQ3oXwUTLkd9
 dcztOyBQFQ0AyvwvmTRnN6z2lXC5gG0YvT8jig+DzUa9RD42ZoEMpxJXmhdvJ+Hj5UjoG
 mMPZMt4+hwoTTSwF3UvIelo527YV5P5jzEfGGdVDf/glzlivK9AjnFZxM5eHxhxAKKU5r
 H45tk1C69Q/J2dSO9P9cQNiF0eV4UmScB2zPHDqYvLFmvkJhJnv0+ARkatXjEUY4reg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797346428;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=zPTrTX5aCS9lfsSQv9WXPuFx8bw6ej+ZZLWE61Jwrro=;
 b=1tRguN0k6PMqQe7JZIUqIvdR2xMD9bV2x5CzupQZqJFr/e0JWqhFIgLusZ7UuAAQ5Yba
 6IzG46fXyCfzHuw1DHjx5Ay0eMzSrh9y34dAH2c+mdI6wA/S7cbuP9nnOp5dJmLJVNBO4
 zhcS1kf4PuDbeh4ckZSTu6OZNy277R0bktboL42nXU/a1kBLjY/HXPeY5UFCr9JbG10mW
 6HWKKa08S2ZuClDK8J+mVMKgsjCOGWSpTu9ScvlppMaGaTDesYoY7RKAYvYX+dFmKBs52
 UJmW1qYNlmiBetv65G3i7e7lT2vFFcpiFWkIzz7ZjcxfoEoV+ErvYoxFb6oe9LDS69A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2074E1F0156A;
 Tue, 15 Dec 2026 14:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797346428;
 bh=zPTrTX5aCS9lfsSQv9WXPuFx8bw6ej+ZZLWE61Jwrro=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LRVcF0rmnIB8GAMwU+gOmlLILBtt3zJ35d7O3oMngf1IearCBydNhGzn0KGFYOQF5
 dliLB4SQ7xQVWofS4Nt5ZJTGr3mAHze1lyhyCWUfj/EQmEEHVgEU8RBAi9Fg00idJL
 EsiHPfjs3ADcJGswq14kcPLhlbhaIPYVBCejH5eJen+Nk5X8u5+SKAEwh41/uYigR0
 Wt7C7mq4al5ah3zgtXke2JL8YPpARmwyxDPBU8tfIBvp9MuAgR191GvbOQjXcR/Ah1
 SHcG+vt1IMDlTvZn/yt85Y9MgIF9XFipWyWgW+E+zdhwuKsGNn/jgcmHNaoexofdR0
 kh/0ssECVgntw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A7C2C541E6;
 Tue, 15 Dec 2026 14:53:46 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Date: Tue, 15 Dec 2026 14:53:46 +0000
Subject: [PATCH v2 1/2] drm/xe: Limit the sg segment size of dma-buf
 mappings of TT BOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id>
References: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
In-Reply-To: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bagus Hanindhito <hanindhito@bagus.my.id>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797346426; l=4743;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=iKYOCAfDFoIxXCU0YBKqEkY1BApSqPcuz0htnEx+eJY=;
 b=Hw9f17Jf4R4zOn6OseWXTwBLzP5p610ahFD0fSciznfpxA3F2ql7gRpdrqMS6WVp3ZC7Kh3gZ
 jkdvy9PhdnJDLZmpnoR2RWyahahR8ow7EI2Wrd/6g7E9oQ6UJYuT7Nd
X-Developer-Key: i=hanindhito@bagus.my.id; a=ed25519;
 pk=0+Cz2ZVMrTO0M0BA4K5O3pTzRtODR/t9e15u1KX/sz4=
X-Endpoint-Received: by B4 Relay for hanindhito@bagus.my.id/20261208 with
 auth_id=1807
X-Original-From: Bagus Hanindhito <hanindhito@bagus.my.id>
Content-Transfer-Encoding: 7bit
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
Reply-To: hanindhito@bagus.my.id
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bagus Hanindhito <hanindhito@bagus.my.id>

xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
drm_prime_pages_to_sg(). That function limits the segment size with
dma_max_mapping_size() of the exporting device, not with the
max_segment_size that xe sets with dma_set_max_seg_size(). These are
separate limits: dma_max_mapping_size() comes from the DMA backend, and
the direct and IOMMU backends return SIZE_MAX unless swiotlb bounce
buffering is used. sg_alloc_table_from_pages_segment() truncates that to
UINT_MAX, so physically contiguous pages are merged into segments of up
to 4 GiB - 4 KiB.

When the importer is behind an IOMMU, iommu_dma_map_sg() pads segments
so that none of them crosses the importer's DMA segment boundary (4 GiB
for PCI devices) and adds the padding to the length of the previous
segment. With segments larger than 2 GiB, this can overflow the 32-bit
sg->length.

Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
overflows") the length wraps, iommu_map_sg() maps less than the
allocated IOVA range and the error path frees the IOVA range without
unmapping it. Every retry of the mapping then logs
"DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
that commit iommu_dma_map_sg() catches the overflow and the mapping
fails: -EOVERFLOW internally, returned to the caller as -EINVAL. Either
way a second GPU cannot import the BO.

This is the overflow that xe_sg_segment_size() already avoids for the
sg tables of xe's own TT mappings. Build the dma-buf sg table with
sg_alloc_table_from_pages_segment() and xe_sg_segment_size() of the
importing device, since the padding follows the importer's segment
boundary.

Also round the limit down to a multiple of 2 MiB. The limit is
2 GiB - 4 KiB on these GPUs, and the padding after segments of that
size can then be a non-multiple of 2 MiB. Such padding shifts the DMA
addresses of the rest of the BO relative to their offset in the BO,
modulo 2 MiB, and xe_pt_hugepte_possible() then rules out 2 MiB GPU
pages for that part when the BO is bound at a 2 MiB aligned GPU VA.

Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
mode: an 8 GiB host USM allocation in a Level Zero context spanning both
GPUs, used from the second GPU, made VM_BIND on that GPU fail. With this
patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly to
and from the second GPU, with no DMAR errors.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
Cc: stable@vger.kernel.org
Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
---
 drivers/gpu/drm/xe/xe_dma_buf.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 90c9b90de55..25961d8ee7a 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -119,6 +119,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 	struct xe_bo *bo = gem_to_xe_bo(obj);
 	struct drm_exec *exec = XE_VALIDATION_UNSUPPORTED;
 	struct sg_table *sgt;
+	unsigned int max_seg;
 	int r = 0;
 
 	if (xe_bo_is_purged(bo))
@@ -138,11 +139,34 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 
 	switch (bo->ttm.resource->mem_type) {
 	case XE_PL_TT:
-		sgt = drm_prime_pages_to_sg(obj->dev,
-					    bo->ttm.ttm->pages,
-					    obj->size >> PAGE_SHIFT);
-		if (IS_ERR(sgt))
-			return sgt;
+		sgt = kmalloc_obj(*sgt);
+		if (!sgt)
+			return ERR_PTR(-ENOMEM);
+
+		/*
+		 * iommu_dma_map_sg() pads segments so that none of them crosses
+		 * the importer's DMA segment boundary, and the padding of a
+		 * segment close to 4 GiB can overflow sg->length. Limit the
+		 * segments to xe_sg_segment_size() of the importer instead of
+		 * the dma_max_mapping_size() that drm_prime_pages_to_sg() uses.
+		 *
+		 * Also round the limit down to 2 MiB. Otherwise the padding after
+		 * full-size segments can be a non-multiple of 2 MiB, which shifts
+		 * the DMA addresses of the rest of the BO off their 2 MiB phase
+		 * and rules out 2 MiB GPU pages for it in the importer.
+		 */
+		max_seg = xe_sg_segment_size(attach->dev);
+		if (max_seg >= SZ_2M)
+			max_seg = round_down(max_seg, SZ_2M);
+		r = sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
+						      obj->size >> PAGE_SHIFT, 0,
+						      obj->size,
+						      max_seg,
+						      GFP_KERNEL);
+		if (r) {
+			kfree(sgt);
+			return ERR_PTR(r);
+		}
 
 		if (dma_map_sgtable(attach->dev, sgt, dir,
 				    DMA_ATTR_SKIP_CPU_SYNC))

-- 
2.51.0


