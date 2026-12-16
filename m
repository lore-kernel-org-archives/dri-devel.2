Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5207606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4Ui9ckX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D1ED10E082;
	Wed, 16 Dec 2026 06:02:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8768110E082;
 Wed, 16 Dec 2026 06:02:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9B7C601D4;
 Wed, 16 Dec 2026 06:02:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424A11F00936;
 Wed, 16 Dec 2026 06:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797400934;
 bh=WLLZKb2KQ36ljW4qkMa3CLeSwUFzrLgwz86qy5ZDvrs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=L4Ui9ckXsqcQucbdib6tVl1sSTAL73/vEMd/g5hTLvsdlAvreiIVDAjaBOkivsfyc
 a8trm7KB/y1qcqZGxC0psubAkdjILYgQFcCqaroEVTFZ+2Vid+ARyQsfviQc/64jUM
 0Zp7oGUXjczEoRaxaNyU9aVzHHo4PgsVwrwXtaihi9Bura2yxnyUCQ+agdpbLCGnoq
 ftldnvrHiRxppSU5W3tmGBoBIzEGEHoKW7mL3T/xdq17CQHEvTiwfpMBkapFXl4rGu
 HjsIalHsyKM6AEW3QlaJwwL/BDoQxJonhtQpx++rU66Z1yw/WNXuiuxtq8A92/oXzX
 JBXxemnlY7Z4Q==
Message-ID: <sashiko-outbox-272238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/29] drm/xe: Add debugfs stats for DMA-mapped pages
 per order
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-11-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-11-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:02:13 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: unconditional dma_map_account disables O(1) IOVA
  unmap fast path
--

commit 99cb70619bb718da267fd9c728a5a0d28b7ef645
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/xe: Add debugfs stats for DMA-mapped pages per order

This commit adds per-CPU per-page-order DMA-mapped page counters for TTM
BOs and SVM/userptr ranges, exposed via the dma_mapped_pages debugfs file
when CONFIG_DEBUG_FS is enabled.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57b..3f90b8314132e 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c

[ ... ]

> @@ -850,6 +851,9 @@ static const struct drm_gpusvm_ops gpusvm_ops =3D {
>  	.range_alloc =3D xe_svm_range_alloc,
>  	.range_free =3D xe_svm_range_free,
>  	.invalidate =3D xe_svm_invalidate,
> +#if IS_ENABLED(CONFIG_DEBUG_FS)
> +	.dma_map_account =3D xe_userptr_dma_map_account,
> +#endif
>  };

[Severity: Medium]
Does unconditionally registering dma_map_account under CONFIG_DEBUG_FS
(here and in xe_userptr_gpusvm_ops_get()) disable the O(1) IOVA unmap fast
path on production kernels?

In __drm_gpusvm_unmap_pages(), a non-NULL dma_map_account sets
needs_account and forces the per-entry teardown loop to run:

drivers/gpu/drm/drm_gpusvm.c:__drm_gpusvm_unmap_pages() {
	...
	for (i =3D 0, j =3D 0;
	     (!use_iova || dpagemap || needs_account) && i < npages; j++) {
	...
}

For a system-memory IOVA range that cannot be folded into a single entry
(such as a userptr VMA mixing 2MB and 4KB pages), this turns O(1) teardown
into an O(nentries) walk over svm_pages->dma_addr[] with an indirect call
per entry.

Because __drm_gpusvm_unmap_pages() runs from MMU notifier invalidations
with gpusvm->notifier_lock write-held, this walk extends lock hold times
and blocks concurrent GPU faults, binds, and userptr repins.

On the map side, drm_gpusvm_dma_map_pages() also makes an indirect call
through dma_map_account for every mapped chunk, including each 4KB page
and each VRAM chunk that xe_userptr_dma_map_account() immediately skips.

Could this accounting be gated behind a runtime opt-in such as a static
key instead of being always active whenever CONFIG_DEBUG_FS is enabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D10
