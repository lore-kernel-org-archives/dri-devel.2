Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7A6606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh/zZh5t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F231112D93;
	Fri, 11 Dec 2026 07:21:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42D96112D93;
 Fri, 11 Dec 2026 07:21:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 29380445D9;
 Fri, 11 Dec 2026 07:21:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EF01F0092B;
 Fri, 11 Dec 2026 07:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973709;
 bh=5EqR5OgX858qBkucVW7HsbluUEE0ablRLZmS7eivRrM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Fh/zZh5tnuebU/e2jqyCp15Oo0OtYZDgXmabnkkJUkNuex/mlyuTBomuaNGa+2Hve
 ysAQUx4Vm0wE8V3DbQopmizyu3dxfp/T6ZMk2GKeVB09DOtBXcbwXShHH2qnVjnGjn
 iVwurP1dCjSGV5vlXXdVGYz9cvbn6PGacdR0zdSEHQ8VFaZNP5w/69fQbYCqoABdPT
 dikpTstkHMggrsCdHtBJLn6FXb+tChUvY1mrtlVXSGTqSNTmf26cIiO6DY6Ka5F6Ey
 Lzkn/kWVaaxAIBgj+wI0HogAJ15k5ltLXX4CngBYmpm5MvYaJvuqn4QVM3vDNUuuY9
 FH8GPveun2uFQ==
Message-ID: <sashiko-outbox-262764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/29] drm/xe: Implement the ttm_device_funcs.defrag
 callback
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-14-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-14-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:21:48 +0000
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
- [High] drm/xe: xe_bo_defrag() double-maps borrowed pages with unsynced
  sg unmap
- [High] drm/xe: xe_bo_defrag() defers old sg unmap past page lifetime
  and PCI unbind
- [High] drm/xe: xe_bo_defrag() adds dma_fence_array container to
  dma_resv
--

commit 054070df839ecf6aad394950b014c50bc868b03d
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Implement the ttm_device_funcs.defrag callback

This commit implements xe_bo_defrag() as the ttm_device_funcs.defrag
callback for Xe.  It DMA-maps the new tt, invalidates the BO's VMAs,
schedules the GPU copy via xe_migrate_copy_defrag(), and attaches the
resulting fence to the BO's dma_resv.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 3d8d251992a13..f7a9d041f7f1c 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1551,6 +1550,92 @@ static int xe_bo_move(struct ttm_buffer_object *tt=
m_bo, bool evict,

[ ... ]

> +static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
> +			struct ttm_tt *old_tt,
> +			struct ttm_operation_ctx *ctx)
> +{

[ ... ]

> +	/* TTM unmaps the new tt when it unpopulates it on failure. */
> +	ret =3D xe_tt_map_sg(xe, ttm_bo->ttm);
> +	if (ret)
> +		return ret;

[Severity: High]
Can xe_tt_map_sg() double-map borrowed pages and corrupt live BO data
when the other tt is later unmapped?

ttm_bo_defrag() borrows unchanged struct page pointers from old_tt into
the new tt, so xe_tt_map_sg() creates a second DMA_BIDIRECTIONAL mapping
over those pages while old_xe_tt->sg is still mapped.  Since
ttm_pool_defrag_disown() only clears tt->pages[], xe_tt->sg keeps them.

When old_tt is later unpopulated asynchronously on bdev->wq (or new_tt on
an error path), xe_ttm_tt_unpopulate() -> xe_tt_unmap_sg() calls
dma_unmap_sgtable(..., DMA_BIDIRECTIONAL, 0) without
DMA_ATTR_SKIP_CPU_SYNC.

On SWIOTLB or non-coherent hosts on the sg path, userspace can write to a
borrowed page after the copy fence signals but before bdev->wq unmaps
old_tt.  The unsynced unmap then runs arch_sync_dma_for_cpu() and
swiotlb_bounce(), overwriting live data or dropping dirty cache lines.

[Severity: High]
Does deferring old_xe_tt->sg unmapping to the defrag ghost BO allow
borrowed pages to be freed before dma_unmap_sgtable() runs?

After xe_bo_defrag() returns 0, ttm_bo_defrag() transfers ownership of
borrowed pages to the new tt and hands old_tt to a resource-less ghost BO
on bdev->wq via ttm_bo_defrag_release_old_tt().  The ghost BO does not
pin the new tt or its borrowed pages:

CPU0 (shrink / purge / move)      kworker (bdev->wq)
----------------------------      ------------------
                                  [copy fence signals]
xe_bo_shrink()
  ttm_tt_unpopulate(new_tt)
    ttm_pool_free()  /* frees borrowed pages */
                                  ttm_bo_delayed_delete(ghost)
                                    xe_ttm_tt_unpopulate(old_tt)
                                      xe_tt_unmap_sg()
                                        <-- DMA use-after-free

Because xe_tt_unmap_sg() calls dma_unmap_sgtable() with attrs 0, SWIOTLB
bounce-back or non-coherent cache invalidation can corrupt freed or
reallocated pages, and under IOMMU sg fallback those pages remain
DMA-mapped until the delayed work runs.

On PCI unbind, device_remove() -> xe_bo_pci_dev_remove_all() also frees
the new tt's borrowed pages while skipping resource-less ghost BOs, and
pci_dma_cleanup() tears down the default IOMMU domain before
device_unbind_cleanup() flushes xe->ttm.wq in xe_bo_defrag_fini().

[ ... ]

> +	fence =3D xe_migrate_copy_defrag(migrate, bo, res, res, old_xe_tt->sg,
> +				       need_ccs);
> +	xe_pm_runtime_put(xe);
> +	if (IS_ERR(fence))
> +		return PTR_ERR(fence);
> +
> +	dma_resv_add_fence(ttm_bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
> +	dma_fence_put(fence);

[Severity: High]
Can dma_resv_add_fence() here receive a dma_fence_array container from
xe_migrate_copy_defrag()?

Once follow-up commit "drm/xe: Skip self-copies for borrowed pages on
defrag copies" skips borrowed pages in __xe_migrate_copy(), a pass that
emits no copy job returns dma_resv_get_singleton() on bo->ttm.base.resv,
which is a dma_fence_array whenever two or more fences are unsignaled.

On integrated FlatCCS GPUs (such as Lunar Lake) on the non-IOVA path, a
compressible >=3D 1 GiB BO has a trailing 2 MiB extra_pages chunk beyond
xe_bo_size(bo).  When all data chunks are already at order 9 and only
that trailing chunk is upgraded, both passes skip all data pages.

Adding that container back into ttm_bo->base.resv triggers
WARN_ON(dma_fence_is_container(fence)) here and again in
ttm_bo_defrag_release_old_tt(), and a later dma_resv_get_singleton() can
nest dma_fence_array containers and risk kernel stack corruption.

Unwrapping container fences before adding them, or avoiding returning a
dma_fence_array to be re-added to the same dma_resv, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D13
