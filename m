Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9916F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqKTi3Qt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 029BC10F0EF;
	Thu, 17 Dec 2026 22:09:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7603610F0EF
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:09:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19F13459EB;
 Thu, 17 Dec 2026 22:09:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DE11F000D9;
 Thu, 17 Dec 2026 22:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797545388;
 bh=hjX+yezpBMW14JVYvqHazqgMC9rT2kupA3FXRB4j4fY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MqKTi3QtpAc9NsGutj4qZlbBNFNYQ6Jm7RyS3yN3/MPPwWexFNlKMgVmOQ50auS4X
 w1aG+wEBX60GgFnOQsCKPVzS1mkkxRi2sZd+Jy4Wre0QJX7uLeGCrvD1jnecLljQt0
 T/UWTNoDSrhtbdXQQxkY39YQrqVZCIAaOXP+CI/VgD06UjDK/3UiSth0PwDEjgTyYy
 r25lZKDBUGLrUU9Sw8iGsXWWkyK9ypSKNHZWPTSMXM6kx9AcdB/iRB+U6gh6V02/xA
 CZ031w9x6/Nuy0l8Fyh3T2K/M+Sm4PCuVbHPmxudXwdJlyEikz5TO2wz7JbBKTNuxT
 qBoAOdxnvnoyQ==
Message-ID: <sashiko-outbox-276315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panfrost: keep the GPU clock low while runtime
 suspended
To: "Giulio Benetti" <giulio.benetti@benettiengineering.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217215543.3502753-1-giulio.benetti@benettiengineering.com>
References: <20261217215543.3502753-1-giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:09:47 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/panfrost: raw clk_set_rate() desynchronizes OPP state
  across SoCs
- [High] drm/panfrost: TOCTOU race and missing RPM_RESUMING check in
  devfreq target
- [High] drm/panfrost: unlocked rate restore races with
  panfrost_devfreq_target()
- [Medium] drm/panfrost: direct runtime_status read breaks CONFIG_PM=3Dn
  builds
- [Medium] drm/panfrost: suspend and restore rate helpers ignore
  clk_set_rate() errors
- [Medium] drm/panfrost: restore rate before GPU_PM_RT enable and omit
  error rollback
- [Medium] drm/panfrost: raw runtime_status check drops active clock
  during probe
- [Medium] drm/panfrost: unconditional runtime PM clk ops add latency
  and SCMI IPC
- [Medium] drm/panfrost: devfreq target raises clock while suspended and
  pins voltage
- [Low] drm/panfrost: suspend clock override conflicts with devfreq
  opp-suspend
--

commit 373a2f339234c6517901d31cd8dc0e7a038ca884
Author: Giulio Benetti <giulio.benetti@benettiengineering.com>

drm/panfrost: keep the GPU clock low while runtime suspended

This patch lowers the GPU clock to the lowest operating point during
runtime suspend and when devfreq changes the rate while suspended, then
restores the devfreq rate on runtime resume.

> diff --git a/drivers/gpu/drm/panfrost/panfrost_devfreq.c b/drivers/gpu/dr=
m/panfrost/panfrost_devfreq.c
> index 0fe81d259274e..3de05179deb20 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_devfreq.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_devfreq.c

[ ... ]

> @@ -28,6 +29,46 @@ static void panfrost_devfreq_update_utilization(struct=
 panfrost_devfreq *pfdevfr
>  	pfdevfreq->time_last_update =3D now;
>  }
> =20
> +/*
> + * The power domain of the GPU is switched on and off with the GPU clock=
 at
> + * its current rate, and the Rockchip PX30 fails to power the domain up
> + * ("failed to get ack on domain 'gpu'") when that is the highest operat=
ing
> + * point, which happens when devfreq keeps the clock there (userspace or
> + * performance governor). So keep the clock at the lowest operating point
> + * while the GPU is runtime suspended.
> + */
> +void panfrost_devfreq_set_suspend_rate(struct panfrost_device *pfdev)
> +{
> +	struct panfrost_devfreq *pfdevfreq =3D &pfdev->pfdevfreq;
> +	unsigned long freq =3D 0;
> +	struct dev_pm_opp *opp;
> +
> +	if (!pfdevfreq->devfreq || !pfdev->clock)
> +		return;
> +
> +	opp =3D dev_pm_opp_find_freq_ceil(pfdev->base.dev, &freq);
> +	if (IS_ERR(opp))
> +		return;
> +	dev_pm_opp_put(opp);
> +
> +	if (clk_get_rate(pfdev->clock) > freq &&
> +	    clk_set_rate(pfdev->clock, freq))
> +		dev_err(pfdev->base.dev, "Failed to set the suspend clock rate\n");
> +}
> +
> +void panfrost_devfreq_restore_rate(struct panfrost_device *pfdev)
> +{
> +	struct panfrost_devfreq *pfdevfreq =3D &pfdev->pfdevfreq;
> +
> +	if (!pfdevfreq->devfreq || !pfdev->clock ||
> +	    !pfdevfreq->current_frequency)
> +		return;
> +
> +	if (clk_get_rate(pfdev->clock) !=3D pfdevfreq->current_frequency &&
> +	    clk_set_rate(pfdev->clock, pfdevfreq->current_frequency))
> +		dev_err(pfdev->base.dev, "Failed to restore the clock rate\n");
> +}

[Severity: High]
Does calling raw clk_set_rate() here desynchronize the OPP cache and break
DVFS on MediaTek GPU_PM_VREG_OFF platforms after system resume?

In panfrost_device_resume(), platforms with GPU_PM_VREG_OFF call
dev_pm_opp_set_opp() for fast_rate, updating the clock, regulator,
opp_table->current_opp, and opp_table->current_rate_single_clk.  Right after
that, pm_runtime_force_resume() runs panfrost_devfreq_restore_rate(), which
drops only pfdev->clock back to current_frequency when it is below fast_rat=
e.

When GPU load later ramps up to fast_rate, _set_opp() sees that the cached
OPP and single-clock rate already match fast_rate and returns 0 as a no-op,
leaving the hardware clock stuck at the lower rate while OPP, regulator
voltage, and devfreq report fast_rate.

If the GPU was already runtime suspended before system suspend on those
platforms, panfrost_device_resume() also leaves the clock at fast_rate while
suspended.  Since power-domain@PX30_PD_GPU in px30.dtsi already owns
SCLK_GPU, this could be handled without bypassing OPP on unrelated SoCs.

[Severity: High]
Can panfrost_devfreq_restore_rate() race with panfrost_devfreq_target() and
clock the GPU above the configured regulator voltage?

CPU0                                CPU1
panfrost_devfreq_target()           panfrost_device_runtime_resume()
  mutex_lock(&devfreq->lock)          panfrost_devfreq_restore_rate()
                                        read current_frequency (480 MHz)
  dev_pm_opp_set_rate(dev, 200 MHz)
    lower clock to 200 MHz
    lower regulator voltage
  current_frequency =3D 200 MHz
  mutex_unlock(&devfreq->lock)
                                        clk_set_rate(clock, 480 MHz)
                                          <-- 480 MHz at 200 MHz voltage

panfrost_devfreq_target() updates pfdevfreq->current_frequency and scales
voltage and frequency under devfreq->lock, whereas
panfrost_devfreq_restore_rate() holds no lock and reads current_frequency
three separate times without synchronization.

Because runtime_status is RPM_RESUMING during
panfrost_device_runtime_resume(), a concurrent scale-down from thermal
cooling can lower the clock and regulator voltage before the stale rate is
restored, leaving the GPU running out of spec and desynchronized from OPP.

[Severity: Medium]
Should panfrost_devfreq_set_suspend_rate() and
panfrost_devfreq_restore_rate() propagate clk_set_rate() errors instead of
returning void?

If clk_set_rate() fails during panfrost_device_runtime_suspend() or
panfrost_devfreq_target(), returning 0 lets genpd power off the GPU domain
with the clock still high.  On resume, swallowing a clk_set_rate() failure
leaves the hardware clock stuck at the lowest OPP while OPP and devfreq
report current_frequency.

[Severity: Medium]
Will running these OPP and clock operations unconditionally on every runtime
PM cycle regress latency on other Panfrost SoCs?

With the 50 ms autosuspend delay, every suspend and synchronous
panfrost_job_hw_submit() resume walks the OPP table and takes global
clk_prepare_lock.  On RK3566/RK3568, SCMI_CLK_GPU sets CLK_GET_RATE_NOCACHE,
turning each clk_get_rate() into a blocking SCMI IPC that contends with
CPUFreq over the shared shmem channel.

Also, clk_get_rate(pfdev->clock) !=3D pfdevfreq->current_frequency compares=
 a
hardware-rounded clock rate against the nominal OPP frequency, triggering a
redundant clk_set_rate() on every resume whenever rounding differs.

[ ... ]

> @@ -44,6 +85,14 @@ static int panfrost_devfreq_target(struct device *dev,=
 unsigned long *freq,
>  	if (!err)
>  		pfdev->pfdevfreq.current_frequency =3D *freq;
> =20
> +	/*
> +	 * The rate is restored when the GPU is resumed, after its power domain
> +	 * is switched on.
> +	 */
> +	if (!err && (READ_ONCE(dev->power.runtime_status) =3D=3D RPM_SUSPENDED =
||
> +		     READ_ONCE(dev->power.runtime_status) =3D=3D RPM_SUSPENDING))
> +		panfrost_devfreq_set_suspend_rate(pfdev);
> +
>  	return err;
>  }

[Severity: Medium]
Does reading dev->power.runtime_status directly break CONFIG_PM=3Dn builds?

struct dev_pm_info defines runtime_status inside #ifdef CONFIG_PM, and
neither DRM_PANFROST nor PM_DEVFREQ depends on or selects CONFIG_PM.
dev->power.runtime_status is also an internal PM core field synchronized by
dev->power.lock rather than a driver API.

[Severity: Medium]
Can checking dev->power.runtime_status without disable_depth drop the active
GPU clock during probe?

pm_runtime_init() initializes runtime_status to RPM_SUSPENDED with
disable_depth =3D 1.  In panfrost_device_init(), panfrost_devfreq_init()
starts devfreq monitoring and thermal cooling before pm_runtime_set_active()
runs, so any devfreq update in that window lowers the active clock without a
later restore because pm_runtime_set_active() does not call
panfrost_devfreq_restore_rate().

[Severity: High]
Can panfrost_devfreq_target() race with runtime suspend and resume,
defeating the PX30 fix or clobbering the active GPU clock?

CPU0                                CPU1
qos_notifier_call()                 pm_runtime_resume_and_get()
  mutex_lock(&devfreq->lock)          rpm_resume()
  panfrost_devfreq_target()             runtime_status =3D RPM_RESUMING
    dev_pm_opp_set_rate(480 MHz)        genpd_runtime_resume()
                                          genpd_power_on()
                                            <-- domain powers on at 480 MHz
    runtime_status !=3D SUSPENDED/ING
  mutex_unlock(&devfreq->lock)

Thermal cooling updates invoke panfrost_devfreq_target() under devfreq->lock
even while devfreq polling is stopped, and neither runtime PM nor genpd
shares a lock with it.  Because RPM_RESUMING is not handled, raising the
clock during genpd_power_on() still triggers the PX30 domain ack failure and
SError panic.

The double READ_ONCE(dev->power.runtime_status) can also miss an
RPM_SUSPENDING to RPM_SUSPENDED transition when the first read sees
RPM_SUSPENDING and the second sees RPM_SUSPENDED, skipping
panfrost_devfreq_set_suspend_rate().  Conversely, if preempted after
observing RPM_SUSPENDED, a concurrent resume can restore the rate before
panfrost_devfreq_set_suspend_rate() overwrites the active clock back down to
the lowest OPP.

[Severity: Medium]
Why does panfrost_devfreq_target() call dev_pm_opp_set_rate() before
checking whether the GPU is suspended?

While suspended, this transiently raises both the clock and regulator
voltage to *freq before dropping only the clock back down.  On Allwinner
H616, pll_gpu_clk has CLK_SET_RATE_UNGATE, so this ungates and relocks the
PLL twice while the GPU is powered off and held in reset.

On Rockchip PX30, it briefly drives SCLK_GPU and aclk_gpu_niu at 480 MHz
while PX30_PD_GPU is off, and because panfrost_devfreq_set_suspend_rate()
never lowers the OPP voltage, the GPU regulator stays pinned at the high
voltage throughout runtime suspend.

[Severity: Low]
Does the RPM_SUSPENDING check conflict with devfreq opp-suspend?

In panfrost_device_runtime_suspend(), panfrost_devfreq_suspend() calls
devfreq_suspend_device() while runtime_status is already RPM_SUSPENDING and
before panfrost_gpu_power_off().  When a DeviceTree specifies opp-suspend,
panfrost_devfreq_target() overwrites current_frequency with suspend_freq and
immediately drops the clock to the lowest OPP, overriding opp-suspend and
restoring suspend_freq on resume instead of the pre-suspend rate.

> diff --git a/drivers/gpu/drm/panfrost/panfrost_device.c b/drivers/gpu/drm=
/panfrost/panfrost_device.c
> index 40eda3612f849..16b294fcf95fa 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_device.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_device.c
> @@ -528,6 +528,9 @@ static int panfrost_device_runtime_resume(struct devi=
ce *dev)
>  	struct panfrost_device *pfdev =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> +	/* The power domain is on: go back to the devfreq rate */
> +	panfrost_devfreq_restore_rate(pfdev);
> +
>  	if (pfdev->comp->pm_features & BIT(GPU_PM_RT)) {
>  		ret =3D reset_control_deassert(pfdev->rstc);
>  		if (ret)

[Severity: Medium]
Should panfrost_devfreq_restore_rate() run after the GPU_PM_RT reset
deassertion and clock enable?

panfrost_device_runtime_suspend() lowers the clock before disabling clocks
and asserting reset, so restoring the rate first breaks suspend/resume
symmetry and causes CLK_SET_RATE_UNGATE PLLs such as Allwinner H616
pll_gpu_clk to ungate, relock, and regate while still in reset.

In addition, if reset_control_deassert() or panfrost_clks_enable() fails,
panfrost_device_runtime_resume() returns without rolling back to the suspend
rate, so genpd_runtime_resume() powers the domain back off with the clock
still at the high devfreq rate.  Moving panfrost_devfreq_restore_rate()
after the GPU_PM_RT block fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217215543.3502=
753-1-giulio.benetti@benettiengineering.com?part=3D1
