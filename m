Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7808B606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th8lCZl7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDCA610E9F5;
	Tue, 22 Dec 2026 12:59:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3AED10E9F5
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:59:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6C83744E42;
 Tue, 22 Dec 2026 12:59:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DD1A1F000D9;
 Tue, 22 Dec 2026 12:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797944361;
 bh=CM5/Hin8HwaRN7oiQOQKie3FcuROXTzc/5CJPpZNTSU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Th8lCZl76G4ViVYvVCzG/6dMAoJcx+65ztiJgD3m7Tz1XdZYhzAr8MPOBCT7sTxUm
 UZ4LOY0pGWusBHaW6ezKHGkstiQe8Bxe69e9GGFMOYaZvwGvy7lf7l+RjPeIVm/T07
 QJIXY8nqTuSZQGdHKXIM7BDNei+ikxqE17oOzlgCIdGbeS0Muh7TF1kcaTNH+6GX8n
 5D1vh4on4LtbIQaN0hUSwTgSdB1suUh6NPezAtH3LtsM1qUGbFQhg3Q0+g9Rh2kMxX
 5yQ8EnDHqICeVTXGE8roK4Pwakx/tU7+py6fPJa28Wct2VE1NgFfdGoJn2aoDOjN0S
 3hL3u5zjmDrrQ==
Message-ID: <sashiko-outbox-284332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page
 tables below 4 GiB
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222123341.89205-10-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
 <20261222123341.89205-10-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:59:20 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iommu: rockchip: GFP_DMA32 without ZONE_DMA32 causes SWIOTLB
  PT corruption
- [Medium] iommu: rockchip: 40-bit rk_mk_pte_v2() conflicts with RK3568
  32-bit PA limit
- [Low] iommu: rockchip: undocumented rockchip,rk3568-npu-iommu DT
  compatible
- [Low] iommu: rockchip: inaccurate Fixes: 2a7e6400f72b trailer and
  backport hazard
- [Low] iommu: rockchip: redundant RK3576/RK3588 match entries and stale
  rationale
--

commit b5026c767142f168718b22d858138af41915455f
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
Should this carry Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables fr=
om
all available memory for IOMMU v2")?

That commit only changed iommu_data_ops_v2 for rockchip,rk3568-iommu, which
this patch leaves untouched while adding a new compatible.  More importantl=
y,
probing two different rk_iommu_ops on the same SoC depends on per-device
iommu->rk_ops from 414cb6f3ac62 ("iommu/rockchip: Drop global rk_ops in fav=
or
of per-device ops"); backporting this to older kernels triggers
WARN_ON(rk_ops !=3D ops) and fails probe with -EINVAL.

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
Can rk_mk_pte_v2() silently alias DMA above 4 GiB into low memory here?

The comment claims these PTEs can carry a 40-bit PA, contradicting commit
"accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs" in
this series, which states that RK3568 NPU fetches through the IOMMU truncate
physical addresses above 4 GiB.

Neither __iommu_map_domain_pgtbl() nor rk_iommu_map_iova() rejects
paddr >=3D 4 GiB, and dma-iommu clients such as the RK3568 ISP allocate pag=
es
above 4 GiB via __iommu_dma_alloc_pages().  If the v1.0 MMU or its 32-bit
bus drops the upper bits, those mappings alias into low 4 GiB memory.

Should rk_iommu_map_iova() reject physical addresses above 4 GiB here, and
the comment be reconciled with rocket_gem.c?

> +	.dma_bit_mask =3D DMA_BIT_MASK(32),
> +	.gfp_flags =3D GFP_DMA32,
> +};

[Severity: Medium]
Can hardcoding GFP_DMA32 with a 32-bit DMA mask corrupt page tables when
CONFIG_ZONE_DMA32 is disabled (or under swiotlb=3Dforce)?

Without CONFIG_ZONE_DMA32, GFP_DMA32 falls back to ZONE_NORMAL and
rk_dte_get_page_table() can allocate a page table above 4 GiB.  Because
dma_bit_mask is 32 bits, dma_map_single() bounces it through swiotlb_map()
and returns a bounce slot address instead of virt_to_phys(page_table).

rk_dte_get_page_table() then stores that slot in the DTE and returns its
virtual address.  rk_table_flush() syncs from the untouched zeroed original
page and wipes out the PTEs, and rk_iommu_domain_free() later passes the
SWIOTLB slot address to iommu_free_pages(), leaking the original page.

Falling back to GFP_DMA when ZONE_DMA32 is absent (as in rocket_gem.c) or
requiring ZONE_DMA32 would avoid bouncing page tables through SWIOTLB.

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
Are the rockchip,rk3576-iommu and rockchip,rk3588-iommu entries redundant
here?

Both map to iommu_data_ops_v2, which is already what rockchip,rk3568-iommu
selects.  Since all in-tree RK3576 and RK3588 IOMMU nodes fall back to
rockchip,rk3568-iommu (and none list rockchip,rk3568-npu-iommu), they
already get iommu_data_ops_v2 without these entries or the comment rational=
e.

> +	{	.compatible =3D "rockchip,rk3568-npu-iommu",
> +		.data =3D &iommu_data_ops_v2_rk3568_npu,
> +	},

[Severity: Low]
Should rockchip,rk3568-npu-iommu be documented in
Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml?

That binding only allows rockchip,iommu, rockchip,rk3568-iommu, and
rockchip,rk3576/rk3588-iommu with a rockchip,rk3568-iommu fallback, so any
DTS using this string will fail dtbs_check.

Documenting it would also clarify whether rockchip,rk3568-npu-iommu must
stand alone without a rockchip,rk3568-iommu fallback and whether it covers
the ISP MMU as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123341.8920=
5-1-midgy971@gmail.com?part=3D9
