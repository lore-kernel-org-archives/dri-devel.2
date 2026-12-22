Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A4A606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uzax8tCP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 620A810FC2A;
	Tue, 22 Dec 2026 18:49:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D3F310FC2A;
 Tue, 22 Dec 2026 18:49:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C6039618E6;
 Tue, 22 Dec 2026 18:49:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719531F000E8;
 Tue, 22 Dec 2026 18:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965386;
 bh=9rr+XRC+Lo7ulXmiVi/2at6Zn6mhBPtl0lu21sXoN0M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Uzax8tCPIB82LecvUXMvhwV7a/Lzg0GSVr7GOU1Pj8+0w65MPA57oSzVMtJIqcysy
 QvurwvyySQe1vSta0JDPSy26/xPoCHSW2RN030NBVer0MJsQsy9Z2ad6aD50fbS1GV
 TFgGY27NJUvPg0zARdlAXJXG/ydxnQl/PsYTXPDUiZmMCRiFoOzQ6KplSPymJ9n2wR
 vitXz78g9zbVnrcnotGX+Zo1ut0Sa+RhrmiNBYZqGXUJwTQ2vP+h7z+hPkWtaOl41o
 g0+AL0V1XbvUUvSUdrR77RzvtsMzCB0RLHPtBIc1wFVGfQvBmZ10tt29ETzjWpy2qI
 huLZI06wvuO7g==
Message-ID: <sashiko-outbox-284850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 18/20] drm/i915/alpm: Compute ALPM config before PSR
 config
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-19-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-19-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:49:46 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/alpm: intel_alpm_compute_config() skips sink/LTTPR
  capability checks
--

commit b2b4151cc747033b23dbd1064c40c129734b34e0
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Compute ALPM config before PSR config

This commit adds intel_alpm_compute_config() to compute ALPM parameters and
LOBF configuration once before PSR config, storing aux_wake_possible and
aux_less_possible in crtc_state->alpm_state for alpm_config_valid() to use.

> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/=
i915/display/intel_alpm.c
> index a2a6b55dc1d53..b9f729dc1a69e 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
[ ... ]
> @@ -585,10 +584,36 @@ void intel_alpm_lobf_compute_config(struct intel_dp=
 *intel_dp,
>  	      intel_alpm_aux_less_wake_supported(intel_dp)))
>  		return;
> =20
> +	crtc_state->has_lobf =3D true;
> +}
> +
> +/*
> + * Compute the ALPM params and whether AUX wake / AUX-less ALPM is possi=
ble for
> + * the mode and the sink. PSR and Panel Replay use these to choose the f=
eature.
> + */
> +void intel_alpm_compute_config(struct intel_dp *intel_dp,
> +			       struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display =3D to_intel_display(intel_dp);
> +
> +	crtc_state->has_lobf =3D false;
> +	crtc_state->alpm_state.aux_wake_possible =3D false;
> +	crtc_state->alpm_state.aux_less_possible =3D false;
> +
> +	if (!intel_dp_is_edp(intel_dp) && !intel_alpm_is_possible(intel_dp, crt=
c_state))
> +		return;
> +
>  	if (!intel_alpm_compute_params(intel_dp, crtc_state))
>  		return;
> =20
> -	crtc_state->has_lobf =3D true;
> +	crtc_state->alpm_state.aux_wake_possible =3D true;
> +	crtc_state->alpm_state.aux_less_possible =3D
> +		DISPLAY_VER(display) >=3D 20 &&
> +		(intel_dp_is_edp(intel_dp) ||
> +		 (intel_alpm_is_possible(intel_dp, crtc_state) &&
> +		  intel_alpm_aux_less_wake_supported(intel_dp)));
> +
> +	intel_alpm_lobf_compute_config(intel_dp, crtc_state);
>  }

[Severity: Low]
Should intel_alpm_compute_config() check sink and LTTPR capabilities before
setting aux_wake_possible and aux_less_possible?

The comments state that these flags reflect both mode and sink support, yet
aux_wake_possible is set unconditionally without checking DP_ALPM_CAP or
LTTPR absence.  On an LTTPR link or AUX-less-only DP sink (or an eDP panel
without ALPM), aux_wake_possible still ends up true.

Similarly, aux_less_possible short-circuits on intel_dp_is_edp() without
checking intel_alpm_aux_less_wake_supported(), so AUX-wake-only eDP sinks
still get aux_less_possible set.  Current PSR callers pre-filter sink ALPM
caps at DPCD init, but these flags contradict their documented contract.

The intel_alpm_is_possible() check in the non-eDP branch of aux_less_possib=
le
is also redundant with the early return above.  Commit "drm/i915/alpm:
Introduce has_alpm to decouple from pr/psr2/lobf" later drops that redundant
call, though the missing sink and LTTPR checks remain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D18
