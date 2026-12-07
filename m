Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAF2606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BitxSslH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F72310E1F1;
	Mon,  7 Dec 2026 03:58:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F199310E1F1
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:58:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB80A43A13;
 Mon,  7 Dec 2026 03:58:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A62C1F00936;
 Mon,  7 Dec 2026 03:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796615896;
 bh=Vx4Ngtmszi1+t/0T5/2WgJ50qLvuzKXGDtYVlvi8ivw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BitxSslHoUnyCZIoMvt5D374MgQ3IsnwHbTwwZlETn86NbTjf9F5XakUBK8XdStcd
 kHavpZzPhuvj5+7Z5uV7f2Lw2IBEtDXVQAundove98XAYkYpEh4ppepDHMZPmI21bQ
 zhi8IKMlgWtrvTwa39D6xqs5KKWxVmqpyWI67kmR/7WeNMARL07XehqO2aXBI/ASaE
 ggv916JgEfAQYPE6QWk3JShQhJ1JzweGaC1db4XzyxFHPPRZi4RT/cR5ixZxnqCOUM
 TLhYtRKlJYwLHeulpaqsJJVs1nn77SmsSBP+7D2c1ntO5Hv+61Fc+LNhdatW/cGuYF
 +lAgZvxKWj8Ig==
Message-ID: <sashiko-outbox-253251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] drm/fl2000: Add KMS display pipeline
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fl2000-upstream-v3-4-b5988e9788c7@gmail.com>
References: <20261206-fl2000-upstream-v3-0-b5988e9788c7@gmail.com>
 <20261206-fl2000-upstream-v3-4-b5988e9788c7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:58:16 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/fl2000: fl2000_drm_destroy() leaks suspend_state causing
  drm_device cycle
- [Medium] drm/fl2000: fl2000_mode_check() misses sync and vstart
  bitfield bounds
- [Medium] drm/fl2000: fl2000_drm_resume() error return leaks state and
  disables IRQ work
- [Medium] drm/fl2000: default XRGB8888 fbdev fails bandwidth check on
  USB 2.0
- [Medium] drm/fl2000: drm_kms_helper_poll_init() races after
  drm_dev_register()
- [Medium] drm/fl2000: failed suspend leaves output polling active
  across sleep and resume
- [Medium] drm/fl2000: fl2000_drm_resume() leaves active CRTC
  unprogrammed if suspend fails
- [Medium] drm/fl2000: exhaustive PLL divisor scan burns 64-bit
  divisions in mode probing
- [Medium] drm/fl2000: TOCTOU race in fl2000_intr_monitor_connected()
  during VGA sense
- [Medium] drm/fl2000: VGA EDID read omits IT66121 DDC bus release
- [Medium] drm/fl2000: per-clip locking and seq bump in
  fl2000_plane_atomic_update()
- [Medium] drm/fl2000: missing IT66121 TMDS pixel clock limits on HDMI
  path
- [Low] drm/fl2000: offscreen primary plane bypasses USB bandwidth check
--

commit 8b82fa38c44199fcee32a175c22c94bae454a87a
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add KMS display pipeline

This commit wires up the FL2000 DRM/KMS pipeline with a primary plane,
CRTC, HDMI bridge encoder, VGA DAC output, interrupt-driven hotplug
handling, fbdev emulation, and system sleep support.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_drm.c b/drivers/gpu/drm/fl2000=
/fl2000_drm.c
> new file mode 100644
> index 0000000000000..28604a0139ea4
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_drm.c
> @@ -0,0 +1,940 @@

[ ... ]

> +/* Integer division compute of ppm error */
> +static u64 fl2000_pll_ppm_err(u64 clock_mil, u32 vco_clk, u32 divisor)
> +{
> +	u64 pll_clk_mil =3D div_u64((u64)vco_clk * FL2000_PLL_PRECISION, diviso=
r);
> +	u64 pll_clk_err;
> +
> +	/* Not using abs() here to avoid a possible overflow */
> +	if (pll_clk_mil > clock_mil)
> +		pll_clk_err =3D pll_clk_mil - clock_mil;
> +	else
> +		pll_clk_err =3D clock_mil - pll_clk_mil;
> +
> +	return div64_u64(pll_clk_err, div_u64(clock_mil, FL2000_PLL_PRECISION));
> +}
> +
> +static inline u32 fl2000_pll_get_divisor(u64 clock_mil, u32 vco_clk, u64=
 *min_ppm_err)
> +{
> +	static const u32 divisor_arr[] =3D {
> +		2,   4,	  6,   7,   8,	 9,   10,  11,	12,  13,  14,  15,  16,	 17,  18=
,  19,
> +		20,  21,  22,  23,  24,	 25,  26,  27,	28,  29,  30,  31,  32,	 33,  3=
4,  35,
> +		36,  37,  38,  39,  40,	 41,  42,  43,	44,  45,  46,  47,  48,	 49,  5=
0,  51,
> +		52,  53,  54,  55,  56,	 57,  58,  59,	60,  61,  62,  63,  64,	 65,  6=
6,  67,
> +		68,  69,  70,  71,  72,	 73,  74,  75,	76,  77,  78,  79,  80,	 81,  8=
2,  83,
> +		84,  85,  86,  87,  88,	 89,  90,  91,	92,  93,  94,  95,  96,	 97,  9=
8,  99,
> +		100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, =
114, 115,
> +		116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128
> +	};
> +	u32 best_divisor =3D 0;
> +
> +	for (int i =3D 0; i < ARRAY_SIZE(divisor_arr); i++) {
> +		u32 divisor =3D divisor_arr[i];
> +		u64 ppm_err =3D fl2000_pll_ppm_err(clock_mil, vco_clk, divisor);

[Severity: Medium]
Does fl2000_pll_get_divisor() need to scan all 125 divisors with three
64-bit divisions per iteration?

For each valid VCO frequency, fl2000_pll_calc() tries all 125 divisors
without stopping on a 0 ppm match and recomputes
div_u64(clock_mil, FL2000_PLL_PRECISION) inside the inner loop, totaling
78,750 64-bit divisions per fl2000_mode_check() call.  During HDMI probing
under drm->mode_config.mutex, drm_mode_validate_pipeline() invokes both
fl2000_hdmi_encoder_mode_valid() and fl2000_crtc_mode_valid() for each
passing mode, stalling concurrent KMS operations across millions of 64-bit
divisions.

Checking only the two valid divisors bracketing vco_clk / clock_hz,
hoisting clock_hz out of the loop, and returning early on 0 ppm avoids the
scan.

[ ... ]

> +	if (mode->hdisplay > FL2000_MAX_WIDTH || mode->htotal > FL2000_MAX_HTOT=
AL)
> +		return MODE_BAD_HVALUE;
> +
> +	if (mode->vdisplay > FL2000_MAX_HEIGHT || mode->vtotal > FL2000_MAX_VTO=
TAL)
> +		return MODE_BAD_VVALUE;

[Severity: Medium]
Should fl2000_mode_check() also check hsync_width, vsync_width, and vstart
against the narrower timing register bitfields?

fl2000_registers.h defines FL2000_VGA_HSYNC2_HSYNC_WIDTH as 8 bits (max
255), FL2000_VGA_VSYNC2_VSYNC_WIDTH as 3 bits (max 7), and
FL2000_VGA_VSYNC2_START_LATENCY (programmed from timings->vstart) as 10
bits (max 1023).  Without bounds checks here, FIELD_PREP() in
fl2000_set_timings() silently truncates values that exceed those widths.

For example, the standard DMT 848x480@60Hz mode exposed by
fl2000_vga_get_modes() via drm_add_modes_noedid() has vsync_width =3D 8,
which wraps to 0 and programs a broken vertical sync pulse.

[ ... ]

> +	ret =3D drm_atomic_helper_check_plane_state(new_plane_state, new_crtc_s=
tate,
> +						  DRM_PLANE_NO_SCALING, DRM_PLANE_NO_SCALING,
> +						  false, false);
> +	if (ret)
> +		return ret;
> +
> +	if (new_plane_state->visible &&
> +	    !fl2000_link_fits(to_fl2000_device(plane->dev)->usb_dev->speed,
> +			      &new_crtc_state->adjusted_mode,
> +			      fl2000_fb_bytes_pix(new_plane_state->fb)))
> +		return -EINVAL;

[Severity: Low]
Can an offscreen primary plane bypass the fl2000_link_fits() check here?

When new_plane_state->fb is set but the destination rectangle is clipped
completely outside the CRTC viewport, drm_atomic_helper_check_plane_state()
sets visible =3D false and returns 0 early before enforcing !can_position.
fl2000_crtc_mode_set_nofb() still programs the hardware and streams full
frames at fl2000_fb_bytes_pix(fdev->plane.state->fb), which can exceed the
USB link bandwidth.

Checking new_plane_state->fb instead of new_plane_state->visible (or
rejecting !new_plane_state->visible when fb is non-NULL) closes the bypass.

[ ... ]

> +		drm_atomic_for_each_plane_damage(&iter, &damage) {
> +			fl2000_stream_compress(fdev->stream, &shadow_plane_state->data[0],
> +					       drm_gem_is_imported(fb->obj[0]), fb->pitches[0],
> +					       &src, &damage);
> +			damage_px +=3D drm_rect_width(&damage) * drm_rect_height(&damage);
> +		}

[Severity: Medium]
Can calling fl2000_stream_compress() once per damage rectangle cause
mid-commit tearing and defeat the damage_log incremental copy?

fl2000_stream_compress() acquires and releases stream->shadow_lock and
increments stream->shadow_seq once per call, so fl2000_stream_build() can
mutex_trylock(&stream->shadow_lock) between clips of a single atomic commit
and transmit a partially updated frame.

Because stream->render_list rotates FL2000_SB_NUM (6) buffers in FIFO
order and FL2000_DAMAGE_LOG is 16, as few as 3 damage clips per frame make
behind >=3D FL2000_DAMAGE_LOG on every buffer reuse, forcing a full-frame
memcpy() under shadow_lock instead of replaying only damaged lines.

Holding shadow_lock across all clips of a commit prevents tearing, and
recording damage per commit keeps incremental replays working.

[ ... ]

> +static enum drm_mode_status fl2000_hdmi_encoder_mode_valid(struct drm_en=
coder *encoder,
> +							   const struct drm_display_mode *mode)
> +{
> +	struct fl2000_pll pll;
> +	u32 clock;
> +
> +	return fl2000_mode_check(mode, &pll, &clock, FL2000_PPM_ERR_MAX);
> +}

[Severity: Medium]
Should the HDMI path enforce the IT66121 TMDS pixel clock limits?

it66121_bridge_funcs has no .mode_valid callback and does not set
DRM_BRIDGE_OP_HDMI, so fl2000_hdmi_encoder_mode_valid() caps pixel clocks
only at FL2000_MAX_PIXCLOCK (500 MHz) with no lower bound.  In-tree
drivers/gpu/drm/bridge/ite-it66121.c limits the IT66121 to 25 MHz minimum
and 148.5 MHz maximum on a 24-bit bus (and HDMI 1.2 caps single-link TMDS
at 165 MHz).

Modes outside that range such as DMT 1600x1200@75Hz (202.5 MHz) or CEA
720x240@60Hz (13.5 MHz) hit 0 ppm in the PLL and fit SuperSpeed bandwidth,
so they are advertised and accepted on HDMI, driving an out-of-spec clock
into the IT66121 and producing blank output.

[ ... ]

> +void fl2000_drm_destroy(struct fl2000_device *fdev)
> +{
> +	struct drm_device *drm =3D &fdev->drm;
> +
> +	/* No hotplug events for a node that is about to disappear */
> +	fl2000_intr_quiesce(fdev->intr);
> +	drm_kms_helper_poll_fini(drm);
> +
> +	/* Block userspace access and shut down the display pipeline */
> +	drm_dev_unplug(drm);
> +	drm_atomic_helper_shutdown(drm);
> +
> +	/* Already stopped, unless it was left running by a shutdown that faile=
d */
> +	fl2000_stream_disable(fdev->stream);
> +
> +	fl2000_intr_destroy(fdev->intr);
> +}

[Severity: High]
Does fl2000_drm_destroy() leak drm->mode_config.suspend_state and the
entire struct fl2000_device if the adapter is unplugged while suspended?

When a USB device is disconnected during system sleep, usb_resume_both()
skips fl2000_resume() and runs fl2000_disconnect() directly.  The
drm_atomic_commit saved in drm->mode_config.suspend_state holds a
drm_dev_get() reference from drm_atomic_commit_init() that neither
drm_dev_unplug() nor drm_atomic_helper_shutdown() drops.

That reference cycle prevents drm_dev_release() from ever running,
permanently leaking struct fl2000_device, struct fl2000_stream (its
workqueue and streaming buffers), and all framebuffers referenced by
suspend_state.  Putting and clearing drm->mode_config.suspend_state here
breaks the cycle.

[ ... ]

> +	/* Saves the state, turns the outputs off and stops the stream */
> +	ret =3D drm_mode_config_helper_suspend(&fdev->drm);
> +	if (ret) {
> +		drm_err(&fdev->drm, "Cannot save the display state (%d)\n", ret);
> +		fl2000_stream_disable(fdev->stream);
> +	}

[Severity: Medium]
Can a failed drm_mode_config_helper_suspend() leave output_poll_work
running across USB suspend and fl2000_drm_resume()?

On error, drm_mode_config_helper_suspend() rolls back by calling
drm_kms_helper_poll_enable(), assuming the caller will abort suspend.
During system sleep, usb_suspend_both() ignores interface suspend errors
and proceeds anyway, so output_poll_execute() can run while the USB device
is suspending or race with fl2000_drm_resume() resetting the chips and
updating priv->ddc_held without mode_config.mutex.

Re-disabling polling with drm_kms_helper_poll_disable() in the error path
and re-enabling it on resume when suspend_state is NULL avoids the race.

[ ... ]

> +	/* The same order as in fl2000_drm_create() */
> +	ret =3D fl2000_chip_setup(fdev);
> +	if (ret) {
> +		drm_err(&fdev->drm, "Cannot set the chip up after sleep (%d)\n", ret);
> +		return ret;
> +	}

[Severity: Medium]
Does this early return leak drm->mode_config.suspend_state and leave
intr->work permanently disabled after the next suspend?

fl2000_resume() clears devs->suspended before calling fl2000_drm_resume(),
and usb_resume_both() ignores resume errors and keeps the driver bound.
Returning early skips both drm_mode_config_helper_resume() and
fl2000_intr_start().

On the next suspend, drm_mode_config_helper_suspend() overwrites
suspend_state without putting the old commit (creating a drm_dev_get()
reference cycle that leaks fl2000_device on disconnect), and
fl2000_intr_suspend() calls disable_work_sync(&intr->work) a second time,
leaving intr->work with a non-zero disable count even after a later
successful resume.

> +	/* There is nothing to restore if saving the state failed */
> +	if (fdev->drm.mode_config.suspend_state) {
> +		ret =3D drm_mode_config_helper_resume(&fdev->drm);
> +		if (ret)
> +			drm_err(&fdev->drm, "Cannot restore the display after sleep (%d)\n", =
ret);
> +	}

[Severity: Medium]
If drm_mode_config_helper_suspend() failed, does skipping the restore here
leave an active CRTC unprogrammed and the stream stopped?

In that error path, fl2000_drm_suspend() stopped fdev->stream while
leaving DRM software state active and suspend_state NULL, and
fl2000_drm_resume() has just reset both the IT66121 and the FL2000.
Without reprogramming the active pipeline or restarting the stream,
subsequent page flips will not trigger a modeset and the display stays
black until userspace forces a full modeset.

[ ... ]

> +	ret =3D drm_dev_register(drm, 0);
> +	if (ret) {
> +		drm_err(drm, "Cannot register DRM device (%d)\n", ret);
> +		goto err_destroy_intr;
> +	}
> +
> +	/* Without interrupts the connectors are still polled */
> +	fl2000_intr_start(fdev->intr);
> +
> +	/* Polls both connectors: events can be missed, and HDMI has no hot plu=
g of its own */
> +	drm_kms_helper_poll_init(drm);

[Severity: Medium]
Can calling drm_kms_helper_poll_init() after drm_dev_register() race with
userspace probing a connector?

drm_kms_helper_poll_init() writes mode_config.poll_enabled with no lock or
barrier and calls drm_kms_helper_poll_enable() unlocked:

CPU0                              CPU1
fl2000_drm_create()
  drm_dev_register(drm, 0)
                                  GETCONNECTOR ioctl
                                    drm_helper_probe_single_connector_modes=
()
  drm_kms_helper_poll_init(drm)
    INIT_DELAYED_WORK(...)
    poll_enabled =3D true
                                      if (poll_enabled)
                                        mod_delayed_work(..., 0)
                                        drm_kms_helper_poll_enable(dev)
    drm_kms_helper_poll_enable()        <-- data race

On weakly-ordered architectures CPU1 can observe poll_enabled before the
INIT_DELAYED_WORK() stores are visible and queue an uninitialized
delayed_work, and on all architectures the concurrent
drm_kms_helper_poll_enable() calls race on poll_running.  Calling
drm_kms_helper_poll_init() before drm_dev_register() avoids the race.

> +	/*
> +	 * fbdev emulation, so the console can use the display. Last, because it
> +	 * may set a mode right away and the reset above would undo it.
> +	 */
> +	drm_client_setup(drm, NULL);

[Severity: Medium]
Does fbdev emulation fail on USB 2.0 High-Speed connections because it
defaults to XRGB8888?

mode_config->preferred_depth is left at 0 and format is NULL, so
drm_fbdev_client_setup() selects 32-bit XRGB8888 (3 bytes/pixel on the
link).  Even 640x480@60Hz at 3 bytes/pixel needs ~55.2 MB/s, exceeding
FL2000_BULK_BW_HIGH_SPEED (~47.9 MB/s), so fl2000_plane_atomic_check()
rejects the initial fbdev commit with -EINVAL and leaves fbcon unusable
over USB 2.0.

Setting mode_config->preferred_depth =3D 16 (or passing
drm_format_info(DRM_FORMAT_RGB565)) when usb_dev->speed =3D=3D USB_SPEED_HI=
GH
lets fbdev use RGB565.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_interrupt.c b/drivers/gpu/drm/=
fl2000/fl2000_interrupt.c
> new file mode 100644
> index 0000000000000..f7b69a1c38924
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_interrupt.c
> @@ -0,0 +1,241 @@

[ ... ]

> +int fl2000_intr_monitor_connected(struct fl2000_intr *intr)
> +{
> +	u32 status;
> +	int ret;
> +
> +	ret =3D fl2000_intr_read_status(intr, &status);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The read took the events with it: have them reported, and the IT6612=
1 acknowledged,
> +	 * which the interrupt endpoint may never ask for now. Before fl2000_in=
tr_start() the work
> +	 * is disabled and this does nothing; the events wait for it.
> +	 */
> +	if (status & FL2000_SINK_EVENTS)
> +		queue_work(intr->work_queue, &intr->work);
> +
> +	if (fl2000_force_connect_active(intr->regmap))
> +		return 0;
> +
> +	return !!(status & FL2000_VGA_STATUS_MONITOR_STATUS);
> +}

[Severity: Medium]
Is there a TOCTOU race between fl2000_intr_read_status() and
fl2000_force_connect_active() when HDMI is disabled?

fl2000_hdmi_encoder_atomic_disable() clears FORCE_VGA_CONNECT from
drm_atomic_helper_commit_tail() without holding mode_config.mutex, so it
can run concurrently with fl2000_vga_sense():

CPU0                              CPU1
fl2000_vga_sense()
  fl2000_intr_monitor_connected()
    fl2000_intr_read_status()
      (sees forced MONITOR_STATUS)
                                  fl2000_hdmi_encoder_atomic_disable()
                                    fl2000_force_connect(..., false)
    fl2000_force_connect_active()
      returns false
    returns 1
  it66121_hpd_connected() -> 0
  returns connected               <-- phantom VGA monitor

Because the forced MONITOR_STATUS bit was read before FORCE_VGA_CONNECT
was cleared, fl2000_vga_sense() reports a phantom VGA monitor until the
next poll cycle.  Serializing fl2000_force_connect() against the status
and force-connect reads closes the window.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_vga.c b/drivers/gpu/drm/fl2000=
/fl2000_vga.c
> new file mode 100644
> index 0000000000000..01e77d11cf033
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_vga.c
> @@ -0,0 +1,223 @@

[ ... ]

> +/* The EDID is read through the FL2000 I2C engine */
> +static int fl2000_vga_get_modes(struct drm_connector *connector)
> +{
> +	struct fl2000_vga *vga =3D to_fl2000_vga(connector);
> +	const struct drm_edid *drm_edid;
> +	int count =3D 0, idx;
> +
> +	if (!drm_dev_enter(connector->dev, &idx))
> +		return 0;
> +
> +	drm_edid =3D drm_edid_read_custom(connector, fl2000_vga_read_block, vga=
);
> +	drm_edid_connector_update(connector, drm_edid);

[Severity: Medium]
Can VGA EDID reading fail when no HDMI monitor has been probed since attach
or system resume?

Both it66121_bridge_attach() and it66121_resume() call it66121_init_chip(),
which sets priv->ddc_held =3D true because the IT66121 HDCP engine holds the
shared DDC bus after reset.  it66121_release_ddc() is only called from
it66121_bridge_edid_read(), which is never invoked while HDMI HPD is low.

With only a VGA monitor attached, fl2000_vga_get_modes() reads the shared
DDC bus while the IT66121 still holds it, causing the EDID read to fail
and fall back to the generic no-EDID modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fl2000-ups=
tream-v3-0-b5988e9788c7@gmail.com?part=3D4
