Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91C8606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHbsKIYJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC1B310EF20;
	Sat, 12 Dec 2026 16:44:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CDE310EF70
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 16:44:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 80B4B60D4E;
 Sat, 12 Dec 2026 16:44:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260751F00936;
 Sat, 12 Dec 2026 16:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797093847;
 bh=aiBrbgkem8Xd2Hp4R+zAPnPrn8xDlTo0cd1sEsEsImA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eHbsKIYJgCf1TMJGe1SsCJkKyJ0Zl4wHMMsrpcjN/HCvep1siNt8IDkq2MEwQUezf
 wNYdSJ3KRGaU+gzaWqWPhoVncUNLJlUx2iTMDT03ObcKgFl1aPkUFwyeXmRtuBYEOO
 ZpYxQElk2EnOcxvxLY3Sicglvm4G3K1vmAWAg0QGt2o8OYCVbLsAHpfntkljZ0wXZi
 fFne2/NXElcuHQK9gCC8mCD8GcEkJXd4pqBejWLdu8hMY+dmDNwJ5ZmWNca5z2zQ5M
 TpSPTi0yiryLO//nVAB7B01l69EpSV9V9sVWkaRp0nz5/bg1BOIp8g62wRyLuZRy0+
 2orNie9rtlr2A==
Message-ID: <sashiko-outbox-265805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/ttm: defer evicting BOs with active bookkeeping
 fences
To: "Jiahou Chu" <jiahouchu@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212162151.68233-1-jiahouchu@gmail.com>
References: <20261212162151.68233-1-jiahouchu@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 16:44:06 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/ttm: BOOKKEEP fence check causes O(N) LRU scans and
  mixed-workload stalls
- [Medium] drm/ttm: busy-BO deferral inverts BO priority tiers in
  ttm_bo_evict_cb()
- [Medium] drm/ttm: eviction_valuable() side effects run on skipped busy
  SVM BOs
- [Medium] drm/ttm: skipping busy BOs exhausts ticket budget and repeats
  lock waits
- [Medium] drm/ttm: trylock try_busy pass evicts compute BOs before
  contended idle BOs
--

commit 0fff0e64abd8361cbc112e038da71ae914297340
Author: Jiahou Chu <jiahouchu@gmail.com>

drm/ttm: defer evicting BOs with active bookkeeping fences

This commit adds try_busy and hit_busy flags to struct ttm_bo_evict_walk
so ttm_bo_evict_alloc() and ttm_bo_evict_cgroup() prefer evicting idle BOs
before BOs with unsignaled DMA_RESV_USAGE_BOOKKEEP fences within each
dmem.low tier.

> diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
> index 53c68e29ebc21..e5387b2d520ca 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo.c

[ ... ]

> @@ -681,6 +685,17 @@ static s64 ttm_bo_evict_cb(struct ttm_lru_walk *walk=
, struct ttm_buffer_object *
>  	if (bo->pin_count || !bo->bdev->funcs->eviction_valuable(bo, evict_walk=
->place))
>  		return 0;
> =20
> +	/*
> +	 * Defer evicting BOs carrying active GPU/compute bookkeeping fences
> +	 * (e.g. AMDKFD eviction fences or active user queues) until idle BOs
> +	 * within the same cgroup protection tier have been exhausted.
> +	 */
> +	if (!bo->deleted && !evict_walk->try_busy &&
> +	    !dma_resv_test_signaled(bo->base.resv, DMA_RESV_USAGE_BOOKKEEP)) {
> +		evict_walk->hit_busy =3D true;
> +		return 0;
> +	}

[Severity: High]
Does querying DMA_RESV_USAGE_BOOKKEEP via dma_resv_test_signaled() also
skip BOs with ordinary pipelined KERNEL, WRITE, or READ fences?

Because enum dma_resv_usage is ordered KERNEL < WRITE < READ < BOOKKEEP,
dma_resv_test_signaled(bo->base.resv, DMA_RESV_USAGE_BOOKKEEP) returns
false for any unsignaled fence, not just compute eviction fences.

On a mixed graphics and AMDKFD workload with no idle BOs left, the
try_busy =3D=3D false pass skips both AMDKFD BOs and pipelined-evictable
graphics BOs; the try_busy =3D=3D true pass then restarts at the LRU head
and evicts the AMDKFD BO first, triggering process-wide preemption.

Under active overcommit, this also turns O(1) head eviction into O(N)
full-LRU scans under bdev->lru_lock (doubling worst-case walks) and can
evict hotter idle BOs near the tail before older pipelined head BOs.

Also, bo->base.resv is already locked here, yet dma_resv_test_signaled()
runs unlocked RCU iteration with atomic fence refcount updates, bouncing
the shared amdgpu_amdkfd_fence cacheline.  Using dma_resv_for_each_fence()
and checking for DMA_RESV_USAGE_BOOKKEEP specifically avoids both issues.

[Severity: Medium]
Can deferring busy BOs inside ttm_bo_evict_cb() invert TTM's bo->priority
ordering?

A single ttm_lru_walk_for_evict() walks all priority buckets in
man->lru[0..TTM_MAX_BO_PRIORITY - 1].  Skipping busy lower-priority BOs
when try_busy is false lets the walk advance into higher priority buckets
before try_busy =3D=3D true revisits the lower-priority lists.

On amdgpu, idle priority-2 VM page tables (which pass amdgpu_vm_evictable()
when idle) can be evicted ahead of busy priority-0 discardable or
priority-1 user BOs, and on i915 live CPU-mappable LMEM BOs can be evicted
ahead of busy purgeable objects.

[Severity: Medium]
Should the try_busy check run before bo->bdev->funcs->eviction_valuable()
so driver side effects do not execute on skipped BOs?

In amdgpu_ttm_bo_eviction_valuable(), AMDKFD SVM BOs call
svm_range_evict_svm_bo(), which irreversibly marks svm_bo->evicting,
migrates VRAM ranges to RAM, and drops svm_bo->kref (leaving bo->deleted
false because the LRU cursor holds a bo->kref).

If ttm_bo_evict_cb() visits an SVM BO during svm_range_vram_node_new()
while its DMA_RESV_USAGE_KERNEL clear fence from amdgpu_bo_create() is
still unsignaled, try_busy =3D=3D false tears down svm_bo and then returns 0
without calling ttm_bo_evict().

That defers VRAM reclaim to async delayed_delete and skips eviction
accounting in both ttm_bo_evict_alloc() and ttm_bo_evict_cgroup(),
causing unnecessary over-eviction.

[ ... ]

> @@ -745,6 +760,15 @@ static int ttm_bo_evict_alloc(struct ttm_device *bde=
v,
>  	evict_walk.walk.arg.trylock_only =3D true;
>  	lret =3D ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
> =20
> +	/*
> +	 * If unprotected idle BOs were insufficient, fall back to unprotected
> +	 * BOs with active bookkeeping fences before crossing dmem.low.
> +	 */
> +	if (!lret && evict_walk.hit_busy) {
> +		evict_walk.try_busy =3D true;
> +		lret =3D ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
> +	}

[Severity: Medium]
Won't running try_busy =3D true while trylock_only is still set evict busy
compute BOs before trying to lock contended idle BOs?

Active AMDKFD BOs do not keep bo->base.resv locked while queues run, so
dma_resv_trylock() succeeds on them.  If unprotected idle BOs are
transiently locked during the first pass, this fallback evicts unlocked
compute BOs and triggers preemption instead of waiting on the idle BOs.

ttm_bo_evict_cgroup() has the same ordering, where sleeping_lock =3D=3D true
holds at most one lock at a time and carries no WW -EDEADLK risk.

[ ... ]

> @@ -770,10 +803,17 @@ static int ttm_bo_evict_alloc(struct ttm_device *bd=
ev,
>  		lret =3D ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
>  	} while (!lret && evict_walk.evicted);
> =20
> +	if (!lret && evict_walk.hit_busy && !evict_walk.try_busy) {
> +		evict_walk.try_busy =3D true;
> +		goto retry;
> +	}

[Severity: Medium]
Does skipping busy BOs in the ticket-locking pass exhaust the per-walk
ticket budget and repeat lock waits on contended busy BOs?

ttm_lru_walk_ticketlock() clears arg->ticket after the first contended
BO.  If that BO is busy and skipped with evicted =3D=3D 0, the rest of the
walk skips all contended idle BOs, and execution immediately escalates
to try_busy =3D true and evicts the busy BO.

If ttm_lru_walk_ticketlock() hits -EDEADLK on a busy BO that try_busy =3D=3D
false intended to skip, it translates that to -ENOSPC and aborts the
allocation.

If an unlocked idle BO later in the walk is evicted, the loop restores
arg.ticket and re-sleeps on the same unmoved busy BO at the LRU head on
every iteration; ttm_bo_evict_cgroup() similarly sleeps on every contended
busy BO just to skip it during try_busy =3D=3D false and again on retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162151.6823=
3-1-jiahouchu@gmail.com?part=3D1
