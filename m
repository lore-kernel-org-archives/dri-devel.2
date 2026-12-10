Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0107B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTjMLknz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72C9510E3D6;
	Thu, 10 Dec 2026 02:39:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEC1B10E3D6
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:39:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C09AF61201;
 Thu, 10 Dec 2026 02:39:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680501F0092B;
 Thu, 10 Dec 2026 02:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796870351;
 bh=Doxh5aHMYMs5vjYN085Xlfi1JEIQNMIJ1QFH8bsXpfk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KTjMLknzhpyfmbRMSqWq3mrzoHuXv+ht0//p2L1oe0mK8rEPxAimNNhlDmc2/gCig
 s/xfrCZ2n3DBs1fdud27oxUv4ub3/dzGX/l80SCgy758dhedigLS8ZZfNA9c38BGLe
 fwjn7nXZZvC3lkApio0hN+sOxjyClQFAoIkw5HXHZeLk8nkltV7fMuSa35wVUob3QZ
 sjycrxb42dWVG9RL3EJ+baoMJntpLV2S7IN9RARdR50y4SiXdJ1OOA6L+YlubK7yIc
 LSkslbm+uAmXj5OX11V9jFrOkCwI5WHEfWYgGSteVNrSUWT/ROn9drgy2W85eHmaRN
 MDSozyyXvDynQ==
Message-ID: <sashiko-outbox-259998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] drm/rockchip: vop: Drop
 rockchip_drm_dma_attach/detach_device()
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210020651.167-3-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
 <20261210020651.167-3-kernel@airkyi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:39:11 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/rockchip: rockchip_drm_init_iommu() fails with -EBUSY on
  ARM32 multi-VOP
- [Medium] drm/rockchip: vop_enable() breaks git bisect with -EBUSY at
  parent commit
- [Medium] drm/rockchip: vop_crtc_atomic_disable() uses async
  pm_runtime_put()
--

commit 19982a038e0a7a0ba13e76e94371bd7fe7ad5eb8
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/rockchip: vop: Drop rockchip_drm_dma_attach/detach_device()

This commit removes the rockchip_drm_dma_attach_device() and
rockchip_drm_dma_detach_device() calls from vop_enable() and
vop_crtc_atomic_disable(), relying on runtime PM in the rockchip-iommu
driver to manage the MMU state.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/dr=
m/rockchip/rockchip_drm_vop.c
> index b418545adcf22..033ca366f436b 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> @@ -636,19 +636,6 @@ static int vop_enable(struct drm_crtc *crtc, struct =
drm_crtc_state *old_state)
>  	if (WARN_ON(ret < 0))
>  		goto err_disable_core;
> =20
> -	/*
> -	 * Slave iommu shares power, irq and clock with vop.  It was associated
> -	 * automatically with this master device via common driver code.
> -	 * Now that we have enabled the clock we attach it to the shared drm
> -	 * mapping.
> -	 */
> -	ret =3D rockchip_drm_dma_attach_device(vop->drm_dev, vop->dev);
> -	if (ret) {
> -		DRM_DEV_ERROR(vop->dev,
> -			      "failed to attach dma mapping, %d\n", ret);
> -		goto err_disable_dclk;
> -	}
> -
>  	spin_lock(&vop->reg_lock);
>  	for (i =3D 0; i < vop->len; i +=3D 4)
>  		writel_relaxed(vop->regsbak[i / 4], vop->regs + i);

[Severity: High]
Can relying solely on rockchip_drm_init_iommu() for IOMMU attachment break
32-bit ARM platforms with multiple VOPs (such as RK3288)?

When CONFIG_ARM_DMA_USE_IOMMU is enabled, iommu_get_default_domain_type()
sets each group's default_domain to IOMMU_DOMAIN_IDENTITY, while
arm_setup_iommu_dma_ops() allocates and attaches a separate unmanaged
paging domain per VOP during probe.

Without first detaching and releasing that per-device mapping via
arm_iommu_detach_device() and arm_iommu_release_mapping(),
rockchip_drm_init_iommu() calls iommu_attach_device() for the secondary
VOP, and __iommu_attach_group() returns -EBUSY because group->domain is
neither default_domain nor blocking_domain.  This aborts
rockchip_drm_bind() and breaks display initialization on boot.

[Severity: Medium]
Does splitting this removal out of commit "drm/rockchip: Use the IOMMU
default domain and switch to GEM DMA helpers" break git bisect?

At that preceding commit, rockchip_drm_init_iommu() already attaches
secondary VOPs to private->domain, while rockchip_drm_dma_attach_device()
still unconditionally calls iommu_attach_device(private->domain, dev) from
vop_enable().

On the first CRTC enable for a secondary VOP (such as vopl on RK3399),
__iommu_attach_group() sees group->domain is already a non-default domain
and returns -EBUSY.  Folding this removal into that preceding commit (or
returning early in rockchip_drm_dma_attach_device() when already attached)
would preserve bisectability.

[ ... ]

> @@ -767,11 +752,6 @@ static void vop_crtc_atomic_disable(struct drm_crtc =
*crtc,
> =20
>  	vop->is_enabled =3D false;
> =20
> -	/*
> -	 * vop standby complete, so iommu detach is safe.
> -	 */
> -	rockchip_drm_dma_detach_device(vop->drm_dev, vop->dev);
> -
>  	clk_disable(vop->dclk);
>  	vop_core_clks_disable(vop);
>  	pm_runtime_put(vop->dev);

[Severity: Medium]
Can the asynchronous pm_runtime_put(vop->dev) here leave the VOP power
domain and IOMMU enabled after component unbind?

With rockchip_drm_dma_detach_device() removed, disabling the IOMMU hardware
in rk_iommu_suspend() depends on vop->dev completing runtime suspend.  In
rockchip_drm_unbind(), drm_atomic_helper_shutdown() calls
vop_crtc_atomic_disable(), which queues an async suspend on pm_wq.

Immediately afterwards, the same thread runs component_unbind_all() ->
vop_unbind() -> pm_runtime_disable(dev).  __pm_runtime_barrier() cancels
that pending suspend request instead of running it, leaving vop->dev, its
power domain, and its linked iommu->dev runtime-active with IOMMU paging
enabled while unbound (and rockchip_iommu_cleanup() does not detach the
primary VOP).

Using pm_runtime_put_sync(vop->dev) here would ensure the suspend completes
before vop_unbind().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210020651.167-=
1-kernel@airkyi.com?part=3D2
