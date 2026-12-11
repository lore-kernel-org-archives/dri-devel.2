Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911DA606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTontzXn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02688112861;
	Fri, 11 Dec 2026 07:08:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AF59112591;
 Fri, 11 Dec 2026 07:07:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 542DB43F72;
 Fri, 11 Dec 2026 07:07:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19AF01F0181B;
 Fri, 11 Dec 2026 07:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796972873;
 bh=vPxEyGD/B+2QWAqmzeqSbCPfN2GCEMY8iOXvoXg5KXw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iTontzXns+0Ur2fwleXBjtB/aZfX3nD8Edh4OKGZIs+fx2Au9bNxcXQ0Xaawg/bfm
 vrpBR8imcLU5K5wwlhdT3xSh9/gF+gd4+rP6B/lL88oD1Q8jSjSaJARJbkQKgL7DUL
 Z7rXNhqbORD9liCbJkvwzjhcj0bRoKiX7DU7P+1QUf7IEuwF4GPfybK+OWE0ge6X8Z
 2+zCtNwspT8uSXoO+0ui6cEVT8kOoqjEmK3z4Ql7od7NObknm8o8e5x4CEouPRRtcg
 PNHcgpfcwEVAwnZKXLCflb8+KikjvZa8Y/yBVNr8BF9y5hfh6/oKJsgZ96dytgTkh8
 J8ylV8085AuMQ==
Message-ID: <sashiko-outbox-262730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/29] drm/ttm/pool: Add ttm_pool_page_order_nodma()
 helper
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-3-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-3-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:07:52 +0000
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
- [Low] drm/ttm: ttm_pool_page_order_nodma() breaks ttm_pool API
  consistency
--

commit cb7be955a5a4dd50e7b672068e744973a9f81bb8
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm/pool: Add ttm_pool_page_order_nodma() helper

This commit adds and exports ttm_pool_page_order_nodma() to return the
allocation order stored in page->private for non-dma_alloc TTM pools, and
calls it from ttm_pool_page_order().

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
[ ... ]
> +unsigned int ttm_pool_page_order_nodma(const struct page *p)
> +{
> +	return p->private;
> +}
> +EXPORT_SYMBOL(ttm_pool_page_order_nodma);
> +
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
As reported by Natalie Vock on v6 [1], why not export the existing
ttm_pool_page_order() instead of adding a pool-less
ttm_pool_page_order_nodma() helper?

Every other public ttm_pool_*() function in include/drm/ttm/ttm_pool.h
takes struct ttm_pool *pool as its first argument.  Exporting a _nodma
variant breaks that convention and leaks TTM's internal page->private
split between dma_alloc and non-dma_alloc pools into the public API.

The callers in this series also have access to the pool: Xe call sites in
drivers/gpu/drm/xe/xe_bo.c have struct xe_device *xe (&xe->ttm.pool), and
ttm_pool.c callers already have pool or &bdev->pool.  Exporting
ttm_pool_page_order() avoids the wrapper and handles both pool types.

[1] https://lore.kernel.org/r/L8CKP82cTMuvUOXNlJAweQ@pixelcluster.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D2
