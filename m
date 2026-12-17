Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B89C606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jg29AKQ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 935D1113098;
	Thu, 17 Dec 2026 14:00:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2CE8113098;
 Thu, 17 Dec 2026 14:00:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6F2C440A89;
 Thu, 17 Dec 2026 14:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E5B1F01567;
 Thu, 17 Dec 2026 14:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797516006;
 bh=1sZni8zcrw6ID5PtlTCRwNf4jzk9Zg8zW2CshelEc6I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Jg29AKQ/+lWEukY+tsvNwgRIowgkGaHGIEFYiIZ2Ci4lbulkKIMbj7JynWGCv+LqR
 MXAkmmMrZxmMm2MsqsETz0ZzSAehpU2eP7NCIr0IvLbj7Fvs3v/WYbAzDUgKGSgVs2
 iinwrF1ZIJMPWbFpwftPx2aLmFkfA3CF+SmygJUjHYcZVMNDCdFYigGAY2x91LbOMp
 +/GSg6mdeZZjWnr+/NP1XREdmB75+OXFBjXKfAFul59AAhZB1UqkYrYIBtIELqzbUQ
 ZS9Uc+E7zCONOLDW3dibD5xyHlQVxCC2VlOlPfYP8nNzbnNLpi9q6V32z1QjvTX8mf
 qalaCVDOBHqSg==
Message-ID: <sashiko-outbox-275429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] drm/xe: Only defer shrinker work a more capable
 context might do
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217133735.39501-7-thomas.hellstrom@linux.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
 <20261217133735.39501-7-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:00:05 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/xe: xe_shrinker_scan_done() causes redundant LRU walks and
  deferral bugs
- [Medium] drm/xe: xe_shrinker_scan_done() discards progress by
  returning SHRINK_STOP
- [Medium] drm/xe: xe_shrinker_needs_wait() defers unshrinkable GPU-busy
  BOs
- [Medium] drm/xe: shrinker error paths spuriously set or preserve defer
- [Medium] drm/xe: __xe_shrinker_walk() misses mid-BO -ENOMEM deferral
  on partial backup
--

commit 792634ac7a64992346dd6dd409ddd7ff6b5009e9
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/xe: Only defer shrinker work a more capable context might do

This commit changes the xe shrinkers to return SHRINK_STOP only when a
walk ends early after skipping BOs that a more capable reclaim context
could shrink, and otherwise reports the shrinkable or purgeable population
as scanned so the core does not defer remaining work.

> diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shr=
inker.c
> index 28dbc0291a7a9..b1b2bf0c58126 100644
> --- a/drivers/gpu/drm/xe/xe_shrinker.c
> +++ b/drivers/gpu/drm/xe/xe_shrinker.c
> @@ -104,12 +104,28 @@ static void xe_shrinker_runtime_pm_put(struct xe_sh=
rinker *shrinker, bool runtim
>  		xe_pm_runtime_put(shrinker->xe);
>  }
> =20
> +/*
> + * Whether @bo is unsuitable for shrinking only because @ctx doesn't all=
ow
> + * waiting for the gpu.
> + */
> +static bool xe_shrinker_needs_wait(struct ttm_buffer_object *bo,
> +				   struct ttm_operation_ctx *ctx)
> +{
> +	struct ttm_operation_ctx wait_ctx =3D *ctx;
> +
> +	if (!ctx->no_wait_gpu)
> +		return false;
> +
> +	wait_ctx.no_wait_gpu =3D false;
> +	return ttm_bo_shrink_suitable(bo, &wait_ctx);
> +}

[Severity: Medium]
Can xe_shrinker_needs_wait() return true for GPU-busy BOs that
xe_bo_shrink() unconditionally rejects with -EBUSY even when waiting is
allowed?

Imported DMA-BUF BOs omit TTM_TT_FLAG_EXTERNAL_MAPPABLE in
xe_ttm_tt_create(), yet ttm_tt_populate() still marks them populated, so
a busy imported BO passes ttm_bo_shrink_suitable() once no_wait_gpu is
cleared.  The same applies to BOs failing xe_bo_eviction_valuable() and
partially backed-up non-purgeable BOs during a purge scan, causing
spurious deferral and re-accumulating shrinker->nr_deferred.

[ ... ]

> @@ -150,14 +169,30 @@ static int __xe_shrinker_walk(struct xe_shrinker *s=
hrinker,

[ ... ]

>  			lret =3D xe_bo_shrink(ctx, ttm_bo, flags, scanned);
>  			/* Like the TTM LRU walk, skip bos we can't shrink now. */
>  			if (lret =3D=3D -EBUSY)
>  				continue;
> +			/* A more capable reclaim context might shrink this bo. */
> +			if (lret =3D=3D -EAGAIN) {
> +				*defer =3D true;
> +				continue;
> +			}
>  			if (lret < 0) {
> +				/*
> +				 * Out of backup memory, so skipped bos don't
> +				 * matter. Only with may_writeback could a
> +				 * backup use the kernel reserves. If it
> +				 * already did, no context can do better, so
> +				 * override any earlier defer.
> +				 */
> +				if (lret =3D=3D -ENOMEM)
> +					*defer =3D !flags.may_writeback;

[Severity: Medium]
Should -ENOMEM set *defer =3D !flags.may_writeback during a purgeable scan?

xe_shrinker_scan_purgeable() leaves flags.may_writeback false even in
kswapd, and purging does not use backup memory, yet xe_bo_shrink_purge()
can return -ENOMEM from ttm_bo_mem_space() -> ttm_sys_man_alloc() on
XE_PL_TT BOs, unconditionally deferring kswapd work.

Also, if pass 1 of xe_shrinker_walk() sets *defer =3D true under its
temporary no_wait_gpu =3D true override and then aborts on a non-ENOMEM
error, xe_shrinker_walk() returns early without running pass 2 and leaves
that stale *defer =3D true for kswapd.

>  				ret =3D lret;
>  				goto out;
>  			}

[Severity: Medium]
Does checking lret =3D=3D -ENOMEM here miss a mid-BO backup -ENOMEM when
partial progress was made?

When ttm_pool_backup() hits -ENOMEM after backing up at least one page
without may_writeback, it returns the positive shrunken page count rather
than -ENOMEM and ttm_tt_backup() sets TTM_TT_FLAG_PARTIAL.  If this
happens on the last idle BO before reaching to_scan, *defer stays false
and xe_shrinker_scan_done() drops the remaining deferred work instead of
deferring it to kswapd; with may_writeback set, a mid-BO -ENOMEM also
fails to override an earlier *defer =3D true.

[ ... ]

> @@ -404,6 +442,42 @@ static bool xe_shrinker_runtime_pm_get(struct xe_shr=
inker *shrinker)

[ ... ]

> +static unsigned long xe_shrinker_scan_done(struct xe_shrinker *shrinker,
> +					   struct shrink_control *sc, int ret,
> +					   unsigned long nr_scanned,
> +					   unsigned long freed, bool defer,
> +					   bool purge)
> +{
> +	long population;
> +
> +	if (!ret && nr_scanned >=3D sc->nr_to_scan) {
> +		sc->nr_scanned =3D nr_scanned;
> +		return freed;
> +	}
> +
> +	if (defer)
> +		return SHRINK_STOP;

[Severity: Medium]
Does returning SHRINK_STOP whenever defer is true discard reclaimed and
scanned page accounting from BOs already shrunk in this call?

If earlier BOs freed pages before the walk hit a GPU-busy BO or a backup
-ENOMEM (which can happen even when nr_scanned >=3D sc->nr_to_scan, since
xe_bo_shrink() updates *scanned before ttm_bo_shrink() fails),
do_shrink_slab() breaks on SHRINK_STOP before accumulating freed or
subtracting sc->nr_scanned.  That under-reports reclaimed pages to vmscan
and leaves already-scanned work in shrinker->nr_deferred.

> +
> +	read_lock(&shrinker->lock);
> +	population =3D purge ? shrinker->purgeable_pages :
> +		shrinker->shrinkable_pages;
> +	read_unlock(&shrinker->lock);
> +
> +	sc->nr_scanned =3D max3(nr_scanned, sc->nr_to_scan,
> +			      (unsigned long)max(population, 0L));
> +	return freed;
> +}

[Severity: High]
Can returning 0 with sc->nr_scanned based on the post-walk population
trigger a storm of empty LRU walks in do_shrink_slab()?

In do_shrink_slab(), total_scan can reach 2 * freeable (for example on
purge_shrink at priority 0 or drop_slab_node()).  Once BOs are purged or
backed up, population drops to 0 and sc->nr_scanned falls back to
sc->nr_to_scan (128 pages for purge_shrink), so the loop makes up to
total_scan / batch_size empty scan_objects() calls instead of stopping;
because ttm_bo_shrink() keeps shrunk and purged BOs on the XE_PL_SYSTEM
LRU, each empty call performs full LRU walks under bdev->lru_lock.

Even when population stays equal to freeable, reporting 1 * population
does not cover total_scan up to 2 * freeable or nr + delta in
next_deferred, so it neither exits do_shrink_slab() in one pass nor
clears deferred work.  It also inflates SLABS_SCANNED by the full device
population whenever nr_to_scan or ttm_backup_bytes_avail() is small.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217133735.3950=
1-1-thomas.hellstrom@linux.intel.com?part=3D6
