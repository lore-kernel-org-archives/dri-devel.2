Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A54D606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAi5z8il
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB3BA10EFE7;
	Tue, 22 Dec 2026 14:05:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABECF10FB0D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:05:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 30DF8605F5;
 Tue, 22 Dec 2026 14:05:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B581F000D9;
 Tue, 22 Dec 2026 14:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797948320;
 bh=vdfGCh++H/gzbrTfT2qojPibGXnhEL2DvvmUvhsBONs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lAi5z8ilmkVJukmmZ871mcT/Pv1T7tQv+NDY/e6AlT1rj5frgG6xKdiMk2/XZ8MGP
 4VPQQ7mCXGVr5fvVBgMGsJ7NddUsHixnIqAHzRX8GSALKULQudc93mb9AiCuyXnnzg
 XwkQFwX+PDs92/StnFO0HG8zqGMR7sEUf4z+BHXZOCPxP9BVrAvdiqwTimAyQVocO8
 VqOo3+jicQxoQproQPRxFAhhP0E4OtLZnnoEdVPPxQgQNylIzBY4eP8sxI1+NhLp2E
 e0pOhwZYym2K/8zY+IPhUHtVJKDv7t8HTCM+R2CsGi4u65XB4KR9LfukfQDmlmgBNu
 DJaIST2+1c5KA==
Message-ID: <sashiko-outbox-284441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 08/08] iommu: rockchip: Keep RK3568 NPU IOMMU page
 tables below 4 GiB
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222134433.120031-9-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
 <20261222134433.120031-9-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:05:20 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] iommu/rockchip: wrong Fixes tag creates stable backport hazard
- [Low] iommu/rockchip: comment contradicts redundant rk3576/rk3588
  match entries
- [Low] iommu/rockchip: undocumented rockchip,rk3568-npu-iommu DT
  compatible
--

commit 1a659755cc7088d6e146064da9e0b72cd91b03c0
Author: Midgy BALON <midgy971@gmail.com>

> iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
>
> On RK3568 only the NPU and ISP MMUs (an earlier v1.0 revision, DT
> compatible rockchip,rk3568-npu-iommu) have page walkers that fetch the
> DTE/PT through a 32-bit bus, so their page tables must live below
> 4 GiB; with the generic v2 ops (no GFP_DMA32) they are allocated above
> 4 GiB on boards with more than 4 GiB of RAM and the first translation
> faults (BUS_ERROR).  The PTEs can still carry a 40-bit PA, so only the
> table allocation and the DMA mask need constraining.
>
> The v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU, ...) support 40-bit
> DTE/PT addresses and keep working above 4 GiB (verified with Fluster
> video decode on an 8 GiB RK3568, per Jonas Karlman; confirmed by Chaoyi
> Chen @ Rockchip), so rockchip,rk3568-iommu stays on the plain v2 ops.
>
> Select the ops through the match table instead of overriding them in
> probe: the RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a
> fallback compatible, so an of_device_is_compatible() check in probe
> would downgrade those SoCs too.  List "rockchip,rk3576-iommu",
> "rockchip,rk3588-iommu" and "rockchip,rk3568-iommu" explicitly (plain
> v2 ops) alongside the new "rockchip,rk3568-npu-iommu" (GFP_DMA32 and a
> 32-bit DMA mask): of_match_device() picks the highest-specificity
> compatible, so each IOMMU revision gets the right ops.
>
> Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available=
 memory for IOMMU v2")
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
Should the Fixes tag be dropped?

Commit 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available
memory for IOMMU v2") changed iommu_data_ops_v2, which stays unchanged
here while a new rockchip,rk3568-npu-iommu compatible is added.

Coexisting ops tables on one SoC also depend on 414cb6f3ac62
("iommu/rockchip: Drop global rk_ops in favor of per-device ops").
Backporting this to earlier stable trees would hit WARN_ON(rk_ops !=3D ops)
in rk_iommu_probe() and fail probe with -EINVAL.

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 1fa3110b142ad..0f982923db82a 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c

[ ... ]

>  static const struct of_device_id rk_iommu_dt_ids[] =3D {
>  	{	.compatible =3D "rockchip,iommu",
>  		.data =3D &iommu_data_ops_v1,
>  	},
> +	/*
> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
> +	 * compatible.  of_match_device() picks the highest-specificity
> +	 * match, so listing the SoC-specific compatibles explicitly keeps
> +	 * them (and rockchip,rk3568-iommu itself, the v2 revision used by
> +	 * VOP/VPU/...) on the plain v2 ops.  Only the NPU/ISP MMUs
> +	 * (rockchip,rk3568-npu-iommu, v1.0 revision) have the 32-bit
> +	 * DTE/PT fetch limit and get the constrained ops.
> +	 */
> +	{	.compatible =3D "rockchip,rk3576-iommu",
> +		.data =3D &iommu_data_ops_v2,
> +	},
> +	{	.compatible =3D "rockchip,rk3588-iommu",
> +		.data =3D &iommu_data_ops_v2,
> +	},
>  	{	.compatible =3D "rockchip,rk3568-iommu",
>  		.data =3D &iommu_data_ops_v2,
>  	},

[Severity: Low]
Are the rockchip,rk3576-iommu and rockchip,rk3588-iommu entries needed?

All three entries map to iommu_data_ops_v2, and RK3576/RK3588 DT nodes
already fall back to rockchip,rk3568-iommu, so neither SoC would be
downgraded without explicit entries.  Dropping the redundant entries and
updating the comment and commit message would keep them consistent.

> +	{	.compatible =3D "rockchip,rk3568-npu-iommu",
> +		.data =3D &iommu_data_ops_v2_rk3568_npu,
> +	},

[Severity: Low]
Is rockchip,rk3568-npu-iommu missing from
Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml?

Adding an undocumented compatible triggers checkpatch warnings and
dtbs_check failures for any DTS node using it.  Documenting it in the
binding would also specify whether it must be standalone rather than
falling back to rockchip,rk3568-iommu on older kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134433.1200=
31-1-midgy971@gmail.com?part=3D8
