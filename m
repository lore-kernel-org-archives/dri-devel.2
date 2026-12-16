Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CCF606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD12Z1vl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 847F110E61B;
	Wed, 16 Dec 2026 06:09:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E491B10E61B;
 Wed, 16 Dec 2026 06:09:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E28EF601D4;
 Wed, 16 Dec 2026 06:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79D0A1F00936;
 Wed, 16 Dec 2026 06:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401344;
 bh=ql81htyzrjnMiZNYQtYsi0+Dlze3NbHoyJlRos+NIf8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UD12Z1vlCDoXejlJhNcLg06mj/UMs3QYllNdvUtAF6NlZcvu4YECjUcQlkf0BbW2I
 JMRATkCIZwEiSmbku5H3Mn4In1hx52o3Kh6KXmi0GvLwXzjK9ug8CBGbjLcsat1ekD
 fByd89gy3YIZu9hp9NkV3cxlc+rLQG2nwmuZotzuRbXCYmgqMvlzQmlmnEvz6pXYaH
 NNptbTgsztcDP02Gg7G0EL2/A6pdQC4Zi+M2AxYbuvhf8ZGBf8glDpEoLVSdTlS+1V
 wEhHJ68lLNjpnAJlxo/CSYL+uJYDU/h48rBiUXH63PMrY36ajJqTNNoP9jyPDPV9OQ
 pKoTJWP9Cds1A==
Message-ID: <sashiko-outbox-272257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 23/29] drm/xe: Add per-device dependency scheduler
 for IOVA defrag finalize
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-24-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-24-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:09:02 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: race between drm_sched_entity_wakeup() and
  xe_bo_defrag_fini()
--

commit 54af38c8130f73e2f91ca9dc3f67ecdca31d8dfb
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add per-device dependency scheduler for IOVA defrag finalize

This patch adds a per-device xe_dep_scheduler and private ordered
workqueue for post-copy IOVA defrag finalize jobs, created in
xe_bo_defrag_init() and torn down in xe_bo_defrag_fini().

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index f234f89146e24..f80526b6e968b 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1553,9 +1554,24 @@ static void xe_bo_defrag_fini(void *arg)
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
Can an in-flight drm_sched_entity_wakeup() callback race with draining
iova_wq and freeing iova_sched here?

When a finalize job waits on a copy fence, drm_sched_run_job_work()
re-queues itself on iova_wq after installing drm_sched_entity_wakeup().
Once that callback clears entity->dependency, iova_wq can finish the job
and unblock flush_workqueue() before drm_sched_wakeup() runs:

CPU0                      CPU1                      CPU2
drm_sched_entity_wakeup()
  entity->dependency =3D NULL
  dma_fence_put(f)
                          drm_sched_run_job_work()
                            pop & run finalize job
                            signal s_fence->finished
                                                    xe_bo_defrag_fini()
                                                      flush_workqueue(...)
                                                      drain_workqueue(...)
                                                      xe_dep_scheduler_fini=
()
                                                        drm_sched_fini()
                                                          kfree(sched_rq[0])
  drm_sched_wakeup(
    entity->rq->sched)  <-- use-after-free

drm_sched_fini() frees sched->sched_rq[0] without an RCU grace period, so
entity->rq->sched is a use-after-free.  If drm_sched_wakeup() runs earlier
during drain_workqueue(), queueing work_run_job from the external fence
context hits WARN_ONCE(!is_chained_work(wq)) in __queue_work().

Calling synchronize_rcu() after flush_workqueue(xe->ttm.wq) and before
drain_workqueue(xe->mem.defrag.iova_wq) would wait for any in-flight
drm_sched_entity_wakeup() callback inside the fence lock's RCU read-side
critical section to finish.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D23
