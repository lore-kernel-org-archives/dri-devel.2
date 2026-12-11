Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1498606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRideut2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4FBD113180;
	Fri, 11 Dec 2026 02:21:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9CE3113180;
 Fri, 11 Dec 2026 02:21:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2CE8C60A79;
 Fri, 11 Dec 2026 02:21:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF5F1F0093B;
 Fri, 11 Dec 2026 02:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955700;
 bh=rwoDvbNpSg7m8bXdQ7bqmLa6n+N7U3d31xUy8T/L/9Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MRideut2X/cRJw3wbVqxO0Q7gM/utWLZjI3QyqAyxwE+qa7MDSEGX4JTWb+T+j5zH
 GA/iiUNPic6kpx5R/1GenF1MFPmflCj31w4WhWT+C7JRv+jtb4WXZm1HoksSzci5NE
 zS3cpc6akFMgzb1M1mSyH284WJeJOBWs+4DE/XUT/OHrNJLBq9teUQkr/Y8W8qIfJD
 vuTB/iuuj+/GhUuY454YDaVAGph1AkwpxeWVp+nw9iFrrrJIoI77F+TK3zrgQEZAfL
 ZJd1kh8QYQGv5nJyC9fEWdMiMIxsFCGfFOaDh5hxPO86XJAWhWkW0QFbwJTJu6rtBJ
 uvVP0i3Z6+hHQ==
Message-ID: <sashiko-outbox-262362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/30] drm/ttm: Add ttm_bo_defrag()
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-9-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-9-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:21:40 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/ttm: container fence added to ghost dma_resv in
  ttm_bo_defrag_release_old_tt()
- [Medium] drm/ttm: ttm_bo_defrag() double-counts borrowed pages via
  ttm_tt_populate()
- [Low] drm/ttm: ttm_device_funcs.defrag kernel-doc omits tt alloc/free
  invariants
--

commit 279eb602039fdd0b9e55001f66061bacb841f546
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm: Add ttm_bo_defrag()

This commit adds ttm_bo_defrag() and the optional ttm_device_funcs.defrag
callback to re-back a buffer object with preallocated beneficial-order pages
while borrowing already-optimal chunks from the old tt.

> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index d81dd3738dc02..fdfc5ac058531 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c

[ ... ]

> @@ -643,6 +644,144 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_o=
bject *bo,
>  	return 0;
>  }
> =20
> +/*
> + * Release @old_tt once the copy out of it has finished: hang it on a gh=
ost
> + * object fenced by @bo's kernel fences (which include the defrag copy),=
 or
> + * tear it down synchronously if the ghost can't be created.
> + */
> +static void ttm_bo_defrag_release_old_tt(struct ttm_buffer_object *bo,
> +					 struct ttm_tt *old_tt)
> +{
> +	struct ttm_resource *res =3D bo->resource;
> +	struct ttm_buffer_object *ghost;
> +	struct dma_fence *fence =3D NULL;
> +	int ret;
> +
> +	ret =3D dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_KERNEL,
> +				     &fence);
> +	if (!ret && fence) {
> +		/* The ghost holds only @old_tt, @bo keeps its resource. */
> +		bo->resource =3D NULL;
> +		ret =3D ttm_buffer_object_transfer(bo, &ghost);
> +		bo->resource =3D res;
> +		if (!ret) {
> +			ghost->ttm =3D old_tt;
> +			dma_resv_add_fence(&ghost->base._resv, fence,
> +					   DMA_RESV_USAGE_KERNEL);

[Severity: Medium]
Can dma_resv_add_fence() here trigger WARN_ON(dma_fence_is_container(fence))
when bo->base.resv has more than one unsignaled kernel fence?

When count > 1, dma_resv_get_singleton() wraps the fences in a
dma_fence_array container, and dma_resv_add_fence() explicitly forbids addi=
ng
container fences.  Reserving slots on &ghost->base._resv and adding each
DMA_RESV_USAGE_KERNEL fence individually (or using dma_resv_copy_fences() as
ttm_bo_pipeline_gutting() does) would avoid the warning and the extra
dma_fence_array allocation.

[ ... ]

> +	new_tt->defrag =3D &defrag;
> +	ret =3D ttm_tt_populate(bdev, new_tt, &populate_ctx);
> +	new_tt->defrag =3D NULL;
> +	if (ret)
> +		goto err_destroy;
> +
> +	/* CPU mappings of @old_tt must not outlive the copy out of it. */
> +	ttm_bo_unmap_virtual(bo);
> +
> +	bo->ttm =3D new_tt;
> +	ret =3D bdev->funcs->defrag(bo, old_tt, ctx);
> +	if (ret) {
> +		bo->ttm =3D old_tt;
> +		ttm_pool_defrag_disown(new_tt, old_tt);
> +		ttm_tt_unpopulate(bdev, new_tt);
> +		goto err_destroy;
> +	}
> +
> +	ttm_pool_defrag_disown(old_tt, new_tt);
> +	ttm_bo_defrag_release_old_tt(bo, old_tt);

[Severity: Medium]
Does populating new_tt via ttm_tt_populate() double-count all borrowed pages
until the ghost BO finishes unpopulating old_tt?

For non-EXTERNAL tts, ttm_tt_populate() charges the full new_tt->num_pages =
to
ttm_pages_allocated before ttm_pool_defrag_alloc() runs.  Upgrading a single
beneficial-order chunk in a large BO can push ttm_pages_allocated over the
limit and trigger synchronous ttm_global_swapout() under bo->base.resv.

Drivers using TTM_TT_FLAG_EXTERNAL hit the same double-counting in their
populate hook while old_tt ghosts are in flight, because tt->defrag is
TTM-private and old_tt accounting is not adjusted on disown.  In xe, that
inflates shrinker counts during subsequent preallocations.

[ ... ]

> diff --git a/include/drm/ttm/ttm_device.h b/include/drm/ttm/ttm_device.h
> index 5618aef462f21..174ce518fa9d0 100644
> --- a/include/drm/ttm/ttm_device.h
> +++ b/include/drm/ttm/ttm_device.h
> @@ -208,6 +208,31 @@ struct ttm_device_funcs {
>  	 * adding fences that may force a delayed delete
>  	 */
>  	void (*release_notify)(struct ttm_buffer_object *bo);
> +
> +	/**
> +	 * @defrag: Switch a buffer object over to a defragmented tt.
> +	 *
> +	 * @bo: The buffer object. @bo->ttm already points at the new,
> +	 * populated tt.
> +	 * @old_tt: The tt @bo was backed by. Chunks shared between @old_tt and
> +	 * @bo->ttm (the same struct page at the same index) already hold the
> +	 * right content and need no copy.
> +	 * @ctx: The operation context.
> +	 *
> +	 * Called by ttm_bo_defrag() with @bo's dma-resv lock held. The driver
> +	 * must copy the content of every chunk of @old_tt that is not shared
> +	 * into @bo->ttm, ordered after all existing accesses to @bo, add a
> +	 * DMA_RESV_USAGE_KERNEL fence covering the copy to @bo's dma-resv, and
> +	 * point all device mappings of @bo at @bo->ttm. @old_tt is kept
> +	 * populated until @bo's kernel fences signal.
> +	 *
> +	 * On error the driver must leave no device mapping referencing, and
> +	 * nothing in flight writing to, @bo->ttm; TTM then restores @old_tt.
> +	 *
> +	 * Optional. Without it ttm_bo_defrag() returns -EOPNOTSUPP.
> +	 */
> +	int (*defrag)(struct ttm_buffer_object *bo, struct ttm_tt *old_tt,
> +		      struct ttm_operation_ctx *ctx);
>  };

[Severity: Low]
Should this kernel-doc spell out the ttm_tt_unpopulate() and ttm_tt_populat=
e()
requirements for drivers implementing .defrag?

ttm_bo_defrag() zeroes borrowed slots in tt->pages[] before calling
ttm_tt_unpopulate(), so a driver implementing .defrag must tolerate NULL
entries in a populated tt->pages[] (unlike existing hooks such as
amdgpu_ttm_tt_unpopulate() that dereference ttm->pages[i] unconditionally).

In addition, because ttm_pool_alloc() populates new_tt->pages[] with pages
borrowed from old_tt and ttm_pool_defrag_disown() is TTM-private, a driver's
ttm_tt_populate() cannot fail and unwind with ttm_pool_free() after
ttm_pool_alloc() succeeds without freeing old_tt's live pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D8
