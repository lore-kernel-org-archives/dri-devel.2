Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8434606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuWbdw7h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 228F310EDFC;
	Fri, 11 Dec 2026 02:22:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EE0F10EDFC;
 Fri, 11 Dec 2026 02:22:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A36F160A79;
 Fri, 11 Dec 2026 02:22:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321991F0092B;
 Fri, 11 Dec 2026 02:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955748;
 bh=BD/b3u8w/IX5O1emEnthZp3f5mpmu71eQxQJ1GIL+dI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZuWbdw7h86bdE+5UQxtI/3H+EPjPFV+S6oumRLBXEuvL/FT3VoSyYs7xKwUHkPDiN
 FkVXg++HToaMLV4VL3Mfec0UUlIPthdWykyD1bYwV3nMy2gUgkmLvMkWVf0LupzfzZ
 m8aTaLZxVyowxje/2CONeN3cdjTsiwPmckTTNh34Av0ZHvGCOA/pSebEw1lIsy7WL2
 boKsimMPn+kUynMa7cYUS9JAqyXB0Oyy2pbEyrQsSOCxQUfKyfxlfre+uHsk+pk9br
 /4JUIG/5d/MXHhoMqjjN6V43hn3TlkW1VK0nWuZdHdpfdlqkB0pcBqO8caMMT9mwrI
 ANT9n3jLEWHlw==
Message-ID: <sashiko-outbox-262366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 15/30] drm/xe: Add a page defragmentation worker
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-16-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-16-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:22:27 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/xe: xe_bo_defrag_suspend() does not drain in-flight defrag
  GPU copies
- [High] drm/xe: non-nested defrag suspended flag prematurely re-enables
  worker
- [Medium] drm/xe: xe_bo_defrag_worker() fails to rotate failing head BO
- [Medium] drm/xe: xe_bo_defrag_schedule_locked() queues long work on
  system_percpu_wq
- [Medium] drm/xe: xe_ttm_tt_populate() disables reclaim for
  non-defraggable BOs
- [Medium] drm/xe: xe_bo_defrag_one() waits uninterruptibly on GPU under
  BO/VM lock
- [Medium] drm/xe: xe_bo_defrag_kick() in RPM callbacks races with
  RPM_ACTIVE transition
- [Medium] drm/xe: xe_bo_defrag_worker() permanently disabled under
  CONFIG_PM=3Dn
- [Medium] drm/xe: 32M slicing in xe_bo_defrag_worker() causes quadratic
  full-BO work
- [Low] drm/xe: xe_bo_defrag_one() passes ERR_PTR(0) to %pe on success
--

commit f25a1f1211182bc744e0e2f6d8523f0a704191f0
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add a page defragmentation worker

This commit adds a delayed worker that walks the per-device defrag list
and re-backs sub-optimal TT BOs with beneficial-order pages via
ttm_bo_defrag(), while enabling beneficial_reclaim_backoff on populate
and wiring suspend, resume, and runtime PM hooks.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 352060f0bc295..6a54fce8146eb 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -741,6 +773,13 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm=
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

[Severity: Medium]
Should beneficial_reclaim_backoff be limited to BOs that are actually
eligible for background defragmentation?

Setting ctx->beneficial_reclaim_backoff unconditionally drops
__GFP_RECLAIM at the beneficial order in ttm_pool_alloc_page() for all
populated BOs, including ttm_bo_type_kernel BOs (like OA buffers) and
scanout framebuffers pinned in __xe_pin_fb_vma().

Because xe_bo_needs_defrag() excludes kernel, non-XE_BO_FLAG_SYSTEM,
and pinned BOs, these long-lived objects have no background upgrade
path and stay on sub-2 MiB pages, permanently degrading GPU and IOMMU
TLB efficiency.

[ ... ]

> +static void xe_bo_defrag_schedule_locked(struct xe_device *xe, bool kick)
> +{
> +	unsigned long delay;
> +
> +	lockdep_assert_held(&xe->mem.defrag.lock);
> +
> +	if (xe->mem.defrag.suspended)
> +		return;
> +
> +	delay =3D msecs_to_jiffies(xe->mem.defrag.interval_ms);
> +	if (kick)
> +		mod_delayed_work(system_percpu_wq, &xe->mem.defrag.worker,
> +				 delay);
> +	else
> +		queue_delayed_work(system_percpu_wq, &xe->mem.defrag.worker,
> +				   delay);
> +}

[Severity: Medium]
Should xe->mem.defrag.worker be queued on system_dfl_long_wq instead of
system_percpu_wq?

A single run of xe_bo_defrag_worker() can perform direct reclaim and
compaction for 32 MiB of order-9 pages, caching shootdowns, and
unbounded GPU waits in xe_bo_trigger_rebind().

system_percpu_wq is documented for short-running work because callers
expect short flush times, and per-CPU queueing pins this background
work to the foreground CPU instead of letting the scheduler place it
on an idle CPU.

[ ... ]

> +void xe_bo_defrag_suspend(struct xe_device *xe)
> +{
> +	scoped_guard(spinlock, &xe->mem.defrag.lock)
> +		xe->mem.defrag.suspended =3D true;
> +
> +	cancel_delayed_work_sync(&xe->mem.defrag.worker);
> +}

[Severity: High]
Does xe_bo_defrag_suspend() need to drain already-submitted defrag GPU
copies on tile->migrate?

xe_bo_defrag() submits xe_migrate_copy_defrag() asynchronously and
returns without waiting for completion, so cancel_delayed_work_sync()
can return while defrag copies are still in flight.

On PCIe FLR (xe_device_suspend(xe, false, true)), xe_bo_evict_all() is
skipped and xe_gt_flr_prepare() kills the migrate queue, signaling the
in-flight fence without finishing the copy.  TTM delayed delete then
frees old_tt and leaves the BO with uncopied new_tt pages.

xe_device_shutdown() also tears down IRQs and resets GTs while defrag
DMA may still be active.  Draining tile->migrate (for example via
xe_tile_migrate_wait()) here would prevent both.

> +void xe_bo_defrag_resume(struct xe_device *xe)
> +{
> +	guard(spinlock)(&xe->mem.defrag.lock);
> +
> +	xe->mem.defrag.suspended =3D false;
> +	xe_bo_defrag_kick_locked(xe);
> +}

[Severity: High]
Can a single bool suspended handle nested xe_bo_defrag_suspend() /
xe_bo_defrag_resume() calls between xe_pm_notifier_callback() and
xe_device_suspend() / xe_device_resume()?

During hibernation, PM_HIBERNATION_PREPARE calls xe_bo_defrag_suspend()
and holds a runtime PM ref until PM_POST_HIBERNATION, while non-CCS
XE_PL_TT BOs remain on xe->mem.defrag.list.  When xe_pm_ops.thaw calls
xe_device_resume(xe, false), xe_bo_defrag_resume() clears suspended
and kicks the worker before image writeout and .poweroff.

The same mismatch happens on error paths: a failing xe_device_suspend()
jumps to err_defrag and kicks the worker with earlier GTs still
suspended, and after a failed xe_device_resume() PM_POST_SUSPEND or
PM_POST_HIBERNATION still calls xe_bo_defrag_resume() on the dead device.

Replacing bool suspended with a suspend nesting counter that only kicks
on a 1 -> 0 transition would keep the outer PM notifier scope intact.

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
Can ttm_bo_defrag() block uninterruptibly on in-flight GPU work while
holding the BO or VM dma-resv lock here?

ctx leaves no_wait_gpu and interruptible false, so on fault-mode VMs or
L2-flush-optimized iGPUs (GRAPHICS_VER >=3D 35), xe_bo_trigger_rebind()
calls dma_resv_wait_timeout(..., MAX_SCHEDULE_TIMEOUT) under
xe_bo_lock(bo, false).

For VM-private BOs this holds xe_vm_resv(vm) until in-flight GPU jobs
finish, stalling concurrent exec, bind, and fault paths as well as
cancel_delayed_work_sync() in xe_bo_defrag_suspend().  Setting
ctx.no_wait_gpu =3D true (and rotating busy BOs) would avoid this.

[ ... ]

> +	xe_dbg(xe, "Defrag attempt on BO size=3D%zu: ret=3D%pe consumed=3D%llu\=
n",
> +	       xe_bo_size(bo), ERR_PTR(ret), *consumed);

[Severity: Low]
Does %pe with ERR_PTR(ret) print a formatted NULL pointer on success?

When ret is 0, IS_ERR(ERR_PTR(0)) is false, so vsprintf falls back to
plain %p formatting instead of printing 0.

[ ... ]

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
Does this permanently disable the defrag worker when CONFIG_PM=3Dn or
runtime PM is disabled?

pm_runtime_get_if_active() returns -EINVAL in both cases, which
xe_pm_runtime_get_if_active() maps to false.  The worker then exits
every time while xe_ttm_tt_populate() still sets
beneficial_reclaim_backoff, stranding sub-optimal BOs on the list.

Distinguishing rpm =3D=3D 0 (suspended) from rpm < 0 (runtime PM disabled,
as in xe_force_wake.c) would keep defragmentation working when
CONFIG_PM=3Dn.

[ ... ]

> +		ret =3D xe_bo_defrag_one(xe, bo, XE_BO_DEFRAG_SIZE_LIMIT - defrag_byte=
s,
> +				       &consumed, &needs_more);

[Severity: Medium]
Does slicing a large BO into XE_BO_DEFRAG_SIZE_LIMIT (32 MiB) passes
cause quadratic full-BO work?

Each slice runs a separate ttm_bo_defrag(), repeating full-BO work on
every pass: ttm_bo_unmap_virtual() unmaps all CPU PTEs, xe_tt_map_sg()
and xe_tt_unmap_sg() remap the whole BO, and xe_bo_move_notify() evicts
all GPU VMAs.

On Xe2+ iGPUs, __xe_migrate_copy() also re-copies FlatCCS metadata for
the entire BO on each slice because skip_borrowed is false for
XE_MIGRATE_COPY_DEFRAG_CCS.  Large BOs therefore pay O(size^2 / 32 MiB)
overhead rather than upgrading borrowed chunks for free.

> +		defrag_bytes +=3D consumed;
> +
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
Can a single persistently failing BO at the head of xe->mem.defrag.list
starve all BOs behind it?

When xe_bo_defrag_one() returns an error, the worker backs off and
breaks without rotating bo off the list head.  Every retry picks the
same BO via list_first_entry_or_null(), so a BO-specific failure (e.g.
a WC/UC caching or DMA mapping error) starves every BO behind it.

Rotating the failing BO to the tail of xe->mem.defrag.list (if still
linked) before breaking would avoid head-of-line blocking while keeping
the backoff.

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
Can calling xe_bo_defrag_kick() inside the runtime PM callbacks race
with the PM core's transition to RPM_ACTIVE and strand pending BOs?

CPU0 (rpm_resume)                 CPU1 (kworker)
runtime_status =3D RPM_RESUMING
xe_pm_runtime_resume()
  xe_bo_defrag_kick(xe)
  ... (delayed past 25 ms)        xe_bo_defrag_worker()
                                    xe_pm_runtime_get_if_active(xe)
                                      returns false (RPM_RESUMING)
                                    return;  <-- kick lost
__update_runtime_status(RPM_ACTIVE)

The PM core only sets RPM_ACTIVE after the driver callback returns (and
likewise in rpm_suspend() on failure).  Because xe_bo_defrag_add() only
kicks on an empty-to-non-empty list transition, a lost kick strands
pending and new BOs until the list drains or another RPM cycle occurs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D15
