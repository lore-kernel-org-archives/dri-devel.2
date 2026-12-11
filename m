Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA0E606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8tjIJQB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA6A5113164;
	Fri, 11 Dec 2026 02:15:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 738C7113164;
 Fri, 11 Dec 2026 02:15:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EBE4C6133C;
 Fri, 11 Dec 2026 02:15:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8638D1F0092B;
 Fri, 11 Dec 2026 02:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955333;
 bh=aSj+TsUMHo+c3cV/7Bxm3Yf6di+TK6vN8Xe+90+KzKs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=c8tjIJQB8z9t6mFXA9wpPku0yQplhheCVia72TUAyFTHr77U5AF+pH/hivcgkZG0D
 UJ21SYu1iVprrSTSFecCtD5D5Kc7aYdK3Hv204XFEhxdFOx0+jSYmuYUNhbZZwnjeF
 nkHi8JiD4rQnnV15FInG/BRzKhdkeVzupyW/JN+ovTiuP3crSn6cxwDUz1sMEL94fe
 HkMH/xxuo9raAnuH0bhkB/FuQ/uyZAYX7EmRzP/HAYKBLwYRNNjg4ElEEvSGmViVde
 XgTlzCPa/LScnyAH5ebJ5ICeKYwHRmruTRrDLlKxj7rwsZKK/WX8uHm2MEpMvZT4Rx
 Cwa+siTQfqvjg==
Message-ID: <sashiko-outbox-262353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/30] drm/ttm: Record sub-optimal page order
 allocations in ttm_tt
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-4-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-4-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:15:33 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/ttm: Beneficial-order flag and nr_suboptimal_pages
  diverge on errors
- [Low] drm/ttm: commit message omits nr_suboptimal_pages API and
  contradicts flag logic
- [Low] drm/ttm: ttm_pool_alloc_state_init() allows beneficial_order >
  MAX_PAGE_ORDER
--

commit 1e1d6f85d0f854c9fee21aebe45d5a77d3ccbc77
Author: Matthew Brost <matthew.brost@intel.com>

> drm/ttm: Record sub-optimal page order allocations in ttm_tt
>
> When __ttm_pool_alloc() fails to allocate a chunk at the device's
> beneficial order and falls back to a smaller order, the object ends up
> backed by a sub-optimal set of pages. Nothing currently records this, so
> a driver has no way to know an object would benefit from being re-backed
> with beneficial-order pages later.
>
> Add TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED to struct ttm_tt page_flags,
> cleared at the start of every fresh allocation (in both ttm_pool_alloc()
> and ttm_pool_restore_and_alloc()). Set it in __ttm_pool_alloc() when an
> allocation at exactly the beneficial order fails before dropping to a
> lower order.
>
> Drivers can use this hint to queue the buffer object for later
> defragmentation.

[Severity: Low]
Does the commit message still match what the patch does?  It only mentions
adding TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED and setting it in
__ttm_pool_alloc(), omitting the new struct ttm_tt.nr_suboptimal_pages
field, the ttm_tt_is_beneficial_order_failed() and
ttm_tt_suboptimal_pages() helpers, and the per-chunk accounting in
ttm_pool_account_chunk().

It also states that __ttm_pool_alloc() determines
TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED, whereas ttm_pool_alloc_state_finish()
unconditionally overwrites that flag from alloc->nr_suboptimal_pages on
every successful allocation.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 007ccbc3511c3..5fab75ae933d2 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c

[ ... ]

> @@ -786,7 +832,8 @@ static void ttm_pool_free_range(struct ttm_pool *pool=
, struct ttm_tt *tt,
>  	}
>  }
> =20
> -static void ttm_pool_alloc_state_init(const struct ttm_tt *tt,
> +static void ttm_pool_alloc_state_init(struct ttm_pool *pool,
> +				      const struct ttm_tt *tt,
>  				      struct ttm_pool_alloc_state *alloc)
>  {
>  	alloc->pages =3D tt->pages;
> @@ -794,6 +841,10 @@ static void ttm_pool_alloc_state_init(const struct t=
tm_tt *tt,
>  	alloc->dma_addr =3D tt->dma_address;
>  	alloc->remaining_pages =3D tt->num_pages;
>  	alloc->tt_caching =3D tt->caching;
> +	alloc->nr_suboptimal_pages =3D 0;
> +	alloc->first_page =3D tt->pages;
> +	alloc->num_pages =3D tt->num_pages;
> +	alloc->beneficial_order =3D ttm_pool_beneficial_order(pool);
>  }

[Severity: Low]
What happens if ttm_pool_beneficial_order(pool) exceeds MAX_PAGE_ORDER?

__ttm_pool_alloc() caps allocation order at MAX_PAGE_ORDER, whereas
xe_device_init_early() and amdgpu_ttm_init() pass get_order(SZ_2M) without
checking it.  On 4 KiB page kernels with CONFIG_ARCH_FORCE_MAX_ORDER < 9
(e.g. LoongArch or 32-bit ARM), beneficial_order cannot be satisfied.

Every chunk then has nr < bnr in ttm_pool_account_chunk(), so all aligned
regions in >=3D 2 MiB objects are marked TTM_TT_FLAG_BENEFICIAL_ORDER_FAILE=
D.
With commit "drm/xe: Add a page defragmentation worker", xe then queues
every >=3D 2 MiB system BO for repeated failing defragmentation attempts.

Disabling beneficial-order tracking when beneficial_order > MAX_PAGE_ORDER
would keep the accounting consistent with __ttm_pool_alloc().

[ ... ]

> @@ -861,6 +913,16 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, s=
truct ttm_tt *tt,
>  		/* If that fails, lower the order if possible and retry. */
>  		if (!p) {
>  			if (order) {
> +				/*
> +				 * Failing to allocate at the device's beneficial
> +				 * order means we are about to back this object
> +				 * with a sub-optimal (smaller order) set of
> +				 * pages. Record it so the driver can later try to
> +				 * defragment the object back to beneficial order.
> +				 */
> +				if (beneficial_order && order =3D=3D beneficial_order)
> +					tt->page_flags |=3D
> +						TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
>  				--order;
>  				page_caching =3D tt->caching;
>  				allow_pools =3D true;

[Severity: Medium]
Can TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED and tt->nr_suboptimal_pages diverge
on allocation errors and across unpopulate/free transitions?

On every successful return, ttm_pool_alloc_state_finish() unconditionally
derives the flag from alloc->nr_suboptimal_pages, so this write and the
clears in ttm_pool_alloc() and ttm_pool_restore_and_alloc() have no effect
on success.

On error, ttm_pool_alloc_state_finish() is skipped.  If ttm_pool_alloc()
fails with -ENOMEM after falling back below beneficial_order, the flag is
left set on an unpopulated tt while tt->nr_suboptimal_pages remains 0.

Conversely, ttm_pool_free() does not reset either field.  If a previously
suboptimal tt fails early in a later ttm_pool_restore_and_alloc() (such as
kzalloc_obj() returning NULL), the flag is cleared while
tt->nr_suboptimal_pages keeps its stale non-zero count.

Callers inspecting both helpers can then see contradictory state or stale
counts on unpopulated objects.  Separately, the comment on
ttm_pool_alloc_state_finish() mentions a resumed restore clearing the flag,
but ttm_pool_restore_and_alloc() only clears it when !restore.

Removing the direct page_flags mutations in __ttm_pool_alloc(),
ttm_pool_alloc(), and ttm_pool_restore_and_alloc() (or deriving
ttm_tt_is_beneficial_order_failed() from tt->nr_suboptimal_pages) and
resetting the state on free/unpopulate would keep them consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D3
