Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8E2606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1HeIIpl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8042B10E417;
	Tue, 22 Dec 2026 13:28:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05C6710E4F3;
 Tue, 22 Dec 2026 13:28:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D8D69612F7;
 Tue, 22 Dec 2026 13:28:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE921F000D9;
 Tue, 22 Dec 2026 13:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797946093;
 bh=wZJafMhsCl9HyOYVJo1cYWrfPxdA5NMX3lCv2ZHzEgk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b1HeIIpleYfQj8zF/OZ/SfMzXjKSsHn9voPc1oyGt9DKN0WWYmSaPZGpPiMwyI+RK
 9SH5XdqRvbTJ0JDH5MNllqBo7MOlvvoi3/h4LdPdcIqHmQF7kT8HfMqJpol3LMfQD2
 UQesbqSf0wgXCIGNJ1cUQhMGVnjCVvCjJb6UPkD8bjses5SiPRoLt+xLdeOJ1sQ3c1
 2gAa0FILCX8k2cY6c4dN97fqPgioKuvJS7kAHE4cIsN6aCUm4Cc6WOUpKMr4bSdKQJ
 gkGkXtWG2CuopFEA9ddS96s+3mEPMWZk6y/NkmEYVoWBlGH7IURIHjNOJgVldyNHk+
 XRwXcvKOOoqLQ==
Message-ID: <sashiko-outbox-284392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] drm/ttm: Stop shrinking when out of backup memory
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222131633.187645-7-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
 <20261222131633.187645-7-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:28:13 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: xe_shrinker_scan() ignores -ENOMEM and fails to
  return SHRINK_STOP
- [Low] drm/ttm: ttm_pool_backup() splits high-order pages before
  reserve retry
--

commit 6bd843678a48f5ab28351817b9b4ed345a18c9bc
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/ttm: Stop shrinking when out of backup memory

This commit passes -ENOMEM from ttm_tt_backup() through ttm_bo_shrink()
so the xe shrinker stops instead of continuing to the next buffer object.
When may_writeback is set, it also splits a high-order compound in
ttm_pool_backup() and retries at order 0 if backing up its first subpage
fails with -ENOMEM.

> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index 92db138f8b07e..0e0bd2e170cc4 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
[ ... ]
> @@ -1176,7 +1181,7 @@ int ttm_bo_shrink(struct ttm_operation_ctx *ctx, st=
ruct ttm_buffer_object *bo,
>  		spin_unlock(&bdev->lru_lock);
>  	}
> =20
> -	if (ret && ret !=3D -EINTR)
> +	if (ret && ret !=3D -EINTR && ret !=3D -ENOMEM)
>  		return -EBUSY;
> =20
>  	return ret;

[Severity: Medium]
Does xe_shrinker_scan() actually stop do_shrink_slab() when
ttm_bo_shrink() returns -ENOMEM?

xe_bo_shrink() adds old_remaining to *scanned before calling
ttm_bo_shrink(), so nr_scanned is non-zero even when backup fails
immediately with -ENOMEM and freed =3D=3D 0.  xe_shrinker_scan() discards
the error from xe_shrinker_walk() and returns 0 instead of SHRINK_STOP:

drivers/gpu/drm/xe/xe_shrinker.c:xe_shrinker_scan() {
	...
	xe_shrinker_walk(shrinker, &ctx, shrink_flags,
			 xe_shrinker_min_age(shrinker), nr_to_scan, &nr_scanned,
			 &freed);

	sc->nr_scanned =3D nr_scanned;
	xe_shrinker_runtime_pm_put(shrinker, runtime_pm);

	return nr_scanned ? freed : SHRINK_STOP;
}

Because the failing BO stays at the head of the XE_PL_SYSTEM LRU,
do_shrink_slab() keeps re-invoking xe_shrinker_scan() on that same BO,
subtracting only its old_remaining from total_scan on each iteration,
until total_scan is exhausted.

Commit "drm/xe: Only defer shrinker work a more capable context might
do" masks this for kswapd, but direct reclaim (!may_writeback) still
hits it.  Returning SHRINK_STOP when xe_shrinker_walk() fails with
-ENOMEM and freed =3D=3D 0 would let do_shrink_slab() stop.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 8a9dab30047a0..d6c4db7d9471c 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -1369,6 +1369,19 @@ int ttm_pool_backup(struct ttm_pool *pool, struct =
ttm_tt *tt,
>  			goto retry;
>  		}
> =20
> +		/*
> +		 * A high-order compound failing before backing up even its
> +		 * first subpage would otherwise stop the shrinking, although
> +		 * order-0 pages may still use the reserves. Split it and
> +		 * retry at order 0.
> +		 */
> +		if (unlikely(handle =3D=3D -ENOMEM && order && !nr_backed &&
> +			     flags->may_writeback)) {
> +			ttm_pool_split_for_swap(pool, page);
> +			npages =3D 0;
> +			continue;
> +		}
> +
>  		/*
>  		 * Zero progress on this compound (whether order 0 or a
>  		 * high-order compound that failed before backing up even

[Severity: Low]
Can this split the high-order compound unnecessarily and repeat a
failing non-reserve allocation on subpage 0?

Splitting before trying reserve_gfp shatters the compound even when
kernel reserves are exhausted and the order-0 retry still fails with
-ENOMEM and zero progress.

When !flags->force_writeback, continuing to the next iteration at order
0 also re-selects the same non-reserve alloc_gfp that
shmem_get_folio_gfp() already tried at order 0 before returning -ENOMEM.

Retrying subpage 0 at order 0 directly with reserve_gfp and writeback
enabled before splitting avoids both, and lets the existing
nr_backed < npages path split the compound only if subpage 0 succeeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131633.1876=
45-1-thomas.hellstrom@linux.intel.com?part=3D6
