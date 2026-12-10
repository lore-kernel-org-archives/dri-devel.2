Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889CE606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4vfzjaM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB43B10E07E;
	Thu, 10 Dec 2026 20:21:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E328310E021;
 Thu, 10 Dec 2026 20:18:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 336E762F2A;
 Thu, 10 Dec 2026 20:18:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E011F00A04;
 Thu, 10 Dec 2026 20:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796933921;
 bh=Y3txRL62CXzkAvqeGqxHb1rPxjDIvD3dqwxzkigvQP0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=U4vfzjaMExXxM8sxRwejG+RRbd1JJ7sRb6cpIComvEq84XLHme9HjQm2UybKvxZ+C
 WBJInvQpxZ9BBMsygH9Y3ke0x1x6+KnuKv1l18kbAHcI6znBcn8XhdaqAB0QTjaQ2J
 UcJOHEhpTRqtobMiXlt8NwG4uMjFW4DAMYJCGKh7hE6Kq9RHjmaRLaW7Hrg96i/db2
 +3nxmDHDYH61fBr5Q3Gvih0DQ58/56QlicDn4wGOy8/gFRSENMGsU05BaOSNvP7M/5
 ZK5WUXX7cO2FV5yT1hkMYMlla0kaURl+Sv4YIPSb34KM4E0cLFeZc8fUpCkEkMfhpM
 9b6bMsbKEFOhQ==
Message-ID: <sashiko-outbox-261987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/i915/gt: Report request watchdog cancellation
 as a context reset
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210195937.1486041-6-rodrigo.vivi@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <20261210195937.1486041-6-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:18:41 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] drm/i915: unreferenced rq->context dereference in
  intel_gt_watchdog_work()
- [Critical] drm/i915: missing rcu_read_lock() around mark_guilty() in
  watchdog reset
- [High] drm/i915: banning after i915_request_cancel() breaks revocation
  and GuC state
- [Medium] drm/i915: completion race in intel_gt_watchdog_work() bans
  healthy context
- [Medium] drm/i915: watchdog and __i915_request_reset() race causes
  double accounting
- [Medium] drm/i915: watchdog -EINTR hides later hang in
  __i915_request_reset()
- [Medium] drm/i915: intel_gt_watchdog_work() checks and bans child
  instead of parent ctx
- [Medium] drm/i915: intel_gt_watchdog_work() skips accounting on
  -EAGAIN requests
--

commit 2a63c803348afdf4038c2a457e1588588bc3c0b1
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/i915/gt: Report request watchdog cancellation as a context reset

This commit accounts request watchdog cancellations in the same way as
GPU hangs, marking started requests guilty and unstarted requests
innocent and banning the context according to the hang policy.  It also
skips duplicate accounting in __i915_request_reset() when the request
already has -EINTR set.

> diff --git a/drivers/gpu/drm/i915/gt/intel_gt_requests.c b/drivers/gpu/dr=
m/i915/gt/intel_gt_requests.c
> index 93298820bee2c..1714b90c10375 100644
> --- a/drivers/gpu/drm/i915/gt/intel_gt_requests.c
> +++ b/drivers/gpu/drm/i915/gt/intel_gt_requests.c

[ ... ]

> @@ -261,7 +264,16 @@ void intel_gt_watchdog_work(struct work_struct *work)
>  				  rcu_dereference(timeline),
>  				  f->seqno);
>  			rcu_read_unlock();
> +
> +			banned =3D false;
> +			if (!READ_ONCE(rq->fence.error) &&
> +			    !intel_context_is_banned(rq->context))
> +				banned =3D __i915_request_watchdog_reset(rq);

[Severity: Medium]
Can this ban a healthy context if rq completes right as the watchdog
fires?

If the GPU completes and signals rq between !i915_request_completed(rq)
and i915_request_cancel(), rq->fence.error is still 0.
i915_request_started(rq) returns true for a signaled request, so
__i915_request_watchdog_reset() calls mark_guilty() and sets banned to
true on non-recoverable contexts.

i915_request_cancel() then sees i915_request_signaled(rq) in
i915_request_set_error_once() and becomes a no-op, yet
intel_context_ban() still runs and permanently bans the context even
though the request succeeded.  Accounting and banning should wait until
i915_request_set_error_once(rq, -EINTR) atomically claims an unsignaled
request.

[Severity: Medium]
What happens if rq was previously marked -EAGAIN during an unrelated
innocent reset?

__i915_request_reset(rq, false) sets rq->fence.error to -EAGAIN and
replays the request with its watchdog timer still armed.  When the
replayed request later hits the watchdog, !READ_ONCE(rq->fence.error) is
false so __i915_request_watchdog_reset() is skipped.

i915_request_cancel(rq, -EINTR) then overwrites non-fatal -EAGAIN with
-EINTR via i915_request_set_error_once().  If cancellation escalates to
a reset, __i915_request_reset() sees -EINTR and also skips mark_guilty()
and intel_context_ban(), regressing guilty accounting and banning.

[Severity: Medium]
Should intel_context_is_banned() and intel_context_ban() operate on
intel_context_to_parent(rq->context) for GuC parallel contexts?

user_engines() configures watchdog.timeout_us on every child context as
well as the parent, so child requests enter intel_gt_watchdog_work().
Child contexts have no .revoke callback, and execbuf and GuC submission
check CONTEXT_BANNED on the parent, so banning a child neither revokes
the GuC context nor rejects subsequent parallel submissions.

In addition, because each parent and child has its own CONTEXT_BANNED
bit, all expiring requests of one parallel submission pass
!intel_context_is_banned(rq->context) and account the same timeout
multiple times.

> +
>  			i915_request_cancel(rq, -EINTR);
> +
> +			if (banned)
> +				intel_context_ban(rq->context, NULL);
>  		}
>  		i915_request_put(rq);
>  	}

[Severity: Critical]
Can rq->context be freed before intel_context_ban(rq->context, NULL)
runs?

__rq_arm_watchdog() only takes a reference on rq, not on rq->context,
and rq only keeps ce->active pinned until i915_request_retire().  If
userspace closes the GEM context while rq is in flight,
i915_request_cancel() can sleep (for example in
guc_context_cancel_request() -> i915_sw_fence_wait()) while rq retires
and ce is freed:

CPU0 (watchdog.work)                  CPU1 (retire / context_close)
intel_gt_watchdog_work()
  !i915_request_completed(rq)
  __i915_request_watchdog_reset(rq)
  i915_request_cancel(rq, -EINTR)
    i915_sw_fence_wait(fence)
                                      i915_request_retire(rq)
                                        intel_context_unpin(ce)
                                      __guc_context_destroy(ce)
                                        kfree(ve)
  intel_context_ban(rq->context, ...) <-- use-after-free

The same retirement window also allows rq->context to be freed before
intel_context_is_banned() and __i915_request_watchdog_reset().
intel_context_ban() then writes to freed ce->flags and invokes
ce->ops->revoke().

[Severity: High]
Does calling intel_context_ban(rq->context, NULL) after
i915_request_cancel() break revocation across the submission backends?

Because __i915_request_reset() now skips banning when rq->fence.error is
-EINTR, CONTEXT_BANNED is still clear while cancellation and reset run:

- On ring submission, ring_context_revoke() returns early when rq is
  NULL, leaving subsequent queued requests active after reset instead of
  skipping them.
- On execlists, subsequent queued requests are still schedulable during
  cancellation and reset rewind, so they can be submitted before
  CONTEXT_BANNED is set.
- On GuC, guc_context_cancel_request() waits on the full unbanned
  preemption timeout, scrubs LRC state, and re-enables scheduling in
  guc_context_unblock() (letting queued requests run on scrubbed state)
  right before guc_context_revoke() flushes submissions and disables
  scheduling again.

> diff --git a/drivers/gpu/drm/i915/gt/intel_reset.c b/drivers/gpu/drm/i915=
/gt/intel_reset.c
> index 6053f3e8aa27c..1f01750d71f2c 100644
> --- a/drivers/gpu/drm/i915/gt/intel_reset.c
> +++ b/drivers/gpu/drm/i915/gt/intel_reset.c
> @@ -125,6 +125,8 @@ static void mark_innocent(struct i915_request *rq)
> =20
>  void __i915_request_reset(struct i915_request *rq, bool guilty)
>  {
> +	/* Already accounted by the request watchdog */
> +	bool cancelled =3D READ_ONCE(rq->fence.error) =3D=3D -EINTR;
>  	bool banned =3D false;
> =20
>  	RQ_TRACE(rq, "guilty? %s\n", str_yes_no(guilty));
> @@ -135,10 +137,12 @@ void __i915_request_reset(struct i915_request *rq, =
bool guilty)
>  		i915_request_set_error_once(rq, -EIO);
>  		if (!i915_request_signaled(rq))
>  			__i915_request_skip(rq);
> -		banned =3D mark_guilty(rq);
> +		if (!cancelled)
> +			banned =3D mark_guilty(rq);
>  	} else {
>  		i915_request_set_error_once(rq, -EAGAIN);
> -		mark_innocent(rq);
> +		if (!cancelled)
> +			mark_innocent(rq);
>  	}
>  	rcu_read_unlock();
> =20
> @@ -146,6 +150,16 @@ void __i915_request_reset(struct i915_request *rq, b=
ool guilty)
>  		intel_context_ban(rq->context, rq);
>  }

[Severity: Medium]
Can intel_gt_watchdog_work() and __i915_request_reset() race and account
the same request twice?

intel_gt_watchdog_work() runs on unordered_wq with no reset or scheduler
locks held and calls mark_guilty() before setting -EINTR, while
__i915_request_reset() reads rq->fence.error before
i915_request_set_error_once() and ignores its return value:

CPU0 (watchdog.work)                  CPU1 (engine/GT/GuC reset)
intel_gt_watchdog_work()
  READ_ONCE(rq->fence.error) =3D=3D 0
  __i915_request_watchdog_reset(rq)
    mark_guilty(rq)
                                      __i915_request_reset(rq, true)
                                        cancelled =3D (error =3D=3D -EINTR)
                                        i915_request_set_error_once(-EIO)
                                        mark_guilty(rq)  <-- double count
  i915_request_cancel(rq, -EINTR)

This double-counts ctx->guilty_count and file_priv->ban_score, races on
the unlocked ctx->hang_timestamp[] shift loop in mark_guilty(), and can
prematurely trip CONTEXT_FAST_HANG_JIFFIES on recoverable contexts.

> +
> +bool __i915_request_watchdog_reset(struct i915_request *rq)
> +{
> +	if (!i915_request_started(rq)) {
> +		mark_innocent(rq);
> +		return false;
> +	}
> +
> +	return mark_guilty(rq);
> +}

[Severity: Critical]
Is rcu_read_lock() missing around mark_guilty() here?

Previously __i915_request_reset() was the only caller of mark_guilty()
and held an outer rcu_read_lock() across it.  Inside mark_guilty(), the
internal rcu_read_lock() is released after taking ctx->ref and before
calling client_mark_guilty(), which dereferences ctx->file_priv.

ctx->file_priv has no reference count and is freed via kfree_rcu() in
i915_driver_postclose(), so calling __i915_request_watchdog_reset()
without rcu_read_lock() allows a write use-after-free when userspace
closes the DRM fd:

CPU0 (watchdog.work)                  CPU1 (close fd)
__i915_request_watchdog_reset(rq)
  mark_guilty(rq)
    rcu_read_lock()
    kref_get_unless_zero(&ctx->ref)
    rcu_read_unlock()
    client_mark_guilty(ctx, banned)
      file_priv =3D ctx->file_priv
                                      i915_driver_postclose()
                                        context_close(ctx)
                                        kfree_rcu(file_priv, rcu)
                                      ... RCU grace period frees file_priv
      xchg(&file_priv->hang_timestamp, ...)
                                      <-- use-after-free

Holding rcu_read_lock() across client_mark_guilty() (or
__i915_request_watchdog_reset()) and reading ctx->file_priv with
READ_ONCE() would keep file_priv alive.

[Severity: Medium]
What if a request has not started when __i915_request_watchdog_reset()
runs, but starts executing and hangs before cancellation stops it?

__i915_request_watchdog_reset() samples i915_request_started(rq) before
i915_request_cancel(rq, -EINTR) halts hardware execution.  If rq is
still queued, it is marked innocent and banned stays false, then
i915_request_cancel() stamps rq->fence.error with -EINTR.

If rq then starts on hardware and hangs non-preemptably, cancellation
escalates to a reset and calls __i915_request_reset(rq, true).  Because
rq->fence.error is -EINTR, __i915_request_reset() skips mark_guilty()
and intel_context_ban(), dropping guilty accounting and banning for an
actual GPU hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210195937.1486=
041-5-rodrigo.vivi@intel.com?part=3D1
