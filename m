Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CF9606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUO6rjtR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D0F41125AC;
	Wed, 16 Dec 2026 08:46:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 586011125AC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:46:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3DEBA405E8;
 Wed, 16 Dec 2026 08:46:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB091F01566;
 Wed, 16 Dec 2026 08:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410792;
 bh=1wzAPfSRYCKG62Q50tI7cb0xuuYc1P10bxaKAvWqFM0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DUO6rjtR8LXnca4Ov2a24f/izH8hHN63GBM3xGGXkPJTGHYgiylNXQqR5H9miauLE
 KlY1tD15rfUfgLqo9VylbK9utVxloGMSzroBNItiJoOlt7BJf1K/t23e0pPi7BZuVB
 zB6D/WtsX7NcnLmUNvOViuWj036mTMT8jUKhZH1Sy9wMw57hWT315XyLpG4a5PAq6G
 mVsfCduX3PPNKpvK3Qn08ipFq++wLnwSVb62WiRfbY0doK2k2C2G/Bez10Lh3qsvW7
 7FXxv9cm29IUxOaEgLY6blD8dJMNI6aJIt00I3Q7pdu0A6keCgB9tbS2iY83kjSUfH
 w5FD9En7jG8Iw==
Message-ID: <sashiko-outbox-272560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB
 on 32-bit NPU SoCs
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-13-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-13-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:46:29 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: unconditional GFP_DMA32 panics or truncates DMA
  if !ZONE_DMA32
--

commit 66316cb6430b83630dba1dd12aa5fa2ff1b3b6d5
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs

This commit constrains the shmem mapping GFP mask to GFP_DMA32 in
rocket_ioctl_create_bo() when the SoC's dma_bits is at most 32, keeping
backing pages below 4 GiB before drm_gem_shmem_get_pages_sgt() faults
them in.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 8f802df3e0f14..5debe675523b5 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -72,6 +74,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, voi=
d *data, struct drm_file *
>  	if (IS_ERR(shmem_obj))
>  		return PTR_ERR(shmem_obj);
> =20
> +	/*
> +	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <=3D 32), the
> +	 * physical pages backing a GEM buffer must stay below 4 GiB:
> +	 * the NPU fetches them through the IOMMU and truncates addresses
> +	 * above 4 GiB.  Constrain the shmem allocation before the pages
> +	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
> +	 * soc_data cached in the DRM device (refcounted, alive while any
> +	 * fd is open) rather than the devm-allocated cores array, which is
> +	 * freed on unbind.  Note that on kernels without ZONE_DMA32 the
> +	 * GFP_DMA32 flag is dropped by the page allocator; arm64 always
> +	 * provides ZONE_DMA32, so this is safe there.
> +	 */
> +	if (to_rocket_device(dev)->soc_data->dma_bits <=3D 32) {
> +		struct address_space *mapping =3D shmem_obj->base.filp->f_mapping;
> +
> +		gfp_t mask =3D mapping_gfp_mask(mapping);
> +
> +		mask =3D (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA=
32;
> +		mapping_set_gfp_mask(mapping, mask);
> +	}

[Severity: Medium]
Can setting GFP_DMA32 unconditionally on shmem_obj->base.filp->f_mapping
panic the kernel when CONFIG_ZONE_DMA32 is disabled?

Contrary to the comment, arm64 allows disabling CONFIG_ZONE_DMA32 under
CONFIG_EXPERT, and DRM_ACCEL_ROCKET does not depend on or select it.
Without CONFIG_ZONE_DMA32, OPT_ZONE_DMA32 maps to ZONE_NORMAL, so shmem
can allocate pages >=3D 4 GiB while __GFP_DMA32 stays in mapping->gfp_mask.

On 4 KiB-page kernels, the subsequent drm_gem_shmem_get_pages_sgt() ->
drm_gem_get_pages() call then hits a BUG_ON() panic:

drivers/gpu/drm/drm_gem.c:drm_gem_get_pages() {
    ...
		BUG_ON(mapping_gfp_constraint(mapping, __GFP_DMA32) &&
				(folio_pfn(folio) >=3D 0x00100000UL));
    ...
}

On 16 KiB or 64 KiB page kernels, PFNs above 4 GiB can stay below
0x00100000UL and bypass that check, silently mapping high physical pages
that the 32-bit NPU AXI master truncates.

Depending on or selecting ZONE_DMA32 in DRM_ACCEL_ROCKET (or falling
back to GFP_DMA when CONFIG_ZONE_DMA is enabled and failing otherwise)
would avoid both outcomes and allow updating the comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D11
