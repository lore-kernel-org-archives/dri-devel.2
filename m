Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A63B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=np41hT64
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB6DF10E585;
	Thu, 17 Dec 2026 14:02:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EB8310E585;
 Thu, 17 Dec 2026 14:02:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9394061184;
 Thu, 17 Dec 2026 14:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA6E1F00936;
 Thu, 17 Dec 2026 14:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797516156;
 bh=2lUoqiHfLv4FEw5IZdJrgdlzycPCC7v6uYhVP+zf1jI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=np41hT64ntzrMx9/bfxB5nxXXSaSWZZTaFKcfdhHbvoD/4FwsxYP3L20nITib3Qr2
 7dtRiQDqVlE5s7qTqTPxwvjYTQqnaXb0PyWGIQtwt8GRVCEYUwVY7e0LeFIF4xPCIT
 lrUHrNPzbZEVUxZZVI+6UwVNinqKSqd7lR4r9FvTLZijmAj89J6xWW2t8gEXMQacXj
 qplNYqbYwO5d0Dkedg0Ym8JTenKBChMyFFGdpiGUUvr9SED65yYN5bK5oHxXmIk5vV
 Zo8744YPLgyM3epIkJJMWRrjzDtYyhScu+uX46SoCIvvjfbHGnmLuT6sJiv1MbLdbQ
 f4DqJpkd6mrHA==
Message-ID: <sashiko-outbox-275431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] drm/ttm, drm/xe: Introduce TTM_TT_FLAG_PARTIAL
 for partially backed-up tts
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217133735.39501-4-thomas.hellstrom@linux.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
 <20261217133735.39501-4-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:02:35 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/xe: partial BOs at LRU head starve shrinker via
  remaining_pages scan
- [Medium] drm/xe: xe_bo_set_purgeable_shrinker() ignores
  TTM_TT_FLAG_PARTIAL tts
- [Low] drm/ttm: ttm_pool_backup() rescans from index 0 on partial
  re-entry
- [Low] drm/ttm: ttm_pool_backup() treats valid DMA address 0 as
  unmapped
- [Low] drm/ttm: ttm_tt_restore() scans all pages on every failed
  restore
- [Low] drm/xe: xe_bo_has_pages() and NUMA debugfs omit
  TTM_TT_FLAG_PARTIAL
- [Low] drm/ttm: pgoff_t remaining_pages grows struct ttm_tt past 64
  bytes
--

commit b206a3fe7c5714496f03c59ca682c0e952ae169f
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/ttm, drm/xe: Introduce TTM_TT_FLAG_PARTIAL for partially backed-up tts

This commit introduces TTM_TT_FLAG_PARTIAL and ttm_tt::remaining_pages so
that partially backed-up or failed-restore tts stay on the normal LRU and
can be targeted for continued shrinking.  It also updates ttm_pool_backup(),
ttm_tt_restore(), and xe shrinker accounting to handle partial tts.

> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index 8c5de3a0506f1..d2fba06c9b4be 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> @@ -1163,7 +1163,7 @@ long ttm_bo_shrink(struct ttm_operation_ctx *ctx, s=
truct ttm_buffer_object *bo,
>  			     {.purge =3D flags.purge,
>  			      .writeback =3D flags.writeback});
> =20
> -	if (lret > 0) {
> +	if (lret > 0 && !ttm_tt_is_partial(bo->ttm)) {
>  		spin_lock(&bdev->lru_lock);
>  		ttm_resource_del_bulk_move_unevictable(bo->resource, bo);
>  		ttm_resource_move_to_lru_tail(bo->resource);

[Severity: Medium]
Can skipping ttm_resource_move_to_lru_tail() for partial BOs starve the
xe shrinker at the head of the XE_PL_SYSTEM LRU?

When a large partial BO backs up only a few pages before hitting -ENOMEM,
it stays at the head of the LRU while xe_bo_shrink() still charges the
entire old_remaining to *scanned.  If old_remaining exceeds to_scan,
__xe_shrinker_walk() exits before visiting any other BO, xe_shrinker_walk()
skips the GPU-wait and writeback passes, and do_shrink_slab() drains
total_scan on the same head-of-line BO on every shrinker pass.

[ ... ]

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

[Severity: Low]
Is 0 safe to use as an unmapped sentinel for tt->dma_address[]?

0 is a valid DMA bus address in the Linux DMA API (ttm_pool_map() checks
dma_mapping_error(), which tests DMA_MAPPING_ERROR).  If a page is mapped
at bus address 0, ttm_pool_backup() will skip ttm_pool_unmap() before
freeing it and leak the DMA mapping.  Using DMA_MAPPING_ERROR (here and in
ttm_pool_restore_abort()), or unmapping committed pages in
ttm_pool_restore_abort() so partial re-entries do not need a sentinel,
would avoid this.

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
Will repeated partial re-entries into ttm_pool_backup() cause O(N^2)
scanning over tt->pages[] on large BOs?

The backup loop immediately below always restarts at index 0 and steps
one handle at a time across every already-backed-up entry while holding
bo->base.resv.  In addition, the DMA-unmap loop above only checks
(tt->dma_address || flags->purge), so on drivers using tt->dma_address,
non-purge partial re-entries without an aborted restore also rescan all
tt->num_pages entries even though DMA mappings were already cleared.

[ ... ]

> diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> index b645a18181843..6b561d70c9d58 100644
> --- a/drivers/gpu/drm/ttm/ttm_tt.c
> +++ b/drivers/gpu/drm/ttm/ttm_tt.c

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
Does calling ttm_pool_resident_pages() here turn repeated interruptible
restore retries into O(N) scans per interruption?

Previously, an -EINTR or -ENOMEM return from ttm_pool_restore_and_alloc()
was O(1), whereas ttm_pool_resident_pages() walks the entire tt->pages[]
array while holding bo->base.resv.  Since ttm_pool_restore_commit()
already inspects each entry as it restores it, updating remaining_pages
incrementally there would keep interruptions O(1).

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index e1cb3a7754848..62600d333d57f 100644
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
What happens if userspace marks a partial BO DONTNEED via
DRM_IOCTL_XE_VM_MADVISE?

xe_bo_set_purgeable_state() lowers bo->ttm.priority to XE_BO_PRIORITY_LOW
and sets XE_MADV_PURGEABLE_DONTNEED, but xe_bo_set_purgeable_shrinker()
returns early because !ttm_tt_is_populated(tt) is true for a partial tt.
That leaves xe_tt->purgeable false and remaining_pages accounted in
shrinker->shrinkable_pages instead of purgeable_pages.

As a result, the purgeable shrinker skips the BO with -EBUSY,
xe_shrinker_lru_young() skips the XE_BO_PRIORITY_LOW band, and
xe_shrinker_scan() backs up the DONTNEED pages to shmem instead of
purging them.  Note that simply setting xe_tt->purgeable on a partial tt
would also require xe_ttm_tt_populate() and xe_bo_shrink_purge() to drop
remaining resident pages and backup handles rather than treating it as
already purged.

[ ... ]

> @@ -1169,7 +1216,8 @@ static int xe_bo_move(struct ttm_buffer_object *ttm=
_bo, bool evict,
>  		return ret;
>  	}
> =20
> -	tt_has_data =3D ttm && (ttm_tt_is_populated(ttm) || ttm_tt_is_swapped(t=
tm));
> +	tt_has_data =3D ttm && (ttm_tt_is_populated(ttm) || ttm_tt_is_swapped(t=
tm) ||
> +			      ttm_tt_is_partial(ttm));

[Severity: Low]
Should xe_bo_has_pages() and xe_bo_print_numa_info_locked() also handle
ttm_tt_is_partial()?

xe_bo_has_pages() only checks ttm_tt_is_populated(), so bo_meminfo()
omits resident pages of partial BOs from fdinfo drm-resident-system even
when a zero-progress backup left all pages resident.  Likewise,
xe_bo_print_numa_info_locked() now falls past ttm_tt_is_swapped() to
!ttm_tt_is_populated() and reports partial BOs as not populated.

[ ... ]

> diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
> index 406437ad674bf..c292a8f0583fa 100644
> --- a/include/drm/ttm/ttm_tt.h
> +++ b/include/drm/ttm/ttm_tt.h

[ ... ]

> @@ -101,11 +107,14 @@ struct ttm_tt {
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

[Severity: Low]
Could remaining_pages be uint32_t and placed in the existing 4-byte
padding hole after enum ttm_caching caching?

Since num_pages is already uint32_t, using an 8-byte pgoff_t here grows
struct ttm_tt from 64 to 72 bytes on 64-bit kernels, spilling it across a
second cacheline and pushing embedding structs such as struct xe_ttm_tt
and struct radeon_ttm_tt from kmalloc-96 into kmalloc-128.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217133735.3950=
1-1-thomas.hellstrom@linux.intel.com?part=3D3
