Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E719606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nR/n6NgH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7148113142;
	Fri, 11 Dec 2026 02:17:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3BE0113122;
 Fri, 11 Dec 2026 02:17:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 47E906133C;
 Fri, 11 Dec 2026 02:17:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6D161F0093B;
 Fri, 11 Dec 2026 02:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955455;
 bh=/vpZJK137UFcCdCHq83qPmlUb6uANGhAFtp+duNwNCk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nR/n6NgHXc7uNBoLnsk4ce2AjFAfYkrxFc98MFSTVNtBIsN9G2qx8djpw4TDgpHGb
 dYP/abf3QcOp2mcOnA5bBlzLywnu+SGuOJlAmeStnoqdicqBrzDeOJVpwqGu/HPQI/
 l273oDHkF5h5i/kRgHpju/GWmR9FkMsiCCmKoTd4Lsg6TrstM+e4Ulv7JrU2r65gtS
 /Nsfav2ELxduOHLQnIbj7rai1PfmOSPdrEBFRaifVbRjMwK5IM+7BH8I3/EnJmG2U9
 M5KWvRbwV1JYazjSfzA3DqA25bnW+6JMPSjoJMV18nBlPz2Ax5+P9H8XuaIYCBUwPR
 8SAWPAZBC/Y3Q==
Message-ID: <sashiko-outbox-262357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/30] drm/xe: Add debugfs stats for DMA-mapped pages
 per order
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-11-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-11-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:17:34 +0000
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
- [Medium] drm/xe: dma_map_account defeats O(1) IOVA unmap in
  __drm_gpusvm_unmap_pages()
- [Medium] drm/xe: unbatched global atomics in DMA-mapped page
  accounting
--

commit 999682d48192ecca138eab61bfd860096da2c8ce
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/xe: Add debugfs stats for DMA-mapped pages per order

This commit adds per-page-order DMA-mapped page accounting for TTM buffer
objects and GPU SVM/userptr ranges, exposed via a new dma_mapped_pages
debugfs file when CONFIG_DEBUG_FS is enabled.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe1..ff5610ba4b740 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -398,6 +398,50 @@ struct xe_ttm_tt {

[ ... ]

> +static void xe_tt_account_dma_pages(struct xe_device *xe,
> +				    struct xe_ttm_tt *xe_tt, int sign)
> +{
> +	struct scatterlist *sg;
> +	unsigned int i;
> +
> +	for_each_sgtable_sg(xe_tt->sg, sg, i) {
> +		unsigned long nr_pages =3D sg->length >> PAGE_SHIFT;
> +
> +		while (nr_pages) {
> +			unsigned int order =3D min_t(unsigned int,
> +						   __fls(nr_pages),
> +						   MAX_PAGE_ORDER);
> +			unsigned long chunk =3D 1UL << order;
> +
> +			atomic_long_add((long)chunk * sign,
> +					&xe->mem.dma_mapped_pages[order]);
> +
> +			nr_pages -=3D chunk;
> +		}
> +	}
> +}

[Severity: Medium]
Will the unbatched atomic_long_add() calls on xe->mem.dma_mapped_pages[]
and xe->mem.dma_mapped_pages_svm[] cause cacheline contention on hot map
and unmap paths?

In xe_tt_account_dma_pages(), atomic_long_add() executes inside the inner
loop for every scatterlist segment and MAX_PAGE_ORDER chunk, so a
fragmented 1GB BO performs up to 262,144 device-global atomic updates on
map and again on unmap.

xe_userptr_dma_map_account() similarly executes a global atomic_long_add()
per dma_addr[] entry across concurrent page fault workers and userptr
threads.  Because CONFIG_DEBUG_FS is enabled on most production kernels,
this adds cross-CPU atomic traffic to normal BO and SVM/userptr paths for
debugfs-only counters.

Accumulating per-order deltas in a local NR_PAGE_ORDERS array in
xe_tt_account_dma_pages(), or using per-CPU counters like
xe_gt_stats_init() does, would avoid this contention.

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
Does unconditionally registering dma_map_account here (and in
xe_userptr_gpusvm_ops) turn O(1) IOVA unmaps in __drm_gpusvm_unmap_pages()
into O(npages) loops?

drivers/gpu/drm/drm_gpusvm.c:__drm_gpusvm_unmap_pages() {
    ...
		for (i =3D 0, j =3D 0;
		     (!use_iova || dpagemap || needs_account) && i < npages; j++) {
			const struct drm_pagemap_addr *addr =3D
				contiguous ? &addrs[0] : &addrs[j];
    ...
			if (needs_account)
				gpusvm->ops->dma_map_account(gpusvm, addr, -1);

			i +=3D 1 << addr->order;
		}
    ...
}

Whenever CONFIG_DEBUG_FS is enabled, needs_account is always true, so even
after dma_iova_unlink() unmaps a system-memory range in bulk,
__drm_gpusvm_unmap_pages() still walks every entry.  For folded order-0
IOVA mappings this runs npages indirect calls (262,144 iterations for a
1GB userptr VMA) while holding vm->svm.gpusvm.notifier_lock in write mode
during MMU notifier invalidations, stalling concurrent munmap(), reclaim,
and GPU page faults.

Passing the folded range count in one call or gating the callback behind
an opt-in debug option would preserve the O(1) IOVA unmap fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D10
