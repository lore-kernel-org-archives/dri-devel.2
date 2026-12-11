Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00B8606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLd+qsf7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A3E2112BAD;
	Fri, 11 Dec 2026 07:21:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72F46112BAD;
 Fri, 11 Dec 2026 07:20:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A531A6117B;
 Fri, 11 Dec 2026 07:20:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376721F0093B;
 Fri, 11 Dec 2026 07:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973657;
 bh=sv0uZ9taaGuVX9y9ZT/R0ZIi4m9A5LeYvGl4uwTKDT0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cLd+qsf7wzhNqTJX71bIaF0lUSABFpJp+Y9+uRDe5r5WhJLTyVPacfUfDnKXePg09
 bANWg0YL2fU7oOF1unPCG7bFpY9SMuxRoaPpDgjDcdjVW6GmESm1ueJJ1UN+1MfQKY
 7eiHEoxEGTJOyNDENQpsaDY2JeDtx6hl6YDs9sn1FhP56IoCKDBwdGALR7TOgAGpoc
 yTXdiYs2C0Gh0NL12HOJad/uD4dacF0EmdjRrqeG9AfD1+2Epe6X/RrpXCJbz3HN9f
 Odh72cthttBgOl8XgVsVZyACCMImAj69BreD9nWD/yZ79Ys9DxS/BzrNMLq5h4rB3H
 b1sdSR7U5gVjQ==
Message-ID: <sashiko-outbox-262760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/29] drm/xe: Add a page defragmentation worker
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-16-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-16-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:20:56 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/xe: xe_bo_defrag_suspend() deadlocks FLR wait after
  xe_wedge_get()
- [Medium] drm/xe: xe_bo_defrag_worker() permanently disabled when
  runtime PM is off
- [Medium] drm/xe: xe_ttm_tt_populate() disables reclaim for
  non-defraggable BOs
- [Medium] drm/xe: 32 MiB slicing in xe_bo_defrag_worker() amplifies
  full-BO work
- [Medium] drm/xe: xe_bo_defrag_one() waits uninterruptibly on GPU under
  BO/VM lock
- [Medium] drm/xe: xe_bo_defrag_worker() fails to rotate failing head BO
- [Medium] drm/xe: xe_bo_defrag_kick() in RPM callbacks races with
  RPM_ACTIVE transition
- [Low] drm/xe: xe_bo_defrag_worker() mixes cleanup guards with goto out
--

commit 1e4b2a54b71d23aff1cc2a3b0e1305c306cc46e1
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add a page defragmentation worker

This commit adds a delayed worker that walks the per-device defrag list and
upgrades sub-optimal BO backing pages to beneficial order via
ttm_bo_defrag(), while backing off foreground reclaim at the beneficial
order during TT populate.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 22cf8109d1476..eb20dc7837d59 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -742,6 +774,13 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm=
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
Should beneficial_reclaim_backoff only be set for BOs that the defrag worker
will actually upgrade?

Setting it unconditionally causes ttm_pool_alloc_page() to drop __GFP_RECLA=
IM
and __GFP_RETRY_MAYFAIL at the beneficial order for all BOs, including kern=
el
BOs, non-system BOs, and pinned BOs that xe_bo_needs_defrag() excludes.  For
example, integrated display scanout framebuffers populated in
__xe_pin_fb_vma() are pinned right after xe_bo_validate() and removed from
defrag tracking, so under mild fragmentation they fall back to sub-2 MiB
pages with no background upgrade path.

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
> +	 * The worker only queues the GPU copy of a defrag move. A copy killed
> +	 * by a reset would leave the BO with uncopied backing, so let the
> +	 * queued ones finish.
> +	 */
> +	for_each_tile(tile, xe, id)
> +		xe_tile_migrate_wait(tile);
> +}

[Severity: High]
Can xe_tile_migrate_wait() deadlock PCIe FLR preparation when a migrate job=
 is
hung?

xe_pci_reset_prepare() calls xe_wedge_get(xe) before calling
xe_device_suspend(xe, false, true), which runs xe_bo_defrag_suspend() before
xe_gt_flr_prepare().  xe_tile_migrate_wait() then waits uninterruptibly with
no timeout on tile->migrate->fence:

CPU0 (PCI reset)                  CPU1 (TDR / reset worker)
xe_pci_reset_prepare()
  xe_wedge_get(xe)
  xe_device_suspend(..., flr=3Dtrue)
    xe_bo_defrag_suspend()
      xe_tile_migrate_wait()
        dma_fence_wait()          guc_exec_queue_timedout_job()
                                    xe_gt_reset_async()
                                    xe_sched_tdr_queue_imm()
                                  gt_reset_worker()
                                    if (xe_wedged(xe))
                                      goto err_pm_put;  <-- reset skipped
        (waits forever)           <-- TDR loops forever

Because xe_wedged(xe) is already true, gt_reset_worker() aborts without
resetting the GT or signaling tile->migrate->fence.  If GuC is unresponsive
to disable_scheduling(), guc_exec_queue_timedout_job() loops via
trigger_reset forever while xe_pci_reset_prepare() blocks indefinitely
holding PCI reset locks.  Even if GuC responds while the copy engine is hun=
g,
repeated timeouts hit xe_wedge_declare(), permanently wedging the device and
breaking FLR recovery.

[ ... ]

> +static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> +			    u64 budget, u64 *consumed, bool *needs_more)
> +{
> +	struct ttm_operation_ctx ctx =3D {};

[ ... ]

> +	xe_bo_lock(bo, false);
> +	if (!xe_bo_needs_defrag(bo))
> +		goto remove;
> +
> +	/*
> +	 * On success the BO is dropped from the defrag list unless only part of
> +	 * it was upgraded. On failure the BO keeps its original backing and
> +	 * stays on the list for a later retry.
> +	 */
> +	ret =3D ttm_bo_defrag(ttm_bo, &ctx, &pp);

[Severity: Medium]
With ctx.no_wait_gpu left false, can ttm_bo_defrag() hold the BO or VM
dma_resv lock across an unbounded GPU wait?

ttm_bo_defrag() calls xe_bo_defrag() -> xe_bo_move_notify() ->
xe_bo_trigger_rebind().  When the BO is mapped in a fault-mode VM or on an
L2-flush-optimized iGPU (GRAPHICS_VER(xe) >=3D 35), xe_bo_trigger_rebind()
calls dma_resv_wait_timeout(..., false, MAX_SCHEDULE_TIMEOUT) while
bo->ttm.base.resv is held.

For VM-private BOs this holds the shared VM dma_resv lock across arbitrary
in-flight GPU work, stalling concurrent exec, vm_bind, and faults, and
blocking cancel_delayed_work_sync() in xe_bo_defrag_suspend() during suspend
or shutdown.  Setting ctx.no_wait_gpu =3D true would avoid sleeping on busy=
 BOs
under the lock.

[ ... ]

> +static void xe_bo_defrag_worker(struct work_struct *w)
> +{
> +	struct delayed_work *dwork =3D to_delayed_work(w);
> +	struct xe_device *xe =3D
> +		container_of(dwork, struct xe_device, mem.defrag.worker);
> +	u64 defrag_bytes =3D 0;
> +	bool requeue =3D false;
> +	int idx;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return;
> +
> +	if (!xe_pm_runtime_get_if_active(xe)) {
> +		/*
> +		 * The device is (runtime) suspending/suspended. Do not spin a
> +		 * wakeup timer here: the worker is re-armed via
> +		 * xe_bo_defrag_kick() once the device is runtime active again
> +		 * (runtime resume or a failed runtime suspend), so tracked BOs
> +		 * are picked up without polling while suspended.
> +		 */
> +		drm_dev_exit(idx);
> +		return;
> +	}

[Severity: Medium]
Does xe_pm_runtime_get_if_active() permanently disable the defrag worker wh=
en
CONFIG_PM=3Dn or runtime PM is disabled?

When CONFIG_PM is disabled or dev->power.disable_depth > 0,
pm_runtime_get_if_active() returns -EINVAL, which
xe_pm_runtime_get_if_active() collapses to false.  The worker then bails out
without processing xe->mem.defrag.list, while xe_ttm_tt_populate() still
enables beneficial_reclaim_backoff assuming background defrag will run.

Calling pm_runtime_get_if_active(xe->drm.dev) directly, as
xe_force_wake_delayed_release_work() does, lets the worker bail only when it
returns 0 and skip xe_pm_runtime_put() when it returns negative.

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

[Severity: Low]
This isn't a bug, but xe_bo_defrag_worker() mixes scope-based cleanup guards
(guard(spinlock) and scoped_guard(spinlock)) with goto out unwinding.
Replacing the single goto out with an else branch would follow the cleanup.h
convention of not mixing guards and gotos in a newly added function.

[ ... ]

> +		ret =3D xe_bo_defrag_one(xe, bo, XE_BO_DEFRAG_SIZE_LIMIT - defrag_byte=
s,
> +				       &consumed, &needs_more);
> +		defrag_bytes +=3D consumed;

[Severity: Medium]
Does slicing large BOs into 32 MiB passes repeat full-BO teardown and
remapping work on every pass?

For a BO of size S much larger than XE_BO_DEFRAG_SIZE_LIMIT, the worker runs
ceil(S / 32 MiB) separate ttm_bo_defrag() calls.  Each pass still unmaps all
CPU PTEs for the entire BO via ttm_bo_unmap_virtual(), re-runs full-BO
xe_tt_map_sg()/xe_tt_unmap_sg() and xe_bo_move_notify() in xe_bo_defrag(),
and re-copies FlatCCS aux state for the entire BO.  That turns defragmenting
a large BO into O(S^2 / 32 MiB) work rather than making harvested chunks
free.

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
Can leaving a failing BO at the head of xe->mem.defrag.list starve every BO
behind it?

The worker always picks the list head via list_first_entry_or_null(), and on
error it backs off and breaks without moving bo to the tail.  If the head BO
fails for a BO-specific reason (for instance, a caching change failure on a
WC/UC BO or an IOMMU mapping failure on a large BO), every retry picks the
same BO again and healthy BOs behind it are never upgraded until that head =
BO
is freed, pinned, or evicted.

Rotating bo to the tail of xe->mem.defrag.list with list_move_tail() when
still linked would prevent head-of-line starvation.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 51e020fbf9a62..0d1a118afa919 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c

[ ... ]

> @@ -614,6 +618,12 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>  	xe_pxp_pm_resume(xe->pxp);
>  	xe_hwmon_suspend_abort(xe);
>  out:
> +	/*
> +	 * The runtime PM core puts the device back to active without calling
> +	 * xe_pm_runtime_resume(), so re-arm a defrag worker that bailed while
> +	 * we were suspending.
> +	 */
> +	xe_bo_defrag_kick(xe);
>  	xe_rpm_lockmap_release(xe);
>  	xe_pm_write_callback_task(xe, NULL);
>  	return err;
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
Can xe_bo_defrag_kick() fire before the runtime PM core updates
runtime_status to RPM_ACTIVE, stranding the defrag list?

CPU0 (runtime resume)             CPU1 (defrag worker)
rpm_resume()
  /* runtime_status =3D RPM_RESUMING */
  xe_pm_runtime_resume()
    xe_bo_defrag_kick(xe)
  (delayed/preempted > 25 ms)     xe_bo_defrag_worker()
                                    xe_pm_runtime_get_if_active() -> false
                                    return;  <-- kick lost, not rescheduled
  __update_runtime_status(...,
                          RPM_ACTIVE)

The same window exists on the failed xe_pm_runtime_suspend() path, where
xe_pci_runtime_suspend() also runs PCI cleanup or C6 rollback while
runtime_status is still RPM_SUSPENDING.  Because xe_bo_defrag_add() only
kicks the worker when xe->mem.defrag.list transitions from empty to
non-empty, a lost kick leaves all current and newly added BOs stranded on t=
he
list until the list drains completely or another suspend/resume cycle runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D15
