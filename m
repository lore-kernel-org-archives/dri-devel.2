Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191DB606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecovRfRC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80E7A10FD82;
	Thu, 17 Dec 2026 04:53:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4413F10FD82
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:53:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 61634600F3;
 Thu, 17 Dec 2026 04:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BC481F00936;
 Thu, 17 Dec 2026 04:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797483211;
 bh=d3DqlP4Aoh7GlUbz74VulT+RG70zF+Thj8dI4dXSvVE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ecovRfRCXqpN4XbGhYMuHADjWWmZywzjdM555Ed2JQfZdLtc+JhXY9nScJXQTAeV9
 MGhc2AWUwYwYufslCMS/JEsBdF+1J0sUhMQ6YR1j4/xdtrHfc9wpXKFt8ZN3tOq+Jw
 IkjdzhKFrX23UZzXBMRFp2bC+OffromPDTGkCuoMxeO99IrwQwp3ry2I/DFfHaIo6g
 F37R7x1Xaar3xrkdO+bRlcNQ2yg8ZpKLzPHKbaqoi/UxeSalv+7UZVpd/DH6fh7V85
 SWJDWUvh+ewTMJXvxH+jPNLhcOkYq8s/3zYDf96MTegV8e+hhVZEQ767jyyb93d3VS
 cghhHxlQNncuA==
Message-ID: <sashiko-outbox-274480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] drm/nouveau: don't wait for buffer idle on every
 move
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-nouveau-bo-wait-v5-2-17adcaaedddc@redhat.com>
References: <20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com>
 <20261217-nouveau-bo-wait-v5-2-17adcaaedddc@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:53:30 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/nouveau: multihop wait failure leaves VRAM BO unmapped off
  evict.list
- [Medium] drm/nouveau: post-m2mf wait abort frees new_reg during active
  GPU DMA
--

commit a2e79e91e9edf48129cdbd410fdfb5b06ee14eb2
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: don't wait for buffer idle on every move

This commit skips the buffer idle wait in nouveau_bo_move() for null
moves and system-to-TT moves, moves the wait ahead of the notify and
binding steps, and adds a wait before falling back to
ttm_bo_move_memcpy() after a failed hardware move.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/524

> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouve=
au/nouveau_bo.c
> index d7ff4085d426f..db104659befd1 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c

[ ... ]

> @@ -1184,6 +1185,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool=
 evict,
>  		return -EMULTIHOP;
>  	}
> =20
> +	/* These moves neither copy data nor replace a GPU-accessible source.
> +	 * VM_BIND map jobs validate their BOs out of SYSTEM before queuing.
> +	 */
> +	null_move =3D !old_reg || (old_reg->mem_type =3D=3D TTM_PL_SYSTEM &&
> +				 (!bo->ttm || new_reg->mem_type =3D=3D TTM_PL_TT));
> +	if (!null_move) {
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (new_reg->mem_type =3D=3D TTM_PL_TT) {
>  		ret =3D nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
>  		if (ret)
> @@ -1192,9 +1204,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool =
evict,
> =20
>  	drm_gpuvm_bo_gem_evict(obj, evict);
>  	nouveau_bo_move_ntfy(bo, new_reg);
> -	ret =3D ttm_bo_wait_ctx(bo, ctx);
> -	if (ret)
> -		goto out_ntfy;

[Severity: High]
Can this leave an evicted VRAM BO unmapped and missing from
gpuvm->evict.list when a multihop move is interrupted?

When DRM_IOCTL_NOUVEAU_EXEC validates an evicted large-page VRAM-only BO
from TTM_PL_SYSTEM to TTM_PL_VRAM, ttm_bo_validate() bounces it through
TTM_PL_TT with evict =3D=3D false.  In hop 1 (SYSTEM to TT), null_move skips
ttm_bo_wait_ctx(), leaving active fences on bo->base.resv.

drm_gpuvm_bo_gem_evict(obj, false) then clears vm_bo->evicted and
unlinks vm_bo from the evict list, while nouveau_bo_move_ntfy() leaves
the UVMM GPUVAs unmapped because the TT resource page shift does not
match nvbo->page.

In hop 2 (TT to VRAM), ttm_bo_wait_ctx() hits those remaining fences
and, on a pending signal (-ERESTARTSYS), returns before out_ntfy,
bypassing the drm_gpuvm_bo_gem_evict(obj, !evict) rollback that used to
re-add vm_bo to gpuvm->evict.list.

ttm_bo_validate() then leaves the BO in TTM_PL_TT off the evict list, so
restarting the ioctl skips validation and submits work against unmapped
GPUVAs, causing GPU MMU page faults.

[ ... ]

> @@ -1224,16 +1225,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, boo=
l evict,
>  	}
> =20
>  	/* Hardware assisted copy. */
> -	if (drm->ttm.move)
> -		ret =3D nouveau_bo_move_m2mf(bo, evict, ctx,
> -					   new_reg);
> -	else
> -		ret =3D -ENODEV;
> +	if (drm->ttm.move) {
> +		ret =3D nouveau_bo_move_m2mf(bo, evict, ctx, new_reg);
> +		if (!ret)
> +			goto out;
> =20
> -	if (ret) {
> -		/* Fallback to software copy. */
> -		ret =3D ttm_bo_move_memcpy(bo, ctx, new_reg);
> +		/* The failed move may have added a fence. */
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (ret)
> +			goto out;
>  	}
> +	ret =3D ttm_bo_move_memcpy(bo, ctx, new_reg);

[Severity: Medium]
Can aborting here when ttm_bo_wait_ctx() fails free new_reg while a GPU
DMA copy into it is still in flight?

In nouveau_bo_move_m2mf(), nouveau_fence_wait() discards a timeout error
and ttm_bo_move_accel_cleanup() installs the unsignaled move fence on
bo->base.resv before it can fail (for example with -ENOMEM in
ttm_bo_move_to_ghost()).

If the new ttm_bo_wait_ctx() then returns -ERESTARTSYS or -EBUSY,
nouveau_bo_move() aborts while the copy is still pending.

On error, ttm_bo_handle_move_mem() destroys bo->ttm for VRAM-to-TT moves
and the caller frees new_reg via ttm_resource_free(), allowing the GPU
copy engine to DMA-write into freed VRAM or host RAM pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-nouveau-bo=
-wait-v5-0-17adcaaedddc@redhat.com?part=3D2
