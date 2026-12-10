Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEB9606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUy6vqRu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 297D610ED60;
	Thu, 10 Dec 2026 17:33:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8853410ED69;
 Thu, 10 Dec 2026 17:33:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5D63045220;
 Thu, 10 Dec 2026 17:33:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D7E1F0092B;
 Thu, 10 Dec 2026 17:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924004;
 bh=1jr//RhFZrlJWdoIhJjXgtNVAe4qoAmHoDDMx2GrlUo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nUy6vqRuizcfn8RxLyzkAqLGgljBO3CmL4K3ljDFIy/6dMp8Oql94ffcbxgO3FqyZ
 3SxfSC8RlSl1u/oLpL8RvBAGaNGHxKDWyUiBwRVy4CL2kJcJxzj28WLl827GHt1ds+
 NUEeAS07km/fhPTKgteM7nO6wIeskOUVRYUgov50S9i+UDfD9IC+6n1RVRGFPDgtB/
 QHNdGSd2WdMztc7BQws2KR/blYLYXZlC1luWnY3qnxBfM0Vdfh7q5ePRJcl1g1h5NT
 iNGOz8P8SbXsTDpfmdUIQenNIFCAYwR4a34t/hppzMbPn4QtgQ/AJ1Lceyqvl7qtQr
 kJ+DVRhmWCGMA==
Message-ID: <sashiko-outbox-261754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/drm_gpusvm: Convert drm_gpusvm_range flags to u16
To: "Jonathan Cavitt" <jonathan.cavitt@intel.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261210172424.1280627-3-jonathan.cavitt@intel.com>
References: <20261210172424.1280627-1-jonathan.cavitt@intel.com>
 <20261210172424.1280627-3-jonathan.cavitt@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:33:23 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/gpusvm: build failure in amdxdna_gem.c after flags u16
  conversion
- [Low] drm/gpusvm: stale range->flags.partial_unmap in DOC: Examples
- [Low] drm/gpusvm: stale @flags.inline_dma_mapping in drm_gpusvm_pages
  doc
--

commit 6c5f5faa8afbd866d7fe522c5ed6d99cf762a8de
Author: Jonathan Cavitt <jonathan.cavitt@intel.com>

drm/drm_gpusvm: Convert drm_gpusvm_range flags to u16

This commit replaces struct drm_gpusvm_range_flags with a u16 bitmask and
updates drm_gpusvm and xe_svm to use DRM_GPUSVM_RANGE_FLAGS_* constants.

> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
> index 7980c25f806d9..a3050069be476 100644
> --- a/drivers/gpu/drm/drm_gpusvm.c
> +++ b/drivers/gpu/drm/drm_gpusvm.c

[ ... ]

> @@ -2059,18 +2059,16 @@ void drm_gpusvm_range_set_unmapped(struct drm_gpu=
svm_range *range,
>  				   unsigned int pages_count,
>  				   const struct mmu_notifier_range *mmu_range)
>  {
> -	struct drm_gpusvm_range_flags range_flags =3D {
> -		.__flags =3D range->flags.__flags,
> -	};
> +	u16 flags =3D range->flags;
> =20
>  	drm_gpusvm_pages_set_unmapped(range->gpusvm, pages, pages_count);
> =20
> -	range_flags.unmapped =3D true;
> +	flags |=3D DRM_GPUSVM_RANGE_FLAGS_UNMAPPED;
>  	if (drm_gpusvm_range_start(range) < mmu_range->start ||
>  	    drm_gpusvm_range_end(range) > mmu_range->end)
> -		range_flags.partial_unmap =3D true;
> +		flags |=3D DRM_GPUSVM_RANGE_FLAGS_PARTIAL_UNMAP;
>  	/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
> -	WRITE_ONCE(range->flags.__flags, range_flags.__flags);
> +	WRITE_ONCE(range->flags, flags);
>  }

[Severity: Low]
Should the DOC: Examples block in drivers/gpu/drm/drm_gpusvm.c also be
updated for this change?  The __driver_garbage_collector() example still
checks range->flags.partial_unmap, which is no longer valid C now that
range->flags is a u16 and should test DRM_GPUSVM_RANGE_FLAGS_PARTIAL_UNMAP.

[ ... ]

> diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
> index a78fec1cd3f5b..adaa529c53f51 100644
> --- a/include/drm/drm_gpusvm.h
> +++ b/include/drm/drm_gpusvm.h
> @@ -148,26 +148,11 @@ struct drm_gpusvm_pages {
>  	u16 flags;
>  };

[Severity: High]
Does the conversion of struct drm_gpusvm_pages.flags to u16 in commit
"drm/drm_gpusvm: Convert drm_gpusvm_pages flags to u16" break the build
when CONFIG_DRM_ACCEL_AMDXDNA is enabled?

drivers/accel/amdxdna/amdxdna_gem.c embeds struct drm_gpusvm_pages in
struct amdxdna_umap and still accesses mapp->pages.flags.unmapped in
amdxdna_hmm_invalidate(), amdxdna_umap_match(), amdxdna_umap_stale(),
amdxdna_hmm_unreg_umaps(), and amdxdna_gem_umap_populate().  Those sites
need to test mapp->pages.flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED in that
earlier commit to keep the series bisectable.

[Severity: Low]
In the kernel-doc for struct drm_gpusvm_pages in include/drm/drm_gpusvm.h,
the @dma_addr and @inline_addr descriptions still refer to
@flags.inline_dma_mapping after commit "drm/drm_gpusvm: Convert
drm_gpusvm_pages flags to u16".  Should those be updated to reference
DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210172424.1280=
627-1-jonathan.cavitt@intel.com?part=3D2
