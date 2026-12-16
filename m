Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6780B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJJx45HQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0FA010E0E1;
	Wed, 16 Dec 2026 23:08:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C1D110E0E1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:08:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55A2041FE0;
 Wed, 16 Dec 2026 23:08:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24FA01F00936;
 Wed, 16 Dec 2026 23:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797462490;
 bh=HkpIz4SPNwn01T4NKhrCSePl148V3wK1gtRzSYJG1oo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FJJx45HQgabF4fd6gH5lRXmY5l4WABXbNbpGNzRL1/rbil+XfsXQhpnEUC2DzosuT
 lf7UeWYP8I0DaWjd0LQdKKaipsoy6m5sXlaMaPGcJUj0oKDI6bDTRsJAD9nBnxKYei
 Js968bfxkUlWBomEBD/BEY0hMtl9IbZahNWtu4PI7d3/DGWNHfiJu2ACL7HL0ji0uk
 Yx8bugSrooSzWYal9aKAHF1IZmMMPkQ+G+I6J6CS9ZeP2q8lvQ2asTRWDacRkFMLjC
 4YajqcX0etptw5Ccirc+enwQAaZ5yHfHozW4VSsDkQQV2JMQ8Vb6sPZhmKYKvipIBN
 uZOIP5kShotyA==
Message-ID: <sashiko-outbox-274149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/nouveau: don't wait for buffer idle on every
 move
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-nouveau-bo-wait-v4-2-7674d52330ab@redhat.com>
References: <20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com>
 <20261217-nouveau-bo-wait-v4-2-7674d52330ab@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 23:08:09 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: nouveau_bo_move() sets NV10-NV40 tile before
  fallback wait
--

commit 33c978a375fc6fdfadfbe5273df40cd8a06c1553
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: don't wait for buffer idle on every move

This commit moves the upfront ttm_bo_wait_ctx() call in nouveau_bo_move()
above the multihop check and skips it for null moves and moves from
TTM_PL_SYSTEM, adding a fallback ttm_bo_wait_ctx() before
ttm_bo_move_memcpy().

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/524

> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouve=
au/nouveau_bo.c
> index 401e6b2ed3766..196554298e751 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1170,6 +1170,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool=
 evict,
>  	struct nouveau_drm_tile *new_tile =3D NULL;
>  	int ret =3D 0;
> =20
> +	/* Null moves and moves from system placement need no idle wait:
> +	 * they don't access the buffer contents (the software copy fallback
> +	 * waits for that) and can't race a VM_BIND map job, which always
> +	 * validates the buffer out of system placement first.
> +	 */
> +	if (old_reg && old_reg->mem_type !=3D TTM_PL_SYSTEM) {
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Request the bounce before changing mappings or claiming a tile. */
>  	if (drm->ttm.move && old_reg &&
>  	    ((old_reg->mem_type =3D=3D TTM_PL_SYSTEM && bo->ttm &&
> @@ -1188,9 +1199,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool =
evict,
> =20
>  	drm_gpuvm_bo_gem_evict(obj, evict);
>  	nouveau_bo_move_ntfy(bo, new_reg);
> -	ret =3D ttm_bo_wait_ctx(bo, ctx);
> -	if (ret)
> -		goto out_ntfy;
> =20
>  	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
>  		ret =3D nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> @@ -1227,7 +1235,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool=
 evict,
>  		ret =3D -ENODEV;
> =20
>  	if (ret) {
> -		/* Fallback to software copy. */
> +		/* Fallback to software copy, which requires the bo idle;
> +		 * the wait above is skipped for moves from system memory.
> +		 */
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (ret)
> +			goto out;
>  		ret =3D ttm_bo_move_memcpy(bo, ctx, new_reg);
>  	}

[Severity: Medium]
Can a failed wait here leave an active NV10-NV40 hardware tile region
over freed VRAM?

On pre-Tesla GPUs when drm->ttm.move is NULL (for example with
nouveau.noaccel=3D1), a TTM_PL_SYSTEM to TTM_PL_VRAM move skips both the
upfront wait and the -EMULTIHOP bounce.  nouveau_bo_vm_bind() then
programs hardware tiling registers for new_reg before reaching this wait.

If the BO holds an unsignaled write fence (for instance imported via
DMA_BUF_IOCTL_IMPORT_SYNC_FILE) and ttm_bo_wait_ctx() fails, out: calls
nouveau_bo_vm_cleanup(bo, NULL, &new_tile).  That pins the unsignaled
fence to tile->fence without clearing the hardware tile registers.

ttm_bo_validate() then frees new_reg back to the VRAM allocator while
nv10_bo_get_tile_region() refuses to reclaim the tile slot, corrupting
subsequent VRAM allocations in that range.  If dma_resv_get_singleton()
also fails in rollback, it sleeps uninterruptibly with MAX_SCHEDULE_TIMEOUT.

Waiting upfront when !drm->ttm.move avoids programming a tile region
before the wait can fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-nouveau-bo=
-wait-v4-0-7674d52330ab@redhat.com?part=3D2
