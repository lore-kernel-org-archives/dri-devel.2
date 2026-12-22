Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57D1606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxRsJrN1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 109F310E577;
	Tue, 22 Dec 2026 18:53:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB6A310E403;
 Tue, 22 Dec 2026 18:53:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86AF443E0D;
 Tue, 22 Dec 2026 18:53:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F231F000D9;
 Tue, 22 Dec 2026 18:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965595;
 bh=LkFscp8p1KCGAc/PIAOGgBonR8zUS0EQpBXx4eClCuI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HxRsJrN1Q4gX7l8wny28LjUSHReggRhYmWpjBD3XtuNRcheusZAlVgH9/phw8dPVZ
 ijhHH5rdDPETuExWOGiK7yJAfxmToMPrp3TgKc1gTmto3MdeNVNdHE2M4UMjeat0PA
 yYWBLhZ19yED14yDomJTztfJwpEloP0Mxxf28zStWLGIV9BSmcc5q7TthmC4lWZRPT
 3QkCnwtfQ+zzl3YW0CsoOkJsKvZBP62kMJRIf4D7CWcaUS7k1OhCEFM/vARxzr6IfP
 FAk4vyEeGmjPM2BxqMnROJ7dgLsX8egUg6RxeOP4UydSUCc3ipASF/lP/NuxfvrTwB
 Tvsop3yu1660g==
Message-ID: <sashiko-outbox-284851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/20] drm/i915/alpm: Replace is_edp() with
 alpm_is_possible()
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-18-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-18-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:53:14 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/i915/alpm: PORT_ALPM_* macros compute invalid MMIO offsets
  for TC ports
- [Medium] drm/i915/alpm: intel_alpm_lobf_disable() uses new_crtc_state
- [Medium] drm/i915/alpm: intel_alpm_is_possible() ignores
  transparent-mode LTTPRs
- [Medium] drm/i915/alpm: sink_alpm_error never reset on external DP
  hot-unplug
- [Medium] drm/i915/alpm: intel_alpm_is_possible() allows AUX-wake ALPM
  on external DP
- [Low] drm/i915/alpm: redundant DPCD check in
  intel_alpm_lobf_compute_config()
- [Low] drm/i915/alpm: missing LTTPR rev check before
  DP_LTTPR_ALPM_CAPABILITIES
--

commit 9d80424d45272b24268e86dc02045416706e63bc
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Replace is_edp() with alpm_is_possible()

This commit adds intel_alpm_is_possible() to check sink, LTTPR, and
platform ALPM capabilities, and replaces the eDP-only guards in the LOBF
compute, enable, and disable paths.

> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/=
i915/display/intel_alpm.c
> index c60fdc05983c2..a2a6b55dc1d53 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -101,6 +101,32 @@ void intel_alpm_init(struct intel_dp *intel_dp)
>  	intel_dp->alpm.transcoder =3D INVALID_TRANSCODER;
>  }
> =20
> +bool intel_alpm_is_possible(struct intel_dp *intel_dp,
> +			    const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display =3D to_intel_display(intel_dp);
> +	u8 lttpr_alpm_caps;
> +
> +	if (!(intel_dp->alpm_dpcd & (DP_ALPM_CAP | DP_ALPM_AUX_LESS_CAP)))
> +		return false;

[Severity: Medium]
Can intel_alpm_is_possible() allow AUX-wake ALPM on an external DP sink?

In DP 2.1, external DP only supports AUX-less ALPM (DP_ALPM_AUX_LESS_CAP),
while DP_ALPM_CAP is eDP AUX-wake ALPM.  If an external DP sink advertises
DP_ALPM_CAP without DP_ALPM_AUX_LESS_CAP and no LTTPRs are present,
intel_alpm_is_possible() returns true and intel_alpm_lobf_enable()
programs unsupported AUX-wake ALPM/LOBF on both the sink and transcoder.

Requiring intel_alpm_aux_less_wake_supported(intel_dp) when
!intel_dp_is_edp(intel_dp) would prevent this.

> +
> +	/* DP2.1 ALPM is not supported on UHBR (128b/132b) link rates on NVL. */
> +	if (DISPLAY_VER(display) =3D=3D 35 && !intel_dp_is_edp(intel_dp) &&
> +	    intel_dp_is_uhbr(crtc_state))
> +		return false;
> +
> +	if (drm_dp_lttpr_count(intel_dp->lttpr_common_caps) <=3D 0)
> +		return true;

[Severity: Medium]
Does returning true for drm_dp_lttpr_count() <=3D 0 bypass LTTPR validation
when LTTPRs operate in transparent mode or return an error?

When intel_dp_init_lttpr_phys() falls back to transparent mode or detects
more than 8 LTTPRs, intel_dp_reset_lttpr_count() zeroes
DP_PHY_REPEATER_CNT while leaving intel_dp_lttpr_transparent_mode_enabled()
true.  intel_alpm_is_possible() then treats the link as having no LTTPRs,
skipping DP_LTTPR_AUX_LESS_ALPM_SUPPORTED and causing lnl_alpm_configure()
to program ALPM_CTL2_NUMBER_OF_LTTPR(0) and wrong wake timings.

Checking intel_dp_lttpr_transparent_mode_enabled() and rejecting negative
drm_dp_lttpr_count() values would avoid enabling ALPM on unsupported LTTPR
topologies.

> +
> +	/* With LTTPRs only AUX-less ALPM is possible and LTTPRs must support i=
t */
> +	lttpr_alpm_caps =3D
> +		intel_dp->lttpr_common_caps[DP_LTTPR_ALPM_CAPABILITIES -
> +					    DP_LT_TUNABLE_PHY_REPEATER_FIELD_DATA_STRUCTURE_REV];
> +
> +	return intel_alpm_aux_less_wake_supported(intel_dp) &&
> +	       lttpr_alpm_caps & DP_LTTPR_AUX_LESS_ALPM_SUPPORTED;
> +}

[Severity: Low]
Should intel_alpm_is_possible() verify intel_dp->lttpr_common_caps[0] >=3D
0x20 before reading DP_LTTPR_ALPM_CAPABILITIES?

DP_LTTPR_ALPM_CAPABILITIES (0xf0009) was added in DP 2.1, while
intel_dp_read_lttpr_common_caps() accepts rev 0x14 LTTPRs.  A non-compliant
rev 0x14 LTTPR with bit 0 set in that reserved byte would be treated as
supporting AUX-less ALPM even though intel_dp_update_lttpr_count() skips
programming DP_TOTAL_LTTPR_CNT when lttpr_common_caps[0] < 0x20.

[ ... ]

> @@ -543,7 +569,7 @@ void intel_alpm_lobf_compute_config(struct intel_dp *=
intel_dp,
>  	if (intel_dp->alpm.sink_alpm_error)
>  		return;
> =20
> -	if (!intel_dp_is_edp(intel_dp))
> +	if (!intel_alpm_is_possible(intel_dp, crtc_state))
>  		return;
> =20
>  	if (DISPLAY_VER(display) < 20)

[Severity: High]
Do PORT_ALPM_CTL() and PORT_ALPM_LFPS_CTL() compute invalid MMIO offsets
for PORT_TC1..PORT_TC4 now that LOBF is enabled on external DP ports?

On display version >=3D 20, per-port PICA registers place PORT_TC1..PORT_TC4
at 0x16f200..0x16f800 before PORT_A (0x16fa00) and PORT_B (0x16fc00), as in
__xe2lpd_port_idx().  In drivers/gpu/drm/i915/display/intel_psr_regs.h,
PORT_ALPM_CTL() and PORT_ALPM_LFPS_CTL() use _MMIO_PORT() from 0x16fa2c /
0x16fa30, which evaluates to 0x17002c..0x170630 for PORT_TC1..PORT_TC4.

When intel_alpm_port_configure() runs on an external Type-C DP port on NVL,
it performs unclaimed MMIO writes past the PICA port block and leaves the
real AUX-less ALPM and LFPS timing registers unprogrammed.

[Severity: Medium]
Is intel_dp->alpm.sink_alpm_error ever cleared when an external DP monitor
is unplugged?

intel_dp_short_pulse() latches sink_alpm_error =3D true whenever
intel_alpm_get_error() sees a lock timeout or an AUX read error on
DP_RECEIVER_ALPM_STATUS.  On disconnect, intel_dp_detect() resets alpm_dpcd
and alpm_usb4_cl1_exit_time, but leaves sink_alpm_error set, permanently
disabling LOBF for any monitor later connected to that port until driver
reload.

[Severity: Low]
Further down in intel_alpm_lobf_compute_config(), the check for
intel_alpm_aux_wake_supported(intel_dp) ||
intel_alpm_aux_less_wake_supported(intel_dp) is now redundant because
intel_alpm_is_possible() already checks DP_ALPM_CAP |
DP_ALPM_AUX_LESS_CAP.  Can that duplicate check be dropped?

[ ... ]

> @@ -835,7 +861,12 @@ void intel_alpm_lobf_disable(const struct intel_crtc=
_state *new_crtc_state)
> =20
>  		intel_dp =3D enc_to_intel_dp(encoder);
> =20
> -		if (!intel_dp_is_edp(intel_dp))
> +		/*
> +		 * alpm.lock is initialized only if the source supports ALPM.
> +		 * Don't check sink ALPM caps here, they are reset on disconnect
> +		 * before LOBF is disabled.
> +		 */
> +		if (!intel_alpm_source_supported(intel_dp))
>  			continue;
> =20
>  		mutex_lock(&intel_dp->alpm.lock);

[Severity: Medium]
Does keeping new_crtc_state in intel_alpm_lobf_disable() leave ALPM_CTL
enabled on CRTC disable and race with intel_alpm_disable() on DP-to-DP
modesets?

intel_pre_plane_update() passes new_crtc_state to
intel_alpm_lobf_disable().  On CRTC disable (such as hot-unplug) or a
switch to HDMI, new_crtc_state->uapi.encoder_mask is empty or omits the
old DP encoder, so ALPM_CTL is not cleared before
intel_crtc_disable_planes().

On display version >=3D 35, switching a CRTC from DP encoder E1 (LOBF activ=
e)
to DP encoder E2 (has_lobf false) locks E2->alpm.lock instead of
E1->alpm.lock and writes new_crtc_state->cpu_transcoder, racing with a
concurrent short HPD on E1:

CPU0 (modeset E1 -> E2)           CPU1 (short HPD on E1)
intel_alpm_lobf_disable()
  mutex_lock(&E2->alpm.lock)
                                  intel_dp_short_pulse(E1)
                                    intel_alpm_disable(E1)
                                      mutex_lock(&E1->alpm.lock)
                                      val =3D intel_de_read(ALPM_CTL)
  intel_de_write(ALPM_CTL, 0)
                                      intel_de_write(ALPM_CTL, ...)
                                        <-- clobbers zero write

Because the two paths hold different mutexes, intel_de_rmw() in
intel_alpm_disable() can overwrite the zero write with stale ALPM_CTL bits.

Even when the loop runs on the right encoder (such as a fastset disable),
intel_alpm_lobf_disable() never resets intel_dp->alpm.transcoder to
INVALID_TRANSCODER.  Passing old_crtc_state and resetting alpm.transcoder
(or calling intel_alpm_disable()) would address all three issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D17
