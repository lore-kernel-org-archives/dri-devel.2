Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE74B606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOEP1OU1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44AC010F020;
	Tue, 22 Dec 2026 18:44:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8750E10EC2D;
 Tue, 22 Dec 2026 18:44:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A7BB6057A;
 Tue, 22 Dec 2026 18:44:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C97C1F000D9;
 Tue, 22 Dec 2026 18:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965045;
 bh=DGnpyoe7UFeRAdGKdka4S/tE+AhKFwvdnNVY7P5fip4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FOEP1OU10LStJ9kn4wsk9QuWPSTLp5eeGLYCpZvObywWrYqHwjFwmik+b70QEmvuv
 Aan4y1WGuqHcL1Bf+nBfw79z+A9+uH+hzVVDbxA/3ehsBSWdHuEsbPytiIVpY1KLqf
 YuxJlf1DcVQRlf0mDJIZfq6mTSPEzl/VXbtFJP4d2YOhsTC5rqzSMTU8aWVB754lUy
 P/HS3ZvIFtW1ojQEqFPSf55Gr6xCIpaRc/gbSZKKT+GMR96QHFOJsOaQnkO9jFaHSQ
 uT1lF12nI+r3fW0bz+xP5Xm0PQt5k09uHecLrCPinjoI2RhMxhFlx46jqr5XnhETmO
 InubaMeqixzCA==
Message-ID: <sashiko-outbox-284839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/20] drm/i915/alpm: Auxless wake time calculation
 for Xe3p
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-10-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-10-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:44:05 +0000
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
- [High] drm/i915/alpm: get_establishment_period() drops 2x tCDS
  multiplier for eDP
--

commit d23ed9bea4613dabedb23b9b57b94bf213e61524
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Auxless wake time calculation for Xe3p

This commit updates the AUX-less ALPM wake time calculation for Xe3p and
DP 2.1, adjusting the PHY P2-to-P0 latency, ML_PHY_LOCK length for UHBR
rates, and establishment period when LTTPRs are present.

> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/=
i915/display/intel_alpm.c
> index 300ea34b3a01f..458a81ce53ef6 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -104,28 +104,88 @@ static int get_lfps_cycle_time(const struct intel_c=
rtc_state *crtc_state)

[ ... ]

> -static int get_establishment_period(const struct intel_crtc_state *crtc_=
state)
> +static int get_establishment_period(struct intel_dp *intel_dp,
> +				    const struct intel_crtc_state *crtc_state)
>  {
> +	struct intel_display *display =3D to_intel_display(intel_dp);
>  	int t1 =3D 50 * 1000;
> -	int tps4 =3D 252;
> -	/* port_clock is link rate in 10kbit/s units */
> -	int tml_phy_lock =3D 1000 * 1000 * tps4 / crtc_state->port_clock;
> +	/*
> +	 * port_clock is link rate in 10kbit/s units, so tML_PHY_LOCK in ns is
> +	 * ML_PHY_LOCK Length * Rate Div * 100000 / port_clock
> +	 */
> +	int tml_phy_lock =3D get_ml_phy_lock_len(crtc_state) *
> +		intel_dp_link_symbol_size(crtc_state->port_clock) * 100000 /
> +		crtc_state->port_clock;
> +	int lttpr_count =3D 0;
>  	int num_ml_phy_lock, tcds;
> =20
> -	num_ml_phy_lock =3D 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP)) {
> +		num_ml_phy_lock =3D 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
> +	} else {
> +		num_ml_phy_lock =3D 7;
> +
> +		lttpr_count =3D drm_dp_lttpr_count(intel_dp->lttpr_common_caps);
> +		if (lttpr_count < 0) {
> +			drm_dbg_kms(display->drm,
> +				    "Invalid LTTPR count (%pe), assuming no LTTPR\n",
> +				    ERR_PTR(lttpr_count));
> +			lttpr_count =3D 0;
> +		}
> +	}
> +
>  	tcds =3D num_ml_phy_lock * tml_phy_lock;
> =20
> +	if (lttpr_count > 0) {
> +		/*
> +		 * tlw and tcs values are taken from DP2.1 spec. The minimum
> +		 * establishment period with LTTPRs is defined with the max
> +		 * silence and LFPS periods, not the ones programmed to the PHY.
> +		 */
> +		int tlw =3D 13000;
> +		int tcs =3D 10000;
> +		int tlfps_period =3D get_lfps_cycle_max_time(crtc_state);
> +		int tdcs =3D SILENCE_PERIOD_MAX_TIME + t1 + tcs +
> +			   (lttpr_count - 1) * (tlw + tlfps_period);
> +		int tacds =3D 70000;
> +		int tds =3D 7 * tml_phy_lock;
> +
> +		/* tdrl is same as tcds */
> +		return tlw + tlfps_period + tdcs + tacds +
> +		       (lttpr_count - 1) * tds + tcds;
> +	}
> +
> +	/* TODO: Add a check for data realign by DPCD 0x116[3] */
>  	return SILENCE_PERIOD_TIME + t1 + tcds;
>  }

[Severity: High]
Should tcds still be multiplied by 2 for eDP here?

Commit 0f1447018365 ("drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
time") set tcds to 2 * t2 for the default DPCD 0x116 bit 3 =3D=3D 0 case,
matching the comment still above _lnl_compute_aux_less_wake_time().
intel_alpm_enable_sink() still leaves bit 3 clear.

Earlier commit "drm/i915/alpm: Refactor Auxless wake time calculation"
dropped the 2x multiplier, and this patch keeps tcds at 1 * t2.  This
underestimates the eDP AUX-less wake time and can reintroduce flickering
with Panel Replay enabled.

Since the LTTPR branch reuses tcds as tdrl, the 2x multiplier should only
apply to the eDP path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D9
