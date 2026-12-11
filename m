Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A214F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKRawe+K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19D1510EA0E;
	Fri, 11 Dec 2026 20:20:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDCEC10EA0E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:20:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 97A0844905
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:20:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66EA41F01562;
 Fri, 11 Dec 2026 20:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797020428;
 bh=AvCreG1eE2+wT0CG1HlNiIXOpzF+foItdJX+MXNrP4g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UKRawe+K/YQLr6TWXnSjISsGAqZI1513Tf3yE8B2OsFUONzZaNF42Yv577USJxszB
 so06oPhEpZM2J62a6GwqWMIurSx5wnHsdmPE8fKPf8L4iikhsFnjo2fFeq6f0MTxTl
 JSt6MODQqzwSbfkvyETr+Cp7e+dwODVBSSlU/axO0ybyY4LJozI/2LroghmzSuu1Dp
 /0vvMIod1tELaYPiPDe8ifoUT0CBWTkivvrWpU2oezHyGEcEsViI4rvqtGXSY+MJzt
 XZGj/FE2P7Amn8TAMqabvuc7tPoOvkY3wm0WTnUCY+GJeQnowgLMYbF4mcZx3N8hGT
 m47zJYCsOZnzQ==
Message-ID: <sashiko-outbox-264515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 21/30] drm/tidss: crtc: Implement hardware state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-21-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-21-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:20:27 +0000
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
- [High] drm/tidss: GAMMAENABLE latched with uninitialized LUT after
  CRTC takeover
- [Medium] drm/tidss: unchecked tidss_runtime_get() in
  tidss_crtc_readout_state()
- [Medium] drm/tidss: exact bus_flags check in
  tidss_crtc_compare_state()
- [Medium] drm/tidss: missing CTM and gamma_lut readout in
  tidss_crtc_readout_state()
- [Medium] drm/tidss: leak of PM and vp_clk refs on tidss_probe()
  failure
- [Medium] drm/tidss: runtime PM autosuspend window between CRTC readout
  and install
- [Medium] drm/tidss: tidss_crtc_install_state() leaves VP enabled on
  clock error
- [Low] drm/tidss: tidss_crtc_compare_state() compares bus state with
  inactive CRTC
--

commit fe8c32bfbd7c5d9057599578b9799b74368f288a
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: crtc: Implement hardware state readout

This commit implements the hardware state readout, installation, and
comparison hooks for tidss CRTCs so firmware-enabled video ports can be
taken over without a modeset.

> diff --git a/drivers/gpu/drm/tidss/tidss_crtc.c b/drivers/gpu/drm/tidss/t=
idss_crtc.c
> index d2664bda53a99..c72194e93bde1 100644
> --- a/drivers/gpu/drm/tidss/tidss_crtc.c
> +++ b/drivers/gpu/drm/tidss/tidss_crtc.c

[ ... ]

> @@ -372,6 +376,131 @@ static struct drm_crtc_state *tidss_crtc_create_sta=
te(struct drm_crtc *crtc)
>  	return &tstate->base;
>  }
> =20
> +static int tidss_crtc_readout_state(struct drm_crtc *crtc,
> +				    struct drm_atomic_sro_state *state,
> +				    struct drm_crtc_state *crtc_state)
> +{
> +	struct drm_device *ddev =3D crtc->dev;
> +	struct tidss_device *tidss =3D to_tidss(ddev);
> +	struct dispc_device *dispc =3D tidss->dispc;
> +	struct tidss_crtc_state *tstate =3D to_tidss_crtc_state(crtc_state);
> +	struct tidss_crtc *tcrtc =3D
> +		to_tidss_crtc(crtc);
> +	struct drm_display_mode mode =3D {};
> +	int ret;
> +
> +	tidss_runtime_get(tidss);
> +
> +	if (!dispc_vp_is_enabled(dispc, tcrtc->hw_videoport))
> +		goto out;

[Severity: Medium]
Should the return value of tidss_runtime_get() be checked here?

tidss_runtime_get() wraps pm_runtime_resume_and_get(), which drops the
usage reference on failure.  Continuing on a negative return reads DISPC
registers while the DSS power domain and fclk are off, and the
unconditional tidss_runtime_put() on exit underflows the runtime PM usage
count.

[ ... ]

> +	tstate->bus_flags =3D dispc_vp_get_bus_flags(dispc, tcrtc->hw_videoport=
);
> +	ret =3D dispc_vp_get_bus_format(dispc, tcrtc->hw_videoport,
> +				      &tstate->bus_format);
> +	if (ret)
> +		goto err_runtime_put;

[Severity: Medium]
Does tidss_crtc_readout_state() need to read out or reject active CTM and
gamma_lut state?

tidss_crtc_create() enables CTM and gamma_lut on all tidss CRTCs, and
tidss_crtc_compare_state() calls drm_atomic_helper_crtc_compare_state(),
which checks both blobs.  Leaving them NULL here causes post-commit state
verification to fail whenever userspace sets CTM or gamma_lut on a
blocking commit.  If firmware left color management enabled at boot, a
subsequent non-modeset commit also skips dispc_vp_set_color_mgmt(),
leaving the firmware transform active in hardware while KMS reports none.

[ ... ]

> +out:
> +	tidss_runtime_put(tidss);
> +	return 0;

[Severity: Medium]
Can runtime PM autosuspend power down DSS between tidss_crtc_readout_state()
and tidss_crtc_install_state()?

tidss_probe() enables runtime PM autosuspend (1000 ms) before calling
drm_mode_config_create_initial_state() with no outer runtime PM reference
held.  If plane, connector, or bridge readout (for example slow or timing
out I2C transfers) exceeds the delay, DSS can suspend before install runs:

tidss_probe()                       kworker (autosuspend)
tidss_crtc_readout_state()
  tidss_runtime_get() (usage 0->1)
  ...
  tidss_runtime_put() (usage 1->0)
/* plane/connector/bridge readout */
                                    dispc_runtime_suspend()
                                      /* disables fclk/DSS */ <-- resets VP
tidss_crtc_install_state()
  tidss_runtime_get()
  /* installs active on dead VP */

Holding a runtime PM reference across drm_mode_config_create_initial_state()
would close this window.

[ ... ]

> +static void tidss_crtc_install_state(struct drm_crtc *crtc,
> +				     struct drm_crtc_state *crtc_state)
> +{
> +	struct tidss_crtc *tcrtc =3D to_tidss_crtc(crtc);
> +	struct drm_device *ddev =3D crtc->dev;
> +	struct tidss_device *tidss =3D to_tidss(ddev);
> +	int ret;
> +
> +	/*
> +	 * The video port wasn't enabled in hardware: nothing to take
> +	 * over for it, and enabling the clock and the vblank reporting
> +	 * would leak their reference for a CRTC that no disable will
> +	 * ever release.
> +	 */
> +	if (!crtc_state->active)
> +		return;
> +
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
Can these runtime PM and vp_clk references leak if tidss_probe() fails
after drm_mode_config_create_initial_state()?

If drm_dev_register() or aperture_remove_all_conflicting_devices() fails,
tidss_probe() unwinds through err_drm_dev_unreg / err_irq_uninstall
without calling drm_atomic_helper_shutdown().  That skips
tidss_crtc_atomic_disable(), leaking the runtime PM usage count and
vp_clk enable/prepare count (devm_clk_get() only calls clk_put()) and
leaving vblank enabled and the video port running.

> +	/*
> +	 * dispc_vp_unprepare() only clears DPIENABLE for video ports
> +	 * that dispc_vp_setup() flagged as DPI outputs, which hasn't
> +	 * run for a video port enabled before the driver probed.
> +	 */
> +	dispc_vp_set_dpi_output(tidss->dispc, tcrtc->hw_videoport,
> +				tcrtc->dpi_output);
> +
> +	/* Turn vertical blanking interrupt reporting on. */
> +	drm_crtc_vblank_on(crtc);
> +
> +	return;

[Severity: High]
Will the first non-modeset pageflip latch DISPC_VP_CONFIG.GAMMAENABLE
against an uninitialized gamma LUT?

tidss_runtime_get() during readout runs dispc_runtime_resume() ->
dispc_vp_init(), which unconditionally sets shadow GAMMAENABLE =3D 1 for
all video ports.  Since fastboot skips tidss_crtc_atomic_enable() and
tidss_crtc_install_state() does not program the default identity LUT, the
first pageflip hits tidss_crtc_atomic_flush() -> dispc_vp_set_color_mgmt()
with color_mgmt_changed and newmodeset both false, returns early without
calling dispc_vp_set_gamma(), and latches GAMMAENABLE via dispc_vp_go(),
blacking out or corrupting the display.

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
When dispc_vp_enable_clk() fails, doesn't this leave the video port
enabled in hardware while KMS treats the CRTC as inactive?

Because crtc->state->active is false, crtc_needs_disable() skips
tidss_crtc_atomic_disable() on later commits.  A subsequent modeset then
reprograms live timing, polarity, and OLDI registers in
tidss_crtc_atomic_enable() while DISPC_VP_CONTROL.ENABLE is still 1, and
disable or shutdown commits leave the video port and planes active.
Since tidss_runtime_get() is already held on the clock error path,
disabling the overlay layers and video port before tidss_runtime_put()
would keep hardware and KMS state in sync.

> +static bool tidss_crtc_compare_state(struct drm_crtc *crtc,
> +				     struct drm_printer *p,
> +				     struct drm_crtc_state *expected,
> +				     struct drm_crtc_state *actual)
> +{
> +	struct tidss_crtc_state *t_expected =3D to_tidss_crtc_state(expected);
> +	struct tidss_crtc_state *t_actual =3D to_tidss_crtc_state(actual);
> +	bool ret =3D drm_atomic_helper_crtc_compare_state(crtc, p, expected, ac=
tual);
> +
> +	/*
> +	 * Both inactive: the bus configuration wasn't read out from the
> +	 * disabled pipeline, and the committed one is stale anyway.
> +	 */
> +	if (!expected->active && !actual->active)
> +		return ret;

[Severity: Low]
Should this guard be (!expected->active || !actual->active) instead?

When only one state is inactive, drm_atomic_helper_crtc_compare_state()
has already returned false, and falling through compares bus_format and
bus_flags against zeroed readout or stale committed values, logging
spurious mismatch errors.

> +	STATE_CHECK_U32_X(ret, p, crtc->name, t_expected, t_actual, bus_format);
> +	STATE_CHECK_U32_X(ret, p, crtc->name, t_expected, t_actual, bus_flags);

[Severity: Medium]
Can this raw u32 comparison of bus_flags produce false-positive mismatches
on bridges or panels that omit optional polarity flags?

dispc_vp_get_bus_flags() always populates all three polarity pairs
(PIXDATA_DRIVE_*, DE_*, SYNC_DRIVE_*), while tidss_bridge_atomic_check()
copies the downstream bridge or display_info flags verbatim without
filling defaults, masking unsupported bits, or reflecting that
dispc_vp_prepare() forces DE_HIGH on AM65x OLDI.  Bridges such as
ti-tfp410 omit DRM_BUS_FLAG_SYNC_DRIVE_* (and tidss_oldi leaves DE unset
when the panel omits it), so every blocking atomic commit will report a
bus_flags mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D21
