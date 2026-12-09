Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E70606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGZxUpBL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92BF311248F;
	Wed,  9 Dec 2026 16:57:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEDED11248F
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:57:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C06F760DD0;
 Wed,  9 Dec 2026 16:57:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FDE81F00936;
 Wed,  9 Dec 2026 16:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796835428;
 bh=rlOPMl7aywwOMQ3Gsqk5wko23Oe46iImkXckK/YPnjs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mGZxUpBLmNmZuzhp7x9FOfYgvXxobZlSzG/ChkQiA1PrmyhspsHV0RQoYTccNKtXj
 cjSRaq5QVXcWJvAJHRt+G/eOwrcsqPRtlncLSD1DJApH3YD7GeElNvW+4nFuMuQPKV
 dYaXLhxt25CCmi0bRSncV6kwUMPKfmAtKQxRJ/KnPLomPjAZHLhJz8JV4iyGl9oLZ0
 +bQrWqzUhzPWutVBykJFTOoQZBfrNYwyD2dg7Mo6lju0mEnh5WonE1Dkt9L5pqg9pH
 ombOoK+CGvwR8OhJQE/wtrBV99MNEFeoH/3I9ReMnSfjf/QE9+MClxfc6LgCazRsim
 b2rAHwkSn+dOA==
Message-ID: <sashiko-outbox-259207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/17] drm/panthor: Prevent missed post-yield cleanup
 due to reset
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-17-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-17-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:57:07 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/panthor: reset abort clears reset.pending and loses slow
  reset
- [High] drm/panthor: panthor_device_reset_work() races with
  panthor_aw_resume()
- [High] drm/panthor: panthor_sched_pre_reset() runs before
  panthor_aw_pre_reset()
- [Medium] drm/panthor: TOCTOU on window reopen during reset leaves MCU
  unbooted
- [Medium] drm/panthor: panthor_aw_post_reset() sets GPU_GRANTED before
  window check
- [Medium] drm/panthor: delayed INT_CLEAR in panthor_aw_irq_raw_hander()
  drops close IRQ
- [Medium] drm/panthor: panthor_gpu_suspend() soft reset lacks AW reset
  state
- [Medium] drm/panthor: panthor_pwr_reset_soft() and l2_power_on() miss
  AW check
- [Medium] drm/panthor: panthor_fw_mcu_halted() sets fast reset on GPU
  access loss
- [Low] drm/panthor: panthor_aw_handle_window_closed() misses
  SUSPEND_PENDING state
--

commit 0cc2ebafb2439f988852aabccf77839d6555fc6a
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Prevent missed post-yield cleanup due to reset

This commit adds a PANTHOR_AW_STATE_RESET_ACTIVE access-window state to
ignore reset-induced window open/close events and schedule post-yield
cleanup if the window is closed after reset. It also aborts reset
preparation when the access window is not granted, suppresses firmware
restart errors after access loss, and clears pending reset flags on
power resume.

> diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panth=
or/panthor_aw.c
> index 204ac4d4ffd15..7227be300647f 100644
> --- a/drivers/gpu/drm/panthor/panthor_aw.c
> +++ b/drivers/gpu/drm/panthor/panthor_aw.c
> @@ -280,6 +280,9 @@ static void panthor_aw_handle_window_closed(struct pa=
nthor_aw *aw)
>  		return;
> =20
>  	switch (atomic_read(&aw->state)) {
> +	case PANTHOR_AW_STATE_RESET_ACTIVE:
> +		/* Ignore this WINDOW_CLOSED as part of reset operation. */
> +		return;
>  	case PANTHOR_AW_STATE_GPU_GRANTED:
>  		panthor_aw_schedule_post_yield_work(aw);
>  		break;

[Severity: Low]
Should this switch also handle PANTHOR_AW_STATE_SUSPEND_PENDING?

Now that panthor_aw_post_reset() can transition aw->state to
PANTHOR_AW_STATE_SUSPEND_PENDING while a WINDOW_CLOSED interrupt is already
in flight, panthor_aw_handle_window_closed() can observe SUSPEND_PENDING and
fall into the default case, logging a spurious "Unexpected WINDOW_CLOSED
received" warning.

[ ... ]

> @@ -654,5 +661,46 @@ bool panthor_aw_has_gpu_access(struct panthor_device=
 *ptdev)
>  	if (!ptdev->aw)
>  		return true;
> =20
> -	return (atomic_read(&ptdev->aw->state) =3D=3D PANTHOR_AW_STATE_GPU_GRAN=
TED);
> +	switch (atomic_read(&ptdev->aw->state)) {
> +	case PANTHOR_AW_STATE_GPU_GRANTED:
> +		return true;
> +	case PANTHOR_AW_STATE_RESET_ACTIVE:
> +		return panthor_aw_is_open(ptdev->aw);
> +	default:
> +		break;
> +	}
> +
> +	return false;
> +}
> +
> +int panthor_aw_pre_reset(struct panthor_device *ptdev)
> +{
> +	struct panthor_aw *aw =3D ptdev->aw;
> +
> +	if (!aw)
> +		return 0;
> +
> +	guard(spinlock_irqsave)(&aw->lock);
> +
> +	if (!panthor_aw_state_try_set(ptdev->aw, PANTHOR_AW_STATE_GPU_GRANTED,
> +				      PANTHOR_AW_STATE_RESET_ACTIVE))
> +		return -EAGAIN;
> +
> +	return 0;
> +}

[Severity: High]
Can panthor_aw_pre_reset() race with panthor_aw_resume() and run a GPU reset
concurrently with panthor_device_resume_hw_components()?

panthor_aw_request() sets aw->state to PANTHOR_AW_STATE_GPU_GRANTED on
WINDOW_OPENED, before panthor_aw_resume() calls
panthor_device_resume_hw_components(). Because panthor_aw_pre_reset() does
not synchronize with ptdev->pm.hw_component_lock or check
ptdev->pm.hw_component_state, an ioctl path such as
panthor_query_timestamp_info() can resume hardware components while reset is
running:

CPU0                              CPU1
panthor_aw_resume()
  panthor_aw_request()
    state =3D GPU_GRANTED
  panthor_device_resume_hw_components()
                                  panthor_device_reset_work()
                                    panthor_aw_pre_reset()
                                      state =3D RESET_ACTIVE
                                    panthor_hw_soft_reset()
    panthor_pwr_resume()            <-- clears PWR_IRQ_RESET_COMPLETED
    ... fails, suspends HW ...
  __panthor_aw_suspend()            <-- RESET_ACTIVE unhandled, 5s timeout

Besides racing PWR, MMU, and FW register programming, if
panthor_device_resume_hw_components() fails due to the concurrent reset, its
error path suspends hardware underneath the reset worker (which can fail
panthor_fw_post_reset() and permanently unplug the device) and
__panthor_aw_suspend() stalls for 5 seconds waiting for READY while
panthor_aw_post_reset() restores GPU_GRANTED with hardware suspended.

> +void panthor_aw_post_reset(struct panthor_device *ptdev)
> +{
> +	struct panthor_aw *aw =3D ptdev->aw;
> +
> +	if (!aw)
> +		return;
> +
> +	guard(spinlock_irqsave)(&aw->lock);
> +
> +	panthor_aw_state_try_set(aw, PANTHOR_AW_STATE_RESET_ACTIVE,
> +				 PANTHOR_AW_STATE_GPU_GRANTED);
> +
> +	if (!panthor_aw_is_open(aw))
> +		panthor_aw_schedule_post_yield_work(aw);
>  }

[Severity: Medium]
Can panthor_aw_post_reset() expose a transient PANTHOR_AW_STATE_GPU_GRANTED
state when the hardware window is already closed?

panthor_aw_state_try_set() publishes GPU_GRANTED and wakes aw->waitqueue
before the MMIO read in panthor_aw_is_open(aw) transitions the state to
PANTHOR_AW_STATE_SUSPEND_PENDING. Lockless readers such as
panthor_aw_has_gpu_access() and panthor_aw_resume() can observe GPU_GRANTED
during that window and proceed as if GPU access were active just before
post_yield_work suspends hardware components.

Checking panthor_aw_is_open(aw) first under aw->lock and transitioning
directly from RESET_ACTIVE to SUSPEND_PENDING when closed avoids the
transient state and spurious wakeup.

[Severity: Medium]
Can delayed INT_CLEAR in panthor_aw_irq_raw_hander() drop a WINDOW_CLOSED
interrupt that arrives right after panthor_aw_post_reset()?

panthor_aw_irq_raw_hander() clears INT_CLEAR at the very end, after
panthor_aw_handle_window_closed() has already released aw->lock:

CPU0 (aw irq)                     CPU1
status =3D INT_STAT (CLOSED)
panthor_aw_handle_window_closed()
  sees RESET_ACTIVE, returns
                                  panthor_aw_post_reset()
                                    state =3D GPU_GRANTED
                                    panthor_aw_is_open() =3D=3D true
                                  <window closes, latches new CLOSED>
gpu_write(..., INT_CLEAR, status) <-- clears newly latched WINDOW_CLOSED

Because no further interrupt fires, aw->state stays stuck in GPU_GRANTED on
a closed window and post-yield cleanup is missed. Clearing INT_CLEAR before
processing window events would prevent wiping a newly latched interrupt.

[Severity: Medium]
When panthor_aw_post_reset() schedules post_yield_work, can
panthor_fw_mcu_halted() cause the next resume to skip reloading firmware?

panthor_aw_post_yield_work() calls panthor_device_suspend_hw_components() ->
panthor_fw_suspend() -> panthor_fw_pre_reset(ptdev, false). Because
panthor_fw_mcu_halted() returns true whenever !panthor_aw_has_gpu_access(),
panthor_fw_wait_mcu_halted() succeeds immediately and sets
ptdev->reset.fast =3D true even though the hung MCU was never cleanly halte=
d.

On the next resume via panthor_aw_ensure_gpu_access() -> panthor_aw_resume()
-> panthor_fw_post_reset(), which lacks the fast-to-slow fallback of
panthor_device_resume(), panthor_reload_fw_sections() is skipped on
corrupted or unhalted firmware RAM.

> diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/p=
anthor/panthor_device.c
> index f8549a1baef80..9257ef02acfd7 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.c
> +++ b/drivers/gpu/drm/panthor/panthor_device.c
> @@ -140,14 +140,27 @@ static void panthor_device_reset_work(struct work_s=
truct *work)
>  		return;
> =20
>  	panthor_sched_pre_reset(ptdev);
> +	if (panthor_aw_pre_reset(ptdev) =3D=3D -EAGAIN) {
> +		atomic_set(&ptdev->reset.pending, 0);
> +		panthor_sched_post_reset(ptdev, false);
> +		goto out_dev_exit;
> +	}

[Severity: High]
Can running panthor_sched_pre_reset() before panthor_aw_pre_reset()
terminate innocent groups and underflow vm->as.active_cnt when the access
window is already closed?

panthor_aw_post_yield_work() suspends FW and MMU (resetting
vm->as.active_cnt to 0 via panthor_vm_release_as_locked()) without calling
panthor_sched_suspend(), leaving groups bound in sched->csg_slots[]. When
panthor_sched_pre_reset() runs panthor_sched_suspend() over a closed window,
every bound CSG slot times out waiting for acks and escalates to termination
before panthor_aw_pre_reset() returns -EAGAIN, and group_unbind_locked() ->
panthor_vm_idle() decrements the zeroed vm->as.active_cnt, triggering a
refcount underflow.

Note that moving panthor_aw_pre_reset() ahead of panthor_sched_pre_reset()
as-is would stall cancel_delayed_work_sync(&sched->tick_work) while
RESET_ACTIVE is set, so quiescing scheduler work needs to be separated from
panthor_sched_suspend().

[Severity: High]
Does clearing ptdev->reset.pending here (and after panthor_aw_post_reset()
when GPU access is lost mid-reset) lose the slow-reset requirement after a
hang?

Unlike the runtime PM suspend bailout earlier in panthor_device_reset_work()
that leaves ptdev->reset.pending set so panthor_device_resume() forces
ptdev->reset.fast =3D false, clearing reset.pending to 0 allows
panthor_aw_post_yield_work() to overwrite ptdev->reset.fast =3D true and
prevents panthor_device_resume() from forcing a slow reset. Subsequent
resumes then skip panthor_reload_fw_sections() and can repeatedly fail to
boot the MCU.

>  	panthor_fw_pre_reset(ptdev, true);
>  	panthor_mmu_pre_reset(ptdev);
> +
>  	panthor_hw_soft_reset(ptdev);

[Severity: Medium]
Should panthor_gpu_suspend() also transition the access window to
PANTHOR_AW_STATE_RESET_ACTIVE around panthor_hw_soft_reset()?

panthor_gpu_suspend() is the other caller of panthor_hw_soft_reset() when
!ptdev->reset.fast, and both panthor_aw_suspend() and the error path of
panthor_device_resume_hw_components() invoke it while aw->state is
GPU_GRANTED and aw->irq is active. A reset-induced WINDOW_CLOSED event then
moves aw->state to SUSPEND_PENDING so __panthor_aw_suspend() returns 0
without sending VM_ARB_GPU_STOPPED, leaving the arbiter tracking this AW as
still granted and rejecting future VM_ARB_GPU_REQUEST calls with -EEXIST.

> +
>  	panthor_hw_l2_power_on(ptdev);
>  	panthor_mmu_post_reset(ptdev);
>  	ret =3D panthor_fw_post_reset(ptdev);
> +	if (ret && !panthor_aw_has_gpu_access(ptdev))
> +		ret =3D 0;
> +
> +	panthor_aw_post_reset(ptdev);
>  	atomic_set(&ptdev->reset.pending, 0);
>  	panthor_sched_post_reset(ptdev, ret !=3D 0);

[Severity: Medium]
Can a transient window close-and-reopen during reset leave L2 off or the
MCU unbooted?

If WINDOW_STATUS_WINDOW_OPEN is 0 during panthor_hw_l2_power_on() or
panthor_fw_post_reset(), L2 power-on failure is ignored and
panthor_fw_post_reset() either fails (suppressed to 0 here) or returns 0
early with ptdev->fw->booted =3D=3D false. Because panthor_aw_post_reset() =
does
a separate live panthor_aw_is_open(aw) read and WINDOW_OPENED was ignored in
RESET_ACTIVE, a window reopen before panthor_aw_post_reset() skips
post_yield_work and resumes scheduling on an uninitialized GPU.

> diff --git a/drivers/gpu/drm/panthor/panthor_pwr.c b/drivers/gpu/drm/pant=
hor/panthor_pwr.c
> index 66a2c54b070dc..eef400c4bc6fb 100644
> --- a/drivers/gpu/drm/panthor/panthor_pwr.c
> +++ b/drivers/gpu/drm/panthor/panthor_pwr.c
> @@ -113,6 +113,9 @@ static int panthor_pwr_reset(struct panthor_device *p=
tdev, u32 reset_cmd)
>  		if (reset_pending(ptdev)) {
>  			drm_WARN(&ptdev->base, 1, "Reset already pending");
>  		} else {
> +			if (!panthor_aw_has_gpu_access(ptdev))
> +				return 0;
> +
>  			ptdev->pwr->pending_reqs |=3D PWR_IRQ_RESET_COMPLETED;
>  			gpu_write(pwr->irq.iomem, INT_CLEAR, PWR_IRQ_RESET_COMPLETED);
>  			panthor_pwr_write_command(ptdev, reset_cmd, 0);

[Severity: Medium]
Can panthor_pwr_reset_soft() and panthor_pwr_l2_power_on() fail with
spurious errors before reaching this check when the access window is already
closed?

panthor_pwr_reset()'s sole caller, panthor_pwr_reset_soft(), reads
PWR_STATUS first and returns -EOPNOTSUPP with a "RESET_SOFT not allowed"
error when the closed window reads back 0. Likewise,
panthor_pwr_l2_power_on() lacks the panthor_aw_has_gpu_access() check that
panthor_pwr_l2_power_off() has, so it logs a spurious warning and returns
-EPERM on a closed window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D16
