Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C96606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOihwaSO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9144B1128AE;
	Thu, 10 Dec 2026 08:29:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45BD91128AB;
 Thu, 10 Dec 2026 08:29:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1EC7D41A91;
 Thu, 10 Dec 2026 08:29:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF10B1F0092B;
 Thu, 10 Dec 2026 08:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796891361;
 bh=x/Ra6wpUBtaquKf/zK1mnXNBJySnArnrT+GmZB+jMVw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QOihwaSOce640DjafPIck9/Dh4bG0VDR45MsNxGka19Wr6tn71SmYS5//j+uey5ad
 jmqZ/TpAltglBY1gb06to9y5XX726DVZnBeu0KsQQ6iHQKH0N9PNLx4NheQQsE26B7
 0j1tlZaRywBzO+5dCfahYCsJYnYNfdMG8efq7TMjTLoj3wLwjmekVGcCF3WeK6btK1
 bPBZgNXN33gNS3UmbqvchhgJuNK0dMNG6EUBHnAgx9PY9yWOki+AFfL8jUTBW1U46g
 roQ8mw2HX7Qkgn6c9P+uW4/IOw1aV42EJ+yYy4Yn4Z+Q7T80bE60RxdLshTbPVNiWP
 zDZVEAr8wCAGg==
Message-ID: <sashiko-outbox-260531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/13] drm/i915/dp: Factor out the DSC slice count
 and link bpp lookup
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-1-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-1-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:29:20 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dp: intel_dp_compute_dsc_slices_and_link_bpp() ignores
  slice_config
--

commit 7225cbc3ffa055d9133f8da8a4bde4847e3b83b4
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Factor out the DSC slice count and link bpp lookup

This commit factors out the DSC slice count and link bpp lookup from
intel_dp_compute_min_hblank() into a new helper
intel_dp_compute_dsc_slices_and_link_bpp().

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..d441f1d2d29e3 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3684,6 +3684,35 @@ intel_dp_queue_modeset_retry_for_link(struct intel=
_atomic_state *state,
>  	}
>  }
> =20
> +static int intel_dp_compute_dsc_slices_and_link_bpp(const struct intel_c=
rtc_state *crtc_state,
> +						    struct intel_connector *connector,
> +						    int *dsc_slices, int *link_bpp_x16)
> +{
> +	struct intel_display *display =3D to_intel_display(crtc_state);
> +	const struct drm_display_mode *adjusted_mode =3D
> +					&crtc_state->hw.adjusted_mode;
> +
> +	*dsc_slices =3D 0;
> +
> +	if (crtc_state->dsc.compression_enable) {
> +		*dsc_slices =3D intel_dp_dsc_get_slice_count(connector,
> +							   adjusted_mode->crtc_clock,
> +							   adjusted_mode->crtc_hdisplay,
> +							   intel_crtc_num_joined_pipes(crtc_state));
> +		if (!*dsc_slices) {
> +			drm_dbg(display->drm, "failed to calculate dsc slice count\n");
> +			return -EINVAL;
> +		}
> +
> +		*link_bpp_x16 =3D crtc_state->dsc.compressed_bpp_x16;
> +	} else {
> +		*link_bpp_x16 =3D intel_dp_output_format_link_bpp_x16(crtc_state->outp=
ut_format,
> +								    crtc_state->pipe_bpp);
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can intel_dp_compute_dsc_slices_and_link_bpp() read
intel_dsc_line_slice_count(&crtc_state->dsc.slice_config) instead of
recomputing the slice count with intel_dp_dsc_get_slice_count()?

crtc_state->dsc.compression_enable is only set in
intel_dp_dsc_compute_config() immediately after
intel_dp_dsc_get_slice_config() populates crtc_state->dsc.slice_config
with the same inputs.

Reading slice_config directly drops the unreachable -EINVAL error path
and lets this helper return void without taking a connector argument,
which also avoids looking up connector from an otherwise unused
conn_state in intel_dp_compute_min_hblank() and future callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D1
