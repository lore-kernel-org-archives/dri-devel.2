Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54297606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABFrGAc2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1BCE10EE94;
	Fri, 11 Dec 2026 19:27:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A74CC10EED0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:27:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 56B6E436DE
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:27:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275FE1F01562;
 Fri, 11 Dec 2026 19:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797017267;
 bh=A7/73Ew8XXiUSa18geoKi8Xbe0jomPqrheJljkvajsc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ABFrGAc29L4iuAftcH685kcGmx2T7Nf30naoBY3kuLpmWmf2G3vVdPJu4QgvZUT5R
 RqGGnrQmXFYcHURp8Lh5fTYnYIjN68y542qgcC0Vs1xyDLqVWZXgwSk6RMVCYZkekb
 0lHZfU9ARnY3I91o+uL41aasUJnnbmFejhUboNSFr59vlwzHF7IHSnRwnsRkHKhF+2
 5BoxdwmQRZGhhtKLzqymNwJjwwRkqimLfNfHW23TuJvRhaUsHIPR0b8J1f9wjHOJyU
 Rq9Y22JgSPGiyEGBkXbradQb5+nR56jOlXAYcyTP0ofITJ3xHjHBJSZ18utiB1vscT
 gWo8cWBjRmAwQ==
Message-ID: <sashiko-outbox-264404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 18/30] drm/atomic_sro: Provide helpers to find the
 refresh rate from a clock
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-18-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-18-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:27:46 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/atomic_sro: 1000/1001 NTSC factor erroneously applied to
  50 Hz
- [Low] drm/atomic_sro: commit message uses stale helper names
- [Low] drm/tests: COMMON_CLK in .kunitconfig breaks HAVE_LEGACY_CLK
  KUnit runs
- [Low] drm/atomic_sro: calc_pixel_clock_hz() narrows u64 to unsigned
  long on 32-bit
--

commit 05a71f048ff734f1ced2a413237b10f96822d283
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Provide helpers to find the refresh rate from a clock

This commit adds helpers to derive a standard display refresh rate (30, 50,
or 60 Hz) and pixel clock from a hardware pixel clock during atomic state
readout, along with a KUnit test suite.

> Provide drm_atomic_helper_sro_find_refresh_from_clk_with_tolerance() to
> match the pixel clock rate against the ones of the 30, 50 and 60 Hz
> standard refresh rates, with and without the 1000/1001 factor, for a
> given mode size. The tolerance is a parameter, since the accuracy of a
> clock depends on the hardware.
>
> Add drm_atomic_helper_sro_find_refresh_from_clk(), using the 0.5%
> tolerance VESA DMT defines for the pixel clock.

[Severity: Low]
The commit message refers to
drm_atomic_helper_sro_find_refresh_from_clk_with_tolerance() and
drm_atomic_helper_sro_find_refresh_from_clk(), whereas the functions
implemented and exported by the patch are named
drm_atomic_helper_sro_find_refresh_rate_with_tolerance() and
drm_atomic_helper_sro_find_refresh_rate().

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout_helper.c b/drivers/=
gpu/drm/drm_atomic_state_readout_helper.c
> index b086061c9d172..8a9039aa50d26 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout_helper.c

[ ... ]

> @@ -135,6 +139,183 @@ drm_atomic_helper_sro_create_gem_dma_object(struct =
drm_device *dev,
>  }
>  EXPORT_SYMBOL(drm_atomic_helper_sro_create_gem_dma_object);
> =20
> +static unsigned long calc_pixel_clock_hz(unsigned int htotal,
> +					 unsigned int vtotal,
> +					 unsigned int refresh,
> +					 unsigned int freq_div)
> +{
> +	u64 rate =3D (u64)htotal * vtotal * refresh;
> +
> +	return div_u64(rate * 1000, freq_div);
> +}

[Severity: Low]
Can calc_pixel_clock_hz() silently truncate rates above ULONG_MAX on 32-bit
architectures?

When htotal * vtotal * refresh exceeds 4,294,967,295 Hz, narrowing the u64
result of div_u64() to unsigned long wraps modulo 2^32, allowing a wrapped
candidate to falsely match actual_clk_rate instead of returning 0.

For example, dispc_vp_readout_mode() (added in commit "drm/tidss: dispc:
Add hardware state readout helpers", which supports 32-bit ARM) allows
timings up to 12544x12542, where 12100x12100 at 30 Hz wraps from
4,392,300,000 Hz to 97,332,704 Hz.

Returning u64 from calc_pixel_clock_hz() and skipping candidates above
ULONG_MAX would avoid this truncation.

[ ... ]

> +static const unsigned int refresh_tries[] =3D {30, 50, 60};
> +static const unsigned int refresh_factors_tries[] =3D {1000, 1001};

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(refresh_tries); i++) {
> +		for (j =3D 0; j < ARRAY_SIZE(refresh_factors_tries); j++) {
> +			unsigned int try_refresh =3D refresh_tries[i];
> +			unsigned int try_factor =3D refresh_factors_tries[j];
> +			unsigned long try_clk_rate =3D calc_pixel_clock_hz(htotal,
> +									 vtotal,
> +									 try_refresh,
> +									 try_factor);

[Severity: Medium]
Should the 1000/1001 factor be applied to 50 Hz modes?

Per CTA-861 and cea_mode_alternate_clock() in drivers/gpu/drm/drm_edid.c,
the 1000/1001 NTSC factor applies only to refresh rates divisible by 6
(30 and 60 Hz), not 50 Hz.  Evaluating 50 Hz with try_factor =3D 1001 creat=
es
a non-standard 49.95 Hz candidate.

For a 1080p50 mode (2640x1125, nominal 148.5 MHz) with a PLL rounding to
148.4 MHz, the 49.95 Hz candidate (148,351,648 Hz) is closer than 50 Hz.
Reporting that clock in *pixel_clock_hz makes STATE_CHECK_DISPLAY_MODE fail
via drm_mode_equal() and widens the lower tolerance band below 50 Hz.

Skipping the 1001 factor when try_refresh % 6 !=3D 0 would match
cea_mode_alternate_clock().

> diff --git a/drivers/gpu/drm/tests/.kunitconfig b/drivers/gpu/drm/tests/.=
kunitconfig
> index 5be8e71f45d5c..0710a9f4c9279 100644
> --- a/drivers/gpu/drm/tests/.kunitconfig
> +++ b/drivers/gpu/drm/tests/.kunitconfig
> @@ -1,5 +1,7 @@
>  CONFIG_KUNIT=3Dy
> +CONFIG_COMMON_CLK=3Dy
>  CONFIG_DRM=3Dy
>  CONFIG_DRM_VKMS=3Dy
>  CONFIG_DRM_FBDEV_EMULATION=3Dy
>  CONFIG_DRM_KUNIT_TEST=3Dy
> +CONFIG_DRM_ATOMIC_SRO_REFRESH_KUNIT_TEST=3Dy

[Severity: Low]
Will adding CONFIG_COMMON_CLK=3Dy and CONFIG_DRM_ATOMIC_SRO_REFRESH_KUNIT_T=
EST=3Dy
to the shared .kunitconfig break KUnit runs on HAVE_LEGACY_CLK architecture=
s?

On KUnit's SuperH target (--arch=3Dsh), SH_CUSTOM_CLK selects HAVE_LEGACY_C=
LK,
making COMMON_CLK unsatisfiable.  Because kunit.py fails validate_config()
when any .kunitconfig option is missing from .config, this blocks all DRM
KUnit tests from running on that target.

Either factoring out a rate-based helper so the tests do not need COMMON_CL=
K,
or keeping the COMMON_CLK-dependent test out of the shared .kunitconfig,
would avoid breaking those targets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D18
