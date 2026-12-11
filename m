Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C549606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTz2F4zg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 943C910E5C7;
	Fri, 11 Dec 2026 02:26:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D998B10EE07;
 Fri, 11 Dec 2026 02:26:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 16E8560D5F;
 Fri, 11 Dec 2026 02:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55291F0092B;
 Fri, 11 Dec 2026 02:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796956008;
 bh=/QRR+TqUuuS2jhFqlMySPnvmjDiH+VYDVo4SItnMjYE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PTz2F4zgSXktNCGXKf2JVFTX4FGyunvICHmKSKvBD+ixx4w/3cdo38dWzHS0mpSpX
 Dthatj7XXTFWkUXyy74rF/4QAh6AFv3T+HrgkEbUohIlNF2by8kA00dQuTtiwdj76b
 XnsvU2gBGITrCpKY1sUpWQTSSZA5PXtPStmNm+OCy7ZQhdPzZcsogv+tQpveQe9pcZ
 JWEINHmmflDc48/LBne5PrYNrMine3I53CU+1tPbToiuLb2/MFMszAzCkKQG4gVRnG
 zpxLu0Dnh5M+oV6ySBBtgqo5m3kluVyHH9jyumSXgsreC7s7ilfVvw6LECCBNvVcXI
 KFRHajx/mWVVw==
Message-ID: <sashiko-outbox-262369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 25/30] drm/xe: Add packed copy-step IOVA mapping for
 defrag
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-26-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-26-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:26:48 +0000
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
- [Medium] drm/xe: xe_tt_map_iova_copy() over-reserves full-BO IOVA
  range
- [Medium] drm/xe: xe_tt_account_iova_pages() hammers global atomics per
  folio
- [Low] drm/xe: xe_tt_map_iova_copy() duplicates folio walk already in
  copy->links
--

commit 1b597bc5e55d123c14773dcec8f6a02a7ac32d0d
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add packed copy-step IOVA mapping for defrag

This commit adds helpers to diff a defragmented ttm_tt against the old
ttm_tt, map only the changed pages contiguously at the front of an IOVA
reservation for the GPU copy, and transfer the old IOVA reservation and
accounting to the new ttm_tt.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index eff723dad74ba..3d70c32feadac 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -561,6 +561,31 @@ static void xe_tt_unaccount_iova(struct xe_device *x=
e,
>  		}
>  	}
>  }
> +
> +/*
> + * xe_tt_account_iova_pages - account a tt's pages from a full folio walk
> + * @xe: the xe device
> + * @xe_tt: the xe_ttm_tt to account (its @iova_dma_pages must start zero=
ed)
> + *
> + * Walk @xe_tt's pages one folio at a time (the same head-page order wal=
k used
> + * by xe_tt_map_iova()) and account each into xe->mem.dma_mapped_pages[]=
 and
> + * @xe_tt->iova_dma_pages[]. Used to (re)derive accounting that exactly =
matches
> + * the pages a tt is actually mapped with.
> + */
> +__maybe_unused
> +static void xe_tt_account_iova_pages(struct xe_device *xe,
> +				     struct xe_ttm_tt *xe_tt)
> +{
> +	struct ttm_tt *tt =3D &xe_tt->ttm;
> +	unsigned long i =3D 0;
> +
> +	while (i < tt->num_pages) {
> +		unsigned int order =3D ttm_pool_page_order_nodma(tt->pages[i]);
> +
> +		xe_tt_account_iova_add(xe, xe_tt, order);
> +		i +=3D 1UL << order;
> +	}
> +}

[Severity: Medium]
Can xe_tt_account_iova_pages() accumulate counts locally per order before
updating xe->mem.dma_mapped_pages[]?

xe_tt_account_iova_add() executes a device-global atomic_long_add() on
xe->mem.dma_mapped_pages[order] for every folio.  When xe_tt_iova_transfer()
runs on each 32 MiB defrag slice of a 2 GiB order-0 BO under xe_bo_lock(bo),
this performs hundreds of thousands of global atomic updates per slice.

That extends the BO lock hold time and bounces cachelines adjacent to
xe->mem.dma_mapped_pages_svm[] and xe->mem.defrag.lock.  Accumulating into
xe_tt->iova_dma_pages[order] first and applying at most NR_PAGE_ORDERS
atomic_long_add() calls (mirroring xe_tt_unaccount_iova()) avoids this.

[ ... ]

> +__maybe_unused
> +static int xe_tt_map_iova_copy(struct xe_device *xe, struct ttm_tt *new_=
tt,
> +			       const struct xe_tt_iova_copy *copy)
> +{
> +	struct xe_ttm_tt *xe_tt =3D container_of(new_tt, struct xe_ttm_tt, ttm);
> +	struct device *dev =3D xe->drm.dev;
> +	size_t mapped =3D 0;
> +	unsigned int r;
> +	int ret;
> +
> +	xe_assert(xe, xe_tt->iova_eligible);
> +	xe_assert(xe, !xe_tt->use_iova);
> +	xe_assert(xe, !xe_tt->iova_linked);
> +
> +	if (!xe_tt_iova_reserve(xe, new_tt))
> +		return -ENOMEM;

[Severity: Medium]
Does xe_tt_map_iova_copy() need to reserve a full-BO IOVA range via
xe_tt_iova_reserve() when only copy->nr_changed pages are ever linked?

xe_tt_iova_reserve() calls dma_iova_try_alloc() for the full
(size_t)tt->num_pages << PAGE_SHIFT range, leaving the tail unlinked until
xe_tt_iova_transfer() replaces new_tt->iova with old_tt->iova.

Because alloc_iova_fast() requests power-of-two size-aligned ranges under
iovad->iova_rbtree_lock, each 32 MiB defrag slice of a 3 GiB BO searches for
a 4 GiB-aligned 3 GiB gap, causing avoidable -ENOMEM failures and per-CPU
IOVA rcache flushes.

Reserving only (size_t)copy->nr_changed << PAGE_SHIFT via
dma_iova_try_alloc() matches the packed copy mapping without full-BO IOVA
pressure.

> +
> +	for (r =3D 0; r < copy->nr_runs; r++) {
> +		pgoff_t i =3D copy->runs[r].start;
> +		pgoff_t end =3D i + copy->runs[r].count;
> +
> +		while (i < end) {
> +			struct page *page =3D new_tt->pages[i];
> +			unsigned int order =3D ttm_pool_page_order_nodma(page);
> +			size_t len =3D PAGE_SIZE << order;
> +
> +			ret =3D dma_iova_link(dev, &xe_tt->iova,
> +					    page_to_phys(page), mapped, len,
> +					    DMA_BIDIRECTIONAL,
> +					    DMA_ATTR_SKIP_CPU_SYNC);
> +			if (ret)
> +				goto err_unlink;
> +
> +			mapped +=3D len;
> +			i +=3D 1UL << order;
> +		}
> +	}

[Severity: Low]
Can this loop iterate over copy->links instead of re-walking copy->runs and
new_tt->pages[]?

xe_tt_iova_store_run() already recorded each changed folio's phys address
and len in copy->links[].  Iterating over copy->links[] directly avoids
duplicating the folio walk and keeps both the copy-step mapping and finalize
relink driven from the same array.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D25
