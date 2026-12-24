Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB503606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzScD59O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2489B10FE09;
	Thu, 24 Dec 2026 09:13:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7286010E40B;
 Thu, 24 Dec 2026 09:13:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 43DB2409D3;
 Thu, 24 Dec 2026 09:13:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030301F000D9;
 Thu, 24 Dec 2026 09:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103590;
 bh=Xr+1SfYOTqrm2g0pwnXtUc6YGcFwu3EmhBjN/6hYPiE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dzScD59OgNLejlcbEiEzpmsD9WwJ7klML7fwr1h7qicgX5Z4Dpi2TyByuNEsbkPe1
 Ag+0MU9Bti4RCWsaJx+MwvUc1T3DGWeuF54uWqypdn4VwGaKIzIDxxUrUkRDwMhq/F
 dF3lMhOlAh9KmJk/H9EVrKkgN51U0MLSR7voUok0RNAuB2WwqxjpphN+20KxoQtxbP
 BdwiIYv7Onc+cg9FvveIx3HXZFxZBBpNzUANn9CR+Xyj2VgDa322QXgsnbopE5LRJG
 CltdZw6xD49CTzB3HD3MxHAj4cCjtPUm9pn+ZPjAt/sBMLd11wGSfIe0ZYVabtl5jm
 0+Xheg3uSVDcA==
Message-ID: <sashiko-outbox-287109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/19] drm/i915/dp: Factor out the DSC slice count
 and link bpp lookup
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-1-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-1-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:13:07 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dp: dead parameter and return path in
  intel_dp_compute_min_hblank()
--

commit bb3f82bd66e097154fc2dcc148355be954b1a976
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Factor out the DSC slice count and link bpp lookup

This commit factors the DSC slice count and link bpp calculation out of
intel_dp_compute_min_hblank() into intel_dp_compute_dsc_slices_and_link_bpp=
(),
reading the slice count from crtc_state->dsc.slice_config instead of
recomputing it.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..385732653ae03 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3684,13 +3684,25 @@ intel_dp_queue_modeset_retry_for_link(struct inte=
l_atomic_state *state,
>  	}
>  }
> =20
> +static void intel_dp_compute_dsc_slices_and_link_bpp(const struct intel_=
crtc_state *crtc_state,
> +						     int *dsc_slices, int *link_bpp_x16)
> +{
> +	if (crtc_state->dsc.compression_enable) {
> +		*dsc_slices =3D intel_dsc_line_slice_count(&crtc_state->dsc.slice_conf=
ig);
> +		*link_bpp_x16 =3D crtc_state->dsc.compressed_bpp_x16;
> +	} else {
> +		*dsc_slices =3D 0;
> +		*link_bpp_x16 =3D intel_dp_output_format_link_bpp_x16(crtc_state->outp=
ut_format,
> +								    crtc_state->pipe_bpp);
> +	}
> +}
> +
>  int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
>  				const struct drm_connector_state *conn_state)
>  {
>  	struct intel_display *display =3D to_intel_display(crtc_state);
>  	const struct drm_display_mode *adjusted_mode =3D
>  					&crtc_state->hw.adjusted_mode;
> -	struct intel_connector *connector =3D to_intel_connector(conn_state->co=
nnector);

[ ... ]

> @@ -3712,22 +3723,7 @@ int intel_dp_compute_min_hblank(struct intel_crtc_=
state *crtc_state,
>  	if (!is_mst && !intel_dp_is_uhbr(crtc_state))
>  		return 0;
> =20
> -	if (crtc_state->dsc.compression_enable) {
> -		dsc_slices =3D intel_dp_dsc_get_slice_count(connector,
> -							  adjusted_mode->crtc_clock,
> -							  adjusted_mode->crtc_hdisplay,
> -							  num_joined_pipes);
> -		if (!dsc_slices) {
> -			drm_dbg(display->drm, "failed to calculate dsc slice count\n");
> -			return -EINVAL;
> -		}
> -	}
> -
> -	if (crtc_state->dsc.compression_enable)
> -		link_bpp_x16 =3D crtc_state->dsc.compressed_bpp_x16;
> -	else
> -		link_bpp_x16 =3D intel_dp_output_format_link_bpp_x16(crtc_state->outpu=
t_format,
> -								   crtc_state->pipe_bpp);
> +	intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, &dsc_slices, &link=
_bpp_x16);

[Severity: Low]
Can intel_dp_compute_min_hblank() now drop its unused conn_state parameter
and return void?

With intel_dp_dsc_get_slice_count() removed, conn_state is no longer used
and every path in intel_dp_compute_min_hblank() returns 0, leaving dead
error checks in both callers (intel_dp_compute_config() and
mst_stream_compute_link_for_joined_pipes() in intel_dp_mst.c).

The initial assignment dsc_slices =3D 0 in intel_dp_compute_min_hblank() is
also redundant now that intel_dp_compute_dsc_slices_and_link_bpp() assigns
*dsc_slices in both branches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D1
