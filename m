Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD03D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWrAnKrK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EF0C10EECF;
	Fri, 11 Dec 2026 19:44:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB4AB10EECF
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:44:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E0296133B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:44:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55771F01562;
 Fri, 11 Dec 2026 19:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797018269;
 bh=4rfqn3RTQIEVIW/q9RLuRK3gc/H1vj9WLCGHxgicx4o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IWrAnKrKLWq+UuwKfOEpdg5zFAvNQhi/XIMGNeJDJS8ymvCw/NuvdZQthB9PZR80c
 +KHj0JpCgn6YchuF7n2ofJLsr9LSr83UGoVhV4FeFSt/Qq9CVdE6sD3RTE6taGPyX4
 WOH4cNf8LUcBYi4nzioFN1h0+WzcJdmoVGkVdctog6IxSX0AJ4OW4cy79PH7CihF6/
 nuZUR1ttxOU4IGouwxaVdfvQTKAd623xKBv7XSUVCkRRwoJfgMobj1jfzWSzi2J27A
 /CI4BTPfZ9AVYnxJ9FkIQI+iQ5pPlDKmYJN0lhKBPptWkUG0ePzwfiS4FH+9fBXMSO
 NlHlqRtFqVXAQ==
Message-ID: <sashiko-outbox-264452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 19/30] drm/tidss: Implement hw_reset
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-19-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-19-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:44:29 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/tidss: dispc_reset_hw() resumes and unmasks IRQs before
  soft reset
- [Medium] drm/tidss: tidss_irq_install() requests IRQ before DISPC
  hardware reset
- [Medium] drm/tidss: tidss_hw_reset() ignores dispc reset failure and
  skips recovery
- [Medium] drm/tidss: tidss_probe() unwind can skip suspend after
  dispc_reset_hw()
- [Medium] drm/tidss: !CONFIG_PM tidss_probe() resumes/suspends unreset
  live DSS
- [Low] drm/tidss: missing trailing newline in tidss_hw_reset()
  drm_warn()
- [Low] drm/tidss: unused linux/pm_runtime.h include left in
  tidss_dispc.c
--

commit fa484193dd7d1506913add2240138e1e96e22234
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: Implement hw_reset

This commit moves the dispc hardware reset out of dispc_init() into a
new drm_mode_config_funcs.hw_reset hook (tidss_hw_reset()) and updates
dispc_reset_hw() to take a runtime PM reference instead of calling
pm_runtime_set_active().

> diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/=
tidss_dispc.c
> index 8c4d7e148eb0e..e186c63ba5fb9 100644
> --- a/drivers/gpu/drm/tidss/tidss_dispc.c
> +++ b/drivers/gpu/drm/tidss/tidss_dispc.c
> @@ -2855,45 +2855,36 @@ static int dispc_softreset(struct dispc_device *d=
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
Is it safe to run dispc_runtime_resume() and unmask interrupts before
dispc_softreset()?

Calling tidss_runtime_get() here invokes dispc_runtime_resume(), which
runs dispc_initial_config() on live, unreset hardware and calls
tidss_irq_resume() to unmask interrupts while tidss_irq_handler() is
already registered.  Commit bc288a927815 ("drm/tidss: Fix dss reset")
specifically avoided normal runtime resume before reset because
dispc_runtime_resume() assumes no video ports are streaming.

On K3 SoCs, dispc_softreset() then asserts DSS_SYSCONFIG_SOFTRESET_MASK
and sleeps in readl_poll_timeout() for up to 5 ms without masking or
disabling the IRQ line:

CPU0                                  CPU1
dispc_reset_hw()
  tidss_runtime_get()
    dispc_runtime_resume()
      dispc_initial_config()
      tidss_irq_resume()
  dispc_softreset()
    DSS_SYSCONFIG_SOFTRESET =3D 1
    readl_poll_timeout(...)
                                      tidss_irq_handler()
                                        dispc_read_and_clear_irqstatus()
                                          <-- MMIO during soft reset

If a pre-boot display pipeline is actively streaming, an interrupt can
fire and access DISPC registers while the block is still in soft reset,
risking bus faults, external aborts, or hangs.  On K2G,
dispc_softreset_k2g() disables video ports asynchronously at
end-of-frame, so immediately calling dispc_initial_config() and
tidss_irq_resume() also runs before the active frame has finished.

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
Can a later tidss_probe() failure leak dispc->fclk now that
dispc_reset_hw() leaves the device RPM_ACTIVE via
pm_runtime_put_autosuspend()?

Previously dispc_init_hw() synchronously disabled dispc->fclk and marked
the device suspended before pm_runtime_enable().  Now, if a subsequent
step such as drm_dev_register() fails under CONFIG_PM=3Dy, the
err_runtime_suspend path only calls pm_runtime_dont_use_autosuspend()
followed by pm_runtime_disable().

When power/control is set to on before probe (leaving usage_count at 1),
pm_runtime_dont_use_autosuspend() -> rpm_idle() returns -EAGAIN without
suspending, and pm_runtime_disable() leaves the device active so
devres_release_all() releases dispc->fclk while still prepared and
enabled.  The same leak happens if the 1000 ms autosuspend timer fires
and queues RPM_REQ_AUTOSUSPEND before pm_runtime_dont_use_autosuspend(),
which pm_runtime_disable() then cancels.  Calling
pm_runtime_force_suspend() (or suspending explicitly when
!pm_runtime_status_suspended(dev)) on the unwind path would avoid this.

[Severity: Low]
Can #include <linux/pm_runtime.h> at the top of tidss_dispc.c be dropped
now?  dispc_init_hw() was its only user in this file.

> @@ -3003,10 +2994,6 @@ int dispc_init(struct tidss_device *tidss)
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
Can tidss_irq_handler() now fire on an unclocked DISPC before
dispc_reset_hw() runs?

Deferring the reset from dispc_init() to
drm_mode_config_create_initial_state() means tidss_irq_install() now
calls request_irq() before the hardware has been reset.  Commit
d4652187367b ("drm/tidss: IRQ code cleanup") dropped hardware IRQ
masking and status clearing from tidss_irq_install() on the assumption
that dispc_init() had already reset the DISPC.

Under CONFIG_PM=3Dy, the device is still runtime-suspended with
dispc->fclk disabled at tidss_irq_install().  If pre-boot software left
any DISPC interrupt enabled or pending, tidss_irq_handler() can run
immediately and call dispc_read_and_clear_irqstatus() on unclocked MMIO,
risking an external abort or bus hang, or invoke CRTC/plane IRQ handlers
before initial KMS states exist.

[Severity: Medium]
Under CONFIG_PM=3Dn, does removing dispc_init_hw() here cause
tidss_probe() to gate off dispc->fclk on a live bootloader display?

When CONFIG_PM is disabled, tidss_probe() manually calls
dispc_runtime_resume() before tidss_modeset_init(), tidss_irq_install(),
and drm_mode_config_create_initial_state().  With the hardware no longer
reset in dispc_init(), that manual resume runs dispc_initial_config() on
a still-streaming pipeline; if tidss_modeset_init() then returns
-EPROBE_DEFER, err_runtime_suspend calls dispc_runtime_suspend() ->
clk_disable_unprepare(dispc->fclk) and abruptly shuts off the clock
while video ports and DMA planes are active.

Running dispc_runtime_resume() before tidss_irq_install() also calls
tidss_irq_resume() while tidss->irq_mask is still 0, leaving interrupts
masked in hardware when state readout skips hw_reset.  Moving the
!CONFIG_PM resume to just before drm_mode_config_create_initial_state()
(with matching unwind) would avoid both problems.

> diff --git a/drivers/gpu/drm/tidss/tidss_kms.c b/drivers/gpu/drm/tidss/ti=
dss_kms.c
> index cf79051cb57ce..fd7bb2c88931d 100644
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
> +		drm_warn(dev, "Couldn't reset dispc");

[Severity: Medium]
Should a dispc_reset_hw() failure still abort probe instead of being
ignored here?

Previously dispc_init() propagated the error to fail tidss_probe(),
whereas tidss_hw_reset() returns void and lets probe continue to
drm_dev_register() and drm_client_setup().  If dispc_softreset() times
out after asserting DSS_SYSCONFIG_SOFTRESET, dispc_reset_hw() also jumps
to out: and skips dispc_initial_config() and tidss_irq_resume(), while
tidss_runtime_put() leaves the device RPM_ACTIVE for the 1000 ms
autosuspend window, so drm_client_setup() commits to a DISPC whose
initial configuration and IRQ masks were wiped without re-running
dispc_runtime_resume().

[Severity: Low]
This isn't a bug, but the drm_warn() string is missing a trailing
newline (and could also print ret).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D19
