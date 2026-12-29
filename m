Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F99606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTmO7Wcf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 758CF10F6CA;
	Tue, 29 Dec 2026 15:14:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F293D10F69B;
 Tue, 29 Dec 2026 15:14:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AD93F42E17;
 Tue, 29 Dec 2026 15:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8751F000D9;
 Tue, 29 Dec 2026 15:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798557262;
 bh=NS/giVqmG78CQKzpMlOZrWxfplZQ4FJR8DSBqbktxzU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DTmO7WcfTaqA70NE4fG053ihhzLeH2ZULcBmWu1jFZbiUAOLbIQf09RPmsKA0vQZa
 5hrmcT6ZPcxxZ32XU2kUL3AtHyRcAdVmWOYZWZU+d14AeKdE0HfzbwZeR5oWrbEkbi
 FkW0pd7j6T9sjX8vzqNYARIZcpjdQ+28oi0fXwg3A9PpI3Ut9Y29ehockiEcS18QJa
 xp8ORZoPF9teVklFn4wklBNCNTPe3sQic1u2iHTynCW0VeuUQKIx+oxopvv8TBHLky
 XueNrxSFJFhUdhY5HxKk91cZzCBDg1CJ5Amh8Bd4n4ED9DpIUw1c4yOdpziIEyUeky
 wbI0YAeoju7CQ==
Message-ID: <sashiko-outbox-291695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 16/19] drm/i915/audio: Program the Hblank Early
 count for the symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-16-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v10-16-cdaa1f51f953@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:14:22 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/audio: calc_samples_room() mixes UHBR clock with
  8b/10b units
- [Medium] drm/i915/audio: calc_samples_room() omits MTP slot scaling
  for UHBR SST
- [Medium] drm/i915/dp: intel_dp_initial_fastset_check() allows fastset
  on symbol TG
--

commit 7d758a859673c9371827c1398aa7ca9dcac224cc
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/audio: Program the Hblank Early count for the symbol TG

This commit programs the audio Hblank Early count and samples-per-line limit
for the DP symbol timing generator alongside x1 transcoder pixel count
scaling, and clears the per-transcoder audio state on disable.  It also
forces a full modeset during initial fastset checks when the symbol TG is
enabled.

> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm=
/i915/display/intel_audio.c
> index 32f8c5e55319f..d78be6b67143b 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c

[ ... ]

> @@ -493,17 +513,51 @@ static unsigned int calc_hblank_early_prog(struct i=
ntel_encoder *encoder,
> =20
>  static unsigned int calc_samples_room(const struct intel_crtc_state *crt=
c_state)
>  {
> +	const struct drm_display_mode *adjusted_mode =3D &crtc_state->hw.adjust=
ed_mode;
>  	unsigned int h_active, h_total, pixel_clk;
> -	unsigned int link_clk, lanes;
> +	u64 link_clk, hblank_room;
> +	unsigned int lanes;
> =20
> -	h_active =3D crtc_state->hw.adjusted_mode.hdisplay;
> -	h_total =3D crtc_state->hw.adjusted_mode.htotal;
> -	pixel_clk =3D crtc_state->hw.adjusted_mode.clock;
> -	link_clk =3D crtc_state->port_clock;
> +	h_active =3D adjusted_mode->crtc_hdisplay;
> +	h_total =3D adjusted_mode->crtc_htotal;
> +	pixel_clk =3D adjusted_mode->crtc_clock;
>  	lanes =3D crtc_state->lane_count;
> =20
> -	return ((h_total - h_active) * link_clk - 12 * pixel_clk) /
> -		(pixel_clk * (48 / lanes + 2));
> +	/* The 128b/132b symbol clock is lower than the 8b/10b one for the same=
 rate */
> +	link_clk =3D intel_dp_link_symbol_clock(crtc_state->port_clock);
> +
> +	/* An MST stream gets only its allocated share (time slots) of the link=
 */
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST))
> +		link_clk =3D div_u64(link_clk * min(crtc_state->dp_m_n.tu, 64u), 64);

[Severity: Medium]
Should this time-slot scaling also apply to 128b/132b UHBR SST streams?

128b/132b SST uses 64-slot MTP framing with a partial crtc_state->dp_m_n.tu
computed by intel_dp_mtp_tu_compute_config() and programmed via
drm_dp_dpcd_write_payload(), similar to intel_audio_needs_cpu_transcoder_id=
()
which checks intel_dp_is_uhbr(crtc_state) alongside INTEL_OUTPUT_DP_MST.

Skipping the tu / 64 factor for a low-TU UHBR SST stream overestimates the
available Hblank bandwidth, which can leave NUMBER_SAMPLES_PER_LINE
unthrottled (0) when per-line throttling is needed and cause audio dropouts.

> +	/* Do the math in 64 bit, the hblank * link_clk product can overflow 32=
 bit */
> +	hblank_room =3D (u64)(h_total - h_active) * link_clk;
> +	if (hblank_room <=3D 12ULL * pixel_clk)
> +		return 1;
> +
> +	/*
> +	 * 0 would mean "All Samples available in buffer", i.e. no throttling,
> +	 * so keep the limit at 1 sample for a narrow Hblank.
> +	 */
> +	return max_t(u64, 1, div64_u64(hblank_room - 12ULL * pixel_clk,
> +				       (u64)pixel_clk * (48 / lanes + 2)));
> +}

[Severity: Medium]
Does calc_samples_room() mix 32-bit UHBR symbol clocks with 8b/10b byte
constants here?

intel_dp_link_symbol_clock() returns 4-byte symbol clocks per lane on
128b/132b UHBR (625000 kHz for UHBR20) versus 1-byte clocks on 8b/10b
(810000 kHz for HBR3).  Since the framing overhead (12) and per-sample cost
(48 / lanes + 2) remain in 1-byte symbols, UHBR underestimates room by 3-4x.

On a narrow-Hblank mode such as 3840x2160@60Hz CVT-RBv2 over 2-lane UHBR10,
calc_samples_room() returns 1 instead of >=3D 3, causing enable_audio_dsc_w=
a()
to throttle NUMBER_SAMPLES_PER_LINE to 1 and drop 176.4/192 kHz DP audio.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 4f954ef026c70..85b0b787c9bf5 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -4752,6 +4749,18 @@ bool intel_dp_initial_fastset_check(struct intel_e=
ncoder *encoder,
>  		fastset =3D false;
>  	}
> =20
> +	/*
> +	 * The Early Count Scaling paired with the audio Hblank Early count is
> +	 * not read out, so the BIOS state can't be trusted for a fastset.
> +	 */
> +	if (crtc_state->dp_symbol_tg.enable) {
> +		drm_dbg_kms(display->drm,
> +			    "[ENCODER:%d:%s] Forcing full modeset due to the DP symbol TG bei=
ng enabled\n",
> +			    encoder->base.base.id, encoder->base.name);
> +		crtc_state->uapi.mode_changed =3D true;
> +		fastset =3D false;
> +	}
> +
>  	if (CAN_PANEL_REPLAY(intel_dp)) {

[Severity: Medium]
Can intel_crtc_check_fastset() still downgrade this initial commit to a
fastset when only uapi.mode_changed is set?

intel_pipe_config_compare() checks the read-out dp_symbol_tg fields but not
TRANSCONF_PIXEL_COUNT_SCALING.  When BIOS timings and link parameters match
the computed state, intel_crtc_check_fastset() clears uapi.mode_changed and
sets update_pipe =3D true, skipping intel_enable_transcoder().

That leaves TRANSCONF_PIXEL_COUNT_SCALING at its untrusted BIOS value while
enable_audio_dsc_wa() programs the paired symbol-based Hblank Early count in
AUD_CONFIG_BE, risking broken DP audio until a full modeset.  Setting
uapi.connectors_changed =3D true prevents the fastset downgrade.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v10-0-cdaa1f51f953@intel.com?part=3D16
