Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D578606A322
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2jHnhEp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E89B310FE5A;
	Thu, 24 Dec 2026 09:23:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D76110FE43;
 Thu, 24 Dec 2026 09:23:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 160F960D75;
 Thu, 24 Dec 2026 09:23:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFA61F000D9;
 Thu, 24 Dec 2026 09:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798104213;
 bh=VsD8Lrr0COTf1sPQ+tfDt2Osg0IJ/x9xVzzknVnwqO0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=W2jHnhEpw3YyFNb2M1sxvW7pK8WV7PWS6DZAqjmg8Sd/sIwkRyYukN2UZTv4uNuMC
 RK0I1siZnUL8gkPhqSu7RuFPTAxvxIYav/F8pzTPf2oTXWGSDi8hQODQSFJaEsXOW8
 2gb/viOfsclCknskZHWbW4rbSTPwd+NaUKl/cCv/9nxFK53aAyH3tA5qZVG+eEnJ/m
 1BjYfA+JqKslGpec4IeD0izn/Jsz/RuuOMS5+//kFuXP543ZIPUuhdhtG8uXEERYn0
 B6WXCPLJF3pnvkqhm5qF5d25FJYO4GfLyq/ktqICwdHB0dlKZmItdslpeuoPjpC5nA
 5AyBQbCch/seA==
Message-ID: <sashiko-outbox-287131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/19] drm/i915/audio: Program the Hblank Early count
 for the symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-16-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-16-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:23:33 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/audio: unit mismatch in
  symbol_tg_hblank_start_count()
- [Medium] drm/i915/audio: calc_samples_room() overflow and UHBR/MST
  mismatch
- [Medium] drm/i915/display: missing fastboot check for symbol TG pixel
  count scaling
--

commit e6895422c80c3300cd1e7b39a586fe3fa717dd6f
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/audio: Program the Hblank Early count for the symbol TG

This commit programs the audio Hblank Early count and samples-per-line
limit for streams using the DP symbol based timing generator, pairs it
with x1 early count scaling in TRANSCONF, and clears the per-transcoder
audio state on disable.

> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm=
/i915/display/intel_audio.c
> index 32f8c5e55319f..3363d4fd7cce4 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c

[ ... ]

> @@ -506,6 +526,20 @@ static unsigned int calc_samples_room(const struct i=
ntel_crtc_state *crtc_state)
>  		(pixel_clk * (48 / lanes + 2));
>  }
> =20
> +static int symbol_tg_hblank_start_count(const struct intel_dp_symbol_tg =
*tg)
> +{
> +	if (tg->hactive >=3D 96)
> +		return HBLANK_START_COUNT_96;
> +	else if (tg->hactive >=3D 64)
> +		return HBLANK_START_COUNT_64;
> +	else if (tg->hactive >=3D 32)
> +		return HBLANK_START_COUNT_32;
> +	else if (tg->hactive >=3D 16)
> +		return HBLANK_START_COUNT_16;
> +	else
> +		return HBLANK_START_COUNT_8;
> +}
> +
>  static void enable_audio_dsc_wa(struct intel_encoder *encoder,
>  				const struct intel_crtc_state *crtc_state)

[Severity: Medium]
Is there a unit mismatch in symbol_tg_hblank_start_count() when comparing
tg->hactive directly against 96, 64, 32, and 16?

struct intel_dp_symbol_tg stores tg->hactive in LL symbol cycles
(LL_SYMBOLS_PER_CYCLE =3D=3D 4 symbols per cycle), whereas the commit messa=
ge
and intel_enable_transcoder() state that the Hblank Early count with x1
scaling is in symbols.

If hardware counts symbols, modes with 24 <=3D tg->hactive < 96 cycles (e.g.
1280x720 DSC 8bpp 2-slice UHBR, 82 cycles / 328 symbols) roll down 4x too
early to HBLANK_START_COUNT_64 instead of 96, reducing early-hblank margin
and risking DP audio glitches or underruns.

Conversely, if hardware counts LL symbol cycles directly (contradicting the
commit message and comment), intel_cpu_transcoder_mode_valid() accepts modes
down to hdisplay =3D=3D 64 (tg->hactive of 5-6 cycles under UHBR DSC or
YCbCr420), where the HBLANK_START_COUNT_8 fallback exceeds tg->hactive.

[ ... ]

> @@ -524,9 +559,18 @@ static void enable_audio_dsc_wa(struct intel_encoder=
 *encoder,
>  	else if (DISPLAY_VER(display) >=3D 12)
>  		val |=3D HBLANK_EARLY_ENABLE_TGL(cpu_transcoder);
> =20
> -	if (crtc_state->dsc.compression_enable &&
> -	    crtc_state->hw.adjusted_mode.hdisplay >=3D 3840 &&
> -	    crtc_state->hw.adjusted_mode.vdisplay >=3D 2160) {
> +	if (crtc_state->dp_symbol_tg.enable) {
> +		/*
> +		 * The Hblank Early count and the Early Count Scaling (x1,
> +		 * programmed in intel_enable_transcoder()) are a pair.
> +		 */
> +		val &=3D ~HBLANK_START_COUNT_MASK(cpu_transcoder);
> +		val |=3D HBLANK_START_COUNT(cpu_transcoder,
> +					  symbol_tg_hblank_start_count(&crtc_state->dp_symbol_tg));
> +		set_samples_per_line =3D true;
> +	} else if (crtc_state->dsc.compression_enable &&
> +		   crtc_state->hw.adjusted_mode.hdisplay >=3D 3840 &&
> +		   crtc_state->hw.adjusted_mode.vdisplay >=3D 2160) {

[ ... ]

> @@ -539,6 +583,10 @@ static void enable_audio_dsc_wa(struct intel_encoder=
 *encoder,
>  		else
>  			val |=3D HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
> =20
> +		set_samples_per_line =3D true;
> +	}
> +
> +	if (set_samples_per_line) {
>  		/* Get samples room value required */
>  		val &=3D ~NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
>  		samples_room =3D calc_samples_room(crtc_state);

[Severity: Medium]
Can routing all dp_symbol_tg.enable streams into calc_samples_room()
overflow or miscompute NUMBER_SAMPLES_PER_LINE?

calc_samples_room() computes ((h_total - h_active) * link_clk - 12 *
pixel_clk) / (pixel_clk * (48 / lanes + 2)) in 32-bit unsigned int.  On
UHBR20 (port_clock =3D=3D 2000000), hblank >=3D 2148 (such as CEA-861 VIC 61
1280x720@25Hz, hblank =3D=3D 2680) overflows UINT_MAX.

When the wrapped result falls below 3, enable_audio_dsc_wa() throttles
NUMBER_SAMPLES_PER_LINE to 1 or 2 samples per line, risking DP audio
dropouts or underruns.

On narrow-hblank modes where (h_total - h_active) * link_clk < 12 *
pixel_clk, the unsigned subtraction underflows and wraps above 2,
programming 0x0 (all samples available) when blanking room is insufficient.

In addition, calc_samples_room() assumes 8b/10b SST (port_clock as symbol
clock and full link bandwidth), which does not match 128b/132b UHBR or MST
time-slot allocation, and reads hw.adjusted_mode.hdisplay/htotal/clock
instead of the crtc_* fields.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index ace0f0d84f6ea..4523b3749c0b1 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -521,9 +521,18 @@ void intel_enable_transcoder(const struct intel_crtc=
_state *new_crtc_state)
>  		return;
>  	}
> =20
> -	/* Wa_1409098942:adlp+ */
> -	if (DISPLAY_VER(display) >=3D 13 &&
> -	    new_crtc_state->dsc.compression_enable) {
> +	/*
> +	 * The Hblank Early count is in symbols with the DP symbol TG, no scali=
ng.
> +	 * The matching count is programmed by the audio code, see
> +	 * enable_audio_dsc_wa().
> +	 */
> +	if (new_crtc_state->dp_symbol_tg.enable) {
> +		val &=3D ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
> +		val |=3D REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
> +				      TRANSCONF_PIXEL_COUNT_SCALING_X1);
> +	} else if (DISPLAY_VER(display) >=3D 13 &&
> +		   new_crtc_state->dsc.compression_enable) {
> +		/* Wa_1409098942:adlp+ */
>  		val &=3D ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
>  		val |=3D REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
>  				      TRANSCONF_PIXEL_COUNT_SCALING_X4);

[Severity: Medium]
Can fastboot leave TRANSCONF_PIXEL_COUNT_SCALING_X1 unprogrammed on a
BIOS-inherited DP symbol TG pipe when audio is enabled via fastset?

Unlike DSC, where intel_dp_initial_fastset_check() forces a full modeset,
intel_get_transcoder_timings() reads out dp_symbol_tg.enable without
checking TRANSCONF_PIXEL_COUNT_SCALING_MASK, and intel_pipe_config_compare()
allows has_audio to change via fastset.

If firmware boots an uncompressed symbol TG pipe with audio off and the
scaling bits left at 0, enabling audio via fastset
(intel_post_plane_update() -> hsw_audio_codec_enable()) programs
AUD_CONFIG_BE for x1 scaling while TRANSCONF keeps the BIOS value.

This leaves the transcoder and audio settings unpaired, risking broken or
degraded DP audio until a full modeset.  Reading out and checking
TRANSCONF_PIXEL_COUNT_SCALING_MASK (or forcing an initial full modeset when
it is not X1) would keep them in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D16
