Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B911606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crdEwStd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0957F88EF0;
	Wed, 23 Dec 2026 02:21:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9405110EA6F;
 Wed, 23 Dec 2026 02:21:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5CCBE429D5;
 Wed, 23 Dec 2026 02:21:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1C71F000D9;
 Wed, 23 Dec 2026 02:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797992501;
 bh=5Q0fDPC/XdvyOsEDhbyBvAIhomedyVRe0Dr1Vf45Zbw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=crdEwStdc3E8+47e+cL5bocRSKT6R1oDhRfJFlaPh7Dh3649I81chP9v+Jln3clgu
 C8GB2wCayMIP+BpCRJ3Ba5wraUp9UXleSLgzPV3FTaLqQVSkLxz3PzB7+BZbL6FHjp
 b8TT6mpziAyi0En/CQ+hKE5s5kXqODnvmyfTOHGt0dAElyPQZvrI5QVprMQV2zLSyn
 /T4nsbO5/nDt022/sGL1KOyuNk+KONfHSAaSW0rTxUyl7IiE/0IKDfYq95YIHBP7RU
 xqqdgTObrnvrj4EvrJStlR3wfvf99gcgJ0vHixrgD1yZKd6SeHS0lw4J+nDIC7MAqc
 +KFrCZW1n3KJw==
Message-ID: <sashiko-outbox-285264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/xe: Leave a remap remnant without pages
 invalidated on a fault-mode VM
To: "Baoli Zhang" <baoli.zhang@linux.intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223020724.3967107-3-baoli.zhang@linux.intel.com>
References: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
 <20261223020724.3967107-3-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:21:40 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: madvise WILLNEED leaves XE_PTE_NULL scratch PTEs active
  on scratch VMs
--

commit 459f9d6350871d560277a2213acdc3ac429cdd3e
Author: Baoli Zhang <baoli.zhang@linux.intel.com>

drm/xe: Leave a remap remnant without pages invalidated on a fault-mode VM

This commit adds remap_invalidate_on_bind() in xe_pt.c so that on fault-mode
VMs, remap prev and next VMAs whose BO has no DMA pages are bound with
invalidate_on_bind set in op_prepare() and op_commit().

> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index 8dd3d306ba764..6b793eece3542 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -2142,6 +2142,17 @@ static int vma_reserve_fences(struct xe_device *xe=
, struct xe_vma *vma)
>  	return 0;
>  }
> =20
> +/*
> + * A remap remnant whose BO has no pages to map gets no valid PTEs. On a
> + * fault-mode VM, bind it cleared and leave it invalidated, as a MAP that
> + * isn't bound immediately: else the page fault handler takes the remnan=
t for
> + * mapped and never faults the BO back in.
> + */
> +static bool remap_invalidate_on_bind(struct xe_vm *vm, struct xe_vma *vm=
a)
> +{
> +	return xe_vm_in_fault_mode(vm) && xe_bo_is_no_dma(xe_vma_bo(vma));
> +}

[Severity: High]
Can a fault-mode scratch VM leave XE_PTE_NULL scratch PTEs permanently acti=
ve
after a DONTNEED remnant is later transitioned back to WILLNEED?

If the GPU faults on the invalidated remnant while it is still DONTNEED and
its non-purged BO is in XE_PL_SYSTEM, xe_pagefault_handle_vma() ->
xe_pagefault_begin() sees a DONTNEED BO on a scratch VM and returns 0 witho=
ut
validating it.

xe_vma_rebind() then binds the VMA with invalidate_on_bind false, so
xelp_pte_encode_vma() installs present XE_PTE_NULL PTEs (since
xe_bo_is_no_dma() is true) and bind_op_commit() clears vma->tile_invalidate=
d.

When userspace later marks the VMA WILLNEED via DRM_IOCTL_XE_MADVISE, the BO
is still retained, but madvise_purgeable() sets skip_invalidation =3D true =
and
madvise_range_needs_invalidation() returns false for
DRM_XE_VMA_ATTR_PURGEABLE_STATE, skipping PTE zapping and TLB invalidation.

Subsequent GPU accesses to the WILLNEED VMA then hit the present XE_PTE_NULL
PTEs without faulting, never validating the BO out of XE_PL_SYSTEM and
silently returning zeros on reads and dropping writes.  Should a WILLNEED
transition on a scratch VM zap these PTEs and invalidate the TLB?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223020724.3967=
107-1-baoli.zhang@linux.intel.com?part=3D2
