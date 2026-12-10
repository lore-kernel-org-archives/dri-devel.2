Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243CC606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFMUVenb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 767A210E260;
	Thu, 10 Dec 2026 08:37:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A7F910E5C7;
 Thu, 10 Dec 2026 08:37:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B5C5940A77;
 Thu, 10 Dec 2026 08:37:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71B271F00A04;
 Thu, 10 Dec 2026 08:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796891835;
 bh=gMs9saB9Xx79X3+UtF9G6HtmKiJ+e0zuCRMq9DFF8P4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EFMUVenbXWvjVGPP4PEIxm+c2R9bE7AfRfA6qtc/2cko543ZsoxfxSkfsXPuG4R5x
 YmN35hD+E1gvkFEHRzbBAcvGmvZEWn6gIEzgwT9ufa69QQDhysx8AX6vDkfJWh7aWk
 7LPaMXkQ0mSr5zebeTXxHy8iKliI0+u2RSh3xkn6EVn/7/VL8ukbnvnh5ZzQLD1jQZ
 ybZwQIJ7el4GCXD751rD4CocT0sq1aoL0lMIUTS5lYm2agitvCSxwEN+BQWpfAlROA
 GU+0raB25U889vMeSVs/ElqoUH9XQSTY85NhEZlCHzUHke+xdutOQAej7nngFmiZhF
 37m93okF5zhLQ==
Message-ID: <sashiko-outbox-260545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/13] drm/i915/display: Program the DP symbol based
 timing generator
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-7-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-7-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:37:15 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/display: hsw_audio_codec_enable() skips DP MST/eDP
  symbol TG audio
- [Medium] drm/i915/display: stale AUD_CONFIG_BE fields across symbol TG
  transitions
--

commit 7e8f5ef90c40e2f50e9f92e793a0c937aa4797f6
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Program the DP symbol based timing generator

This commit programs and reads out the DP link layer symbol based timing
generator registers (Data M/N, HACT/HTOTAL/CHUNK_SIZE, and TRANSCONF
enable).  It also pairs the TRANSCONF x1 early count scaling with the
Hblank Early count in enable_audio_dsc_wa().

> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm=
/i915/display/intel_audio.c
> index 32f8c5e55319f..e1b4e7fdc22a9 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c

[ ... ]

> @@ -524,9 +538,17 @@ static void enable_audio_dsc_wa(struct intel_encoder=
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
> +	} else if (crtc_state->dsc.compression_enable &&
> +		   crtc_state->hw.adjusted_mode.hdisplay >=3D 3840 &&
> +		   crtc_state->hw.adjusted_mode.vdisplay >=3D 2160) {
>  		/* Get hblank early enable value required */
>  		val &=3D ~HBLANK_START_COUNT_MASK(cpu_transcoder);
>  		hblank_early_prog =3D calc_hblank_early_prog(encoder, crtc_state);

[Severity: High]
As reported by Kandpal, Suraj on v3 [1], does hsw_audio_codec_enable()
skip enable_audio_dsc_wa() for DP MST and eDP streams using the symbol
timing generator?

drivers/gpu/drm/i915/display/intel_audio.c:hsw_audio_codec_enable() {
	...
	/* Enable Audio WA for 4k DSC usecases */
	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP))
		enable_audio_dsc_wa(encoder, crtc_state);
	...
}

intel_enable_transcoder() sets TRANSCONF_PIXEL_COUNT_SCALING_X1 for all
dp_symbol_tg.enable streams, including DP MST.  Checking only
INTEL_OUTPUT_DP leaves HBLANK_EARLY_ENABLE_TGL and HBLANK_START_COUNT
unprogrammed in AUD_CONFIG_BE, which can corrupt or hang audio.

Using intel_crtc_has_dp_encoder(crtc_state) here would cover DP MST and
eDP as well.

[Severity: Medium]
Can stale per-transcoder fields in AUD_CONFIG_BE leak across mode
transitions on the same transcoder?

intel_disable_transcoder() clears TRANSCONF_PIXEL_COUNT_SCALING_MASK on
disable, but hsw_audio_codec_disable() never clears AUD_CONFIG_BE.
Switching to a non-symbol-TG, non-4K-DSC DP mode without a power-well reset
leaves the stale HBLANK_START_COUNT active, risking audio glitches or hangs.

Similarly, the new dp_symbol_tg.enable branch never clears
NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder), so a non-zero limit from a
prior 4K+DSC pixel-TG mode persists after switching to symbol-TG mode.
Clearing these per-transcoder AUD_CONFIG_BE fields on disable would fix bot=
h.

[1] https://lore.kernel.org/r/DS4PPFE901A304F0DB640226A78E22EC0AFE36A2@DS4P=
PFE901A304F.namprd11.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D7
