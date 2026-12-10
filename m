Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A92606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBuR0fmb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E0D6112E77;
	Thu, 10 Dec 2026 20:14:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A812C112E77;
 Thu, 10 Dec 2026 20:14:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6BC2D43731;
 Thu, 10 Dec 2026 20:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 344081F0092B;
 Thu, 10 Dec 2026 20:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796933690;
 bh=Dq+qGtCas6aJh0fZo1FKAD8R1tbteJvVkzxRKQFEhMk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kBuR0fmb0608PamGPPCKm2A32ebJR05T7igX0U1zEBlxupI3vFd40HDhHP6WfTjdN
 P7kOJGwqlb/toj0WQ5lOXRT+BXQFyRRpU1CMx+/K32jWeL0/fnYNjQdUHVmVXZaXlF
 /RAWOjbWnbAH06AM+MZ5NYM/1oVuYBbHBd0P1CQWgj4Uy5uXhUAAn4jlPbziTZwSiv
 NL4p8N+TIKw+hlYWyy5YmTRnQUYtT+bysNa7pvkVkMQ7oy6R5O83clrGBeHWsYYQph
 4ADqeQLRV3srgRil33t4qLELWD9oznnvo8ClPJ0S4JwOIgwDNX2DUrkXMVobaOhxhh
 jYlstZhA9SEJA==
Message-ID: <sashiko-outbox-261982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/i915: Don't count queued time in the request
 watchdog
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210195937.1486041-8-rodrigo.vivi@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <20261210195937.1486041-8-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:14:49 +0000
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
- [High] drm/i915: watchdog timer re-arm races with retire and GT
  teardown
- [High] drm/i915: unprotected rq->hwsp_seqno[1] read in
  watchdog_running_ns()
- [High] drm/i915: mutable rq->engine check and RING_TIMESTAMP(0) race
  in watchdog
- [High] drm/i915: unprotected rq->context access in
  i915_request_watchdog_extend()
- [Medium] drm/i915: unbounded watchdog extension when request has not
  started
--

commit 93135ea0d9a6e3693b2e6f39e951f00c07a47770
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/i915: Don't count queued time in the request watchdog

This commit adds i915_request_watchdog_extend() to re-arm a request's
watchdog timer when it has not yet started or has been running for less
than its timeout, excluding virtual engines and pre-Gen11 GPUs.

Link: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16166

> diff --git a/drivers/gpu/drm/i915/i915_request.c b/drivers/gpu/drm/i915/i=
915_request.c
> index d2c7b1090df08..77954c59ece42 100644
> --- a/drivers/gpu/drm/i915/i915_request.c
> +++ b/drivers/gpu/drm/i915/i915_request.c

[ ... ]

> @@ -315,6 +317,54 @@ static void __rq_arm_watchdog(struct i915_request *r=
q)
>  			       HRTIMER_MODE_REL);
>  }
> =20
> +static bool watchdog_running_ns(struct i915_request *rq, u64 *running)
> +{
> +	struct intel_engine_cs *engine =3D rq->engine;
> +	intel_wakeref_t wf;
> +	u32 start, now;
> +
> +	wf =3D intel_gt_pm_get_if_awake(engine->gt);
> +	if (!wf)
> +		return false;
> +
> +	start =3D READ_ONCE(rq->hwsp_seqno)[1];
> +	now =3D intel_uncore_read(engine->uncore, RING_TIMESTAMP(engine->mmio_b=
ase));
> +	intel_gt_pm_put_async(engine->gt, wf);
> +
> +	*running =3D intel_gt_clock_interval_to_ns(engine->gt, now - start);
> +	return true;
> +}

[Severity: High]
Can dereferencing rq->hwsp_seqno[1] here fault on an unmapped HWSP or read a
corrupted timestamp?

watchdog_running_ns() runs in preemptible workqueue context without
rcu_read_lock(), unlike the other external readers of rq->hwsp_seqno.  Once=
 a
request retires, its timeline can be released via call_rcu() into
intel_timeline_fini(), which unmaps the HWSP:

CPU0 (kworker)                     CPU1
intel_gt_watchdog_work()
  !i915_request_completed(rq)
                                   i915_request_retire(rq)
                                     intel_context_unpin(rq->context)
                                     ...
                                       call_rcu(..., intel_timeline_fini)
  watchdog_running_ns(rq, ...)
    p =3D READ_ONCE(rq->hwsp_seqno)
    /* preempted across RCU GP */  intel_timeline_fini()
                                     i915_gem_object_unpin_map(...)
    start =3D p[1]  <-- use-after-free

Even before unmap, concurrent completion redirects rq->hwsp_seqno to
(u32 *)&rq->fence.seqno in i915_request_mark_complete() and overwrites
hwsp_seqno[1] with 0 on RCS/CCS via PIPE_CONTROL_QW_WRITE.  Without checking
completion under rcu_read_lock() (and using READ_ONCE() on the element load=
),
or when intel_gt_pm_get_if_awake() returns NULL after the GT parks on
retirement, intel_gt_watchdog_work() can fall through and falsely mark a
completed request guilty or ban its context.

> +/*
> + * Don't count the time a request spent queued behind others, only the t=
ime
> + * since it started. It stays bounded, since the requests ahead of it ar=
e.
> + */
> +bool i915_request_watchdog_extend(struct i915_request *rq)
> +{
> +	u64 timeout =3D rq->context->watchdog.timeout_us * NSEC_PER_USEC;
> +	u64 running =3D 0;

[Severity: High]
Is rq->context guaranteed to still be alive when reading
rq->context->watchdog.timeout_us here?

An i915_request releases its pin on rq->context during i915_request_retire()
rather than i915_fence_release(), and intel_gt_watchdog_work() only holds a
reference on rq without rcu_read_lock().  If userspace has closed the conte=
xt
and rq retires concurrently, rq->context can be freed before this dereferen=
ce
(immediately via kfree(ve) in __guc_context_destroy() for GuC virtual
contexts, or after an RCU grace period for others):

CPU0 (kworker)                     CPU1
intel_gt_watchdog_work()
  !i915_request_completed(rq)
                                   i915_request_retire(rq)
                                     intel_context_unpin(rq->context)
                                     ...
                                       __guc_context_destroy(ce)
                                         kfree(ve)
  i915_request_watchdog_extend(rq)
    rq->context->watchdog...  <-- use-after-free

> +	if (GRAPHICS_VER(rq->i915) < 11 ||
> +	    intel_engine_is_virtual(rq->engine) ||
> +	    !i915_request_has_initial_breadcrumb(rq))
> +		return false;

[Severity: High]
Does checking intel_engine_is_virtual(rq->engine) miss execlists virtual
requests and race with preemption?

Under execlists submission, execlists_dequeue() overwrites rq->engine with
the selected physical sibling, and resubmit_virtual_request() switches it
back to &ve->base on preemption or timeslicing.  Only rq->context->engine
remains &ve->base for the lifetime of the context.

As a result, a running virtual-engine request passes this check despite the
commit message stating virtual engines keep the old behaviour.  Worse, if
resubmit_virtual_request() restores rq->engine to &ve->base before
watchdog_running_ns() reloads rq->engine, engine->mmio_base is 0 (never
initialized in execlists_create_virtual()), causing intel_uncore_read() to
read invalid MMIO offset 0x0358 (RING_TIMESTAMP(0)).  Checking
rq->context->engine instead would avoid both issues.

> +	if (i915_request_started(rq)) {
> +		/* The 32b timestamp must not wrap within the timeout */
> +		if (timeout > intel_gt_clock_interval_to_ns(rq->engine->gt, S32_MAX))
> +			return false;
> +
> +		if (!watchdog_running_ns(rq, &running) || running >=3D timeout)
> +			return false;
> +	}

[Severity: Medium]
Can an unstarted request re-arm its watchdog indefinitely here, contradicti=
ng
the comment above?

There is no cap on total queued time or extension count when
!i915_request_started(rq).  Because execlists and GuC enforce strict priori=
ty
ordering without aging, an unprivileged user can submit a request on a
negative-priority context (via I915_CONTEXT_PARAM_PRIORITY) and keep it
starved with short default-priority batches, re-arming the watchdog forever
and violating the dma_fence finite-time signaling contract.  Requests queued
behind contexts with watchdog.timeout_us =3D=3D 0 or waiting on MI_SEMAPHOR=
E_WAIT
before the initial breadcrumb can also extend indefinitely.

> +	hrtimer_start_range_ns(&rq->watchdog.timer,
> +			       ns_to_ktime(timeout - running),
> +			       NSEC_PER_MSEC,
> +			       HRTIMER_MODE_REL);
> +	return true;
> +}

[Severity: High]
Can re-arming rq->watchdog.timer here race with i915_request_retire() and
leave a dangling timer across GT teardown?

While intel_gt_watchdog_work() runs, rq->watchdog.timer is inactive.  If
i915_request_retire() runs concurrently, __rq_cancel_watchdog() sees
hrtimer_try_to_cancel() return 0 and will never run again for rq.  When
i915_request_watchdog_extend() then re-arms the timer and returns true,
intel_gt_watchdog_work() skips i915_request_put(rq) and exits, leaving an
uncancellable timer that intel_gt_fini_requests() cannot drain:

CPU0 (kworker)                     CPU1
intel_gt_watchdog_work()
  !i915_request_completed(rq)
                                   i915_request_retire(rq)
                                     i915_request_mark_complete(rq)
                                     __rq_cancel_watchdog(rq)
                                       hrtimer_try_to_cancel() =3D=3D 0
  i915_request_watchdog_extend(rq)
    hrtimer_start_range_ns(...)
    return true
  continue /* skips put */
                                   intel_gt_driver_late_release_all()
                                     intel_gt_fini_requests(gt)
                                       flush_work(&gt->watchdog.work)
                                     intel_engines_free(gt)
<hardirq>
  __rq_watchdog_expired()
    rq->engine->gt  <-- use-after-free

Even without device unbind or module unload, this leaks the retired request
for up to timeout_us (20 seconds by default).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210195937.1486=
041-5-rodrigo.vivi@intel.com?part=3D3
