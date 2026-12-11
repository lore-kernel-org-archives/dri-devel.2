Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D276606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUVf7bTu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81C1C10E4C7;
	Fri, 11 Dec 2026 02:34:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 034CE10E429;
 Fri, 11 Dec 2026 02:34:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B20D342482;
 Fri, 11 Dec 2026 02:34:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787EC1F0092B;
 Fri, 11 Dec 2026 02:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796956486;
 bh=/JVO3Emg1WsiUqFYFLdRl8DS3Mnc/cMzptYCKKguUOU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YUVf7bTukDuaXOYjFtIFWhTFpwtgy5mv/f3faHHiX0bfnrWnjZKCpieHcimC97O9E
 vVN/sPsRxN4hJcyBO4XKCusJyMYNsdWLpw71i5s+H0q5X2jlm/mAlTzoAkMZNKdxsi
 ZHh+y0v0r6OxOqzK6L2jhu5Dib0R+suy8H3FkKbKbgIt5RVOni1DfRIdEN3+l68Jzv
 qpESsYu33yuFhBvKq/4TYUQsuQDO25wA6ZsiQqqVEQT+Dcw8CxyfHtFhhIYSj9SxXL
 cX4EDtbCBU2Xp25ectmcJWomROBkGtBFXuN4biVSshsIVQq0USJTRTyJKfVW87b5qT
 WZ2dg12ZkCZwA==
Message-ID: <sashiko-outbox-262383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 23/30] drm/xe: Use IOVA-based DMA mapping for
 eligible tt BOs
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-24-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-24-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:34:46 +0000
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
- [High] drm/xe: display-pinned scanout BOs retain IOVA mappings past
  hot-unplug
- [High] drm/xe: IOVA mappings can escape xe_bo_pci_dev_remove_all() on
  unplug
- [Medium] drm/xe: 32-bit size_t shift overflow in xe_tt_iova_reserve()
  with CCS
- [Medium] drm/xe: xe_tt_unmap_iova() bypasses IOMMU lazy flush queue on
  unmap
- [Medium] drm/xe: unbatched per-folio global atomic in
  xe_tt_account_iova_add()
--

commit df64fc7fa1e57753315ac35401154d99e7e4fcac
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Use IOVA-based DMA mapping for eligible tt BOs

This commit adds an IOVA-based DMA mapping backend for eligible ttm_tt
buffer objects as an alternative to scatter-gather lists, and updates
resource cursor users to walk either mapping type via xe_res_first_tt().

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index eb6eaadb02a8f..4c1279432c858 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -489,6 +526,52 @@ static void xe_tt_account_dma_pages(struct xe_device=
 *xe,
>  }
>  #endif
> =20
> +#if IS_ENABLED(CONFIG_DEBUG_FS)
> +static void xe_tt_account_iova_add(struct xe_device *xe,
> +				   struct xe_ttm_tt *xe_tt, unsigned int order)
> +{
> +	unsigned long chunk =3D 1UL << order;
> +
> +	xe_tt->iova_dma_pages[order] +=3D chunk;
> +	atomic_long_add(chunk, &xe->mem.dma_mapped_pages[order]);
> +}

[Severity: Medium]
Should the global atomic_long_add() be batched after dma_iova_sync()
instead of running on every folio in xe_tt_map_iova()?

xe_tt_account_iova_add() already accumulates per-order totals in
xe_tt->iova_dma_pages[order], and xe_tt_unaccount_iova() already batches
the subtraction to at most NR_PAGE_ORDERS atomics.  For a fragmented
256 MiB BO of order-0 pages, mapping currently performs 65,536 atomic
RMWs on the shared xe->mem.dma_mapped_pages[0] cacheline (and then undoes
them on failure), causing cross-CPU cacheline bouncing under concurrent
BO mapping or defrag.  Flushing xe_tt->iova_dma_pages[] once after
dma_iova_sync() succeeds bounds this to at most NR_PAGE_ORDERS atomics
per BO and zero on error.

[ ... ]

> @@ -535,28 +618,197 @@ static void xe_tt_unmap_sg(struct xe_device *xe, s=
truct ttm_tt *tt)
>  	}
>  }
> =20
> +static bool xe_tt_iova_reserve(struct xe_device *xe, struct ttm_tt *tt)
>  {
> -	struct ttm_tt *tt =3D bo->ttm.ttm;
>  	struct xe_ttm_tt *xe_tt =3D container_of(tt, struct xe_ttm_tt, ttm);
> =20
> -	return xe_tt->sg;
> +	if (xe_tt->use_iova)
> +		return true;
> +
> +	if (!xe_tt->iova_eligible)
> +		return false;
> +
> +	if (!dma_iova_try_alloc(xe->drm.dev, &xe_tt->iova, 0,
> +				(size_t)tt->num_pages << PAGE_SHIFT))
> +		return false;
> +
> +	xe_tt->use_iova =3D true;
> +	return true;
> +}

[Severity: Medium]
Can (size_t)tt->num_pages << PAGE_SHIFT overflow on 32-bit kernels when
FlatCCS extra pages are present?

xe_gem_create_ioctl() allows BO sizes up to SIZE_MAX, and
xe_ttm_tt_create() adds FlatCCS extra_pages on top when calling
ttm_tt_init(), which can push tt->num_pages to or past
1UL << (32 - PAGE_SHIFT).  Truncating the shift to 32-bit size_t either
passes size 0 to dma_iova_try_alloc() (triggering WARN_ON_ONCE(!size))
or reserves an undersized IOVA range modulo 4 GiB, causing
xe_tt_map_iova() to link pages past the reservation and wrap mapped.

Falling back to the sg path when tt->num_pages > (SIZE_MAX >> PAGE_SHIFT)
would avoid the overflow.

[ ... ]

> +static void xe_tt_unmap_iova(struct xe_device *xe, struct ttm_tt *tt)
> +{
> +	struct xe_ttm_tt *xe_tt =3D container_of(tt, struct xe_ttm_tt, ttm);
> +
> +	if (!xe_tt->use_iova)
> +		return;
> +
> +	if (xe_tt->iova_linked) {
> +		/*
> +		 * Unmap with attrs 0 (matching the sg unmap path) so that the
> +		 * CPU copy-back sync is performed for non-coherent or bounced
> +		 * (SWIOTLB) mappings, even though the link was done with
> +		 * DMA_ATTR_SKIP_CPU_SYNC.
> +		 */
> +		dma_iova_destroy(xe->drm.dev, &xe_tt->iova,
> +				 dma_iova_size(&xe_tt->iova),
> +				 DMA_BIDIRECTIONAL, 0);
> +		xe_tt_unaccount_iova(xe, xe_tt);
> +		xe_tt->iova_linked =3D false;
> +	} else {
> +		dma_iova_free(xe->drm.dev, &xe_tt->iova);
> +	}
> +
> +	xe_tt->use_iova =3D false;
> +}

[Severity: Medium]
Does switching to dma_iova_destroy() bypass the IOMMU lazy flush queue
and regress unmap performance on x86?

Under the default CONFIG_IOMMU_DEFAULT_DMA_LAZY=3Dy on x86, the previous
dma_unmap_sgtable() -> __iommu_dma_unmap() path sets
iotlb_gather.queued and defers IOTLB invalidations to the per-CPU flush
queue.  In contrast, dma_iova_destroy() -> dma_iova_unlink() never sets
iotlb_gather.queued and always calls iommu_iotlb_sync() synchronously.

On Intel VT-d, every eligible TT BO unmap (destruction, eviction, shrinker
purge, or defrag) will now take domain->cache_lock and busy-spin in
qi_submit_sync() with IRQs disabled, degrading throughput and tail
latency under BO churn.

[ ... ]

> @@ -771,6 +1023,11 @@ static struct ttm_tt *xe_ttm_tt_create(struct ttm_b=
uffer_object *ttm_bo,
>  		}
>  	}
> =20
> +	xe_tt->iova_eligible =3D ttm_bo->type !=3D ttm_bo_type_sg &&
> +		!(bo->flags & (XE_BO_FLAG_GGTT | XE_BO_FLAG_GGTT_ALL |
> +			       XE_BO_FLAG_PINNED)) &&
> +		use_dma_iommu(xe->drm.dev);
> +
>  	return tt;
>  }

[Severity: High]
Can display-pinned scanout BOs on integrated GPUs retain IOVA mappings
past PCI hot-unplug and crash in iommu_get_dma_domain()?

User scanout BOs carry none of XE_BO_FLAG_GGTT, XE_BO_FLAG_GGTT_ALL, or
XE_BO_FLAG_PINNED, so they are marked iova_eligible.  On !IS_DGFX(xe),
__xe_pin_fb_vma() validates the BO into XE_PL_TT and pins it via
xe_bo_pin_account() without adding it to xe->pinned.late.external.

During hot-unplug, intel_atomic_commit_tail() defers plane unpinning from
drm_atomic_helper_shutdown() onto display->wq.cleanup, which is not
flushed until devm xe_display_fini() runs after xe_bo_pci_dev_remove_all():

CPU0 (hot-unplug)                 display->wq.cleanup
xe_device_remove()
  xe_display_unregister()
    drm_atomic_helper_shutdown()
      queue_work(cleanup_work)
  drm_dev_unplug()
  xe_bo_pci_dev_remove_all()
    evict_all() (skips pinned BO)
    remove_pinned() (not on list)
                                  intel_atomic_cleanup_work()
                                    __xe_unpin_fb_vma()
                                      xe_bo_unpin_account()
  ...
  iommu_deinit_device()
    dev->iommu_group =3D NULL
  (user closes DRM fd)
  xe_ttm_tt_unpopulate()
    xe_tt_unmap_iova()
      dma_iova_destroy()
        iommu_get_dma_domain()  <-- NULL pointer dereference

Unlike the previous dma_unmap_sg_attrs() path, which checks
use_dma_iommu() and skips the IOMMU once dev->iommu_group is cleared,
dma_iova_destroy() -> dma_iova_unlink() unconditionally dereferences
dev->iommu_group->default_domain.

[ ... ]

> @@ -2672,6 +2942,8 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
>  					  DMA_BIDIRECTIONAL);
>  			ttm_bo->sg =3D NULL;
>  			xe_tt->sg =3D NULL;
> +		} else if (xe_tt->use_iova) {
> +			xe_tt_unmap_iova(ttm_to_xe_device(ttm_bo->bdev), tt);
>  		} else if (xe_tt->sg) {
>  			xe_tt_unmap_sg(ttm_to_xe_device(ttm_bo->bdev),
>  				       &xe_tt->ttm);

[Severity: High]
Can an IOVA-mapped external BO escape both ttm_resource_manager_evict_all()
and xe_bo_pci_dev_remove_pinned() during hot-unplug?

xe_bo_pci_dev_remove_all() drains XE_PL_TT before walking
xe->pinned.late.external.  If a DMA-BUF importer unpins an external BO in
the window between those two steps, xe_bo_account_unpin() removes it from
xe->pinned.late.external without unmapping its IOVA:

CPU0 (hot-unplug)                 CPU1 (DMA-BUF importer)
xe_bo_pci_dev_remove_all()
  ttm_resource_manager_evict_all(XE_PL_TT)
    (skips pinned external BO)
                                  xe_dma_buf_unpin()
                                    xe_bo_unpin_external()
                                      xe_bo_account_unpin()
                                        list_del_init(&bo->pinned_link)
                                      ttm_bo_unpin()
  xe_bo_pci_dev_remove_pinned()
    (misses BO, now off list)
...
iommu_deinit_device()
  dev->iommu_group =3D NULL
(user closes GEM/DMA-BUF fd)
xe_ttm_tt_unpopulate()
  xe_tt_unmap_iova()
    dma_iova_destroy()
      iommu_get_dma_domain()  <-- NULL pointer dereference

Separately, if an exported BO is already pinned by __xe_pin_fb_vma() when
xe_dma_buf_pin() calls xe_bo_pin_external(), first_pin is false so the BO
is never added to xe->pinned.late.external and deterministically escapes
xe_bo_pci_dev_remove_all() with the same NULL pointer dereference on
teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D23
