Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD619606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBOeupHx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F59710EDDD;
	Thu, 10 Dec 2026 22:19:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5938B112F85
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 22:19:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 38E17618EE;
 Thu, 10 Dec 2026 22:19:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B971F00936;
 Thu, 10 Dec 2026 22:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796941169;
 bh=NUsqX/3a6yWOivDKZsP+8tuBDS/Ajvg86v8+R93/fSs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PBOeupHxe89bRuyBbdc5CVbZvqiAHN7epa98vX6ctNGPFkUCTp/Zj8Q1ib4fMkopf
 D/BOfgDp+VPndkKea5myFvkHiOMg5ejoAfjPdpjpU2yiZR9rys2Um7tqJPq5JNgkzg
 nWQRYDbMbjXDmvgkeHI8MFeJFwFyVFx4XnXCsEy8C8oqMYyuZh5KpAC3777ZqqusIs
 nXrtZacPAGAjf2CUiC3j0gIf9PtdexdRzQtKFPtakSxmOeTTEX4NMlWpFsRjTORTTM
 kMpkp/lKUtWQ4fmunulFoTbbSedA+x/eP0AFPEWe8URUtiBXr33sdxy7MtQBKZCVxC
 OidzJe+cAkKzw==
Message-ID: <sashiko-outbox-262144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
To: "Jared Kangas" <jkangas@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
References: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 22:19:29 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/etnaviv: 40-bit DMA mask not narrowed for 32-bit MMUv1 GPUs
- [Medium] drm/etnaviv: dma_set_mask() called before of_dma_configure()
--

commit 0e167abb828363b8efca660fc90bf33ecf642893
Author: Icenowy Zheng <uwu@icenowy.me>

drm/etnaviv: set the 32-bit coherent DMA mask later

This commit sets a 40-bit coherent DMA mask alongside the 40-bit DMA mask
before calling of_dma_configure(), then narrows the coherent DMA mask to
32 bits afterward so of_dma_configure() does not clip the main DMA mask.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etna=
viv/etnaviv_drv.c
> index ec1352c1b09fa..fea1db0bfde1f 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -656,9 +656,11 @@ static int etnaviv_pdev_probe(struct platform_device=
 *pdev)
>  	 * To make things easy, we set the dma_coherent_mask to 32
>  	 * bit to make sure we are allocating the command buffers and
>  	 * TLBs in the lower 4 GiB address space.
> +	 *
> +	 * As coherent_mask may mislead of_dma_configure(), set it to
> +	 * the same with main dma mask temporarily as a hack.
>  	 */
> -	if (dma_set_mask(dev, DMA_BIT_MASK(40)) ||
> -	    dma_set_coherent_mask(dev, DMA_BIT_MASK(32))) {
> +	if (dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40))) {
>  		dev_dbg(dev, "No suitable DMA available\n");
>  		return -ENODEV;
>  	}

[Severity: High]
Can preserving a 40-bit streaming DMA mask allow GPU DMA to alias lower
4 GiB physical memory on 32-bit MMUv1 GPUs or buses where
of_dma_get_range() returns -ENODEV?

Previously, of_dma_configure() fell back to the 32-bit coherent_dma_mask
on -ENODEV, clipping dev->dma_mask to 32 bits.  With a 40-bit coherent
mask before of_dma_configure(), dev->dma_mask stays 40-bit and
dev->bus_dma_limit stays 0.

On a system with 64-bit dma_addr_t and RAM above 4 GiB, such as TI DRA7xx
under CONFIG_ARM_LPAE=3Dy where bb2d sits under target-module@59000000
without dma-ranges, etnaviv_bind() sees dma_addressing_limited() return
false and leaves priv->shm_gfp_mask without GFP_DMA32.

etnaviv_iommu_global_init() also selects ETNAVIV_IOMMU_V1 without
narrowing dev->dma_mask.  When an unprivileged render-node user allocates
or imports a BO above 4 GiB, dma_map_sgtable() does not bounce it through
SWIOTLB.

Both etnaviv_iommuv1_map() (storing paddr into u32 pgtable_cpu[index])
and etnaviv_iommu_map_gem() (assigning the DMA address minus memory_base
to u32 iova) then silently truncate the upper bits, directing GPU DMA to
aliased lower-4 GiB physical pages.

> @@ -674,6 +676,13 @@ static int etnaviv_pdev_probe(struct platform_device=
 *pdev)
>  		of_node_put(first_node);
>  	}
> =20
> +	/*
> +	 * Now as of_dma_configure() is done, we're now safe to set
> +	 * coherent_dma_mask to the real value.
> +	 */
> +	if (dma_set_coherent_mask(dev, DMA_BIT_MASK(32)))
> +		return -ENODEV;

[Severity: Medium]
Should of_dma_configure() be called before setting the DMA masks instead
of using a temporary 40-bit coherent mask?

dma_set_mask() is the only caller of dma_setup_need_sync(), which
snapshots dev_is_dma_coherent() into DEV_FLAG_DMA_SKIP_SYNC.  Calling it
before of_dma_configure() runs dma_supported(), arch_dma_set_mask(), and
dma_setup_need_sync() before DT coherency, IOMMU, and dma_ops are set up.

On a coherent-default architecture such as RISC-V with dma-noncoherent in
DT, DEV_FLAG_DMA_SKIP_SYNC is latched to true from dma_default_coherent
and never cleared when arch_setup_dma_ops(dev, false) runs.

With this patch removing the accidental 32-bit SWIOTLB fallback that
previously reset dma_skip_sync, etnaviv_gem_cpu_prep() and
etnaviv_gem_cpu_fini() silently skip cache maintenance on ETNA_BO_CACHED
buffers, causing CPU/GPU data corruption.

Moving of_dma_configure() ahead of dma_set_mask(dev, DMA_BIT_MASK(40)) and
dma_set_coherent_mask(dev, DMA_BIT_MASK(32)) removes the temporary mask
and ensures dma_setup_need_sync() sees the configured DMA state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-upstream-e=
tnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com?part=3D1
