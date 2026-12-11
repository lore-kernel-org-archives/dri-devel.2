Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A51606A339
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0YSpQ+1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B794112BC1;
	Fri, 11 Dec 2026 07:10:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A61B2112D6E;
 Fri, 11 Dec 2026 07:10:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 776C74382E;
 Fri, 11 Dec 2026 07:10:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F92D1F00A10;
 Fri, 11 Dec 2026 07:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973043;
 bh=4mKQNhAU11mhgW83w1MuZ+i+0l0KpJbnJDixkj7b0rc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=I0YSpQ+1ogeuUwN5dRhgTCN76QR86RxlO4WKnY2ydVOJ8weFlRi0z8G7SXDrsmLgy
 Q5zhokXyPMhHGdI9zsS17+6T40e9/1sS/wArvW9YC34SV8OjHdSyFDzgj/kKmJElb7
 uJsQvYO1k/nlWE8+XWxv1FuZ/Stx4LAMcDh5b1JvNmwTsPQv9Cca8Ia/QD77d/y3DH
 WG5ZK708DT5auSYYg5C6gPMHDNQuhqfwiXiZDEUz3Zg1pggkHe9zLkibxuu8vxr0u7
 SyN3Jd7csySD5dPadQ5fxwgNguQi9HAuAQ3LZmzhjvFLI9dhICSr5UoGvnXnKXLzv1
 idpGpZNe6Epwg==
Message-ID: <sashiko-outbox-262739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/29] drm/ttm/pool: Add beneficial-order page
 preallocation
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-8-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-8-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:10:42 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/ttm: unbatched set_pages_wb() loop in
  ttm_pool_prealloc_fini()
--

commit 7192dd349bf73c58c396048f8c73614b3de722db
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm/pool: Add beneficial-order page preallocation

This commit adds a preallocation helper API (ttm_pool_prealloc_fill(),
ttm_pool_prealloc_dma_map(), ttm_pool_prealloc_fini(), and
ttm_pool_prealloc_order()) so callers can allocate and optionally DMA-map
beneficial-order chunks outside dma-resv locks for later defragmentation.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index e12ec266c289a..39065c1ba09b4 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -1167,6 +1167,206 @@ void ttm_pool_free(struct ttm_pool *pool, struct =
ttm_tt *tt)

[ ... ]

> +	r =3D ttm_pool_prealloc_apply_caching(caching, cpages, ncpages);
> +	kvfree(cpages);
> +	if (r)
> +		goto err_free;
> +
> +	return 0;
> +
> +err_free:
> +	/* Freeing restores write-back, whatever state the caching was left in.=
 */
> +	for (i =3D 0; i < pp->count; i++)
> +		ttm_pool_free_page(pool, caching, order, pp->pages[i], false);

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
> +	kvfree(pp->dma_addrs);
> +	kvfree(pp->pages);
> +	memset(pp, 0, sizeof(*pp));
> +}

[Severity: Medium]
Can calling ttm_pool_free_page() per chunk here trigger an O(N) TLB
shootdown storm on x86?

While ttm_pool_prealloc_fill() batches caching changes into one
set_pages_array_*() call, each ttm_pool_free_page() call for WC/UC pages on
x86 invokes set_pages_wb().  Each call runs vm_unmap_aliases() and
broadcasts a synchronous cross-CPU TLB flush IPI.

Because preallocation runs without the BO dma-resv lock held, a concurrent
eviction or pin before defragmentation can leave all preallocated chunks
unconsumed.  The err_free unwind in ttm_pool_prealloc_fill() hits the same
per-chunk loop because cpages is freed before jumping to err_free.

Batching write-back restoration with set_pages_array_wb() before freeing
directly to the buddy allocator (as ttm_pool_backup() does), and keeping
cpages until after err_free, would reduce this to a single shootdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D7
