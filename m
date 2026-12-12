Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1727606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRLqOnl3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A22E10EE6B;
	Sat, 12 Dec 2026 10:13:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D659A10EE58;
 Sat, 12 Dec 2026 10:12:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F0AB161B30;
 Sat, 12 Dec 2026 10:12:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1AB1F00936;
 Sat, 12 Dec 2026 10:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797070374;
 bh=7QDhNeCdlrJhvM8L7Y0suXk5LbyjL5syX7GaSFfmJhA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DRLqOnl3Ira5FcREtDFkUIRsfofCXKPHBPwfeh5ITv0G5wCBTpL1GtMRVJw9UDp49
 YeXCeY3N3BVBlfleErBFMuHSOzc7E98wY5HlYTIFderehxOobT20u9lcAG5q/y3MFX
 whTuibMRfM8PDdZioU0VmzAG3o9jFyHVxtyZgefaZPXmXERCEiAginVqZRiHKxt9Ys
 aNPdxNv+1sH11dQ4q32vMoKpSCnQJ+OC812Xnj16Frc8ch7bjRqoqk6kN4hzrL7e5X
 G2Z+MBrPNUlOPeE3Krca7U9nBTrlcN5VJPHPmYSao1hnUkNXsrXoXnnr6SPzoeH5TD
 3yKMGsxg1ihew==
Message-ID: <sashiko-outbox-265368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/i915/pps: Use the eDP power-up limit for cold
 AUX probing
To: "Graham Mainwaring" <graham@mhn.org>, intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212092046.11598-3-graham@mhn.org>
References: <20261212092046.11598-1-graham@mhn.org>
 <20261212092046.11598-3-graham@mhn.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:12:54 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/pps: pps_init_late() unvalidated pps_idx overwrite
  leaks VDD
- [Medium] drm/i915/pps: removing -ENODEV skips BIOS VDD cleanup on
  unusable PPS
--

commit 4f96d8a2ae28d4667b0596f5e7bd708a9d4a39ae
Author: Graham Mainwaring <graham@mhn.org>

drm/i915/pps: Skip unusable sequencers during initial selection

This commit validates the VBT-selected power sequencer in
pps_initial_setup() and skips invalid sequencers in bxt_initial_pps_idx()
instead of returning -ENODEV at the end of pps_initial_setup().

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
Doesn't pps_init_late() overwrite intel_dp->pps.pps_idx back to the
invalid VBT controller and leak the VDD wakeref?

When pps_initial_setup() rejects an invalid
connector->panel.vbt.backlight.controller and falls back to PPS 0,
connector->panel.vbt.backlight.controller itself is left unchanged.
During eDP probe, AUX transfers enable EDP_FORCE_VDD on PPS 0 and acquire
intel_dp->pps.vdd_wakeref, which stays active while
intel_dp->pps.initializing is true.

At the end of probe, intel_pps_init_late() calls pps_init_late(), which
unconditionally restores the unvalidated VBT controller:

drivers/gpu/drm/i915/display/intel_pps.c:pps_init_late() {
    ...
	if (connector->panel.vbt.backlight.controller >=3D 0)
		intel_dp->pps.pps_idx =3D connector->panel.vbt.backlight.controller;
}

That switches the encoder back to the unusable sequencer (breaking the
eDP display), leaves EDP_FORCE_VDD stuck on PPS 0, and causes
intel_pps_init_late()'s edp_have_panel_vdd() check to read the new PPS
and skip edp_panel_vdd_schedule_off().  The next
intel_pps_vdd_on_unlocked() then hits
drm_WARN_ON(display->drm, intel_dp->pps.vdd_wakeref) and leaks the AUX
power domain wakeref.

Should pps_init_late() validate the VBT controller against
intel_num_pps(), intel_pps_is_valid(), and pps_in_use(), and disable VDD
on the previous sequencer before switching?

[ ... ]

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
Does removing the -ENODEV return regress commit ba21bb24810f
("drm/i915: Reject unusable power sequencers") by leaving BIOS-enabled
EDP_FORCE_VDD asserted on an unusable PPS?

Previously, when BIOS enabled EDP_FORCE_VDD on an unmuxed PPS 1 for a
bogus second eDP in VBT, pps_initial_setup() returned -ENODEV.
intel_pps_init() still ran pps_vdd_init() for any error other than
-EBUSY, and intel_edp_init_connector() took the non-EBUSY error path to
out_vdd_off to turn VDD back off.

Now pps_initial_setup() only returns 0 or -EBUSY.  On a dual-eDP VBT
system where PPS 0 is already used by the real panel and PPS 1 is invalid
with BIOS-enabled VDD, pps_initial_setup() returns -EBUSY, so
intel_pps_init() skips pps_vdd_init() and intel_edp_init_connector()
jumps to out_fini_panel instead of out_vdd_off.  EDP_FORCE_VDD remains
permanently asserted on PPS 1 in hardware, and the unusable-PPS cleanup
path in intel_edp_init_connector() becomes unreachable dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212092046.1159=
8-1-graham@mhn.org?part=3D2
