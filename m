Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644F3606A321
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 20:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TF8yJZkK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 848AC10E862;
	Sat, 26 Dec 2026 20:29:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0929D10E862
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 20:29:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2FD21609DA;
 Sat, 26 Dec 2026 20:29:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9EBC1F000D9;
 Sat, 26 Dec 2026 20:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798316990;
 bh=p1h1lTfM4xehSmDOkBEZKYaPVa48pm3fKlXZFEhG/64=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TF8yJZkK2mNmsBy6O5NbScruEeFBn9ZMq+tt0EsA3NBw04LfrOrvUevV8QtxfHnhq
 ueVyfeDYm3N/vEOBV2yFxLym4IdR2FMq4iwUGJEwNaEeWGeIKLQS6B5GjqR+R9crRe
 HHxt7fdXmatuW/Uir62P/7gzrGFaUSFTCrCXvJeMLtg1bCG527/gxXnjlsSp3FalAI
 7EbKppSEJnVil8/8BWiQPAyJjNW6kIdf8xFj9aLHhC9u858c6z13cmWOpRgNlssfKN
 yszbFeJczUOqmFcsBdf3xW3nVdrkMovhAOrjrLrzhozcPKOWtaxyGBxHJAsJ0o/U06
 npxM+vt5U8tLg==
Message-ID: <sashiko-outbox-289231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/ttm: flush highmem pages before write-combined
 or uncached use
To: "Arkadi Shishlov" <arkadi@hosting.lv>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261226201247.1225231-1-arkadi@hosting.lv>
References: <20261226201247.1225231-1-arkadi@hosting.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 20:29:50 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/ttm: ttm_pool_flush_highmem() over-flushes lowmem pages
  and repeats wbinvd
- [Medium] drm/ttm: redundant double highmem cache flush on swapin in
  ttm_tt_populate()
- [Medium] drm/ttm: unconditional flush in __ttm_pool_alloc() defeats
  WC/UC pooling
--

commit e265056661bc11c5807d1d59d6bffb9d90452440
Author: Arkadi Shishlov <arkadi.shishlov@gmail.com>

drm/ttm: flush highmem pages before write-combined or uncached use

This commit adds ttm_pool_flush_highmem() to flush CPU caches for highmem
pages on 32-bit x86 before write-combined or uncached use, calling it after
pool allocation, backup restoration, and swapin.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 6894536e85ce3..80a74e7751a5e 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c

[ ... ]

> @@ -781,6 +782,28 @@ static unsigned int ttm_pool_alloc_find_order(unsign=
ed int highest,
>  	return min_t(unsigned int, highest, __fls(alloc->remaining_pages));
>  }
> =20
> +/*
> + * Highmem pages have no linear mapping, so nothing has flushed the CPU =
cache
> + * for them, neither after zeroing nor when changing the caching attribu=
tes.
> + * Flush before they are used write-combined or uncached, or the dirty l=
ines
> + * are written back over newer data.
> + */
> +void ttm_pool_flush_highmem(struct ttm_tt *tt)
> +{
> +	pgoff_t i;
> +
> +	if (!IS_ENABLED(CONFIG_X86) || !IS_ENABLED(CONFIG_HIGHMEM) ||
> +	    tt->caching =3D=3D ttm_cached)
> +		return;
> +
> +	for (i =3D 0; i < tt->num_pages; ++i) {
> +		if (PageHighMem(tt->pages[i])) {
> +			drm_clflush_pages(tt->pages, tt->num_pages);
> +			return;
> +		}
> +	}
> +}
> +
>  static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
>  			    const struct ttm_operation_ctx *ctx,
>  			    struct ttm_pool_alloc_state *alloc,

[Severity: Medium]
Does passing the full tt->pages array to drm_clflush_pages() over-flush
lowmem pages on CPUs with X86_FEATURE_CLFLUSH?

On the first highmem page, drm_cache_flush_clflush() maps and flushes every
page in tt->pages, including lowmem pages already flushed by
ttm_pool_apply_caching() or zeroed via their uncached linear mapping.
Flushing only highmem pages avoids those redundant kmap_atomic() sweeps.

On CPUs without X86_FEATURE_CLFLUSH, ttm_pool_apply_caching() -> cpa_flush()
already runs wbinvd on all CPUs when lowmem pages change caching, so
drm_clflush_pages() here repeats the wbinvd_on_all_cpus() IPI.

For lowmem-only buffers, the loop also scans every 4 KiB page even though
ttm_pool_page_allocated() already checks PageHighMem() once per chunk.

[ ... ]

> @@ -859,6 +882,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, st=
ruct ttm_tt *tt,
>  	if (r)
>  		goto error_free_all;
> =20
> +	ttm_pool_flush_highmem(tt);
> +
>  	kfree(tt->restore);
>  	tt->restore =3D NULL;
> =20

[Severity: Medium]
Will calling ttm_pool_flush_highmem() unconditionally here defeat
write-combined and uncached page pooling for highmem allocations?

Because ttm_pool_type_give() zeroes recycled highmem pages via cached
clear_highpage(), even a 100% pool hit must flush on every allocation.  On
CPUs without X86_FEATURE_CLFLUSH, that stalls all CPUs with a synchronous
wbinvd_on_all_cpus() IPI under allocation churn.

Zeroing pooled highmem pages with kmap_local_page_prot() using the pool's
caching attributes would keep pool hits flush-free.  Skipping the call when
ttm_pool_uses_dma32(pool) is set would also avoid scanning GFP_DMA32 buffers
that can never contain highmem pages.

[ ... ]

> diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> index b645a18181843..c735ed27262f4 100644
> --- a/drivers/gpu/drm/ttm/ttm_tt.c
> +++ b/drivers/gpu/drm/ttm/ttm_tt.c
> @@ -411,6 +411,8 @@ int ttm_tt_populate(struct ttm_device *bdev,
>  			ttm_tt_unpopulate(bdev, ttm);
>  			return ret;
>  		}
> +		/* The copy from swap went through the CPU cache. */
> +		ttm_pool_flush_highmem(ttm);
>  	}
> =20
>  	return 0;

[Severity: Medium]
Can swapin end up flushing the entire buffer twice?

When TTM_TT_FLAG_SWAPPED is set, ttm_tt_populate() first populates the pages
via __ttm_pool_alloc(), which calls ttm_pool_flush_highmem(), and then
ttm_tt_swapin() immediately overwrites every page through cached mappings
before this second ttm_pool_flush_highmem() runs.

That doubles the flush cost on every swapped highmem buffer (two full
clflushopt sweeps or two wbinvd_on_all_cpus() IPIs).  Skipping the flush in
__ttm_pool_alloc() when TTM_TT_FLAG_SWAPPED is set would avoid the wasted
first flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226201247.1225=
231-1-arkadi@hosting.lv?part=3D1
