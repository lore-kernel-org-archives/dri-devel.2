Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93581606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fxr53blL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0513710EDF6;
	Fri, 11 Dec 2026 02:37:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41C5810EDB6;
 Fri, 11 Dec 2026 02:37:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4112B61172;
 Fri, 11 Dec 2026 02:37:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D15E81F0092B;
 Fri, 11 Dec 2026 02:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796956631;
 bh=D+rECf6IJjcZpKCGr94K+4CdYYWpAq0hKGj/gaSEvgs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Fxr53blLuYTcfYGN7PtNCq10286m6ahoiX1zIsVWYC2Eqa3pD3zOvk1gTKQpadiEt
 lNnoGtEZI0PHmA1CfNySfYrgUQ0+341JUyUvWZcOjiPf9hVDAFl32za8JEWvh9mYcG
 bpuVq85rpiD6943iW8MNAdd8yQrfsNAjOM6gGa+E9MphVuftxrtR3OhsmnBHk6EWGj
 p1LpkQakvIhQKTUg4X3V7aiK79upHW3y/ghDoH4LfDyAWSzHTI8lbmkbwalY1FxHYG
 IX4Ziv+tsgaSWTncwEUbRSKWqOb3KwBrfoL6giQicT2bG9qHsQoyerzr0hdqDjSsVG
 nA0RyrQCGK7wA==
Message-ID: <sashiko-outbox-262387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 27/30] drm/xe: Finalize defrag-IOVA copies with
 post-copy job
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-28-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-28-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:37:10 +0000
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
- [High] drm/xe: IOVA UAF in xe_iova_defrag_job_run() vs
  xe_bo_dma_unmap_pinned()
- [High] drm/xe: xe_iova_defrag_job_run() commits uncopied pages on
  canceled copy
- [Medium] drm/xe: leak of xe_iova_defrag_job in xe_bo_defrag_fini()
  teardown race
- [Medium] drm/xe: iova_sched defrag jobs lack RPM ref and
  suspend/FLR/shutdown drain
- [Medium] drm/xe: unbatched per-folio atomics in
  xe_tt_account_iova_pages()
--

commit 591708a240ba3f1312b44f868ba0687241cd4fc4
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Finalize defrag-IOVA copies with post-copy job

This commit wires up end-to-end defragmentation for IOVA-mapped BOs by
copying changed pages into a packed temporary mapping, transferring the
old IOVA reservation to the new backing, and queuing a post-copy job to
relink the changed pages at their natural offsets.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 3d70c32feadac..7deac9b3a6cb1 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -572,7 +574,6 @@ static void xe_tt_unaccount_iova(struct xe_device *xe,
>   * @xe_tt->iova_dma_pages[]. Used to (re)derive accounting that exactly =
matches
>   * the pages a tt is actually mapped with.
>   */
> -__maybe_unused
>  static void xe_tt_account_iova_pages(struct xe_device *xe,
>  				     struct xe_ttm_tt *xe_tt)
>  {

[Severity: Medium]
Can xe_tt_account_iova_pages() batch its updates to
xe->mem.dma_mapped_pages[] per order instead of calling
xe_tt_account_iova_add() for every folio?

Now that xe_bo_defrag_iova_copy() calls xe_tt_iova_transfer() under the
BO dma-resv lock, xe_tt_account_iova_pages() walks every folio in the
BO, including borrowed order-0 pages, and issues a device-global
atomic_long_add() on each one.

Because defrag upgrades large BOs in 32 MiB slices, defragging a
fragmented 1 GiB BO with CONFIG_DEBUG_FS=3Dy executes millions of locked
atomics on a shared cacheline next to xe->mem.shrinker and
xe->mem.stolen_mgr while holding the BO lock.

Accumulating counts into xe_tt->iova_dma_pages[order] in the loop and
issuing at most NR_PAGE_ORDERS atomic_long_add() calls afterward, like
xe_tt_unaccount_iova(), removes the per-folio atomic traffic.

[ ... ]

> @@ -1151,6 +1145,130 @@ static int xe_tt_map_iova_copy(struct xe_device *=
xe, struct ttm_tt *new_tt,
>  	return ret;
>  }
> =20
> +/**
> + * struct xe_iova_defrag_job - Post-copy finalize job for an IOVA defrag=
 move.

[ ... ]

> +	/*
> +	 * For each changed run, unlink the old pages (still linked from the
> +	 * adopted reservation).
> +	 */
> +	for (r =3D 0; r < job->copy.nr_runs; r++) {
> +		size_t off =3D (size_t)job->copy.runs[r].start << PAGE_SHIFT;
> +		size_t len =3D (size_t)job->copy.runs[r].count << PAGE_SHIFT;
> +
> +		dma_iova_unlink(dev, &xe_tt->iova, off, len,
> +				DMA_BIDIRECTIONAL, DMA_ATTR_SKIP_CPU_SYNC);
> +	}

[Severity: High]
Could xe_iova_defrag_job_run() hit an IOVA use-after-free if the BO is
pinned as a dma-buf and unmapped during PCI device removal?

After xe_bo_defrag_iova_copy() transfers the IOVA reservation to
new_xe_tt and queues xe_iova_defrag_job, xe_bo_defrag_one() drops the
BO lock.

While the copy is pending, xe_dma_buf_pin() can pin the external BO onto
xe->pinned.late.external without waiting on DMA_RESV_USAGE_KERNEL fences
(xe_bo_migrate() returns 0 immediately since it is already in XE_PL_TT).

CPU0                              CPU1
xe_device_remove()
  xe_bo_pci_dev_remove_all()
    xe_bo_pci_dev_remove_pinned()
      xe_bo_dma_unmap_pinned()
        xe_bo_lock(bo)
        xe_tt_unmap_iova()
          dma_iova_destroy()
          use_iova =3D false
        xe_bo_unlock(bo)
                                  xe_iova_defrag_job_run()
                                    dma_iova_unlink(&xe_tt->iova, ...)
                                    dma_iova_link(&xe_tt->iova, ...)
                                      <-- IOVA use-after-free

xe_bo_pci_dev_remove_pinned() runs before xe_tile_migrate_wait() and
devm teardown, and xe_bo_dma_unmap_pinned() destroys the IOVA without
waiting for kernel fences.  xe_iova_defrag_job_run() then unlinks and
relinks a freed IOVA reservation without locking or checking use_iova.

If the IOVA range was reused, this corrupts IOMMU page tables and leaks
the new mappings since xe_tt->use_iova is already false.  Waiting on
DMA_RESV_USAGE_KERNEL fences in xe_bo_dma_unmap_pinned() (or draining
migrate and iova_sched beforehand) would close this race.

> +	/*
> +	 * Relink the freshly copied new pages from the snapshot captured at job
> +	 * creation. The destination tt's page array may have been mutated (or
> +	 * torn down) by TTM since then, so it is never dereferenced here.
> +	 * Borrowed pages are shared with the old tt and stay correctly linked
> +	 * for free, so the snapshot only covers the changed runs.
> +	 */
> +	for (l =3D 0; l < job->copy.nr_links; l++) {
> +		int ret =3D dma_iova_link(dev, &xe_tt->iova,
> +					job->copy.links[l].phys,
> +					job->copy.links[l].offset,
> +					job->copy.links[l].len,
> +					DMA_BIDIRECTIONAL,
> +					DMA_ATTR_SKIP_CPU_SYNC);
> +		/*
> +		 * Point of no failure: the data is already copied and the
> +		 * reservation ownership has been transferred. A relink failure
> +		 * leaves a hole in the mapping; there is no safe recovery, so
> +		 * just warn.
> +		 */
> +		drm_WARN_ON(&xe->drm, ret);
> +	}

[ ... ]

> +	/*
> +	 * All work is synchronous CPU-side IOMMU fixup, so there is no hardware
> +	 * fence to wait on; returning NULL makes the scheduler signal the job's
> +	 * finished fence immediately.
> +	 */
> +	return NULL;
> +}

[Severity: High]
What happens here if copy_fence completes with an error, such as during
a recoverable PCIe FLR?

During xe_pci_reset_prepare(), xe_bo_defrag_suspend() does not drain
in-flight copies on migrate->q, and xe_guc_submit_pause_abort() kills
migrate->q so copy_fence signals with -ETIME or -ECANCELED without
permanently wedging the device.

Because drm_sched still runs dependent jobs after an errored dependency
fence, xe_iova_defrag_job_run() unlinks the valid old pages, relinks the
uncopied replacement pages into xe_tt->iova, and returns NULL so the
BO's kernel fence signals with status 0.

Once xe_pci_reset_done() unwedges the device, userspace accesses the
uncopied 2 MiB pages allocated without __GFP_ZERO by
ttm_pool_prealloc_fill().  This silently corrupts BO data and can expose
stale kernel or other-process physical memory when init_on_alloc=3D0.

> +static void xe_iova_defrag_job_free(struct xe_dep_job *dep_job)
> +{
> +	struct xe_iova_defrag_job *job =3D
> +		container_of(dep_job, typeof(*job), dep);
> +
> +	xe_tt_iova_copy_fini(&job->copy);
> +	drm_sched_job_cleanup(&job->dep.drm);
> +	kfree(job);
> +}

[Severity: Medium]
Can xe_bo_defrag_fini() tear down xe->mem.defrag.iova_sched before
xe_iova_defrag_job_free() runs, leaking the job and its copy arrays?

When xe_iova_defrag_job_run() returns NULL, drm_sched_job_done() signals
s_fence->finished before queuing sched->work_free_job onto the ordered
submit_wq.  In xe_bo_defrag_fini(), flush_workqueue(xe->ttm.wq) only
waits for ghost BOs gated by s_fence->finished.

CPU0                              CPU1
                                  drm_sched_run_job_work()
                                    xe_iova_defrag_job_run() -> NULL
                                    complete_all(&entity->entity_idle)
                                    drm_sched_job_done()
                                      drm_sched_fence_finished()
                                      drm_sched_run_free_queue()
xe_bo_defrag_fini()
  flush_workqueue(xe->ttm.wq)
  xe_dep_scheduler_fini()
    drm_sched_entity_fini()
    drm_sched_fini()
      drm_sched_wqueue_stop()
        cancel_work_sync(
          &sched->work_free_job)  <-- cancels job free

Because xe_dep_scheduler does not implement .cancel_job, drm_sched_fini()
cannot clean up remaining jobs on pending_list.  It warns that jobs are
still pending and leaks struct xe_iova_defrag_job, job->copy.runs,
job->copy.links, and the s_fence reference.

Flushing sched->submit_wq (or implementing .cancel_job) before
drm_sched_fini() would ensure completed jobs are freed.

[ ... ]

> @@ -2785,7 +3097,12 @@ static int xe_bo_defrag(struct ttm_buffer_object *=
ttm_bo,
>  	else
>  		xe_pm_runtime_get_noresume(xe);
> =20
> -	fence =3D xe_migrate_copy_defrag(migrate, bo, res, res, old_tt, need_cc=
s);
> +	if (defrag_iova)
> +		fence =3D xe_bo_defrag_iova_copy(xe, migrate, bo, res, res, old_tt,
> +					       need_ccs);
> +	else
> +		fence =3D xe_migrate_copy_defrag(migrate, bo, res, res, old_tt,
> +					       need_ccs);
>  	xe_pm_runtime_put(xe);
>  	if (IS_ERR(fence))
>  		return PTR_ERR(fence);

[Severity: Medium]
Does xe_iova_defrag_job need a runtime PM reference and a drain in
xe_bo_defrag_suspend() so it cannot run while the device is suspended,
resetting, or shutting down?

xe_bo_defrag() drops its runtime PM reference immediately, and once
copy_fence finishes the GPU job drops its reference too while
xe_iova_defrag_job is still queued on iova_sched.  Runtime suspend can
then put the GPU into D3hot or D3cold before the finalize job runs.

Similarly, xe_bo_defrag_suspend() only cancels xe->mem.defrag.worker and
does not drain iova_sched, which uses a non-freezable WQ_MEM_RECLAIM
workqueue.  On s2idle, hibernation, shutdown, or FLR, the finalize job
can execute dma_iova_destroy() and dma_iova_unlink() after the GPU is
powered off or resetting.

With PCIe ATS enabled, those IOMMU unmaps issue Device-TLB invalidations
to an unresponsive endpoint, causing Invalidation Time-out Errors and
CPU stalls under qi->q_lock.  Taking a runtime PM reference across the
job lifetime and draining iova_sched in xe_bo_defrag_suspend() would
keep IOMMU updates bounded to active device states.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D27
