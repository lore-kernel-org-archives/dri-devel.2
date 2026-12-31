Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AE3606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 12:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah7NdGWY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7487110E240;
	Thu, 31 Dec 2026 12:29:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 636EB10E17D;
 Thu, 31 Dec 2026 12:29:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 271534031A;
 Thu, 31 Dec 2026 12:29:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2941F000DA;
 Thu, 31 Dec 2026 12:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798720190;
 bh=PBCINfa2yeJZBe0tec2V5qu/p+/JixFcorjn5pvIyxQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ah7NdGWYS+xYFq3Ap8IY5gxCOjvu42DZ4DqFFcbmhddaWpP6CM786U9ry2CUXzHLz
 pCnp3nOTR8hxqexRRCBLBa2V7JRgIrtCAZadLhBBRLL2zmF0wfwqkUbS/uKhW9S5P2
 oP/rHeyR8YlGxn2bRqbMFVyBNSaKDurUACa6SNRGolcTM5fvmmVSNdIhWZ51+abfH9
 rJ1zdIUNBXDqUX99YdMkFCm6Qzn7xbzoWyFe4DydFGOrsosVAbGRAGGCXSzTQo2k83
 B3HrmisU+++C0wQqFWO/fnGMx7Mwi2+oMT+YiqDHo2srkigZZnkDypyKk5vD3Q4lwl
 BwStOeezPC/hQ==
Message-ID: <sashiko-outbox-293922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/pagefault: Wake a worker which is asleep for
 a new page fault
To: "Rahul Kumar Rai" <learn.rahul.rai@gmail.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261231-gift-1-1231-174212-v2-1-6f6e53567c0b@gmail.com>
References: <20261231-gift-1-1231-174212-v2-1-6f6e53567c0b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:29:49 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: xe_pagefault_queue_pop() worker wakeup bypasses FLR
  flush_workqueue()
- [Medium] drm/xe: xe_pagefault_queue_pop() triggers spurious worker
  wakeups and double-queueing
--

commit 64fa5631e68c76427301c339cdce91c05225509a
Author: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

drm/xe/pagefault: Wake a worker which is asleep for a new page fault

This commit changes page fault worker wakeups to skip workers with a valid
cache and wakes another worker from xe_pagefault_queue_pop() when unchained
faults remain in the queue.

> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pa=
gefault.c
> index 77436d7faaa74..31d5b26ce7096 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -506,6 +506,31 @@ static bool xe_pagefault_queue_empty(struct xe_pagef=
ault_queue *pf_queue)
>  	return pf_queue->head =3D=3D pf_queue->tail;
>  }
> =20
> +/*
> + * Workers share the queue, but a wakeup is addressed to a single worker=
, and
> + * queueing the work of a worker which is servicing a fault does not run=
 it
> + * until that fault is done. So skip workers whose cache is valid, they =
are
> + * servicing a fault. If that is true for all of them, no wakeup is need=
ed,
> + * since each worker looks at the queue again after its fault.
> + */
> +static void xe_pagefault_wake_worker(struct xe_device *xe)
> +{
> +	int i;
> +
> +	lockdep_assert_held(&xe->usm.pf_queue.lock);
> +
> +	for (i =3D 0; i < xe->info.num_pf_work; ++i) {
> +		struct xe_pagefault_work *pf_work =3D xe->usm.pf_workers +
> +			xe->usm.current_pf_work++ % xe->info.num_pf_work;
> +
> +		if (pf_work->cache.start !=3D XE_PAGEFAULT_CACHE_START_INVALID)
> +			continue;
> +
> +		queue_work(xe->usm.pagefault_wq, &pf_work->work);
> +		break;
> +	}
> +}
> +
>  static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
>  				   struct xe_pagefault **pf, int id)
>  {
> @@ -579,8 +604,11 @@ static bool xe_pagefault_queue_pop(struct xe_pagefau=
lt_queue *pf_queue,
>  			continue;
>  		}
> =20
> -		if (!xe_pagefault_try_chain(pf_queue, lpf))
> +		if (!xe_pagefault_try_chain(pf_queue, lpf)) {
> +			/* More to do than this worker can service at once */
> +			xe_pagefault_wake_worker(xe);
>  			break;
> +		}
> =20
>  		xe_pagefault_queue_advance(pf_queue);
>  	}

[Severity: Medium]
Can calling xe_pagefault_wake_worker() from inside a running worker bypass
flush_workqueue(xe->usm.pagefault_wq) during PCIe FLR preparation?

xe_gt_flr_prepare() calls xe_migrate_flr_prepare() before xe_uc_flr_prepare=
()
and xe_pagefault_reset(), so queued faults can still be present in pf_queue
when xe_migrate_flr_prepare() flushes pagefault_wq.  Because flush_workqueu=
e()
only waits for work items already queued at its snapshotted flush color, a
worker newly queued by xe_pagefault_queue_pop() receives the next color and
is not waited for:

CPU0 (FLR)                worker 0                worker 1
xe_migrate_flr_prepare()
  flush_workqueue(...)
    (waits on color C)    xe_pagefault_queue_pop()
                            pops F1, sees F2
                            xe_pagefault_wake_worker()
                              queue_work(worker 1)
                              (color C+1)
                          finishes F1, returns
  flush_workqueue() returns
  xe_migrate_ulls_fini()
    disable_delayed_work_sync()
                                                  xe_pagefault_service()
                                                    xe_migrate_ulls_enter()
                                                    <-- races with fini

Worker 1 then runs xe_migrate_ulls_enter() concurrently with or after
xe_migrate_ulls_fini(), pushing a ULLS_ENTER job during FLR teardown and
taking a runtime PM reference via xe_pm_runtime_get_noresume() while
m->ulls.exit_work is already disabled and cannot run to release it.

[Severity: Medium]
Does this unconditional xe_pagefault_wake_worker() call cause spurious work=
er
wakeups and double-queueing on normal multi-fault bursts?

When a burst of N unrelated faults arrives, xe_pagefault_handler() already
wakes N workers, but xe_pagefault_wake_worker() only skips workers whose
cache.start is valid.  Sibling workers that are still pending or have just
entered xe_pagefault_queue_work() (running guard(xe_pm_runtime)(xe) or wait=
ing
on pf_queue->lock) still have XE_PAGEFAULT_CACHE_START_INVALID.

When the first worker pops its fault and sees the next unchained fault at
pf_queue->tail, xe_pagefault_wake_worker() either wakes an additional idle
worker (when num_pf_work > 2 and N < num_pf_work) or re-queues a sibling
worker whose WORK_STRUCT_PENDING_BIT was already cleared on startup (even at
the default num_pf_work =3D=3D 2).  Those extra dispatches perform unnecess=
ary
xe_pm_runtime get/put cycles and contend on pf_queue->lock only to see an
empty queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-gift-1-123=
1-174212-v2-1-6f6e53567c0b@gmail.com?part=3D1
