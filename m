Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940FE606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpvFDncZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0628010F0D5;
	Wed,  2 Dec 2026 05:47:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AA5E10E9A0
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 05:47:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 760E362273;
 Wed,  2 Dec 2026 05:47:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A316C1F000C1;
 Wed,  2 Dec 2026 05:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796190431;
 bh=1I65fYuZgRkrezrS7KvpXbe6Rnhzgu5HjJXATbXFmAU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fpvFDncZoFTkFFIpagO5V+TL2tR7jQ8iOh/v2QoeAlNZgC2Q8zeoygEv9XyBhdL4M
 JHuYH70HYuAuu69pUEfQqzTVVha1UbhMSgY4ZXCXXc8e2Lpj8Gzjrvu+kTyWWcjS1o
 JZHyWi3Txftf3E2bfsNP1EGmKd6sHaMsET23R9dNtESGs3PjLb9ydVS/Y7/OHNXy2T
 VcwcymKG1qI64s81I5H/8igv5sHjRKO3mvqUeUbO5gaI/70zOOumr/7IHW0ZRuKlM8
 z4cZv2kMCQ8dAgG6KmXsPyTwbXxcFt9cHzDGy8IS/SDewcjHlNvgDADpIFVTG63eTM
 oQdmQq6S6ijuQ==
Message-ID: <sashiko-outbox-244925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/19] drm/nouveau/mmu: Set cpu_coherent flag at runtime
 for Tegra
To: "Mikko Perttunen" <mperttunen@nvidia.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261202-nouveau-gv11b-v1-6-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
 <20261202-nouveau-gv11b-v1-6-758af3553ef6@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:47:11 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/nouveau: nouveau_mem_host() strips tiling kind when
  cpu_coherent is true
- [Medium] drm/nouveau: O(num_pages) BO sync walk on coherent Tegra GPUs
--

commit 6e65389fed688faafffbc080e5859978ba3c0045
Author: Mikko Perttunen <mperttunen@nvidia.com>

drm/nouveau/mmu: Set cpu_coherent flag at runtime for Tegra

This commit moves cpu_coherent from nvkm_device_func to nvkm_device and
sets it at runtime on Tegra based on the device's DMA coherency attribute.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c b/drivers=
/gpu/drm/nouveau/nvkm/engine/device/tegra.c
> index 74b292659ee9a..c04006d38c64f 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
[ ... ]
> @@ -339,6 +340,9 @@ nvkm_device_tegra_new(const struct nvkm_device_tegra_=
func *func,
> =20
>  	tdev->gpu_speedo =3D tegra_sku_info.gpu_speedo_value;
>  	tdev->gpu_speedo_id =3D tegra_sku_info.gpu_speedo_id;
> +	tdev->device.cpu_coherent =3D
> +		device_get_dma_attr(&pdev->dev) =3D=3D DEV_DMA_COHERENT;
> +
>  	ret =3D nvkm_device_ctor(&nvkm_device_tegra_func, NULL, &pdev->dev,
>  			       NVKM_DEVICE_TEGRA, pdev->id, NULL,
>  			       cfg, dbg, &tdev->device);

[Severity: High]
Does setting cpu_coherent =3D true on Tegra cause nouveau_mem_host() to
strip mem->kind and mem->comp from tiled buffers?

When device->cpu_coherent is true, nvkm_mmu_host() registers the coherent
cached host memory type (drm->ttm.type_host[0]) with NVKM_MEM_KIND masked
off and without NVKM_MEM_UNCACHED, which makes
nouveau_drm_use_coherent_gpu_mapping(drm) return true. Because Tegra has
no dedicated VRAM, all buffers are bound via nouveau_mem_host():

drivers/gpu/drm/nouveau/nouveau_mem.c:nouveau_mem_host() {
	...
	if (!nouveau_drm_use_coherent_gpu_mapping(drm))
		type =3D drm->ttm.type_ncoh[!!mem->kind];
	else
		type =3D drm->ttm.type_host[0];

	if (mem->kind && !(mmu->type[type].type & NVIF_MEM_KIND))
		mem->comp =3D mem->kind =3D 0;
	...
}

Instead of selecting drm->ttm.type_ncoh[1] for tiled buffers,
nouveau_mem_host() picks drm->ttm.type_host[0] and clears mem->kind and
mem->comp to 0, mapping block-linear buffers as linear in the GPU MMU and
causing misrendering.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c b/drivers/gpu=
/drm/nouveau/nvkm/subdev/mmu/base.c
> index df86214183cc7..7c45efdf3952b 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c
> @@ -304,7 +304,7 @@ nvkm_mmu_host(struct nvkm_mmu *mmu)
>  	 * done through BAR1.
>  	 */
>  	type |=3D NVKM_MEM_COHERENT;
> -	if (device->func->cpu_coherent)
> +	if (device->cpu_coherent)
>  		nvkm_mmu_type(mmu, heap, type & ~NVKM_MEM_KIND);
> =20
>  	/* Uncached system memory. */

[Severity: Medium]
When device->cpu_coherent makes nouveau_drm_use_coherent_gpu_mapping(drm)
return true on Tegra, do nouveau_bo_sync_for_device() and
nouveau_bo_sync_for_cpu() end up walking every page of
NOUVEAU_GEM_DOMAIN_COHERENT buffers?

In nouveau_bo_alloc(), nvbo->force_coherent is only set when
!nouveau_drm_use_coherent_gpu_mapping(drm):

drivers/gpu/drm/nouveau/nouveau_bo.c:nouveau_bo_alloc() {
	...
	if (domain & NOUVEAU_GEM_DOMAIN_COHERENT) {
		/* Determine if we can get a cache-coherent map, forcing
		 * uncached mapping if we can't.
		 */
		if (!nouveau_drm_use_coherent_gpu_mapping(drm))
			nvbo->force_coherent =3D true;
	}
	...
}

However, nouveau_bo_sync_for_device() and nouveau_bo_sync_for_cpu() only
check if (nvbo->force_coherent) for their early return. With
nvbo->force_coherent left false on coherent Tegra GPUs, coherent buffer
objects fall through to the loop over all ttm_dma->num_pages pages on
every BO validation and CPU prep/fini ioctl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-nouveau-gv=
11b-v1-0-758af3553ef6@nvidia.com?part=3D6
