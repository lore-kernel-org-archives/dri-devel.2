Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03D1606A333
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQ8zGQjP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C7D110E060;
	Wed, 16 Dec 2026 06:12:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16CFA10E060;
 Wed, 16 Dec 2026 06:12:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 808E960D24;
 Wed, 16 Dec 2026 06:12:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DFD31F01568;
 Wed, 16 Dec 2026 06:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401529;
 bh=jslrw46dgjz/doJ3HDZN5GBiUewerDvJlkIFCsAjtiQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QQ8zGQjPvwbLSdc6y8wiA5J5J8P6QyyCtquwtbibnURfFxs4S6kYdrAbookWnMxYA
 sWsNOA/TTnBfua1ogQTmWcpEjoOF02T7V1B8ADZZwFTjzikmJR/wimMSjfgxpcNpVv
 CiHBPyGpyZp0DwsWD7zulU8gV9gXInxDgJYDHciPScZ2L7vxsZt5Hp/zRELy7FlbSC
 n7pL1kkzvAVC9Ym2B6Gkfq0D609VNf98sdlt7U3yQS3tcf9jgS+eeKMlaRr8o3/kV4
 iaiRs2DeW8TaokiK9EsfiLI5Bli1eJBuSphk86qchtIRGQKsnZ3LyyY9IN7DIVPi/p
 g25H/5e9ffl1A==
Message-ID: <sashiko-outbox-272268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/29] drm/ttm: Add ttm_bo_defrag()
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-9-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-9-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:12:08 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/ttm: ttm_tt_defrag() drains prealloc and runs
  ttm_pool_free() under resv
- [Low] drm/ttm: misplaced
  EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_unpopulate)
--

commit 4a9d74825556f1d779ebd8424db28a1e7d89287b
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm: Add ttm_bo_defrag()

This commit adds ttm_bo_defrag() and supporting ttm_tt and ttm_pool helpers
to re-back buffer objects with beneficial-order pages from a preallocated
pool while borrowing unchanged chunks from the old tt.

> diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> index 748f67995097f..2985c39846b20 100644
> --- a/drivers/gpu/drm/ttm/ttm_tt.c
> +++ b/drivers/gpu/drm/ttm/ttm_tt.c

[ ... ]

> @@ -441,15 +455,116 @@ void ttm_tt_unpopulate(struct ttm_device *bdev, st=
ruct ttm_tt *ttm)

[ ... ]

> +	ret =3D ttm_pool_defrag_alloc(pool, ttm, src, pp);
> +	if (ret)
> +		return ret;
> +
> +	ttm->nr_unowned_pages =3D ttm->num_pages -
> +		((pgoff_t)(pp->used - used) << pp->order);
> +	ttm->page_flags |=3D TTM_TT_FLAG_PRIV_POPULATED;
> +	ttm_tt_charge(bdev, ttm, ttm_tt_owned_pages(ttm));
> +
> +	/*
> +	 * Defragmentation is opportunistic: rather than swapping out other
> +	 * buffer objects to make room for the new chunks, give up.
> +	 */
> +	if (!(ttm->page_flags & TTM_TT_FLAG_EXTERNAL) &&
> +	    (atomic_long_read(&ttm_pages_allocated) > ttm_pages_limit ||
> +	     atomic_long_read(&ttm_dma32_pages_allocated) >
> +	     ttm_dma32_pages_limit)) {
> +		ttm_tt_defrag_abort(bdev, ttm, src, pp);
> +		return -ENOMEM;
>  	}

[Severity: Medium]
Can ttm_tt_defrag() check the remaining headroom against ttm_pages_limit
and ttm_dma32_pages_limit before consuming chunks from pp?

Near the global page limit, ttm_pool_defrag_alloc() consumes all available
chunks from pp first and then fails the whole pass with -ENOMEM instead of
doing a partial upgrade within the remaining headroom.  This also drains
pp->used, wasting preallocated chunks for any remaining BOs in the pass.

Both this abort path and a bdev->funcs->defrag() failure in ttm_bo_defrag()
run ttm_tt_defrag_abort() -> ttm_pool_free() under bo->base.resv.  That
unmaps DMA, re-zeroes already-zeroed WC/UC pages in ttm_pool_type_give(),
and can trigger ttm_pool_shrink() -> set_pages_wb() TLB shootdowns.

Capping the upgrade count to the remaining headroom beforehand and rolling
back pp->used for untouched chunks on pre-defrag aborts would allow partial
upgrades and keep teardown outside bo->base.resv.

[ ... ]

> +void ttm_tt_defrag_abort(struct ttm_device *bdev, struct ttm_tt *ttm,
> +			 struct ttm_tt *src, struct ttm_pool_prealloc *pp)
> +{
> +	ttm_tt_charge(bdev, ttm, -(long)ttm_tt_owned_pages(ttm));
> +	ttm_pool_defrag_disown(ttm, src);
> +	ttm_pool_free(pp->pool, ttm);
> +
>  	ttm->page_flags &=3D ~TTM_TT_FLAG_PRIV_POPULATED;
>  	ttm->nr_suboptimal_pages =3D 0;
> +	ttm->nr_unowned_pages =3D 0;
>  }
>  EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_unpopulate);

[Severity: Low]
EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_unpopulate) ended up attached to
ttm_tt_defrag_abort() after the new defrag helpers were inserted above it.
It should stay directly below ttm_tt_unpopulate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D8
