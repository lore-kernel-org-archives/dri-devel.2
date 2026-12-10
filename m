Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0028C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oh6yk5u+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 667CC10E14D;
	Thu, 10 Dec 2026 02:39:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59F5910E14D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:39:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 12A1643AFA;
 Thu, 10 Dec 2026 02:39:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1601F00A06;
 Thu, 10 Dec 2026 02:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796870351;
 bh=CPEvs5fm0WPDSEBPSLXjYrzgb4GFFmtjnYG0NQCC2q8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Oh6yk5u+oU+EJAoOq54nwPUiT3BkW8hnJrb7jcu8q3T0aJQDixx/pqKPGbRKtF2Q8
 QVqUWjsxXKMDAHv1uFCxrlyUItI0f9OlUdhgoafpwh1lOTS4h68bAr3n0P03BTr9TP
 ArELaxmkhmqIKtxBX+haUX3cw6gUBEJRzKv2pqyDEBaBkZJjNeP2SIdZb6wxJhwsxM
 It5xwcWHWfJKUuTHDy7cj/upY6waDhSmDx2flfF3q0xJTBqB1R1tHnzK9M5TAKaiAr
 7pM78+jv88DMdcXM0itMZg1HxlVEnHAy8DozVdJl53LOstuqBnobT86u9GX6TYSy8n
 GErnzUHf8B5wg==
Message-ID: <sashiko-outbox-259997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] drm/rockchip: vop2: Restore DMA domain after
 the AXI reset
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210020651.167-4-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
 <20261210020651.167-4-kernel@airkyi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:39:10 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/rockchip: leak of empty_domain on vop2 and component bind
  failure paths
- [Medium] drm/rockchip: rockchip_iommu_cleanup() skips empty_domain
  when domain is NULL
- [Medium] drm/rockchip: vop2_disable() skips AXI reset and desyncs
  IOMMU on detach error
- [Medium] drm/rockchip: rockchip_drm_dma_attach_device() hides IOMMU
  re-attach failures
- [Low] drm/rockchip: vop2 unconditionally switches IOMMU domain when
  axi_rst is NULL
--

commit 7d019421944f2a0caf157d7e286357f2ee4f75ec
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/rockchip: vop2: Restore DMA domain after the AXI reset

This commit introduces a per-device empty IOMMU paging domain and switches
the VOP2 device to it before asserting the AXI reset in vop2_disable() and
vop2_bind(), then switches back to the default DMA domain in vop2_enable()
and after the bind-time reset.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/dr=
m/rockchip/rockchip_drm_drv.c
> index 31a55f1339655..fdbda6f5a118d 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
> @@ -39,41 +39,80 @@ static const struct drm_driver rockchip_drm_driver;

[ ... ]

>  int rockchip_drm_dma_attach_device(struct drm_device *drm_dev,
>  				   struct device *dev)
>  {
>  	struct rockchip_drm_private *private =3D drm_dev->dev_private;
> -	int ret;
> +	struct rockchip_drm_dma_device *dma_dev;
> =20
> -	if (!private->domain)
> -		return 0;
> +	dma_dev =3D rockchip_drm_dma_device_find(private, dev);
> +	if (dma_dev && dma_dev->empty_domain &&
> +	    iommu_get_domain_for_dev(dev) =3D=3D dma_dev->empty_domain)
> +		iommu_detach_device(dma_dev->empty_domain, dev);
> =20
> -	ret =3D iommu_attach_device(private->domain, dev);
> -	if (ret) {
> -		DRM_DEV_ERROR(dev, "Failed to attach iommu device\n");
> -		return ret;
> -	}
> +	if (!private->domain ||
> +	    iommu_get_domain_for_dev(dev) =3D=3D private->domain)
> +		return 0;
> =20
> -	return 0;
> +	return iommu_attach_device(private->domain, dev);
>  }

[Severity: Medium]
Can this hide IOMMU re-attach failures when vop2_enable() restores
private->domain?

iommu_detach_device() switches the group back to group->default_domain via
__iommu_group_set_domain_nofail() with IOMMU_SET_DOMAIN_MUST_SUCCEED.  If
rk_iommu_enable() fails during that transition, rk_iommu_attach_device()
falls back to rk_identity_domain (paging disabled), while the IOMMU core
still updates group->domain to default_domain and drops the error.

Since private->domain is group->default_domain, iommu_get_domain_for_dev()
then matches private->domain and rockchip_drm_dma_attach_device() returns 0,
letting vop2_enable() start scanout with IOMMU translation disabled.

[ ... ]

> +	/* Try to alloc a empty paging domain */
> +	if (!dma_dev->empty_domain &&
> +	    domain->type !=3D IOMMU_DOMAIN_IDENTITY) {
> +		dma_dev->empty_domain =3D iommu_paging_domain_alloc(dev);
> +		if (IS_ERR(dma_dev->empty_domain)) {
> +			int ret =3D PTR_ERR(dma_dev->empty_domain);
> +
> +			dma_dev->empty_domain =3D NULL;
> +			return ret;
> +		}
> +	}
> +
> +	if (iommu_get_domain_for_dev(dev) =3D=3D domain)
> +		iommu_detach_device(domain, dev);
> =20
> -	iommu_detach_device(private->domain, dev);
> +	if (dma_dev->empty_domain)
> +		return iommu_attach_device(dma_dev->empty_domain, dev);

[Severity: Medium]
Will dma_dev->empty_domain leak when vop2_bind() or a later component bind
fails or returns -EPROBE_DEFER?

vop2_bind() now calls rockchip_drm_dma_init_device() and
rockchip_drm_dma_detach_device() before fallible steps like
rockchip_rgb_init() and subsequent encoder binds in component_bind_all().
Because empty_domain is only freed in rockchip_iommu_cleanup(), any failure
in iommu_attach_device(), vop2_bind(), component_bind_all(), or
rockchip_drm_init_iommu() skips cleanup and leaks the paging domain.

In addition, if vop2_bind() fails after rockchip_drm_dma_init_device(),
component_bind() releases the parent devres group and frees dma_dev while
leaving dma_dev->list linked on private->iommu_devs.  Registering a
devm_add_action_or_reset() callback to unlink dma_dev and detach/free
empty_domain would handle both.

[ ... ]

> @@ -155,10 +194,20 @@ static void rockchip_iommu_cleanup(struct drm_devic=
e *drm_dev)
>  		return;
> =20
>  	list_for_each_entry_reverse(dma_dev, &private->iommu_devs, list) {
> -		if (dma_dev->attached &&
> +		if (dma_dev->empty_domain &&
> +		    iommu_get_domain_for_dev(dma_dev->dev) =3D=3D dma_dev->empty_domai=
n)
> +			iommu_detach_device(dma_dev->empty_domain, dma_dev->dev);
> +
> +		if (dma_dev->attached && private->domain &&
>  		    iommu_get_domain_for_dev(dma_dev->dev) =3D=3D private->domain)
>  			iommu_detach_device(private->domain, dma_dev->dev);
> +
>  		dma_dev->attached =3D false;
> +
> +		if (dma_dev->empty_domain) {
> +			iommu_domain_free(dma_dev->empty_domain);
> +			dma_dev->empty_domain =3D NULL;
> +		}
>  	}

[Severity: Medium]
Does the early "if (!private->domain) return;" at the top of
rockchip_iommu_cleanup() prevent detaching and freeing dma_dev->empty_domai=
n?

Because rockchip_drm_dma_detach_device() falls back to
iommu_get_domain_for_dev() when private->domain is NULL, empty_domain can be
allocated in vop2_bind() even if private->domain stays NULL (for example,
when another VOP lacks an IOMMU and sets private->iommu_dev to
ERR_PTR(-ENODEV)).  On unbind, the early return skips the loop, leaking
empty_domain, leaving the device attached to it, and making the new
private->domain check inside the loop unreachable.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 429cb957aa58f..68d548f93ada6 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c

[ ... ]

> @@ -973,9 +971,17 @@ static int vop2_enable(struct vop2 *vop2)
> =20
>  static void vop2_disable(struct vop2 *vop2)
>  {
> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> +	int ret;
> =20
> -	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> +	/*
> +	 * The AXI reset also resets the IOMMU. Switch to an empty domain first
> +	 * so that no stale DMA translations are used after the reset.
> +	 */
> +	ret =3D rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> +	if (ret)
> +		drm_err(vop2->drm, "failed to attach empty IOMMU domain: %d\n", ret);
> +	else
> +		vop2_reset_assert_deassert(vop2, vop2->axi_rst);

[Severity: Medium]
If the VOP MMU or AXI bus is already wedged, won't attaching empty_domain
before the AXI reset fail and leave the IOMMU desynchronized?

When rk_iommu_enable() fails during iommu_attach_device(empty_domain, dev),
rk_iommu_attach_device() leaves iommu->domain set to rk_identity_domain
(paging disabled), while __iommu_group_set_domain_internal() leaves
group->domain pointing to private->domain for a single-device group.

Because the else branch skips vop2_reset_assert_deassert(), the hardware is
not recovered.  On the next vop2_enable(), rk_iommu_resume() sees
rk_identity_domain and returns 0, and rockchip_drm_dma_attach_device() sees
group->domain =3D=3D private->domain and returns 0, so VOP2 scans out using
IOVAs with IOMMU translation disabled.

[ ... ]

> @@ -2985,7 +2991,15 @@ static int vop2_bind(struct device *dev, struct de=
vice *master, void *data)
>  		return dev_err_probe(drm->dev, PTR_ERR(vop2->axi_rst),
>  				     "failed to get axi reset\n");
> =20
> +	ret =3D rockchip_drm_dma_init_device(vop2->drm, vop2->dev);
> +	if (ret)
> +		return ret;
> +	ret =3D rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> +	if (ret)
> +		return dev_err_probe(vop2->dev, ret,
> +				     "failed to switch to empty IOMMU domain\n");
>  	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> +	rockchip_drm_dma_attach_device(vop2->drm, vop2->dev);

[Severity: Low]
Should the empty-domain switching in vop2_bind(), vop2_disable(), and
vop2_enable() be skipped when vop2->axi_rst is NULL?

vop2->axi_rst is optional and vop2_reset_assert_deassert() is a no-op when
it is absent, which is the case on RK3566, RK3568, RK3576, and current
upstream RK3588 device trees.  Without guarding on vop2->axi_rst, those
platforms allocate an unused paging domain and run extra IOMMU
disable/enable cycles on every display power transition even though no AXI
reset occurs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210020651.167-=
1-kernel@airkyi.com?part=3D3
