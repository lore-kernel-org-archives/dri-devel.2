Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C85E606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JilehlY8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F313910F548;
	Tue, 29 Dec 2026 10:40:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 326A110F548;
 Tue, 29 Dec 2026 10:40:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6A96160CD5;
 Tue, 29 Dec 2026 10:40:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3E01F000DC;
 Tue, 29 Dec 2026 10:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540841;
 bh=QrTP0XHDjpEz+lgcPRNh6dTPiF1cUNmtNiOFhdRn8qk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JilehlY8VXo6ZzwOVvpB9LB8rvsGyPXMVBgz6vKwmmZjlh6mGDDLo7mXDvmhxPOZu
 w23T6MGwEVaGSeW4qyPux9+XFi3OIncJU10hf8xL653yCPxUSC0WuFzqgqKvGJiPvf
 6mt2hHIILpubkAEl9GQEn0KzEZleT11veF3ffsmzrmW2xq4kD5bBhKEu/Hv6SZIOXn
 e42PkmUFpgiw1mprbrDHXZujjf6wu/4vImmfImadD4u4DQdjsIEbTarfScc9xmvmKt
 JhowTCUAbHKRo498Rq7+Nkh6T0tIk7R6UXlVkvv9GhDdfF0hJ7ZH9V0qd0srMQHKZg
 /NIi6zwyPIlYQ==
Message-ID: <sashiko-outbox-291373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/19] drm/i915/dp: Check the symbol TG fit in the
 remaining SST BW paths
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-8-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-8-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:40:40 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dp: eDP DSC BPP loop skips
  intel_dp_dsc_valid_compressed_bpp()
--

commit 512acba82590d27f3296b38ca19a4f30264e7519
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Check the symbol TG fit in the remaining SST BW paths

This commit checks the symbol timing generator fit in the eDP DSC mode
validation and compute config shortcuts, uses the symbol TG aware
bandwidth calculation for eDP link training fallback, and computes the
initial DP tunnel bandwidth using the symbol TG aware required rate.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index c381b85535449..b5493ab8e8227 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -2417,6 +2455,42 @@ static int dsc_compute_compressed_bpp(struct intel=
_atomic_state *state,
>  		if (!intel_dp_get_connector_max_link_config(connector, limits, &max_li=
nk_config))
>  			return -EINVAL;
> =20
> +		/*
> +		 * The link config search is bypassed, so check here that the
> +		 * stream fits the symbol TG, if it is used with the max link
> +		 * config, stepping down the bpp until it does.
> +		 */
> +		if (intel_dp_use_symbol_tg(connector, false,
> +					   drm_dp_is_uhbr_rate(max_link_config.rate))) {
> +			const struct drm_display_mode *adjusted_mode =3D
> +				&pipe_config->hw.adjusted_mode;
> +			int num_joined_pipes =3D intel_crtc_num_joined_pipes(pipe_config);
> +			int dsc_slice_count =3D
> +				intel_dp_dsc_get_slice_count(connector,
> +							     adjusted_mode->crtc_clock,
> +							     adjusted_mode->crtc_hdisplay,
> +							     num_joined_pipes);
> +
> +			if (!dsc_slice_count)
> +				return -EINVAL;
> +
> +			for (; max_bpp_x16 >=3D min_bpp_x16; max_bpp_x16 -=3D bpp_step_x16) {
> +				if (is_bw_sufficient_for_dsc_config(connector, false,
> +								    max_link_config.rate,
> +								    max_link_config.lane_count,
> +								    adjusted_mode->crtc_clock,
> +								    adjusted_mode->hdisplay,
> +								    adjusted_mode->htotal,
> +								    dsc_slice_count,
> +								    pipe_config->output_format,
> +								    max_bpp_x16, 0))
> +					break;
> +			}
> +
> +			if (max_bpp_x16 < min_bpp_x16)
> +				return -EINVAL;
> +		}

[Severity: Low]
Should this eDP step-down loop also filter candidates with
intel_dp_dsc_valid_compressed_bpp()?

The sibling loop below uses it to reject integer bpp when
force_dsc_fractional_bpp_en is set via the i915_dsc_fractional_bpp debugfs
file (also exposed on eDP).  Without it, stepping down max_bpp_x16 can
select an integer bpp even when fractional bpp is forced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D8
