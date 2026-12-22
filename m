Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DEF606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZ2jwEIj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD9A810EFDB;
	Tue, 22 Dec 2026 13:36:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9823A10EFDB;
 Tue, 22 Dec 2026 13:36:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C2D0E6021D;
 Tue, 22 Dec 2026 13:36:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFE71F000D9;
 Tue, 22 Dec 2026 13:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797946595;
 bh=l6YnEvXXGLQ0zAZ2VX94DF1T8HUDyMpzJV1dXMZoUqo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fZ2jwEIjvglCNq8lSsevjDjEybCrdAEPr676Hr1YVv9dD4WdEp5WZMXBgeQfbI0H/
 uel8A1KJNi/zTUs5qlfDs0Y1uZXIw++KdIBNOxAfgJ0ksZC4NiYoJf7f1U3BBupfcB
 6FsuCfd4myi6tHyE6QNW2M00lmtGC1u0c8RzBkINgWwr59nH9rgHy4J3qhixHgxdyn
 rns+l6n+POuBWOeLa7sexk88MxPSWco8CgeGhQn42qAZ5TDLRlXTbY57w8iIv8iDr/
 E2jONac86DNEJ2JaZ6NpIffYz2OTIAN73RjWy4vCA81vHtuN9L+DPluIff28QrxkA+
 A9lDIf7xwRRng==
Message-ID: <sashiko-outbox-284403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] drm/ttm, drm/xe: Introduce TTM_TT_FLAG_PARTIAL
 for partially backed-up tts
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222131633.187645-4-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
 <20261222131633.187645-4-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:36:34 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/ttm: ttm_bo_pipeline_gutting() leaks partial tt pages and
  accounting
- [Medium] drm/xe: xe_bo_set_purgeable_shrinker() ignores
  TTM_TT_FLAG_PARTIAL tts
- [Medium] drm/xe: head-of-line partial BOs starve shrinker via full
  remaining_pages scan
- [Low] drm/ttm: ttm_pool_backup() rescans from index 0 on partial
  re-entry
- [Low] drm/ttm: ttm_pool_backup() treats valid DMA address 0 as
  unmapped
- [Low] drm/ttm: ttm_tt_restore() scans all pages on every failed
  restore
- [Low] drm/xe: xe_bo_count_numa_pages() omits in-flight restored
  sub-pages
- [Low] drm/ttm: pgoff_t remaining_pages grows struct ttm_tt past 64
  bytes
--

commit cb68c4c2e47b7926c3ec7b777bf752421c471c14
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/ttm, drm/xe: Introduce TTM_TT_FLAG_PARTIAL for partially backed-up tts

This commit adds TTM_TT_FLAG_PARTIAL and ttm_tt::remaining_pages so that
partially backed-up ttm_tt objects remain on the evictable LRU for continued
shrinking, and updates xe's shrinker accounting, BO move handling, and NUMA
debug dump accordingly.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 6894536e85ce3..7d228b78cc7a9 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c

[ ... ]

> @@ -1120,9 +1253,18 @@ long ttm_pool_backup(struct ttm_pool *pool, struct=
 ttm_tt *tt,
> =20
>  			order =3D ttm_pool_page_order(pool, page);
>  			num_pages =3D 1UL << order;
> -			if (tt->dma_address)
> +			if (tt->dma_address && tt->dma_address[i]) {
>  				ttm_pool_unmap(pool, tt->dma_address[i],
>  					       num_pages);
> +				/*
> +				 * Don't unmap again on partial re-entry.
> +				 * Pages left resident are never re-mapped;
> +				 * restore copies them into newly mapped
> +				 * pages.
> +				 */
> +				memset(&tt->dma_address[i], 0,
> +				       num_pages * sizeof(*tt->dma_address));
> +			}
>  			if (flags->purge) {

[Severity: Low]
Can this skip ttm_pool_unmap() when a page is validly mapped at DMA bus
address 0?

Under the Linux DMA API, 0 is a valid dma_addr_t and DMA_MAPPING_ERROR is
the invalid sentinel; ttm_pool_map() only rejects dma_mapping_error().
Both here and in ttm_pool_restore_abort(), using 0 as the unmapped marker
would leak the IOMMU/SWIOTLB mapping if a driver using tt->dma_address
gets address 0.  Using DMA_MAPPING_ERROR as the sentinel (or unmapping
committed pages inside ttm_pool_restore_abort() and skipping this loop on
partial tts) would avoid that.

[ ... ]

> @@ -1136,6 +1278,14 @@ long ttm_pool_backup(struct ttm_pool *pool, struct=
 ttm_tt *tt,
>  	if (flags->purge)
>  		return shrunken;
> =20
> +	/*
> +	 * The resident pages are now cached and unmapped, which is the state
> +	 * of a partial tt. Mark it as such already, so that the tt stays
> +	 * consistent also if not a single page can be backed up.
> +	 */
> +	tt->page_flags &=3D ~TTM_TT_FLAG_PRIV_POPULATED;
> +	tt->page_flags |=3D TTM_TT_FLAG_PARTIAL;

[Severity: Low]
Can repeated partial re-entries into ttm_pool_backup() cause quadratic
rescanning of tt->pages[]?

Because partial BOs stay on the normal LRU, each shrinker retry restarts
the backup loop at index 0 and steps through already-backed-up handles
one 4K page at a time while holding bo->base.resv.  On a large BO backed
up in small chunks under memory pressure, this scans O(K * N) entries
across K passes; for drivers populating tt->dma_address, the DMA-unmap
loop above also rescans all tt->num_pages entries on every non-purge
re-entry even when no restore was aborted.

> diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> index b645a18181843..6b561d70c9d58 100644
> --- a/drivers/gpu/drm/ttm/ttm_tt.c
> +++ b/drivers/gpu/drm/ttm/ttm_tt.c
> @@ -188,7 +188,7 @@ void ttm_tt_fini(struct ttm_tt *ttm)
>  		fput(ttm->swap_storage);
>  	ttm->swap_storage =3D NULL;
> =20
> -	if (ttm_tt_is_backed_up(ttm))
> +	if (ttm_tt_is_backed_up(ttm) || ttm_tt_is_partial(ttm))
>  		ttm_pool_drop_backed_up(ttm);
>  	if (ttm->backup) {
>  		ttm_backup_fini(ttm->backup);

[Severity: Medium]
Does ttm_bo_pipeline_gutting() also need to drop partial (and backed-up)
tts on its idle fast path?

When xe_ttm_bo_purge() validates an idle partial BO with an empty
placement (for example from xe_ttm_vram_purge_page() or on eviction of a
DONTNEED BO), ttm_bo_pipeline_gutting() calls ttm_tt_unpopulate(), which
returns immediately because TTM_TT_FLAG_PRIV_POPULATED is clear.
ttm_resource_free() then drops bo->resource off the LRU and the BO is
marked XE_MADV_PURGEABLE_PURGED, stranding the resident pages, backup
handles, and xe shrinker accounting until the GEM handle is closed.

[ ... ]

> @@ -300,10 +311,22 @@ int ttm_tt_restore(struct ttm_device *bdev, struct =
ttm_tt *tt,
>  {
>  	int ret =3D ttm_pool_restore_and_alloc(&bdev->pool, tt, ctx);
> =20
> -	if (ret)
> +	if (ret) {
> +		/*
> +		 * Let the shrinker reclaim pages made resident by the
> +		 * failed restore, and let drivers account for them.
> +		 */
> +		if (ttm_tt_is_backed_up(tt) &&
> +		    ttm_pool_restore_has_resident(tt)) {
> +			tt->page_flags &=3D ~TTM_TT_FLAG_BACKED_UP;
> +			tt->page_flags |=3D TTM_TT_FLAG_PARTIAL;
> +		}
> +		if (ttm_tt_is_partial(tt))
> +			tt->remaining_pages =3D ttm_pool_resident_pages(tt);
>  		return ret;
> +	}

[Severity: Low]
Can calling ttm_pool_resident_pages() here turn repeated interrupted
restores into O(K * N) scans of tt->pages[]?

Once a restore has made at least one page resident, every subsequent
-EINTR or -ENOMEM retry walks all tt->num_pages entries while holding
bo->base.resv.  Tracking remaining_pages incrementally in
ttm_pool_restore_commit() as each handle is restored would keep failed
restore retries O(1).

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index e1cb3a7754848..5d5162b02dc27 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -678,20 +698,38 @@ static int xe_ttm_tt_populate(struct ttm_device *tt=
m_dev, struct ttm_tt *tt,
>  	    !(tt->page_flags & TTM_TT_FLAG_EXTERNAL_MAPPABLE))
>  		return 0;
> =20
> -	if (ttm_tt_is_backed_up(tt) && !xe_tt->purgeable) {
> +	/*
> +	 * A purgeable backed-up tt was purged and holds neither pages nor
> +	 * handles. Partial tts are never purgeable: madvise only marks
> +	 * populated tts purgeable, and the shrinker purges those fully.
> +	 */
> +	if ((ttm_tt_is_backed_up(tt) || ttm_tt_is_partial(tt)) &&
> +	    !xe_tt->purgeable) {

[Severity: Medium]
What happens if userspace marks a partial BO DONTNEED via madvise?

xe_bo_set_purgeable_state() lowers the BO to XE_BO_PRIORITY_LOW and sets
XE_MADV_PURGEABLE_DONTNEED, but xe_bo_set_purgeable_shrinker() returns
early because !ttm_tt_is_populated(tt), leaving xe_tt->purgeable false
and remaining_pages accounted in shrinker->shrinkable_pages.  As a
result, the purgeable shrinker skips the BO with -EBUSY, the normal
shrinker backs up DONTNEED pages to swap instead of purging them, and
xe_shrinker_lru_young() skips XE_BO_PRIORITY_LOW assuming nothing there
belongs to shrinkable_pages.

[ ... ]

> @@ -1568,7 +1615,8 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, st=
ruct ttm_buffer_object *bo,
>  	if (needs_rpm && !xe_pm_runtime_get_if_active(xe))
>  		goto out_unref;
> =20
> -	*scanned +=3D tt->num_pages;
> +	old_remaining =3D ttm_tt_remaining_pages(tt);
> +	*scanned +=3D old_remaining;
>  	lret =3D ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
>  			     {.purge =3D false,
>  			      .writeback =3D flags.writeback,

[Severity: Medium]
Can a large partial BO at the head of the XE_PL_SYSTEM LRU starve the
shrinker?

ttm_bo_shrink() no longer moves partial BOs to the LRU tail, so the same
BO stays at the head of XE_PL_SYSTEM across scans.  Because xe_bo_shrink()
charges the full old_remaining to *scanned before ttm_bo_shrink() runs, a
large partial BO that makes little or no progress in Pass 1 immediately
pushes *scanned >=3D to_scan, causing xe_shrinker_walk() to skip Pass 2
(GPU wait) and Pass 3 (writeback) and draining do_shrink_slab()'s
total_scan and next_deferred budgets without reclaiming other BOs.

[ ... ]

> @@ -4358,8 +4403,10 @@ static void xe_bo_count_numa_pages(struct ttm_tt *=
tt, unsigned long *nodes)
>  {
>  	pgoff_t i;
> =20
> +	/* Backed-up pages of a partially backed-up tt are handles. */
>  	for (i =3D 0; i < tt->num_pages; ++i)
> -		nodes[page_to_nid(tt->pages[i])]++;
> +		if (!ttm_backup_page_ptr_is_handle(tt->pages[i]))
> +			nodes[page_to_nid(tt->pages[i])]++;
>  }

[ ... ]

> @@ -4413,6 +4461,10 @@ static void xe_bo_print_numa_info_locked(struct xe=
_bo *bo, unsigned long *nodes,
>  	}
> =20
>  	drm_printf(p, "total: %lu\n", total);
> +	if (tt && ttm_tt_is_partial(tt))
> +		drm_printf(p, "backed up: %lu\n",
> +			   (unsigned long)(tt->num_pages -
> +					   ttm_tt_remaining_pages(tt)));
>  }

[Severity: Low]
Does xe_bo_count_numa_pages() miss in-flight restored sub-pages after an
interrupted restore?

When ttm_tt_restore() fails mid-compound, the restored sub-pages live in
tt->restore->alloced_page while their tt->pages[] slots hold handle(0).
xe_bo_count_numa_pages() skips those handle(0) entries, whereas
ttm_tt_remaining_pages() includes them, so total + backed up undercounts
by restore->restored_pages.

> diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
> index 406437ad674bf..ddc9e25c10dd6 100644
> --- a/include/drm/ttm/ttm_tt.h
> +++ b/include/drm/ttm/ttm_tt.h

[ ... ]

> @@ -101,11 +111,14 @@ struct ttm_tt {
>  #define TTM_TT_FLAG_EXTERNAL_MAPPABLE	BIT(3)
>  #define TTM_TT_FLAG_DECRYPTED		BIT(4)
>  #define TTM_TT_FLAG_BACKED_UP	        BIT(5)
> +#define TTM_TT_FLAG_PARTIAL		BIT(6)
> =20
> -#define TTM_TT_FLAG_PRIV_POPULATED	BIT(6)
> +#define TTM_TT_FLAG_PRIV_POPULATED	BIT(7)
>  	uint32_t page_flags;
>  	/** @num_pages: Number of pages in the page array. */
>  	uint32_t num_pages;
> +	/** @remaining_pages: Number of resident (non-backed-up) pages. */
> +	pgoff_t remaining_pages;
>  	/** @sg: for SG objects via dma-buf. */
>  	struct sg_table *sg;
>  	/** @dma_address: The DMA (bus) addresses of the pages. */

[Severity: Low]
Could remaining_pages be a uint32_t placed in the existing 4-byte hole
after caching?

Since num_pages is uint32_t, remaining_pages is bounded by it.  Adding an
8-byte pgoff_t here grows struct ttm_tt on 64-bit from 64 to 72 bytes
(kmalloc-64 to kmalloc-96) and pushes embedding structs like
struct xe_ttm_tt and struct radeon_ttm_tt from kmalloc-96 to kmalloc-128.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131633.1876=
45-1-thomas.hellstrom@linux.intel.com?part=3D3
