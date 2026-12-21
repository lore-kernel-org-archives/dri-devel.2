Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F44F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3I492ay
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75FA810E94D;
	Mon, 21 Dec 2026 12:38:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89F0310E94D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:38:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C87B460D96;
 Mon, 21 Dec 2026 12:38:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3E31F000DA;
 Mon, 21 Dec 2026 12:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856712;
 bh=yVe47NscryrHkaYSpJkhRGzUql9rL+GL45J5Igozsfc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=e3I492ayvdRVJWlnioj8eKgLyS16zN7JjJA9Ls/msefjGjpLRjhQs34Rw5ewkGl+2
 40oqb4NTt1JfB/2Ke1W2ffkVI0ul5CSh+tYeJGSa6oUAV5n6HFjq81uJjixwXJtSkg
 6/b+5Z9qgdMBZm4k360AWdgo1whSyYtfkDgaZ2AllnFMA1qitzN1q+rPFUAbplslSR
 cQegd1j/8KReIa4WxDGdsk1HFTalm+r1OkacPSdgjaCDnwBfBFqJBY2ONCvkiZhM/n
 2AlhUaHAg0CC5NE9x64YE8ZTERkJ1bCm/6ZizW8ce4Be73vuxw0kJS7JsE/4TO3+Lj
 jLGQWya7nieFQ==
Message-ID: <sashiko-outbox-281634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page
 tables below 4 GiB
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221115702.99742-10-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
 <20261221115702.99742-10-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:38:32 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iommu: rockchip: GFP_DMA32 without ZONE_DMA32 triggers
  SWIOTLB PT corruption
- [Medium] iommu: rockchip: 40-bit rk_mk_pte_v2 conflicts with RK3568
  32-bit PA limit
- [Low] iommu: rockchip: undocumented rockchip,rk3568-npu-iommu DT
  compatible
- [Low] iommu: rockchip: redundant RK3576/RK3588 match entries and stale
  comment
- [Low] iommu: rockchip: inaccurate Fixes: 2a7e6400f72b trailer and
  backport hazard
--

commit 0a08737ab51c63b86579da182dbbf2370ed383c6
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
Should the Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all
available memory for IOMMU v2") tag be dropped here?

This patch adds a new compatible rather than fixing rockchip,rk3568-iommu,
and adding a second rk_iommu_ops on RK3568 depends on per-device
iommu->rk_ops from 414cb6f3ac62 ("iommu/rockchip: Drop global rk_ops in
favor of per-device ops").  Backporting this to earlier kernels would hit
WARN_ON(rk_ops !=3D ops) and fail rk_iommu_probe() with -EINVAL when both
compatibles probe on RK3568.

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 1fa3110b142ad..0f982923db82a 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1370,13 +1370,47 @@ static struct rk_iommu_ops iommu_data_ops_v2 =3D {
>  	.gfp_flags =3D 0,
>  };
> =20
> +/*
> + * RK3568 NPU/ISP MMU (v1.0 revision): the page walkers fetch the DTE/PT
> + * through a 32-bit bus, so the page tables must live below 4 GiB
> + * (GFP_DMA32) and the DMA mask is kept at 32 bits for the same reason.
> + * The PTEs themselves can still carry a 40-bit PA (see rk_mk_pte_v2).
> + * The v2 MMUs (rockchip,rk3568-iommu, e.g. VOP/VPU) support 40-bit
> + * DTE/PT and stay on the plain v2 ops.
> + */
> +static const struct rk_iommu_ops iommu_data_ops_v2_rk3568_npu =3D {
> +	.pt_address =3D &rk_dte_pt_address_v2,
> +	.mk_dtentries =3D &rk_mk_dte_v2,
> +	.mk_ptentries =3D &rk_mk_pte_v2,

[Severity: Medium]
Can the RK3568 NPU/ISP v1.0 MMU really translate 40-bit physical addresses
in PTEs?

Earlier in this series, commit "accel: rocket: Keep GEM buffer pages below
4 GiB" notes in rocket_ioctl_create_bo() that the RK3568 NPU truncates
physical addresses above 4 GiB when fetching through the IOMMU.

Neither __iommu_map_domain_pgtbl() nor rk_iommu_map_iova() rejects physical
addresses above 4 GiB, so rk_mk_pte_v2() encodes PA bits 39:32 into PTE
bits 11:4 (reserved/cache flags on v1.0).  A client mapping pages above
4 GiB, such as rkisp1, could silently alias DMA into the lower 4 GiB.

If the hardware is limited to 32-bit physical addresses, rk_iommu_map_iova()
should reject paddr >=3D 4 GiB and the comment should match rocket_gem.c.

> +	.dma_bit_mask =3D DMA_BIT_MASK(32),
> +	.gfp_flags =3D GFP_DMA32,
> +};

[Severity: Medium]
Can setting GFP_DMA32 with DMA_BIT_MASK(32) corrupt SWIOTLB and wipe out
page tables when CONFIG_ZONE_DMA32 is disabled?

Without CONFIG_ZONE_DMA32, GFP_DMA32 falls back to ZONE_NORMAL, so
rk_dte_get_page_table() allocates page_table above 4 GiB and
dma_map_single() bounces it through SWIOTLB.  rk_dte_get_page_table() then
discards page_table and returns phys_to_virt(pt_dma).

When rk_iommu_map_iova() writes PTEs into that bounce buffer and calls
rk_table_flush(), swiotlb_bounce() overwrites them from the zeroed original
page.  On teardown, rk_iommu_domain_free() calls iommu_free_pages() on the
SWIOTLB buffer address and leaks the original page_table.

Falling back to GFP_DMA when CONFIG_ZONE_DMA32 is disabled (as done in
commit "accel: rocket: Keep GEM buffer pages below 4 GiB") would keep
allocations below 4 GiB.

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
Are the explicit rockchip,rk3576-iommu and rockchip,rk3588-iommu entries
needed here?

Both point to iommu_data_ops_v2 just like their rockchip,rk3568-iommu
fallback, and neither SoC matches rockchip,rk3568-npu-iommu.  The comment
and commit message claim these entries are needed to keep RK3576/RK3588 on
plain v2 ops, which contradicts the match table.

> +	{	.compatible =3D "rockchip,rk3568-npu-iommu",
> +		.data =3D &iommu_data_ops_v2_rk3568_npu,
> +	},

[Severity: Low]
Should rockchip,rk3568-npu-iommu be documented in
Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml?

Without a binding update, checkpatch warns on the undocumented compatible
and any DTS using it will fail dtbs_check.  The binding should also clarify
whether it must stand alone (falling back to rockchip,rk3568-iommu would
fault on older kernels) and whether it covers the ISP MMU too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115702.9974=
2-1-midgy971@gmail.com?part=3D9
