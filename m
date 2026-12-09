Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5394D606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GayR455n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF6CB10EC07;
	Wed,  9 Dec 2026 16:49:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E06110EC07
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:48:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02A0A412A3;
 Wed,  9 Dec 2026 16:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85211F0092B;
 Wed,  9 Dec 2026 16:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834934;
 bh=adyVRsX1GaZfH2YykS5gVjgX40jm8afrzCQkgGOlhjE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GayR455nChFCKFPYA+74HTnVOrQ2eQlU6yKGLy6w0WB2rnbR4gNVOOKDaFhmCbxu7
 2887wvJxsfUDpSLjYVDijX1YAGyb5XkvQDj5XCGC6r/YTJHUObsBnEcsF9jyEeRhhl
 FmeTF9d0wNRlbUzrUbyv7c7/GFWXe/jE1m8PZHrN4p15DJ1zIl+jAoS0AEpbWfvZK1
 86RU9+imGT1+x9lkvOo2VeB540SrqzxQWDXnnHbb2N9fS/gsSjSFy6Dbr5Z8emj5RM
 9hacsEZn+1TzykWMoM5guGfTpm5DPxZrd4Sh4JDl4uEnUgPlfB1Hy2GTkvyiYRTBMt
 ZLbYpwCXJTIig==
Message-ID: <sashiko-outbox-259184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/17] drm/panthor: Synchronize HW component PM
 transitions
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-13-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-13-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:48:54 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/panthor: HW component PM helpers race with system suspend
  and unplug
- [High] drm/panthor: panthor_device_reset_work() bypasses HW component
  PM sync
- [High] drm/panthor: panthor_sched_suspend() races with HW component
  suspend
- [Medium] drm/panthor: missing reset fallback in
  panthor_device_resume_hw_components()
--

commit d534462b3b9d0075738352b4c0e8f71b5bf77a1d
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Synchronize HW component PM transitions

This commit splits hardware component suspend and resume into exported
helpers protected by ptdev->pm.hw_component_lock and tracked with
ptdev->pm.hw_component_state.

> diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/p=
anthor/panthor_device.c
> index 98c0dd3ce7bcb..2ccd8ad6318d1 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.c
> +++ b/drivers/gpu/drm/panthor/panthor_device.c

[ ... ]

> @@ -484,21 +491,55 @@ int panthor_device_mmap_io(struct panthor_device *p=
tdev, struct vm_area_struct *
>  	return 0;
>  }
> =20
> -static int panthor_device_resume_hw_components(struct panthor_device *pt=
dev)
> +int panthor_device_suspend_hw_components(struct panthor_device *ptdev)
> +{
> +	guard(mutex)(&ptdev->pm.hw_component_lock);
> +
> +	if (atomic_read(&ptdev->pm.hw_component_state) =3D=3D
> +	    PANTHOR_DEVICE_PM_STATE_SUSPENDED)
> +		return 0;
> +
> +	if (!pm_runtime_suspended(ptdev->base.dev)) {
> +		panthor_fw_suspend(ptdev);
> +		panthor_mmu_suspend(ptdev);
> +		panthor_gpu_suspend(ptdev);
> +		panthor_pwr_suspend(ptdev);
> +	}
> +
> +	atomic_set(&ptdev->pm.hw_component_state,
> +		   PANTHOR_DEVICE_PM_STATE_SUSPENDED);
> +
> +	return 0;
> +}

[Severity: High]
Can panthor_device_resume_hw_components() race with system suspend disabling
clocks and perform unclocked MMIO?

Neither helper checks outer ptdev->pm.state or drm_dev_enter(), and
panthor_device_suspend() drops hw_component_lock before calling
clk_disable_unprepare().  During system suspend, pm_runtime_force_suspend()
increments disable_depth while leaving runtime_status at RPM_ACTIVE, so
queue_run_job() on sched->wq (wired in commit "drm/panthor: Route HW
component PM through access windows") gets 0 from
pm_runtime_resume_and_get() and enters
panthor_device_resume_hw_components():

CPU0 (system suspend)           CPU1 (sched->wq)
pm_runtime_force_suspend()
  pm_runtime_disable()
  panthor_device_suspend()
    ...suspend_hw_components()
      state =3D SUSPENDED
      unlock(hw_component_lock)
                                queue_run_job()
                                  panthor_device_resume_and_get()
                                    rpm_resume() -> 1 (RPM_ACTIVE)
                                    ...
                                    panthor_device_resume_hw_components()
                                      state =3D ACTIVE
    clk_disable_unprepare(...)  <-- clocks off while state is ACTIVE

If CPU1 runs after clk_disable_unprepare(), PWR/GPU/MMU/FW MMIO runs with
clocks off, which triggers synchronous external aborts on ARM64; if it runs
before, hw_component_state is left ACTIVE and the next system resume skips
reinitializing the hardware.

In panthor_device_suspend_hw_components(), lockless pm_runtime_suspended()
also returns false whenever disable_depth > 0 or !CONFIG_PM, so it does not
guard against unclocked MMIO during or after pm_runtime_force_suspend().

Exporting both helpers without drm_dev_enter() additionally allows callers
such as queue_run_job() or panthor_query_timestamp_info() to access MMIO
after panthor_device_unplug().

> +int panthor_device_resume_hw_components(struct panthor_device *ptdev)
>  {
>  	int ret;
> =20
> +	guard(mutex)(&ptdev->pm.hw_component_lock);
> +
> +	if (atomic_read(&ptdev->pm.hw_component_state) =3D=3D
> +	    PANTHOR_DEVICE_PM_STATE_ACTIVE)
> +		return 0;
> +
>  	panthor_pwr_resume(ptdev);
>  	panthor_gpu_resume(ptdev);
>  	panthor_mmu_resume(ptdev);
> =20
>  	ret =3D panthor_fw_resume(ptdev);
> -	if (!ret)
> +	if (!ret) {
> +		atomic_set(&ptdev->pm.hw_component_state,
> +			   PANTHOR_DEVICE_PM_STATE_ACTIVE);
>  		return 0;
> +	}
> =20
>  	panthor_mmu_suspend(ptdev);
>  	panthor_gpu_suspend(ptdev);
>  	panthor_pwr_suspend(ptdev);
> +
> +	atomic_set(&ptdev->pm.hw_component_state,
> +		   PANTHOR_DEVICE_PM_STATE_SUSPENDED);
> +
>  	return ret;
>  }

[Severity: High]
What synchronizes panthor_device_reset_work() with
panthor_device_resume_hw_components() and
panthor_device_suspend_hw_components()?

panthor_device_reset_work() only checks outer ptdev->pm.state, which now
stays PANTHOR_DEVICE_PM_STATE_ACTIVE while access-window arbitration
suspends and resumes hardware components.  Even with commit "drm/panthor:
Prevent missed post-yield cleanup due to reset", an ioctl path such as
panthor_query_timestamp_info() transitions aw->state to
PANTHOR_AW_STATE_GPU_GRANTED before resuming hardware components:

CPU0 (reset.wq)                 CPU1 (ioctl)
                                panthor_query_timestamp_info()
                                  ... -> panthor_aw_request()
                                  panthor_device_resume_hw_components()
                                    lock(hw_component_lock)
panthor_device_reset_work()
  // pm.state =3D=3D ACTIVE
  panthor_fw_pre_reset()        panthor_fw_resume()  <-- concurrent HW ops
  panthor_hw_soft_reset()

This races on ptdev->reset.fast, FW/MMU/GPU IRQs, and MCU boot, which can
leave the GPU wedged with IRQs disabled or cause panthor_fw_post_reset() to
fail and permanently unplug the device via panthor_device_unplug().

Note that panthor_device_suspend_hw_components() calls
panthor_fw_suspend() -> cancel_delayed_work_sync(&ptdev->fw->watchdog.ping_=
work)
on the ordered ptdev->reset.wq while holding hw_component_lock, so
panthor_device_reset_work() cannot take hw_component_lock directly without
an ABBA deadlock against ptdev->reset.wq.

[Severity: Medium]
Should the ptdev->reset.pending check and fast-to-slow reset fallback move
inside panthor_device_resume_hw_components()?

Right now both remain in panthor_device_resume() outside hw_component_lock.
When an access window closes while runtime PM remains active, commit
"drm/panthor: Tolerate access-window loss during HW waits" makes
panthor_fw_mcu_halted() return true and set ptdev->reset.fast =3D true
without a graceful MCU halt, and the next caller resumes via
panthor_device_resume_hw_components() directly (in commit "drm/panthor:
Route HW component PM through access windows").

As a result, pending resets are ignored and a failed fast-reset
panthor_fw_resume() leaves ptdev->reset.fast true across retries instead of
reloading firmware sections, triggering drm_WARN_ON() in tick_work() and
queue_run_job().  Moving both checks under hw_component_lock inside
panthor_device_resume_hw_components() also avoids mutating
ptdev->reset.fast without hw_component_lock in panthor_device_resume().

[ ... ]

> @@ -609,10 +650,7 @@ int panthor_device_suspend(struct device *dev)
>  		 * The end of the reset will happen in the resume path though.
>  		 */
>  		panthor_sched_suspend(ptdev);
> -		panthor_fw_suspend(ptdev);
> -		panthor_mmu_suspend(ptdev);
> -		panthor_gpu_suspend(ptdev);
> -		panthor_pwr_suspend(ptdev);
> +		panthor_device_suspend_hw_components(ptdev);
>  		drm_dev_exit(cookie);
>  	}

[Severity: High]
Can an external caller invoke panthor_device_suspend_hw_components() while
panthor_sched_suspend() is running?

panthor_sched_suspend() runs outside hw_component_lock, and
panthor_device_suspend_hw_components() does not synchronize against bound
CSG groups.  During pm_runtime_force_suspend(), runtime_status stays
RPM_ACTIVE with disable_depth > 0, so panthor_aw_post_yield_work() (on a
non-freezable workqueue in commit "drm/panthor: Route HW component PM
through access windows") passes pm_runtime_barrier() and
!pm_runtime_suspended() concurrently with panthor_sched_suspend():

CPU0 (system suspend)           CPU1 (aw->wq)
pm_runtime_force_suspend()
  panthor_device_suspend()
    panthor_sched_suspend()
                                panthor_aw_post_yield_work()
                                  panthor_device_suspend_hw_components()
                                    panthor_mmu_suspend()
                                      panthor_vm_release_as_locked()
                                        // active_cnt =3D 0, id =3D -1
      group_unbind_locked()
        panthor_vm_idle()
          refcount_dec_...()    <-- refcount underflow

panthor_vm_idle() then underflows and saturates vm->as.active_cnt so later
panthor_vm_active() calls skip AS slot assignment and leave vm->as.id =3D=
=3D -1,
while concurrent panthor_fw_suspend() halts the MCU and causes CSG suspend
timeouts that terminate healthy groups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D12
