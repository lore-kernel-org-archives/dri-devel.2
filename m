Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56813606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm8VRNLw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8DD010E4DA;
	Thu, 10 Dec 2026 02:39:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75D2D10E4DA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:39:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5DD684348D;
 Thu, 10 Dec 2026 02:39:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3711F0092B;
 Thu, 10 Dec 2026 02:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796870388;
 bh=GMXk0D/pWq2G8wrfMRgUyZYxSe5ARthY6fGaqEAskBE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Hm8VRNLwXnnaEvr15W04fRiiEDvXYdVD+902g44D7ZguE7o3gFWKBQgmuDco6PtuA
 U2ZASxkVJPUVcnWzLkVkMPvW7GEMZ3wqaMw6Fu9R8fBjiBSPBK1xSnfnop93k/V4z3
 5AlvwAAoYgZJMGgcMe+zX9/WjELKTrSsZ0cN1HSWo+8STWiDbWcljSgusGsw1bWzPB
 pNcmcRXmCMEC7qKRqb80miH20CDkKo0NKaUayQm82r8M6+aQsRk3NL5AhOazluMZSx
 FIpWM5EnluUYiZDnAjZQNBzGNdr1UXzgYqqSfNWmjcRTIQ19U+Ta8ex7gNiDvr//To
 nj/jWN1bWIWFw==
Message-ID: <sashiko-outbox-259999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] drm/rockchip: Use the IOMMU default domain and
 switch to GEM DMA helpers
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210020651.167-2-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
 <20261210020651.167-2-kernel@airkyi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:39:47 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/rockchip: removing ARM_DMA_USE_IOMMU handling breaks 32-bit
  ARM IOMMU
- [High] drm/rockchip: rockchip_gem_alloc_buf() forces vmap on IOMMU
  dumb buffers
- [High] drm/rockchip: missing dma_set_max_seg_size() breaks ARM32 PRIME
  imports
- [Low] drm/rockchip: commit message wrongly claims switch to GEM DMA
  helpers
--

commit 3ebf647cf37452a110de4f31f9d5bd84b4464045
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/rockchip: Use the IOMMU default domain and switch to GEM DMA helpers

This commit replaces the private unmanaged IOMMU paging domain and drm_mm
allocator with the first IOMMU-backed VOP's default domain, attaching other
VOPs to it during bind.  It also converts GEM buffer allocation, mmap, and
PRIME import/export to use the DMA mapping API on drm_dev_dma_dev().

> drm/rockchip: Use the IOMMU default domain and switch to GEM DMA helpers
> ...
> So it's time to use the IOMMU default domain and switch to GEM DMA
> helper:

[Severity: Low]
Is the commit message accurate about switching to GEM DMA helpers?

The diff keeps struct rockchip_gem_object and its custom callbacks in
rockchip_drm_gem.c rather than adopting drm_gem_dma_helper APIs such as
struct drm_gem_dma_object or DRM_GEM_DMA_DRIVER_OPS.  Instead, it switches
the backing implementation to direct kernel DMA mapping API calls
(dma_alloc_attrs(), dma_mmap_attrs(), and dma_get_sgtable_attrs()).

[ ... ]

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/dr=
m/rockchip/rockchip_drm_drv.c
> index 350fc18106ec7..31a55f1339655 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c

[ ... ]

> @@ -59,15 +56,6 @@ int rockchip_drm_dma_attach_device(struct drm_device *=
drm_dev,
>  	if (!private->domain)
>  		return 0;
> =20
> -	if (IS_ENABLED(CONFIG_ARM_DMA_USE_IOMMU)) {
> -		struct dma_iommu_mapping *mapping =3D to_dma_iommu_mapping(dev);
> -
> -		if (mapping) {
> -			arm_iommu_detach_device(dev);
> -			arm_iommu_release_mapping(mapping);
> -		}
> -	}
> -
>  	ret =3D iommu_attach_device(private->domain, dev);
>  	if (ret) {
>  		DRM_DEV_ERROR(dev, "Failed to attach iommu device\n");

[ ... ]

> @@ -88,58 +76,91 @@ void rockchip_drm_dma_detach_device(struct drm_device=
 *drm_dev,

[ ... ]

> -	private->domain =3D iommu_paging_domain_alloc(private->iommu_dev);
> -	if (IS_ERR(private->domain)) {
> -		ret =3D PTR_ERR(private->domain);
> -		private->domain =3D NULL;
> -		return ret;
> -	}
> +	private->domain =3D iommu_get_domain_for_dev(private->iommu_dev);
> +	if (!private->domain)
> +		return 0;
> =20
> -	geometry =3D &private->domain->geometry;
> -	start =3D geometry->aperture_start;
> -	end =3D geometry->aperture_end;
> +	list_for_each_entry(dma_dev, &private->iommu_devs, list) {
> +		if (iommu_get_domain_for_dev(dma_dev->dev) =3D=3D private->domain)
> +			continue;
> =20
> -	DRM_DEBUG("IOMMU context initialized (aperture: %#llx-%#llx)\n",
> -		  start, end);
> -	drm_mm_init(&private->mm, start, end - start + 1);
> -	mutex_init(&private->mm_lock);
> +		ret =3D iommu_attach_device(private->domain, dma_dev->dev);

[Severity: High]
Does removing the CONFIG_ARM_DMA_USE_IOMMU handling break IOMMU attachment
on 32-bit ARM Rockchip SoCs?

On 32-bit ARM, CONFIG_ROCKCHIP_IOMMU selects CONFIG_ARM_DMA_USE_IOMMU,
which forces group->default_domain to IOMMU_DOMAIN_IDENTITY, and
arm_setup_iommu_dma_ops() pre-attaches each VOP to its own unmanaged
dma_iommu_mapping->domain before rockchip_drm_bind() runs.  On dual-VOP
SoCs such as RK3288, rockchip_drm_init_iommu() calls
iommu_attach_device(private->domain, dma_dev->dev) for the second VOP while
it is still attached to its own unmanaged domain, so
__iommu_attach_group() fails with -EBUSY and breaks driver bind.

This regression reverses 8490cad4dc4e ("drm/rockchip: Detach from ARM DMA
domain in attach_device").  In this commit, single-VOP 32-bit ARM SoCs also
fail with -EBUSY in vop_enable() -> rockchip_drm_dma_attach_device(),
though commit "drm/rockchip: vop: Drop rockchip_drm_dma_attach/detach_devic=
e()"
later drops those calls while leaving the dual-VOP bind failure unresolved.

Sharing the ARM DMA mapping via arm_iommu_detach_device() and
arm_iommu_attach_device() under CONFIG_ARM_DMA_USE_IOMMU (as in
exynos_drm_dma.c) would avoid the -EBUSY failure.

[ ... ]

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_gem.c b/drivers/gpu/dr=
m/rockchip/rockchip_drm_gem.c
> index b55113a7a00b9..e50d752d61e31 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_gem.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_gem.c
> @@ -20,153 +18,19 @@

[ ... ]

> -static int rockchip_gem_alloc_dma(struct rockchip_gem_object *rk_obj,
> +static int rockchip_gem_alloc_buf(struct rockchip_gem_object *rk_obj,
>  				  bool alloc_kmap)
>  {
>  	struct drm_gem_object *obj =3D &rk_obj->base;
>  	struct drm_device *drm =3D obj->dev;
> +	struct rockchip_drm_private *private =3D drm->dev_private;
> =20
>  	rk_obj->dma_attrs =3D DMA_ATTR_WRITE_COMBINE;
> =20
> -	if (!alloc_kmap)
> +	if (!alloc_kmap && !private->domain)
>  		rk_obj->dma_attrs |=3D DMA_ATTR_NO_KERNEL_MAPPING;
> =20
> -	rk_obj->kvaddr =3D dma_alloc_attrs(drm->dev, obj->size,
> +	rk_obj->kvaddr =3D dma_alloc_attrs(drm_dev_dma_dev(drm), obj->size,
>  					 &rk_obj->dma_addr, GFP_KERNEL,
>  					 rk_obj->dma_attrs);

[Severity: High]
Does omitting DMA_ATTR_NO_KERNEL_MAPPING and switching to dma_alloc_attrs()
force permanent kernel vmalloc mappings for every IOMMU-backed userspace
dumb buffer?

Previously, rockchip_gem_alloc_iommu() only called vmap() when alloc_kmap
was true.  On 32-bit ARM (CONFIG_ARM_DMA_USE_IOMMU),
arm_iommu_alloc_attrs() honors DMA_ATTR_NO_KERNEL_MAPPING, so dropping it
whenever private->domain is set maps every userspace dumb buffer into the
small 32-bit vmalloc region and can exhaust vmalloc space with -ENOMEM.

On 64-bit ARM (CONFIG_IOMMU_DMA), iommu_dma_alloc() ignores
DMA_ATTR_NO_KERNEL_MAPPING and always runs vmap()/vunmap() on blocking
non-contiguous dma_alloc_attrs() allocations, triggering cross-CPU kernel
TLB shootdowns during normal framebuffer churn once freed buffers exceed
lazy_max_pages().  Avoiding upfront kernel mappings under CONFIG_IOMMU_DMA
requires dma_alloc_noncontiguous() with on-demand vmap().

[ ... ]

> @@ -450,86 +247,32 @@ struct sg_table *rockchip_gem_prime_get_sg_table(st=
ruct drm_gem_object *obj)

[ ... ]

>  struct drm_gem_object *
>  rockchip_gem_prime_import_sg_table(struct drm_device *drm,
>  				   struct dma_buf_attachment *attach,
>  				   struct sg_table *sg)
>  {
> -	struct rockchip_drm_private *private =3D drm->dev_private;
>  	struct rockchip_gem_object *rk_obj;
> -	int ret;
> +
> +	if (drm_prime_get_contiguous_size(sg) < attach->dmabuf->size) {
> +		DRM_ERROR("buffer chunks must be mapped contiguously\n");
> +		return ERR_PTR(-EINVAL);
> +	}

[Severity: High]
Can PRIME dma-buf imports larger than 64 KiB fail with -EINVAL here on
32-bit ARM because dma_set_max_seg_size() is never called on the VOP DMA
device?

Neither Rockchip DRM nor rockchip-iommu configures max_segment_size on
private->iommu_dev, leaving dma_get_max_seg_size() at the default 64 KiB.
On 32-bit ARM (CONFIG_ARM_DMA_USE_IOMMU), arm_iommu_map_sg() splits
multi-entry scatterlists at 64 KiB and allocates each chunk with a separate
first-fit __alloc_iova() call, so an alignment hole or freed-buffer gap in
IOVA space yields non-contiguous chunks that fail this check and break
zero-copy GPU or video imports.

On 64-bit ARM (CONFIG_IOMMU_DMA), keeping the 64 KiB default also prevents
__finalise_sg() from coalescing output segments above 64 KiB and triggers
CONFIG_DMA_API_DEBUG warnings on imported segments longer than 64 KiB.
Calling dma_set_max_seg_size(private->iommu_dev, UINT_MAX) (as in
mtk_drm_drv.c and exynos_drm_dma.c) avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210020651.167-=
1-kernel@airkyi.com?part=3D1
