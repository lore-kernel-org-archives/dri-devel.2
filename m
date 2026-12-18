Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0E2606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTKcBwNq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C4B110EFD3;
	Fri, 18 Dec 2026 09:33:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB60210E998
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5182A60D26
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:33:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1051F000D9;
 Fri, 18 Dec 2026 09:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586383;
 bh=AwZl+YejT/4RWijaJneBRKjca0PVLzhzxO0W97kM8ZM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kTKcBwNqEfdUPij3MrMtbnRU34sbCA42X9Is0sXitUFDams7iiipsFKgavNZa5HlV
 I+33loOTutmN2kxQAHEkQd/g0kLcp8MuaWsgtslkDG4Znc6OwCFpMymCCdonY7mbz7
 q6bUP6AtMZKhkKM4EkbpXYTfxIoIkqiJTRiQvALYMr4BvdCDzWtTirwN6nSNr3+uxO
 oYL/zochZooBwneZEtc6+f+L/Y8+O4hwZr/JBDmpdtDPj4MJSgKXdrki2QXVwGfE/X
 GYrCct5fRsRAVKLxvpdVqLi7FGfLKlq3dDTYQeMiqNopsUP2w/CUDGziVyRPpNaCjS
 5oakqaON2vJ2w==
Message-ID: <sashiko-outbox-277182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 19/29] drm/tidss: Implement hw_reset
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-19-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-19-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:33:02 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/tidss: dispc_reset_hw() resumes and unmasks IRQs before
  soft reset
- [Medium] drm/tidss: tidss_irq_install() requests IRQ before DISPC
  hardware reset
- [Medium] drm/tidss: !CONFIG_PM tidss_probe() resumes/suspends unreset
  live DSS
- [Medium] drm/tidss: tidss_irq_install() runs before dispc_reset_hw()
  in tidss_probe()
- [Medium] drm/tidss: tidss_hw_reset() swallows reset failure and skips
  recovery
- [Medium] drm/tidss: tidss_probe() unwind can skip suspend after
  dispc_reset_hw()
--

commit 373c0e0009ce7ce960acde59a7c62ec3b76860e4
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: Implement hw_reset

This commit moves the DISPC soft reset out of dispc_init() into a new
dispc_reset_hw() helper wired up via drm_mode_config_funcs.hw_reset.
Because the reset now runs after runtime PM is enabled, dispc_reset_hw()
uses tidss_runtime_get()/put() and re-runs dispc_initial_config() and
tidss_irq_resume() after the reset.

> diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/=
tidss_dispc.c
> index 8c4d7e148eb0e..36aeab0b17891 100644
> --- a/drivers/gpu/drm/tidss/tidss_dispc.c
> +++ b/drivers/gpu/drm/tidss/tidss_dispc.c

[ ... ]

> @@ -2855,45 +2854,36 @@ static int dispc_softreset(struct dispc_device *d=
ispc)
>  	return 0;
>  }
> =20
> -static int dispc_init_hw(struct dispc_device *dispc)
> +int dispc_reset_hw(struct dispc_device *dispc)
>  {
> -	struct device *dev =3D dispc->dev;
> +	struct tidss_device *tidss =3D dispc->tidss;
>  	int ret;
> =20
> -	ret =3D pm_runtime_set_active(dev);
> -	if (ret) {
> -		dev_err(dev, "Failed to set DSS PM to active\n");
> +	/*
> +	 * The reset runs from drm_mode_config_create_initial_state(), so
> +	 * after the driver has enabled runtime PM. As
> +	 * pm_runtime_set_active() is only allowed while runtime PM is
> +	 * disabled, rely on the regular runtime PM references to power
> +	 * the device up for the reset instead.
> +	 */
> +	ret =3D tidss_runtime_get(tidss);
> +	if (ret < 0)
>  		return ret;
> -	}
> -
> -	ret =3D clk_prepare_enable(dispc->fclk);
> -	if (ret) {
> -		dev_err(dev, "Failed to enable DSS fclk\n");
> -		goto err_runtime_suspend;
> -	}
> =20
>  	ret =3D dispc_softreset(dispc);
>  	if (ret)
> -		goto err_clk_disable;
> -
> -	clk_disable_unprepare(dispc->fclk);
> -	ret =3D pm_runtime_set_suspended(dev);
> -	if (ret) {
> -		dev_err(dev, "Failed to set DSS PM to suspended\n");
> -		return ret;
> -	}
> +		goto out;
> =20
> -	return 0;
> -
> -err_clk_disable:
> -	clk_disable_unprepare(dispc->fclk);
> +	/*
> +	 * The runtime PM resume above has programmed the initial
> +	 * configuration and the interrupt enable registers, and the
> +	 * soft reset just wiped them: program them again.
> +	 */
> +	dispc_initial_config(dispc);
> +	tidss_irq_resume(tidss);

[Severity: Medium]
Is it safe to call tidss_runtime_get() before dispc_softreset() when the
bootloader may have left the DSS streaming?

tidss_runtime_get() invokes dispc_runtime_resume(), which runs
dispc_initial_config() on live video ports and planes (something commit
bc288a927815 ("drm/tidss: Fix dss reset") previously avoided) and calls
tidss_irq_resume() to unmask DSS interrupts while tidss_irq_handler() is
already registered.  On K3 SoCs, dispc_softreset() then asserts
DSS_SYSCONFIG_SOFTRESET_MASK and sleeps in readl_poll_timeout() without
masking DSS interrupts or holding tidss->irq_lock:

CPU0                                  CPU1
dispc_reset_hw()
  tidss_runtime_get()
    dispc_runtime_resume()
      dispc_initial_config()
      tidss_irq_resume()
  dispc_softreset()
    REG_FLD_MOD(..., SOFTRESET, 1)
    readl_poll_timeout(SYSSTATUS)     <hardirq>
                                        tidss_irq_handler()
                                          dispc_read_and_clear_irqstatus()
                                            <-- MMIO while in soft reset

An interrupt from the active or perturbed pipeline can perform MMIO reads
and writes in tidss_irq_handler() while RESETDONE is still 0, risking
external aborts, hangs, or spurious SYNC_LOST and FIFO_UNDERFLOW errors.
On K2G, dispc_softreset_k2g() also disables video ports asynchronously at
end-of-frame, after which dispc_reset_hw() immediately runs
dispc_initial_config() and tidss_irq_resume() without waiting for the
frame to finish.

> -err_runtime_suspend:
> -	ret =3D pm_runtime_set_suspended(dev);
> -	if (ret) {
> -		dev_err(dev, "Failed to set DSS PM to suspended\n");
> -		return ret;
> -	}
> +out:
> +	tidss_runtime_put(tidss);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can tidss_probe() now leak a dispc->fclk prepare/enable reference on error
unwind under CONFIG_PM=3Dy?

Previously dispc_init_hw() disabled dispc->fclk and left the device
suspended before pm_runtime_enable().  Now dispc_reset_hw() resumes the
device via tidss_runtime_get() (enabling dispc->fclk) and releases it with
pm_runtime_put_autosuspend().  If a later step in tidss_probe() fails,
err_runtime_suspend only calls pm_runtime_dont_use_autosuspend() followed
by pm_runtime_disable().

If runtime PM was forbidden via sysfs power/control before probe (or if
the 1000 ms autosuspend timer already queued RPM_REQ_AUTOSUSPEND),
rpm_idle() in pm_runtime_dont_use_autosuspend() returns -EAGAIN without
suspending and pm_runtime_disable() cancels pending work without invoking
dispc_runtime_suspend().  device_unbind_cleanup() then frees dispc->fclk
while still prepared and enabled and resets the runtime status to
suspended via pm_runtime_reinit().  Calling dispc_runtime_suspend() and
pm_runtime_set_suspended() if !pm_runtime_status_suspended(dev) after
pm_runtime_disable() (or using pm_runtime_force_suspend()) would avoid
this.

> @@ -3003,10 +2993,6 @@ int dispc_init(struct tidss_device *tidss)
>  	of_property_read_u32(dispc->dev->of_node, "max-memory-bandwidth",
>  			     &dispc->memory_bandwidth_limit);
> =20
> -	r =3D dispc_init_hw(dispc);
> -	if (r)
> -		return r;
> -
>  	tidss->dispc =3D dispc;
> =20
>  	return 0;

[Severity: Medium]
Does removing dispc_init_hw() here allow tidss_irq_handler() to access
unclocked DISPC registers during probe?

In tidss_probe(), tidss_irq_install() calls request_irq() before
drm_mode_config_create_initial_state() runs tidss_hw_reset().  Under
CONFIG_PM=3Dy, the device is still runtime-suspended and dispc->fclk has not
been enabled yet.  If pre-boot software left DISPC interrupts enabled or
pending, tidss_irq_handler() fires immediately and calls
dispc_read_and_clear_irqstatus() without checking dispc->is_enabled,
risking an external abort or bus hang.

[Severity: Medium]
Can tidss_irq_install() also dispatch CRTC and plane IRQ callbacks before
initial KMS state exists?

Because request_irq() now runs before drm_mode_config_create_initial_state()
resets the hardware, any bootloader-pending interrupt under CONFIG_PM=3Dy or
CONFIG_PM=3Dn enters tidss_irq_handler() and invokes callbacks such as
tidss_crtc_vblank_irq() and tidss_crtc_framedone_irq() (prematurely
completing framedone_completion) before the hardware is reset or initial
state is created.

[Severity: Medium]
Under CONFIG_PM=3Dn, does deferring the reset cause tidss_probe() to resume
and then gate clocks on a live bootloader display?

Without dispc_init_hw() in dispc_init(), tidss_probe() manually calls
dispc_runtime_resume() on unreset hardware before tidss_modeset_init().
If tidss_modeset_init() returns -EPROBE_DEFER from
drm_of_find_panel_or_bridge(), err_runtime_suspend calls
dispc_runtime_suspend() -> clk_disable_unprepare(dispc->fclk), gating off
dispc->fclk while bootloader video ports and DMA planes are still
streaming.  dispc_runtime_resume() also runs dispc_initial_config() before
state readout or reset and calls tidss_irq_resume() while tidss->irq_mask
is still 0.

> diff --git a/drivers/gpu/drm/tidss/tidss_kms.c b/drivers/gpu/drm/tidss/ti=
dss_kms.c
> index cf79051cb57ce..3c652ada45d47 100644
> --- a/drivers/gpu/drm/tidss/tidss_kms.c
> +++ b/drivers/gpu/drm/tidss/tidss_kms.c

[ ... ]

> @@ -116,10 +117,23 @@ static int tidss_atomic_check(struct drm_device *dd=
ev,
>  	return 0;
>  }
> =20
> +static void tidss_hw_reset(struct drm_device *dev)
> +{
> +	struct tidss_device *tidss =3D to_tidss(dev);
> +	int ret;
> +
> +	ret =3D dispc_reset_hw(tidss->dispc);
> +	if (ret)
> +		drm_warn(dev, "Couldn't reset dispc: %d\n", ret);
> +
> +	drm_mode_config_helper_hw_reset(dev);
> +}

[Severity: Medium]
Should tidss_hw_reset() swallow dispc_reset_hw() errors and leave the
controller unconfigured after a reset timeout?

Previously a reset failure aborted tidss_probe().  Because hw_reset
returns void, a tidss_runtime_get() or dispc_softreset() failure only logs
a warning and lets tidss_probe() proceed to drm_dev_register(),
aperture_remove_all_conflicting_devices(), and drm_client_setup().

In addition, when dispc_softreset() times out after asserting
DSS_SYSCONFIG_SOFTRESET_MASK, dispc_reset_hw() jumps to out: and skips
dispc_initial_config() and tidss_irq_resume().  Because
tidss_runtime_put() keeps the device active across the 1000 ms autosuspend
window (or indefinitely under CONFIG_PM=3Dn), drm_client_setup() then
commits to a DISPC with wiped configuration and masked hardware
interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D19
