Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F28606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLu3/Mw0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78567113104;
	Fri, 11 Dec 2026 02:14:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8327811316C;
 Fri, 11 Dec 2026 02:14:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3997144D28;
 Fri, 11 Dec 2026 02:14:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001BC1F0092B;
 Fri, 11 Dec 2026 02:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955242;
 bh=Beuj3paAGHCjaAvqdlJVVbve3A0Widl3+giXzZ3584o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KLu3/Mw0fijmbLOmZ4J9zkEtDdL62H/+zBZxbcbUjHvpgyi9I2MZzMTJJbHP0v+mx
 FL88ywJq9h/lrVs1Gmm468QvUhuSdNLfbTUJ9ew0IckVFV82IhUTSJsUEGt1tSbn0y
 YgP9hvkqtCq2XFo3Ffpqzi8sWkN02ChOAyyGiIkiS2BTUY/5O9kL8JqYFHWa/XmM4t
 rNAAyFuSmGb91x/a1eVyeP/QdA8XRc0rn0BvTjQ5t3u+V86gOv4tE1RPkT4esCY+PT
 m5YoYRqldHB20Y5xcrgEg+tFJJfFCrk2hSop2PsuGmB6+lg/FZlHdh7UxmVH39LxSm
 jPCJhR4iHcL1Q==
Message-ID: <sashiko-outbox-262348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/30] drm/ttm/pool: Add beneficial-order page
 preallocation
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-8-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-8-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:14:01 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/ttm: ttm_pool_prealloc_fill() bypasses global WC/UC page
  pools
- [Medium] drm/ttm: ttm_pool_prealloc_fini() causes per-chunk x86 TLB
  shootdowns
--

commit 92814376fe1c4c94c1df217c2a7ec2d816499df2
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm/pool: Add beneficial-order page preallocation

This commit adds a preallocation API to ttm_pool so callers can allocate
and optionally DMA-map beneficial-order page chunks outside dma-resv locks
for later defragmentation.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 57e51c2f4b3b0..154aab8c8c55e 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -1177,6 +1177,202 @@ void ttm_pool_free(struct ttm_pool *pool, struct =
ttm_tt *tt)

[ ... ]

> +int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching cachi=
ng,
> +			   struct ttm_pool_prealloc *pp, unsigned int count)
> +{

[ ... ]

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
Should ttm_pool_prealloc_fill() reuse cached WC/UC chunks from the global
TTM pools before falling back to ttm_pool_alloc_page()?

Unlike ttm_pool_iter_acquire_page(), this loop never checks
ttm_pool_select_type() and ttm_pool_type_take().  On x86 with WC or UC
caching, every chunk goes through buddy allocation and set_pages_array_wc()
or set_pages_array_uc(), causing avoidable reclaim and TLB shootdowns.

Under memory pressure, direct reclaim in alloc_pages_node() can even invoke
ttm_pool_shrinker_scan() to convert pooled beneficial-order WC/UC chunks
back to write-back, only for this loop to reallocate and convert them back.

Taking available chunks via ttm_pool_type_take() first and omitting them
from cpages avoids both the shrinker thrashing and the caching transitions.

[ ... ]

> +void ttm_pool_prealloc_fini(struct ttm_pool *pool, struct ttm_pool_preal=
loc *pp)
> +{
> +	unsigned int i;
> +
> +	for (i =3D pp->used; i < pp->count; ++i) {
> +		if (pp->dma_addrs)
> +			ttm_pool_unmap(pool, pp->dma_addrs[i], 1U << pp->order);
> +		ttm_pool_free_page(pool, pp->caching, pp->order, pp->pages[i],
> +				   false);
> +	}

[Severity: Medium]
As reported by Niranjana Vishwanathapura on v6 [1], should
ttm_pool_prealloc_fini() return unconsumed WC/UC chunks to the global pool
instead of calling ttm_pool_free_page() per chunk?

Because ttm_pool_prealloc_fill() runs without the dma-resv lock, concurrent
BO eviction or teardown can leave preallocated chunks unconsumed.  On x86,
each ttm_pool_free_page() runs an unbatched set_pages_wb(), issuing a
synchronous flush_tlb_all() IPI per order-9 chunk and discarding the pages.

Returning WC/UC chunks via ttm_pool_select_type() and ttm_pool_type_give()
(with pool_node_limit trimming, as in ttm_pool_free()) avoids those IPIs.
The err_free path in ttm_pool_prealloc_fill() also loops over
ttm_pool_free_page() per chunk instead of batching set_pages_array_wb().

[1] https://lore.kernel.org/r/axI17TS1sjfLGVi7@nvishwa1-desk

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D7
