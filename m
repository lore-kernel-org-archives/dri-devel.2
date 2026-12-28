Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B76606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAni5QH1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1DB610E757;
	Mon, 28 Dec 2026 17:06:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E014310E757
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:06:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9CBC942A55;
 Mon, 28 Dec 2026 17:06:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9121F000D9;
 Mon, 28 Dec 2026 17:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798477602;
 bh=zqRO6WDkeVFdE7dbfPzowVm15b42baE4yh5lgraIvPU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bAni5QH1HL9SwkKg5Bp8+wclFJcUyX8yKQBVrxwj20MmMALlYQG1Oj2z+fCidbrhe
 AIjY+7FQ+Xm04/WMg2YYorVj5prhuJBqc3D9IJ61dZHMYPftgaaNn+kTD/wl5BE9GV
 IgIhPIOfoMpVsI90Z24EtmNGNwA1Ge9v/ZiqUCGiJD1TGiHFLN4I6D8Xaq1z0xSDhD
 3myanHTpgrjo9ldz5Ojak6DQaPnvamu3gx7TPM2fJNgr2gQ3YpRRAk17DL5V7QZ40B
 acSLsaqObkipJ8yOZO+Mu0fPhiuU+6Uma7OpQ5+P/xnYrdDv5aY+MMwNxqi+wiVFwp
 TF7DUJ7UGlfGQ==
Message-ID: <sashiko-outbox-290649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] drm/fl2000: Add KMS display pipeline
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-fl2000-upstream-v4-4-57ea7be1f93f@gmail.com>
References: <20261228-fl2000-upstream-v4-0-57ea7be1f93f@gmail.com>
 <20261228-fl2000-upstream-v4-4-57ea7be1f93f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:06:42 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/fl2000: fl2000_drm_destroy() poll teardown races with
  connector probes
- [High] drm/fl2000: unaligned fb->offsets[0] causes WC OOB read on
  plane update
- [Medium] drm/fl2000: fl2000_drm_create() ignores initial state
  allocation failure
- [Medium] drm/fl2000: fl2000_drm_reset_crtc() skips mode reprogramming
  on resume
- [Medium] drm/fl2000: fl2000_mode_check() accepts unsupported interlace
  and 3D modes
- [Medium] drm/fl2000: unclamped loop in fl2000_pll_get_divisor() stalls
  on low clocks
- [Medium] drm/fl2000: ABA race with force_connect in
  fl2000_intr_monitor_connected()
--

commit 29d8e0e3727068a0f001cd31dd4f2eddad1290d1
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add KMS display pipeline

This commit adds the DRM/KMS display pipeline for the Fresco Logic FL2000
USB display driver, including the primary plane, CRTC, HDMI bridge and VGA
outputs, interrupt handling, and suspend/resume support.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_drm.c b/drivers/gpu/drm/fl2000=
/fl2000_drm.c
> new file mode 100644
> index 0000000000000..4830406d21786
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_drm.c

[ ... ]

> +static u32 fl2000_pll_get_divisor(u64 clock_mil, u32 clock_hz, u32 vco_c=
lk, u64 *min_ppm_err)
> +{
> +	u32 ideal =3D vco_clk / clock_hz;
> +	u32 below =3D ideal, above =3D ideal + 1;
> +	u32 best_divisor =3D 0;
> +
> +	while (below >=3D 2 && !fl2000_pll_divisor_valid(below))
> +		below--;

[Severity: Medium]
Can this loop stall the CPU when userspace passes a very low pixel clock?

fl2000_mode_check() enforces no lower clock bound, so a 1 kHz mode from
userspace (the minimum drm_mode_validate_basic() allows) drives ideal up to
1,000,000 across all 210 VCO frequencies in fl2000_pll_calc().  Because
below is not clamped to 128, a single mode validation call executes ~91
million loop iterations while holding DRM modeset locks.  Clamping below to
min(ideal, 128U) (or rejecting clocks below the PLL minimum in
fl2000_mode_check()) avoids the stall.

[ ... ]

> +static enum drm_mode_status fl2000_mode_check(const struct drm_display_m=
ode *mode,
> +					      struct fl2000_pll *pll, u32 *clock, u64 max_ppm)
> +{
> +	/*
> +	 * The core checks only the modes it probes against mode_config's limit=
s. A mode set by
> +	 * userspace gets here as it is, and the stream sizes its buffers from =
it: a mode the
> +	 * primary plane does not even cover could make that size overflow.
> +	 */
> +	if (mode->hdisplay > FL2000_MAX_WIDTH || mode->htotal > FL2000_MAX_HTOT=
AL)
> +		return MODE_BAD_HVALUE;

[Severity: Medium]
Should fl2000_mode_check() reject interlaced, doublescan, and 3D stereo
modes?

Connector flags only filter probed modes, not custom modes supplied by
userspace.  fl2000_set_timings() only handles progressive timings, and for a
3D stereo mode such as DRM_MODE_FLAG_3D_FRAME_PACKING,
drm_atomic_helper_check_plane_state() requires a doubled plane height while
fl2000_crtc_mode_set_nofb() sizes the stream from undoubled mode->vdisplay,
causing fl2000_stream_compress() to silently drop every frame update.

[ ... ]

> +		drm_atomic_for_each_plane_damage(&iter, &damage) {
> +			fl2000_stream_compress(fdev->stream, &shadow_plane_state->data[0],
> +					       drm_gem_is_imported(fb->obj[0]), fb->pitches[0],
> +					       &src, &damage);
> +			damage_px +=3D drm_rect_width(&damage) * drm_rect_height(&damage);
> +		}

[Severity: High]
Can an unaligned fb->offsets[0] on an imported dma-buf trigger an
out-of-bounds read in fl2000_read_span()?

drm_gem_fb_vmap() advances shadow_plane_state->data[0] by fb->offsets[0],
which is not required to be 16-byte or page aligned:

drivers/gpu/drm/fl2000/fl2000_streaming.c:fl2000_read_span() {
	...
	addr =3D src.is_iomem ? (__force uintptr_t)src.vaddr_iomem : (uintptr_t)sr=
c.vaddr;
	skew =3D (addr + offset) & 15;
	if (skew > offset)
		skew =3D 0;

	iosys_map_incr(&src, offset - skew);
	drm_memcpy_from_wc(&dst, &src, ALIGN(len + skew, 16));
	...
}

For a 1-page imported BO with a 1x1 XRGB8888 framebuffer at offsets[0] =3D
4092, offset is 0 so skew > offset clamps skew to 0 while ALIGN(4, 16)
still reads 16 bytes from bo_vaddr + 4092, faulting past the end of the BO
into the guard page while holding stream->shadow_lock and modeset locks.
Passing &shadow_plane_state->map[0] with fb->offsets[0] folded into the
offset (or not rounding len up when skew is clamped) avoids the overrun.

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

[Severity: High]
Can a concurrent connector probe re-arm output_poll_work after
drm_kms_helper_poll_fini() cancels it, leading to a use-after-free?

drm_kms_helper_poll_fini() runs before drm_dev_unplug() without holding
mode_config.mutex, and clears poll_running before poll_enabled:

CPU0                              CPU1
fl2000_drm_destroy()              drm_mode_getconnector()
  drm_kms_helper_poll_fini()        drm_helper_probe_single_connector_modes=
()
    drm_kms_helper_poll_disable()
      cancel_delayed_work_sync()
      poll_running =3D false
                                      if (poll_enabled)
                                        drm_kms_helper_poll_enable()
                                          mod_delayed_work(output_poll_work)
    poll_enabled =3D false
  drm_dev_unplug()
... last DRM fd closes ...
  drm_dev_release() -> kfree(fdev)
                                  output_poll_work fires  <-- use-after-free

Because fl2000_drm_create() uses unmanaged drm_kms_helper_poll_init(),
nothing cancels output_poll_work again on final release.  Using
drmm_kms_helper_poll_init() and calling only drm_kms_helper_poll_disable()
on unplug guarantees output_poll_work is torn down once drm->ref hits zero.

[ ... ]

> +/* The outputs are on, but the chips lost the mode: set it again */
> +static int fl2000_drm_reset_crtc(struct fl2000_device *fdev)
> +{
> +	struct drm_device *drm =3D &fdev->drm;
> +	struct drm_modeset_acquire_ctx ctx;
> +	int ret;
> +
> +	DRM_MODESET_LOCK_ALL_BEGIN(drm, ctx, 0, ret);
> +	ret =3D drm_atomic_helper_reset_crtc(&fdev->crtc, &ctx);
> +	DRM_MODESET_LOCK_ALL_END(drm, ctx, ret);
> +
> +	return ret;
> +}

[Severity: Medium]
Will drm_atomic_helper_reset_crtc() actually reprogram the FL2000 mode on
the fallback resume path?

drm_atomic_helper_reset_crtc() sets only crtc_state->connectors_changed =3D
true and leaves mode_changed false, so
drm_atomic_helper_commit_crtc_set_mode() skips fl2000_crtc_mode_set_nofb().
After fl2000_chip_setup() resets the chip in fl2000_drm_resume(),
fl2000_program_mode() never runs before the CRTC and HDMI bridge are
re-enabled, leaving the display without a programmed clock or timings until
userspace triggers a new modeset.

[ ... ]

> +	drm_mode_config_reset(drm);

[Severity: Medium]
Should this call drm_mode_config_create_initial_state(drm) and check its
return value?

drm_mode_config_reset() ignores -ENOMEM from the atomic_create_state
callbacks, which would leave plane->state, crtc->state, or
connector->state NULL while fl2000_drm_create() continues to register the
device and run drm_client_setup().

> diff --git a/drivers/gpu/drm/fl2000/fl2000_interrupt.c b/drivers/gpu/drm/=
fl2000/fl2000_interrupt.c
> new file mode 100644
> index 0000000000000..bb4fe8f8a40c7
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_interrupt.c

[ ... ]

> +	forced =3D fl2000_force_connect_active(intr->regmap);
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
> +	if (forced || fl2000_force_connect_active(intr->regmap))
> +		return 0;
> +
> +	return !!(status & FL2000_VGA_STATUS_MONITOR_STATUS);

[Severity: Medium]
Can an ABA transition on force_connect slip past this double check and
report a phantom VGA monitor?

fl2000_hdmi_encoder_force_connect() toggles FORCE_VGA_CONNECT from atomic
commits without sharing a lock with fl2000_intr_monitor_connected():

CPU0                              CPU1
fl2000_intr_monitor_connected()
  forced =3D false
                                  fl2000_hdmi_encoder_atomic_enable()
                                    fl2000_force_connect(..., true)
  fl2000_intr_read_status()
    /* reads forced MONITOR_STATUS */
                                  fl2000_hdmi_encoder_atomic_disable()
                                    fl2000_force_connect(..., false)
  fl2000_force_connect_active()
    /* false again; returns 1 */  <-- false VGA connect

In addition, fl2000_force_connect_active() collapses negative regmap errors
into false, which can likewise misreport a forced read as a connected VGA
monitor.  Serializing force_connect with fl2000_intr_monitor_connected()
(or using a generation counter) and propagating read errors avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-fl2000-ups=
tream-v4-0-57ea7be1f93f@gmail.com?part=3D4
