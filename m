Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4303606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwm2JKb/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 528CF10E0E3;
	Fri, 11 Dec 2026 02:20:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B0CC10E0E3;
 Fri, 11 Dec 2026 02:20:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A977D61103;
 Fri, 11 Dec 2026 02:20:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443EA1F0092B;
 Fri, 11 Dec 2026 02:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955644;
 bh=WAX/YMkYLyDs4crCMpvRocmr//G97XaPTTeMfjEx5Zs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dwm2JKb/Xs8QJK+gb9KYSKE5grGG8p+IVRZN4bKNcia326J4BDjgXHahFpl6uWiaY
 gt1SBwEP9/xkLrHg9D66G7gRzariva8TlxW+Ts8ssLNsXX1NWS1QT4vRNP+ZI9ni5e
 Lw2PLpgBJ8Pwn2Yl63pxHhPs/0v3SxFq+IP6j0+Rydp0CiwYpPQTteCxH9VLA2dNf0
 WWIldUn75dtKbeCxPDzjUHEgX0R2t6TyUf3smidzE7cvJQFOx6pdoXTmfoaIy+hZ4z
 hkv/+Dp7pv5TKtn8DFYRo+40esgA5ai/NQsneJoY3S8+llxl+Cd4x2LJ/D52Zn7WfB
 T4TJrUZrGLs2Q==
Message-ID: <sashiko-outbox-262360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 24/30] drm/xe: Add per-device dependency scheduler
 for IOVA defrag finalize
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-25-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-25-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:20:43 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: xe_bo_defrag_fini() races with iova_sched free_job
  work on teardown
- [Low] drm/xe: xe_bo_defrag_init() allocates iova_sched when defrag is
  unsupported
--

commit a5df803d08dd3e60008fa665507c59805d4abd7c
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add per-device dependency scheduler for IOVA defrag finalize

This commit adds a per-device xe_dep_scheduler (mem.defrag.iova_sched) for
post-copy IOVA defragmentation finalize jobs, initialized in
xe_bo_defrag_init() when use_dma_iommu() is true and torn down in
xe_bo_defrag_fini().

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 4c1279432c858..eff723dad74ba 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1528,9 +1529,15 @@ static void xe_bo_defrag_fini(void *arg)
>  	 * ghost, which eviction at unbind can't find. With the worker disabled,
>  	 * all such ghosts have already been queued for delayed destruction, so
>  	 * flush it to tear down the old tt's DMA mappings before the device
> -	 * goes away.
> +	 * goes away, while the IOVA finalize scheduler can still signal the
> +	 * fences it waits on.
>  	 */
>  	flush_workqueue(xe->ttm.wq);
> +
> +	if (xe->mem.defrag.iova_sched) {
> +		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
> +		xe->mem.defrag.iova_sched =3D NULL;
> +	}
>  }

[Severity: Medium]
Can xe_dep_scheduler_fini() race with iova_sched's work_free_job and leak
completed finalize jobs during teardown?

flush_workqueue(xe->ttm.wq) only synchronizes with s_fence->finished
signaling, which happens in drm_sched_job_done() before work_free_job is
queued or executed on iova_sched's private ordered submit_wq:

teardown                          iova_sched submit_wq
xe_bo_defrag_fini()               drm_sched_run_job_work()
                                    drm_sched_job_done()
                                      drm_sched_fence_finished()
  flush_workqueue(xe->ttm.wq)
  xe_dep_scheduler_fini()
    drm_sched_entity_fini()
    drm_sched_fini()
      drm_sched_wqueue_stop()
        pause_submit =3D true
        cancel_work_sync(
          &sched->work_run_job)       drm_sched_run_free_queue()
        cancel_work_sync(
          &sched->work_free_job)
      !list_empty(&pending_list)  <-- job leaked, dev_warn()

drm_sched_entity_fini() only waits on entity->entity_idle (completed
before drm_sched_fence_finished()), and drm_sched_wqueue_stop() sets
pause_submit =3D true and cancels work_free_job without running it.

Because xe_dep_scheduler does not implement .cancel_job, any job left on
sched->pending_list is leaked and triggers a dev_warn("Tearing down
scheduler while jobs are pending!") warning.

Draining iova_sched's pending_list or flushing its submit_wq before
calling xe_dep_scheduler_fini() would avoid this.

> @@ -1570,6 +1577,19 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
>   */
>  int xe_bo_defrag_init(struct xe_device *xe)
>  {
> +	if (use_dma_iommu(xe->drm.dev)) {
> +		struct xe_dep_scheduler *iova_sched;
> +
> +#define XE_BO_MAX_IOVA_DEFRAG_JOBS	16	/* Picking a reasonable value */
> +		iova_sched =3D xe_dep_scheduler_create(xe, NULL, "xe_iova_defrag",
> +						     XE_BO_MAX_IOVA_DEFRAG_JOBS);
> +#undef XE_BO_MAX_IOVA_DEFRAG_JOBS
> +		if (IS_ERR(iova_sched))
> +			return PTR_ERR(iova_sched);
> +
> +		xe->mem.defrag.iova_sched =3D iova_sched;
> +	}
> +
>  	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
>  }

[Severity: Low]
Should this also be gated on xe_bo_defrag_supported(xe)?

Every other defragmentation path checks xe_bo_defrag_supported(xe), and
its inputs are already initialized when xe_bo_defrag_init() runs.

Without that check, IOMMU-DMA devices with defragmentation disabled
still allocate an unused scheduler, a private WQ_MEM_RECLAIM workqueue,
and an idle rescuer kthread, and can fail probe if that allocation fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D24
