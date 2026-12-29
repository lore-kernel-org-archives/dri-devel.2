Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A152606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJEWUVpB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFE6110F6B9;
	Tue, 29 Dec 2026 15:08:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8048310F6A7;
 Tue, 29 Dec 2026 15:07:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 47999435AE;
 Tue, 29 Dec 2026 15:07:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0669A1F000D9;
 Tue, 29 Dec 2026 15:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798556879;
 bh=HzqbvwT6Zjx/eVjKYigUekQ98rFVA+2uktdG0i3pwRE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MJEWUVpB/fXxa320QOUPTUTmWA3X4zo9opo2t3+fSws5qxONFPGB39VbvcdD45xhH
 PwlgpN7lHak8QAh86XfIKhEyKHbF/S0+qsgsar/qFy+Iv+aJZxApi92elws2QEomLk
 wUuGkES62XCTUvyLphBRmdjhx0JwhaBJJXsx1BbhtQ2ADADPjUUwV2WcofHi04dcAY
 mLoZgTQb8pD+MK3SVs41VDPAt0GF3XpstKpW3Ip8SCs5oNJqguNVbXD68HBM5ywChf
 3StqDVwU7Dl+yxvDrp9eYZH1/qFTRAUEu73oABXug8bAfFl2BZbknhhTPCAzA2KrL8
 lP3mWWJSZ2+rw==
Message-ID: <sashiko-outbox-291685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/19] drm/i915/dp: Pass the stream timings to the
 BW calculations
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-6-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v10-6-cdaa1f51f953@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:07:58 +0000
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
- [Medium] drm/i915/dp_mst: mode validation omits FEC and ignores DSC
  failure
--

commit 3e70dad535069a3fcf52781fdeb72d14fa5c4138
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Pass the stream timings to the BW calculations

This commit introduces intel_dp_stream_link_required() taking the
connector, MST flag, Htotal, DSC slice count, and output format, and
switches DP mode validation, link config search, eDP link training
fallback, and DP tunnel BW calculations to use it.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/dr=
m/i915/display/intel_dp_mst.c
> index d9e2de24907e3..b7f3d25bd1a18 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c

[ ... ]

> @@ -1623,15 +1622,18 @@ mst_connector_mode_valid_ctx(struct drm_connector=
 *_connector,
>  								       mode->hdisplay,
>  								       num_joined_pipes);
> =20
> +			/* FEC is used only for the compressed streams */
> +			dsc_bw_overhead_flags =3D bw_overhead_flags;
>  			if (!drm_dp_is_uhbr_rate(max_link_clock))
> -				bw_overhead_flags |=3D DRM_DP_BW_OVERHEAD_FEC;
> +				dsc_bw_overhead_flags |=3D DRM_DP_BW_OVERHEAD_FEC;
> =20
> -			dsc =3D intel_dp_mode_valid_with_dsc(connector,
> +			dsc =3D intel_dp_mode_valid_with_dsc(connector, true,
>  							   max_link_clock, max_lanes,
>  							   target_clock, mode->hdisplay,
> +							   mode->htotal,
>  							   num_joined_pipes,
>  							   INTEL_OUTPUT_FORMAT_RGB, pipe_bpp,
> -							   bw_overhead_flags);
> +							   dsc_bw_overhead_flags);
>  		}
> =20
>  		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
> @@ -1639,7 +1641,28 @@ mst_connector_mode_valid_ctx(struct drm_connector =
*_connector,
>  			continue;
>  		}
> =20
> -		if (mode_rate > max_rate && !dsc) {
> +		/*
> +		 * The compressed stream's slice count depends on the joiner
> +		 * candidate, so calculate the required BW for each of them.
> +		 * Without a usable slice count the stream can't be compressed.
> +		 */
> +		if (min_link_bpp_is_compressed && dsc_slice_count) {
> +			rate_slice_count =3D dsc_slice_count;
> +			rate_bpp_x16 =3D min_link_bpp_x16;
> +		} else {
> +			rate_slice_count =3D 0;
> +			rate_bpp_x16 =3D fxp_q4_from_int(18);
> +		}
> +
> +		mode_rate =3D intel_dp_stream_link_required(connector, true,
> +							  max_link_clock, max_lanes,
> +							  mode->clock, mode->hdisplay,
> +							  mode->htotal,
> +							  rate_slice_count,
> +							  INTEL_OUTPUT_FORMAT_RGB,
> +							  rate_bpp_x16,
> +							  bw_overhead_flags);
> +		if (mode_rate < 0 || mode_rate > max_rate) {
>  			*status =3D MODE_CLOCK_HIGH;
>  			continue;
>  		}

[Severity: Medium]
Can this mode_rate check accept an un-modesetable 8b/10b MST mode when
intel_dp_mode_valid_with_dsc() fails?

intel_dp_mode_valid_with_dsc() can return false with a non-zero
dsc_slice_count when DRM_DP_BW_OVERHEAD_FEC pushes the compressed rate
over max_rate.

Because the check below tests dsc_slice_count instead of dsc and passes
bw_overhead_flags without DRM_DP_BW_OVERHEAD_FEC, a single-pipe
passthrough candidate whose uncompressed 18 bpp rate exceeds max_rate can
still return MODE_OK and then fail atomic modeset.

Separately, falling back to 18 bpp when min_link_bpp_is_compressed is
true and dsc_slice_count is 0 rejects candidates that previously passed
with min_link_bpp_x16, which is a functional change despite the commit
message stating there is none.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v10-0-cdaa1f51f953@intel.com?part=3D6
