Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04A1606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mb/F3bpq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A4A711310F;
	Fri, 11 Dec 2026 02:11:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23B2D11310F;
 Fri, 11 Dec 2026 02:11:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 30C56609F6;
 Fri, 11 Dec 2026 02:11:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD44E1F0092B;
 Fri, 11 Dec 2026 02:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955074;
 bh=0IDDZHVjkSvFmrTYYyPvvf2a41SX1Cw5Y7gxQJNIKks=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Mb/F3bpq8wt1CxqhmWQujEkgiB3OP9Fza3SJd9Q90HQfD5InivS35weys8oGQEkws
 8lGw1RDZmB/gc+F/7dUBoTrZfgKyPB+1fkZ1ZzQzWzLhHlQ01LyAall5MEhzYBvzuz
 3AEGFsz2B7tzdADEmWYKJhESyr+b6Ldtero5MwBru0VQws5pFr01kTfGEuJBFLSTNE
 etsSFeFyFK5aiHEo+n3h/7qHKssJF7ZEFCvNZkY6mCKEZBmTp9RUFS4vrygg+sUMyg
 ZYEthnXzxFD+r8FC+qHMRpitSJPk1uSAS7DxUp5Drl3XJMXrGWhrJbSV6GzCKbwWhM
 3c/6coF7HoB/g==
Message-ID: <sashiko-outbox-262345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 02/30] drm/ttm/pool: Add ttm_pool_page_order_nodma()
 helper
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-3-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-3-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:11:14 +0000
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
- [Low] drm/ttm: ttm_pool_page_order_nodma() omits ttm_pool and misses
  internal read
--

commit 9972d1fc114fc5fc82721da55a8aabbe81178b48
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm/pool: Add ttm_pool_page_order_nodma() helper

This commit exports ttm_pool_page_order_nodma() to return the allocation
order recorded in page->private for non-dma_alloc TTM pools, and calls it
from the internal ttm_pool_page_order() helper.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 56c94fb5b316d..007ccbc3511c3 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -476,6 +476,29 @@ static unsigned int ttm_pool_shrink(int nid, unsigne=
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
> @@ -485,7 +508,7 @@ static unsigned int ttm_pool_page_order(struct ttm_po=
ol *pool, struct page *p)
>  		return dma->vaddr & ~PAGE_MASK;
>  	}
> =20
> -	return p->private;
> +	return ttm_pool_page_order_nodma(p);
>  }

[Severity: Low]
As reported by Natalie Vock on v6 [1], could ttm_pool_page_order() be
exported instead of adding a separate ttm_pool_page_order_nodma()?

Every other public ttm_pool helper in include/drm/ttm/ttm_pool.h takes
struct ttm_pool *pool as its first argument.  Exporting a pool-less
_nodma variant leaks TTM's internal page->private encoding split into
the public API.

Every caller in this series has access to struct ttm_pool * (via
xe->ttm.pool in Xe and bdev->pool or the pool parameter in TTM defrag),
so exporting ttm_pool_page_order() would handle both pool types
uniformly.

Separately, ttm_pool_unmap_and_free() still reads page->private directly
in its pool =3D=3D NULL branch instead of using the helper.

[1] https://lore.kernel.org/r/L8CKP82cTMuvUOXNlJAweQ@pixelcluster.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D2
