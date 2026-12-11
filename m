Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12CE606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rnpictnu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4536310E9DE;
	Fri, 11 Dec 2026 20:51:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0A7F10EA7A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:51:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6CAE940D9C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:51:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2811F01562;
 Fri, 11 Dec 2026 20:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797022307;
 bh=NFuIHW4gBSG6Cn4PGJPDWWAQDPNxj9XJOabUfv5gkZA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RnpictnuRxeiu6Bkm8CYSHCOPeLrViE6HD07d7KjeevXbNFL23lIgU2Sc7sXiN2Mj
 0do7x+NAFXI0DwntXRpEqAYJWAwd+4xQkYul0KUsbnNO2c4mGQKqIDY7vyOUeBfj/v
 Zi9I4L7fQilIynGZMNsjfng6rTbsmSDaVU6GTGl6AMdTvYIcImFXUkdU0Z+jn26JsL
 jkRtDLKx63PAMXRxdVt4aZALi5K/+Ft+rTLx/mc7Ioh4/qMOI02+k909kmo5bJw36J
 /ODm1liKZixxO5Ds0pJQcZLlkqKcp3HID9nOHNnp22LkuOv0R/1MQtjks/UWWyTZec
 clybTY9S7JLUQ==
Message-ID: <sashiko-outbox-264583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 23/30] drm/tidss: kms: Hook up hardware state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-23-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-23-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:51:46 +0000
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
- [High] drm/tidss: dispc_initial_config() corrupts live display during
  SRO readout
- [Medium] drm/tidss: unchecked tidss_runtime_get() in
  tidss_crtc_readout_state()
- [Medium] drm/tidss: bus_flags readout and exact compare mismatch in
  SRO
- [Medium] drm/tidss: tidss_crtc_readout_state() omits ctm and gamma_lut
  readout
- [Medium] drm/tidss: IRQ handler races with K3 dispc_softreset() and
  early probe
- [Medium] drm/tidss: leak PM, clock, and vblank refs on tidss_probe()
  error after SRO
- [Medium] drm/tidss: tidss_crtc_install_state() leaves active VP
  enabled on error
- [Low] drm/tidss: unused drm_atomic_state_readout.h include in
  tidss_kms.c
--

commit 055b737c20c6827860730f1d72483ae768097b34
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: kms: Hook up hardware state readout

This commit wires up the DRM atomic state readout helper callbacks in
tidss's mode_config_funcs and mode_config_helper_funcs so the KMS core
invokes the driver's per-object hardware state readout hooks.

> diff --git a/drivers/gpu/drm/tidss/tidss_kms.c b/drivers/gpu/drm/tidss/ti=
dss_kms.c
> index fd7bb2c88931d..32e11e36627db 100644
> --- a/drivers/gpu/drm/tidss/tidss_kms.c
> +++ b/drivers/gpu/drm/tidss/tidss_kms.c
> @@ -6,6 +6,8 @@
> =20
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout.h>
> +#include <drm/drm_atomic_state_readout_helper.h>

[Severity: Low]
Is <drm/drm_atomic_state_readout.h> needed here?  All three helpers
referenced in tidss_kms.c are declared in
<drm/drm_atomic_state_readout_helper.h>.

[ ... ]

> @@ -64,7 +66,9 @@ static void tidss_atomic_commit_tail(struct drm_atomic_=
commit *old_state)
>  }
> =20
>  static const struct drm_mode_config_helper_funcs mode_config_helper_func=
s =3D {
> -	.atomic_commit_tail =3D tidss_atomic_commit_tail,
> +	.atomic_commit_tail	=3D tidss_atomic_commit_tail,
> +	.atomic_sro_build_state =3D drm_atomic_helper_sro_build_state,

[Severity: High]
Can dispc_initial_config() corrupt a firmware-enabled display when state
readout triggers the first runtime PM resume?

During tidss_probe(), tidss_crtc_readout_state() calls
tidss_runtime_get() while the device is still RPM_SUSPENDED, running
dispc_runtime_resume() -> dispc_initial_config() before readout.  Inside
dispc_vp_init(), GAMMAENABLE is set unconditionally even on active VPs:

drivers/gpu/drm/tidss/tidss_dispc.c:dispc_vp_init() {
    ...
	for (i =3D 0; i < dispc->feat->num_vps; i++) {
		/* Enable the gamma Shadow bit-field for all VPs*/
		VP_REG_FLD_MOD(dispc, i, DISPC_VP_CONFIG, 1,
			       DISPC_VP_CONFIG_GAMMAENABLE_MASK);
    ...
}

Because tidss_crtc_install_state() does not program a default linear
gamma table, the first non-modeset page flip returns early from
dispc_vp_set_color_mgmt() and dispc_vp_go() latches GAMMAENABLE with an
uninitialized gamma LUT, blanking or corrupting the output.

dispc_initial_config() also rewrites live plane FIFO/preload registers
via dispc_plane_init() and overwrites DISPC_CONNECTIONS on J721E before
readout finishes.

[Severity: Medium]
Does tidss_crtc_readout_state() miss an error check on
tidss_runtime_get()?

tidss_runtime_get() calls pm_runtime_resume_and_get(), which drops the
runtime PM reference on error.  Without checking the return value,
tidss_crtc_readout_state() still reads DISPC registers while the
controller may be suspended and then calls tidss_runtime_put() on exit,
underflowing the runtime PM usage count.

[Severity: Medium]
Will exact bus_flags comparison cause false state-readout mismatches on
pipelines that omit optional flags or use AM65x OLDI?

dispc_vp_prepare() only programs IEO, IPC, and RF (forcing ieo=3Dfalse on
AM65x OLDI), whereas dispc_vp_get_bus_flags() unconditionally populates
all three polarity flag pairs.

Both tidss_crtc_compare_state() and the bridge state comparison check
exact equality, so a pipeline whose panel or bridge omits optional DE or
sync flags, or sets DRM_BUS_FLAG_DE_LOW on AM65x OLDI, will hit
drm_warn() mismatches on every blocking atomic commit.

dispc_vp_get_bus_flags() also decodes DISPC_VP_POL_FREQ_RF_MASK without
checking DISPC_VP_POL_FREQ_ONOFF_MASK, which misreads sync polarity on
firmware-configured VPs where ONOFF is 0.

[Severity: Medium]
Does tidss_crtc_readout_state() leave ctm and gamma_lut unset during
readout?

tidss_crtc_create() enables both CTM and gamma_lut on all supported TI
DSS variants, and drm_atomic_helper_crtc_compare_state() checks both
blobs.  Any blocking atomic commit that programs a CTM or gamma LUT will
compare against NULL readout blobs and trigger drm_warn() mismatches.

> +	.atomic_sro_install_state =3D drm_atomic_helper_sro_install_state,
>  };

[Severity: Medium]
Does tidss_probe() leak runtime PM, VP clock, and vblank state if probe
fails after drm_mode_config_create_initial_state()?

When state readout installs an active CRTC, tidss_crtc_install_state()
takes a runtime PM reference, enables the VP pixel clock, and calls
drm_crtc_vblank_on(), all of which are only released by
tidss_crtc_atomic_disable().

If drm_dev_register() or aperture_remove_all_conflicting_devices()
fails, tidss_probe() jumps to err_drm_dev_unreg or err_irq_uninstall
without calling drm_atomic_helper_shutdown(ddev), leaking those
references and leaving the hardware VP enabled.

[Severity: Medium]
Does tidss_crtc_install_state() leave the hardware video port enabled
when err_inactive clears crtc_state->active?

If dispc_vp_enable_clk() fails (even though tidss_runtime_get()
succeeded and DISPC registers are accessible), tidss_crtc_install_state()
drops runtime PM and sets crtc_state->active =3D false without disabling
the hardware VP.

On the next modeset enabling that CRTC, crtc_needs_disable() returns
false and skips tidss_crtc_atomic_disable(), so
tidss_crtc_atomic_enable() changes the pixel clock rate and reprograms
VP timings and polarities while DISPC_VP_CONTROL.ENABLE is still set.

[ ... ]

> @@ -133,6 +137,7 @@ static const struct drm_mode_config_funcs mode_config=
_funcs =3D {
>  	.fb_create =3D drm_gem_fb_create,
>  	.atomic_check =3D tidss_atomic_check,
>  	.atomic_commit =3D drm_atomic_helper_commit,
> +	.atomic_sro_readout_state =3D drm_atomic_helper_sro_readout_state,
>  	.hw_reset =3D tidss_hw_reset,
>  };

[Severity: Medium]
Can tidss_irq_handler() race with K3 dispc_softreset() during
drm_mode_config_create_initial_state()?

tidss_probe() installs the IRQ handler before initial state creation.
If drm_mode_config_create_initial_state() falls back to dispc_reset_hw(),
tidss_runtime_get() unmasks IRQs via tidss_irq_resume() right before
dispc_softreset() resets the DISPC without masking IRQs or irq_lock:

tidss_probe()
  tidss_irq_install()
  drm_mode_config_create_initial_state()
    tidss_hw_reset() -> dispc_reset_hw()
      tidss_runtime_get() -> tidss_irq_resume()
      dispc_softreset()
        REG_FLD_MOD(dispc, DSS_SYSCONFIG, 1, ...)
        <hardirq>
          tidss_irq_handler()
            dispc_read_and_clear_irqstatus()  <-- MMIO during soft reset
        readl_poll_timeout(..., DSS_SYSSTATUS, ...)

On K3 SoCs, concurrent MMIO accesses from tidss_irq_handler() during the
5 ms soft-reset window risk bus aborts or failed reset completion.  If
firmware left a DISPC IRQ active, the handler can also fire right after
tidss_irq_install() before dispc_runtime_resume() enables fclk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D23
