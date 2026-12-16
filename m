Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8CD606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuTTZAr3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98FB210E253;
	Wed, 16 Dec 2026 06:18:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0163410E1EF;
 Wed, 16 Dec 2026 06:18:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C02745253;
 Wed, 16 Dec 2026 06:18:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6779C1F00936;
 Wed, 16 Dec 2026 06:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401917;
 bh=IynDU7VhrW6zJ76Nrqc1mvNXnPJmTLlG8uAerHiepmo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HuTTZAr3xi2asKKUWLTmX4MVcQWMFKzIIs+5HTNSER5LqnKGZVzr1GO7IQGbm+Frd
 /N12nEPrqh7kakUw/QvO0h0EgxPPdLkT4746AztyEIpKuJ7ABY1CTvMEMRaQTNdZz/
 2l9tZDCHD/WFRqrjwzGIWK/AJCuMqovjy64Smu11Bn68ZtUcQKbtyRz+oKnAguryJ1
 5+e3un0dSJgNmhk44NMYfeZt0npmTKbT9WnjVtqiqM4OgIfWQUq57pi7PCJApDAAWv
 EkKsUJQuk6FtAujUMt/Ag+Vl3s/qEPqran+DkuX6l3DcHtQEfSRQd4k9Jfkg3qsFOd
 6daR3QizkbTAw==
Message-ID: <sashiko-outbox-272284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 28/29] drm/xe: Add bo_defrag debugfs entry
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-29-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-29-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:18:37 +0000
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,LONGWORDS,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: O(N log N) spinlock and resv amplification in
  xe_bo_defrag_print()
- [Low] drm/xe: unconditional defrag spinlock acquisition in
  xe_ttm_bo_destroy()
- [Low] drm/xe: xe_bo_defrag_print() masks running state and reads
  unarmed timer
--

commit 06e849937be81e970f0460c13b636a458f4eabe9
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add bo_defrag debugfs entry

This commit adds a bo_defrag debugfs file and xe_bo_defrag_print() to report
the BO defragmentation worker state and a snapshot of the BOs currently on
the defrag list.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 22e2c88b69946..ead30d287bfe5 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -2549,6 +2549,105 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
>  		xe_bo_defrag_remove(bo);
>  }

[Severity: Low]
Should xe_ttm_bo_destroy() avoid taking xe->mem.defrag.lock for devices or =
BOs
that can never be tracked on xe->mem.defrag.list?

In commit "drm/xe: Track BOs backed at a sub-optimal page order",
xe_ttm_bo_destroy() calls __xe_bo_defrag_remove(bo) unconditionally, which
acquires the global xe->mem.defrag.lock spinlock on every BO teardown even
when !xe_bo_defrag_supported(xe) or when the BO is a kernel, pagetable,
imported, or VRAM-only object.  Since xe_bo_needs_defrag() only ever tracks
ttm_bo_type_device BOs with XE_BO_FLAG_SYSTEM when xe_bo_defrag_supported(x=
e)
is true, checking those immutable predicates before locking avoids
unnecessary global spinlock contention and keeps ineligible BO teardowns fr=
om
stalling behind xe_bo_defrag_print().

[ ... ]

> +	/* The worker's timer is only (re)armed under the lock. */
> +	scoped_guard(spinlock, &xe->mem.defrag.lock) {
> +		interval_ms =3D xe->mem.defrag.interval_ms;
> +		pending =3D delayed_work_pending(dwork);
> +		delay =3D (long)(dwork->timer.expires - jiffies);
> +		running =3D work_busy(&dwork->work) & WORK_BUSY_RUNNING;
> +		list_for_each_entry(bo, &xe->mem.defrag.list, defrag_link)
> +			count++;
> +	}
> +
> +	drm_printf(p, "beneficial_order: %u\n",
> +		   ttm_pool_prealloc_order(&xe->ttm.pool));
> +	drm_printf(p, "size_limit: %llu\n", (u64)XE_BO_DEFRAG_SIZE_LIMIT);
> +	drm_printf(p, "interval_ms: %u (default %u, max %u)\n", interval_ms,
> +		   XE_BO_DEFRAG_INTERVAL_MS, XE_BO_DEFRAG_INTERVAL_MAX_MS);
> +	if (pending)
> +		drm_printf(p, "worker: pending, next run in %u ms\n",
> +			   jiffies_to_msecs(max(delay, 0L)));
> +	else
> +		drm_printf(p, "worker: %s\n", running ? "running" : "idle");

[Severity: Low]
Can this hide the running state of xe_bo_defrag_worker() and read an unarmed
dwork->timer.expires?

Both pending and running are true at the same time whenever
xe_bo_defrag_worker() is executing and xe_bo_defrag_add() re-arms the work
via xe_bo_defrag_kick_locked() -> mod_delayed_work() (or the worker
reschedules itself before returning).  Checking if (pending) before running
in an exclusive if/else suppresses the running state, and once the timer
fires while the current pass is still running, bo_defrag reports only
"worker: pending, next run in 0 ms".

Separately, xe_bo_defrag_suspend() calls cancel_delayed_work_sync() outside
xe->mem.defrag.lock, which transiently sets WORK_STRUCT_PENDING_BIT even on
an idle work item whose timer is unarmed:

CPU0 (debugfs read)               CPU1 (suspend)
xe_bo_defrag_print()              xe_bo_defrag_suspend()
                                    cancel_delayed_work_sync()
                                      work_grab_pending()
                                        try_to_grab_pending()
                                          set WORK_STRUCT_PENDING_BIT
  spin_lock(&defrag.lock)
  delayed_work_pending(dwork)
  dwork->timer.expires - jiffies  <-- unarmed timer (expires =3D=3D 0)
  spin_unlock(&defrag.lock)

Without checking timer_pending(&dwork->timer), an idle or canceling worker =
is
reported as pending, and on 32-bit kernels (where jiffies starts at
INITIAL_JIFFIES), (long)(0 - jiffies) is positive during the first 5 minutes
after boot or after half a jiffies wrap, printing a bogus future delay.
Checking timer_pending(&dwork->timer) before computing the delay and
reporting running independently of pending would avoid both issues.

[ ... ]

> +	/* The list may have changed while unlocked; snapshot at most @count. */
> +	scoped_guard(spinlock, &xe->mem.defrag.lock) {
> +		list_for_each_entry(bo, &xe->mem.defrag.list, defrag_link) {
> +			if (nr =3D=3D count)
> +				break;
> +			bos[nr] =3D xe_bo_get_unless_zero(bo);
> +			if (bos[nr])
> +				nr++;
> +		}
> +	}
> +
> +	for (i =3D 0; i < nr; i++) {
> +		u64 size, subopt =3D 0;
> +		bool needs;
> +
> +		bo =3D bos[i];
> +		if (!err)
> +			err =3D xe_bo_lock(bo, true);
> +		if (!err) {
> +			size =3D xe_bo_size(bo);
> +			if (bo->ttm.ttm)
> +				subopt =3D (u64)ttm_tt_suboptimal_pages(bo->ttm.ttm) <<
> +					PAGE_SHIFT;
> +			needs =3D xe_bo_needs_defrag(bo);
> +			xe_bo_unlock(bo);
> +
> +			drm_printf(p, "  bo[%u] %p: size=3D%llu suboptimal=3D%llu needs_defra=
g=3D%s\n",
> +				   i, bo, size, subopt, str_yes_no(needs));
> +			total_size +=3D size;
> +			total_subopt +=3D subopt;
> +		}
> +		xe_bo_put(bo);
> +	}
> +	kvfree(bos);

[Severity: Medium]
Can reading bo_defrag amplify xe->mem.defrag.lock holds and xe_bo_lock()
acquisitions to O(N log N)?

bo_defrag is registered in debugfs_list[], which opens via drm_debugfs_open=
()
-> single_open().  seq_read_iter() starts with a PAGE_SIZE buffer and, once
the output overflows (roughly past 50 BOs), doubles the buffer and re-runs
xe_bo_defrag_print() from scratch O(log N) times.

Because xe_bo_defrag_print() never checks seq_has_overflowed() and does not
use a seq_operations iterator, every retry repeats both full O(N) walks of
the unbounded xe->mem.defrag.list under the device-global spinlock
xe->mem.defrag.lock (stalling concurrent BO teardown in xe_ttm_bo_destroy()
and BO moves across the device) and continues acquiring xe_bo_lock(bo, true)
(the shared xe_vm_resv(vm) for VM-private BOs) for every remaining BO even
after the seq_file buffer has already overflowed.  Using a seq_operations
iterator, or stopping the loop on seq_has_overflowed(), would avoid the
repeated full-list spinlock walks and lock acquisitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D28
