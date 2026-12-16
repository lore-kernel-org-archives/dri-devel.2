Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B3A606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjGseVC4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9B0710E2A3;
	Wed, 16 Dec 2026 06:04:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D60610E2A3;
 Wed, 16 Dec 2026 06:03:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8B46C601D4;
 Wed, 16 Dec 2026 06:03:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D801F00936;
 Wed, 16 Dec 2026 06:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401035;
 bh=UhyVWpRiATToFuILm41kh9QxbSl6xnsflnaZwtvgYls=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IjGseVC4wk/OuTXJ6/VXWJhM5gEYynn2lhqPa6ARc9M8TZLMZLYmk3gsiohYi1AnE
 3flOMrVFXaHWX7clDL8jV4SuzCMroFM42C4UY5RHSQ6Ci/7icazlkvIws+ePBCgkz+
 hUbzspTrHt4ZU/Ai2uXRptW2FPUvNsUTc1nd9ACvARtFEyHLlydKpX0zXjxuW8VqPY
 BvS+cU3Ogt+cCYCYOJy5y/MeTAMTci5QVCwnDgANpzaZ6cSZeNvTEzP/nn4A/q/7jY
 FM9vn0hn6pAw1hZAiyBeE4Eys/RHT2D+GN9SO1ulTZa8VcVpHfnx4Q3rmpTFMcKv1i
 xiXmCVkThTIXA==
Message-ID: <sashiko-outbox-272241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/29] drm/ttm/pool: Add beneficial-order page
 preallocation
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-8-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-8-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:03:54 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/ttm: ttm_pool_prealloc_fill() bypasses global WC/UC page
  pools
- [Low] drm/ttm: ttm_pool_prealloc_order() returns non-zero for
  DMA-alloc pools
- [Low] drm/ttm: ttm_pool_prealloc_fill() eagerly kvzallocs cpages
  before alloc
--

commit cb00d99a9cc3e517353715e68da8e096e46d3e9d
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm/pool: Add beneficial-order page preallocation

This commit adds a preallocation API to the TTM page pool so callers can
allocate and optionally DMA-map beneficial-order chunks outside of dma-resv
locks for later defragmentation.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index bc40ded084962..882d0a3d73e8a 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -1165,6 +1165,207 @@ void ttm_pool_free(struct ttm_pool *pool, struct =
ttm_tt *tt)
>  }
>  EXPORT_SYMBOL(ttm_pool_free);
> =20
> +/**
> + * ttm_pool_prealloc_order() - Order of the chunks ttm_pool_prealloc_fil=
l()
> + * allocates
> + * @pool: The pool.
> + *
> + * Return: The pool's beneficial order, 0 if it has none or if it exceeds
> + * MAX_PAGE_ORDER.
> + */
> +unsigned int ttm_pool_prealloc_order(struct ttm_pool *pool)
> +{
> +	return ttm_pool_tracked_order(pool);
> +}
> +EXPORT_SYMBOL(ttm_pool_prealloc_order);

[ ... ]

> +int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching cachi=
ng,
> +			   struct ttm_pool_prealloc *pp, unsigned int count)
> +{
> +	unsigned int order =3D ttm_pool_tracked_order(pool);
> +	gfp_t gfp =3D GFP_USER | __GFP_ZERO;
> +	struct page **cpages =3D NULL;
> +	unsigned int i, ncpages =3D 0;
> +	int r;
> +
> +	memset(pp, 0, sizeof(*pp));
> +	pp->pool =3D pool;
> +	pp->order =3D order;
> +	pp->caching =3D caching;
> +
> +	if (!order || !count || ttm_pool_uses_dma_alloc(pool))
> +		return 0;

[Severity: Low]
Should ttm_pool_prealloc_order() return 0 for DMA-alloc pools?

ttm_pool_prealloc_fill() rejects DMA-alloc pools with an empty bag, yet
ttm_pool_prealloc_order() returns a non-zero order when a driver sets both
flags (as amdgpu_ttm_init() does under need_swiotlb).  Since
ttm_pool_uses_dma_alloc() is internal to TTM, callers cannot check it.

ttm_pool_prealloc_fill() also leaves pp->order non-zero on that empty bag.
Checking ttm_pool_uses_dma_alloc(pool) in ttm_pool_prealloc_order() and
calling it from ttm_pool_prealloc_fill() would keep both consistent.

[ ... ]

> +	if (IS_ENABLED(CONFIG_X86) && caching !=3D ttm_cached) {
> +		cpages =3D kvzalloc_objs(*cpages, (size_t)count << order);
> +		if (!cpages) {
> +			r =3D -ENOMEM;
> +			goto err_free;
> +		}
> +	}

[Severity: Low]
Can the cpages allocation wait until after the allocation loop?

When the system is fragmented and ttm_pool_alloc_page() returns few or no
chunks, allocating cpages for (size_t)count << order up front wastes a
potentially vmalloc-backed buffer and holds extra pages during reclaim.

Every used slot is overwritten before ttm_pool_prealloc_apply_caching()
reads it, so zeroing with kvzalloc_objs() is redundant.  Deferring to
kvmalloc_objs() sized to (size_t)pp->count << order (and skipping when
pp->count is 0) would avoid both costs, matching ttm_pool_prealloc_dma_map(=
).

> +	while (pp->count < count) {
> +		struct page *p;
> +
> +		if (IS_ENABLED(CONFIG_FAULT_INJECTION) &&
> +		    should_fail(&beneficial_order_fault_inject, 1))
> +			break;
> +
> +		p =3D ttm_pool_alloc_page(pool, gfp, order, false);
> +		if (!p)
> +			break;
> +
> +		pp->pages[pp->count++] =3D p;
> +		for (i =3D 0; cpages && i < (1U << order); i++)
> +			cpages[ncpages++] =3D p + i;
> +	}
> +
> +	r =3D ttm_pool_prealloc_apply_caching(caching, cpages, ncpages);

[Severity: Medium]
Should this loop reuse cached chunks from the global TTM pools before
calling ttm_pool_alloc_page()?

Unlike ttm_pool_iter_acquire_page(), which tries ttm_pool_select_type() and
ttm_pool_type_take() first, this always allocates fresh buddy pages and runs
them through set_pages_array_{wc,uc}().  For WC buffers on x86, that adds
redundant 2 MiB zeroing and two-pass CPA TLB shootdowns and cache flushes.

Under memory pressure, ttm_pool_alloc_page() can also enter direct reclaim
and trigger ttm_pool_shrink(), converting cached WC chunks back to WB via
broadcast IPIs only to reallocate, re-zero, and reconvert them to WC.

Taking cached chunks first and only appending freshly allocated pages to
cpages would avoid both the CPA overhead and shrinker thrashing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D7
