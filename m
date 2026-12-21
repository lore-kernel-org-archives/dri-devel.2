Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5937E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLAr5ErA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C68F510E219;
	Mon, 21 Dec 2026 20:14:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24F9410E219
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 20:14:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 314BF61868;
 Mon, 21 Dec 2026 20:14:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B441F000D9;
 Mon, 21 Dec 2026 20:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797884055;
 bh=Frml38QdiSyQrtUcGHeW7bY5Tap1UJHpMBM21mWgXvU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XLAr5ErAkrMxfYOifMmk5Uns+vIYXpyOYk49X7SS79byz5oB3QuGXeaA7ssFDKtCw
 /+SWDMbv0Xyuo4LWS7xD8TLrFXpWdVsg31gCj1AHAy4RAs4R/eVsTbXGvfe78CHOFu
 0grXWOcFR1BrpuAASuR6QU3orAb8P8RagXsB/AjkFA03Rkgi9sbTuX6naMQI9BlRhL
 De932n6cVHC76g3ilofxjzNGPHZ3CvNLWEnwe9eN9nABgQrV9I1H3yYJV7V3MPYlBL
 grz3Gm0utVY1/3cIQBrC2usKpBQP5b0C9WIABRy5t8BDJPq5Zoy87IEAyeSvhg12Tm
 MnYCgQCpSODYg==
Message-ID: <sashiko-outbox-283207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/tegra: dsi: Compute D-PHY timings in picoseconds
 and fix T_CLK-PRE
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-tegra-dsi-dphy-ps-v1-1-8b21cb036ae1@gmail.com>
References: <20261222-tegra-dsi-dphy-ps-v1-1-8b21cb036ae1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:14:15 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/tegra: undisclosed revert of atomic_create_state breaks
  dsi.c build
- [Medium] drm/tegra: DIV_ROUND_CLOSEST_ULL() truncates 64-bit plld
  divisor to 32 bits
--

commit bd2694eeaeac0d68d0f1769e149abaa6f0cef367
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

drm/tegra: dsi: Compute D-PHY timings in picoseconds and fix T_CLK-PRE

This commit converts state->period and the Tegra D-PHY timing defaults and
validator from nanoseconds to picoseconds, and computes timing->clkpre as
8 * period instead of a hardcoded 8.  It also replaces the DSI connector's
atomic_create_state callback with a reset callback.

> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
> index b5806a53e75ac..fd37ef3bb80db 100644
> --- a/drivers/gpu/drm/tegra/dsi.c
> +++ b/drivers/gpu/drm/tegra/dsi.c
> @@ -785,18 +785,19 @@ static void tegra_dsi_soft_reset(struct tegra_dsi *=
dsi)
>  		tegra_dsi_soft_reset(dsi->slave);
>  }
> =20
> -static struct drm_connector_state *
> -tegra_dsi_connector_create_state(struct drm_connector *connector)
> +static void tegra_dsi_connector_reset(struct drm_connector *connector)
>  {
> -	struct tegra_dsi_state *state;
> +	struct tegra_dsi_state *state =3D kzalloc_obj(*state);
> =20
> -	state =3D kzalloc_obj(*state);
>  	if (!state)
> -		return ERR_PTR(-ENOMEM);
> +		return;
> =20
> -	__drm_atomic_helper_connector_state_init(&state->base, connector);
> +	if (connector->state) {
> +		__drm_atomic_helper_connector_destroy_state(connector->state);
> +		kfree(connector->state);
> +	}
> =20
> -	return &state->base;
> +	__drm_atomic_helper_connector_reset(connector, &state->base);
>  }
> =20
>  static struct drm_connector_state *
> @@ -816,10 +817,10 @@ tegra_dsi_connector_duplicate_state(struct drm_conn=
ector *connector)
>  }
> =20
>  static const struct drm_connector_funcs tegra_dsi_connector_funcs =3D {
> +	.reset =3D tegra_dsi_connector_reset,
>  	.detect =3D tegra_output_connector_detect,
>  	.fill_modes =3D drm_helper_probe_single_connector_modes,
>  	.destroy =3D tegra_output_connector_destroy,
> -	.atomic_create_state =3D tegra_dsi_connector_create_state,
>  	.atomic_duplicate_state =3D tegra_dsi_connector_duplicate_state,
>  	.atomic_destroy_state =3D drm_atomic_helper_connector_destroy_state,
>  	.late_register =3D tegra_dsi_late_register,

[Severity: High]
Are these two hunks an accidental revert of commit c5c0e4821938 ("drm/tegra:
Convert to atomic_create_state")?

In this tree struct drm_connector_funcs no longer has a .reset callback and
__drm_atomic_helper_connector_reset() has been removed, so this breaks the
build of drivers/gpu/drm/tegra/dsi.c.  Dropping .atomic_create_state also
loses -ENOMEM propagation on kzalloc_obj() failure in DRM core.

These two hunks are not mentioned in the commit message and should be
dropped.

> @@ -1013,7 +1014,7 @@ tegra_dsi_encoder_atomic_check(struct drm_encoder *=
encoder,
>  	 * Compute bit clock and round up to the next MHz.
>  	 */
>  	plld =3D DIV_ROUND_UP(state->bclk * 8, USEC_PER_SEC) * USEC_PER_SEC;
> -	state->period =3D DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld);
> +	state->period =3D DIV_ROUND_CLOSEST_ULL(1000000000000ULL, plld);
> =20
>  	err =3D mipi_dphy_timing_get_default(&state->timing, state->period);
>  	if (err < 0)

[Severity: Medium]
Can DIV_ROUND_CLOSEST_ULL() silently truncate plld on 64-bit Tegra SoCs?

DIV_ROUND_CLOSEST_ULL() requires a 32-bit divisor because do_div() casts it
to uint32_t.  On arm64 (Tegra132/Tegra210), plld is a 64-bit unsigned long
and tegra_dsi_connector_mode_valid() does not cap mode.clock.

For example, a custom mode with mode.clock =3D 715828 kHz on 4-lane RGB888
gives plld =3D 4295000000, which truncates to 32704 and computes state->per=
iod
as 30642964 ps instead of 233 ps.  The bogus timings still pass
mipi_dphy_timing_validate() and get programmed into the DSI hardware.

Using DIV64_U64_ROUND_CLOSEST(1000000000000ULL, plld) avoids the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-tegra-dsi-=
dphy-ps-v1-1-8b21cb036ae1@gmail.com?part=3D1
