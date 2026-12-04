Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA68606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pixelcluster.dev header.i=@pixelcluster.dev header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=AAEe8/cv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D4E4112FAF;
	Fri,  4 Dec 2026 14:04:45 +0000 (UTC)
Received: from smtpout10.mo540.mail-out.ovh.net
 (smtpout10.mo540.mail-out.ovh.net [51.210.91.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB0F6112FB1
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 14:04:38 +0000 (UTC)
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net [79.137.60.223])
 by mo540.mail-out.ovh.net (Postfix) with ESMTPS id 4jgtXh6P1Wz455L;
 Fri,  4 Dec 2026 14:04:36 +0000 (UTC)
Received: from director3.derp.mail-out.ovh.net
 (director3.derp.mail-out.ovh.net. [127.0.0.1])
 by director3.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <arunpravin.paneerselvam@amd.com>; Fri,  4 Dec 2026 14:04:36 +0000 (UTC)
Received: from mta11.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.58.197])
 by director3.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jgtXh5hSjz1xvf; Fri,  4 Dec 2026 14:04:36 +0000 (UTC)
Received: from pixelcluster.dev (unknown [10.1.6.15])
 (Authenticated sender: nat@pixelcluster.dev)
 by mta11.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id 0E3A59A177B;
 Fri,  4 Dec 2026 14:04:36 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-111S005baf23f02-4b7a-429d-b6d8-28a11bdaa437,
 C72A8C269379148255D259EF506AD3C5C1B61040) smtp.auth=nat@pixelcluster.dev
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
 Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?= <thomas.hellstrom@linux.intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: Re: [PATCH v6 05/35] drm/ttm: Support defragmentation moves
Date: Fri, 04 Dec 2026 15:04:35 +0100
Message-ID: <oSBtwxXhSwSj3ZfM2wEHwQ@pixelcluster.dev>
In-Reply-To: <20261203202352.4153159-6-matthew.brost@intel.com>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-6-matthew.brost@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
x-ovh-tracer-id: 14444169905836220732
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGEZxfeJ9QYFxuyXbn2v+2EUYb46Hrf0zyTNfp/13eTZpGYkB9KTmgb9OGOOFQh5QZfla3Y8BYdrsCBCXoGiGpu2xXSCmFxcm01Tt9t8lb/fwrYbsxIzQP+lMXSfEzXoj5vz5Wcfj9otonTl6eeUdevTPuy8dzSwWLoyx/ofzxuawV7le1UsBGDzAJ1qoIo0E2FnCsw735PHP5n+8ZygDufvdvNXUiFSdOpBi2NVzaiskjk1/SsqlNpiFQRAU86LQmZ/bq5M6dpYSPmz3hk+A9/HHQiIKLwVGS2eq7b2HntDURwMnKwtWBrhPQ+VoxhX/muuyS1JpB0jqogBv1H2f8YtRL6IOoP46Z1qM7TZu58qOrwXMS21Sx1a/CSVi5VxetuS5DV59MaHlybxhMM4Fpa/Jry5dwPqShed17BMvx6AUlsGwwfHBL/9tYa9z9QDbKb1clBSC3NEx/gOUPMq6ihT3fvEcwQSSOc8rlnvpbH/elkwuNZfXBzQ6xVJCHihXNhdnGUxzu7bfkG3TkWAvGkvMZ1z1HuZiWV4kze97EduW5+0dF2o93b4DjBvtIwgvR+4x0w2F4LEhTBwpnFFGfF43BKuwTHtb0PpPG+TRO/Sxwu0BgPxsNdf5vauLP1t/mL7n57MeHN3qecCQUR8L6GiJl4XfEdukID6O5R5vYV4g
DKIM-Signature: a=rsa-sha256; bh=klPBJNfGeOSvXkoYxsMXwe75xYmvLb3KX+HYk6b054E=; 
 c=relaxed/relaxed; d=pixelcluster.dev; h=From;
 s=ovhmo-selector-1; t=1796393077; v=1;
 b=AAEe8/cvK2wgwsKRgr7DLm+uqHWp4G/tGSi9V284Rv3UKMfkND2Pm1Ly2o+QpFpgjltaz/ua
 6BhuXdwhRQ8O2eCDp0ravtSiQK5nmlPqgIu0FEdmfBLEpkhMnEkFvFHbew4JFDmQLrjHxZ2X/y3
 dqR+60unRUUoG7d+amG1rfVWWe5GocsAKj2BmrztuIXx2F4L+PVb1UfeeQ2LszWZs2lNB+orbks
 vXDzw7ThKeVpn3UXqYgAi1CW0IAYu9VOfdEz5EC2lIRG3k51wGiZvWJ+ZxwdWnPAFbt7vwM2Tqc
 m4vE9HkxnMgBtHoN/3ZklU61uA4Hbll0cHXZKOO8fX9Vg==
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
> Add infrastructure to let a driver re-back an already-resident BO with
> fresh pages (e.g. at a more beneficial order) by reusing the normal move
> machinery.
>=20
> Add ctx->defrag, which makes ttm_bo_validate() skip the "current
> resource already compatible" short-circuit so a move is forced even when
> placement is unchanged. In ttm_bo_handle_move_mem(), when defragging a
> populated BO, stash the old tt, create and populate a fresh one
> (allocating new backing), and hand the old tt to the driver move
> callback via bo->defrag_old_tt for copying. On success the old tt is
> unpopulated and freed; if populate or the move fails, the freshly
> allocated backing is discharged and the BO is restored to its original
> tt and placement.
>=20
> The old tt is handed off through bo->defrag_old_tt (reservation-lock
> protected) rather than the operation context. The pointer describes BO
> state for the duration of the move, so keeping it on the buffer object
> is better layering and lets ttm_bo_move_accel_cleanup() pick it up.
>=20
> Because a defrag move commonly fails (beneficial-order pages are often
> unavailable) and then leaves the BO untouched on its original backing,
> defer ttm_bo_unmap_virtual() for the defrag case until the new backing
> has been populated and the move is about to commit. Ordinary moves still
> unmap up front. This avoids needlessly zapping and refaulting every
> userspace mapping on the common failure path where nothing moved.
>=20
> Teach ttm_bo_move_accel_cleanup()'s ghost path about defrag: instead of
> tearing the move's source tt down synchronously, hand bo->defrag_old_tt
> to the ghost object so it is kept populated until the copy fence signals
> and then unbound and destroyed asynchronously, while the BO keeps its
> new tt. This lets a driver pipeline defrag teardown behind the GPU copy
> rather than blocking on it.
>=20
> This is driver-opt-in and a no-op unless ctx->defrag is set.
>=20
> v4:
>  - Single unmap (Niranjana)
>  - Warn on defrag_old_tt in TTM memcpy (Niranjana)
>  - comment around -ENOMEM in ttm_pool_iter_lower_order (Niranjana)
>  - warn on defrag in ttm_bo_bounce_temp_buffer (Niranjana)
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
> Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.c=
om>
> ---
>  drivers/gpu/drm/ttm/ttm_bo.c      | 90 ++++++++++++++++++++++++++++---
>  drivers/gpu/drm/ttm/ttm_bo_util.c | 18 +++++--
>  drivers/gpu/drm/ttm/ttm_pool.c    | 10 +++-
>  include/drm/ttm/ttm_bo.h          | 17 ++++++
>  4 files changed, 123 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
> index 53c68e29ebc2..a32b78c80989 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo.c
> @@ -125,49 +125,119 @@ static int ttm_bo_handle_move_mem(struct ttm_buffe=
r_object *bo,
>  {
>  	struct ttm_device *bdev =3D bo->bdev;
>  	bool old_use_tt, new_use_tt;
> +	bool defrag;
>  	int ret;
> =20
>  	old_use_tt =3D !bo->resource || ttm_manager_type(bdev, bo->resource->me=
m_type)->use_tt;
>  	new_use_tt =3D ttm_manager_type(bdev, mem->mem_type)->use_tt;
> =20
> -	ttm_bo_unmap_virtual(bo);
> +	/*
> +	 * Only the BO that is the actual defrag target (moved in place via
> +	 * ttm_bo_validate(), evict =3D=3D false) is being defragmented. The sa=
me
> +	 * ctx->defrag is threaded into evictions triggered while allocating
> +	 * that target's new backing (ttm_bo_evict_alloc()), so guard against
> +	 * an unrelated victim BO (evict =3D=3D true) being misclassified as a
> +	 * defrag move and needlessly reallocating its backing.
> +	 */
> +	defrag =3D ctx->defrag && !evict && new_use_tt && bo->ttm &&
> +		 ttm_tt_is_populated(bo->ttm);

If ctx->defrag && !evict, any other part of this condition failing is
invalid and means a driver bug, doesn't it?

	defrag =3D ctx->defrag && !evict;

	if (defrag && WARN_ON(!new_use_tt || !bo->ttm || !ttm_tt_is_populated(bo->=
ttm))
		return -EINVAL;

(or WARN_ON_ONCE, see below)

> =20
>  	/*
>  	 * Create and bind a ttm if required.
>  	 */
> =20
>  	if (new_use_tt) {
> +		struct ttm_tt *defrag_old_tt =3D NULL;
> +
> +		/*
> +		 * For a defrag move, stash the current populated tt and force a
> +		 * fresh one to be created and populated (at beneficial order).
> +		 * The old tt is handed to the driver move callback to copy the
> +		 * contents from, and freed once the move completes.
> +		 */
> +		if (defrag) {
> +			defrag_old_tt =3D bo->ttm;
> +			bo->ttm =3D NULL;
> +		}
> +
>  		/* Zero init the new TTM structure if the old location should
>  		 * have used one as well.
>  		 */
> -		ret =3D ttm_tt_create(bo, old_use_tt);
> -		if (ret)
> +		ret =3D ttm_tt_create(bo, old_use_tt && !defrag_old_tt);
> +		if (ret) {
> +			if (defrag_old_tt)
> +				bo->ttm =3D defrag_old_tt;
>  			goto out_err;
> +		}
> =20
> -		if (mem->mem_type !=3D TTM_PL_SYSTEM) {
> +		if (defrag_old_tt || mem->mem_type !=3D TTM_PL_SYSTEM) {
>  			ret =3D ttm_bo_populate(bo, ctx);
> -			if (ret)
> +			if (ret) {
> +				/*
> +				 * Discharge the freshly allocated backing and
> +				 * leave the BO on its original tt/placement.
> +				 */
> +				if (defrag_old_tt) {
> +					ttm_tt_destroy(bo->bdev, bo->ttm);
> +					bo->ttm =3D defrag_old_tt;
> +				}
>  				goto out_err;
> +			}
>  		}
> +
> +		bo->defrag_old_tt =3D defrag_old_tt;
>  	}
> =20
>  	ret =3D dma_resv_reserve_fences(bo->base.resv, 1);
>  	if (ret)
>  		goto out_err;
> =20
> +	/*
> +	 * Only tear down mappings after populate succeeds, as population can
> +	 * commonly fail during defragmentation moves.
> +	 */
> +	ttm_bo_unmap_virtual(bo);
> +
>  	ret =3D bdev->funcs->move(bo, evict, ctx, mem, hop);
>  	if (ret) {
> -		if (ret =3D=3D -EMULTIHOP)
> +		if (ret =3D=3D -EMULTIHOP) {
> +			/*
> +			 * A defrag move targets the BO's current placement and
> +			 * must complete in a single hop. A driver requesting a
> +			 * bounce here is unsupported: restore the original
> +			 * backing and fail the defrag rather than retrying the
> +			 * multihop with ctx->defrag still set, which would
> +			 * misclassify the bounce as another defrag move and
> +			 * overwrite/leak bo->defrag_old_tt.
> +			 */
> +			if (unlikely(defrag)) {
> +				WARN_ON_ONCE(1);

Here you use WARN_ON_ONCE (which, btw, could probably be folded into the if=
 like so:)

		if (WARN_ON_ONCE(defrag))

which should imply unlikely()

> +				ret =3D -EINVAL;
> +				goto out_err;
> +			}
>  			return ret;
> +		}
>  		goto out_err;
>  	}
> =20
> +	if (bo->defrag_old_tt) {
> +		ttm_tt_unpopulate(bo->bdev, bo->defrag_old_tt);
> +		ttm_tt_destroy(bo->bdev, bo->defrag_old_tt);
> +		bo->defrag_old_tt =3D NULL;
> +	}
> +
>  	ctx->bytes_moved +=3D bo->base.size;
>  	return 0;
> =20
>  out_err:
> -	if (!old_use_tt)
> +	if (bo->defrag_old_tt) {
> +		/* Failed defrag move: restore the original backing. */
>  		ttm_bo_tt_destroy(bo);
> +		bo->ttm =3D bo->defrag_old_tt;
> +		bo->defrag_old_tt =3D NULL;
> +	} else if (!old_use_tt) {
> +		ttm_bo_tt_destroy(bo);
> +	}
> =20
>  	return ret;
>  }
> @@ -339,6 +409,10 @@ static int ttm_bo_bounce_temp_buffer(struct ttm_buff=
er_object *bo,
>  	struct ttm_resource *hop_mem;
>  	int ret;
> =20
> +	/* We shouldn't be bouncing temp buffers during a defrag */
> +	if (WARN_ON(ctx->defrag))
> +		return -EINVAL;

but here you use WARN_ON without ONCE. Any reason for that mismatch?
I get not wanting to spam the journal on every move if something in the
driver is busted, but then we should be consistent.

> +
>  	hop_placement.num_placement =3D 1;
>  	hop_placement.placement =3D hop;
> =20
> @@ -1090,7 +1164,7 @@ int ttm_bo_validate(struct ttm_buffer_object *bo,
>  	force_space =3D false;
>  	do {
>  		/* Check whether we need to move buffer. */
> -		if (bo->resource &&
> +		if (bo->resource && !ctx->defrag &&
>  		    ttm_resource_compatible(bo->resource, placement,
>  					    force_space))
>  			return 0;
> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index 8c5de3a0506f..21a25048d64d 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> @@ -161,7 +161,7 @@ int ttm_bo_move_memcpy(struct ttm_buffer_object *bo,
>  	bool clear;
>  	int ret =3D 0;
> =20
> -	if (WARN_ON(!src_mem))
> +	if (WARN_ON(!src_mem) || WARN_ON(bo->defrag_old_tt))
>  		return -EINVAL;
> =20
>  	src_man =3D ttm_manager_type(bdev, src_mem->mem_type);
> @@ -653,10 +653,22 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_o=
bject *bo,
>  	 * bo to be unbound and destroyed.
>  	 */
> =20
> -	if (dst_use_tt)
> +	if (bo->defrag_old_tt) {
> +		/*
> +		 * Defrag move: @bo already points at the freshly allocated,
> +		 * beneficial-order tt that the move copied into. Hand the old
> +		 * tt (the move's source) to the ghost so it is kept populated
> +		 * until @fence signals and then unbound and destroyed, instead
> +		 * of being torn down synchronously. @bo keeps its new tt.
> +		 */
> +		ghost_obj->ttm =3D bo->defrag_old_tt;
> +		ghost_obj->defrag_old_tt =3D NULL;

ghost_obj->defrag_old_tt needs to be in ttm_bo_transfer.
(I really need to get around to the per-member-copy TODO there, I don't
like this footgun at all)

> +		bo->defrag_old_tt =3D NULL;
> +	} else if (dst_use_tt) {
>  		ghost_obj->ttm =3D NULL;
> -	else
> +	} else {
>  		bo->ttm =3D NULL;
> +	}
> =20
>  	dma_resv_unlock(&ghost_obj->base._resv);
>  	ttm_bo_put(ghost_obj);
> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index a053d78191f6..182e84efcd92 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -875,9 +875,17 @@ static int ttm_pool_iter_lower_order(struct ttm_pool=
_alloc_iter *it)
>  	 * pages. Record it so the driver can later try to defragment the object
>  	 * back to beneficial order.
>  	 */
> -	if (it->beneficial_order && it->order =3D=3D it->beneficial_order)
> +	if (it->beneficial_order && it->order =3D=3D it->beneficial_order) {
>  		it->tt->page_flags |=3D TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> =20
> +		/*
> +		 * If we are defragmenting, we only want beneficial_order, so
> +		 * any failure is treated as -ENOMEM.
> +		 */
> +		if (it->ctx->defrag)
> +			return -ENOMEM;
> +	}
> +
>  	it->order--;
>  	it->page_caching =3D it->tt->caching;
>  	it->allow_pools =3D true;
> diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
> index cd3d3980dbce..c5205b8e8f10 100644
> --- a/include/drm/ttm/ttm_bo.h
> +++ b/include/drm/ttm/ttm_bo.h
> @@ -135,6 +135,16 @@ struct ttm_buffer_object {
>  	 * reservation lock.
>  	 */
>  	struct sg_table *sg;
> +
> +	/**
> +	 * @defrag_old_tt: Used internally during a defrag move to hand the BO's
> +	 * previous, populated struct ttm_tt to the driver's move callback so
> +	 * that it can copy the contents into the freshly allocated
> +	 * beneficial-order backing. Set by TTM, consumed by the driver; the old
> +	 * tt is freed (or restored on failure) by TTM once the move completes.
> +	 * Protected by the reservation lock.
> +	 */
> +	struct ttm_tt *defrag_old_tt;

=46WIW, I don't exactly love stashing temporary state in BO members like
this.

We already have the "evict" being passed around in a similar way as
defrag_old_tt needs to be passed around, i.e. given to the move_notify
callback and then passed to accel_cleanup.

Maybe we could refactor the move_notify callback to take a some kind of
"notify data" struct that contains these kinds of parameters and then
add defrag_old_tt there?

Natalie

>  };
> =20
>  #define TTM_BO_MAP_IOMEM_MASK 0x80
> @@ -194,6 +204,13 @@ struct ttm_operation_ctx {
>  	 * reclaim/compaction before falling back to a smaller order anyway.
>  	 */
>  	bool beneficial_reclaim_backoff;
> +	/**
> +	 * @defrag: Defragmentation pass. Attempt a move even when the bo's
> +	 * current resource is already compatible with the requested placement,
> +	 * so that the backing store can be reallocated at the pool's beneficial
> +	 * order.
> +	 */
> +	bool defrag;
>  	/**
>  	 * @resv: Reservation object to be used together with
>  	 * @allow_res_evict.
>=20




