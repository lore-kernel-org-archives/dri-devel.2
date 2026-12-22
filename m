Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C800606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUWwABU9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3D9810EE24;
	Tue, 22 Dec 2026 18:38:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3CA610E405;
 Tue, 22 Dec 2026 18:38:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B47ED60CC4;
 Tue, 22 Dec 2026 18:38:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E4911F000D9;
 Tue, 22 Dec 2026 18:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797964712;
 bh=wg4xaTqsCeFslz8tU3SIBEWhzoci3NT89Hg7YpisPrc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iUWwABU9Ux31ivA2ksw94r00nD9wViuo6tt03AViqXwDG7F+VegFAXU/dy/gwy2HQ
 sDTyPmSAyz5Jqhkpzerwu1jEduF0eb2PBonKsvsz1jndqYASQlz010XoHkbnqAOC84
 e8WH95EvtTx65LBR4xcbtzyzYsP0jT74+mymTWV7sjNF2VuSmNDfGc03pmq9Y95i4W
 hcg09KG1eq3wU1nOTSGjKX3KSPd8l3HlCnz/990t8a5k5st6mTSN3OvostyKX8b0Tj
 vrm6j+G2B+9ILFqaWrAjIWHw9F2dsHjsMhllztTsprMXkK6WvZTIVNF8ARmIOGwwF7
 xGqHN2jHy1pKQ==
Message-ID: <sashiko-outbox-284819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/20] drm/i915/alpm: Refactor Auxless wake time
 calculation
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-9-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-9-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:38:31 +0000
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
  multiplier
--

commit 83d300396db5d81c90e614c3e7357f89d8df9b49
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Refactor Auxless wake time calculation

This commit splits the AUX-less wake time calculation in
_lnl_compute_aux_less_wake_time() into get_tphy2_p2_to_p0() and
get_establishment_period() helpers in preparation for Xe3p changes.

> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/=
i915/display/intel_alpm.c
> index 9dbd6d9bd6150..300ea34b3a01f 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -110,6 +110,25 @@ static int get_lfps_half_cycle_clocks(const struct i=
ntel_crtc_state *crtc_state)
>  		1000 / (2 * LFPS_CYCLE_COUNT);
>  }
> =20
> +static int get_tphy2_p2_to_p0(const struct intel_crtc_state *crtc_state)
> +{
> +	return 12 * 1000;
> +}
> +
> +static int get_establishment_period(const struct intel_crtc_state *crtc_=
state)
> +{
> +	int t1 =3D 50 * 1000;
> +	int tps4 =3D 252;
> +	/* port_clock is link rate in 10kbit/s units */
> +	int tml_phy_lock =3D 1000 * 1000 * tps4 / crtc_state->port_clock;
> +	int num_ml_phy_lock, tcds;
> +
> +	num_ml_phy_lock =3D 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
> +	tcds =3D num_ml_phy_lock * tml_phy_lock;
> +
> +	return SILENCE_PERIOD_TIME + t1 + tcds;
> +}
> +
>  /*
>   * AUX-Less Wake Time =3D CEILING( ((PHY P2 to P0) + tLFPS_Period, Max+
>   * tSilence, Max+ tPHY Establishment + tCDS) / tline)
> @@ -131,17 +150,11 @@ static int get_lfps_half_cycle_clocks(const struct =
intel_crtc_state *crtc_state)
>   */
>  static int _lnl_compute_aux_less_wake_time(const struct intel_crtc_state=
 *crtc_state)
>  {
> -	int tphy2_p2_to_p0 =3D 12 * 1000;
> -	int t1 =3D 50 * 1000;
> -	int tps4 =3D 252;
> -	/* port_clock is link rate in 10kbit/s units */
> -	int tml_phy_lock =3D 1000 * 1000 * tps4 / crtc_state->port_clock;
> -	int num_ml_phy_lock =3D 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
> -	int t2 =3D num_ml_phy_lock * tml_phy_lock;
> -	int tcds =3D 2 * t2;

[Severity: High]
Does get_establishment_period() accidentally drop the 2x multiplier on
tcds?

This reverts commit 0f1447018365 ("drm/i915/alpm: Fix tCDS multiplier in
AUX-less wake time"), underestimating aux_less_wake_lines programmed into
ALPM_CTL by lnl_alpm_configure() and risking Panel Replay flickering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D8
