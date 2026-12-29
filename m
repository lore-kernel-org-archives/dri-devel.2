Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE19606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoO00GVd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA82110F559;
	Tue, 29 Dec 2026 10:43:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6C5C10F556;
 Tue, 29 Dec 2026 10:43:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 69C2240661;
 Tue, 29 Dec 2026 10:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CFF1F000D9;
 Tue, 29 Dec 2026 10:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540992;
 bh=7o39R5FnEnpVy7Go0VjveA12BT5ZxXR593yPoF2OR+M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CoO00GVdnPaYh2KajLxtUXvh6FFuqMEOjxCt9I2nJKl6LOshwv4QyBxmzeI6nTdUR
 apSA4acPv90M+fNZoySKBNT56lTEUe5Uz8O5aHCDQGDedD8HgTbNBPE1LncvO1YvZE
 bcVHDmGYnzhUgT/94vA4jmUR7hDrsrcS2CORbRmYnmlu8o0qotZCvPWH/qCKzfDMxp
 C1l75ipTCBy5gJBe/4Ise7gK+lIQAdado2G6HI9lAe2MjNOgDi6I3lJn7h76Lxrcjw
 /Eks3rTbirTOwBXQCU/htdyvoJc0ZfyXU24kwa2mOm5bxv57VjbvZTU7OtXxXWHdwY
 ywM4gcaClK1Tg==
Message-ID: <sashiko-outbox-291379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 16/19] drm/i915/audio: Program the Hblank Early count
 for the symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-16-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-16-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:43:11 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/display: fastboot audio enable skips symbol TG pixel
  scaling
- [Medium] drm/i915/audio: calc_samples_room() returning 0 disables
  sample throttling
- [Medium] drm/i915/audio: calc_samples_room() miscomputes room for UHBR
  and MST
- [Medium] drm/i915/audio: unit mismatch in
  symbol_tg_hblank_start_count()
--

commit f953f0bdce72d11dda803e73d0c16895c111cff7
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/audio: Program the Hblank Early count for the symbol TG

This commit programs the audio Hblank Early count, samples-per-line limit,
and paired x1 transcoder pixel count scaling for streams using the DP
symbol timing generator, and clears per-transcoder AUD_CONFIG_BE state on
audio disable.  It also converts calc_samples_room() to 64-bit arithmetic.

> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm=
/i915/display/intel_audio.c
> index 32f8c5e55319f..26c4e042d8655 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c

[ ... ]

> @@ -502,8 +523,27 @@ static unsigned int calc_samples_room(const struct i=
ntel_crtc_state *crtc_state)
>  	link_clk =3D crtc_state->port_clock;
>  	lanes =3D crtc_state->lane_count;
> =20
> -	return ((h_total - h_active) * link_clk - 12 * pixel_clk) /
> -		(pixel_clk * (48 / lanes + 2));
> +	/* Do the math in 64 bit, the hblank * link_clk product can overflow 32=
 bit */
> +	hblank_room =3D (u64)(h_total - h_active) * link_clk;
> +	if (hblank_room <=3D 12ULL * pixel_clk)
> +		return 0;
> +
> +	return div64_u64(hblank_room - 12ULL * pixel_clk,
> +			 (u64)pixel_clk * (48 / lanes + 2));
> +}

[Severity: Medium]
Does returning 0 here disable sample throttling on narrow-Hblank modes?

In enable_audio_dsc_wa(), any samples_room < 3 is written directly into
NUMBER_SAMPLES_PER_LINE(), where 0x0 means "All Samples available in
buffer" rather than a tighter limit.

Both the hblank_room <=3D 12ULL * pixel_clk guard and div64_u64()
truncating values below 1 produce 0, leaving throttling off and risking DP
audio underruns or corruption.  Clamping narrow-Hblank results to 1
would keep throttling active.

> +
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
>  }

[Severity: Medium]
Is there a unit mismatch between tg->hactive and the HBLANK_START_COUNT
thresholds here?

struct intel_dp_symbol_tg stores hactive in link-layer symbol cycles
(4 symbols per cycle per LL_SYMBOLS_PER_CYCLE), while the commit message
and intel_enable_transcoder() state that Hblank Early counts symbols
with x1 scaling.

If hardware counts individual symbols, comparing tg->hactive directly
against 96/64/32/16 rolls the count down 4x too early for modes with 24
to 95 cycles (such as 1280x720 DSC UHBR at 82 cycles), reducing audio
margin and risking DP audio underruns.

If hardware counts LL symbol cycles instead, the commit message and
comment have the wrong unit, and the HBLANK_START_COUNT_8 fallback can
exceed tg->hactive on valid narrow modes down to hdisplay =3D=3D 64.

[ ... ]

> @@ -524,9 +565,18 @@ static void enable_audio_dsc_wa(struct intel_encoder=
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

[Severity: Medium]
Does calc_samples_room() overestimate Hblank sample capacity for 128b/132b
UHBR and DP MST streams now routed here via dp_symbol_tg.enable?

calc_samples_room() plugs raw port_clock (10 kbps units) into an 8b/10b
SST formula, even though the 128b/132b symbol clock is 3.2x lower per
intel_dp_link_symbol_clock().  This can program NUMBER_SAMPLES_PER_LINE
to 0x0 (unlimited) when throttling is needed, risking DP audio dropouts.

For DP MST streams, it also uses full physical port_clock and lane_count
without accounting for the stream's allocated MTP time slots.  In
addition, it reads adjusted_mode.hdisplay/htotal/clock rather than the
crtc_* timings used by calc_hblank_early_prog().

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index cc0573c72b2fb..35f29d1b3aa2b 100644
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

[Severity: Medium]
Can fastboot followed by a fastset audio enable leave
TRANSCONF_PIXEL_COUNT_SCALING_X1 unprogrammed?

intel_get_transcoder_timings() inherits dp_symbol_tg.enable from
TRANSCONF without checking TRANSCONF_PIXEL_COUNT_SCALING_MASK, and
intel_dp_initial_fastset_check() does not force a full modeset for
dp_symbol_tg.enable as it does for DSC.

Because intel_pipe_config_compare() allows enabling has_audio via
fastset, intel_post_plane_update() -> enable_audio_dsc_wa() can program
AUD_CONFIG_BE for x1 scaling while intel_enable_transcoder() is skipped,
leaving firmware scaling bits in place and risking broken DP audio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D16
