Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E19606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXl2cKJ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A919B11202D;
	Tue, 15 Dec 2026 15:02:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86520112015;
 Tue, 15 Dec 2026 15:02:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 542BE40538;
 Tue, 15 Dec 2026 15:02:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7741F01568;
 Tue, 15 Dec 2026 15:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797346938;
 bh=2wFDWJsb/lqVoyfbuH4GPUiCg6fvkmBLmk+Ib7ZG52Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LXl2cKJ122i7efJddpPdcNzsYaDWmklkSSxCAuHcz2ZS72VgjfQlNRp3+9KAHryDh
 XRMfeKliIJdHIk9RzSV8aa9hR59uVfwYzmld8lGhPAS6gUeQzKl7eUJNALSymUpsdx
 CI2/X4HbuuLuodn9/Zfw5ajPk66rX+GaH7XwHylVYq4/tnVuIfRIT6LdH1Igja6scr
 NLlTH7bQkBE/wc1AhIcgzJaS8C+GgV5VbxzhfUlZwoy3JTF4amxqEp/MLrCNY9hzdA
 QYjbwhe3CT9HJxmQ/mdIKxrFAx4mMf2iFY+UWbhwemhR9B1dTGBfiCJ0TFt5PHz6Km
 CXX09jRYu4nqQ==
Message-ID: <sashiko-outbox-270902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/gt: Report request watchdog cancellation as
 a context reset
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215144039.3486209-2-rodrigo.vivi@intel.com>
References: <20261215144039.3486209-2-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:02:17 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Critical] drm/i915/gt: use-after-free of rq->context in
  intel_gt_watchdog_work()
- [High] drm/i915/guc: watchdog context ban hangs subsequent requests
  without GuC fix
- [High] drm/i915/gt: watchdog blames preempted innocent requests and
  bans contexts
- [Medium] drm/i915/gt: banning after cancel lets queued banned requests
  execute
- [Medium] drm/i915/gt: watchdog bans child context instead of parallel
  parent context
- [Medium] drm/i915/gt: setting -EINTR before completion check drops
  reset accounting
- [Medium] drm/i915/gt: watchdog checks started before cancel, losing
  guilty ban
- [Medium] drm/i915/gt: TOCTOU in __i915_request_reset() double-accounts
  watchdog
- [Low] drm/i915/gt: __i915_request_reset() overloads -EINTR for
  watchdog accounting
--

commit 3d21ad15188467ba9492bc122a8fb4fae2654017
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/i915/gt: Report request watchdog cancellation as a context reset

This commit updates intel_gt_watchdog_work() to record watchdog-cancelled
requests as guilty or innocent context resets and ban the context per the
hang policy.  It also skips duplicate accounting in __i915_request_reset()
when rq->fence.error is already -EINTR.

> diff --git a/drivers/gpu/drm/i915/gt/intel_gt_requests.c b/drivers/gpu/dr=
m/i915/gt/intel_gt_requests.c
> index 93298820bee2c..760b88a7578ed 100644
> --- a/drivers/gpu/drm/i915/gt/intel_gt_requests.c
> +++ b/drivers/gpu/drm/i915/gt/intel_gt_requests.c

[ ... ]

> @@ -261,7 +263,19 @@ void intel_gt_watchdog_work(struct work_struct *work)
>  				  rcu_dereference(timeline),
>  				  f->seqno);
>  			rcu_read_unlock();
> -			i915_request_cancel(rq, -EINTR);
> +
> +			if (i915_request_set_error_once(rq, -EINTR) &&
> +			    !i915_request_completed(rq)) {

[Severity: Medium]
Can setting -EINTR before checking i915_request_completed(rq) drop reset
accounting on a concurrent reset, or stamp -EINTR onto a request that
completed normally?

CPU0 (intel_gt_watchdog_work)         CPU1 (GPU reset)
i915_request_set_error_once(rq,
                            -EINTR)
                                      __i915_request_reset(rq, true)
                                        cancelled =3D (error =3D=3D -EINTR)
                                        /* skips mark_guilty() & ban */
                                        __i915_request_skip(rq)
                                        /* rq completes on resume */
!i915_request_completed(rq) -> false
/* skips watchdog accounting & ban */

i915_request_set_error_once() only checks DMA_FENCE_FLAG_SIGNALED_BIT, not
the hardware seqno.  If a concurrent reset runs between the two checks, both
paths skip mark_guilty() and intel_context_ban().  Even without a reset, if
hardware finishes rq before DMA_FENCE_FLAG_SIGNALED_BIT is set,
rq->fence.error is left as -EINTR while watchdog accounting is skipped.

> +				bool banned =3D false;
> +
> +				if (!intel_context_is_banned(rq->context))
> +					banned =3D __i915_request_watchdog_reset(rq);
> +
> +				__i915_request_cancel(rq);

[Severity: Medium]
Can calling __i915_request_watchdog_reset(rq) before __i915_request_cancel(=
rq)
miss a guilty hang and context ban?

If rq has not written its initial breadcrumb yet when
__i915_request_watchdog_reset() runs, it records mark_innocent(rq) and
returns banned =3D false.  If hardware then starts executing rq and hangs
before __i915_request_cancel(rq) preempts or blocks it, the escalated
__i915_request_reset(rq, true) sees rq->fence.error =3D=3D -EINTR and skips
mark_guilty() and intel_context_ban(), leaving even a non-recoverable
context unbanned.

> +
> +				if (banned)
> +					intel_context_ban(rq->context, NULL);
> +			}

[Severity: Critical]
Can intel_context_ban(rq->context, NULL) use-after-free rq->context after
__i915_request_cancel(rq) returns?

CPU0 (intel_gt_watchdog_work)         CPU1 (retire / context close)
                                      context_close() -> CONTEXT_CLOSED_BIT
__i915_request_watchdog_reset(rq)
  mark_guilty() -> banned =3D true
__i915_request_cancel(rq)
  guc_context_cancel_request()
    intel_context_get(ce)
    ... skips rq, unblocks ...
                                      i915_request_retire(rq)
                                        intel_context_unpin(ce)
    intel_context_put(ce)
      __guc_context_destroy()
        kfree(ve)
intel_context_ban(rq->context, NULL)  <-- use-after-free

A request does not hold a direct kref on rq->context past
i915_request_retire(), and intel_gt_watchdog_work() holds only a request
reference.  When userspace closes a persistent GEM context, mark_guilty()
unconditionally returns true, so intel_context_ban() runs right after
__i915_request_cancel() sleeps and lets rq retire.

Once ce->ref reaches zero, GuC virtual engines are freed directly via
kfree(ve) in __guc_context_destroy() and other contexts can be freed via RCU
during the sleep, leaving rq->context dangling.  The earlier accesses in
intel_context_is_banned() and __i915_request_watchdog_reset() share the same
missing context reference if rq retires right after the completion check.

[Severity: High]
Does banning the context here cause subsequent watchdog-expired requests on
GuC platforms to hang permanently without the prerequisite GuC fix?

Once intel_context_ban() sets CONTEXT_BANNED, guc_context_revoke() sets
SCHED_STATE_BANNED (which is never cleared if the context was already
disabled) and intel_context_is_schedulable(ce) becomes false.  On a second
watchdog expiry for that context, guc_context_cancel_request() calls
guc_reset_state(), which returns early when !intel_context_is_schedulable(c=
e),
and guc_context_unblock() refuses to re-enable scheduling while
SCHED_STATE_BANNED is set.

Because neither path calls i915_request_mark_eio(), the request's dma_fence
never signals, blocking userspace waiters and GT retirement.  With Fixes:
e8dbb566b338 ("drm/i915: Fail too long user submissions by default") and
Cc: stable@vger.kernel.org, applying or backporting this patch without the
GuC fix in the tree regresses GuC platforms and breaks git bisect.

[Severity: Medium]
Does calling intel_context_ban(rq->context, NULL) after
__i915_request_cancel(rq) allow queued requests on the banned context to
keep executing?

While __i915_request_cancel(rq) runs, CONTEXT_BANNED is still clear, and if
cancellation escalates to a reset, __i915_request_reset() skips
intel_context_ban(rq->context, rq) because rq->fence.error is -EINTR.  On
legacy ringbuffer submission, reset_rewind() restarts the ring with later
queued requests unskipped, and the later intel_context_ban(rq->context, NUL=
L)
is a no-op because ring_context_revoke() returns early when rq is NULL.

On execlists, which has no .revoke callback, __i915_request_submit()
submits newer queued requests to hardware while CONTEXT_BANNED is unset.  On
GuC, guc_context_unblock() re-enables scheduling on the scrubbed context
before guc_context_revoke() runs.

[Severity: Medium]
Should intel_gt_watchdog_work() check and ban
request_to_scheduling_context(rq) instead of rq->context for parallel
submissions?

user_engines() configures watchdog timeouts on every parallel child context,
so child requests expire here as well.  On GuC, virtual_child_context_ops
has no .revoke callback, and eb_pin_engine() only checks
intel_context_is_banned() on the parent context, so banning a child neither
revokes GuC scheduling nor rejects new execbuf submissions.

Because parent and children have separate CONTEXT_BANNED flags while sharing
one gem_context, a single stalled parallel submission of width N can also
record up to N resets and prematurely ban a recoverable context.

> diff --git a/drivers/gpu/drm/i915/gt/intel_reset.c b/drivers/gpu/drm/i915=
/gt/intel_reset.c
> index 6053f3e8aa27c..facc5542fb773 100644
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

[Severity: Medium]
Can reading rq->fence.error before i915_request_set_error_once() still
account a watchdog-cancelled request twice?

CPU0 (__i915_request_reset)           CPU1 (intel_gt_watchdog_work)
cancelled =3D (error =3D=3D -EINTR) /* 0 */
                                      i915_request_set_error_once(rq,
                                                                  -EINTR)
                                      __i915_request_watchdog_reset(rq)
                                        mark_guilty(rq)
i915_request_set_error_once(rq, -EIO) /* returns false, ignored */
if (!cancelled)
  mark_guilty(rq)                     <-- accounted twice

intel_gt_watchdog_work() runs on unordered_wq without reset or scheduler
locking, and __i915_request_reset() ignores the return value of
i915_request_set_error_once().  Double guilty accounting fills both slots of
ctx->hang_timestamp[] at the same jiffies and can prematurely ban a
recoverable context.  On the innocent path, even if __i915_request_reset()
writes -EAGAIN first, fatal_error(-EAGAIN) is false, so
intel_gt_watchdog_work() still succeeds in setting -EINTR and accounts the
request a second time.

[Severity: Low]
Is checking rq->fence.error =3D=3D -EINTR too broad when a request inherits
-EINTR from a dependency fence?

When a dependent request in another context awaits a watchdog-cancelled
request or an external fence that signals with -EINTR, submit_notify()
propagates -EINTR into request->fence.error and skips __rq_arm_watchdog(),
so __i915_request_watchdog_reset() never runs on it.  __i915_request_submit=
()
still submits the request's prolog and breadcrumbs to hardware; if a full GT
reset hits after its initial breadcrumb runs, __guc_reset_context() scrubs
the context LRC state via guc_reset_state(..., true) while
__i915_request_reset() skips mark_guilty() and banning.  A dedicated bit in
rq->fence.flags set only by intel_gt_watchdog_work() would avoid conflating
propagated -EINTR errors with watchdog-accounted requests.

> @@ -146,6 +150,20 @@ void __i915_request_reset(struct i915_request *rq, b=
ool guilty)
>  		intel_context_ban(rq->context, rq);
>  }
> =20
> +bool __i915_request_watchdog_reset(struct i915_request *rq)
> +{
> +	bool banned =3D false;
> +
> +	rcu_read_lock(); /* protect the GEM context */
> +	if (i915_request_started(rq))
> +		banned =3D mark_guilty(rq);
> +	else
> +		mark_innocent(rq);
> +	rcu_read_unlock();
> +
> +	return banned;
> +}

[Severity: High]
Can classifying a request as guilty based solely on i915_request_started(rq)
falsely blame and ban an innocent preempted context?

The watchdog uses a wall-clock hrtimer that keeps running while a request is
preempted off the GPU, and i915_request_started(rq) remains true after
preemption.  An unprivileged co-tenant submitting batches below the
preemption timeout (for example, compute batches under the 7.5 s default
compute preemption timeout) can starve a started victim request past the
20 s watchdog without triggering resets on itself.

When the victim's watchdog fires, mark_guilty() immediately bans
non-recoverable contexts such as Vulkan/Mesa ANV and adds to
file_priv->ban_score until i915_gem_context_create_ioctl() permanently
returns -EIO for the victim's DRM client.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215144039.3486=
209-2-rodrigo.vivi@intel.com?part=3D1
