Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E0D606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fOExNDr/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CC9E10E406;
	Thu,  3 Dec 2026 08:29:38 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A7E610FF37
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 08:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796286570;
 bh=VS9NqmnxA338gdFH2581cFHFB7/K75Le3RGgD+rz7/o=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=fOExNDr//3D84K0cKSjkdS9yk0x+sYxEzR+OXXdoiB1Y+sPOx7VtXySTmR2uD+rM9
 jdc0wCYC7XtEjXo81Wv0PUlRMhrUYjSeHcNoj47l/5T4/qs1s9W0TE43H3H13gMu6W
 PhSrtJ/5PSyAIokxvzZjJjePNu3un51KDwNz5FpdyyBrJ6GzDbuuG9F4iPgAHuTvjl
 0zlUMB4R3OJkghAyyePP0Ra4wWuxcDGXnSHAk0hE1ndXXyhHKL09MQd57+O+Z+g1Af
 RBLBb9uSpJ7mEc6UVd4hWCXKxw2NBzds/+QedB5tF2l294taFF7MmGAdd6UpxPfrW7
 PJuxEgmN5dtcg==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 8077917E079B;
 Thu, 03 Dec 2026 09:29:30 +0100 (CET)
Date: Thu, 3 Dec 2026 09:29:25 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Dominik Maier <dmnk@google.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 dri-devel@lists.freedesktop.org, dmnk+artist@google.com
Subject: Re: [PATCH] drm/panthor: Check DMA scatterlist for huge page unmap
 alignment
Message-ID: <20261203092925.566bbb67@fedora1.home>
In-Reply-To: <20261203020418.3571762-1-dmnk@google.com>
References: <20261203020418.3571762-1-dmnk@google.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 02:04:18 +0000
Dominik Maier <dmnk@google.com> wrote:

> panthor_gpu_init() sets the maximum DMA segment size to UINT_MAX, so
> contiguous base pages coalesce into 2 MiB scatterlist segments mapped
> with block PTEs. However, iova_mapped_as_huge_page() only checks the
> backing folio size, which stays at PAGE_SIZE and is NULL on imported
> DMA-BUF objects.
> 
> Splitting such a mapping skips 2 MiB alignment and causes io-pgtable to
> reject the partial block unmap while drm_gpuvm still unlinks the VMAs.
> This leaves freed physical pages mapped read-write in the GPU page
> tables after the buffer object is closed, and dereferences NULL on
> imported buffers.
> 
> Check the pre-split VMA range and walk bo->dmap.sgt in
> iova_mapped_as_huge_page() to test whether the 2 MiB region is backed by
> an aligned DMA segment.
> 
> Fixes: 8e7460eac786 ("drm/panthor: Support partial unmaps of huge pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dominik Maier <dmnk@google.com>
> ---
> Found with an AI-assisted code review tool (ARTIST) and verified in an
> ARM64 QEMU guest by splitting a coalesced 2 MiB shmem mapping.

Uh sorry. We do have a fix for that here [1], it just never got pushed
to drm-misc-fixes :-(.

[1]https://lore.kernel.org/dri-devel/20260924-panthor-fix-partial-unmap-v2-0-59a68a1f9e14@collabora.com/

> 
>  drivers/gpu/drm/panthor/panthor_mmu.c | 42 +++++++++++++++++++++------
>  1 file changed, 33 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
> index 86d0b8f..195b418 100644
> --- a/drivers/gpu/drm/panthor/panthor_mmu.c
> +++ b/drivers/gpu/drm/panthor/panthor_mmu.c
> @@ -2294,16 +2294,40 @@ static int panthor_gpuva_sm_step_map(struct drm_gpuva_op *op, void *priv)
>  }
>  
>  static bool
> -iova_mapped_as_huge_page(struct drm_gpuva_op_map *op, u64 addr)
> +iova_mapped_as_huge_page(const struct drm_gpuva *va, u64 addr)
>  {
> -	struct panthor_gem_object *bo = to_panthor_bo(op->gem.obj);
> -	const struct page *pg;
> -	pgoff_t bo_offset;
> +	u64 aligned_va = ALIGN_DOWN(addr, SZ_2M);
> +	struct panthor_gem_object *bo;
> +	struct scatterlist *sgl;
> +	struct sg_table *sgt;
> +	unsigned int count;
> +	u64 bo_offset;
> +
> +	if (!va->gem.obj || aligned_va < va->va.addr ||
> +	    va->va.addr + va->va.range - aligned_va < SZ_2M)
> +		return false;
>  
> -	bo_offset = addr - op->va.addr + op->gem.offset;
> -	pg = bo->backing.pages[bo_offset >> PAGE_SHIFT];
> +	bo = to_panthor_bo(va->gem.obj);
> +	sgt = bo->dmap.sgt;
> +	if (!sgt)
> +		return false;
> +
> +	bo_offset = aligned_va - va->va.addr + va->gem.offset;
> +	for_each_sgtable_dma_sg(sgt, sgl, count) {
> +		dma_addr_t paddr = sg_dma_address(sgl);
> +		size_t len = sg_dma_len(sgl);
> +
> +		if (len <= bo_offset) {
> +			bo_offset -= len;
> +			continue;
> +		}
> +
> +		paddr += bo_offset;
> +		len -= bo_offset;
> +		return IS_ALIGNED(paddr, SZ_2M) && len >= SZ_2M;
> +	}
>  
> -	return folio_size(page_folio(pg)) >= SZ_2M;
> +	return false;
>  }
>  
>  static void
> @@ -2327,7 +2351,7 @@ unmap_hugepage_align(const struct drm_gpuva_op_remap *op,
>  	 */
>  	if (op->prev && aligned_unmap_start < *unmap_start &&
>  	    op->prev->va.addr <= aligned_unmap_start &&
> -	    (is_sparse || iova_mapped_as_huge_page(op->prev, *unmap_start))) {
> +	    (is_sparse || iova_mapped_as_huge_page(op->unmap->va, *unmap_start))) {
>  		*unmap_range += *unmap_start - aligned_unmap_start;
>  		*unmap_start = aligned_unmap_start;
>  	}
> @@ -2337,7 +2361,7 @@ unmap_hugepage_align(const struct drm_gpuva_op_remap *op,
>  	 */
>  	if (op->next && aligned_unmap_end > unmap_end &&
>  	    op->next->va.addr + op->next->va.range >= aligned_unmap_end &&
> -	    (is_sparse || iova_mapped_as_huge_page(op->next, unmap_end - 1))) {
> +	    (is_sparse || iova_mapped_as_huge_page(op->unmap->va, unmap_end - 1))) {
>  		*unmap_range += aligned_unmap_end - unmap_end;
>  	}
>  }
> 
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

