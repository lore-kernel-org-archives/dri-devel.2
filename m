Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3771606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccRX48Id
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29BE010E23E;
	Wed,  9 Dec 2026 17:02:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3862F10E23E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 17:02:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E54B840337;
 Wed,  9 Dec 2026 17:02:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADEE71F00936;
 Wed,  9 Dec 2026 17:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796835723;
 bh=WaXsDKILhbL/TvCW7tJNO30M6Aw2bI6rjG2QiBrCUHA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ccRX48IdOHNDPywHbotlvBqg8s7iqbulWAKPQsFLKAaaznondOtAuKAJiiqJ0Jx4d
 gTXymC76ieo/zdFKd26MZIh/Y8KAJzWX9YY+gxp+ejDc5XFEHPpThcZyvaGTJwM+RL
 1Zh4/au/nDH1qG+KHxwYTti9Y3CpHbg27E5A2bnYUydAVOS5vrS7TlfbrYI67eBbR+
 cJUgic6TEHhpG7otsImbgoFeO5viKka++K66rNUzI0/kSwB7AO6k+58PZhvZBzwVq0
 e1raVNYJSN4+ay4smq9Fd8Ui0uSW2U3aLZy4Ak4Tg4x9PL8g+SWphmHYfVG+baay/V
 X83vUSox54gwA==
Message-ID: <sashiko-outbox-259219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/17] drm/panthor: Tolerate access-window loss
 during HW waits
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-16-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-16-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:02:03 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/panthor: panthor_fw_mcu_halted() falsely enables fast reset
  on AW loss
- [High] drm/panthor: panthor_fw_start() returns 0 on AW loss with
  unbooted MCU
- [High] drm/panthor: ABA race in panthor_gpu_flush_caches() wedges
  pending_reqs
- [Medium] drm/panthor: unawakened waits stall on access loss in flush,
  reset, and FW
- [Medium] drm/panthor: unguarded PWR_STATUS allow checks fail on
  access-window loss
- [Medium] drm/panthor: panthor_gpu_flush_caches() masks flush failure
  on AW loss
- [Medium] drm/panthor: panthor_sched_report_fw_events() drops FW events
  on AW close
- [Low] drm/panthor: panthor_pwr_l2_power_off() skips early return on
  access loss
--

commit 64883448141353300510d9e3ab07e134fab53c8c
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Tolerate access-window loss during HW waits

This commit adds panthor_aw_has_gpu_access() and uses it to tolerate
access-window closure during firmware boot, MCU halt, cache flush, and
power-control waits. It also wakes firmware waiters from the access-window
IRQ handler and skips scheduler firmware event processing when GPU access
is unavailable.

[ ... ]

> diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panth=
or/panthor_fw.c
> index 1449d9a66302e..8643e7bbfc108 100644
> --- a/drivers/gpu/drm/panthor/panthor_fw.c
> +++ b/drivers/gpu/drm/panthor/panthor_fw.c
> @@ -1140,9 +1140,10 @@ static int panthor_fw_start(struct panthor_device =
*ptdev)
>  	gpu_write(fw->iomem, MCU_CONTROL, MCU_CONTROL_AUTO);
> =20
>  	if (!wait_event_timeout(ptdev->fw->req_waitqueue,
> -				ptdev->fw->booted,
> +				(ptdev->fw->booted ||
> +				 !panthor_aw_has_gpu_access(ptdev)),
>  				msecs_to_jiffies(1000))) {
> -		if (!ptdev->fw->booted &&
> +		if (!ptdev->fw->booted && panthor_aw_has_gpu_access(ptdev) &&
>  		    !(gpu_read(fw->irq.iomem, INT_STAT) & JOB_INT_GLOBAL_IF))
>  			timedout =3D true;
>  	}

[Severity: High]
Should panthor_fw_start() really return 0 when wait_event_timeout() exits
early on access loss while ptdev->fw->booted is still false?

Callers treat a 0 return as a booted MCU. panthor_fw_post_reset() then runs
panthor_fw_init_global_iface(), mutating glb_iface->input, ringing the glob=
al
doorbell on a closed window, and arming watchdog.ping_work against an
unbooted MCU. panthor_fw_init() similarly continues into
panthor_fw_init_ifaces() on unbooted shared memory.

In panthor_aw_resume(), this also lets panthor_device_resume_hw_components()
mark hw_component_state active and drop hw_component_lock before aw->state =
is
rechecked. If panthor_aw_post_yield_work() suspends hardware and a second
caller re-acquires GPU_GRANTED in that window, panthor_aw_resume() returns 0
while hardware is suspended and the MCU is unbooted. At this commit,
panthor_device_reset_work() can also race with post_yield_work and leave
fw->vm->as.active_cnt at 1 (causing a later panthor_vm_active() to skip
programming AS 0), though commit "drm/panthor: Prevent missed post-yield
cleanup due to reset" later mitigates that reset overlap.

> @@ -1180,6 +1181,9 @@ static bool panthor_fw_mcu_halted(struct panthor_de=
vice *ptdev)
>  	struct panthor_fw_global_iface *glb_iface =3D panthor_fw_get_glb_iface(=
ptdev);
>  	bool halted;
> =20
> +	if (!panthor_aw_has_gpu_access(ptdev))
> +		return true;
> +
>  	halted =3D gpu_read(ptdev->fw->iomem, MCU_STATUS) =3D=3D MCU_STATUS_HAL=
T;
> =20
>  	if (panthor_fw_has_glb_state(ptdev))

[Severity: High]
Does returning true here cause panthor_fw_pre_reset() to enable fast reset
when the MCU was never cleanly halted?

On every involuntary WINDOW_IRQ_WINDOW_CLOSED preemption,
panthor_aw_post_yield_work() calls panthor_device_suspend_hw_components() ->
panthor_fw_suspend() while aw->state is PANTHOR_AW_STATE_SUSPEND_PENDING.
Because panthor_fw_mcu_halted() returns true, panthor_fw_wait_mcu_halted()
succeeds and panthor_fw_pre_reset() sets ptdev->reset.fast =3D true even th=
ough
the MCU never executed the halt sequence.

On the next resume, panthor_fw_post_reset() skips panthor_reload_fw_section=
s()
and attempts a fast boot from dirty or unbooted firmware RAM. On the
post-yield re-acquisition path (panthor_aw_ensure_gpu_access() ->
panthor_aw_resume()), there is no slow-reset fallback, so a fast-boot failu=
re
fails resume with -ETIMEDOUT and breaks scheduling. In panthor_device_resum=
e(),
the stale ptdev->reset.fast =3D true also triggers a spurious "Fast reset
failed" message and immediate retry when panthor_aw_resume() returns -EAGAIN
after SUSPEND_PENDING cleanup.

Having panthor_fw_wait_mcu_halted() bail out early without warning while
returning false on access loss (or gating ptdev->reset.fast =3D true on GPU
access) would keep slow reset intact.

[ ... ]

> diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/pant=
hor/panthor_gpu.c
> index 2e1b00e86cdea..d5666264c1fe6 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> +++ b/drivers/gpu/drm/panthor/panthor_gpu.c

[ ... ]

> @@ -377,7 +378,8 @@ int panthor_gpu_flush_caches(struct panthor_device *p=
tdev,
>  				msecs_to_jiffies(100))) {
>  		scoped_guard(spinlock, &ptdev->gpu->reqs_lock) {
>  			if ((ptdev->gpu->pending_reqs & GPU_IRQ_CLEAN_CACHES_COMPLETED) !=3D =
0 &&
> -			    !(gpu_read(gpu->irq.iomem, INT_RAWSTAT) & GPU_IRQ_CLEAN_CACHES_CO=
MPLETED))
> +			    !(gpu_read(gpu->irq.iomem, INT_RAWSTAT) &
> +			      GPU_IRQ_CLEAN_CACHES_COMPLETED) && panthor_aw_has_gpu_access(pt=
dev))
>  				ret =3D -ETIMEDOUT;
>  			else
>  				ptdev->gpu->pending_reqs &=3D ~GPU_IRQ_CLEAN_CACHES_COMPLETED;

[Severity: High]
Can an ABA race on access-window closure and re-grant during this 100 ms wa=
it
permanently wedge ptdev->gpu->pending_reqs?

panthor_gpu_flush_caches() sets GPU_IRQ_CLEAN_CACHES_COMPLETED and sleeps
without waking on WINDOW_CLOSED, then only clears the pending bit in the el=
se
branch:

CPU0                              CPU1
panthor_device_reset_work()
  panthor_sched_suspend()
                                  <hardirq: WINDOW_CLOSED>
                                    aw->state =3D SUSPEND_PENDING
                                  panthor_aw_post_yield_work()
                                    panthor_device_suspend_hw_components()
  panthor_gpu_flush_caches()
    pending_reqs |=3D CLEAN_CACHES
    gpu_write(GPU_CMD, FLUSH)
    wait_event_timeout(100 ms)
                                    aw->state =3D READY
                                  panthor_aw_resume()
                                    aw->state =3D GPU_GRANTED
    <timeout expires>
    panthor_aw_has_gpu_access() =3D=3D true
    ret =3D -ETIMEDOUT              <-- pending_reqs bit left set

On Mali v15 where access windows are used, soft reset goes through
panthor_pwr_reset_soft() rather than panthor_gpu_soft_reset(), and
panthor_gpu_resume() never clears ptdev->gpu->pending_reqs. Once
GPU_IRQ_CLEAN_CACHES_COMPLETED is left set, every subsequent
panthor_gpu_flush_caches() call fails immediately with -EIO until unplug.

[Severity: Medium]
Does returning 0 from panthor_gpu_flush_caches() on access loss break
panthor_sched_suspend()?

If WINDOW_IRQ_WINDOW_CLOSED arrives after CSG_STATE_SUSPEND completes and
before the cache clean finishes, panthor_sched_suspend() relies on a non-ze=
ro
return from panthor_gpu_flush_caches() to set flush_caches_failed and mark
suspended groups PANTHOR_CS_GROUP_TERMINATED. Receiving 0 leaves those grou=
ps
in PANTHOR_CS_GROUP_SUSPENDED, so tick_ctx_apply() later issues
CSG_STATE_RESUME using cached suspend buffers in DRAM that were never
confirmed cleaned before partition reset.

[Severity: Medium]
Will checking panthor_aw_has_gpu_access() only after wait_event_timeout()
expires stall every forced access-window yield?

On every WINDOW_IRQ_WINDOW_CLOSED yield, panthor_aw_post_yield_work() calls
panthor_mmu_suspend() -> panthor_mmu_as_disable() -> panthor_gpu_flush_cach=
es()
for each bound AS slot while aw->state is already
PANTHOR_AW_STATE_SUSPEND_PENDING. Because panthor_gpu_flush_caches() does n=
ot
bail out early and panthor_aw_irq_raw_hander() does not wake
ptdev->gpu->reqs_acked, each bound slot sleeps the full 100 ms (up to 3.2 s
for 32 slots) while holding hw_component_lock, as.slots_lock, and
cache_flush_lock, blocking aw->wq from transitioning to PANTHOR_AW_STATE_RE=
ADY.

panthor_pwr_reset() similarly stalls for 500 ms on mid-reset access loss
because its wait_event_timeout() does not check !panthor_aw_has_gpu_access()
and pwr->reqs_acked is never woken. Likewise, panthor_fw_wait_acks() omits
!panthor_aw_has_gpu_access() from its wait condition, so waiters woken by
panthor_fw_notify_waitqueue() still sleep until timeout_ms expires.

> diff --git a/drivers/gpu/drm/panthor/panthor_pwr.c b/drivers/gpu/drm/pant=
hor/panthor_pwr.c
> index 1cfd4b658c81b..66a2c54b070dc 100644
> --- a/drivers/gpu/drm/panthor/panthor_pwr.c
> +++ b/drivers/gpu/drm/panthor/panthor_pwr.c

[ ... ]

> @@ -279,9 +281,14 @@ static int panthor_pwr_domain_transition(struct pant=
hor_device *ptdev, u32 cmd,
> =20
>  	panthor_pwr_write_command(ptdev, pwr_cmd, mask);
> =20
> -	ret =3D gpu_read64_poll_timeout(pwr->iomem, ready_reg, val, (mask & val=
) =3D=3D expected_val,
> +	ret =3D gpu_read64_poll_timeout(pwr->iomem, ready_reg, val,
> +				      ((mask & val) =3D=3D expected_val ||
> +				       !panthor_aw_has_gpu_access(ptdev)),
>  				      100, timeout_us);
>  	if (ret) {
> +		if (!panthor_aw_has_gpu_access(ptdev))
> +			return 0;
> +
>  		drm_err(&ptdev->base,
>  			"timeout waiting on %s power domain transition, cmd(0x%x), arg(0x%llx=
)",
>  			get_domain_name(domain), pwr_cmd, mask);

[Severity: Medium]
Are the PWR_STATUS allow-mask checks in delegate_domain(),
panthor_pwr_l2_power_on(), and panthor_pwr_reset_soft() still unguarded
against access loss?

When panthor_pwr_domain_power_on() returns 0 on access loss,
panthor_pwr_l2_power_on() immediately calls panthor_pwr_delegate_domains(),
where delegate_domain() reads PWR_STATUS as 0, logs "Delegating ... domain
not allowed", returns -EPERM, and runs the retract rollback path (which can
fail probe if hit during panthor_fw_init()).

panthor_pwr_l2_power_on() likewise logs a warning and returns -EPERM if GPU
access is already lost on entry. In addition, panthor_pwr_reset_soft() (the
sole caller of panthor_pwr_reset()) checks PWR_STATUS_ALLOW_SOFT_RESET with=
out
checking panthor_aw_has_gpu_access(), so on a slow-reset post-yield suspend=
 it
logs "RESET_SOFT not allowed" and returns -EOPNOTSUPP before reaching
panthor_pwr_reset().

[ ... ]

> @@ -542,7 +557,7 @@ void panthor_pwr_l2_power_off(struct panthor_device *=
ptdev)
>  	const bool has_neural =3D panthor_hw_has_neural(ptdev);
> =20
>  	/* Abort if L2 power off constraints are not satisfied */
> -	if (!(pwr_status & l2_allow_mask)) {
> +	if (!(pwr_status & l2_allow_mask) && panthor_aw_has_gpu_access(ptdev)) {
>  		drm_warn(&ptdev->base, "Power off L2 domain not allowed");
>  		return;
>  	}

[Severity: Low]
Does adding && panthor_aw_has_gpu_access(ptdev) here skip the early return =
on
access loss instead of only suppressing the warning?

On every post-yield suspend while aw->state is
PANTHOR_AW_STATE_SUSPEND_PENDING, execution falls through into
panthor_pwr_domain_force_off() and panthor_pwr_domain_power_off(), issuing
unnecessary 64-bit MMIO reads against a closed access window and relying on
read-as-zero behavior to bail out. Returning early on
!panthor_aw_has_gpu_access(ptdev) (or gating only drm_warn()) avoids those
closed-window accesses.

> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/pa=
nthor/panthor_sched.c
> index 56ba3cb225661..195929f04a546 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> @@ -1887,6 +1887,9 @@ void panthor_sched_report_fw_events(struct panthor_=
device *ptdev, u32 events)
> =20
>  	guard(spinlock)(&ptdev->scheduler->events_lock);
> =20
> +	if (!panthor_aw_has_gpu_access(ptdev))
> +		return;
> +
>  	if (events & JOB_INT_GLOBAL_IF) {
>  		sched_process_global_irq_locked(ptdev);
>  		events &=3D ~JOB_INT_GLOBAL_IF;

[Severity: Medium]
Can returning early here drop already-cleared firmware events whose state
lives in host DRAM?

Because panthor_job_irq_threaded_handler() runs in threaded IRQ context whi=
le
panthor_aw_irq_raw_hander() runs in hardirq context, an access-window close
(such as YIELD_IDLE right after a job finishes) can preempt the job IRQ
thread after INT_CLEAR is written:

panthor_job_irq_threaded_handler()
  read INT_RAWSTAT (non-zero)
  panthor_job_irq_handler()
    gpu_write(INT_CLEAR, status)
    <hardirq: panthor_aw_irq_raw_hander()>
      WINDOW_IRQ_WINDOW_CLOSED
      aw->state =3D SUSPEND_PENDING
    panthor_sched_report_fw_events()
      if (!panthor_aw_has_gpu_access(ptdev))
        return;  <-- drops host-DRAM events

Completed jobs' done_fences then remain unsignaled across other access
windows' timeslices (up to the 5 s JOB_TIMEOUT_MS fallback), and a dropped
CS_FAULT that hits the timeout kills the entire group with -ETIMEDOUT inste=
ad
of failing only the faulting job with -EINVAL. Guarding only the MMIO
doorbell write in panthor_fw_ring_csg_doorbells() avoids discarding
host-DRAM events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D15
