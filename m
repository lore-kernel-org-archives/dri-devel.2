Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08557606A32D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDUJJgHR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5953C10E77F;
	Sun, 13 Dec 2026 17:45:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1D6310E758;
 Sun, 13 Dec 2026 17:45:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 82E1443AAB;
 Sun, 13 Dec 2026 17:45:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8E01F00936;
 Sun, 13 Dec 2026 17:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797183924;
 bh=LRPtK0HiEzAmTWQMRdK2O6ci5hHNrpMVUETOQWj4clc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XDUJJgHRNRb2KNbMpHxUvSUx7l0HdUlxtymmlB+5MbANxCmMGObobnJK2b1xziMSh
 gZFDeHlM26jDv8rGelbcrNOOafsrNW71Z/lOJ60RzDyyeHP8QzjGTeipFMXXs+0nBu
 3iLrXCdOF6KpcdZvUyHk9N4q/4kr9xh0I9siLveUAIeV5Gvuxw4BI4heBv2m7Ehr8L
 szmqGtFREh+Z3RRr4rYGGjd3vh8eG6ili/Lxyac7R7OxYkNaWl9ApOaFL+g1hmEZFt
 kmeCn7Rfy7TgSR7tbnUmJcNPiYCY27d6WlH97ZX7gVB12CBCsyAcHbHKjvec0GUWc7
 /9N0oQFGuX2fA==
Message-ID: <sashiko-outbox-267118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/i915/pps: Skip unusable sequencers in the
 fallback scan
To: "Graham Mainwaring" <graham@mhn.org>, intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261213014101.9920-2-graham@mhn.org>
References: <20261213014101.9920-1-graham@mhn.org>
 <20261213014101.9920-2-graham@mhn.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:45:19 +0000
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
- [Medium] drm/i915/pps: skipping invalid PPS in bxt_initial_pps_idx()
  bypasses VDD off
--

commit 9dde82723b94213ce25945453f6b3469af11e021
Author: Graham Mainwaring <graham@mhn.org>

drm/i915/pps: Skip unusable sequencers in the fallback scan

This commit updates intel_pps_is_valid() to take a pps_idx parameter and
skips unusable power sequencers during the bxt_initial_pps_idx() fallback
scan.

> diff --git a/drivers/gpu/drm/i915/display/intel_pps.c b/drivers/gpu/drm/i=
915/display/intel_pps.c
> index cb240b7d4acf3..79d0df2409a01 100644
> --- a/drivers/gpu/drm/i915/display/intel_pps.c
> +++ b/drivers/gpu/drm/i915/display/intel_pps.c

[ ... ]

> @@ -409,7 +407,8 @@ bxt_initial_pps_idx(struct intel_dp *intel_dp, pps_ch=
eck check)
>  	int pps_idx, pps_num =3D intel_num_pps(display);
> =20
>  	for (pps_idx =3D 0; pps_idx < pps_num; pps_idx++) {
> -		if (pps_in_use(intel_dp, pps_idx))
> +		if (!intel_pps_is_valid(display, pps_idx) ||
> +		    pps_in_use(intel_dp, pps_idx))
>  			continue;
> =20
>  		if (check(display, pps_idx))

[Severity: Medium]
Can skipping invalid sequencers here leave BIOS-enabled EDP_FORCE_VDD
asserted on an unusable PPS 1?

When a second eDP port enters the fallback scan on an ICP-ADP platform
after PPS 0 is already claimed, bxt_initial_pps_idx() now skips both
PPS 0 (in use) and PPS 1 (invalid) and returns -1.  pps_initial_setup()
then returns -EBUSY instead of -ENODEV.

On -EBUSY, intel_pps_init() skips pps_vdd_init() and
intel_edp_init_connector() jumps to out_fini_panel instead of out_vdd_off,
logging a misleading already-in-use message and bypassing
intel_pps_vdd_off_sync().

Commit ba21bb24810f ("drm/i915: Reject unusable power sequencers") relied
on the -ENODEV path to turn off BIOS VDD on that unusable sequencer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213014101.9920=
-1-graham@mhn.org?part=3D1
