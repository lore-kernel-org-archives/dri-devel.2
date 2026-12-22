Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CEC606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLZlVls/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3F9110E50C;
	Tue, 22 Dec 2026 13:28:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27B8910E417;
 Tue, 22 Dec 2026 13:27:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DC2E640250;
 Tue, 22 Dec 2026 13:27:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15341F000DB;
 Tue, 22 Dec 2026 13:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797946076;
 bh=39VhgH7DjAffwKuyeS6kgAUNxK8PY1twezzyj3lfe0g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dLZlVls/VPaKr50JbB6pGXtyOuf9NjnXMFUL2LbsQ3kmOtnTEsU+vhkyxmCP5pcXr
 2G6tjBDyvwamGTBLY8ANb8Y/Re02cBsH2SP8qzSbsIsSa3cArYIUK5XmRUOr+cZTiA
 xHrb/u8CjBL3Jm7vf8vqovGqCnvkUM5W/TToVhv3kQwSPpqalRLtIBDDIzQPJT/WgW
 W8iew0FJPoNuYGDho54AKkiqyEY+BkE8vEMBB6Ys260GAuP2ZzrU5etKBAlT0/ogIM
 GTSuvNJw4ML8kv+EBTQr/6gSiF0xAc9FiLKgFI3j1e2kk+7lXg8qGpAnac2J2Z22As
 ktFvFMmPXN7HQ==
Message-ID: <sashiko-outbox-284389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] drm/ttm, drm/xe: Report backup progress
 separately from errors
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222131633.187645-6-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
 <20261222131633.187645-6-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:27:56 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: zero-progress -EBUSY BOs abort __xe_shrinker_walk()
  early
- [Low] drm/ttm: fault-injected partial backup in ttm_pool_backup()
  returns 0
--

commit bf2cd98e21558044fa92eae5bbc4857e77018b81
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/ttm, drm/xe: Report backup progress separately from errors

This commit changes ttm_pool_backup(), ttm_tt_backup(), ttm_bo_shrink() and
xe_bo_shrink() to return 0 or a negative error code while reporting the
number of shrunken pages through a separate pointer argument.  It updates
the xe shrinker to accumulate freed pages through that argument.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index dde98c33b2f65..8a9dab30047a0 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c

[ ... ]

> @@ -1398,7 +1403,8 @@ long ttm_pool_backup(struct ttm_pool *pool, struct =
ttm_tt *tt,
>  		__free_pages_gpu_account(page, order, false);
>  	}
> =20
> -	return shrunken ? shrunken : ret;
> +	*nr_shrunk =3D shrunken;
> +	return ret;
>  }

[Severity: Low]
Should ttm_pool_backup() return a negative error code when
backup_fault_inject truncates num_pages?

When should_fail(&backup_fault_inject, 1) triggers earlier in
ttm_pool_backup(), num_pages is cut in half without setting ret.  Under the
new contract, ttm_pool_backup() now returns 0 after leaving the tt only
partially backed up (or with zero pages shrunk).

Fault injection therefore no longer exercises the partial-backup error path
in callers.  Setting ret to -ENOMEM when fault injection truncates the loop
would keep the contract consistent.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shr=
inker.c
> index 28dbc0291a7a9..eb244e398b73c 100644
> --- a/drivers/gpu/drm/xe/xe_shrinker.c
> +++ b/drivers/gpu/drm/xe/xe_shrinker.c

[ ... ]

> @@ -153,16 +152,17 @@ static int __xe_shrinker_walk(struct xe_shrinker *s=
hrinker,
>  			if (!ttm_bo_shrink_suitable(ttm_bo, ctx))
>  				continue;
> =20
> -			lret =3D xe_bo_shrink(ctx, ttm_bo, flags, scanned);
> -			/* Like the TTM LRU walk, skip bos we can't shrink now. */
> -			if (lret =3D=3D -EBUSY)
> -				continue;
> -			if (lret < 0) {
> -				ret =3D lret;
> +			err =3D xe_bo_shrink(ctx, ttm_bo, flags, scanned, freed);
> +			/*
> +			 * Like the TTM LRU walk, skip bos we can't shrink now.
> +			 * They may have been partly shrunk, so check the scan
> +			 * target also when skipping.
> +			 */
> +			if (err && err !=3D -EBUSY) {
> +				ret =3D err;
>  				goto out;
>  			}
> =20
> -			*freed +=3D lret;
>  			if (*scanned >=3D to_scan)
>  				goto out;
>  		}

[Severity: Medium]
Can a BO that fails with -EBUSY and zero pages shrunk now abort
__xe_shrinker_walk() early?

xe_bo_shrink() adds ttm_tt_remaining_pages(tt) to *scanned before calling
ttm_bo_shrink().  On integrated GPUs with FlatCCS in pass 1 of
xe_shrinker_walk() (no_wait_gpu =3D=3D true), moving an idle XE_PL_TT BO ad=
ds
an unsignaled copy fence, so ttm_bo_wait_ctx() returns -EBUSY with 0 shrunk.

If that BO meets to_scan, __xe_shrinker_walk() aborts instead of walking
reclaimable BOs behind it, and xe_shrinker_walk() skips its later passes.
Because ttm_bo_shrink() leaves an unshrunk BO at the LRU head, it repeatedly
drains do_shrink_slab()'s scan budget while freeing zero pages.

This also contradicts the commit message's statement that there is no
functional change.  Continuing on -EBUSY when *freed did not increase would
avoid aborting on zero-progress skips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131633.1876=
45-1-thomas.hellstrom@linux.intel.com?part=3D5
