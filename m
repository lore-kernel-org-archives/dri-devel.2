Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278A5606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVsfP54m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5624E10EFB0;
	Thu, 17 Dec 2026 01:46:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DFCB10EB26;
 Thu, 17 Dec 2026 01:46:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 59EC960F16;
 Thu, 17 Dec 2026 01:46:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE3AF1F00936;
 Thu, 17 Dec 2026 01:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797471965;
 bh=0V3sAIQSPhq3o/zu1hRXTx2p+7XChGt5mX7xa2TW3n0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BVsfP54mRaMU3fmHhx9IXaj3rL70WD9z9ggGSlUoeKXfFqmLxxCAz/sC5RXP61Hab
 5uMMUKNgy8aJxyuVtpI8zq+glHM6I0F/gRHIDN/k2S9qyTGuD3j1FN8vJhrCM+Yc8V
 QYTFMZEK5xCxlnnr+LgQMkt7vj3wxIviitUmvHVj7NkGRSD/8pO2NW4W9hBaiKPtOS
 WqKgmLjMrlI71J8xu22e8QA+Qvi2d7DoqD598bZKXJaEzdJdAXKfAD2De+XQ3LJddq
 kL24WcP+KE21dpcDpE004IUG9QTPwlopMw9AYO3jEOk1OKj4tNB1NaleFA7rEqHNll
 rP4GUmd6x0xBg==
Message-ID: <sashiko-outbox-274326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe: Fix NULL sg table dereference when binding a
 DONTNEED VMA
To: "Baoli Zhang" <baoli.zhang@linux.intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217013224.2207406-1-baoli.zhang@linux.intel.com>
References: <20261217013224.2207406-1-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:46:04 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: xe_pt_stage_bind() clear_pt desyncs tile_invalidated in
  fault mode
- [High] drm/xe: xe_pt_stage_bind() breaks scratch-VM DONTNEED page
  faults
--

commit 6811a76dacd6327c0e7ff0fa6834e32b7f9e1316
Author: Baoli Zhang <baoli.zhang@linux.intel.com>

drm/xe: Fix NULL sg table dereference when binding a DONTNEED VMA

This commit clears the page table entries in xe_pt_stage_bind() when
binding a non-WILLNEED VMA backed by a non-purged BO in XE_PL_SYSTEM,
avoiding a NULL sg table dereference.

> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index aeeac0f1ab83e..fc1b36f49f55c 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -857,8 +857,21 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma=
 *vma,
> =20
>  	xe_walk.target_leaf_level =3D xe_pt_target_leaf_level_from_bo(xe, vma);
>  	xe_walk.needs_64K =3D (vm->flags & XE_VM_FLAG_64K);
> +
> +	/*
> +	 * Binding a VMA that isn't WILLNEED, such as a remap remnant of a
> +	 * DONTNEED VMA, doesn't validate the BO. If the shrinker or an
> +	 * eviction moved the BO to system memory, it has no pages to map:
> +	 * clear the PTEs.
> +	 */
> +	if (bo && !is_purged &&
> +	    vma->attr.purgeable_state !=3D XE_MADV_PURGEABLE_WILLNEED &&
> +	    xe_bo_is_mem_type(bo, XE_PL_SYSTEM))
> +		clear_pt =3D true;
> +
>  	if (clear_pt) {
>  		xe_assert(xe, !range);
> +		xe_walk.clear_pt =3D true;
>  		curs.size =3D xe_vma_size(vma);
>  		goto walk_pt;
>  	}

[Severity: High]
Does overriding clear_pt locally here leave vma->tile_invalidated cleared
on fault-mode VMs?

For DRM_GPUVA_OP_REMAP remnants, op_commit() calls bind_op_commit() with
invalidate_on_bind =3D false, setting tile_present and clearing
tile_invalidated despite the zero PTEs.

In fault mode, xe_bo_move_notify() skips drm_gpuvm_bo_evict(), so
rebinding relies on tile_invalidated staying set.  If a DONTNEED VMA
backed by an XE_PL_SYSTEM BO is partially unbound, marked WILLNEED, and
accessed by the GPU, hardware faults on the zero PTE.

xe_pagefault_handle_vma() sees xe_vm_has_valid_gpu_mapping() return true
and returns 0 without rebinding, causing an infinite GPU page-fault loop
that hangs the workload.  Propagating this clear decision to
bind_op_commit() as invalidate_on_bind =3D true would keep them in sync.

[Severity: High]
Does forcing clear_pt =3D true here break page faults on scratch-enabled
fault-mode VMs?

On platforms with xe->info.needs_scratch, a VM can combine
DRM_XE_VM_CREATE_FLAG_SCRATCH_PAGE and DRM_XE_VM_CREATE_FLAG_FAULT_MODE.
For a DONTNEED BO in XE_PL_SYSTEM, xe_pagefault_begin() skips validation
on scratch VMs, expecting xe_vma_rebind() to install XE_PTE_NULL PTEs.

Because this check sets clear_pt =3D true unconditionally (and
xelp_pte_encode_vma() only sets XE_PTE_NULL for null VMAs and purged BOs),
xe_pt_stage_bind() writes zero PTEs instead.  Replaying the instruction
then faults again in an infinite loop instead of returning scratch zeros.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217013224.2207=
406-1-baoli.zhang@linux.intel.com?part=3D1
