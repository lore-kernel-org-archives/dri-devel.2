Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F563606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUB71G/C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 778D411277B;
	Wed, 16 Dec 2026 11:05:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5751811277B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:05:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C13B661D51;
 Wed, 16 Dec 2026 11:05:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD661F00936;
 Wed, 16 Dec 2026 11:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797419131;
 bh=APBlT8IinBzhFU89SU7FOiuSS4Uau4FsiHPWXZft5bg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MUB71G/CcvcS0KIN/dlj92B1dIKPt//VbB8f6clRWrBIbdpAgXH5k4RP1dza6mbtY
 iDw5qfBUzPNvqdVLUykpQZb5+zYvaeTNq8YWgDVKBv2fniTzott/pomvUmTLWDT73x
 x1G90H/yRXydD4moReuCzSRzAgxnEp7fTM5DMm/PnMuDHNonvIr4vQ2gYE9OeyXiWn
 aletQbFXNWavIUA0iB1HyUomDBdM3NinJzTYv5JnBLgzXPB2tr3HGGMXK6sC1b0cdG
 ClUCnvFHQmFNWl3Ip2w04UYZDBwC49qU94DrADnX14fW+8IyGMuEhGbFiy2BV/KHA5
 wbkfVPNY7aCLg==
Message-ID: <sashiko-outbox-272841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 2/3] drm/tilcdc: Implement state readout support
To: =?utf-8?b?TcOgeGltIFBlZHJhemEgUGFkaWxsYQ==?= <maximpedraza@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216104053.3457080-3-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
 <20261216104053.3457080-3-maximpedraza@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:05:31 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] drm/tilcdc: state readout fails to validate DMA, palette, TFT,
  and raster modes
- [High] drm/tilcdc: build failure from missing DRM state readout
  infrastructure
- [High] drm/tilcdc: pm_runtime_put_sync() suspends active LCDC before
  state install
- [Medium] drm/tilcdc: mode readout omits PHSYNC/PVSYNC flags, forcing
  full modeset
- [Medium] drm/tilcdc: truncating clock division in
  tilcdc_crtc_readout_mode() breaks match
- [Medium] drm/tilcdc: UAF of recover_work on probe error path and
  driver removal
- [Medium] drm/tilcdc: cpufreq notifier races with SRO state install and
  probe shutdown
- [Medium] drm/tilcdc: stale bootloader IRQs and missing rev 2 EOI in
  state install
- [Medium] drm/tilcdc: fabricated last_vblank in
  tilcdc_crtc_install_state()
- [Medium] drm/tilcdc: GETFB2 bypasses omitted create_handle via
  fb->obj[0] for boot DMA BO
- [Medium] drm/tilcdc: missing DMA base, ceiling span, and 32-bit wrap
  checks in readout
- [Medium] drm/tilcdc: pm_runtime_put_sync() in probe/readout gates
  DA850 LCDC clock
- [Low] drm/tilcdc: missing mode->clock zero check causes divide-by-zero
  in install
- [Low] drm/tilcdc: omitted create_handle in
  tilcdc_plane_readout_fb_funcs breaks GETFB
- [Low] drm/tilcdc: readout skips rev2 guard, raster/TFT mode, and
  active CRTC checks
--

commit 7e6cb2155583d2f3dd0597e82623ffb775efb836
Author: M=C3=A0xim Pedraza Padilla <maximpedraza@gmail.com>

drm/tilcdc: Implement state readout support

This commit adds DRM atomic state readout callbacks for tilcdc's CRTC,
encoder, and primary plane so the driver can adopt an active bootloader
display configuration instead of resetting the LCDC hardware during probe.

> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c b/drivers/gpu/drm/tilcd=
c/tilcdc_crtc.c
> index 1ca4a9c04bdde..255ac1c6f2eee 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
> @@ -11,6 +12,8 @@
> =20
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
> +#include <drm/drm_atomic_uapi.h>

[Severity: High]
Are the prerequisite DRM state readout patches missing from this tree?

This commit includes drm/drm_atomic_state_readout.h and
drm/drm_atomic_state_readout_helper.h, initializes non-existent vtable
fields across drm_mode_config_funcs, drm_mode_config_helper_funcs,
drm_crtc_funcs, drm_encoder_funcs, and drm_plane_funcs, and calls
undeclared drm_atomic_helper_sro_*() helpers.  Building with
CONFIG_DRM_TILCDC enabled fails unconditionally, and
drm_mode_config_reset() in this tree still unconditionally invokes
tilcdc_crtc_hw_reset().

[ ... ]

> @@ -708,10 +711,189 @@ static void tilcdc_crtc_hw_reset(struct drm_crtc *=
crtc)
> +	clkdiv =3D (ctrl & LCDC_CLK_DIVISOR_MASK) >> 8;
> +	if (!clkdiv)
> +		return -EINVAL;
> +	if (!drm_atomic_helper_sro_find_refresh_rate(dev, priv->clk,
> +						     mode->htotal * clkdiv,
> +						     mode->vtotal, &clk_rate))
> +		return -EINVAL;
> +	mode->clock =3D clk_rate / clkdiv / 1000;

[Severity: Medium]
Can the two truncating divisions here leave mode->clock off by 1 kHz and
break mode matching on the first commit?

For standard 640x480@59.94Hz (nominal 25175 kHz, htotal 800, vtotal 525),
the exact pixel clock is 25174825 Hz, so clk_rate / clkdiv / 1000 yields
25174 kHz.  Because drm_mode_match_clock() compares KHZ2PICOS(clock),
25174 and 25175 do not match and drm_atomic_helper_check_modeset() forces
a full modeset.  Using DIV_ROUND_CLOSEST(clk_rate, clkdiv * 1000) avoids
the truncation.

[ ... ]

> +static int tilcdc_crtc_readout_state(struct drm_crtc *crtc,
> +				     struct drm_atomic_sro_state *state,
> +				     struct drm_crtc_state *crtc_state)
> +{
> +	struct drm_device *dev =3D crtc->dev;
> +	struct drm_display_mode adjusted =3D {}, mode;
> +	int ret;
> +
> +	pm_runtime_get_sync(dev->dev);
> +
> +	/* Nothing to adopt unless the bootloader left the raster running. */
> +	if (!(tilcdc_read(dev, LCDC_RASTER_CTRL_REG) & LCDC_RASTER_ENABLE))
> +		goto out;

[Severity: High]
Does checking only LCDC_RASTER_ENABLE allow readout to adopt unsupported
bootloader DMA and raster configurations?

Normal driver operation in set_scanout() and tilcdc_crtc_irq() relies on
invariants established by tilcdc_crtc_enable() and tilcdc_crtc_set_mode():
LCDC_RASTER_MODE set, LCDC_TFT_MODE set with monochrome bits clear,
LCDC_PALETTE_LOAD_MODE(DATA_ONLY), and LCDC_DUAL_FRAME_BUFFER_ENABLE
clear.  If the bootloader left the controller in PALETTE_AND_DATA (the
reset default) or dual-framebuffer ping-pong mode, later non-modeset page
flips either shift scanout by the 32-byte palette header or alternate
every frame between the new FB0 and stale untracked FB1 memory while
halving EOF0 vblank frequency.

Validating those register fields during readout and returning an error
when they do not match lets hw_reset cleanly reset the controller.

[ ... ]

> +	/* Undo tilcdc_crtc_mode_fixup(). */
> +	drm_mode_init(&mode, &adjusted);
> +	mode.hskew =3D 0;
> +	mode.flags &=3D ~(DRM_MODE_FLAG_HSKEW | DRM_MODE_FLAG_NHSYNC |
> +			DRM_MODE_FLAG_PHSYNC);
> +	if (adjusted.flags & DRM_MODE_FLAG_PHSYNC)
> +		mode.flags |=3D DRM_MODE_FLAG_NHSYNC;
> +	drm_mode_set_crtcinfo(&mode, 0);

[Severity: Medium]
Does omitting DRM_MODE_FLAG_PHSYNC here (and DRM_MODE_FLAG_PVSYNC in
tilcdc_crtc_readout_mode()) force a full modeset on the first commit for
positive-sync modes?

drm_atomic_helper_check_modeset() checks drm_mode_equal(), which requires
exact equality of all non-3D flags in drm_mode_match_flags().  Standard
EDID/CEA/DMT modes such as 1920x1080@60 and 1280x720@60 set PHSYNC and/or
PVSYNC, so leaving those flags clear causes mode_changed to be set to
true and triggers a full CRTC disable/enable cycle instead of a seamless
handover.

[ ... ]

> +out:
> +	pm_runtime_put_sync(dev->dev);
> +	return 0;

[Severity: High]
Does pm_runtime_put_sync() here suspend the active LCDC before
tilcdc_crtc_install_state() takes its persistent runtime PM reference?

tilcdc_pdev_probe() drops the usage count to 0 after reading LCDC_PID_REG,
and tilcdc_crtc_readout_state(), tilcdc_plane_atomic_readout_state(), and
tilcdc_encoder_get_current_crtc() each drop it back to 0 again before
tilcdc_crtc_install_state() runs.  Suspending LCDC while
LCDC_RASTER_ENABLE is active gates its clocks and kills or glitches the
bootloader display, defeating flicker-free handover.

Keeping a runtime PM reference held across probe and state readout until
install_state() takes its persistent reference (or no active CRTC is
adopted) avoids suspending an active controller mid-scanout.

[ ... ]

> +static void tilcdc_crtc_install_state(struct drm_crtc *crtc,
> +				      struct drm_crtc_state *crtc_state)
> +{
> +	struct tilcdc_crtc *tilcdc_crtc =3D to_tilcdc_crtc(crtc);
> +	struct drm_display_mode *mode =3D &crtc_state->adjusted_mode;
> +	struct drm_device *dev =3D crtc->dev;
> +	struct tilcdc_drm_private *priv =3D ddev_to_tilcdc_priv(dev);
> +	unsigned long flags;
> +
> +	if (!crtc_state->active)
> +		return;
> +
> +	/*
> +	 * The display is already scanning out the bootloader's image. Do what
> +	 * tilcdc_crtc_enable() and tilcdc_crtc_set_mode() would have done,
> +	 * without touching the raster: take the runtime PM reference that
> +	 * tilcdc_crtc_disable() drops, enable the interrupts and fill in the
> +	 * software state derived from the mode.
> +	 */
> +	pm_runtime_get_sync(dev->dev);
> +
> +	guard(mutex)(&tilcdc_crtc->enable_lock);

[Severity: Medium]
Can the cpufreq notifier race with tilcdc_crtc_install_state() and with
tilcdc_crtc_shutdown() on the probe error path?

tilcdc_pdev_probe() registers the cpufreq notifier before
drm_mode_config_reset() and unregisters it only after
tilcdc_crtc_shutdown() on the stop_poll path:

CPU0                              CPU1
tilcdc_pdev_probe()               cpufreq_transition()
  drm_mode_config_reset()
    /* crtc->state active=3Dtrue */
  drm_dev_register() -> error
  stop_poll:
    tilcdc_crtc_shutdown()
      /* enabled=3Dfalse,
       * state->active still true */
                                    tilcdc_crtc_update_clk()
                                      tilcdc_crtc_is_on() -> true
                                      tilcdc_crtc_set_clk()  <-- reprograms
                                                                 after shut=
down
    tilcdc_irq_uninstall()
    cpufreq_unregister_notifier()

In addition, tilcdc_crtc_install_state() calls pm_runtime_get_sync()
before taking enable_lock and omits the enabled || shutdown check from
tilcdc_crtc_enable(), so a concurrent tilcdc_crtc_update_clk() that
invokes tilcdc_crtc_enable() before install finishes would leak a runtime
PM reference.  Registering the cpufreq notifier after
drm_mode_config_reset(), unregistering it before tilcdc_crtc_shutdown(),
and checking enabled || shutdown under enable_lock before
pm_runtime_get_sync() avoids both races.

> +	tilcdc_crtc->hvtotal_us =3D tilcdc_mode_hvtotal(mode);

[Severity: Low]
Can tilcdc_mode_hvtotal() divide by zero here if mode->clock truncated to
0 in tilcdc_crtc_readout_mode()?

tilcdc_crtc_readout_mode() checks !clkdiv, but never checks !mode->clock
after dividing by 1000.  If degenerate timing registers and a tiny clock
produce clk_rate / clkdiv < 1000, tilcdc_mode_hvtotal() passes 0 as the
divisor to div_u64().

> +	spin_lock_irqsave(&tilcdc_crtc->irq_lock, flags);
> +	tilcdc_crtc->last_vblank =3D ktime_get();
> +	spin_unlock_irqrestore(&tilcdc_crtc->irq_lock, flags);

[Severity: Medium]
Does setting last_vblank to ktime_get() here defeat the vblank safety
threshold in tilcdc_crtc_update_fb()?

Unlike tilcdc_crtc_enable(), where the raster starts from line 0 right
after last_vblank is recorded, an adopted bootloader raster is already
scanning at an unknown scanline.  When the first commit updates the
framebuffer milliseconds later, tilcdc_crtc_update_fb() computes tdiff
from last_vblank + hvtotal_us and can call set_scanout() directly inside
the unsafe EOF0 fetch window instead of deferring via next_fb.

> +	tilcdc_crtc_enable_irqs(dev);

[Severity: Medium]
Can stale bootloader-enabled interrupts remain active, or rev 2 interrupt
delivery stay wedged, when tilcdc_crtc_enable_irqs() is called without a
prior reset?

tilcdc_crtc_enable_irqs() only clears IRQ status and additively enables
UNDERFLOW, FRAME_DONE, and SYNC_LOST.  Any other interrupt left enabled by
the bootloader (such as EOF0, EOF1, PL, or AC_BIAS) stays enabled, and on
rev 2 hardware clearing status without writing 0 to
LCDC_END_OF_INT_IND_REG leaves interrupt delivery masked if the bootloader
left an unacknowledged latched interrupt, causing FRAME_DONE timeouts.

[ ... ]

> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_drv.c b/drivers/gpu/drm/tilcdc=
/tilcdc_drv.c
> index 1d6c9a423a410..3d8e12878f94d 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_drv.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
> @@ -436,6 +446,8 @@ static int tilcdc_pdev_probe(struct platform_device *=
pdev)
> =20
>  stop_poll:
>  	drm_kms_helper_poll_fini(ddev);
> +	/* A CRTC adopted from the bootloader holds a runtime PM reference */
> +	tilcdc_crtc_shutdown(priv->crtc);
>  	tilcdc_irq_uninstall(ddev);

[Severity: Medium]
Can recover_work cause a use-after-free on this probe error path?

Because tilcdc_crtc_install_state() now enables LCDC_SYNC_LOST on rev 2
while the raster is running during probe, tilcdc_crtc_irq() can queue
recover_work onto system_percpu_wq before drm_dev_register() fails:

CPU0                              kworker
tilcdc_pdev_probe()
  drm_mode_config_reset()
    tilcdc_crtc_enable_irqs()
  <hardirq> tilcdc_crtc_irq()
    queue_work(..., &recover_work)
  drm_dev_register() -> error
  stop_poll:
    tilcdc_crtc_shutdown()
    tilcdc_irq_uninstall()
  /* devres frees tilcdc_crtc */
                                  tilcdc_crtc_recover_work()
                                    drm_modeset_lock(&crtc->mutex) <-- UAF

Neither stop_poll nor tilcdc_crtc_destroy() calls
cancel_work_sync(&tilcdc_crtc->recover_work) (tilcdc_crtc_destroy() only
flushes priv->wq).  Canceling recover_work after tilcdc_irq_uninstall()
prevents the use-after-free.

[ ... ]

> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_encoder.c b/drivers/gpu/drm/ti=
lcdc/tilcdc_encoder.c
> index ac4b5beb2dd58..f68900c6f4c06 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_encoder.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_encoder.c
> @@ -5,15 +5,41 @@
> +static struct drm_crtc *
> +tilcdc_encoder_get_current_crtc(struct drm_encoder *encoder)
> +{
> +	struct drm_device *dev =3D encoder->dev;
> +	struct tilcdc_drm_private *priv =3D ddev_to_tilcdc_priv(dev);
> +	u32 ctrl;
> +
> +	pm_runtime_get_sync(dev->dev);
> +	ctrl =3D tilcdc_read(dev, LCDC_RASTER_CTRL_REG);
> +	pm_runtime_put_sync(dev->dev);
> +
> +	return ctrl & LCDC_RASTER_ENABLE ? priv->crtc : NULL;
> +}

[Severity: Medium]
On DA850, does pm_runtime_put_sync() gate off the LCDC LPSC clock domain
mid-scanout?

DA850 attaches the LCDC device to a GENPD_FLAG_PM_CLK power domain
(psc1 16), so dropping usage_count from 1 to 0 synchronously runs
genpd_runtime_suspend() -> pm_clk_suspend() -> davinci_lpsc_clk_disable().
Across tilcdc_pdev_probe(), tilcdc_crtc_readout_state(),
tilcdc_plane_atomic_readout_state(), and
tilcdc_encoder_get_current_crtc(), usage_count drops to 0 four times
before tilcdc_crtc_install_state() takes its persistent reference,
stopping pixel clock and DMA scanout on DA850.

[ ... ]

> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_plane.c b/drivers/gpu/drm/tilc=
dc/tilcdc_plane.c
> index eb0a5562421fd..59ae4e074c74a 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_plane.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_plane.c
> @@ -4,17 +4,150 @@
> +static const struct drm_framebuffer_funcs tilcdc_plane_readout_fb_funcs =
=3D {
> +	.destroy =3D drm_gem_fb_destroy,
> +};

[Severity: Low]
Does omitting .create_handle here break DRM_IOCTL_MODE_GETFB on the
adopted framebuffer?

drm_mode_getfb() returns -ENODEV before filling width, height, depth, bpp,
and pitch whenever fb->funcs->create_handle is NULL, while
drm_mode_getfb2_ioctl() still succeeds because fb->obj[0] is populated.

> +static const struct drm_format_info *
> +tilcdc_plane_readout_format(struct drm_device *dev)
> +{
> +	struct tilcdc_drm_private *priv =3D ddev_to_tilcdc_priv(dev);
> +	u32 ctrl =3D tilcdc_read(dev, LCDC_RASTER_CTRL_REG);
> +	const struct drm_format_info *info;
> +	unsigned int cpp, i;
> +
> +	if (!(ctrl & LCDC_V2_TFT_24BPP_MODE))
> +		cpp =3D 2;
> +	else if (ctrl & LCDC_V2_TFT_24BPP_UNPACK)
> +		cpp =3D 4;
> +	else
> +		cpp =3D 3;

[Severity: Low]
Should LCDC_V2_TFT_24BPP_MODE and LCDC_V2_TFT_24BPP_UNPACK be guarded by
priv->rev =3D=3D 2?

On rev 1, which only supports 16bpp RGB565, a non-zero reserved bit 25
makes this function return NULL and fail readout.  In addition, readout
does not check LCDC_RASTER_MODE or LCDC_TFT_MODE (with monochrome bits
clear), and tilcdc_plane_atomic_readout_state() does not check
crtc_state->active or non-zero w and h before allocating the framebuffer.

[ ... ]

> +	dma_addr =3D tilcdc_read(dev, LCDC_DMA_FB_BASE_ADDR_0_REG);
> +	dma_obj =3D drm_atomic_helper_sro_create_gem_dma_object(dev, dma_addr,
> +							      (size_t)fb->pitches[0] * h);

[Severity: Medium]
Should readout validate dma_addr, LCDC_DMA_FB_CEILING_ADDR_0_REG, and
32-bit address wraparound before wrapping this buffer?

Without checking that dma_addr is non-zero, that the hardware ceiling
covers at least pitches[0] * h bytes, and that dma_addr + size does not
overflow 32 bits, a smaller bootloader buffer or near-4GB address can
wrap out-of-bounds physical memory or wrap the 32-bit ceiling when
set_scanout() later re-programs the adopted framebuffer.

> +	if (IS_ERR(dma_obj)) {
> +		kfree(fb);
> +		ret =3D PTR_ERR(dma_obj);
> +		goto err;
> +	}
> +	fb->obj[0] =3D &dma_obj->base;
> +
> +	ret =3D drm_framebuffer_init(dev, fb, &tilcdc_plane_readout_fb_funcs);

[Severity: Medium]
Does populating fb->obj[0] allow a DRM master to export a GEM handle for
the raw bootloader physical DMA address via DRM_IOCTL_MODE_GETFB2?

When fb->obj[0] is non-NULL, drm_mode_getfb2_ioctl() bypasses the missing
create_handle callback and calls drm_gem_handle_create() for any DRM
master.  Unless drm_atomic_helper_sro_create_gem_dma_object() installs an
obj->funcs->open hook that rejects handle creation, a master client can
pass that handle to DRM_IOCTL_MODE_ADDFB2 to create persistent
framebuffers scanning out that raw physical address indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104053.3457=
080-1-maximpedraza@gmail.com?part=3D2
