Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D0E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Et5YRiSH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EA6A10EEBE;
	Tue, 22 Dec 2026 18:39:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC27110EE38;
 Tue, 22 Dec 2026 18:39:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9716B400B3;
 Tue, 22 Dec 2026 18:39:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54FBD1F000DA;
 Tue, 22 Dec 2026 18:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797964775;
 bh=Zm8gzyJJgPMFuf+3j/ep3ZFp83vN6iysioFJUVDf+Gw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Et5YRiSHsv0Xqaj0GqWiAzJt5AHpXscwGa773HvuS1fYOsgAEmHnk7yPboaqRW+Na
 frHYb5OGyJwvnnWbP18cSA8vPQlPOjJ4qd4kjQYStkqHA6fmbC2u1XjyFyxs/ltPKA
 XjU43MBTbzcwOmeqQQW1xf6sLNEDJrlu//ojldZuVLAscYa/AqUmmXYD7jeyvTcRuo
 IK8FfBnmsWNm7gzXRf2awiWaTu/s6JLwBPEcIpg3gtFVR9q1C+I04COK1IGINO3KKI
 0o1HN2YqALEFEkuRpeZFKM1KOm5oznwSeadEkIOmFX1qNiDCshMgnodWc445alVeER
 2APQknRzVxB4g==
Message-ID: <sashiko-outbox-284822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/20] drm/i915/alpm: Program zero-based silence period
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-3-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-3-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:39:34 +0000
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
- [Low] drm/i915/alpm: silence_period 256 truncates to 0 in u8 field
--

commit a27d87e4ab921f5039455e412c0cf11fd9879980
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Program zero-based silence period

This commit updates PORT_ALPM_CTL_SILENCE_PERIOD() to subtract one for the
zero-based field encoding and adjusts the bounds check in
_lnl_compute_aux_less_alpm_params() to allow 1 to 256 symbol clocks.

> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/=
i915/display/intel_alpm.c
> index d02a48aa2e4dd..6350bf119ffb9 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -134,7 +134,8 @@ _lnl_compute_aux_less_alpm_params(struct intel_dp *in=
tel_dp,
>  	lfps_half_cycle =3D get_lfps_half_cycle_clocks(crtc_state);
> =20
>  	if (aux_less_wake_lines > ALPM_CTL_AUX_LESS_WAKE_TIME_MASK ||
> -	    silence_period > PORT_ALPM_CTL_SILENCE_PERIOD_MASK ||
> +	    silence_period < 1 ||
> +	    silence_period > PORT_ALPM_CTL_SILENCE_PERIOD_MASK + 1 ||
>  	    lfps_half_cycle < 1 ||
>  	    lfps_half_cycle > PORT_ALPM_LFPS_CTL_LAST_LFPS_HALF_CYCLE_DURATION_=
MASK + 1)
>  		return false;

[Severity: Low]
Can a silence_period of 256 truncate to 0 in
crtc_state->alpm_state.silence_period_sym_clocks?

PORT_ALPM_CTL_SILENCE_PERIOD_MASK is 0xff, so this check now permits 256,
but silence_period_sym_clocks in struct intel_crtc_state is still a u8.
Storing 256 truncates it to 0, leaving the state corrupted and underflowing
(val) - 1 in PORT_ALPM_CTL_SILENCE_PERIOD() in intel_alpm_port_configure().

Widening silence_period_sym_clocks to u16 would avoid the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D2
