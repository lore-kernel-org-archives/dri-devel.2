Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07283606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9xHf3k4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72A74113141;
	Fri, 11 Dec 2026 02:22:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B2D810E354;
 Fri, 11 Dec 2026 02:22:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ED61061103;
 Fri, 11 Dec 2026 02:22:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85B571F0093B;
 Fri, 11 Dec 2026 02:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955727;
 bh=etbuxNneJteLU5BT4YyR+Rw7B1bxxO2ZrqWAzR/ekqw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=l9xHf3k4M08u+5UMsqoNIOvFK2f5fDoBxASnG6nG2ASi60/JN4Fx4boc6KCldIncX
 iC85MduKkMHHt4KQkS1hFbksmflbgXjRPHaysv2CVRHQ5n1eCd6xf/u7jE7GcMO3YR
 nPhfz9/WlZM0Z1j2rksmwNE9W+ogl3QpquvQz+Yjp9DfvyTamChDUi8tVx6/xMQw3x
 jKmJH4OwA0XiSaVZTOQM0VqeGZ6/HBeEQBLGLjPmzPnAqaCY8uCykxxRJtpec/6hs8
 yEmEjrLyAlAsuM32URlrXRitWV2ciXAzWNkNwZHxpvDMiN8Y1JHWkjxiLODnWkTz+2
 BuEwdvtTvGW7g==
Message-ID: <sashiko-outbox-262364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/30] drm/xe: Implement the ttm_device_funcs.defrag
 callback
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-14-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-14-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:22:07 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] drm/xe: unzeroed defrag pages readable via
  xe_bo_vm_access() before copy
- [High] drm/xe: xe_bo_defrag() double-maps borrowed pages with unsynced
  sg unmap
- [High] drm/xe: xe_bo_defrag() defers old sg unmap past borrowed page
  lifetime
- [High] drm/xe: TOCTOU race on xe_wedged() and banned migrate queue in
  xe_bo_defrag()
- [Medium] drm/xe: defrag fence triggers dma_resv container WARN_ON in
  TTM
- [Medium] drm/xe: non-IOVA xe_bo_defrag() CCS pass copies borrowed
  pages
--

commit 699e44b9b949f13240391cd3b430ef1f130ec23b
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Implement the ttm_device_funcs.defrag callback

This patch implements xe_bo_defrag() and wires it up as
ttm_device_funcs.defrag so TTM can re-back system-memory Xe BOs with
beneficial-order pages.  It DMA-maps the new tt, invalidates existing
VMAs, schedules an asynchronous GPU copy via xe_migrate_copy_defrag(),
and attaches the resulting fence to the BO's reservation object.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 382f4664287c9..580d2a47c0b22 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1547,6 +1546,87 @@ static int xe_bo_move(struct ttm_buffer_object *tt=
m_bo, bool evict,
>  	return ret;
>  }
> =20
> +static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
> +			struct ttm_tt *old_tt,
> +			struct ttm_operation_ctx *ctx)
> +{

[ ... ]

> +	/* Wedged queues skip submission, don't commit uncopied backing. */
> +	if (xe_wedged(xe))
> +		return -ENODEV;

[Severity: High]
Can a concurrent wedge or banned migrate queue still commit uncopied,
unzeroed pages after this check?

xe_wedged() is tested once before xe_bo_move_notify() can sleep in
xe_bo_trigger_rebind() -> dma_resv_wait_timeout(), and before the
asynchronous copy runs on migrate->q.  Neither __xe_migrate_copy() nor
xe_migrate_job_push() checks whether the device is wedged or migrate->q
is banned.  During a PCIe FLR, xe_pci_reset_prepare() wedges the device
and kills migrate->q without draining in-flight migrate copies:

CPU0                              CPU1
xe_bo_defrag()
  if (xe_wedged(xe)) /* false */
  xe_bo_move_notify()
    dma_resv_wait_timeout()
                                  xe_pci_reset_prepare()
                                    xe_wedge_get(xe)
                                    xe_device_suspend()
                                      guc_exec_queue_kill(migrate->q)
  xe_migrate_copy_defrag()
  return 0  <-- new_tt committed
  /* guc_exec_queue_run_job() skips copy;
   * ghost BO frees old_tt on errored fence */
                                  xe_pci_reset_done()
                                    xe_wedge_put(xe)

Because ttm_pool_prealloc_fill() allocates replacement pages with
GFP_USER (without __GFP_ZERO), skipping the copy silently loses the BO's
data and exposes uninitialized physical RAM once the device unwedges (or
even while wedged via xe_bo_vm_access(), which does not check
xe_wedged()).  A banned migrate->q under xe.wedged=3D0 hits the same path
without xe_wedged() ever being set.

> +	ret =3D dma_resv_reserve_fences(ttm_bo->base.resv, 1);
> +	if (ret)
> +		return ret;
> +
> +	/* TTM unmaps the new tt when it unpopulates it on failure. */
> +	ret =3D xe_tt_map_sg(xe, ttm_bo->ttm);
> +	if (ret)
> +		return ret;

[Severity: High]
Does mapping all of ttm_bo->ttm here create a conflicting second DMA
mapping for pages borrowed from old_tt?

ttm_bo_defrag() copies unchanged struct page pointers from old_tt into
new_tt, so xe_tt_map_sg() creates a second live DMA_BIDIRECTIONAL mapping
while old_xe_tt->sg is still mapped.  ttm_pool_defrag_disown() only
clears tt->pages[] and leaves xe_tt->sg intact, and xe_tt_unmap_sg()
later calls dma_unmap_sgtable(..., DMA_BIDIRECTIONAL, 0) without
DMA_ATTR_SKIP_CPU_SYNC.

Once the copy fence signals, userspace can fault and write to a borrowed
page before ttm_bo_delayed_delete() unmaps old_xe_tt->sg.  On SWIOTLB
this bounces old_tt's stale pre-defrag buffer back over the live page,
and on non-coherent DMA hosts it invalidates dirty CPU cache lines,
silently corrupting the BO.  On an error unwind after xe_tt_map_sg(),
unpopulating new_tt similarly invalidates dirty CPU cache lines on
old_tt's live borrowed pages because xe_tt_map_sg() skipped syncing on
map.  Later patches in this series avoid double-mapping on the IOVA
path, but the sg fallback path remains affected.

[Severity: High]
Can old_xe_tt->sg be unmapped after the borrowed pages have already been
freed back to the buddy allocator?

After xe_bo_defrag() returns 0, ttm_bo_defrag_release_old_tt() moves
old_tt to a resource-less ghost BO destroyed asynchronously on bdev->wq.
The ghost pins struct ttm_buffer_object, not new_tt's pages, so as soon
as the copy fence signals, another path can unpopulate new_tt and free
the borrowed pages before the ghost runs:

CPU0                              kworker (bdev->wq)
xe_bo_shrink() / xe_ttm_bo_purge()
  /* copy fence signaled */
  ttm_tt_unpopulate(new_tt)
    __free_pages_gpu_account(P)
                                  ttm_bo_delayed_delete(ghost)
                                    xe_tt_unmap_sg(xe, old_tt)
                                      dma_unmap_sgtable(old_xe_tt->sg)
                                        <-- use-after-free on P

Because xe_tt_unmap_sg() passes attrs 0, SWIOTLB bounce-back or
non-coherent cache invalidation can corrupt pages already reallocated to
another owner, and under IOMMU sg fallback the freed pages stay mapped
to the GPU until the work item runs.  On PCI unbind,
xe_bo_pci_dev_remove_all() and pci_dma_cleanup() also run before devm
teardown flushes xe->ttm.wq.

[ ... ]

> +	fence =3D xe_migrate_copy_defrag(migrate, bo, res, res, old_xe_tt->sg,
> +				       need_ccs);

[Severity: Medium]
On FlatCCS integrated GPUs using the non-IOVA path, does the CCS pass in
xe_migrate_copy_defrag() re-copy borrowed pages across the entire BO?

Later patches in this series skip borrowed pages for the data pass and
for IOVA-packed CCS passes, but the non-IOVA fallback still invokes
__xe_migrate_copy() with dst_packed_pages =3D 0.  In that mode
XE_MIGRATE_COPY_DEFRAG_CCS falls through to xe_migrate_ccs_copy() over
every 4 MB chunk of the BO even for unchanged borrowed pages.  With the
budget-sliced defrag worker upgrading large BOs in 32 MB slices, each
partial pass re-copies CCS metadata for the whole BO, turning an O(N)
defrag into O(N^2 / B) migrate jobs and CCS transfers.

> +	xe_pm_runtime_put(xe);
> +	if (IS_ERR(fence))
> +		return PTR_ERR(fence);
> +
> +	dma_resv_add_fence(ttm_bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
> +	dma_fence_put(fence);

[Severity: Medium]
Does adding the copy fence to ttm_bo->base.resv trip
WARN_ON(dma_fence_is_container(fence)) when TTM releases old_tt?

For VM-private BOs, ttm_bo->base.resv is the shared xe_vm_resv(vm),
which can already hold unsignaled DMA_RESV_USAGE_KERNEL fences from
another context such as VM binds in xe_pt_update_ops_run().  When
xe_bo_defrag() returns 0, ttm_bo_defrag_release_old_tt() calls
dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_KERNEL, &fence) and
passes the result straight to dma_resv_add_fence(&ghost->base._resv,
...).  With two or more unsignaled kernel fences,
dma_resv_get_singleton() returns a dma_fence_array container, tripping
the container WARN_ON() in dma_resv_add_fence().  Unwrapping the fences
(or passing the copy fence directly) before adding them to the ghost
reservation would avoid this.

> +	xe_bo_defrag_update(bo);
> +
> +	return 0;

[Severity: Critical]
Can userspace read uninitialized physical memory from the new tt via
xe_bo_vm_access() before the asynchronous GPU copy finishes?

ttm_pool_prealloc_fill() allocates replacement pages with GFP_USER
without __GFP_ZERO, and xe_bo_defrag() returns 0 immediately while
bo->ttm already points at new_tt and the GPU copy is queued behind any
in-flight DMA_RESV_USAGE_BOOKKEEP fences.  On a non-fault-mode VM where
xe_bo_trigger_rebind() does not wait for bookkeeping fences, a long GPU
job keeps the copy stalled after the BO lock is released.

During that window, reading the BO's mmap through /proc/self/mem or
process_vm_readv() enters xe_bo_vm_access() -> ttm_bo_access() ->
ttm_bo_vm_access_kmap(), which kmaps bo->ttm->pages without waiting for
DMA_RESV_USAGE_KERNEL fences and copies the unzeroed pages directly to
userspace.  Waiting for DMA_RESV_USAGE_KERNEL fences in xe_bo_vm_access()
(or ttm_bo_access()) would close this leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D13
