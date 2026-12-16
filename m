Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B50F606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNpbUPqy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FE7310EA10;
	Wed, 16 Dec 2026 19:35:57 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4834410EE76
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:35:51 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so147025e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797449750; x=1798054550; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=f3QoViY2GMuRHaObTd9nXM6WaH52P1Do6ycQv7blifk=;
 b=VNpbUPqyQqkWxC5q0LL77kNLtlHns/nJ+UJsCSIriP3nm9RKDj75Dd1r8Jk4Quwgi8
 3AQjgEWrwf2sfcUNQZN88rgK8ceFRXkuqv9YbtmiRzIA+WAeVNq1RPe1zsZZhJDoLfIn
 GcMBS8eBnTkPHy4rpmt6yxamFKEgL1r4a2JG0s0WNTbN8qUGrN3XLNk+d2Mc/T0wx3o7
 6FzLtIZ6X+txbXHgExNtY1huraI0DzpTNlakgOw0rIwxxAqbZvHAtCXnGNi/Yw1fgcbQ
 vkFZPMHxcNu1zN/OLfr/yzrQ2T7rIBXKP6t/B7mj0Jh3fCq0M28gl/Kdl96oEFvR9Zh7
 Dv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797449750; x=1798054550;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=f3QoViY2GMuRHaObTd9nXM6WaH52P1Do6ycQv7blifk=;
 b=pLM6WcftXjrlMsGIWpxXer/t8vP35VuHDMCXP1G7qlDGoexyCWqWEhBxMOBoJ2pbUH
 UkaGiVEQpf0yGVF0uswxXXeJIDN6giDcSvXDx5lG3mvC+QKCEv+JGIxHAIfUZIX56JBX
 038kCO3toKCdb6KDEnjICDsOfDHTmdps41K7mz3i8Wc0TVvVfVq0pdAMaqwi5krOSlEC
 S4jp9ZCW2TTeAoWhY4adJLuaTShlivap19MEsDopMcNAd3QdLfaEPNgALePLDF4+sGz5
 SxWnsRgOP698v7E/ClfRMyLp/SabqQ5G0ofyOiO0HVzyq3bNjtv83RQEwFdjMQ//jVB+
 dUTA==
X-Forwarded-Encrypted: i=1;
 AL+hErEBiFlmHMuMYTK64mpcnK/TARTQEG21GLm3fi8T6zUXObl/Wo264VZHrXQCI0tVe2d9W0UiHHk+2RE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG2JNrIgeXG6pCCKfeHnG5ybjxiprRbQ7OWfxhVKy0mf3a5dGuP
 btS8i8iVcHPXythVrNBpnHCnFZePlImCVzJ4J9dL7/g1heJNfgINfjaX
X-Gm-Gg: AZFdTZeQxRMtJnYC4PEj8Eu4FMphfAITTR+rzmxFntgiSDigMNxnOVCY9mcfEPUEBEk
 jwbTYrNSq3BiWIYC6W79v4Tdixx5D/2NPf3S55eSDR3RmjuZfSuScq0FQMYMKnI3GdDRljxfFwD
 NFoBMWPNl+pKUcurBhFHJ3bNcWwiVr+hwjc/ieY/oZWZyBj0UbkfGIPr8w5Zb8mTuNySdZmbHo5
 Sd0+NTlv7RDKk9mXvrINVsFJ7yeCqp2qCfvquVnR2ygL4ghtuBxIo+23ROss9oKVGaKt4ioyKi0
 1ipWJ87HV6HKcy4BhGUGJYiMrlFx08SF5/q2IPlJzhQE+CyvCONOp01As6d2MXt+IYUgaZrMmX4
 Wi62JXXobMBL+hlwJnZcEI/40+xSaFiFa9071jHUlWfEaeHob9p67VEQb1LfjptbRHVuj7UNmzR
 YkwYGLz1rM9b+3Yzs8sYqchS+kC6U4/j3zXAe+7xQz7WtdHujy3ZIUpJEY/pc30RMgBI6VofAXV
 ZsA3f6EeY08u+nit58uVAbcGbZUhEuWtvDgR1AnoXgXvQcEQShdQdg45Sw51wJ0lIyGNd3WbnF5
 XvTMepCQj9/S5/0PTxIVzTPv6Lt5uhsGwWEBCwUNv0683xBW55Kt4Oi1/kmbZUNBfYaMPXWQv6L
 H6zNTejmY8vzhJrcQOoqeXPsGLMv4KrbEwVAsX+aucNUWNrjDDLrctOs=
X-Received: by 2002:a05:600c:8b22:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bd936c5d0dmr72556585e9.23.1797449749445; 
 Wed, 16 Dec 2026 11:35:49 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcacd4sm128131115e9.9.2026.12.16.11.35.47
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 16 Dec 2026 11:35:49 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 1/2] drm/nouveau: fix fence handling in the pre-Tesla
 tiling code
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214-nouveau-bo-wait-v3-1-39e8b98f0272@redhat.com>
Date: Wed, 16 Dec 2026 23:35:35 +0400
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <45DD8B51-9FA8-43B6-9483-D9A8429BC869@gmail.com>
References: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
 <20261214-nouveau-bo-wait-v3-1-39e8b98f0272@redhat.com>
To: airlied@redhat.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A few minor things/nits. Beyond that,

Reviewed-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com =
<mailto:mohamedahmedegypt2001@gmail.com>>

> On 14 Dec 2026, at 7:34=E2=80=AFAM, Dave Airlie via B4 Relay =
<devnull+airlied.redhat.com@kernel.org> wrote:
>=20
> From: Dave Airlie <airlied@redhat.com>
>=20
> The nv10-40 code that tracks fences uses struct nouveau_fence,
> but
> a) nothing stops non-nouveau fences from getting into the code
> b) there is a reference leak in the fence code
>=20
> Fix both by converting the legacy fence tracking code to use
> dma_fences.
>=20
> Fixes: 756cc94d15fa ("drm/nouveau: stop using dma_resv_excl_fence")
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/nouveau_bo.c  | 25 ++++++++++++++++---------
> drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
> 2 files changed, 17 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c =
b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index 6dcb92575eb4..e34c7ad1d629 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -61,7 +61,8 @@ nv10_bo_update_tile_region(struct drm_device *dev, =
struct nouveau_drm_tile *reg,
> struct nvkm_fb *fb =3D nvxx_fb(drm);
> struct nvkm_fb_tile *tile =3D &fb->tile.region[i];
>=20
> - nouveau_fence_unref(&reg->fence);
> + dma_fence_put(reg->fence);
> + reg->fence =3D NULL;
>=20
> if (tile->pitch)
> nvkm_fb_tile_fini(fb, i, tile);
> @@ -81,7 +82,7 @@ nv10_bo_get_tile_region(struct drm_device *dev, int =
i)
> spin_lock(&drm->tile.lock);
>=20
> if (!tile->used &&
> -    (!tile->fence || nouveau_fence_done(tile->fence)))
> +    (!tile->fence || dma_fence_is_signaled(tile->fence)))
> tile->used =3D true;
> else
> tile =3D NULL;
> @@ -95,13 +96,18 @@ nv10_bo_put_tile_region(struct drm_device *dev, =
struct nouveau_drm_tile *tile,
> struct dma_fence *fence)
> {
> struct nouveau_drm *drm =3D nouveau_drm(dev);
> + struct dma_fence *old;
>=20
> - if (tile) {
> - spin_lock(&drm->tile.lock);
> - tile->fence =3D (struct nouveau_fence *)dma_fence_get(fence);
> - tile->used =3D false;
> - spin_unlock(&drm->tile.lock);
> - }
> + if (!tile)
> + return;
> +
> + spin_lock(&drm->tile.lock);
> + old =3D tile->fence;
> + tile->fence =3D dma_fence_get(fence);
> + tile->used =3D false;
> + spin_unlock(&drm->tile.lock);
> +
> + dma_fence_put(old);
> }


This is probably minor in practice but still worth adding,
nv10_bo_get_tile_region() only polls dma_fence_is_signaled(), so
shouldn=E2=80=99t it call dma_fence_enable_signaling(fence) (outside
drm->tile.lock)? For non-nouveau fences from drivers that don=E2=80=99t
implement .signaled, dma_fence_is_signaled() isn't guaranteed
to ever turn true without signaling enabled. With patch 2 skipping
the wait on TTM_PL_SYSTEM, a cancelled SYSTEM -> VRAM
move after nouveau_bo_vm_bind() could then park an unsignaled
fence on new_tile and hang there.

Also nothing in nouveau_ttm_fini() / nouveau_drm_device_fini()
drops drm->tile.reg[i].fence, so if the last op on a tile region before
driver unload was an eviction out of VRAM, that fence ref still leaks.

>=20
> static struct nouveau_drm_tile *
> @@ -1128,7 +1134,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object =
*bo,
> {
> struct nouveau_drm *drm =3D nouveau_bdev(bo->bdev);
> struct drm_device *dev =3D drm->dev;
> - struct dma_fence *fence;
> + struct dma_fence *fence =3D NULL;
> int ret;
>=20
> ret =3D dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_WRITE,
> @@ -1139,6 +1145,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object =
*bo,
>=20
> nv10_bo_put_tile_region(dev, *old_tile, fence);
> *old_tile =3D new_tile;
> + dma_fence_put(fence);
> }

Nit: nouveau_bo_move() calls this unconditionally on < TESLA even when
*old_tile is NULL (untiled BOs, initial placement, etc). Returning early =
when
!*old_tile (after *old_tile =3D new_tile) would avoid doing a throwaway
dma_resv_get_singleton() allocation/wait just for
nv10_bo_put_tile_region() to no-op.

>=20
> static int
> diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h =
b/drivers/gpu/drm/nouveau/nouveau_drv.h
> index 5fc75dc750ed..b9b2a583231a 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drv.h
> +++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
> @@ -74,7 +74,7 @@ struct platform_device;
> #include "nouveau_uvmm.h"
>=20
> struct nouveau_drm_tile {
> - struct nouveau_fence *fence;
> + struct dma_fence *fence;
> bool used;
> };
>=20
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

