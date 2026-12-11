Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1922606A339
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZsKh+UE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 232A51129A4;
	Fri, 11 Dec 2026 07:09:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE210112A76;
 Fri, 11 Dec 2026 07:09:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C6F4E443F1;
 Fri, 11 Dec 2026 07:09:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4401F01D63;
 Fri, 11 Dec 2026 07:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796972962;
 bh=fOuxYHO5g6UMdEPhIRIxvFNmItyssYL58S2aoFXtH3Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cZsKh+UEwmQNnqsiMcl00Z1xJ67HNfCcdDMUxhNEMCaVa8nT2KjGoSvDv+KLC0hu9
 gLRXMEzC/f4ypvlFtu+XVd2dgCzj9M3raeRw7kOybXOgLraeTIXNPDPtaWMVprCxa9
 R3y0UWVD5jyzVjSXOYs93Z86MqPWULuZQAkdbsXURDmgo2ayMdEejuzNKUO355Jiw9
 UJTpThyBpn2oCltj+gqLo4FOCy+/Xe/MNr+uekYRkYJ8nMKMuBUoxG8WPH0eqsh5L/
 5TvCIUpB26HpSQsEUAxT1Z+u3sej42TikyzYAsitjD1NL41W3n8fKyLJo2WcgYcBsp
 l9+mSGTXZs4Nw==
Message-ID: <sashiko-outbox-262734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/29] drm/gpusvm: Add a DMA-mapping accounting callback
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-10-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-10-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:09:22 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/gpusvm: dma_map_account() defeats O(1) unmap for
  mixed-order IOVA ranges
- [Low] drm/gpusvm: dma_map_account() omits svm_pages/drm_device for N:1
  layouts
--

commit 829fe190fda2ec7282b861b32acd43d6cf4ac640
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/gpusvm: Add a DMA-mapping accounting callback

This commit adds an optional dma_map_account() callback to struct
drm_gpusvm_ops to track DMA-mapped pages symmetrically across
drm_gpusvm_get_pages() and __drm_gpusvm_unmap_pages(), and allows
passing a restricted ops table in core drm_gpusvm_pages-only mode.

> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
> index de2fa2684e846..1d2688fafa153 100644
> --- a/drivers/gpu/drm/drm_gpusvm.c
> +++ b/drivers/gpu/drm/drm_gpusvm.c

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
Does adding needs_account to the loop condition regress O(1) unmap for
mixed-order pure-system IOVA ranges?

Previously, pure-system IOVA mappings (use_iova && !dpagemap) skipped
this loop after dma_iova_unlink() and dma_iova_free().  The contiguous
shortcut only runs when drm_gpusvm_pages_inlinable() folded the range,
which excludes ranges with multiple THPs or mixed THP and 4 KiB pages.

For a large mixed-order IOVA range, such as a userptr VMA with THPs and
4 KiB pages, __drm_gpusvm_unmap_pages() now walks the full addrs[] array
and calls dma_map_account() per entry under write-locked notifier_lock
during MMU notifier invalidations, stalling concurrent GPU faults.

Could pure-system IOVA ranges be accounted in a single O(1) call covering
the mapped pages instead of walking addrs[]?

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
> +	 * @gpusvm: Pointer to the GPU SVM
> +	 * @addr: The address descriptor of the first chunk being (un)mapped
> +	 * @nr: Number of consecutive chunks of @addr->order starting at
> +	 *      @addr->addr, positive when they have just been DMA-mapped,
> +	 *      negative when they are being unmapped

[ ... ]

> +	void (*dma_map_account)(struct drm_gpusvm *gpusvm,
> +				const struct drm_pagemap_addr *addr,
> +				long nr);
>  };

[Severity: Low]
Should dma_map_account() also take struct drm_gpusvm_pages *svm_pages (or
struct drm_device *drm)?

drm_gpusvm supports an N:1 layout where one struct drm_gpusvm manages
multiple struct drm_gpusvm_pages instances with different drm_device
owners, and struct drm_gpusvm has no drm_device pointer.  Without
svm_pages, a multi-device driver cannot attribute accounting per device.

Both call sites in __drm_gpusvm_unmap_pages() and
drm_gpusvm_dma_map_pages() already hold svm_pages, and passing it keeps
this callback consistent with the rest of the page-level drm_gpusvm API.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D9
