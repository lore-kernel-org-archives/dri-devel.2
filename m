Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15622606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+02lJ3l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78F8210E19F;
	Wed, 16 Dec 2026 11:04:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A52110E19F;
 Wed, 16 Dec 2026 11:04:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 59CB4609EC;
 Wed, 16 Dec 2026 11:04:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB20E1F00936;
 Wed, 16 Dec 2026 11:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797419057;
 bh=c8qxwlkmL5MKuq4iDwZ3naxNQCrTPgyfpG6bk1cai1U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=D+02lJ3l7Fs2kRSQojo7EeLCF/I23tihMOX2hdfUTA9+KmOBO0ALQgNASyVCLjJ9A
 iOw2Vpux+x+WisxsgkRCDfWkRIBMDymSiNF1m+MSPn1zYoWWcjKnGphxBh8Fc8zV/S
 ieIOrTezu5hCpPbjXZsrCZgAOlTtYuOQNytSnGAivr0fwgeC37LX/95/RtqU1puG2/
 g4NwjeDHA9xc7gP1BmWw62L+31dOT4pGefkMTlTc+MiZADYFvxpa726/mdOyqrACJg
 vJk4X52K9Ah2DKywTqnZYYah3RuTjq68cLhTUuaZhLIzdJqgvlUbeHOLGSAPiHP76+
 kdNr9mjCVVNLQ==
Message-ID: <sashiko-outbox-272836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/5] drm/i915/display: Force a full modeset on HDR
 metadata change
To: "Yitian Shao" <fighters390@qq.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_E7D25D7A81497E84C9B3FBDD88F7A8255506@qq.com>
References: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
 <tencent_E7D25D7A81497E84C9B3FBDD88F7A8255506@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:04:16 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: over-broad full modeset on AUX HDR metadata changes
--

commit e5504c44ee0eb9aaf8dd5905863533faac917aae
Author: Yitian Shao <fighters390@qq.com>

drm/i915/display: Force a full modeset on HDR metadata change

This commit flags connectors_changed instead of mode_changed in
intel_digital_connector_atomic_check() when HDR metadata changes on a
connector using the Intel AUX HDR backlight interface, forcing a full
modeset so intel_dp_aux_hdr_enable_backlight() runs.

> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/dr=
m/i915/display/intel_atomic.c
> index b042c3cc78e11..d1cbae3519095 100644
> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c

[ ... ]

> @@ -141,10 +142,24 @@ int intel_digital_connector_atomic_check(struct drm=
_connector *conn,
>  	    new_conn_state->base.picture_aspect_ratio !=3D old_conn_state->base=
.picture_aspect_ratio ||
>  	    new_conn_state->base.content_type !=3D old_conn_state->base.content=
_type ||
>  	    new_conn_state->base.scaling_mode !=3D old_conn_state->base.scaling=
_mode ||
> -	    new_conn_state->base.privacy_screen_sw_state !=3D old_conn_state->b=
ase.privacy_screen_sw_state ||
> -	    !drm_connector_atomic_hdr_metadata_equal(old_state, new_state))
> +	    new_conn_state->base.privacy_screen_sw_state !=3D
> +	    old_conn_state->base.privacy_screen_sw_state)
>  		crtc_state->mode_changed =3D true;
> =20
> +	if (!drm_connector_atomic_hdr_metadata_equal(old_state, new_state)) {
> +		/*
> +		 * The Intel AUX HDR interface sets up the PQ decode and the
> +		 * segmented backlight as well, so the TCON has to be
> +		 * reprogrammed even when nothing else changes. Force a full
> +		 * modeset via connectors_changed so that
> +		 * intel_dp_aux_hdr_enable_backlight() always runs.
> +		 */
> +		if (intel_dp_aux_is_hdr_backlight(to_intel_connector(conn)))
> +			crtc_state->connectors_changed =3D true;
> +		else
> +			crtc_state->mode_changed =3D true;
> +	}

[Severity: Medium]
Should connectors_changed only be set when AUX TCON state actually changes?

On panels with supports_sdp_colorimetry, intel_dp_aux_fill_hdr_tcon_params()
sets INTEL_EDP_HDR_TCON_SDP_OVERRIDE_AUX.  An HDR-to-HDR metadata update
then uses the Gamut Metadata SDP already programmed during fastset without
requiring any AUX TCON reprogramming.

Since 82ab75c4520c ("drm/i915/display: Allow fastset for change in HDR
infoframe"), those updates ran as fastsets.  With connectors_changed set,
commits without DRM_MODE_ATOMIC_ALLOW_MODESET regress with -EINVAL in
drm_atomic_check_only(), and allowed modesets stall on a panel power cycle.

Restricting connectors_changed to intel_dp_in_hdr_mode() transitions (or
max_cll/max_fall changes when INTEL_EDP_HDR_TCON_SDP_OVERRIDE_AUX is not
set) and using mode_changed otherwise would preserve fastset when TCON state
is unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_6D02E7B9E38=
ED8BBD6722DC930DDCD242605@qq.com?part=3D5
