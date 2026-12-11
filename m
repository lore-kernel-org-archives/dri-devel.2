Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8785A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXtMrT4L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEC0210E3B0;
	Fri, 11 Dec 2026 02:27:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5755810E3B0;
 Fri, 11 Dec 2026 02:27:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B99B260D5F;
 Fri, 11 Dec 2026 02:27:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54AE71F0093B;
 Fri, 11 Dec 2026 02:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796956044;
 bh=7aYQnO6YonxBQO3NvB4JB80oDEI3S0JjsWIgyqrLaFQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FXtMrT4LcmIeJrUiIXF8KTDAswbtOj6XnVva5rz+XNv3B/QcsWQJ6J8qqtS5A5ipo
 2okjTsbW9+OkC+WoOtwurXaaHSVnBpYKkH7fJj+MPaA/98YrBiZRTxwk1WjHQz3miz
 WkVbz+km6QEGef3MwSegH95QLqgr6QUm7ISY4zSqdahCBngERZLfUSTk77pMZggVMz
 0buj7BgRFq94cDak/iDaIBE3ypZGlHfZRd63E0B0gqX6Bs/XafUycQt4siT5DaGwjD
 3HbcDZo41+60grJ53J0u8iQ3dR/RSa1YJWYgWnEi+Qn+gX7p0hTFfCO29QjPvw1akJ
 yvFTKUBFSAXHg==
Message-ID: <sashiko-outbox-262370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 29/30] drm/xe: Add bo_defrag debugfs entry
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-30-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-30-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:27:23 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/xe: stale suboptimal bytes in xe_bo_defrag_print() for
  unpopulated BOs
- [Low] drm/xe: lockless dwork->timer.expires read in
  xe_bo_defrag_print()
- [Low] drm/xe: work_busy() pending bit misreported as running in
  xe_bo_defrag_print()
--

commit 7674acfadbeba207db463f6f95b865d7b72bab7f
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add bo_defrag debugfs entry

This commit adds xe_bo_defrag_print() and exposes it via a bo_defrag
debugfs file to report BO defragmentation worker state and per-BO
suboptimal backing statistics.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 7deac9b3a6cb1..1d632e3e8f82c 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -2476,6 +2476,103 @@ static void xe_bo_defrag_update(struct xe_bo *bo)

[ ... ]

> +int xe_bo_defrag_print(struct xe_device *xe, struct drm_printer *p)
> +{

[ ... ]

> +	if (delayed_work_pending(dwork)) {
> +		long delay =3D (long)(READ_ONCE(dwork->timer.expires) - jiffies);
> +
> +		drm_printf(p, "worker: pending, next run in %u ms\n",
> +			   jiffies_to_msecs(max(delay, 0L)));

[Severity: Low]
Can this lockless read of dwork->timer.expires race with
xe_bo_defrag_schedule_locked()?

queue_delayed_work_on() sets WORK_STRUCT_PENDING_BIT before
__queue_delayed_work() updates timer->expires with a plain store:

CPU0                                CPU1
xe_bo_defrag_schedule_locked()
  queue_delayed_work_on()
    test_and_set_bit(PENDING_BIT)
                                    xe_bo_defrag_print()
                                      delayed_work_pending(dwork) -> true
                                      READ_ONCE(dwork->timer.expires)
                                        <-- data race / stale expiry
    __queue_delayed_work()
      timer->expires =3D jiffies + delay

That creates a KCSAN data race against __queue_delayed_work() and can
print a stale or zero expiry as the next-run delay.  Sampling the worker
state while still holding xe->mem.defrag.lock would avoid racing with
xe_bo_defrag_schedule_locked().

> +	} else {
> +		drm_printf(p, "worker: %s\n",
> +			   work_busy(&dwork->work) ? "running" : "idle");
> +	}

[Severity: Low]
Should this mask work_busy(&dwork->work) with WORK_BUSY_RUNNING?

work_busy() returns a bitmask of WORK_BUSY_PENDING and WORK_BUSY_RUNNING.
If another CPU queues dwork via xe_bo_defrag_add() between
delayed_work_pending(dwork) returning false and work_busy() running,
work_busy() returns WORK_BUSY_PENDING alone and this misreports a pending
worker as running.

[ ... ]

> +			if (bo->ttm.ttm)
> +				subopt =3D (u64)ttm_tt_suboptimal_pages(bo->ttm.ttm) <<
> +					PAGE_SHIFT;
> +			needs =3D xe_bo_needs_defrag(bo);

[Severity: Low]
Should this also check ttm_tt_is_populated(bo->ttm.ttm) before reading
ttm_tt_suboptimal_pages()?

If the shrinker calls ttm_tt_backup() between dropping xe->mem.defrag.lock
and acquiring xe_bo_lock(), TTM_TT_FLAG_PRIV_POPULATED is cleared while
bo->ttm.ttm remains non-NULL and nr_suboptimal_pages keeps the count from
the last populate.  That prints stale suboptimal bytes for an unpopulated
BO and inflates total_subopt even though xe_bo_needs_defrag() reports
needs_defrag=3Dno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D29
