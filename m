Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D077606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoAeBoGe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FA32113126;
	Fri, 11 Dec 2026 02:11:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CFD4113104;
 Fri, 11 Dec 2026 02:11:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6163D44150;
 Fri, 11 Dec 2026 02:11:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 276BD1F0092B;
 Fri, 11 Dec 2026 02:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955074;
 bh=Y55JE8tE6c+4Y31zc1B6IYpkjFodYQOsS1ffizOnTzU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MoAeBoGes8XXOFFjKFPMCopcCuMHzSP/7s1P8QQhoY+q7jvIZR+tIRzqoQN8tc64Z
 Wqwo4+abPNu80XAUNjriCjYjf+aAuL9PTTH05bGAJ3p5BBN8Bfw4AOT3LFOBF8fPJe
 b5KfuyCtYnQa5M1IVn5dBCXSlUzLy3LdW5tMVmlOwoLDk1QO9hr2YOVzQtz+FWe4dd
 aA15q5Ru4wYPj8cB0wALxF7TRFyXRsTIgwNSEq2aEnpyktM3AlmNkI950vS66EhVrD
 +v5/juH1gxPizFEuEqqUzPCMIof15FU6wftzguJJKxBg3krhGXikQvgrzVF5YTLkWa
 S7QwUTDfT6g7g==
Message-ID: <sashiko-outbox-262344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/30] drm/gpusvm: Add a DMA-mapping accounting callback
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-10-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-10-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:11:13 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/gpusvm: dma_map_account() defeats O(1) IOVA unmap under
  notifier_lock
- [Low] drm/gpusvm: __drm_gpusvm_unmap_pages() passes stale addr for
  folded IOVA
- [Low] drm/gpusvm: drm_gpusvm_init() omits notifier hook checks for mm
  =3D=3D NULL
- [Low] drm/gpusvm: dma_map_account() kernel-doc omits locking and
  context rules
- [Low] drm/gpusvm: dma_map_account() omits svm_pages/drm_device for N:1
  layouts
--

commit 6a42edf0a7791e7478851f7886c850a56a4cdb05
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/gpusvm: Add a DMA-mapping accounting callback

This commit adds an optional dma_map_account callback to struct
drm_gpusvm_ops, invoked per drm_pagemap_addr entry during mapping in
drm_gpusvm_dma_map_pages() and unmapping in __drm_gpusvm_unmap_pages().  It
also relaxes drm_gpusvm_init() so callers in drm_gpusvm_pages-only mode
(mm =3D=3D NULL) can pass an ops structure containing only page-level hooks.

> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
> index de2fa2684e846..92f46aad71f3f 100644
> --- a/drivers/gpu/drm/drm_gpusvm.c
> +++ b/drivers/gpu/drm/drm_gpusvm.c
> @@ -503,8 +503,16 @@ int drm_gpusvm_init(struct drm_gpusvm *gpusvm,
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
> +		if (ops && (ops->invalidate || ops->range_alloc ||
> +			    ops->range_free))
>  			return -EINVAL;
>  	}

[Severity: Low]
Should this check also reject ops->notifier_alloc and ops->notifier_free?
Both are full-SVM hooks unused when mm is NULL, so leaving them out lets a
caller register them without failing with -EINVAL.

[ ... ]

> @@ -1260,14 +1271,18 @@ static void __drm_gpusvm_unmap_pages(struct drm_g=
pusvm *gpusvm,
> =20
>  		/*
>  		 * With IOVA and no device page the unlink above tore every
> -		 * entry down, and that is also when the range may be folded
> -		 * to one entry, which must not be walked per entry. dpagemap
> -		 * is set before the first device_map(), so it is also right
> -		 * on the error path, where the flags are not published yet.
> +		 * entry down, but the per-entry walk is still needed when the
> +		 * driver accounts the mappings. A folded (inline) mapping has
> +		 * a single entry describing the whole range, so it must be
> +		 * re-read for every iteration instead of indexed by @j.
> +		 * dpagemap is set before the first device_map(), so it is also
> +		 * right on the error path, where the flags are not published
> +		 * yet.
>  		 */
>  		for (i =3D 0, j =3D 0;
> -		     (!use_iova || dpagemap) && i < npages; j++) {
> -			const struct drm_pagemap_addr *addr =3D &addrs[j];
> +		     (!use_iova || dpagemap || needs_account) && i < npages; j++) {
> +			const struct drm_pagemap_addr *addr =3D
> +				contiguous ? &addrs[0] : &addrs[j];

[Severity: Low]
Does reusing &addrs[0] verbatim on every iteration of a folded inline IOVA
range break the map/unmap symmetry of dma_map_account()?

In drm_gpusvm_dma_map_pages(), each page is passed with its distinct offset
IOVA (state->addr + state_offset) before inline folding occurs.  On unmap,
every iteration passes page 0's base address instead of advancing addr->addr
by i << PAGE_SHIFT, which breaks callbacks that track or trace per-entry DMA
addresses.  Advancing a local copy of addr when contiguous is true, or
documenting that addr->addr is not per-chunk on unmap, would keep the
contract consistent.

[ ... ]

> @@ -1283,6 +1298,10 @@ static void __drm_gpusvm_unmap_pages(struct drm_gp=
usvm *gpusvm,
>  			} else if (dpagemap && dpagemap->ops->device_unmap)
>  				dpagemap->ops->device_unmap(dpagemap,
>  							    dev, addr);
> +
> +			if (needs_account)
> +				gpusvm->ops->dma_map_account(gpusvm, addr, -1);
> +
>  			i +=3D 1 << addr->order;
>  		}

[Severity: Medium]
Does adding needs_account to this loop defeat the O(1) IOVA unmap skip from
commit 18299151cadd ("drm/gpusvm: keep an IOVA mapped range dma address
inline")?

When dma_map_account is registered, folded IOVA ranges now iterate npages
times to make an indirect callback per 4 KiB page while holding
gpusvm->notifier_lock.  During MMU notifier invalidations (such as
drm_gpusvm_notifier_invalidate() or large unchunked userptr invalidations),
notifier_lock is held in exclusive write mode, so per-page callbacks stall
concurrent GPU page faults across the VM.  drm_gpusvm_dma_map_pages()
similarly invokes the indirect callback on every page in its inner loop.

Batching consecutive entries or passing a page count alongside proto and
order would preserve the O(1) IOVA unmap path and avoid per-page indirect
call overhead.

[ ... ]

> diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
> index b43432af56377..fb6c1fa78e2d8 100644
> --- a/include/drm/drm_gpusvm.h
> +++ b/include/drm/drm_gpusvm.h
> @@ -75,6 +75,25 @@ struct drm_gpusvm_ops {
>  	void (*invalidate)(struct drm_gpusvm *gpusvm,
>  			   struct drm_gpusvm_notifier *notifier,
>  			   const struct mmu_notifier_range *mmu_range);
> +
> +	/**
> +	 * @dma_map_account: Account a DMA-mapping change (optional)
> +	 * @gpusvm: Pointer to the GPU SVM
> +	 * @addr: The address descriptor of the chunk being (un)mapped
> +	 * @sign: +1 when @addr has just been DMA-mapped, -1 when it is being
> +	 *        unmapped
> +	 *
> +	 * Called once per &drm_pagemap_addr entry, when the entry is
> +	 * DMA-mapped by drm_gpusvm_get_pages() (@sign =3D=3D +1) and when it is
> +	 * unmapped (@sign =3D=3D -1), so the driver can keep symmetric account=
ing
> +	 * of the pages it has mapped for GPU access. The @addr->proto field
> +	 * can be used to distinguish system-memory mappings from device
> +	 * interconnect mappings. May be provided in both full SVM mode and the
> +	 * core drm_gpusvm_pages-only mode.
> +	 */

[Severity: Low]
Should the kernel-doc for dma_map_account document its locking and
execution-context constraints?

drm_gpusvm_dma_map_pages() and non-notifier drm_gpusvm_unmap_pages() call it
under gpusvm->notifier_lock in shared read mode, so concurrent invocations =
on
the same gpusvm require atomic updates or internal synchronization.  Notifi=
er
unmaps call it under write notifier_lock in MMU notifier and fs_reclaim
context, so the callback cannot perform reclaiming allocations or take locks
that invert notifier_lock.

> +	void (*dma_map_account)(struct drm_gpusvm *gpusvm,
> +				const struct drm_pagemap_addr *addr,
> +				int sign);
>  };

[Severity: Low]
Should dma_map_account() also take struct drm_gpusvm_pages *svm_pages (or
struct drm_device *drm)?

In the N:1 multi-device layout supported by drm_gpusvm, struct drm_gpusvm h=
as
no drm_device pointer and each drm_gpusvm_pages owns its own drm_device.
Passing svm_pages, which both call sites already have, would allow per-devi=
ce
accounting in N:1 layouts without changing the callback signature later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D9
