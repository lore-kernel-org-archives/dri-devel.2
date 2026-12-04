Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDE0606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV8iqo6a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33E2310E1A3;
	Fri,  4 Dec 2026 06:48:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F111710E1A3
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:48:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C9D5E443FD;
 Fri,  4 Dec 2026 06:48:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2B11F00934;
 Fri,  4 Dec 2026 06:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796366915;
 bh=18mCg6V7rhfRyLe7GIsrs31cS1lJg6nQLam+lIxG36c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AV8iqo6aOLp69SYuFvedCFDLEOusoJH3gNBpvEKL0vzrI58rKc9Fu9PTw3OjocU3M
 dWQVVaV16AuyVSyAG+GXXyI7/2bGMkOJSGLgHQOSzIo/oYBFjpE+KlskWOf/kIdKZ9
 WsNFDYFguaTxC5TmiDKBLNlR/AiZazwnlwHFSxLRxt+GTDuR4LFrx5AxK5aooSheoS
 ZVWgy140ibXHK3Q4KH61/LUCCuve6TOeRWPRMxRkhxQsbcyBZ3rlVDaqi0bxXW1rAT
 qodnRTczN5b7cA8K6jHD9nZWU60IYPdPH/Svv/7q2Z1rlNXaflTBZGVhCPkMcerKUF
 URESgQM+gaJ6w==
Message-ID: <sashiko-outbox-249247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] drm/rockchip: Map the reserved regions 1:1 in
 the DRM IOMMU domain
To: "Francesco Saverio Pavone" <pavone.lawyer@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <43f9ba0b26794fc58762d4e3188796fbf92becd2.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
 <43f9ba0b26794fc58762d4e3188796fbf92becd2.1796334467.git.pavone.lawyer@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:48:35 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/rockchip: rockchip_drm_collect_resv_regions() ignores
  IOMMU_RESV_RESERVED
--

commit 7e781ea37d24b597e54bf98cdf417ce94c06861d
Author: Francesco Saverio Pavone <pavone.lawyer@gmail.com>

drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain

This commit collects direct-mapped IOMMU reserved regions from bound VOP
devices, maps them 1:1 in the DRM IOMMU domain, and reserves their IOVA
ranges in private->mm.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/dr=
m/rockchip/rockchip_drm_drv.c
> index ba417f7e9e474..aed22787c05e2 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
> @@ -88,6 +88,121 @@ void rockchip_drm_dma_detach_device(struct drm_device=
 *drm_dev,

[ ... ]

> +static void rockchip_drm_collect_resv_regions(struct drm_device *drm_dev,
> +					      struct device *dev)
> +{
> +	struct rockchip_drm_private *private =3D drm_dev->dev_private;
> +	struct iommu_resv_region *region;
> +	struct rockchip_drm_resv *resv;
> +	LIST_HEAD(regions);
> +
> +	iommu_get_resv_regions(dev, &regions);
> +
> +	list_for_each_entry(region, &regions, list) {
> +		if (region->type !=3D IOMMU_RESV_DIRECT &&
> +		    region->type !=3D IOMMU_RESV_DIRECT_RELAXABLE)
> +			continue;

[Severity: Medium]
Should rockchip_drm_collect_resv_regions() also record IOMMU_RESV_RESERVED
regions instead of skipping them?

Commit "iommu/rockchip: Report the reserved regions from the devicetree"
wires of_iommu_get_resv_regions() into rk_iommu_ops, which emits
IOMMU_RESV_RESERVED for an iommu-addresses memory-region without a reg
property.  Dropping those regions leaves them unreserved in private->mm,
so rockchip_gem_iommu_map() can allocate and map GEM buffer IOVAs inside
ranges that the IOMMU API contract forbids mapping.

Reserving IOMMU_RESV_RESERVED ranges in private->mm (and removing them on
teardown) without calling iommu_map() or iommu_unmap() would avoid handing
out those IOVAs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796334467.gi=
t.pavone.lawyer@gmail.com?part=3D3
