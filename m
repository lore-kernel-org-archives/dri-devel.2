Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25A6606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joB8NUKT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E71610F52D;
	Tue, 29 Dec 2026 10:37:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF86610E11F;
 Tue, 29 Dec 2026 10:37:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9333341111;
 Tue, 29 Dec 2026 10:37:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E771F000DA;
 Tue, 29 Dec 2026 10:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540624;
 bh=iRrzILRs1V9pN6ZK7QXi6H//up7mwEO2caewjhTtK0s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=joB8NUKTY0Qm/M37dkzXdaG3K9Sx/c+nwJNUVW3oq6xAtArA4KzOYqMrfJGtjDyR9
 rYiar2yl83qt6WCv24pS/xbvSRheGIgWIqwGNpv9mEzrNLp5yE7lJqqNnaAlV40Ot2
 OOR5lZB0EhFgBi6bteachMDuqJOOz25c0F+6byfNJpwg9NdJDJH0MVvojVTfC+QYFa
 pjKNhu/O1upcWzdj4pDy75SDyApLzeRy/W/C/L4v7LX6ogjhXrInyhpsvbiBh9LSiI
 Z1h7EOHXIDbCwZ0NZCwE5UXikCXgwoe86xwecH3p+Ca9irCT99C8MmXurhZHui98ap
 HMdj9yRDFInZw==
Message-ID: <sashiko-outbox-291364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/19] drm/i915/dp: Pass the stream timings to the BW
 calculations
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-6-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-6-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:37:03 +0000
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
- [Medium] drm/i915/dp: FEC overhead leaks into uncompressed MST
  mode_rate check
--

commit f57d7b1f25af91d2d8efa4b82bbec270cd517777
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Pass the stream timings to the BW calculations

This patch adds intel_dp_stream_link_required() taking stream timings,
output format, DSC slice count, and MST status, and switches DP mode
validation, link configuration, and tunnel bandwidth callers to use it.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/dr=
m/i915/display/intel_dp_mst.c
> index d9e2de24907e3..f7151120ac7cf 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c

[ ... ]

> @@ -1626,9 +1624,10 @@ mst_connector_mode_valid_ctx(struct drm_connector =
*_connector,
>  			if (!drm_dp_is_uhbr_rate(max_link_clock))
>  				bw_overhead_flags |=3D DRM_DP_BW_OVERHEAD_FEC;
> =20
> -			dsc =3D intel_dp_mode_valid_with_dsc(connector,
> +			dsc =3D intel_dp_mode_valid_with_dsc(connector, true,
>  							   max_link_clock, max_lanes,
>  							   target_clock, mode->hdisplay,
> +							   mode->htotal,
>  							   num_joined_pipes,
>  							   INTEL_OUTPUT_FORMAT_RGB, pipe_bpp,
>  							   bw_overhead_flags);
> @@ -1639,7 +1638,28 @@ mst_connector_mode_valid_ctx(struct drm_connector =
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
Does moving mode_rate into the loop leak DRM_DP_BW_OVERHEAD_FEC into the
uncompressed stream check?

On an 8b/10b MST link with a DSC- and FEC-capable hub that lacks
passthrough_aux, the supports_dsc block sets DRM_DP_BW_OVERHEAD_FEC in the
function-scoped bw_overhead_flags before the else branch computes mode_rate
for an uncompressed 18 bpp stream (rate_slice_count =3D=3D 0).

intel_dp_link_bw_overhead() then applies the FEC overhead floor (~2.85%)
even though intel_dp_needs_8b10b_fec() does not enable FEC for uncompressed
8b/10b streams without DSC.

Since the old !dsc guard on mode_rate > max_rate is also gone, valid
uncompressed modes near the link bandwidth ceiling can be rejected with
MODE_CLOCK_HIGH, contradicting the no-functional-change claim in the commit
message.

Keeping DRM_DP_BW_OVERHEAD_FEC in a local flags variable for compressed
calculations, as intel_dp_mode_valid_format() does, would avoid tainting the
uncompressed check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D6
