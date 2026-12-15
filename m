Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A651606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoNSju/6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6552910FDA7;
	Tue, 15 Dec 2026 11:02:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F0F910E1FB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:02:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4937143C8C;
 Tue, 15 Dec 2026 11:02:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7A01F00936;
 Tue, 15 Dec 2026 11:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332527;
 bh=HO8W/aj7BCR75RSJTaSsfTe33S08f8Hv0kuRQnsXNS0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JoNSju/69GLIWhltZe1c49CPdNOqvldSigArW6G0yP6aFBmenN692RUOH7IqM3Ej7
 wXRTrZctFju0skg0MxuNYPxsoYbzE+n0QReaP/wk5r5U2dIA5Kv5GtTsoiAFgErRXl
 ERYDGHBNanmxL9BsPYQ8JT9y2vJv+IkI/ZfkxHvBUS0Xc6XsUB1hQi2dNAVLx9/z/I
 7IenejQ6ZXzY+vf8N0qZNOfA4Ul1otaI3m1R1QKBEJRhhCsqOsqUPLVbt/O0pQmDwC
 BsW+2ksikM/7CSsS4Ly99XnCRMWY64kB+EsB9Yub1jG8EC0+lK4EO/aMBpbyJVO2r/
 x6txWS6/ZnqVA==
Message-ID: <sashiko-outbox-270446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568
 v2 IOMMUs
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-15-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-15-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:02:06 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/rockchip: rk_iommu_probe() misses RK3566 and bypasses
  DT match table
- [Low] iommu/rockchip: missing Fixes trailer for commit 2a7e6400f72b
--

commit 5ac96659f89aeed46b321b67a35cadda3cd71aad
Author: Midgy BALON <midgy971@gmail.com>

> iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs
>
> The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
> v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
> above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
> fetch the DTE, so the first translation faults (BUS_ERROR). Select
> 32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.
>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
This fixes a regression on >4 GiB boards introduced when GFP_DMA32 was
removed from iommu_data_ops_v2.  Should this include:

  Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available=
 memory for IOMMU v2")

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 45d78fca6758a..ea9c2aba5901b 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c

[ ... ]

> @@ -1253,6 +1256,13 @@ static int rk_iommu_probe(struct platform_device *=
pdev)
>  	iommu->num_mmu =3D 0;
> =20
>  	iommu->rk_ops =3D of_device_get_match_data(dev);
> +
> +	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
> +	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
> +	if (iommu->rk_ops =3D=3D &iommu_data_ops_v2 &&
> +	    of_machine_is_compatible("rockchip,rk3568"))
> +		iommu->rk_ops =3D &iommu_data_ops_v2_rk3568;
> +
>  	if (!iommu->rk_ops)
>  		return -ENOENT;

[Severity: Medium]
Does checking of_machine_is_compatible("rockchip,rk3568") miss RK3566
boards?

rk3566-base.dtsi includes the "rockchip,rk3568-iommu" nodes from
rk356x-base.dtsi but sets the root compatible to "rockchip,rk3566".  On
>4 GiB RK3566 boards, rk_iommu_probe() keeps iommu_data_ops_v2 and page
tables allocated above 4 GiB still fault with BUS_ERROR.

The DT binding and RK3576/RK3588 dtsi files already list
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" before the
"rockchip,rk3568-iommu" fallback.  Could rk_iommu_dt_ids match those to
iommu_data_ops_v2 and "rockchip,rk3568-iommu" to iommu_data_ops_v2_rk3568?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D14
