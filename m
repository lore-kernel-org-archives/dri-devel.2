Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A68606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gn2oIEnA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6ED110FE14;
	Thu, 24 Dec 2026 09:15:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C37BC10FE13;
 Thu, 24 Dec 2026 09:15:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D480761B45;
 Thu, 24 Dec 2026 09:15:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672831F000DA;
 Thu, 24 Dec 2026 09:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103728;
 bh=0p7Hf0UVPF1VRr3WYIoIH5to5VayXJATJjeq5eMK64A=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Gn2oIEnATzmjqwnz1FFgrqinQ1ThbyHpF0kyKRFmIq3gA3tVfo0xI1Vdi4BrXMHdq
 a3AW8i7EpHJfUloGRApYQA9Ue4W7Ystiy74OmYXAKAwEEB7psGRONabc5mmrjbheBq
 k0frOGiqiiIhAVX9+zlQOfpQbnLSQosTvDc2xlf42i1aw3xboxWcaqkaZWmov1tnSp
 ZpcltoUoJjLLE6loJXmKVUntHarMS8NILKg1cuF7kTqkJF+Gu4lMAMB8rgZyvaH5Ww
 68AgE+METGRUYexSl+N+QUS0U4DdzTdpletrRcch066LCTdtEUxuUz9ijV9la0mm/q
 5m6eP7iWa77Zg==
Message-ID: <sashiko-outbox-287113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/19] drm/i915/dp: Pass the stream timings to the BW
 calculations
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-6-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-6-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:15:27 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/dp: SST attached_connector used for MST pipes in
  tunnel BW alloc
- [Medium] drm/i915/dp: zero DSC slice estimate for MST joiner modes
--

commit 0a3a944dcf34fceb0333c6b2e31fd7b7b7ff957d
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Pass the stream timings to the BW calculations

This commit introduces intel_dp_stream_link_required() taking the
connector, is_mst, Htotal, DSC slice count and output format, and switches
mode validation, link config search, DSC BW checks, eDP link training
fallback and DP tunnel BW computation to use it.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/dr=
m/i915/display/intel_dp_mst.c
> index 0d9f0b653fba7..c85b060a1dad7 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c

[ ... ]

> @@ -1570,10 +1571,23 @@ mst_connector_mode_valid_ctx(struct drm_connector=
 *_connector,
> =20
>  	max_rate =3D intel_dp_max_link_data_rate(intel_dp,
>  					       max_link_clock, max_lanes);
> -	mode_rate =3D intel_dp_link_required(max_link_clock, max_lanes,
> -					   mode->clock, mode->hdisplay,
> -					   min_link_bpp_x16,
> -					   bw_overhead_flags);
> +	/*
> +	 * The compressed stream's slice count depends on the joiner candidate,
> +	 * use the one for a single pipe as an estimate in the compressed case.
> +	 */
> +	if (supports_dsc && connector->mst.port->passthrough_aux)
> +		est_slice_count =3D intel_dp_dsc_get_slice_count(connector,
> +							       mode->clock,
> +							       mode->hdisplay, 1);
> +
> +	mode_rate =3D intel_dp_stream_link_required(connector, true,
> +						  max_link_clock, max_lanes,
> +						  mode->clock, mode->hdisplay,
> +						  mode->htotal,
> +						  est_slice_count,
> +						  INTEL_OUTPUT_FORMAT_RGB,
> +						  min_link_bpp_x16,
> +						  bw_overhead_flags);

[Severity: Medium]
Can est_slice_count end up as 0 here for MST joiner modes that need more
than 4 DSC slices?

With num_joined_pipes hardcoded to 1, intel_dp_dsc_get_slice_config() caps
slices_per_line at 4 and returns false when min_slice_count exceeds 4,
making intel_dp_dsc_get_slice_count() return 0.  Calling
intel_dp_stream_link_required() with dsc_slice_count =3D=3D 0 and a compres=
sed
min_link_bpp_x16 will take the uncompressed path once symbol TG BW
accounting is added, omitting per-slice chunk rounding and EOC overhead.

On platforms with uncompressed joiner where intel_dp_joiner_needs_dsc() is
false for 2 pipes, a candidate whose real DSC rate exceeds max_rate can
then slip past the mode_rate > max_rate && !dsc check and be reported as
MODE_OK.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c b/drivers/gpu=
/drm/i915/display/intel_dp_tunnel.c
> index 2199396345646..1924cc3f150cb 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
> @@ -153,7 +153,8 @@ static int allocate_initial_tunnel_bw_for_pipes(struc=
t intel_dp *intel_dp, u8 pi
>  	for_each_intel_crtc_in_pipe_mask(display, crtc, pipe_mask) {
>  		const struct intel_crtc_state *crtc_state =3D
>  			to_intel_crtc_state(crtc->base.state);
> -		int stream_bw =3D intel_dp_config_required_rate(crtc_state);
> +		int stream_bw =3D intel_dp_config_required_rate(intel_dp->attached_con=
nector,
> +							      crtc_state);

[Severity: High]
Can allocate_initial_tunnel_bw_for_pipes() pass the root SST
intel_dp->attached_connector here for an active MST pipe?

allocate_initial_tunnel_bw() populates pipe_mask via
intel_dp_get_active_pipes() -> intel_dp_has_connector(), which includes
active MST stream encoders.  For those pipes, crtc_state has
INTEL_OUTPUT_DP_MST set, while intel_dp->attached_connector has a NULL
mst.dp.

When intel_dp_config_required_rate() forwards connector and is_mst to
intel_dp_stream_link_required() using the same
is_mst ? connector->mst.dp : intel_attached_dp(connector) lookup
introduced in is_bw_sufficient_for_dsc_config(), this evaluates to NULL
and causes a NULL pointer dereference on symbol TG platforms, as well as
checking per-connector state on the SST connector instead of the MST
connector.

Passing the per-pipe intel_connector here and using
intel_attached_dp(connector) (which already checks connector->mst.dp)
would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D6
