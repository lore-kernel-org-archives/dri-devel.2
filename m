Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB98B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 19:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP8IeB7C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 367A410E057;
	Fri, 25 Dec 2026 19:48:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C1B210E057
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 19:48:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89F7843C99;
 Fri, 25 Dec 2026 19:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6E81F000D9;
 Fri, 25 Dec 2026 19:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798228096;
 bh=pcgQ8Dsb+VaX3MG1eukwYz2yQ4M+1S4896fWHk/l2PU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BP8IeB7CsnzkJG35e7yITRqvEDPGbNI7gmYZFJq4VI0aMQl8eTwNrSGFKkO5YcGwU
 Lei+ydE4i4ru4gl0pDB9dPV9ZAigUNWEiFZ422E97Rg0UNFP+UpAF3H+PRYtKNTqwO
 tt0FTvHpajV2cT9WgzKxOeo6L7rBmqfVjbtYdfMx6OFcILkPd1uPbYnjcH8mMhEpFF
 Pbngyva+oZ6cNWBEw4M5iAn4N8N8V/rCXVJ2j727aVddIHaDLzj7KZFQApNlWg4Z5h
 k4Q4e+X2RlmKn0XZGZa8P7s9urs9fCW6VMgIdIRIgo3mbTSVQSlWSb9eHIIr1Ne5EZ
 S7SfiWKaO0HbA==
Message-ID: <sashiko-outbox-288410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/ttm: flush highmem pages before write-combined or
 uncached use
To: "Arkadi Shishlov" <arkadi@hosting.lv>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225183135.1049210-1-arkadi@hosting.lv>
References: <20261225183135.1049210-1-arkadi@hosting.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 19:48:16 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/ttm: ttm_tt_swapin() re-dirties highmem WC/UC pages after
  flush
- [Medium] drm/ttm: ttm_pool_restore_and_alloc() skips highmem flush on
  resume
- [Medium] drm/ttm: ttm_pool_flush_highmem() over-flushes lowmem pages
  on CLFLUSH x86
- [Medium] drm/ttm: per-alloc wbinvd in __ttm_pool_alloc() defeats
  pooling on old x86
--

commit cf14f8c03be253ebd76329557f75107fe20db2ac
Author: Arkadi Shishlov <arkadi.shishlov@gmail.com>

drm/ttm: flush highmem pages before write-combined or uncached use

This commit adds ttm_pool_flush_highmem() and calls it at the end of
__ttm_pool_alloc() to flush CPU caches for write-combined and uncached
allocations containing highmem pages on 32-bit x86.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 6894536e85ce3..a20e41d21585b 100644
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
> +static void ttm_pool_flush_highmem(struct ttm_tt *tt)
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

[Severity: Medium]
On x86 CPUs with CLFLUSH, does passing the full tt->pages array to
drm_clflush_pages() flush every lowmem page in the buffer unnecessarily?

drm_cache_flush_clflush() runs kmap_atomic(), clflushopt(), and
kunmap_atomic() on every page from index 0, even though newly allocated
lowmem pages were already flushed by ttm_pool_apply_caching() and pooled
WC/UC lowmem pages did not need flushing.

On lowmem-only and DMA32 allocations this loop also scans every 4 KiB
struct page, even though ttm_pool_page_allocated() already checks
PageHighMem(p) once per multi-order chunk.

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

[Severity: High]
Does flushing inside __ttm_pool_alloc() miss highmem pages that
ttm_tt_swapin() re-dirties right afterward?

In ttm_tt_populate(), ttm_tt_swapin() runs after ttm_pool_alloc() has
already called ttm_pool_flush_highmem(), and copies swapped-in data via
copy_highpage().  On 32-bit x86 with CONFIG_HIGHMEM, kmap_local_page()
uses a write-back cached mapping, leaving dirty cache lines again.

Because ttm_agp_bind() sets mem->is_flushed =3D 1, non-snooped GPU reads
can see stale DRAM and later writebacks can corrupt newer writes.  When
TTM_TT_FLAG_ZERO_ALLOC is unset (as after VRAM-to-TT eviction), unzeroed
prior DRAM can also be exposed to non-coherent GPU DMA.

[Severity: Medium]
Should ttm_pool_restore_and_alloc() also call ttm_pool_flush_highmem() on
its resumed completion path?

If ttm_pool_restore_commit() returns -EINTR on the final block,
__ttm_pool_alloc() exits before flushing.  On retry (via
ttm_tt_restore()), ttm_pool_restore_and_alloc() finishes the cached
copy_highpage() restore and returns 0 after ttm_pool_apply_caching().

That leaves the buffer's highmem pages dirty in CPU caches, risking stale
GPU reads, writeback corruption, and exposure of unzeroed prior DRAM.

[Severity: Medium]
On non-CLFLUSH x86 CPUs, does flushing here on every allocation defeat
WC/UC page pooling and duplicate cpa_flush_all()?

Because ttm_pool_type_give() zeroes pooled highmem pages through cached
clear_highpage(), even a 100% pool hit triggers wbinvd_on_all_cpus(),
stalling all CPUs and evicting the entire cache on every allocation under
2D compositing or pixmap churn.

When newly allocated lowmem pages change caching, ttm_pool_apply_caching()
already runs wbinvd() on every CPU via cpa_flush_all(), making the
immediate wbinvd_on_all_cpus() redundant.

Clearing pooled highmem pages via a WC/UC mapping (or flushing on give)
and skipping the flush when cpa_flush_all() already ran would avoid both
costs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225183135.1049=
210-1-arkadi@hosting.lv?part=3D1
