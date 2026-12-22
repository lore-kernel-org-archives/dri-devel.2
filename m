Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6466E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6brTIOg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDA8C10EFE6;
	Tue, 22 Dec 2026 13:32:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6ED6710EFE6;
 Tue, 22 Dec 2026 13:32:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CCB976022F;
 Tue, 22 Dec 2026 13:32:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6530B1F000DE;
 Tue, 22 Dec 2026 13:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797946358;
 bh=QDZiHQr9Uc6w+LSxmnURBH8o/pdO0wSzF9mku2ZH1pI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=T6brTIOg0xmCGCa7DGTU1tBmsqRNTSyiZAxo8CztW13Wz1OL8MGek7WMh5lcwyM3N
 rEQgjWj+VA8XbLoUfEl6LZ66qcynBlBnTZJjkvjyPfucKJRx5jdMbR8MeUXePTrPuG
 yd4mUDaCZ+dTKaqEfwJE8jlj1IZSkWSj10K7zSLsStoZ36qAFD2ZQMFUnLfvHQa8lI
 ZrcZAjjZCqAN2ye6C241eFyJGIB+n1bmEqJ6rvb6V4Hjn1zOTFWWZYkDHnOBYyhv56
 o/t8inumT3h7Sqz8kAlEIfufkK7DRT9cg8MbGTsm6rg+33ZHn+a4IsohsG2OQ9hg7Q
 nnHUPz9Fq1irg==
Message-ID: <sashiko-outbox-284396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] drm/xe: Only defer shrinker work a more capable
 context might do
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222131633.187645-8-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
 <20261222131633.187645-8-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:32:37 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe: xe_shrinker_scan_done() causes redundant LRU walks
  without SHRINK_STOP
- [Medium] drm/xe: xe_shrinker_scan_done() never returns SHRINK_STOP on
  backup -ENOMEM
- [Medium] drm/xe: redundant xe_shrinker_needs_wait() walks in
  __xe_shrinker_walk()
--

commit b23e1a1258a640e531b76dd5e0454e5d42c1eafd
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/xe: Only defer shrinker work a more capable context might do

This commit changes the xe shrinkers to only defer unfinished scan work
when a more capable reclaim context might make progress, reporting the full
shrinkable or purgeable page population as scanned otherwise.

> diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shr=
inker.c
> index eb244e398b73c..d897fea1e26fc 100644
> --- a/drivers/gpu/drm/xe/xe_shrinker.c
> +++ b/drivers/gpu/drm/xe/xe_shrinker.c

[ ... ]

> @@ -149,16 +170,34 @@ static int __xe_shrinker_walk(struct xe_shrinker *s=
hrinker,
>  				continue;
>  			}
> =20
> -			if (!ttm_bo_shrink_suitable(ttm_bo, ctx))
> +			if (!ttm_bo_shrink_suitable(ttm_bo, ctx)) {
> +				*defer |=3D xe_shrinker_needs_wait(ttm_bo, ctx, flags);
>  				continue;
> +			}

[Severity: Medium]
Can this avoid calling xe_shrinker_needs_wait() on every busy BO?

Because bitwise |=3D does not short-circuit, once *defer is set, every
remaining busy BO on the LRU still calls xe_bo_shrinkable() ->
xe_bo_eviction_valuable() and walks its GPUVM list via
drm_gem_for_each_gpuvm_bo().  In addition, when kswapd runs
(!ctx->no_wait_gpu), Pass 1 of xe_shrinker_walk() temporarily sets
ctx->no_wait_gpu =3D true and runs this check on every busy BO even though
Pass 1's *defer value is discarded or overwritten by Pass 2.

Guarding the call with "if (!*defer)" and skipping it when a waiting pass
will follow would avoid those redundant walks.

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
> +	if (defer) {
> +		if (!nr_scanned)
> +			return SHRINK_STOP;
> +
> +		sc->nr_scanned =3D nr_scanned;
> +		return freed;
> +	}

[Severity: Medium]
Can xe_shrinker_scan_done() ever return SHRINK_STOP after backup -ENOMEM?

xe_bo_shrink() unconditionally adds old_remaining (> 0) to *scanned before
calling ttm_bo_shrink().  When direct reclaim (!flags.may_writeback) hits
backup -ENOMEM, __xe_shrinker_walk() sets *defer =3D true, but nr_scanned is
already non-zero, so this branch returns freed (0 on zero-progress -ENOMEM)
instead of SHRINK_STOP.

Because ttm_bo_shrink() leaves a zero-progress or partial -ENOMEM BO at the
head of the LRU (marked TTM_TT_FLAG_PARTIAL), do_shrink_slab() keeps
looping on the same failing BO in the same !may_writeback context, charging
old_remaining to scanned and SLABS_SCANNED each time and draining
next_deferred instead of deferring the work.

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
Can returning freed (0) without SHRINK_STOP here cause a spin of redundant
empty LRU walks in do_shrink_slab()?

For purge_shrink (default seeks =3D 2, batch =3D SHRINK_BATCH =3D 128),
do_shrink_slab() at priority 0 sets total_scan =3D 2 * freeable.  Once
purgeable_pages drains to 0, each subsequent call sets sc->nr_scanned to
max3(0, 128, 0) =3D 128 and returns 0, so do_shrink_slab() loops
total_scan / 128 times.  Because shrunk and purged BOs remain on the
XE_PL_SYSTEM LRU, every empty call runs full LRU passes under bdev->lru_lock
across all previously purged and shrunk BOs.

Even when population has not drained, total_scan can reach 2 * freeable (and
nr + delta can be larger still), so reporting 1 * population still triggers
a second redundant multi-pass walk and can leave shrinker->nr_deferred
positive.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131633.1876=
45-1-thomas.hellstrom@linux.intel.com?part=3D7
