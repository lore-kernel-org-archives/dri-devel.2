Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9435C606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9sqNq+R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02B0D10E998;
	Fri, 18 Dec 2026 09:33:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A627F113504
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BB6CD6022C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:33:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591B71F000D9;
 Fri, 18 Dec 2026 09:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586382;
 bh=Pw9lbnz6hlAs5/U03G95RUOhqc6xPCsZEtkw2bRSmks=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A9sqNq+RNpLvZ0cTJqZ4W1TrwZ5JHQkxvDskww9xSybOJq3j0nGvmAYeUVXgjBcOI
 1ilay19YfxPRyDX+H7vWY81jw3xgqfjdSHHKXGwBDZnQVeTqNw9hWe4smULKw3zEBk
 AxF0Kkhmzlpx1egVHs4WxX9EBMWwEbosUXMMg24w/TmGdPeQo5B6WQURblMQKVFq5V
 xVRQy03BLFrp4gPKEh93B/vCyn6bzk79YUwZhMcLfkn7DTDhQAF1/x3a+L5WyIxUII
 egTn05IQInitMfjBHvyCLv6/MHr8QTiz8p83varcc2BQj72t237KLl8bF6joval0nP
 ANXM/OfiKbxPg==
Message-ID: <sashiko-outbox-277181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 21/29] drm/tidss: crtc: Implement hardware state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-21-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-21-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:33:01 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/tidss: shadow GAMMAENABLE latched with uninitialized LUT
  after takeover
- [Medium] drm/tidss: missing dispc_vp_mode_valid() check in
  tidss_crtc_readout_state()
- [Medium] drm/tidss: exact bus_flags comparison in
  tidss_crtc_compare_state()
- [Medium] drm/tidss: missing CTM and gamma_lut readout in
  tidss_crtc_readout_state()
- [Medium] drm/tidss: mode flags and clock snapping cause false SRO
  comparisons
- [Medium] drm/tidss: tidss_crtc_install_state() leaves VP enabled on
  error
- [Medium] drm/tidss: leak of runtime PM and vp_clk refs on
  tidss_probe() failure
- [Medium] drm/tidss: runtime suspend gates fclk with unmasked IRQs
  after install error
- [Medium] drm/tidss: WARN_ON on GFP_KERNEL_ACCOUNT OOM in
  tidss_crtc_readout_state()
- [Medium] drm/tidss: runtime PM autosuspend window between CRTC readout
  and install
- [Low] drm/tidss: commit message contradicts tidss_crtc_compare_state()
  check
- [Low] drm/tidss: unused linux/clk.h include and redundant mode setup
  in CRTC readout
--

commit ccbe9681b470ce9a0f5566c2076b4de957ea49ff
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: crtc: Implement hardware state readout

This commit implements the DRM atomic state readout, install, and compare
hooks for tidss CRTCs so firmware-enabled video ports can be taken over
without an initial modeset.

> Finally, implement tidss_crtc_compare_state(), that checks the bus
> format and bus flags on top of the generic CRTC comparison, unless both
> states are inactive since the bus configuration isn't read out from a
> disabled pipeline.

[Severity: Low]
This says "unless both states are inactive", whereas
tidss_crtc_compare_state() skips the bus checks whenever either state is
inactive (!expected->active || !actual->active).  The code matches what
drm_atomic_helper_crtc_compare_state() already reports, so the commit
message should say "unless either state is inactive".

> diff --git a/drivers/gpu/drm/tidss/tidss_crtc.c b/drivers/gpu/drm/tidss/t=
idss_crtc.c
> index d2664bda53a99..d0ae9a5760ea8 100644
> --- a/drivers/gpu/drm/tidss/tidss_crtc.c
> +++ b/drivers/gpu/drm/tidss/tidss_crtc.c
> @@ -4,8 +4,12 @@
>   * Author: Tomi Valkeinen <tomi.valkeinen@ti.com>
>   */
> =20
> +#include <linux/clk.h>
> +
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
> +#include <drm/drm_atomic_uapi.h>

[Severity: Low]
Is linux/clk.h needed in tidss_crtc.c?  Nothing in this file references
struct clk or any clk_* helper.

In addition, tidss_crtc_readout_state() calls drm_atomic_set_mode_for_crtc()
before dispc_vp_get_bus_format() succeeds, even though
drm_atomic_helper_sro_crtc_fill_modes() already populates mode and mode_blob
from adjusted_mode when mode_blob is NULL.  Leaving that to the helper would
also drop the drm/drm_atomic_uapi.h include.

[ ... ]

> @@ -372,6 +376,135 @@ static struct drm_crtc_state *tidss_crtc_create_sta=
te(struct drm_crtc *crtc)
>  	return &tstate->base;
>  }
> =20
> +static int tidss_crtc_readout_state(struct drm_crtc *crtc,
> +				    struct drm_atomic_sro_state *state,
> +				    struct drm_crtc_state *crtc_state)
> +{

[ ... ]

> +	ret =3D dispc_vp_readout_mode(dispc, tcrtc->hw_videoport, &mode);
> +	if (ret)
> +		goto err_runtime_put;

[Severity: Medium]
Should tidss_crtc_readout_state() validate the read-out mode with
dispc_vp_mode_valid()?

If firmware leaves a video port running with a mode that hardware allows but
tidss rejects (such as an odd hdisplay or a mode exceeding
memory_bandwidth_limit), readout installs an unusable CRTC state instead of
returning a negative error and falling back to normal initialization.  Every
subsequent non-modeset atomic commit on that CRTC then fails
tidss_crtc_atomic_check() with -EINVAL until a full modeset replaces the
mode.

[Severity: Medium]
Can dispc_vp_readout_mode() cause false state-comparison failures or -EINVAL
readout aborts after valid blocking atomic commits?

STATE_CHECK_DISPLAY_MODE requires exact clock and non-3D flag equality via
drm_mode_match(), but dispc_vp_prepare() treats omitted sync polarity flags
as positive sync while dispc_vp_readout_mode() always sets
DRM_MODE_FLAG_PHSYNC and DRM_MODE_FLAG_PVSYNC when IVS/IHS are 0.  In
addition, dispc_vp_readout_mode() derives mode->clock solely from
drm_atomic_helper_sro_find_refresh_rate_with_tolerance(), which snaps to
30/50/60 Hz and returns 0 (-EINVAL) for valid modes outside 5% of those
rates (such as 24, 25, 75, or 120 Hz) or mismatches modes whose nominal
clock differs from the snapped rate.

> +	ret =3D drm_atomic_set_mode_for_crtc(&tstate->base, &mode);
> +	if (WARN_ON(ret))
> +		goto err_runtime_put;

[Severity: Medium]
Can WARN_ON(ret) be triggered by a legitimate -ENOMEM from
drm_atomic_set_mode_for_crtc()?

Blocking non-cursor atomic commits run readout synchronously in the caller's
context, where drm_property_create_blob() allocates with GFP_KERNEL_ACCOUNT.
A DRM master under a tight memory cgroup limit can hit -ENOMEM here and
trigger a kernel warning (or panic when panic_on_warn is enabled); returning
ret without WARN_ON(), or letting drm_atomic_helper_sro_crtc_fill_modes()
create the blob, avoids that.

> +	drm_mode_copy(&tstate->base.adjusted_mode, &mode);
> +
> +	tstate->bus_flags =3D dispc_vp_get_bus_flags(dispc, tcrtc->hw_videoport=
);
> +	ret =3D dispc_vp_get_bus_format(dispc, tcrtc->hw_videoport,
> +				      &tstate->bus_format);
> +	if (ret)
> +		goto err_runtime_put;

[Severity: Medium]
Does tidss_crtc_readout_state() miss reading out or rejecting CTM and
gamma_lut state?

Every tidss SoC enables both properties via drm_crtc_enable_color_mgmt(),
and tidss_crtc_compare_state() calls drm_atomic_helper_crtc_compare_state(),
which checks both blobs via STATE_CHECK_PROPERTY_BLOB.  Because readout
leaves ctm and gamma_lut NULL, any blocking commit that sets either property
triggers a state-comparison mismatch; during boot takeover, a firmware color
transform also remains active in hardware while KMS reports none because
dispc_vp_set_color_mgmt() skips reprogramming on non-modeset commits.

> +out:
> +	tidss_runtime_put(tidss);
> +	return 0;

[Severity: Medium]
Can runtime PM autosuspend power down DSS between tidss_crtc_readout_state()
and tidss_crtc_install_state()?

tidss_probe() enables runtime PM with a 1000 ms autosuspend delay before
calling drm_mode_config_create_initial_state() without holding an outer
runtime PM reference.  Dropping the reference here arms autosuspend while
plane, connector, and downstream I2C/AUX bridge readouts still run; if those
exceed 1000 ms, dispc_runtime_suspend() disables fclk and lets the power
domain reset the running video port before tidss_crtc_install_state()
installs crtc_state->active =3D true over a dead pipeline.

[ ... ]

> +static void tidss_crtc_install_state(struct drm_crtc *crtc,
> +				     struct drm_crtc_state *crtc_state)
> +{

[ ... ]

> +	ret =3D tidss_runtime_get(tidss);
> +	if (ret < 0)
> +		goto err_inactive;
> +
> +	ret =3D dispc_vp_enable_clk(tidss->dispc, tcrtc->hw_videoport);
> +	if (ret !=3D 0) {
> +		tidss_runtime_put(tidss);
> +		goto err_inactive;
> +	}

[Severity: Medium]
If tidss_probe() fails after drm_mode_config_create_initial_state() takes
over an active video port, are these runtime PM, vp_clk, and vblank
references leaked?

Failure in drm_dev_register() or aperture_remove_all_conflicting_devices()
unwinds through err_drm_dev_unreg / err_irq_uninstall without calling
drm_atomic_helper_shutdown().  Because tidss_crtc_atomic_disable() never
runs on that error path, dispc->vp_clk[hw_videoport] stays prepared/enabled,
runtime PM usage_count stays elevated across pm_runtime_disable(), and the
video port remains running.

> +	dispc_vp_set_dpi_output(tidss->dispc, tcrtc->hw_videoport,
> +				tcrtc->dpi_output);
> +
> +	/* Turn vertical blanking interrupt reporting on. */
> +	drm_crtc_vblank_on(crtc);

[Severity: High]
Will the first non-modeset commit after boot takeover latch shadow
GAMMAENABLE=3D1 against an uninitialized gamma LUT SRAM?

When tidss_crtc_readout_state() resumes DISPC, dispc_vp_init() writes
DISPC_VP_CONFIG_GAMMAENABLE_MASK =3D 1 for all video ports, including active
ones.  Fastboot skips tidss_crtc_atomic_enable(), tidss_crtc_install_state()
never loads the default identity gamma table or clears GAMMAENABLE, and on
the first page flip dispc_vp_set_color_mgmt() returns early because
color_mgmt_changed and newmodeset are both false, so dispc_vp_go() latches
GAMMAENABLE=3D1 with uninitialized LUT SRAM, corrupting or blacking out the
display.

> +err_inactive:
> +	/*
> +	 * This hook can't fail. Without the references taken above, a
> +	 * later tidss_crtc_atomic_disable() would release references
> +	 * it doesn't hold, so install the CRTC as inactive instead:
> +	 * the next modeset will fully program the video port.
> +	 */
> +	drm_warn(ddev, "[CRTC:%d:%s] Couldn't take over the video port: %d\n",
> +		 crtc->base.id, crtc->name, ret);
> +	crtc_state->active =3D false;
> +}

[Severity: Medium]
Does marking crtc_state->active =3D false without disabling the hardware vi=
deo
port and overlay layers desynchronize KMS from hardware?

Because old_state->active is false, crtc_needs_disable() skips
tidss_crtc_atomic_disable() and DRM_PLANE_COMMIT_ACTIVE_ONLY skips
tidss_plane_atomic_disable() on subsequent disable/shutdown commits, leaving
the video port and overlays running.  On a later enable/modeset commit,
tidss_crtc_atomic_enable() also reprograms a still-enabled video port
without a 0-to-1 ENABLE transition while tidss_crtc_atomic_flush() skips
dispc_vp_go().  On the dispc_vp_enable_clk() error path, runtime PM is
already held so the overlay layers and video port can be disabled before
tidss_runtime_put().

[Severity: Medium]
After err_inactive drops runtime PM while leaving the hardware video port
running, can dispc_runtime_suspend() gate dispc->fclk with DISPC interrupts
still unmasked?

tidss_irq_resume() unmasks SYNC_LOST, FRAME_DONE, and FIFO_UNDERFLOW during
readout, and dispc_runtime_suspend() disables dispc->fclk without masking
IRQs or calling synchronize_irq():

kworker (autosuspend)             <hardirq>
dispc_runtime_suspend()
  clk_disable_unprepare(fclk)
                                  tidss_irq_handler()
                                    dispc_read_and_clear_irqstatus()
                                      <-- unclocked DISPC MMIO

Once the 1000 ms autosuspend timer fires with no other active CRTC, gating
fclk under a running video port can itself trigger SYNC_LOST or
FIFO_UNDERFLOW and cause unclocked MMIO accesses (bus faults or hangs on TI
K3 SoCs).

> +static bool tidss_crtc_compare_state(struct drm_crtc *crtc,
> +				     struct drm_printer *p,
> +				     struct drm_crtc_state *expected,
> +				     struct drm_crtc_state *actual)
> +{

[ ... ]

> +	STATE_CHECK_U32_X(ret, p, crtc->name, t_expected, t_actual, bus_format);
> +	STATE_CHECK_U32_X(ret, p, crtc->name, t_expected, t_actual, bus_flags);

[Severity: Medium]
Will an exact u32 comparison of bus_flags produce false-positive mismatches
on existing tidss bridges and panels?

tidss_bridge_atomic_check() copies bridge or display_info bus_flags verbatim
into tcrtc_state->bus_flags, while dispc_vp_prepare() maps them lossily onto
three DISPC_VP_POL_FREQ bits (defaulting omitted pairs to 0, ignoring other
DRM_BUS_FLAG_* bits, and forcing DE_HIGH on AM65x OLDI) and
dispc_vp_get_bus_flags() always populates all three pairs.  For example,
ti-tfp410 omits DRM_BUS_FLAG_SYNC_DRIVE_* and tidss_oldi leaves DE polarity
unset when the panel omits it, so every blocking commit on those pipelines
will report a bus_flags mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D21
