Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA44606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3QA1oPL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C08110E33B;
	Wed, 16 Dec 2026 05:58:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B407210E135;
 Wed, 16 Dec 2026 05:58:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DC3E460A54;
 Wed, 16 Dec 2026 05:58:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735351F00936;
 Wed, 16 Dec 2026 05:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797400684;
 bh=9o+ZGWNOH5YgmbnjQdWOUY+1eHKPSslJXwqiDmBTPTs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=i3QA1oPLQq/yyOIbF9R+it6sateKozk2TqVA+GKE75jLh+ojoqnMV30rLTl/IzR4I
 x21fFaetah8X6PHZYtpyouyz6EO9vkznoOyVbcFNswgPbGmKck+RXXF4pN1KRZA0i8
 9h5rKQkyhZrSbw+vk3L/w9JGFjeHwy1e9RK0E+FEkk758WnwFMBf8LimBSFgTvhw2Z
 xMId8w0keFHlnfbH8nycGJQFdDuXepleUaXFeuXKaRheubyRcuaAPvwMwi5uowqzIU
 JTT5ByuFQfFapM8oP0sPzNZAYeZOs6t2P/ORkhmIZ13E8JllaKYqOl1ALWoXH7SJdm
 GLsybJdfZzyIA==
Message-ID: <sashiko-outbox-272222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 02/29] drm/ttm/pool: Add ttm_pool_page_order_nodma()
 helper
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-3-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-3-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:58:04 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/ttm: ttm_pool_page_order_nodma() breaks ttm_pool API
  consistency
- [Low] drm/ttm: ttm_pool_page_order_nodma() doc omits head-page
  precondition
- [Low] drm/ttm: ttm_pool_unmap_and_free() bypasses
  ttm_pool_page_order_nodma()
--

commit 8e81a05a6b11d3beab7ffdcfd6e03fb09393e60b
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm/pool: Add ttm_pool_page_order_nodma() helper

This commit exports a new ttm_pool_page_order_nodma() helper that returns
the allocation order recorded in page->private for non-dma_alloc TTM pools,
and calls it from the existing internal ttm_pool_page_order().

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 16fd125d73754..c6fbcdba9bdb3 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -477,6 +477,29 @@ static unsigned int ttm_pool_shrink(int nid, unsigne=
d long num_to_free)
>  	return num_pages;
>  }
> =20
> +/**
> + * ttm_pool_page_order_nodma() - Allocation order of a non-dma_alloc TTM=
 page
> + * @p: The page to query.
> + *
> + * Return the allocation order that the TTM pool allocator recorded in
> + * @p->private at allocation time. This only works for pages that were
> + * allocated from a pool which does *not* use dma_alloc (i.e. pages back=
ed by
> + * alloc_pages_node()), where TTM stores the order directly in page->pri=
vate.
> + *
> + * For dma_alloc pools, page->private instead holds a struct ttm_pool_dma
> + * pointer and this helper must not be used. Whether a TTM device uses
> + * dma_alloc is fixed at ttm device init time, so callers are expected t=
o know
> + * from their TTM device configuration that their pages are not dma_alloc
> + * backed before using this helper.
> + *
> + * Return: The allocation order of the page.
> + */

[Severity: Low]
Should this kernel-doc specify that p must be the head page of a populated,
pool-allocated chunk?

ttm_pool_alloc_page() only sets p->private =3D order on the head page, while
ttm_pool_allocated_page_commit() populates tt->pages[] with every subpage
pointer.  Passing a tail page from tt->pages[] silently returns 0 instead
of the chunk's allocation order.

> +unsigned int ttm_pool_page_order_nodma(const struct page *p)
> +{
> +	return p->private;
> +}
> +EXPORT_SYMBOL(ttm_pool_page_order_nodma);

[Severity: Low]
As reported by Natalie Vock on v6 [1], why add a pool-less
ttm_pool_page_order_nodma() instead of exporting the existing
ttm_pool_page_order()?

Every other public ttm_pool_* helper in include/drm/ttm/ttm_pool.h takes
struct ttm_pool *pool as its first argument.  Exporting a _nodma variant
leaks TTM's internal page->private encoding split into the public API and
omits any pool check.

Callers across this series already have struct ttm_pool * available (for
example &xe->ttm.pool in drivers/gpu/drm/xe/xe_bo.c), so exporting
ttm_pool_page_order() with const struct page *p would keep the API uniform
and reuse the existing helper.

>  /* Return the allocation order based for a page */
>  static unsigned int ttm_pool_page_order(struct ttm_pool *pool, struct pa=
ge *p)
>  {
> @@ -486,7 +509,7 @@ static unsigned int ttm_pool_page_order(struct ttm_po=
ol *pool, struct page *p)
>  		return dma->vaddr & ~PAGE_MASK;
>  	}
> =20
> -	return p->private;
> +	return ttm_pool_page_order_nodma(p);
>  }

[Severity: Low]
Does ttm_pool_unmap_and_free() also need to call ttm_pool_page_order_nodma()
when pool is NULL?

The commit message notes using the helper to keep a single source of truth,
but the else branch in ttm_pool_unmap_and_free() still open-codes
order =3D page->private.

[1] https://lore.kernel.org/r/L8CKP82cTMuvUOXNlJAweQ@pixelcluster.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D2
