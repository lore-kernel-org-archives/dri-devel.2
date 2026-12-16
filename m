Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FFA606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eh/26Za5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DFCB10E1EF;
	Wed, 16 Dec 2026 06:21:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2C1210E1EF;
 Wed, 16 Dec 2026 06:21:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8DB734361D;
 Wed, 16 Dec 2026 06:21:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BA51F01562;
 Wed, 16 Dec 2026 06:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797402092;
 bh=qZ6h8hrvV7hpeVpRtzYecic70N4NyFJ8VR30R4N/QNM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Eh/26Za50sb1hEaEEB9V1+BcRIEyuMcDXEaKjr85ejiaSYRLlvKslyP6xBNM82qHl
 ePSRDRs7Jwr2e9JdnG8uJBTwyWknJvsrBuUZAfpppn7Tw35Svh/najOrUoc2x1d/dr
 plE7huRsGrZ5WWd2vQ8bhs074Cxyop4EEw28xOw/nb6paaWve1XNabHi3/vuJYBEx3
 lnSicnSvaBVxH+YuyIAGYdQTio0xKUbZkWY23JdIWuFK5z3IIDtNJenTCeZ2zuJqY7
 ckEXxPfk5WqCgi3hLq33JJQUTtcJg3MjKKzKb1rhtG8CNn5ZSyHrXUYbHj6bSUv+Ze
 cAadKOZhLtg6w==
Message-ID: <sashiko-outbox-272292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 26/29] drm/xe: Finalize defrag-IOVA copies with
 post-copy job
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-27-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-27-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:21:31 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/xe: unrecovered dma_iova_link() failure breaks
  dma_iova_destroy()
- [Medium] drm/xe: IOVA defrag finalize jobs lack RPM ref and
  suspend/FLR/shutdown drain
- [Medium] drm/xe: per-run IOMMU IOTLB flushes serialized in
  xe_iova_defrag_job_run()
- [Medium] drm/xe: xe_bo_defrag_use_iova() doubles IOMMU work when
  rebind still runs
- [Low] drm/xe: commit message and comment misstate
  xe_tt_iova_transfer() timing
--

commit 7daa3848260f0ad188e26a6ec79f90ef453cd992
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Finalize defrag-IOVA copies with post-copy job

This commit wires up packed-copy defragmentation for IOVA-mapped BOs by
mapping only changed pages for the GPU blit, transferring the old TT's
IOVA reservation to the new TT, and queuing a post-copy dependency job
to unlink old pages and relink the copied pages at their natural offsets.

> The finalize job tears down the temporary packed mapping,
> transfers the full old TT reservation to the new one, and
> relinks the copied pages at natural offsets.

[Severity: Low]
Is this description accurate about when the IOVA reservation is
transferred?

xe_tt_iova_transfer() runs synchronously in xe_bo_defrag_iova_copy()
before the finalize job is armed and pushed, not inside
xe_iova_defrag_job_run().  The header comment above
xe_bo_defrag_iova_copy() has the same mismatch.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 25a31852764c1..22e2c88b69946 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> +static struct dma_fence *xe_iova_defrag_job_run(struct xe_dep_job *dep_j=
ob)
> +{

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
> +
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

[Severity: High]
Can a dma_iova_link() failure here leave stale IOMMU PTEs pointing to
freed pages when the BO is later unmapped?

__dma_iova_link() calls iommu_map_nosync() with GFP_ATOMIC, which can
fail with -ENOMEM under memory pressure.  Continuing the loop leaves an
unmapped hole inside xe_tt->iova while xe_tt->iova_linked stays true.

When xe_tt_unmap_iova() later calls dma_iova_destroy() for the full
reservation size, the IOMMU unmap path (both generic_pt __unmap_range()
and __iommu_unmap_domain_pgtbl()) stops at the first unmapped hole and
leaves all trailing PTEs installed, while dma_iova_destroy() still frees
the IOVA range and TTM returns the pages to the allocator.  On SWIOTLB
devices, iommu_dma_iova_unlink_range_slow() also returns early at the
hole, leaking bounce slots for pages past it.

> +
> +	/* Sync the relinked changed runs into the device's view. */
> +	for (r =3D 0; r < job->copy.nr_runs; r++) {
> +		size_t off =3D (size_t)job->copy.runs[r].start << PAGE_SHIFT;
> +		size_t len =3D (size_t)job->copy.runs[r].count << PAGE_SHIFT;
> +
> +		/*
> +		 * Point of no failure (as with the relink above): warn on a
> +		 * sync error so a stale IOMMU cache does not fail silently.
> +		 */
> +		drm_WARN_ON(&xe->drm, dma_iova_sync(dev, &xe_tt->iova, off, len));
> +	}

[Severity: Medium]
Does issuing dma_iova_unlink() and dma_iova_sync() once per changed run
amplify IOMMU flushes on the BO's kernel-fence critical path?

Every dma_iova_unlink() runs a synchronous iommu_iotlb_sync() under
domain->cache_lock, and every dma_iova_sync() triggers iommu_sync_map()
(a synchronous flush per run on caching-mode or virtual IOMMUs).  Because
all finalize jobs serialize on the single ordered xe-iova-defrag-wq
before the BO's DMA_RESV_USAGE_KERNEL fence signals, fragmented BOs with
many alternating borrowed and upgraded chunks stall subsequent
xe_exec_ioctl() submissions and CPU faults behind 1 + nr_runs unlink
flushes and nr_runs sync calls.

At minimum, the second loop could coalesce dma_iova_sync() across the
span from the first changed run to the end of the last one.

[ ... ]

> +	drm_sched_job_arm(&job->dep.drm);
> +	fence =3D dma_fence_get(&job->dep.drm.s_fence->finished);
> +	drm_sched_entity_push_job(&job->dep.drm);
> +
> +	dma_fence_put(copy_fence);
> +
> +	return fence;

[Severity: Medium]
Can xe_iova_defrag_job_run() execute dma_iova_*() on xe->drm.dev while
the device is runtime-suspended, undergoing FLR, or suspending?

xe_bo_defrag_suspend() returns as soon as xe_tile_migrate_wait() finishes
(or immediately when xe_wedged(xe) is true), without draining
xe->mem.defrag.iova_sched or the non-freezable xe-iova-defrag-wq:

CPU0 (suspend / shutdown)         xe-iova-defrag-wq
xe_bo_defrag_suspend()
  xe_tile_migrate_wait()
    (copy_fence signals)          drm_sched queues finalize job
  return
__xe_driver_flr() / suspend       xe_iova_defrag_job_run()
                                    dma_iova_destroy() <-- IOMMU active

Separately, xe_bo_defrag() drops its runtime PM reference right after
xe_bo_defrag_iova_copy() returns, and xe_iova_defrag_job holds no
reference of its own, so runtime suspend can put the GPU into D3 while
the finalize job is queued or running.  On ATS-enabled IOMMUs,
dma_iova_destroy() and dma_iova_unlink() then issue Device-TLB
invalidations to a powered-off or resetting endpoint, causing
invalidation timeouts.

Holding a runtime PM reference across the finalize job's lifetime and
draining the finalize scheduler and iova_wq in xe_bo_defrag_suspend()
(even when wedged) would close both gaps.

[ ... ]

> +static bool xe_bo_defrag_use_iova(struct ttm_buffer_object *ttm_bo,
> +				  struct ttm_tt *old_tt)
> +{
> +	struct xe_ttm_tt *xe_tt, *old_xe_tt;
> +
> +	if (!old_tt || !ttm_bo->ttm)
> +		return false;
> +
> +	xe_tt =3D container_of(ttm_bo->ttm, struct xe_ttm_tt, ttm);
> +	old_xe_tt =3D container_of(old_tt, struct xe_ttm_tt, ttm);
> +
> +	/*
> +	 * The old tt must hold a live IOVA mapping (the packed copy reads its
> +	 * IOVA and the finalize job transfers its reservation to the new tt),
> +	 * and the new tt must be eligible to take the temporary copy-step
> +	 * reservation. Eligibility is a deterministic per-device decision taken
> +	 * at tt creation, so for a given BO the old and new tt always agree;
> +	 * the explicit old-tt check guards against ever routing a sg-fallback
> +	 * old tt into xe_tt_iova_transfer() (which would copy an invalid iova).
> +	 */
> +	return xe_tt->iova_eligible && old_xe_tt->use_iova;
> +}

[Severity: Medium]
Does selecting the packed-IOVA path unconditionally double IOMMU work
when GPU rebind still runs and no pages are borrowed?

On L2-flush-optimized hardware (Xe3.5+ iGPUs, where
xe_device_is_l2_flush_optimized() is true), as well as preempt-fence
VMs, fault-mode VMs, and unbound BOs, xe_bo_trigger_rebind() still
invalidates and evicts the BO even when defrag_iova is true.  When a BO
up to XE_BO_DEFRAG_SIZE_LIMIT is fully upgraded in one pass,
ttm_tt_owned_pages(ttm_bo->ttm) equals num_pages (zero borrowed pages).

In that case the packed-IOVA path saves neither borrowed-page mappings
nor GPU rebinds, while allocating a full-size temporary reservation,
doing twice the dma_iova_link(), unlink, and sync work, and putting full
IOMMU teardown and relink behind xe-iova-defrag-wq on the BO's kernel
fence.  Falling back to the full-mapping path when no pages are borrowed
and rebind cannot be avoided would avoid that overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D26
