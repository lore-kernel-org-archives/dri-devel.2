Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B5606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjC8UWZc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1331D10E069;
	Wed, 16 Dec 2026 06:07:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CBB810E069;
 Wed, 16 Dec 2026 06:07:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CCEDC43E9E;
 Wed, 16 Dec 2026 06:07:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9343D1F00936;
 Wed, 16 Dec 2026 06:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401266;
 bh=Vax8L0xhhSdizHRk+gYxpKdsWm17VOw3mFb8FJghFog=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BjC8UWZcYkej6aoH40CKnVvj7cvem6bcsAHxRrtSXBlmYgwLeIgzOMne6LcuCpU8o
 PzCls9x/zRC0mUDy1Htg0wNDJVskxg7HhMK1IfAaLcU1BrzwP22BmKUWjn9vyFtnAq
 CPKljr9td4W8FGJuupWD5mmU/NsbGyEi/FmOQ/8IUKpbTiJ0Z31gfu0PaW5r61rSyr
 yhylP5Cv19njtSVdszBOsidGXKfL9HsQOJgUhW9w8jobVxH1OvnxDN1EHTasGDqgMX
 rEwB3HiwlJTxoe+v9fs9UGIh4RHbzCzrrpnxr51rA4BUOJAGLwIQCZWAdcrDGs/sTw
 e/zHr5aLXzC1w==
Message-ID: <sashiko-outbox-272247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 18/29] drm/xe: Add defrag profiling tracepoints
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-19-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-19-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:07:46 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/xe: incomplete lock_ns accounting in xe_bo_defrag_one()
- [Low] drm/xe: unconditional and duplicate ktime_get() in
  xe_bo_defrag_one()
- [Low] drm/xe: open-coded dev_name(xe->drm.dev) instead of
  __dev_name_xe(xe)
--

commit 55ddb6d41d19dc7bf6752fa12e1ed715472f5c55
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add defrag profiling tracepoints

This commit adds the xe_bo_defrag_worker and xe_bo_defrag_one tracepoints
to profile the page defragmentation worker and measure its lock-wait,
preallocation, and lock-held phases.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 21cf80a1a19e7..3602d33e24a8e 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1587,7 +1589,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, s=
truct xe_bo *bo,
> =20
>  	order =3D ttm_pool_prealloc_order(pool);
> =20
> +	t0 =3D ktime_get();
>  	xe_bo_lock(bo, false);
> +	lockwait_ns =3D ktime_to_ns(ktime_sub(ktime_get(), t0));
>  	if (!xe_bo_needs_defrag(bo))
>  		goto remove;
> =20
> @@ -1605,7 +1609,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, s=
truct xe_bo *bo,
>  		goto remove;
>  	xe_bo_unlock(bo);
> =20
> +	t0 =3D ktime_get();
>  	ret =3D ttm_pool_prealloc_fill(pool, caching, &pp, want);
> +	prealloc_ns =3D ktime_to_ns(ktime_sub(ktime_get(), t0));
>  	if (ret)
>  		goto out;
>  	if (!pp.count) {
> @@ -1613,7 +1619,10 @@ static int xe_bo_defrag_one(struct xe_device *xe, =
struct xe_bo *bo,
>  		goto out;
>  	}
> =20
> +	t0 =3D ktime_get();
>  	xe_bo_lock(bo, false);
> +	lockwait_ns +=3D ktime_to_ns(ktime_sub(ktime_get(), t0));
> +	t0 =3D ktime_get();
>  	if (!xe_bo_needs_defrag(bo))
>  		goto remove;

[Severity: Low]
Should these ktime_get() calls be gated on trace_xe_bo_defrag_one_enabled()?

xe_bo_defrag_one() currently calls ktime_get() unconditionally, even when
tracing is off and while draining skipped BOs that do not consume the byte
budget.  Checking trace_xe_bo_defrag_one_enabled() once on entry avoids tho=
se
clocksource reads when the tracepoint is disabled.

The two back-to-back ktime_get() calls after the second xe_bo_lock() could
also reuse a single timestamp instead of reading the clocksource twice under
the BO dma-resv lock.

> @@ -1644,6 +1653,7 @@ static int xe_bo_defrag_one(struct xe_device *xe, s=
truct xe_bo *bo,
>  				 XE_GT_STATS_ID_DEFRAG_MB_MOVED,
>  				 *consumed >> 20);
>  	xe_bo_unlock(bo);
> +	lock_ns =3D ktime_to_ns(ktime_sub(ktime_get(), t0));
>  	goto out;
> =20
>  remove:

[Severity: Low]
Does lock_ns miss part of the lock-held time in xe_bo_defrag_one()?

In phase 2, taking the remove branch (for example if the BO was migrated or
pinned while unlocked during preallocation) skips the lock_ns calculation a=
nd
reports lock_us=3D0, even though t0 was armed after acquiring the lock.

Phase 1 lock-held time is also omitted from lock_ns even though lockwait_ns
accumulates both phases.  Finally, sampling lock_ns after xe_bo_unlock(bo)
can include post-unlock preemption delay in the reported lock-held duration.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_trace_bo.h b/drivers/gpu/drm/xe/xe_tra=
ce_bo.h
> index 36fc7eb658828..d3c06fd4c7dd7 100644
> --- a/drivers/gpu/drm/xe/xe_trace_bo.h
> +++ b/drivers/gpu/drm/xe/xe_trace_bo.h
> @@ -90,6 +90,58 @@ TRACE_EVENT(xe_bo_move,
>  		      __get_str(new_placement_name), __get_str(device_id))
>  );
> =20
> +TRACE_EVENT(xe_bo_defrag_worker,
> +	    TP_PROTO(struct xe_device *xe, u64 defrag_bytes, bool enter),
> +	    TP_ARGS(xe, defrag_bytes, enter),
> +	    TP_STRUCT__entry(__string(dev, dev_name(xe->drm.dev))

[Severity: Low]
Can this reuse the existing __dev_name_xe(xe) helper defined in xe_trace_bo=
.h
instead of open-coding dev_name(xe->drm.dev)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D18
