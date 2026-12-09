Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C392606A68F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hB+pp81z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E67341120D4;
	Wed,  9 Dec 2026 09:47:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C22E61120EA;
 Wed,  9 Dec 2026 09:47:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BBED3620D1;
 Wed,  9 Dec 2026 09:47:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56EB51F0092B;
 Wed,  9 Dec 2026 09:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796809635;
 bh=vLtIVAJm0cgugAEwk3Ui03Oc5i11Invj1WT1HNmzW5o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hB+pp81zkBXohzbUcOT+hWQl4+sh5NArc+D6iN+zOY6L0/Y/XTLzs6jfwqcWBaYgi
 +OaLoMi3LG34qPMtt2n7N2eLWcD96SEoJcSRluZZUyhAjKBwSboDfsWqA+Kt6VjjLc
 ETyAV/f+Iyc6kcvw3iT/HKks6U0YNs9yfUQtwrbXsC2BIN77JDatJoCAteEXeRLPCb
 eJ++Ln+4paZ50lCFzaBBPKeLCyPw2mU/0nzfjAUAfQRFyy1WYUxO7r96B84Y+9lVLz
 ZnbBI25SKAtr9pN0+1cek1P9aM5EEVtNdgLJTwURZsKh1qKrLrZUcmnrksHKESKMY3
 dUgUK7WjkCFpg==
Message-ID: <sashiko-outbox-258434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] drm/xe/svm: Fix VMA use-after-free during AUTORESET
To: "Arvind Yadav" <arvind.yadav@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261209083755.3298600-3-arvind.yadav@intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
 <20261209083755.3298600-3-arvind.yadav@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:47:14 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/svm: stale AUTORESET VMA causes spurious -EACCES on
  atomic faults
- [Medium] drm/xe/svm: unmasked access_type in xe_svm_handle_pagefault()
  rejects prefetch
--

commit e199d191236ab5222a2f8614ed10ff97317f83f0
Author: Arvind Yadav <arvind.yadav@intel.com>

drm/xe/svm: Fix VMA use-after-free during AUTORESET

This commit holds VMA references during page fault handling and SVM
prefetch, replaces AUTORESET VMAs instead of modifying their attributes
in place, and revalidates the fault VMA against concurrent garbage
collection.

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57b..ca06c692b922e 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c

[ ... ]

> @@ -1459,42 +1452,61 @@ static int __xe_svm_handle_pagefault(struct xe_vm=
 *vm, struct xe_vma *vma,

[ ... ]

> -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
>  			    struct xe_pagefault *pf, struct xe_gt *gt,
>  			    u64 fault_addr, bool atomic)
>  {
> +	struct xe_vma *vma;
> +	bool lookup_vma =3D false;
>  	int need_vram, ret;
> +
>  retry:
> +	ret =3D xe_svm_garbage_collector(vm);
> +	if (ret && ret !=3D -EAGAIN) {
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
> +		return ret;
> +	}
> +
> +	/* The inner handler revalidates the VMA before acquiring backing. */
> +	if (lookup_vma || ret =3D=3D -EAGAIN) {
> +		vma =3D xe_vm_get_vma_by_addr(vm, fault_addr);
> +		xe_vma_put(*vmap);
> +		*vmap =3D vma;
> +	}
> +	vma =3D *vmap;
> +	if (!vma) {
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
> +		return -EINVAL;
> +	}
> +
> +	if (xe_vma_read_only(vma) &&
> +	    pf->consumer.access_type !=3D XE_PAGEFAULT_ACCESS_TYPE_READ) {
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_READ_ONLY_VIOLATION);
> +		return -EPERM;
> +	}

[Severity: Medium]
Should pf->consumer.access_type be masked with
XE_PAGEFAULT_ACCESS_TYPE_MASK here?

xe_guc_pagefault_handler() ORs XE_PAGEFAULT_ACCESS_PREFETCH (bit 7) into
pf->consumer.access_type alongside the 2-bit access type.  Without the
mask, a hardware read-prefetch fault on a read-only mirror VMA evaluates
non-zero and is rejected with -EPERM as a read-only violation.  The
companion check in xe_pagefault_service() has the same omission.

> +
>  	need_vram =3D xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
>  	if (need_vram < 0) {
>  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK);
>  		return need_vram;
>  	}

[Severity: Medium]
Can xe_vma_need_vram_for_atomic() return a spurious -EACCES here if
concurrent garbage collection replaces an AUTORESET VMA before
xe_svm_garbage_collector() runs?

Because this patch replaces AUTORESET VMAs instead of clearing their
attributes in place, a referenced stale VMA keeps its old
DRM_XE_ATOMIC_CPU attribute:

CPU0 (fault worker)               CPU1 (GC worker)
xe_pagefault_service()
  v1 =3D xe_vm_get_vma_by_addr()
  /* DRM_XE_ATOMIC_CPU */
                                  xe_svm_garbage_collector()
                                    drain range_list
                                    xe_svm_range_set_default_attr()
                                      replace v1 with v2
xe_svm_handle_pagefault()
  ret =3D xe_svm_garbage_collector()
  /* empty list -> ret =3D=3D 0 */
  /* vma still points to v1 */
  xe_vma_need_vram_for_atomic()   <-- returns -EACCES on stale v1

Because CPU1 already drained range_list, xe_svm_garbage_collector() on
CPU0 returns 0 instead of -EAGAIN, so *vmap is not refreshed.  The
atomic fault is then rejected with -EACCES and nacked before
__xe_svm_handle_pagefault() can detect that v1 is no longer current.

The same window exists on the retry path between xe_vm_get_vma_by_addr()
dropping garbage_collector.lock and xe_vma_need_vram_for_atomic().
Revalidating the VMA on -EACCES before failing would avoid rejecting a
valid atomic fault against the replacement VMA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209083755.3298=
600-1-arvind.yadav@intel.com?part=3D2
