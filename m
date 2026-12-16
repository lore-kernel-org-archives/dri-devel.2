Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD5C606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZlCV+WK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C250510FFE1;
	Wed, 16 Dec 2026 06:01:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D42CB10FFE1;
 Wed, 16 Dec 2026 06:01:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E8B28601EC;
 Wed, 16 Dec 2026 06:01:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FE81F00936;
 Wed, 16 Dec 2026 06:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797400868;
 bh=vHmUr4JH7FVMIHDFpjDjO4nr7jSce644XAAzPOX8flI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IZlCV+WKtOhERbWOWApMUbhh1P3AnecSYh1aEiY+HWPjwGjwTFyAT3s+qdH3XKNmM
 Cvtp5NCFcbj07AmtJyKWKb8thOXTuDch7IKWmRibM7etAGOJAnAtfuR9mGp1t59rVk
 5ci2kOZ++7UXxquiBpqWzlOOM9RWJ2XVxjxe+7O1i56ladqZHacz6TYXDkQiGMCZi1
 EGJN1w/3Xk00yPt3to3ZL3Vza479iqhZh8RNAAN8Uzzy+SESmrUxDgCBlIJUR6W5l2
 a5BSevaWr8mCUsUQrQPQRCfulYgjrWzEXsYcLkOPg3HeZHkg/Btlfb823KrufmkMi9
 2ID+OsMwf38PQ==
Message-ID: <sashiko-outbox-272236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/29] drm/gpusvm: Add a DMA-mapping accounting callback
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-10-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-10-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:01:08 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/gpusvm: dma_map_account() defeats O(1) unmap for
  mixed-order IOVA ranges
- [Low] drm/gpusvm: outdated drm_gpusvm_init() kerneldoc contradicts
  restricted ops
- [Low] drm/gpusvm: dma_map_account() omits svm_pages/drm_device for N:1
  layouts
--

commit e7cd7f7d749df9548bea2dfa466c2a785451a212
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/gpusvm: Add a DMA-mapping accounting callback

This commit adds an optional dma_map_account() callback to struct
drm_gpusvm_ops to track DMA-mapped pages symmetrically across map and
unmap paths, and relaxes drm_gpusvm_init() to allow a restricted ops
table in drm_gpusvm_pages-only mode.

> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
> index de2fa2684e846..1d2688fafa153 100644
> --- a/drivers/gpu/drm/drm_gpusvm.c
> +++ b/drivers/gpu/drm/drm_gpusvm.c
> @@ -503,8 +503,17 @@ int drm_gpusvm_init(struct drm_gpusvm *gpusvm,
>  			return -EINVAL;
>  		mmgrab(mm);
>  	} else {
> -		/* No full SVM mode, only core drm_gpusvm_pages API. */
> -		if (ops || num_chunks || mm_range || notifier_size)
> +		/*
> +		 * No full SVM mode, only core drm_gpusvm_pages API. A
> +		 * restricted @ops that only implements the page-level hooks
> +		 * (e.g. @dma_map_account) is allowed; the full-SVM hooks must
> +		 * not be set.
> +		 */
> +		if (num_chunks || mm_range || notifier_size)
> +			return -EINVAL;
> +		if (ops && (ops->notifier_alloc || ops->notifier_free ||
> +			    ops->range_alloc || ops->range_free ||
> +			    ops->invalidate))
>  			return -EINVAL;
>  	}

[Severity: Low]
Should the kerneldoc note above drm_gpusvm_init() also be updated to match
this change?  It still states that only @gpusvm and @name are expected when
using the simple drm_gpusvm_pages API and that the other fields are never
used, which contradicts both the relaxed check here and the new
dma_map_account() documentation.

[ ... ]

> @@ -1260,14 +1272,21 @@ static void __drm_gpusvm_unmap_pages(struct drm_g=
pusvm *gpusvm,
> =20
>  		/*
>  		 * With IOVA and no device page the unlink above tore every
> -		 * entry down, and that is also when the range may be folded
> -		 * to one entry, which must not be walked per entry. dpagemap
> -		 * is set before the first device_map(), so it is also right
> -		 * on the error path, where the flags are not published yet.
> +		 * entry down, so the walk is only needed when the driver
> +		 * accounts the mappings. A folded (inline) mapping has a
> +		 * single entry describing the whole range, so it is handled in
> +		 * one iteration covering all of its chunks rather than walked
> +		 * per chunk. dpagemap is set before the first device_map(), so
> +		 * it is also right on the error path, where the flags are not
> +		 * published yet.
>  		 */
>  		for (i =3D 0, j =3D 0;
> -		     (!use_iova || dpagemap) && i < npages; j++) {
> +		     (!use_iova || dpagemap || needs_account) && i < npages; j++) {
>  			const struct drm_pagemap_addr *addr =3D &addrs[j];
> +			unsigned long nr =3D 1;
> +
> +			if (contiguous)
> +				nr =3D max(npages >> addr->order, 1UL);
> =20
>  			if (addr->proto =3D=3D DRM_INTERCONNECT_SYSTEM) {
>  				/*
> @@ -1283,7 +1302,12 @@ static void __drm_gpusvm_unmap_pages(struct drm_gp=
usvm *gpusvm,
>  			} else if (dpagemap && dpagemap->ops->device_unmap)
>  				dpagemap->ops->device_unmap(dpagemap,
>  							    dev, addr);
> -			i +=3D 1 << addr->order;
> +
> +			if (needs_account)
> +				gpusvm->ops->dma_map_account(gpusvm, addr,
> +							     -(long)nr);
> +
> +			i +=3D nr << addr->order;
>  		}

[Severity: Medium]
Does adding needs_account here regress pure-system IOVA unmaps from O(1) to
O(nentries) whenever the range is not inlined?

drm_gpusvm_pages_inlinable() only sets inline_dma_mapping when nentries =3D=
=3D 1
or all entries are order 0.  Any pure-system IOVA range mixing THP/mTHP with
4 KiB pages leaves contiguous false, so __drm_gpusvm_unmap_pages() now walks
addrs[] and makes an uncoalesced dma_map_account() call per entry.

During MMU notifier invalidations (for example xe_vma_userptr_do_inval() ->
drm_gpusvm_unmap_pages()), this runs with gpusvm->notifier_lock held for
write, extending exclusive lock hold times and stalling concurrent faults
and repins across the VM.  Could the pure-system IOVA path avoid walking
addrs[] per entry, or at least coalesce consecutive same-order runs?

[ ... ]

> diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
> index b43432af56377..46170786e4f6e 100644
> --- a/include/drm/drm_gpusvm.h
> +++ b/include/drm/drm_gpusvm.h
> @@ -75,6 +75,36 @@ struct drm_gpusvm_ops {
>  	void (*invalidate)(struct drm_gpusvm *gpusvm,
>  			   struct drm_gpusvm_notifier *notifier,
>  			   const struct mmu_notifier_range *mmu_range);
> +
> +	/**
> +	 * @dma_map_account: Account a DMA-mapping change (optional)

[ ... ]

> +	void (*dma_map_account)(struct drm_gpusvm *gpusvm,
> +				const struct drm_pagemap_addr *addr,
> +				long nr);
>  };

[Severity: Low]
Should dma_map_account() also take struct drm_gpusvm_pages * (or struct
drm_device *)?

struct drm_gpusvm has no drm_device pointer: in the N:1 multi-device layout
each struct drm_gpusvm_pages binds its own drm via drm_gpusvm_init_pages().
Both call sites already hold svm_pages, and without it an N:1 driver cannot
identify which device owns the mapping for per-device accounting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D9
