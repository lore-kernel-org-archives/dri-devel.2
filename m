Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6488606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYo5yoYw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2856310EB6F;
	Fri, 18 Dec 2026 23:55:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE95F10EB6D;
 Fri, 18 Dec 2026 23:55:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 88E7D43631;
 Fri, 18 Dec 2026 23:55:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9671F000D9;
 Fri, 18 Dec 2026 23:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797638127;
 bh=N0b16Ks4slREKUpSKbn/M4sSZFDwsPP1s6pbX5hhB6w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DYo5yoYw/e1p8nmpB4+DpHZ5T+EgqGvGQLpOs5KISdLnGsz1zTt1T5c9bUc3gBEKH
 KFJ3aGZrYdc7Z6cuxVCjav6fQISrf+xFVylYelololwHLea/grrLLYiYdoqlI9779x
 Cq+gu3BHrUYCCLmhP++N+Sluoh0c8uEt4QTYIE5WMfBVkMVTrLxZ15oCRKeCWjgZlK
 RRabGLIBBMgJ0tJHtbQjWqdqGYX6pQ2EEUCADyJAzZtfC6bpRLRsqCZIdz6mGSP6ms
 gMjpxOB29tsBA+3tX8uPKTQZKV6jA32tekYzthGnqLprEWq0y7Q1H9x4N3GMIIVTVL
 P8znXF2EIknCg==
Message-ID: <sashiko-outbox-278842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/prime: Limit segments in drm_prime_pages_to_sg()
 to 2 GiB - 4 KiB
To: "Bagus Hanindhito" <hanindhito@bagus.my.id>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261218-drm-prime-max-seg-v2-1-3d82ced087ca@bagus.my.id>
References: <20261218-drm-prime-max-seg-v2-1-3d82ced087ca@bagus.my.id>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:55:19 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/prime: SZ_2G - PAGE_SIZE limit demotes IOMMU and GPU
  hugepages to 4 KiB
- [Low] drm/prime: commit message contradicts PAGE_SIZE limit and
  -EINVAL error code
--

commit ee1f11df4e90bce8e6f43e50ab6cc4b1bee5119a
Author: Bagus Hanindhito <hanindhito@bagus.my.id>

drm/prime: Limit segments in drm_prime_pages_to_sg() to 2 GiB - 4 KiB

This commit caps max_segment in drm_prime_pages_to_sg() at
SZ_2G - PAGE_SIZE so scatterlist segments do not overflow sg->length
when iommu_dma_map_sg() adds boundary padding or exceed importer
max_seg_size limits.

> drm/prime: Limit segments in drm_prime_pages_to_sg() to 2 GiB - 4 KiB

[ ... ]

> With segments that large the sum can overflow the 32-bit sg->length,
> and the mapping fails with -EOVERFLOW.

[ ... ]

> Limit the segments to 2 GiB - 4 KiB.

[Severity: Low]
Are the error code and page size in the commit message accurate?

iommu_dma_map_sg() sets ret =3D -EOVERFLOW on overflow, but the out label
converts any error other than -ENOMEM and -EREMOTEIO to -EINVAL before
returning, so the mapping fails with -EINVAL rather than -EOVERFLOW.

The code also uses SZ_2G - PAGE_SIZE rather than a fixed 2 GiB - 4 KiB,
so on architectures with 16 KiB or 64 KiB pages the actual limit is
2 GiB - PAGE_SIZE.

> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index e27bda3423ed0..12425711fe3ee 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c

[ ... ]

> @@ -851,17 +852,25 @@ struct sg_table *drm_prime_pages_to_sg(struct drm_d=
evice *dev,
>  				       struct page **pages, unsigned int nr_pages)
>  {
>  	struct sg_table *sg;
> -	size_t max_segment =3D 0;
> +	size_t max_segment =3D SZ_2G - PAGE_SIZE;

[Severity: Medium]
Does capping max_segment at SZ_2G - PAGE_SIZE demote IOMMU and GPU
hugepages to 4 KiB PTEs on multi-GiB contiguous buffers?

On a physically contiguous buffer larger than 4 GiB behind a PCI IOMMU,
two SZ_2G - PAGE_SIZE segments total 4 GiB - 8 KiB, so
iommu_dma_map_sg() inserts an 8 KiB padding hole at the 4 GiB boundary.

That shifts subsequent IOVAs out of phase with physical addresses by
8 KiB, so iommu_pgsize() falls back to 4 KiB IOMMU PTEs across the
entire 4 GiB+ window instead of using 1 GiB or 2 MiB hugepages.

The same 8 KiB shift between GPU VA and DMA address defeats 1 GiB,
2 MiB, and 64 KiB GPU PTEs in xe_pt_hugepte_possible() and
xe_pt_scan_64K(), increasing page-table memory and TLB pressure.
Splitting at 2 GiB - PAGE_SIZE also breaks hugepages on 2-4 GiB runs.

Using a hugepage-aligned divisor of 4 GiB such as SZ_1G avoids boundary
padding on contiguous runs, stays within xe's max_seg_size, and
preserves IOMMU and GPU hugepage alignment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-prime-=
max-seg-v2-1-3d82ced087ca@bagus.my.id?part=3D1
