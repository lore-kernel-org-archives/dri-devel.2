Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BD6606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8eih7oy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 537C810E08F;
	Fri, 11 Dec 2026 07:27:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1E3010E08F;
 Fri, 11 Dec 2026 07:26:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0F288600E9;
 Fri, 11 Dec 2026 07:26:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E90A1F0092B;
 Fri, 11 Dec 2026 07:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796974017;
 bh=W+ArC85LNAINM4XlfrVLG5gJ58PF2sOTLMEKVgX0PfM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=K8eih7oyhY8DAai0b+OjF5i0mjYeHuq2B5KxrfaICWxCYCjf9BcZL7LYxMC9l0VJO
 ZxzLTTvyAjUptd2HODAkpYjIJu9Y5Jq97FqiVd1UPON3NL5L+v5LCNvbNTEZKOHaKl
 PoQXTabnnkhOA+1kS9fPJTRRi32F07Xfd1up/5yaJ1hK9Rd/mhZ5IKbxsI8AfvqG9c
 0iVirf9c+Yl4P21AoMIuuTsMP8rC/n+3xB6+iJ1NGPeVzZovv1ydM0S3MnPnMmtDAa
 80TopCZStj3mRkB3FshaWdf4WQj1InMLAJQE7Y4rAyPJetGcr5rrbMvNT/mkE3gQBI
 3zYgqZ2E7zPPA==
Message-ID: <sashiko-outbox-262775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 23/29] drm/xe: Add per-device dependency scheduler
 for IOVA defrag finalize
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-24-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-24-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:26:57 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: race between drm_sched_entity_wakeup() and
  xe_bo_defrag_fini()
--

commit cc06b17865cac809bd33106328671c7685ad8016
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add per-device dependency scheduler for IOVA defrag finalize

This commit adds a per-device xe_dep_scheduler and private ordered
workqueue in xe_bo_defrag_init() for IOVA-mapped BO defrag finalize jobs,
and tears them down in xe_bo_defrag_fini().

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 08a3d242c9194..d3658f5ac4e7a 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1550,9 +1551,24 @@ static void xe_bo_defrag_fini(void *arg)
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
> +		/*
> +		 * Every finalize job has run by now, but the scheduler may not
> +		 * have freed the last ones yet. Nothing queues new jobs anymore
> +		 * and the workqueue is private to the scheduler, so drain it
> +		 * rather than tear the scheduler down with jobs pending.
> +		 */
> +		drain_workqueue(xe->mem.defrag.iova_wq);
> +		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
> +		xe->mem.defrag.iova_sched =3D NULL;
> +		destroy_workqueue(xe->mem.defrag.iova_wq);
> +		xe->mem.defrag.iova_wq =3D NULL;
> +	}
>  }

[Severity: Medium]
Can xe_bo_defrag_fini() race with an in-flight drm_sched_entity_wakeup()
callback and free sched->sched_rq[0] while it is still dereferenced?

When a finalize job waits on an external GPU copy fence,
drm_sched_entity_wakeup() clears entity->dependency before calling
dma_fence_put() and drm_sched_wakeup(entity->rq->sched).  Because
drm_sched_run_job_work() re-queues itself on iova_wq, it can observe
entity->dependency =3D=3D NULL, run the finalize job, and unblock
flush_workqueue(xe->ttm.wq) before drm_sched_entity_wakeup() returns:

CPU0                    CPU1                    CPU2
drm_sched_entity_wakeup()
  entity->dependency =3D NULL
  dma_fence_put(f)
                        drm_sched_run_job_work()
                          pops & runs job
                          signals finished fence
                                                xe_bo_defrag_fini()
                                                  flush_workqueue(...)
                                                  drain_workqueue(...)
                                                  xe_dep_scheduler_fini()
                                                    drm_sched_fini()
                                                      kfree(sched_rq[0])
  drm_sched_wakeup(
    entity->rq->sched)  <-- use-after-free

drm_sched_fini() synchronously frees sched->sched_rq[0] without waiting
for RCU, so entity->rq->sched dereferences freed memory.  If CPU0 reaches
drm_sched_wakeup() earlier while drain_workqueue() or destroy_workqueue()
is active, queuing work_run_job from the external fence-signaling context
instead hits WARN_ONCE(!is_chained_work(wq)) in __queue_work().

Calling synchronize_rcu() after flush_workqueue(xe->ttm.wq) and before
drain_workqueue(xe->mem.defrag.iova_wq) would ensure all in-flight
drm_sched_entity_wakeup() callbacks, which run under
dma_fence_lock_irqsave(), have finished before teardown proceeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D23
