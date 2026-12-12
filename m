Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949AC606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKIRjElS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81A8610E4C8;
	Sat, 12 Dec 2026 09:55:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36A0510E321;
 Sat, 12 Dec 2026 09:55:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6187360126;
 Sat, 12 Dec 2026 09:55:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E631F00936;
 Sat, 12 Dec 2026 09:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797069340;
 bh=byLUts20aSRotfsMXDqiOX+AG/2jIvUGpJd4gqMslhE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oKIRjElS7dFGWEcWtufeJG7oYFCHEAiPAW4WwBk69v4dcPCll1ToPX4AXytHYAMrV
 jHMLeSoZ4p89f4nUtyLi0AGHksLBZWSVwgkMsLKbIHcRhzQmh3eE947py+VU1p+Ifh
 rvnu5JMc2TJD9n2ruBdrBiMUVSnCNcz//6wUjt/RLWR08LP6eejlD4l/9a5VKTnIgA
 JNoDnCjf2/bbqI3k00OXo91mFwMs80nMW4/1+x1J8z+g+GwJuIfC7NN76i7ins9tpX
 dZVWnFVumaxC/VZNS5R0QMoJT/FxQRctcpL14eZOlIK56hlItemHS2OJatt75B1Hdz
 5TfpynQf8tJhw==
Message-ID: <sashiko-outbox-265332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/i915/pps: Skip unusable sequencers during
 initial selection
To: "Graham Mainwaring" <graham@mhn.org>, intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212092046.11598-2-graham@mhn.org>
References: <20261212092046.11598-1-graham@mhn.org>
 <20261212092046.11598-2-graham@mhn.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 09:55:39 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/pps: pps_init_late() reverts fallback PPS to invalid
  VBT PPS
- [Medium] drm/i915/pps: removing -ENODEV skips BIOS VDD cleanup on
  unusable PPS
- [Medium] drm/i915/pps: invalid VBT PPS 1 fallback can hijack real
  eDP's PPS 0
- [Low] drm/i915/pps: missing Fixes trailer for commit ba21bb24810f
--

commit 4f96d8a2ae28d4667b0596f5e7bd708a9d4a39ae
Author: Graham Mainwaring <graham@mhn.org>

> drm/i915/pps: Skip unusable sequencers during initial selection
>
> On a Dell Precision 5680 booted with the lid closed and a dock
> connected, i915 selects PPS 1 for DDI A, then rejects it as unusable
> and disables eDP. The panel stays black when the lid is opened.
>
> Validate the VBT selection before taking it and exclude unusable
> sequencers from the fallback scan. This lets the driver try PPS 0
> when PPS 1 is unavailable. Keep the existing checks for sequencers
> already assigned to another encoder.
>
> OpenAI Codex assisted with the code and commit message.
>
> Signed-off-by: Graham Mainwaring <graham@mhn.org>

[Severity: Low]
This looks like a bug fix for the unusable power sequencer check.
Should this include:

  Fixes: ba21bb24810f ("drm/i915: Reject unusable power sequencers")

> diff --git a/drivers/gpu/drm/i915/display/intel_pps.c b/drivers/gpu/drm/i=
915/display/intel_pps.c
> index cb240b7d4acf3..eb6b7ca961293 100644
> --- a/drivers/gpu/drm/i915/display/intel_pps.c
> +++ b/drivers/gpu/drm/i915/display/intel_pps.c

[ ... ]

> @@ -442,6 +441,10 @@ pps_initial_setup(struct intel_dp *intel_dp)
>  	if (drm_WARN_ON(display->drm, intel_dp->pps.pps_idx >=3D intel_num_pps(=
display)))
>  		intel_dp->pps.pps_idx =3D -1;
> =20
> +	if (intel_dp->pps.pps_idx >=3D 0 &&
> +	    !intel_pps_is_valid(display, intel_dp->pps.pps_idx))
> +		intel_dp->pps.pps_idx =3D -1;
> +
>  	/* VBT wasn't parsed yet? pick one where the panel is on */
>  	if (intel_dp->pps.pps_idx < 0)
>  		intel_dp->pps.pps_idx =3D bxt_initial_pps_idx(intel_dp, pps_has_pp_on);

[Severity: High]
Does pps_init_late() revert intel_dp->pps.pps_idx back to the unusable VBT
sequencer?

When pps_initial_setup() discards an invalid VBT selection and falls back to
PPS 0, connector->panel.vbt.backlight.controller remains 1.  Later in
intel_edp_init_connector(), intel_pps_init_late() calls pps_init_late()
without checking intel_pps_is_valid():

drivers/gpu/drm/i915/display/intel_pps.c:pps_init_late() {
    ...
	if (connector->panel.vbt.backlight.controller >=3D 0)
		intel_dp->pps.pps_idx =3D connector->panel.vbt.backlight.controller;
}

That fires the power sequencer mismatch drm_WARN and switches pps_idx back =
to
unusable PPS 1.  Because DP AUX probing during intel_edp_init_connector()
turned on EDP_FORCE_VDD and acquired intel_dp->pps.vdd_wakeref on PPS 0 whi=
le
intel_dp->pps.initializing was true, intel_pps_init_late() then checks
edp_have_panel_vdd() on PPS 1 instead of PPS 0.  EDP_FORCE_VDD stays stuck =
on
in PPS 0 and vdd_wakeref is leaked, firing drm_WARN_ON(display->drm,
intel_dp->pps.vdd_wakeref) on the next VDD enable.

Should pps_init_late() also validate connector->panel.vbt.backlight.control=
ler
with intel_pps_is_valid()?

[Severity: Medium]
Can falling back from an explicit invalid VBT PPS 1 assignment let a bogus
eDP port hijack PPS 0 from the real eDP panel?

intel_setup_outputs() initializes encoders sequentially in VBT child-device
order via intel_bios_for_each_encoder(display, intel_ddi_init), so
pps_in_use() only knows about eDP encoders already probed.  If a dual-eDP V=
BT
lists an unpopulated eDP port assigned to unusable PPS 1 ahead of the real
eDP port assigned to PPS 0, pps_in_use(intel_dp, 0) returns false and the
bogus port claims PPS 0.  It then reprograms PPS 0 delays and clears
EDP_FORCE_VDD on PPS 0 when DPCD probing fails, clobbering the real panel's
power sequencer state.

> @@ -468,9 +471,6 @@ pps_initial_setup(struct intel_dp *intel_dp)
>  	if (pps_in_use(intel_dp, intel_dp->pps.pps_idx))
>  		return -EBUSY;
> =20
> -	if (!intel_pps_is_valid(intel_dp))
> -		return -ENODEV;
> -
>  	return 0;
>  }

[Severity: Medium]
Does removing this -ENODEV return skip BIOS EDP_FORCE_VDD cleanup on an
unusable second PPS?

When PPS 0 is already owned and a second bogus eDP port specifies unusable
PPS 1, pps_initial_setup() now returns -EBUSY instead of -ENODEV.
intel_pps_init() skips pps_vdd_init() on -EBUSY, and
intel_edp_init_connector() jumps to out_fini_panel instead of out_vdd_off,
leaving BIOS-enabled EDP_FORCE_VDD on PPS 1 forced on indefinitely (the case
handled by commit ba21bb24810f ("drm/i915: Reject unusable power sequencers=
")).

This also makes the non-EBUSY if (ret) branch in intel_edp_init_connector()
unreachable dead code, since intel_pps_init() now only returns 0 or -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212092046.1159=
8-1-graham@mhn.org?part=3D1
