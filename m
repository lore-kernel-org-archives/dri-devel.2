Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA6C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzBKCNm0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1EFD10FDCC;
	Wed, 16 Dec 2026 06:11:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 163F010FCC1;
 Wed, 16 Dec 2026 06:10:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5F4F2601EC;
 Wed, 16 Dec 2026 06:10:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F119E1F01562;
 Wed, 16 Dec 2026 06:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401456;
 bh=9zrpB41H5qhuXjRv5KdQfQn5CjhfWnzLjde9KN+EK8o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AzBKCNm0hW7BV2jhqk7P0Pve8W6dTksRhFMDLX2U6LzSbLKmiriltx+3Al5ePT6vG
 3d0SYDSe7ZLzG9/S0NDpoyoorxyaaXFQ6/BGyI6PgnmhrJ0TPgtvxmZr15gmV0Giwv
 99LIskEMQ5DCyGcLAobRfTAj2UWz62hKGPLt6NMhW+TajywrDOqJBcz9dAbL0eje3v
 oC9/wEFsmiKCN7yjr1N692LhZmxf/2DKVmjdi7noG3usvY/qujDrQe8+uVKBLrdEPg
 jNJHn6uHZTsrvU7tyiGyHLbrzls6+9vVL7aT4tGhJbiSm9sHm1pgI8CGXU3HQWCgpE
 SEH7ANncT4XOg==
Message-ID: <sashiko-outbox-272261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 15/29] drm/xe: Add a page defragmentation worker
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-16-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-16-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:10:55 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/xe: xe_bo_defrag_suspend() can deadlock PCIe FLR on a hung
  GPU
- [Medium] drm/xe: 32 MiB slicing in xe_bo_defrag_worker() repeats
  full-BO work
- [Medium] drm/xe: xe_bo_defrag_worker() can starve defrag list behind
  head BO
- [Medium] drm/xe: xe_ttm_tt_populate() disables reclaim for
  non-defraggable BOs
- [Medium] drm/xe: xe_bo_defrag_one() waits uninterruptibly on GPU under
  BO/VM lock
- [Medium] drm/xe: TTM WC/UC page pool bypass in xe_bo_defrag_one()
  preallocation
- [Medium] drm/xe: prepare_device_for_reset() does not stop
  xe_bo_defrag_worker()
- [Medium] drm/xe: defrag runtime resume kick and put defer autosuspend
  on failures
- [Low] drm/xe: xe_bo_defrag_worker() mixes cleanup guards with goto out
--

commit b1b26d618fc3e5fba9b85d417e0e4e1788f36b8b
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add a page defragmentation worker

This commit adds a delayed background worker that walks the per-device
defrag list to upgrade sub-optimal BO backing pages to the beneficial
order via ttm_bo_defrag(), and pauses or re-arms it across suspend, FLR,
shutdown, and runtime PM transitions. It also enables beneficial-order
reclaim backoff during xe_ttm_tt_populate().

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index f69b8702a990a..844e419305c3f 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -744,6 +777,13 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm=
_dev, struct ttm_tt *tt,
>  	    !(tt->page_flags & TTM_TT_FLAG_EXTERNAL_MAPPABLE))
>  		return 0;
> =20
> +	/*
> +	 * Back off reclaim at the beneficial order: the defrag worker upgrades
> +	 * sub-optimal pages later, with the beneficial-order allocations done
> +	 * outside of any lock.
> +	 */
> +	ctx->beneficial_reclaim_backoff =3D xe_bo_defrag_supported(xe);
> +
>  	if (ttm_tt_is_backed_up(tt) && !xe_tt->purgeable) {

[Severity: Medium]
Does this disable beneficial-order reclaim for BOs that the defrag worker
will never upgrade?

Setting beneficial_reclaim_backoff causes ttm_pool_alloc_page() to clear
__GFP_RECLAIM and skip __GFP_RETRY_MAYFAIL for order-9 allocations, while
xe_bo_needs_defrag() excludes kernel BOs, non-SYSTEM BOs, and pinned BOs.
For example, integrated display scanout framebuffers in __xe_pin_fb_vma()
populate via xe_bo_validate() and are immediately pinned, so under mild
fragmentation they fall back to sub-2 MiB pages for their entire lifetime
with no background defrag path to recover TLB efficiency.

[ ... ]

> @@ -1186,17 +1226,179 @@ int xe_ttm_bo_purge(struct ttm_buffer_object *tt=
m_bo, struct ttm_operation_ctx *

[ ... ]

> +void xe_bo_defrag_suspend(struct xe_device *xe)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	scoped_guard(spinlock, &xe->mem.defrag.lock)
> +		xe->mem.defrag.suspended++;
> +
> +	cancel_delayed_work_sync(&xe->mem.defrag.worker);
> +
> +	if (!xe_bo_defrag_supported(xe))
> +		return;
> +
> +	/*
> +	 * Not on a wedged device, which includes one being prepared for a PCI
> +	 * reset: the hardware may be hung, and the GT reset that would complete
> +	 * a hung copy is skipped while wedged, so the wait might never end.
> +	 */
> +	if (xe_wedged(xe))
> +		return;

[Severity: High]
Can cancel_delayed_work_sync() deadlock PCIe FLR preparation when the GPU
is hung?

CPU0 (xe_pci_reset_prepare)       CPU1 (xe_bo_defrag_worker)
                                  xe_bo_defrag_one()
                                    ... -> xe_bo_trigger_rebind()
                                      dma_resv_wait_timeout(...)
xe_wedge_get(xe)
xe_device_suspend(..., true)
  xe_bo_defrag_suspend(xe)
    cancel_delayed_work_sync()    <-- deadlocks waiting for CPU1
  xe_gt_flr_prepare(gt)           (never reached)

Because xe_pci_reset_prepare() calls xe_wedge_get(xe) before
xe_device_suspend(), gt_reset_worker() aborts while xe_wedged(xe) is true.
Under the default wedge mode, guc_exec_queue_timedout_job() keeps
requeuing resets without signaling hung fences, so the worker waits
forever with MAX_SCHEDULE_TIMEOUT while xe_bo_defrag_suspend() blocks
xe_device_suspend() from reaching xe_gt_flr_prepare() to tear down queues
and signal those fences.

[ ... ]

> @@ -1306,6 +1513,260 @@ static void xe_bo_defrag_update(struct xe_bo *bo)

[ ... ]

> +static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> +			    u64 budget, u64 *consumed, bool *needs_more)
> +{
> +	struct ttm_operation_ctx ctx =3D {};

[Severity: Medium]
Can xe_bo_defrag_one() hold the BO or VM dma_resv lock across an unbounded,
uninterruptible GPU wait?

With ctx zero-initialized (no_wait_gpu and interruptible both false),
ttm_bo_defrag() -> xe_bo_defrag() -> xe_bo_move_notify() ->
xe_bo_trigger_rebind() calls dma_resv_wait_timeout() with
MAX_SCHEDULE_TIMEOUT under bo->ttm.base.resv for fault-mode VMs and
xe_device_is_l2_flush_optimized() integrated GPUs.  That stalls concurrent
xe_exec_ioctl(), xe_vm_bind_ioctl(), and faults on the VM, and blocks
cancel_delayed_work_sync() in xe_bo_defrag_suspend() during suspend, FLR,
or shutdown.

[ ... ]

> +	ret =3D ttm_pool_prealloc_fill(pool, caching, &pp, want);
> +	if (ret)
> +		goto out;
> +	if (!pp.count) {
> +		ret =3D -ENOMEM;
> +		goto out;
> +	}

[ ... ]

> +out:
> +	ttm_pool_prealloc_fini(pool, &pp);
> +	return ret;
> +}

[Severity: Medium]
Does ttm_pool_prealloc_fill() bypass the TTM WC/UC page pools for
write-combined and uncached BOs on x86 integrated GPUs?

Unlike ttm_pool_iter_acquire_page(), ttm_pool_prealloc_fill() allocates
fresh order-9 buddy pages via ttm_pool_alloc_page() and changes their
caching via set_pages_array_wc()/set_pages_array_uc() without checking
ttm_pool_type_take() first, and ttm_pool_prealloc_fini() frees unused
chunks back via set_pages_wb() instead of ttm_pool_type_give().  This can
stall or fail with -ENOMEM even when idle zeroed WC/UC pages sit in the
pool, and triggers unnecessary cross-CPU PAT/TLB shootdowns.

[ ... ]

> +	/*
> +	 * A wedged device (declared wedged or prepared for a PCI reset) skips
> +	 * GPU submission, so a defrag move would commit uncopied backing and
> +	 * free the old pages. Leave the BOs alone; retry with backoff if the
> +	 * wedge may clear (PCI error recovery), stop if it is permanent.
> +	 */
> +	if (xe_wedged(xe)) {
> +		if (!xe_wedged_permanent(xe)) {
> +			guard(spinlock)(&xe->mem.defrag.lock);
> +
> +			xe->mem.defrag.interval_ms =3D
> +				min(xe->mem.defrag.interval_ms * 2,
> +				    (unsigned int)XE_BO_DEFRAG_INTERVAL_MAX_MS);
> +			xe_bo_defrag_schedule_locked(xe, false);
> +		}
> +		goto out;
> +	}

[Severity: Medium]
Can xe_bo_defrag_worker() still run concurrently with pci_disable_device()
and Secondary Bus Reset during PCI error or RAS reset recovery?

CPU0 (xe_bo_defrag_worker)        CPU1 (prepare_device_for_reset)
if (xe_wedged(xe)) // false
xe_bo_defrag_one()
  xe_bo_defrag()
    if (xe_wedged(xe)) // false
                                  xe_wedge_get(xe)
                                  xe_gt_wedge_declare(gt)
                                  flush_work(&gt->wedge.worker)
                                  pci_disable_device(pdev)
    xe_bo_move_notify()
    xe_migrate_copy_defrag()      <-- runs during PCI disable / SBR

prepare_device_for_reset() in drivers/gpu/drm/xe/xe_pci_error.c does not
call xe_bo_defrag_suspend(xe), so a worker already past its xe_wedged()
check can perform VMA invalidation, MMIO writes, and GPU copy submission
while the device is being disabled and reset, risking PCI bus errors or
committing uncopied backing pages.  Calling xe_bo_defrag_suspend(xe) after
flush_work(&gt->wedge.worker) and before pci_disable_device(pdev) would
close this window.

[ ... ]

> +		/*
> +		 * Bound the per-BO move to the run's remaining byte budget. A
> +		 * large object is upgraded in budget-sized slices across runs;
> +		 * the slices already upgraded come back as free already-
> +		 * beneficial harvests, so each run only spends budget on new
> +		 * forward progress.
> +		 */
> +		ret =3D xe_bo_defrag_one(xe, bo, XE_BO_DEFRAG_SIZE_LIMIT - defrag_byte=
s,
> +				       &consumed, &needs_more);
> +		defrag_bytes +=3D consumed;

[Severity: Medium]
Does slicing large BOs to the remaining 32 MiB run budget cause quadratic
full-BO work across passes?

Each partial ttm_bo_defrag() pass runs ttm_bo_unmap_virtual() across the
entire BO, full-BO xe_tt_map_sg()/xe_tt_unmap_sg() and xe_bo_move_notify()
in xe_bo_defrag(), and a full-BO FlatCCS copy in __xe_migrate_copy()
(where skip_borrowed is false for XE_MIGRATE_COPY_DEFRAG_CCS).  Because a
small leftover run budget or a single-chunk (pp.count =3D=3D 1) preallocati=
on
still commits a full-BO move and retries every 25 ms, an object much
larger than 32 MiB pays O(S) teardown, DMA mapping, and rebind overhead on
every slice.

> +		if (ret || needs_more) {
> +			scoped_guard(spinlock, &xe->mem.defrag.lock) {
> +				if (ret)
> +					/*
> +					 * Abort the pass and retry the whole
> +					 * list later, backing off exponentially
> +					 * on every failure.
> +					 */
> +					xe->mem.defrag.interval_ms =3D
> +						min(xe->mem.defrag.interval_ms * 2,
> +						    (unsigned int)XE_BO_DEFRAG_INTERVAL_MAX_MS);
> +				else
> +					/* Progress, reset interval */
> +					xe->mem.defrag.interval_ms =3D XE_BO_DEFRAG_INTERVAL_MS;
> +			}
> +
> +			xe_bo_put(bo);
> +			requeue =3D true;
> +			break;
> +		}

[Severity: Medium]
Can a single BO at the head of mem.defrag.list starve every other BO
queued behind it?

The worker always selects the head entry via list_first_entry_or_null()
and breaks out on ret or needs_more without moving bo->defrag_link to the
tail.  A BO that hits a persistent per-BO failure (such as a WC/UC caching
change or SG mapping failure) stays at the head, backs off to 15 seconds,
and blocks healthy BOs behind it from being visited, while
xe_bo_defrag_add() only resets the interval when the list was empty.
Rotating the BO to the tail before requeuing would let other BOs make
progress.

[ ... ]

> +out:
> +	if (rpm > 0)
> +		xe_pm_runtime_put(xe);
> +	drm_dev_exit(idx);
> +}

[Severity: Low]
This isn't a bug, but xe_bo_defrag_worker() mixes scope-based
guard(spinlock)/scoped_guard(spinlock) helpers with goto out unwinding.
Using an if/else around the xe_wedged(xe) branch would avoid the goto in
this new function.

> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 51e020fbf9a62..0d1a118afa919 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c

[ ... ]

> @@ -702,6 +712,8 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>  	if (IS_VF_CCS_READY(xe))
>  		xe_sriov_vf_ccs_register_context(xe);
> =20
> +	xe_bo_defrag_kick(xe);
> +
>  out:
>  	xe_rpm_lockmap_release(xe);
>  	xe_pm_write_callback_task(xe, NULL);

[Severity: Medium]
Does kicking the defrag worker on every runtime resume defeat exponential
backoff and delay runtime autosuspend when order-9 allocations keep
failing?

xe_bo_defrag_kick() calls xe_bo_defrag_kick_locked(), which resets
interval_ms from up to 15 seconds back to 25 ms.  When
ttm_pool_prealloc_fill() repeatedly fails under memory fragmentation, the
worker runs 6 failing direct-reclaim/compaction passes (25 through 800 ms)
and calls xe_pm_runtime_put() -> pm_runtime_mark_last_busy() on each one
even though no GPU work was submitted, pushing the 1 s autosuspend
deadline out past 2.5 s after every brief wake.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D15
