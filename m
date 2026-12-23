Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAE5606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQWP3BFP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDD7210EADD;
	Wed, 23 Dec 2026 02:23:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C7AE10E099;
 Wed, 23 Dec 2026 02:23:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EEF8E61895;
 Wed, 23 Dec 2026 02:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CD21F000DA;
 Wed, 23 Dec 2026 02:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797992582;
 bh=s049vtruVWJEoVUkzn6cl1+/grMXRhNoeInPbJBbEsY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IQWP3BFPrhThiitaujdakQLKA39mGgeu0ZDvlOKEKwO1iqqfCgXQMsov6HN0AdxcI
 q09EuOTtFdunEVa0/hhJ6aa1ORP0YBXWrFAHz6+1sT2VT8UNgrbC2QhSVLlcvXe6FC
 59GqRjTTRG9PdXZhhG+YL42f0t5jBAdJkYWy+WY4BK5pBgerVKsF8/92cZXroGqPGu
 uYs9gJ8KOLz7NCqIBhpYFI4MUtmeWK4ghHAkrfDk3pBIdujNX6lkaZcuSso/hVFZOL
 Rx25VRBvsS42EJpNlxcP8qxRLiMj9CicpwV5kRRbDYChFzp1cXEfMnx/BVmgSg59X+
 JzXsIV2YxjowQ==
Message-ID: <sashiko-outbox-285265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/xe: Fix NULL sg table dereference when
 binding a DONTNEED VMA
To: "Baoli Zhang" <baoli.zhang@linux.intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223020724.3967107-2-baoli.zhang@linux.intel.com>
References: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
 <20261223020724.3967107-2-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:23:02 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: scratch PTEs for live XE_PL_SYSTEM BOs persist after
  WILLNEED
- [High] drm/xe: unlocked and unchecked bo->ttm.resource deref in
  xe_bo_is_no_dma()
--

commit ed981d4a3cc5590eace8bfc052bd6e0cd2e4c316
Author: Baoli Zhang <baoli.zhang@linux.intel.com>

drm/xe: Fix NULL sg table dereference when binding a DONTNEED VMA

This commit adds xe_bo_is_no_dma() to treat BOs in XE_PL_SYSTEM the same as
purged BOs during page-table binding. It replaces the purged checks in
xe_pt.c and xelp_pte_encode_vma() so non-scratch VMs clear PTEs and scratch
VMs install XE_PTE_NULL entries instead of dereferencing a NULL sg table.

> diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
> index 05144fa9d8b35..0cbb23c1cfaf4 100644
> --- a/drivers/gpu/drm/xe/xe_bo.h
> +++ b/drivers/gpu/drm/xe/xe_bo.h
> @@ -660,4 +660,21 @@ static inline bool xe_bo_is_mem_type(struct xe_bo *b=
o, u32 mem_type)
>  	xe_bo_assert_held(bo);
>  	return bo->ttm.resource->mem_type =3D=3D mem_type;
>  }
> +
> +/**
> + * xe_bo_is_no_dma() - Whether the bo has no pages to map into a VM
> + * @bo: The bo to check, may be NULL.
> + *
> + * A purged bo has no backing store. A bo in XE_PL_SYSTEM has no sg tabl=
e:
> + * binding a VMA that isn't WILLNEED, such as a remap remnant of a DONTN=
EED
> + * VMA, or faulting it in on a scratch VM doesn't validate the bo, so it=
 may
> + * still be where the shrinker or an eviction left it.
> + *
> + * Context: Caller must hold the bo's dma-resv lock
> + * Return: true if @bo is non-NULL and has no pages to map, false otherw=
ise.
> + */
> +static inline bool xe_bo_is_no_dma(struct xe_bo *bo)
> +{
> +	return bo && (xe_bo_is_purged(bo) || xe_bo_is_mem_type(bo, XE_PL_SYSTEM=
));
> +}
>  #endif

[Severity: High]
Can xe_bo_is_no_dma() dereference a freed or NULL bo->ttm.resource here?

On a fault-mode scratch VM, a non-immediate MAP of an external BO sets
op->map.invalidate_on_bind, which makes op_lock_and_prep() skip
vma_lock_and_validate() and leave bo->ttm.base.resv unlocked.
bind_op_prepare() then calls xe_pt_stage_bind(..., clear_pt=3Dtrue), where
xe_bo_is_no_dma(bo) now runs before the clear_pt shortcut (and again in the
page-table walk callbacks):

CPU0 (VM_BIND MAP)                CPU1 (concurrent purge / move)
op_lock_and_prep()
  /* skips bo resv lock */
bind_op_prepare()
  xe_pt_stage_bind(..., true)
                                  xe_ttm_bo_purge()
                                    ttm_bo_validate(..., empty)
                                      /* bo->ttm.resource =3D NULL */
    xe_bo_is_no_dma(bo)
      xe_bo_is_mem_type(...)  <-- NULL pointer dereference
                                    xe_bo_set_purgeable_state(PURGED)

A concurrent BO move on CPU1 can similarly free the old struct ttm_resource
for a use-after-free read.

Even when bo->ttm.base.resv is held, xe_bo_is_no_dma() does not guard again=
st
bo->ttm.resource being NULL. During PCI removal, xe_bo_pci_dev_remove_all()
evicts non-dma-buf BOs via xe_evict_flags() with an empty purge_placement,
clearing bo->ttm.resource without setting XE_MADV_PURGEABLE_PURGED, so an
in-flight xe_pagefault_service() worker on a scratch VM can reach
xe_bo_is_no_dma() and oops.

Checking !bo->ttm.resource in xe_bo_is_no_dma() and skipping the check when
clear_pt is set (or locking the BO in op_lock_and_prep()) would avoid both.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index f76bc457f1389..164952452dd0a 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1607,11 +1607,12 @@ static u64 xelp_pte_encode_vma(u64 pte, struct xe=
_vma *vma,
> =20
>  	/*
>  	 * NULL PTEs redirect to scratch page (return zeros on read).
> -	 * Set for: 1) explicit null VMAs, 2) purged BOs on scratch VMs.
> +	 * Set for: 1) explicit null VMAs, 2) BOs without pages (purged, or
> +	 * in system memory, see xe_bo_is_no_dma()) on scratch VMs.
>  	 * Never set NULL flag without scratch page - causes undefined behavior.
>  	 */
>  	if (unlikely(xe_vma_is_null(vma) ||
> -		     (bo && xe_bo_is_purged(bo) && xe_vm_has_scratch(vm))))
> +		     (xe_bo_is_no_dma(bo) && xe_vm_has_scratch(vm))))
>  		pte |=3D XE_PTE_NULL;
> =20
>  	return pte;

[Severity: High]
Will present XE_PTE_NULL scratch PTEs installed for a non-purged BO in
XE_PL_SYSTEM remain active after the VMA is promoted back to WILLNEED?

On a fault-mode scratch VM, if the shrinker moves a non-purged DONTNEED BO =
to
XE_PL_SYSTEM and the GPU faults on its VMA, xe_pagefault_begin() skips
validation and xe_pagefault_handle_vma() calls xe_vma_rebind(). Because
xe_bo_is_no_dma(bo) is now true, xelp_pte_encode_vma() installs present
XE_PTE_NULL PTEs and bind_op_commit() clears tile_invalidated.

When userspace later marks the VMA WILLNEED via DRM_IOCTL_XE_MADVISE, the BO
is not purged, so madvise_purgeable() reports retained=3D1 and sets
skip_invalidation =3D true, while madvise_range_needs_invalidation() returns
false for DRM_XE_VMA_ATTR_PURGEABLE_STATE. Even if the BO is later validated
back from XE_PL_SYSTEM to XE_PL_TT, xe_bo_move() takes the ttm_bo_move_null=
()
fast path without calling xe_bo_move_notify() and xe_bo_trigger_rebind()
skips drm_gpuvm_bo_evict() on fault-mode VMs, so the VMA stays mapped to the
scratch page and subsequent GPU reads silently return zeros while writes are
discarded.

Note that the follow-up commit "drm/xe: Leave a remap remnant without pages
invalidated on a fault-mode VM" addresses the remap-remnant path, but this
GPU page-fault path remains affected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223020724.3967=
107-1-baoli.zhang@linux.intel.com?part=3D1
