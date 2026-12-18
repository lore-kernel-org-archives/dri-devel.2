Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E53D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz/DUHph
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F5CA1124EC;
	Fri, 18 Dec 2026 09:39:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19F251124EC
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:39:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6383C61CA8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0BA1F000DB;
 Fri, 18 Dec 2026 09:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586754;
 bh=c0eXPMiYV7NSTDdUmFBWInXGOA5U1y5H/jN5alKrIE8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Oz/DUHph+aVhAmH3ciQ9Tzq51wCl/9qmqH096A44Mq0qXd0Y08TiN1l9Us53CU1iQ
 aNlCr1kp1+v/8GaFCNWHnvaxJFWU5gfU3zWIrZT/xsuZxl8S9J+GHfUwBFaFOhr6v5
 MzP6HmJtvu8mWpLU+yrgbnq6iyxFsXFJq17U9Wks3wiQRG1ps1fQeBy+MN3jLk3Crx
 4Vig7bPAiTEiDbPPycCl68pX5ucWh1Rqi2ph1iPvkzCbFtH1HT097yMugT396+NTWs
 DRTBxFvG6ZPXD/EnBeslgRcGtGTCpPWdl2I5n61OJbd5x1V7P2IDeXzBCspBt/FpRk
 5BHal1E3IhNZQ==
Message-ID: <sashiko-outbox-277195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 23/29] drm/tidss: kms: Hook up hardware state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-23-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-23-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:39:13 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/tidss: dispc_initial_config() corrupts live display during
  SRO readout
- [Medium] drm/tidss: tidss_crtc_readout_state() omits ctm and gamma_lut
  readout
- [Medium] drm/tidss: tidss_crtc_install_state() leaves active VP
  enabled on error
- [Medium] drm/tidss: exact bus_flags compare mismatches
  dispc_vp_get_bus_flags()
- [Medium] drm/tidss: tidss_crtc_readout_state() omits ctm and gamma_lut
  readout
- [Medium] drm/tidss: dispc_vp_readout_mode() snaps clocks and fails
  non-standard rates
- [Medium] drm/tidss: tidss_irq_handler() races with K3
  dispc_softreset() and early probe
- [Medium] drm/tidss: leak PM, clock, and vblank refs on tidss_probe()
  error after SRO
- [Low] drm/tidss: dispc_vp_get_bus_flags() ignores DISPC_VP_POL_FREQ
  ONOFF bit
--

commit 151a414e2aafe8859c41735b202ff7c49765c85a
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: kms: Hook up hardware state readout

This commit opts tidss into the DRM atomic hardware state readout
infrastructure by setting drm_mode_config_funcs.atomic_sro_readout_state
and drm_mode_config_helper_funcs.atomic_sro_{build,install}_state to the
standard helpers.

> diff --git a/drivers/gpu/drm/tidss/tidss_kms.c b/drivers/gpu/drm/tidss/ti=
dss_kms.c
> index 3c652ada45d47..e227788490914 100644
> --- a/drivers/gpu/drm/tidss/tidss_kms.c
> +++ b/drivers/gpu/drm/tidss/tidss_kms.c

[ ... ]

> @@ -64,7 +65,9 @@ static void tidss_atomic_commit_tail(struct drm_atomic_=
commit *old_state)
>  }
> =20
>  static const struct drm_mode_config_helper_funcs mode_config_helper_func=
s =3D {
> -	.atomic_commit_tail =3D tidss_atomic_commit_tail,
> +	.atomic_commit_tail	=3D tidss_atomic_commit_tail,
> +	.atomic_sro_build_state =3D drm_atomic_helper_sro_build_state,

[Severity: Medium]
Does tidss_crtc_readout_state() miss reading back the CRTC ctm and gamma_lut
state?

tidss_crtc_create() enables both CTM and gamma_lut properties on all tidss
SoCs, and tidss_crtc_compare_state() delegates to
drm_atomic_helper_crtc_compare_state(), which compares both blobs via
STATE_CHECK_PROPERTY_BLOB().  Because tidss_crtc_readout_state() leaves
crtc_state->ctm and crtc_state->gamma_lut as NULL, any blocking atomic
commit setting either property fails post-commit state comparison with
mismatch warnings, and firmware-programmed color state is lost on initial
readout.

> +	.atomic_sro_install_state =3D drm_atomic_helper_sro_install_state,
>  };

[Severity: Medium]
Can tidss_crtc_install_state() leave a firmware-enabled video port active in
hardware while marking the CRTC inactive in software?

If dispc_vp_enable_clk() fails while taking over an active video port,
tidss_crtc_install_state() jumps to err_inactive and clears
crtc_state->active without disabling the video port or overlay layers.  On
the next modeset enabling that CRTC, crtc_needs_disable() sees
old_state->active =3D=3D false and skips tidss_crtc_atomic_disable(), so
tidss_crtc_atomic_enable() reprograms pixel clock and timings while
DISPC_VP_CONTROL.ENABLE is still set.

[Severity: Medium]
Does tidss_probe() leak the runtime PM reference, VP clock, and vblank state
acquired by tidss_crtc_install_state() if a later probe step fails?

When drm_mode_config_create_initial_state() installs an active CRTC,
tidss_crtc_install_state() calls tidss_runtime_get(),
dispc_vp_enable_clk(), and drm_crtc_vblank_on(), which are only released by
tidss_crtc_atomic_disable().  If drm_dev_register() or
aperture_remove_all_conflicting_devices() then fails, the error unwind in
tidss_probe() jumps to tidss_irq_uninstall() without calling
drm_atomic_helper_shutdown(), leaking those references and leaving the video
port running.

[ ... ]

> @@ -133,6 +136,7 @@ static const struct drm_mode_config_funcs mode_config=
_funcs =3D {
>  	.fb_create =3D drm_gem_fb_create,
>  	.atomic_check =3D tidss_atomic_check,
>  	.atomic_commit =3D drm_atomic_helper_commit,
> +	.atomic_sro_readout_state =3D drm_atomic_helper_sro_readout_state,

[Severity: High]
Will dispc_initial_config() corrupt a live firmware-initialized display
during state readout?

Because pm_runtime_enable() leaves the device runtime-suspended during
tidss_probe(), the first tidss_runtime_get() in tidss_crtc_readout_state()
runs dispc_runtime_resume() -> dispc_initial_config() before readout
completes.  dispc_vp_init() unconditionally sets
DISPC_VP_CONFIG.GAMMAENABLE on every VP without ensuring the gamma LUT SRAM
is programmed; on the first non-modeset page flip after takeover,
dispc_vp_set_color_mgmt() returns early and dispc_vp_go() latches
GAMMAENABLE=3D1 against an uninitialized LUT, blanking or corrupting the
output.

dispc_initial_config() also unconditionally runs dispc_plane_init() on
active firmware planes and overwrites DISPC_CONNECTIONS on J721E.

[Severity: Medium]
Will the exact 32-bit comparison on bus_flags in tidss_crtc_compare_state()
and tidss_bridge_funcs mismatch dispc_vp_get_bus_flags()?

dispc_vp_prepare() only programs three binary polarity bits in
DISPC_VP_POL_FREQ (and forces IEO to 0 on AM65x OLDI), whereas
dispc_vp_get_bus_flags() unconditionally synthesizes all three polarity
pairs.  On a pipeline whose bridge or panel omits a polarity flag (such as
tidss_oldi when the panel omits DE polarity), exact comparison in
tidss_crtc_compare_state() and drm_atomic_helper_bridge_compare_state()
emits false mismatch warnings on every blocking commit.

[Severity: Medium]
Will post-commit state comparison in drm_atomic_sro_readout_and_compare()
always report a mismatch when userspace sets CRTC CTM or GAMMA_LUT?

tidss_crtc_compare_state() calls drm_atomic_helper_crtc_compare_state(),
which checks expected->ctm and expected->gamma_lut against actual via
STATE_CHECK_PROPERTY_BLOB().  Since tidss_crtc_readout_state() never
populates ctm or gamma_lut on the read-out state, any blocking commit with
color management enabled triggers drm_warn() mismatch splats.

[Severity: Medium]
Can dispc_vp_readout_mode() reject valid refresh rates or snap the pixel
clock to a different nominal rate and fail post-commit comparison?

dispc_vp_readout_mode() calls
drm_atomic_helper_sro_find_refresh_rate_with_tolerance() with a 5%
tolerance, which only checks {29.97, 30, 50, 59.94, 60} Hz.  Valid modes
outside 5% of those rates (such as 24 or 75 Hz) fail readout with -EINVAL,
and any downward PLL rounding over 0.05% on a 60 Hz mode snaps mode->clock
to 59.94 Hz, causing exact KHZ2PICOS comparison in drm_mode_match_clock() to
report a mismatch on every blocking commit.

[Severity: Low]
Does dispc_vp_get_bus_flags() need to check DISPC_VP_POL_FREQ_ONOFF_MASK
before decoding DISPC_VP_POL_FREQ_RF_MASK?

dispc_vp_prepare() always sets ONOFF so hardware uses the RF bit, but if
boot firmware left ONOFF at its reset default of 0, sync drive polarity
follows IPC rather than RF and initial readout can report the wrong
DRM_BUS_FLAG_SYNC_DRIVE_* flag.

>  	.hw_reset =3D tidss_hw_reset,
>  };

[Severity: Medium]
Can tidss_irq_handler() race with K3 dispc_softreset() or fire while DISPC
is still runtime-suspended during probe?

tidss_probe() registers tidss_irq_handler() via tidss_irq_install() before
hardware reset or initial state creation.  If
drm_mode_config_create_initial_state() falls back to tidss_hw_reset() ->
dispc_reset_hw(), tidss_runtime_get() unmasks DISPC interrupts via
tidss_irq_resume() right before dispc_softreset() asserts soft reset and
polls DSS_SYSSTATUS without masking IRQs or holding tidss->irq_lock:

CPU0                                    CPU1 (<hardirq>)
tidss_hw_reset()
  dispc_reset_hw()
    tidss_runtime_get()
      dispc_runtime_resume()
        tidss_irq_resume()
    dispc_softreset()
      REG_FLD_MOD(..., SOFTRESET)
      readl_poll_timeout(...)
                                        tidss_irq_handler()
                                          dispc_read_and_clear_irqstatus()
                                            <-- MMIO during soft reset

Similarly, if firmware left a DISPC interrupt active at boot,
tidss_irq_handler() can touch DISPC registers before dispc_runtime_resume()
enables fclk.  Either case risks bus aborts or corrupted reset completion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D23
