Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87817606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emGz4knA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1CD610F3AC;
	Fri, 25 Dec 2026 09:50:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A035F10F3AC;
 Fri, 25 Dec 2026 09:50:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 12CA660DB5;
 Fri, 25 Dec 2026 09:50:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994C11F000D9;
 Fri, 25 Dec 2026 09:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798192245;
 bh=TRBQQNkHvo3IRoaft8kJjhPTO0Onvs+7a9vD5U1Bx/U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=emGz4knAb5SLFwbxCHQ5JU/1fP7HOrLt4FhDSTIR3Ly+pVvpkSAsGv0jxifkl1ojQ
 VpoyY3BKF5AZS/I2j23Teipwz0qlsvjZif0nERhaxBkilRzhlhB4NQgE/3ZIqR13Jr
 NOsJXhj8IH1KQAFq9KKN9b9Ghi+RPLe6HPvLao1Hx6xwb2GBZni9SLGn2y17JKVkJL
 bncYlaC+LTSoa876zISn48WvCNeqt5+IM7IpWEbLZD+GVEz1EnWag3dYQOUBybu4zy
 J8ac5rgauv4PgNOOsB0UKOcudPdACOvhJ0KxMk1DlEsCZHFEZ0oF2+QS633bfYsq2P
 9o73+hdQf7fDA==
Message-ID: <sashiko-outbox-288136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/i915/dp: Use an exact link M/N for the dotclock
To: "Sheridan Hutchinson" <sheridan.ph.hutchinson@gmail.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261223230251.259-1-sheridan.ph.hutchinson@gmail.com>
References: <20261223230251.259-1-sheridan.ph.hutchinson@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:50:45 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/i915/dp: PCH DP dp_m_n diverges from CPU pipe FDI fdi_m_n
  on ILK/SNB/IVB
- [Medium] drm/i915/dp: non-power-of-two link N risks unquirked external
  sink regressions
- [Medium] drm/i915/dp: flawed 74250 kHz 1000/1001 heuristic and
  data_m/link_m mismatch
- [Medium] drm/i915/dp: exact link M/N breaks fastboot fastset on
  external DP outputs
- [Low] drm/i915/display: intel_dotclock_calculate() misrounds
  non-0x80000 BIOS M/N
--

commit a16a59f97367a6ac6fb3024dff44d1039b890b12
Author: Sheridan Hutchinson <sheridan.ph.hutchinson@gmail.com>

drm/i915/dp: Use an exact link M/N for the dotclock

This commit computes an exact link M/N ratio up to 0x80000 for external
8b/10b DP outputs, deriving 1000/1001 rates from CTA-861 base clocks, and
switches intel_dotclock_calculate() to round to the nearest kHz when
link_n differs from INTEL_LINK_N.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 91dd9d3c9f351..7bc6056403281 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c

[ ... ]

> @@ -4282,6 +4282,16 @@ int intel_dotclock_calculate(int link_freq,
>  	if (!m_n->link_n)
>  		return 0;
> =20
> +	/*
> +	 * With INTEL_LINK_N, which the BIOS uses too, link M was rounded
> +	 * down, so round up here. Any other N should be one from
> +	 * intel_dp_compute_exact_link_m_n(). Only the 1000/1001 rates then
> +	 * have a fraction, which the mode rounds to the closest kHz.
> +	 */
> +	if (m_n->link_n !=3D INTEL_LINK_N)
> +		return DIV_ROUND_CLOSEST_ULL(mul_u32_u32(m_n->link_m, link_freq * 10),
> +					     m_n->link_n * intel_dp_link_symbol_size(link_freq));
> +
>  	return DIV_ROUND_UP_ULL(mul_u32_u32(m_n->link_m, link_freq * 10),
>  				m_n->link_n * intel_dp_link_symbol_size(link_freq));
>  }

[Severity: Low]
Can m_n->link_n !=3D INTEL_LINK_N misround hardware dotclock readout when
firmware programs a different link_n with a floored link_m?

intel_dotclock_calculate() is shared across DP, eDP, MST, and FDI readout
paths, where Coreboot or older VBIOS can program another power-of-two
link_n (such as 0x8000 or 0x100000) with a truncated link_m.  When
truncation loss exceeds 0.5 kHz (for example link_n =3D 0x100000,
link_freq =3D 810000 kHz, dotclock =3D 148500 kHz, floored link_m =3D 19223=
8),
DIV_ROUND_CLOSEST_ULL() returns 148499 kHz instead of 148500 kHz.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..9e1d26594bba5 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -3562,6 +3563,49 @@ static bool intel_dp_has_audio(struct intel_encode=
r *encoder,
>  		return intel_conn_state->force_audio =3D=3D HDMI_AUDIO_ON;
>  }
> =20
> +/*
> + * INTEL_LINK_N with a truncated M leaves the dotclock several ppm off, =
while
> + * the audio sample clock is exact. Audio and video then drift apart for=
 as
> + * long as the stream plays. Find an M/N that gives the exact dotclock i=
nstead.
> + */
> +static void intel_dp_compute_exact_link_m_n(struct intel_dp *intel_dp,
> +					    int pixel_clock, int link_symbol_clock,
> +					    struct intel_link_m_n *m_n)
> +{
> +	u32 m =3D pixel_clock, n =3D link_symbol_clock;
> +	u32 clock, div;
> +
> +	/*
> +	 * eDP panels gain nothing from this, should keep the M/N of the BIOS
> +	 * for fastboot, and at least one goes black with any other N.
> +	 */
> +	if (intel_dp_is_edp(intel_dp) ||
> +	    drm_dp_has_quirk(&intel_dp->desc, DP_DPCD_QUIRK_CONSTANT_N))
> +		return;

[Severity: Medium]
Does DP_DPCD_QUIRK_CONSTANT_N actually cover the external sinks that
regressed when link M/N was changed?

In dpcd_quirk_list[], DP_DPCD_QUIRK_CONSTANT_N only matches the Analogix
7737 dongle and one LG eDP panel.  Commit b31e85eda38c ("drm/i915: Detect
USB-C specific dongles before reducing M and N") did not quirk the
external sinks that regressed under 9a86cda07af2 ("drm/i915/dp: reduce
link M/N parameters"); it reverted universal M/N reduction so other sinks
kept standard power-of-two N.  Programming arbitrary non-power-of-two
link_n values on every unquirked external DP sink, even when
pipe_config->has_audio is false, risks display blanking or clock-recovery
regressions and contradicts the commit message's claim about
DP_DPCD_QUIRK_CONSTANT_N.

In addition, drm_dp_read_desc() leaves desc->quirks untouched on AUX read
failure (and intel_dp_get_dpcd() ignores its error return), so quirk
detection can be missing or stale.  The comment in
intel_link_compute_m_n() stating that i915 always follows Windows/BIOS
fixed M/N values is also left contradicting this change.

> +	/*
> +	 * The mode has the dotclocks of the 1000/1001 rates rounded to 1 kHz.
> +	 * Start from the CTA-861 dotclock that they derive from.
> +	 */
> +	clock =3D DIV_ROUND_CLOSEST_ULL(mul_u32_u32(pixel_clock, 1001), 1000);
> +	if (clock % 74250 =3D=3D 0 && clock <=3D U32_MAX / 1000 &&
> +	    DIV_ROUND_CLOSEST(clock * 1000, 1001) =3D=3D pixel_clock) {
> +		m =3D clock * 1000;
> +		n =3D link_symbol_clock * 1001;
> +	}

[Severity: Medium]
Is checking clock % 74250 =3D=3D 0 sufficient to identify CTA-861 1000/1001
modes, and does raising link_m/link_n without updating data_m/data_n
under-provision the data rate?

cea_mode_alternate_clock() applies 1000/1001 scaling to all CEA modes
with vrefresh % 6 =3D=3D 0, including non-74250 base clocks such as 59400 k=
Hz
(1280x720 at 23.976/29.97 Hz, rounded to 59341 kHz vs exact 59340.659 kHz,
leaving +5.7 ppm drift), 99000, 118800, 198000, and 25200 kHz.
Conversely, any non-CTA or custom mode that intentionally requests a
matching integer clock (such as 74176 or 148352 kHz) is silently detuned
to clock * 1000 / 1001 instead of checking drm_match_cea_mode().

Also, when adjusted_mode->crtc_clock rounded down from the exact
1000/1001 rate (for example 3840x2160 at 23.976 Hz: 296703 kHz vs
296703.297 kHz), intel_link_compute_m_n() computes data_m/data_n from
296703 kHz with zero upward margin at 24 bpp without FEC, leaving
data_m/data_n slightly below the actual pixel data rate.

> +	div =3D gcd(m, n);
> +	m /=3D div;
> +	n /=3D div;
> +
> +	/* Some converters fail with a larger N. */
> +	if (n > INTEL_LINK_N)
> +		return;
> +
> +	m_n->link_m =3D m * (INTEL_LINK_N / n);
> +	m_n->link_n =3D n * (INTEL_LINK_N / n);
> +}

[Severity: Medium]
Should this avoid overriding BIOS-compatible INTEL_LINK_N values when
pipe_config->has_audio is false so fastboot fastset is not broken on
external DP?

For standard modes (such as 1920x1080 at 60 Hz, where 148500/270000
reduces to 11/20 and yields link_n =3D 0x7fff8), link_n no longer matches
the BIOS-programmed 0x80000.  Because has_seamless_m_n() is restricted to
eDP DRRS panels, pipe_config->update_m_n stays false on external DP, so
intel_pipe_config_compare() fails PIPE_CONF_CHECK_M_N(dp_m_n) and forces
a full modeset on boot handover.  This regression is also omitted from
the commit message body (only noted below the --- separator).

[ ... ]

> @@ -3867,6 +3911,9 @@ intel_dp_compute_config(struct intel_atomic_state *=
state,
>  				       pipe_config->port_clock,
>  				       intel_dp_bw_fec_overhead(pipe_config->fec_enable),
>  				       &pipe_config->dp_m_n);
> +		intel_dp_compute_exact_link_m_n(intel_dp, adjusted_mode->crtc_clock,
> +						intel_dp_link_symbol_clock(pipe_config->port_clock),
> +						&pipe_config->dp_m_n);
> =20
>  		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
>  	}

[Severity: Medium]
Won't calling intel_dp_compute_exact_link_m_n() unconditionally here
cause dp_m_n to diverge from fdi_m_n on ILK/SNB/IVB external PCH DP?

For external DP on HAS_PCH_SPLIT platforms, g4x_dp_compute_config() sets
crtc_state->has_pch_encoder =3D true before calling
intel_dp_compute_config().  Later, intel_crtc_compute_config() calls
ilk_fdi_compute_config(), which still computes fdi_m_n with fixed
INTEL_LINK_N and truncated link_m from the integer-rounded crtc_clock.
At modeset enable, ilk_configure_cpu_transcoder() programs fdi_m_n into
the CPU pipe while ilk_pch_enable() programs the exact dp_m_n into the
PCH transcoder, risking FDI/PCH FIFO underrun or overflow and
contradicting the commit message claim that FDI links are unchanged.
Skipping pipe_config->has_pch_encoder outputs or updating fdi_m_n
consistently would avoid the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223230251.259-=
1-sheridan.ph.hutchinson@gmail.com?part=3D1
