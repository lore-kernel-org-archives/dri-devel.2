Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C399606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+uhUlvV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AFF410E88B;
	Sat, 19 Dec 2026 16:54:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFAF110E88B
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 16:54:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BFD0942399;
 Sat, 19 Dec 2026 16:54:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920701F000DA;
 Sat, 19 Dec 2026 16:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797699254;
 bh=0vTNbiHMuBRz3KY+NXhEHbsxLudIauEeR0UCPdf6xro=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=P+uhUlvVhHfgtsgqohXl44Ot2ScOpC/r08E35drEEn96D5NPcGeB/Vnhy9MKsbnBZ
 AKf3DvIl2ONmASnh+gUPZEkUbJc9k9ILIShhU7QES6WXAejKlf6rMjPWIBqSmKTMx6
 Puxt+zrnZZQ1RKSsgtKi41307P7V0IGsTgSmWivOsHWlvnC+DBCAknPXdNAh1ulqfQ
 crdMYChznvU/CAkzZ81EUU4dOZFfwyiHi5+BRassWdofhDglw8PLQRxGM8e9jI6/MY
 bZKuXgzUxQBivRJPk8mkOPQ8V5v/YPikBI0Vh03FZRS9Lrjg2lzBPF3SSvAopBl5IC
 m4azMLoKOnReg==
Message-ID: <sashiko-outbox-279692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its
 first backing
To: "Jan van der Lugt" <janlugt@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218215027.21486-4-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-4-janlugt@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 16:54:14 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: skipped wait exposes dma_fence leak in
  nouveau_bo_vm_cleanup()
--

commit c396438769a9f24fb8b779ee10c9539c63a46373
Author: Jan van der Lugt <janlugt@gmail.com>

drm/nouveau: don't wait for idle when a BO gets its first backing

This commit skips the ttm_bo_wait_ctx() call in nouveau_bo_move() when a
buffer has no previous placement or moves out of SYSTEM placement into TT or
without allocated pages.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouve=
au/nouveau_bo.c
> index 6dcb92575eb46..a5bfeac0870b8 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool=
 evict,
> =20
>  	drm_gpuvm_bo_gem_evict(obj, evict);
>  	nouveau_bo_move_ntfy(bo, new_reg);
> -	ret =3D ttm_bo_wait_ctx(bo, ctx);
> -	if (ret)
> -		goto out_ntfy;
> +	if (old_reg && !(old_reg->mem_type =3D=3D TTM_PL_SYSTEM &&
> +			 (!bo->ttm || new_reg->mem_type =3D=3D TTM_PL_TT))) {
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (ret)
> +			goto out_ntfy;
> +	}
> =20
>  	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
>  		ret =3D nouveau_bo_vm_bind(bo, new_reg, &new_tile);

[Severity: Medium]
Can skipping ttm_bo_wait_ctx() leak a dma_fence reference in
nouveau_bo_vm_cleanup() on pre-Tesla GPUs?

When nouveau_gem_prime_import_sg_table() imports a PRIME dma-buf, the new BO
shares attach->dmabuf->resv and enters nouveau_bo_move() with old_reg =3D=
=3D NULL
while unsignaled write fences may still be attached.  The skipped-wait path
jumps to out: and calls nouveau_bo_vm_cleanup():

drivers/gpu/drm/nouveau/nouveau_bo.c:nouveau_bo_vm_cleanup() {
    ...
	ret =3D dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_WRITE,
				     &fence);
	if (ret)
		dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_WRITE,
				      false, MAX_SCHEDULE_TIMEOUT);

	nv10_bo_put_tile_region(dev, *old_tile, fence);
	*old_tile =3D new_tile;
}

Previously, ttm_bo_wait_ctx() drained all fences, so dma_resv_get_singleton=
()
returned NULL.  With the wait skipped, it returns a referenced dma_fence or=
 a
new dma_fence_array that nouveau_bo_vm_cleanup() never puts with
dma_fence_put(), leaking it even when *old_tile is NULL.

Also, if dma_resv_get_singleton() fails with -ENOMEM, nouveau_bo_vm_cleanup=
()
falls back to an uninterruptible wait and passes an uninitialized fence
pointer to nv10_bo_put_tile_region().

Initializing fence to NULL and calling dma_fence_put(fence) after
nv10_bo_put_tile_region() (or skipping the query when *old_tile is NULL)
would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218215027.2148=
6-1-janlugt@gmail.com?part=3D3
