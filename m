Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C462606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4vjU4Y3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D06DD10E042;
	Wed, 16 Dec 2026 23:03:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CB8710E042
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:03:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C83FF602CC;
 Wed, 16 Dec 2026 23:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1A41F00936;
 Wed, 16 Dec 2026 23:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797462208;
 bh=FyDMm29VO+lmHy6JSQz1Su3mJ0iT01xxU8U0R+ixqb8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H4vjU4Y3nrToJFAietMAbah/PWOQDl8HmCY5QoGKBSXx83POt5/tezvyY7CtO0Hqt
 yVCBXR7bT6LtpF3j34vn71GH+1epbDOjETAOU43FtLEEtIETCFZ6UYOAe70whvOFdJ
 Ds2SCnZ0n+i3jQ1Zoz29aoIEB+75r9VzYOzyleHnJz82jTRljt9mFleiP5BS0kgtv2
 xQWbIHcAeaj5dNlRjlQ+mEHE7DTCbEK/7woX8YxWz4I6XvgJVHmVAiMBnzL3WpsV82
 tjwoufKFUz1WirZfF6tTz8RhpIl+t8vj+SyW6Ld1zfcnlBa18LkAHvH5oydmnpXHWa
 Gm4S/JYg3BSKg==
Message-ID: <sashiko-outbox-274147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] drm/nouveau: fix fence handling in the pre-Tesla
 tiling code
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-nouveau-bo-wait-v4-1-7674d52330ab@redhat.com>
References: <20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com>
 <20261217-nouveau-bo-wait-v4-1-7674d52330ab@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 23:03:28 +0000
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
- [Medium] drm/nouveau: nv10_bo_put_tile_region() breaks dma_fence_array
  polling
--

commit 975f0d020f462ba2ac9a9c75077b6b05f2a73053
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: fix fence handling in the pre-Tesla tiling code

This commit converts NV10-NV40 tile fence tracking from struct nouveau_fence
to struct dma_fence, enables signaling before publishing the fence, fixes
fence reference leaks, and moves the TTM multihop check earlier in
nouveau_bo_move().

> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouve=
au/nouveau_bo.c
> index 6dcb92575eb46..401e6b2ed3766 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c

[ ... ]

> @@ -81,7 +82,7 @@ nv10_bo_get_tile_region(struct drm_device *dev, int i)
>  	spin_lock(&drm->tile.lock);
> =20
>  	if (!tile->used &&
> -	    (!tile->fence || nouveau_fence_done(tile->fence)))
> +	    (!tile->fence || dma_fence_is_signaled(tile->fence)))
>  		tile->used =3D true;
>  	else
>  		tile =3D NULL;
> @@ -95,13 +96,22 @@ nv10_bo_put_tile_region(struct drm_device *dev, struc=
t nouveau_drm_tile *tile,
>  			struct dma_fence *fence)
>  {
>  	struct nouveau_drm *drm =3D nouveau_drm(dev);
> +	struct dma_fence *old;
> =20
> -	if (tile) {
> -		spin_lock(&drm->tile.lock);
> -		tile->fence =3D (struct nouveau_fence *)dma_fence_get(fence);
> -		tile->used =3D false;
> -		spin_unlock(&drm->tile.lock);
> -	}
> +	if (!tile)
> +		return;
> +
> +	/* Tile allocation only polls the fence; arm it before publishing it. */
> +	if (fence)
> +		dma_fence_enable_signaling(fence);
> +
> +	spin_lock(&drm->tile.lock);
> +	old =3D tile->fence;
> +	tile->fence =3D dma_fence_get(fence);
> +	tile->used =3D false;
> +	spin_unlock(&drm->tile.lock);
> +
> +	dma_fence_put(old);
>  }

[Severity: Medium]
Can calling dma_fence_enable_signaling() here permanently strand a hardware
tile region when fence is a dma_fence_array?

When bo->base.resv has two or more unsignaled write fences,
dma_resv_get_singleton() returns a dma_fence_array.  On NV10-NV40, native
fences use nouveau_fence_ops_legacy with nouveau_fence_no_signaling(), which
arms no interrupt or uevent to fire callbacks on an idle channel.

Once dma_fence_enable_signaling() sets DMA_FENCE_FLAG_ENABLE_SIGNAL_BIT on
the array, dma_fence_array_signaled() skips its sub-fence polling loop and
waits exclusively on callbacks:

drivers/dma-buf/dma-fence-array.c:dma_fence_array_signaled() {
	...
	num_pending =3D atomic_read_acquire(&array->num_pending);
	if (test_bit(DMA_FENCE_FLAG_ENABLE_SIGNAL_BIT, &array->base.flags)) {
		if (num_pending <=3D 0)
			goto signal;
		return false;
	}
	...
}

Because an idle NV10-NV40 channel never fires the array callback after GPU
completion, nv10_bo_get_tile_region() polling dma_fence_is_signaled() sees
the fence remain unsignaled indefinitely.  That strands a hardware tile
slot and stops nv10_bo_set_tiling() from clearing stale PFB tile registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-nouveau-bo=
-wait-v4-0-7674d52330ab@redhat.com?part=3D1
