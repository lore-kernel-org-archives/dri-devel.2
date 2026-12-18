Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D990606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqm+5MQJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B18D810EEFD;
	Fri, 18 Dec 2026 09:26:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDECD10EEFD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:26:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EACB960F98
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:26:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901001F000DA;
 Fri, 18 Dec 2026 09:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585961;
 bh=WqsFPdcMENgDCLoacucVakxXAv5JfYB6gZXVoEsuIs0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Mqm+5MQJRg4O3kjabrUf/vvSiCg3BfVuW8ViHf+pl0JfmoZZEFzwbxNY5TJoMy3U0
 1I2sQc3/WRND9Huze0gtbDov9Mt5NNFkA2BiJ8BkLt8x+B76q6XzINsJUgi48C5lXK
 YI9lTUnKZJ56YLLO5NlozCQ3/oCY8ah7OW6zMyjHsNnVq4g55HzfkS2jg4KELg5s7n
 IKUNSoATuC9xzl8T0jqPuAelddoDR+0LToAzSDNm/fYaPQ3vCM1sz1Ri36ecyYTevb
 H3ItS+JFGXAt7tcFr9ZN3WPruH4yWHrw/qBf9fHJ1pJBDYO/W+uLJ7xLqvDs+ATmJT
 ZxGz0ZRhY1T4A==
Message-ID: <sashiko-outbox-277166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 18/29] drm/atomic_sro: Provide helpers to find the
 refresh rate from a clock
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-18-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-18-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:26:01 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] drm/atomic_sro: commit message uses stale helper names
- [Low] drm/atomic_sro: min abs_diff check before tolerance can reject
  valid clock
- [Low] drm/atomic_sro: drm_dbg() used instead of drm_dbg_atomic() in
  refresh helper
- [Low] drm/tests: COMMON_CLK in .kunitconfig breaks HAVE_LEGACY_CLK
  KUnit runs
--

commit 88fdf9a7bcd66f88367ac18bfbf2ab909061dfa0
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Provide helpers to find the refresh rate from a clock

This commit adds helpers to derive a standard display refresh rate and
pixel clock from a hardware pixel clock during atomic state readout, along
with a KUnit test suite.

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
drm_atomic_helper_sro_find_refresh_from_clk(), whereas the code defines
and exports drm_atomic_helper_sro_find_refresh_rate_with_tolerance() and
drm_atomic_helper_sro_find_refresh_rate().

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout_helper.c b/drivers/=
gpu/drm/drm_atomic_state_readout_helper.c
> index 2d3491588642e..72cf01bd8344f 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout_helper.c

[ ... ]

> +unsigned int
> +drm_atomic_helper_sro_find_refresh_rate_with_tolerance(struct drm_device=
 *dev,
> +						       struct clk *clk,
> +						       unsigned int htotal,
> +						       unsigned int vtotal,
> +						       unsigned int tolerance,
> +						       unsigned long *pixel_clock_hz)
> +{
> +	unsigned long actual_clk_rate =3D clk_get_rate(clk);
> +	unsigned long best_clk_rate =3D 0;
> +	unsigned long best_rate_diff =3D ULONG_MAX;
> +	unsigned int best_refresh =3D 0;
> +	unsigned int i, j;
> +
> +	if (tolerance >=3D 1000)
> +		return 0;
> +
> +	drm_dbg(dev, "Actual clock rate is %lu\n", actual_clk_rate);

[Severity: Low]
Should this and the three drm_dbg() calls in the loop below use
drm_dbg_atomic() instead?  drm_dbg() logs under DRM_UT_DRIVER, whereas the
rest of this function and file use drm_dbg_atomic() (DRM_UT_ATOMIC), so
enabling atomic debug logging omits the clock rate and candidate
evaluation messages.

[ ... ]

> +			diff =3D abs_diff(actual_clk_rate, try_clk_rate);
> +			if (diff < best_rate_diff) {
> +				drm_dbg(dev, "Found new candidate. Difference is %lu\n", diff);
> +				best_refresh =3D try_refresh;
> +				best_clk_rate =3D try_clk_rate;
> +				best_rate_diff =3D diff;
> +			}
> +		}
> +	}
> +
> +	/*
> +	 * The clock rate doesn't exactly match any standard refresh
> +	 * rate, but the clock driver might not be able to produce the
> +	 * exact rate and round it instead. Accept the closest standard
> +	 * rate if the clock is within the tolerance of its pixel clock.
> +	 *
> +	 * Otherwise, the mode we would report would be plain wrong.
> +	 * Report the configuration as unsupported by returning 0, so
> +	 * that the caller falls back on the regular initialization
> +	 * path.
> +	 */
> +	if (!pixel_clock_within_tolerance(best_clk_rate, actual_clk_rate, toler=
ance)) {
> +		drm_dbg_atomic(dev,
> +			       "Clock rate %lu doesn't match any standard refresh rate\n",
> +			       actual_clk_rate);
> +		return 0;
> +	}

[Severity: Low]
Can picking the minimum abs_diff() before checking tolerance reject a
clock rate that is within tolerance of a higher refresh rate?

Because tolerance is relative to the candidate pixel clock, higher refresh
rates have a wider absolute tolerance band.  For example, with 2200x1125
and tolerance =3D 90 (9%), an actual clock of 135500000 Hz is closer in Hz
to 50 Hz (123750000 Hz, upper bound 134887500 Hz) than to 59.94 Hz
(148351648 Hz, lower bound 134999999 Hz).  The loop picks 50 Hz, the
post-loop check fails, and the helper returns 0 even though 59.94 Hz is
within the requested tolerance, causing state readout to fall back to
regular initialization.

Checking pixel_clock_within_tolerance() inside the loop before updating
best_rate_diff avoids letting an out-of-tolerance candidate shadow a valid
one.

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
Does adding CONFIG_COMMON_CLK=3Dy and
CONFIG_DRM_ATOMIC_SRO_REFRESH_KUNIT_TEST=3Dy to the shared .kunitconfig
break KUnit runs on HAVE_LEGACY_CLK targets?

COMMON_CLK depends on !HAVE_LEGACY_CLK, so on targets such as kunit.py's
--arch=3Dsh (which selects SH_RTS7751R2D -> SH_CUSTOM_CLK ->
HAVE_LEGACY_CLK), neither option can be enabled in .config and
validate_config() aborts the entire KUnit run, preventing all other DRM
KUnit tests from running with this .kunitconfig.  Keeping the
COMMON_CLK-dependent test out of the shared .kunitconfig, or testing a
rate-based helper that does not require COMMON_CLK, would avoid breaking
those targets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D18
