Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6DF606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pixelcluster.dev header.i=@pixelcluster.dev header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=kK3lVYay
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DAA310E807;
	Tue,  8 Dec 2026 18:00:36 +0000 (UTC)
Received: from smtpout7.mo538.mail-out.ovh.net
 (smtpout7.mo538.mail-out.ovh.net [51.210.91.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36C5910E2F0;
 Tue,  8 Dec 2026 18:00:29 +0000 (UTC)
Received: from director5.derp.mail-out.ovh.net
 (director5.derp.mail-out.ovh.net [79.137.60.225])
 by mo538.mail-out.ovh.net (Postfix) with ESMTPS id 4jkRZz1NRFz5wKw;
 Tue,  8 Dec 2026 18:00:27 +0000 (UTC)
Received: from director5.derp.mail-out.ovh.net
 (director5.derp.mail-out.ovh.net. [127.0.0.1])
 by director5.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <arunpravin.paneerselvam@amd.com>; Tue,  8 Dec 2026 18:00:26 +0000 (UTC)
Received: from mta7.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.54.226])
 by director5.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jkRZy6xM1z6Md8; Tue,  8 Dec 2026 18:00:26 +0000 (UTC)
Received: from pixelcluster.dev (unknown [10.1.6.2])
 (Authenticated sender: nat@pixelcluster.dev)
 by mta7.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id 290A4B821F6; 
 Tue,  8 Dec 2026 18:00:26 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-107S00177030322-3ab4-46f1-ad96-8c754a94234c,
 AAA537F0428E7B35F0806C77A6B73583CA207E97) smtp.auth=nat@pixelcluster.dev
X-OVh-ClientIp: 141.95.41.139
From: Natalie Vock <nat@pixelcluster.dev>
To: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Matthew Brost <matthew.brost@intel.com>
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org,
 Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v6 08/35] drm/ttm: Harvest beneficial-order pages on
 defragmentation moves
Date: Tue, 08 Dec 2026 19:00:25 +0100
Message-ID: <cvZhRNdeS0GRz3o_iLcTAA@pixelcluster.dev>
In-Reply-To: <20261203202352.4153159-9-matthew.brost@intel.com>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-9-matthew.brost@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
x-ovh-tracer-id: 5024328335179342140
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEi0HcGMQoq0jTdIj7Wmfp2mFSwiWTDL3eMeANUXK3WKe6e82hY364zG+X1aKmX+kPLLdfAuh6zwFiPeMtl9C0btKSIFfFuLff5U64huwVJEp6eDnt3WJWnZCFHHgf8KRmo2/YbzLtWQipMPx03XJY0/a5akKkFKqQOAeuE453ywuVEsVzbxLj+t3gNh2XeQH/ZgiV4oPLnmQLohTrySr8WRbjyQU7kXfhCWYAuJCqzL8ArtMvwIRd5O5kAJChmYEeTa+GAkuO9OUmgnHsQTGrBm+NR9VZZndWri0ZiT1m9yzlL4WkyXNXB+kGgYJoraWfsVFy1Yvcp651oZc04VFSvbGccCK63RrSplpmWfntv2QMEpE1Yshgksu8wLzPpfMK6LZOnQi7F/GBbdJahtA7xOPFbyDxfBuGph4CSCyIdq6pO09yezBTdMiV6zuWnSrUmXmMLqm+DKRFakJVSpdl+WHOn3HM5Sx/pAplOPD+FcutEvQZnSwVR7SGTES4juNQuql9V8cA5xWyU9fPa03F+kw4F5H/JaHU9MuqEi1hsRwG5tA68Ib84HSGvNvo062qzrTK2+KE7MiIMrX2TCKBoXJK8XEj5WqgTdZJmhNUJReYAUga9R6sZuKbUEAZUHjsKrPVlVe4ALTnqfjFIKVVNCp15f6AT2LiXxywnJ5X0Kw
DKIM-Signature: a=rsa-sha256; bh=4Vui/vtj0RXEd6xAQbvug/puBbHebPpvVBni53bsb8Q=; 
 c=relaxed/relaxed; d=pixelcluster.dev; h=From;
 s=ovhmo-selector-1; t=1796752827; v=1;
 b=kK3lVYaySZj1yV8waOfp8BGz8LlGrhqPTn8xnh0LUYlV/2iRImYXS1lHgnAEZ+prkZR57Fss
 5UrIfyNZToTuhE3zXgRMowU5pbdeTQAY4xAMTvwzzVyxdHvXCmLVyJEc4r4OxJDHBLtx3zdHH3j
 CDpQ5hyG+Upw2A1QlK613oaEn3R3/oloDgF7MBZc+670TLMotOuRVekDN1ReLcjua0lE2JCph8u
 75WD35nP2R7tHN4DrFMRWDar+5ovNHf/VPgXRFLSdO3WY21vCTGpiGy9O8L0xL3Du3Nsobl23QY
 FSF2CyCW1E0K3nLCUZp4jPdDeurcLL9TgJto8j0zGiOiQ==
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, 3 December 2026 21:23 Matthew Brost wrote:
> A defragmentation move relocates a populated tt into a freshly allocated
> one so that sub-beneficial-order chunks can be upgraded to the device's
> beneficial order. Previously, if allocation could not complete entirely
> at beneficial order, the move failed and all progress was discarded.
>=20
> Instead, once allocation has successfully upgraded part of the object,
> the remainder of the old tt is harvested to complete the new tt. Thread
> the BO's old, still-populated tt into the page allocator via a new
> ttm_operation_ctx::defrag_old_tt. While allocation is still proceeding,
> any existing chunk already at (or above) the beneficial order is reused
> directly instead of being reallocated. If allocation later has to fall
> back below beneficial_order after making partial progress, the remainder
> of the old tt is harvested instead of failing the move. This preserves
> the beneficial-order upgrades already made while leaving the rest of the
> object unchanged, allowing subsequent defragmentation attempts to make
> additional forward progress.
>=20
> Harvesting only borrows the pages; they remain owned by the old tt until
> the move commits. This keeps every unwind path non-destructive: if the
> (re)allocation or the move later fails, the new tt is torn down without
> freeing the borrowed pages and the old tt is restored fully intact.
> Ownership of the shared pages is transferred to the new tt only once the
> move has committed. ttm_tt_defrag_disown_borrowed() implements both
> directions of the transfer by clearing a tt's slots for every page it
> shares with the other tt (same struct page at the same index), so that
> tt's teardown leaves the shared pages alone and each page is freed
> exactly once by its owner:
>=20
> - on the alloc unwind and the failed-move paths, the new tt disowns the
>   borrowed pages, leaving the old tt as the sole owner;
> - on the successful-move paths (synchronous teardown and the pipelined
>   ghost-object teardown), the old tt disowns the now-transferred pages,
>   leaving the new tt as the sole owner.
>=20
> Detecting shared pages by same-index struct page identity needs no extra
> per-tt bookkeeping, since two distinct allocations never alias. This is
> safe with drivers, such as Xe, that build their own per-tt sg table and
> DMA-map it independently: each tt maps and unmaps its own sg, so sharing
> the underlying pages between tts is DMA-clean.
>=20
> This is a no-op unless ctx->defrag_old_tt is set, which only happens on a
> defragmentation move.

I've tried sort of wrapping my head around this, though it seems the
patchset gets incredibly finnicky from here (needlessly so, IMHO).

Conceptually, what it looks like we're trying to do here is take a
ttm_tt, find parts that are backed by suboptimal-order pages and
replace them with optimal-order pages. But the patchset goes about it
backwards, where it starts off with the logic responsible for
allocating an entirely new backing, and tries to modify it so that it
also looks at an existing backing.

Then in later patches we realize "oh wait, actually we don't want to
allocate anything at all!" and we start passing some pages that drivers
(somehow) conjured up beforehand and if we hit any of allocation logic
that used to be implemented here we go out of our way to fail.

I'm all for code reuse where appropriate, but I think it's worth taking
a step back here and thinking about how much of the existing TTM logic
we actually want to reuse (and thus burden with the knowledge of
defragmentation).

I don't have an extremely detailed proposal drafted up, but what I'm
thinking about for the TTM side is that we'll probably want to have
some form of interface that tells TTM "hey please defragment this BO
(or: this backing)" and most of the complexity then stays in TTM.

Something inside that TTM implementation would then still "move" the
buffer in some way, but I think the current idea of treating
defragmentations as special-sauce moves doesn't quite work out.

As for page allocation from pools, I think it would also be better to
invert the abstractions, i.e. make it possible for defragmentation to
call into existing allocation helpers for a specific subset of a ttm_tt
and then implement bespoke defragmentation routines using that helper.

Does that idea make sense/is that feedback actionable enough?

Natalie

>=20
> v4:
>  - Check for backup handle in ttm_pool_harvest_remaining (Niranjana)
> v5:
>  - Harden harvest code around index / order assumptions (Sashiko)
>=20
> Cc: Carlos Santa <carlos.santa@intel.com>
> Cc: Ryan Neph <ryanneph@google.com>
> Cc: Natalie Vock <nat@pixelcluster.dev>
> Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> Cc: Maxime Ripard <mripard@kernel.org>
> Cc: Thomas Zimmermann <tzimmermann@suse.de>
> Cc: David Airlie <airlied@gmail.com>
> Cc: Simona Vetter <simona@ffwll.ch>
> Cc: dri-devel@lists.freedesktop.org
> Cc: linux-kernel@vger.kernel.org
> Cc: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> ---
>  drivers/gpu/drm/ttm/ttm_bo.c      |  20 ++-
>  drivers/gpu/drm/ttm/ttm_bo_util.c |   5 +
>  drivers/gpu/drm/ttm/ttm_pool.c    | 259 ++++++++++++++++++++++++++++--
>  drivers/gpu/drm/ttm/ttm_tt.c      |  67 ++++++++
>  include/drm/ttm/ttm_bo.h          |  12 ++
>  include/drm/ttm/ttm_tt.h          |   2 +
>  6 files changed, 348 insertions(+), 17 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
> index a32b78c80989..67a97a5e0dfb 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo.c
> @@ -171,7 +171,14 @@ static int ttm_bo_handle_move_mem(struct ttm_buffer_=
object *bo,
>  		}
> =20
>  		if (defrag_old_tt || mem->mem_type !=3D TTM_PL_SYSTEM) {
> +			/*
> +			 * Let the page allocator harvest already
> +			 * beneficial-order chunks out of the old tt to back
> +			 * the new one, rather than reallocating them.
> +			 */
> +			ctx->defrag_old_tt =3D defrag_old_tt;
>  			ret =3D ttm_bo_populate(bo, ctx);
> +			ctx->defrag_old_tt =3D NULL;
>  			if (ret) {
>  				/*
>  				 * Discharge the freshly allocated backing and
> @@ -221,6 +228,12 @@ static int ttm_bo_handle_move_mem(struct ttm_buffer_=
object *bo,
>  	}
> =20
>  	if (bo->defrag_old_tt) {
> +		/*
> +		 * Successful defrag move: any pages the new tt borrowed from the
> +		 * old tt are now owned by the new tt. Disown them from the old
> +		 * tt before it is torn down so they are not freed.
> +		 */
> +		ttm_tt_defrag_disown_borrowed(bo->defrag_old_tt, bo->ttm);
>  		ttm_tt_unpopulate(bo->bdev, bo->defrag_old_tt);
>  		ttm_tt_destroy(bo->bdev, bo->defrag_old_tt);
>  		bo->defrag_old_tt =3D NULL;
> @@ -231,7 +244,12 @@ static int ttm_bo_handle_move_mem(struct ttm_buffer_=
object *bo,
> =20
>  out_err:
>  	if (bo->defrag_old_tt) {
> -		/* Failed defrag move: restore the original backing. */
> +		/*
> +		 * Failed defrag move: drop any pages the new tt borrowed from
> +		 * the old tt (still owned by the old tt) before destroying the
> +		 * new tt, then restore the original backing.
> +		 */
> +		ttm_tt_defrag_disown_borrowed(bo->ttm, bo->defrag_old_tt);
>  		ttm_bo_tt_destroy(bo);
>  		bo->ttm =3D bo->defrag_old_tt;
>  		bo->defrag_old_tt =3D NULL;
> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index 21a25048d64d..4799b06fbb1a 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> @@ -660,7 +660,12 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_ob=
ject *bo,
>  		 * tt (the move's source) to the ghost so it is kept populated
>  		 * until @fence signals and then unbound and destroyed, instead
>  		 * of being torn down synchronously. @bo keeps its new tt.
> +		 *
> +		 * Any pages the new tt borrowed from the old tt are now owned by
> +		 * the new tt; disown them from the old tt so the ghost teardown
> +		 * leaves them alone.
>  		 */
> +		ttm_tt_defrag_disown_borrowed(bo->defrag_old_tt, bo->ttm);
>  		ghost_obj->ttm =3D bo->defrag_old_tt;
>  		ghost_obj->defrag_old_tt =3D NULL;
>  		bo->defrag_old_tt =3D NULL;
> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 5c7fec62aa30..facff745cc7d 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -808,6 +808,160 @@ static unsigned int ttm_pool_alloc_find_order(unsig=
ned int highest,
>  	return min_t(unsigned int, highest, __fls(alloc->remaining_pages));
>  }
> =20
> +/*
> + * Defragmentation page harvesting.
> + *
> + * A defrag move relocates a populated tt into a freshly allocated one i=
n order
> + * to upgrade sub-beneficial-order chunks to the device's beneficial ord=
er.
> + * Chunks in the old tt (ctx->defrag_old_tt) that are ALREADY at the ben=
eficial
> + * order do not need to be reallocated: their physical pages can simply =
be
> + * transferred ("harvested") into the new tt at the same offset, avoidin=
g the
> + * alloc/free churn that is significant for large buffers.
> + *
> + * Harvesting only borrows the pages: the new tt simply references the o=
ld tt's
> + * pages, which remain owned by the old tt. This keeps the unwind paths =
simple -
> + * if the (re)allocation or the move later fails, the new tt is torn dow=
n without
> + * freeing the borrowed pages and the old tt is restored fully intact. O=
wnership
> + * of the shared pages is transferred to the new tt only once the move h=
as
> + * committed, via ttm_tt_defrag_disown_borrowed() (see ttm_tt.c).
> + */
> +
> +/*
> + * Return the allocation order of the old tt chunk whose head sits at @o=
ff, or 0
> + * if the slot is empty / backed up. @cursor monotonically tracks the ol=
d chunk
> + * boundary and must be advanced past every offset that has already been
> + * queried; a page order may only be read from a chunk head page, hence =
the lazy
> + * walk.
> + *
> + * Old tt chunks are self-aligned (see __ttm_pool_alloc()) and defrag on=
ly ever
> + * advances @off by whole old chunks or by fresh chunks at least as larg=
e as the
> + * old chunks they replace, so @off is always an old chunk boundary. Sho=
uld that
> + * invariant ever break, borrowing from @off would split an old chunk (t=
reating
> + * its tail pages as order-0 chunks) and corrupt page ownership between =
the old
> + * and new tt, so fail the move instead.
> + *
> + * Returns: the old chunk order, or -EINVAL if @off is not an old chunk =
head.
> + */
> +static int ttm_pool_defrag_old_order(struct ttm_pool *pool,
> +				     struct ttm_tt *old_tt,
> +				     pgoff_t off, pgoff_t *cursor)
> +{
> +	struct page *p;
> +
> +	while (*cursor < off) {
> +		p =3D old_tt->pages[*cursor];
> +		*cursor +=3D (!p || ttm_backup_page_ptr_is_handle(p)) ? 1 :
> +			   1UL << ttm_pool_page_order(pool, p);
> +	}
> +
> +	if (WARN_ON_ONCE(*cursor !=3D off))
> +		return -EINVAL;
> +
> +	p =3D old_tt->pages[off];
> +	if (!p || ttm_backup_page_ptr_is_handle(p))
> +		return 0;
> +
> +	return ttm_pool_page_order(pool, p);
> +}
> +
> +/*
> + * Borrow an already beneficial-order chunk from the old tt into @alloc.=
 The
> + * pages stay owned by the old tt until the move commits.
> + */
> +static int ttm_pool_harvest_page(struct ttm_tt *old_tt, unsigned int ord=
er,
> +				 pgoff_t off, struct ttm_pool_alloc_state *alloc)
> +{
> +	pgoff_t nr =3D 1UL << order;
> +	int r;
> +
> +	/*
> +	 * A harvested chunk keeps the (same) bo's caching, so the deferred
> +	 * caching range is consistent here; flush it before committing, exactly
> +	 * like the caching-consistent path in ttm_pool_page_allocated().
> +	 */
> +	r =3D ttm_pool_apply_caching(alloc);
> +	if (r)
> +		return r;
> +
> +	/*
> +	 * The borrowed chunk's page pointers (consecutive struct pages of one
> +	 * compound allocation) and dma addresses already sit contiguously in
> +	 * the old tt at @off. Copy the whole run with memcpy() instead of the
> +	 * per-page increment loop in ttm_pool_allocated_page_commit(): for a
> +	 * large defrag the borrowed pages dominate the new tt, so this turns
> +	 * the populate fill from O(num_pages) individual stores into a handful
> +	 * of bulk copies.
> +	 */
> +	memcpy(alloc->pages, &old_tt->pages[off], nr * sizeof(*alloc->pages));
> +	alloc->pages +=3D nr;
> +	alloc->remaining_pages -=3D nr;
> +
> +	if (alloc->dma_addr) {
> +		memcpy(alloc->dma_addr, &old_tt->dma_address[off],
> +		       nr * sizeof(*alloc->dma_addr));
> +		alloc->dma_addr +=3D nr;
> +	}
> +
> +	alloc->caching_divide =3D alloc->pages;
> +
> +	return 0;
> +}
> +
> +static int ttm_pool_harvest_remaining(struct ttm_pool *pool,
> +				      struct ttm_tt *old_tt, pgoff_t off,
> +				      pgoff_t *cursor,
> +				      struct ttm_pool_alloc_state *alloc)
> +{
> +	/*
> +	 * @off is always an old-tt chunk head here, never a tail page. This
> +	 * holds because:
> +	 *  - Old chunks are self-aligned: the order walk in __ttm_pool_alloc()
> +	 *    is non-increasing and starts at an order the current offset is
> +	 *    aligned to, so an order-k chunk sits at a 2^k-aligned offset.
> +	 *  - Fresh defrag allocations are only made where the old chunk is
> +	 *    below the beneficial order, at an order >=3D the beneficial order
> +	 *    and aligned to it, so they cover whole old chunks and never stop
> +	 *    in the middle of one; old chunks at or above the beneficial order
> +	 *    are always harvested whole by ttm_pool_iter_reuse_old().
> +	 * ttm_pool_defrag_old_order() verifies this against @cursor and fails
> +	 * the move rather than ever borrowing a tail page.
> +	 */
> +	while (alloc->remaining_pages) {
> +		int order =3D ttm_pool_defrag_old_order(pool, old_tt, off,
> +						      cursor);
> +		pgoff_t nr;
> +		int r;
> +
> +		if (order < 0)
> +			return order;
> +		nr =3D 1UL << order;
> +
> +		r =3D ttm_pool_harvest_page(old_tt, order, off, alloc);
> +		if (r)
> +			return r;
> +
> +		off +=3D nr;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * enum ttm_pool_iter_action - Outcome of a per-order allocation phase
> + * @TTM_POOL_ITER_FILL: A page (@it->p) was acquired; proceed to fill it=
 in.
> + * @TTM_POOL_ITER_RETRY: Loop state was adjusted (e.g. order lowered or =
a chunk
> + *	harvested); re-enter the loop body for the next order.
> + * @TTM_POOL_ITER_STOP: The allocation is complete; stop the loop.
> + *
> + * Phase helpers return one of these (>=3D 0) on success, or a negative =
errno on
> + * failure (the caller then unwinds via error_free_all).
> + */
> +enum ttm_pool_iter_action {
> +	TTM_POOL_ITER_FILL,
> +	TTM_POOL_ITER_RETRY,
> +	TTM_POOL_ITER_STOP,
> +};
> +
>  /*
>   * struct ttm_pool_alloc_iter - Working state for the __ttm_pool_alloc()=
 loop
>   *
> @@ -821,6 +975,7 @@ struct ttm_pool_alloc_iter {
>  	struct ttm_tt *tt;
>  	const struct ttm_operation_ctx *ctx;
>  	struct ttm_pool_alloc_state *alloc;
> +	struct ttm_tt *defrag_old_tt;
>  	unsigned int beneficial_order;
>  	gfp_t gfp_flags;
> =20
> @@ -829,9 +984,52 @@ struct ttm_pool_alloc_iter {
>  	enum ttm_caching page_caching;
>  	bool allow_pools;
>  	bool fail_beneficial;
> +	unsigned int alloc_count;
> +	pgoff_t old_cursor;
>  	struct page *p;
>  };
> =20
> +/*
> + * Defrag move: reuse an already beneficial-order chunk from the old tt =
at this
> + * offset rather than reallocating it. Harvest whatever order the old ch=
unk has
> + * (>=3D beneficial order), which may exceed the order the new tt would =
otherwise
> + * pick. An order below beneficial_order is only reused for the unaligne=
d tail
> + * (where there is no benefit to reallocating). Only borrows the pages; =
the alloc
> + * unwind path can drop them again.
> + *
> + * Returns TTM_POOL_ITER_RETRY when a chunk was harvested, TTM_POOL_ITER=
_FILL to
> + * fall back to a fresh allocation, or a negative errno.
> + */
> +static int ttm_pool_iter_reuse_old(struct ttm_pool_alloc_iter *it)
> +{
> +	int harvest_order;
> +	pgoff_t off;
> +	int r;
> +
> +	if (!it->defrag_old_tt || !it->beneficial_order)
> +		return TTM_POOL_ITER_FILL;
> +
> +	off =3D it->tt->num_pages - it->alloc->remaining_pages;
> +	harvest_order =3D ttm_pool_defrag_old_order(it->pool, it->defrag_old_tt,
> +						  off, &it->old_cursor);
> +	if (harvest_order < 0)
> +		return harvest_order;
> +
> +	if (harvest_order < it->beneficial_order &&
> +	    it->order >=3D it->beneficial_order)
> +		return TTM_POOL_ITER_FILL;
> +
> +	it->order =3D harvest_order;
> +	r =3D ttm_pool_harvest_page(it->defrag_old_tt, it->order, off, it->allo=
c);
> +	if (r)
> +		return r;
> +
> +	it->page_caching =3D it->tt->caching;
> +	it->allow_pools =3D true;
> +
> +	return TTM_POOL_ITER_RETRY;
> +}
> +
>  /*
>   * Acquire a single page for the current order, leaving it in @it->p (NU=
LL on
>   * failure). Tries a same-order pool page, then a fresh system allocatio=
n. Fault
> @@ -874,9 +1072,10 @@ static void ttm_pool_iter_acquire_page(struct ttm_p=
ool_alloc_iter *it)
>  /*
>   * The current order could not be satisfied. Lower it and retry, recordi=
ng a
>   * sub-optimal backing (so the driver can later re-defrag) when we drop =
below
> - * the beneficial order.
> + * the beneficial order. For a defrag move that has already made partial
> + * progress, harvest the remaining old pages and stop instead.
>   *
> - * Returns 0 to retry the (lowered) order, or a negative errno.
> + * Returns TTM_POOL_ITER_RETRY, TTM_POOL_ITER_STOP, or a negative errno.
>   */
>  static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
>  {
> @@ -886,21 +1085,30 @@ static int ttm_pool_iter_lower_order(struct ttm_po=
ol_alloc_iter *it)
>  	if (!it->order)
>  		return -ENOMEM;
> =20
> -	/*
> -	 * Failing to allocate at the device's beneficial order means we are
> -	 * about to back this object with a sub-optimal (smaller order) set of
> -	 * pages. Record it so the driver can later try to defragment the object
> -	 * back to beneficial order.
> -	 */
>  	if (it->fail_beneficial || at_beneficial) {
>  		it->tt->page_flags |=3D TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> =20
> -		/*
> -		 * If we are defragmenting, we only want beneficial_order, so
> -		 * any failure is treated as -ENOMEM.
> -		 */
> -		if (it->ctx->defrag)
> +		if (it->alloc_count && it->defrag_old_tt) {
> +			pgoff_t off =3D it->tt->num_pages -
> +				      it->alloc->remaining_pages;
> +			int r;
> +
> +			r =3D ttm_pool_harvest_remaining(it->pool,
> +						       it->defrag_old_tt, off,
> +						       &it->old_cursor,
> +						       it->alloc);
> +			if (r)
> +				return r;
> +
> +			return TTM_POOL_ITER_STOP;
> +		} else if (it->defrag_old_tt) {
> +			/*
> +			 * If we are defragmenting, we only want
> +			 * beneficial_order, so any failure is treated as
> +			 * -ENOMEM.
> +			 */
>  			return -ENOMEM;
> +		}
>  	}
> =20
>  	if (it->fail_beneficial)
> @@ -910,7 +1118,7 @@ static int ttm_pool_iter_lower_order(struct ttm_pool=
_alloc_iter *it)
>  	it->page_caching =3D it->tt->caching;
>  	it->allow_pools =3D true;
> =20
> -	return 0;
> +	return TTM_POOL_ITER_RETRY;
>  }
> =20
>  static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> @@ -923,6 +1131,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, s=
truct ttm_tt *tt,
>  		.tt =3D tt,
>  		.ctx =3D ctx,
>  		.alloc =3D alloc,
> +		.defrag_old_tt =3D restore ? NULL : ctx->defrag_old_tt,
>  		.beneficial_order =3D ttm_pool_beneficial_order(pool),
>  		.page_caching =3D tt->caching,
>  		.allow_pools =3D true,
> @@ -955,6 +1164,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, s=
truct ttm_tt *tt,
>  	 * starts at an order @off is aligned to. @off is only non-zero when
>  	 * resuming an interrupted restore, which would otherwise restart at
>  	 * MAX_PAGE_ORDER and could place a large chunk at an unaligned offset.
> +	 * Defrag relies on this to borrow whole old chunks.
>  	 */
>  	if (off)
>  		start_order =3D min_t(unsigned int, start_order, __ffs(off));
> @@ -962,13 +1172,22 @@ static int __ttm_pool_alloc(struct ttm_pool *pool,=
 struct ttm_tt *tt,
>  	for (it.order =3D ttm_pool_alloc_find_order(start_order, alloc);
>  	     alloc->remaining_pages;
>  	     it.order =3D ttm_pool_alloc_find_order(it.order, alloc)) {
> +		/* Reuse an already beneficial-order chunk from the old tt. */
> +		r =3D ttm_pool_iter_reuse_old(&it);
> +		if (r < 0)
> +			goto error_free_all;
> +		if (r =3D=3D TTM_POOL_ITER_RETRY)
> +			continue;
> +
>  		/* Acquire a page (pool / system) for this order. */
>  		ttm_pool_iter_acquire_page(&it);
>  		if (!it.p) {
>  			r =3D ttm_pool_iter_lower_order(&it);
> -			if (r)
> +			if (r < 0)
>  				goto error_free_all;
> -			continue;
> +			if (r =3D=3D TTM_POOL_ITER_RETRY)
> +				continue;
> +			break;	/* TTM_POOL_ITER_STOP */
>  		}
> =20
>  		r =3D ttm_pool_page_allocated(pool, it.order, it.p,
> @@ -982,6 +1201,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, s=
truct ttm_tt *tt,
>  			if (r)
>  				goto error_free_all;
>  		}
> +
> +		it.alloc_count++;
>  	}
> =20
>  	r =3D ttm_pool_apply_caching(alloc);
> @@ -1000,6 +1221,12 @@ static int __ttm_pool_alloc(struct ttm_pool *pool,=
 struct ttm_tt *tt,
>  	if (tt->restore)
>  		return r;
> =20
> +	/*
> +	 * Drop any pages borrowed from the old tt during a defrag move: they a=
re
> +	 * still owned by the old tt and must not be freed here.
> +	 */
> +	ttm_tt_defrag_disown_borrowed(tt, it.defrag_old_tt);
> +
>  	caching_divide =3D alloc->caching_divide - tt->pages;
>  	ttm_pool_free_range(pool, tt, tt->caching, 0, caching_divide);
>  	ttm_pool_free_range(pool, tt, ttm_cached, caching_divide,
> diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> index b645a1818184..2388ff794a59 100644
> --- a/drivers/gpu/drm/ttm/ttm_tt.c
> +++ b/drivers/gpu/drm/ttm/ttm_tt.c
> @@ -450,6 +450,73 @@ void ttm_tt_unpopulate(struct ttm_device *bdev, stru=
ct ttm_tt *ttm)
>  }
>  EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_unpopulate);
> =20
> +/**
> + * ttm_tt_defrag_disown_borrowed() - Drop borrowed defrag pages from a tt
> + * @tt: The tt to drop the borrowed page references from.
> + * @src: The tt the pages may have been harvested from, or NULL.
> + *
> + * During a defragmentation move the freshly (re)allocated tt may harvest
> + * already beneficial-order chunks from the BO's old tt, sharing the und=
erlying
> + * pages instead of reallocating them. Until the move commits these page=
s stay
> + * owned by the old tt. Clearing a tt's slots for every page it shares w=
ith
> + * @src (the same struct page at the same index) makes that tt's teardow=
n leave
> + * the shared pages alone, so they are freed exactly once by their owner.
> + *
> + * This is used both to unwind a failed defrag move (disown the borrowed=
 pages
> + * from the new tt, leaving the old tt intact) and to commit a successfu=
l one
> + * (disown the now-transferred pages from the old tt, leaving them owned=
 by the
> + * new tt).
> + */
> +void ttm_tt_defrag_disown_borrowed(struct ttm_tt *tt, const struct ttm_t=
t *src)
> +{
> +	pgoff_t i =3D 0, run_start =3D 0;
> +	bool in_run =3D false;
> +
> +	if (!tt || !src)
> +		return;
> +
> +	/*
> +	 * Borrowing happens at chunk granularity: a borrowed chunk shares the
> +	 * same struct page on both tts across its whole allocation order, while
> +	 * a non-borrowed chunk differs across its whole order. Stride by @src's
> +	 * chunk order instead of walking every page, coalescing the borrowed
> +	 * (matching) chunks into runs and clearing each run with a single
> +	 * memset rather than a per-page store. @src is a fully populated,
> +	 * non-dma_alloc tt (the defrag path), so its page order is recorded in
> +	 * page->private and read via ttm_pool_page_order_nodma().
> +	 */
> +	while (i < tt->num_pages) {
> +		struct page *sp =3D src->pages[i];
> +		unsigned int order =3D sp ? ttm_pool_page_order_nodma(sp) : 0;
> +		pgoff_t nr =3D 1UL << order;
> +
> +		if (sp && tt->pages[i] =3D=3D sp) {
> +			if (!in_run) {
> +				run_start =3D i;
> +				in_run =3D true;
> +			}
> +		} else if (in_run) {
> +			memset(&tt->pages[run_start], 0,
> +			       (i - run_start) * sizeof(*tt->pages));
> +			if (tt->dma_address)
> +				memset(&tt->dma_address[run_start], 0,
> +				       (i - run_start) *
> +				       sizeof(*tt->dma_address));
> +			in_run =3D false;
> +		}
> +
> +		i +=3D nr;
> +	}
> +
> +	if (in_run) {
> +		memset(&tt->pages[run_start], 0,
> +		       (i - run_start) * sizeof(*tt->pages));
> +		if (tt->dma_address)
> +			memset(&tt->dma_address[run_start], 0,
> +			       (i - run_start) * sizeof(*tt->dma_address));
> +	}
> +}
> +
>  #ifdef CONFIG_DEBUG_FS
> =20
>  /* Test the shrinker functions and dump the result */
> diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
> index c5205b8e8f10..22d12fea6f3c 100644
> --- a/include/drm/ttm/ttm_bo.h
> +++ b/include/drm/ttm/ttm_bo.h
> @@ -211,6 +211,18 @@ struct ttm_operation_ctx {
>  	 * order.
>  	 */
>  	bool defrag;
> +	/**
> +	 * @defrag_old_tt: During a defragmentation move, the bo's existing
> +	 * (populated) tt that is being relocated. The page allocator may
> +	 * harvest already beneficial-order chunks from this tt to back the new
> +	 * tt instead of reallocating them, avoiding alloc/free churn for large
> +	 * buffers. Harvested pages are only borrowed: they stay owned by
> +	 * @defrag_old_tt until the move commits, at which point
> +	 * ttm_tt_defrag_disown_borrowed() clears the old tt's slots for the
> +	 * transferred pages so they are not freed when the old tt is torn down.
> +	 * NULL for non-defrag operations.
> +	 */
> +	struct ttm_tt *defrag_old_tt;
>  	/**
>  	 * @resv: Reservation object to be used together with
>  	 * @allow_res_evict.
> diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
> index ce7533677d77..55c35bcf134d 100644
> --- a/include/drm/ttm/ttm_tt.h
> +++ b/include/drm/ttm/ttm_tt.h
> @@ -284,6 +284,8 @@ int ttm_tt_populate(struct ttm_device *bdev, struct t=
tm_tt *ttm,
>   */
>  void ttm_tt_unpopulate(struct ttm_device *bdev, struct ttm_tt *ttm);
> =20
> +void ttm_tt_defrag_disown_borrowed(struct ttm_tt *tt, const struct ttm_t=
t *src);
> +
>  /**
>   * ttm_tt_mark_for_clear - Mark pages for clearing on populate.
>   *
>=20




