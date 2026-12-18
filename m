Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E357E606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA0TeSLW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59712112DA6;
	Fri, 18 Dec 2026 09:33:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 601FF112DA6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:33:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D90EB6022C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:33:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812A71F000DA;
 Fri, 18 Dec 2026 09:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586398;
 bh=r/ekH1/QEDd4GGJLgqUMi8D6fjn7jeokE5k7JhqLgog=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nA0TeSLWfNwQA3++JkTgeNGj5UwB22Y6OnvHRjw5XcXT4BjQydZE254XNn19ybNqg
 CWrlOEPfdlyG260/6d6PKn2kP6i+glRLlSHFEe9Oy4P9FNqWnWGOekIHxhFOxqHVKe
 o/UJ5ZA4yeZHnNoPKHKpKkVuvgN0jeyABLtZVdaLqFHqa10uKDhNHVCyJRELj4UG/C
 wZ8cUq1Tnga7DdJBbv74UrssjT4M0LPirEw5kDrQ579Ootb88JK/OoMs9/1cQ1E+nj
 zyLS4nDSGEJxoiI+NKZlVxIRWHrLGjviRWN0z8MksAx113vwySqv6HYQHNvSgYqTcF
 ksUgFVd+VvvpA==
Message-ID: <sashiko-outbox-277183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 20/29] drm/tidss: dispc: Add hardware state readout
 helpers
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-20-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-20-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:33:18 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/tidss: dispc_vp_init() sets GAMMAENABLE on active firmware
  VPs
- [Medium] drm/tidss: dispc_vp_get_bus_flags() decodes RF without
  checking ONOFF
- [Medium] drm/tidss: dispc_vp_get_bus_flags() causes post-commit
  bus_flags mismatches
--

commit ca22ecc20dba63a59836ea40794e513f08c0b9e9
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: dispc: Add hardware state readout helpers

This commit adds DISPC register readout helpers for video ports, overlay
routing, and planes, splits out dispc_vp_set_dpi_output(), and keeps
DPIENABLE intact in dispc_vp_init() for already enabled video ports.

> diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/=
tidss_dispc.c
> index 36aeab0b17891..da580537a3f54 100644
> --- a/drivers/gpu/drm/tidss/tidss_dispc.c
> +++ b/drivers/gpu/drm/tidss/tidss_dispc.c

[ ... ]

> +u32 dispc_vp_get_bus_flags(struct dispc_device *dispc, u32 hw_videoport)
> +{
> +	u32 flags =3D 0;
> +	u32 val;
> +
> +	val =3D dispc_vp_read(dispc, hw_videoport, DISPC_VP_POL_FREQ);
> +	if (FIELD_GET(DISPC_VP_POL_FREQ_IPC_MASK, val))
> +		flags |=3D DRM_BUS_FLAG_PIXDATA_DRIVE_NEGEDGE;
> +	else
> +		flags |=3D DRM_BUS_FLAG_PIXDATA_DRIVE_POSEDGE;
> +
> +	if (FIELD_GET(DISPC_VP_POL_FREQ_IEO_MASK, val))
> +		flags |=3D DRM_BUS_FLAG_DE_LOW;
> +	else
> +		flags |=3D DRM_BUS_FLAG_DE_HIGH;
> +
> +	if (FIELD_GET(DISPC_VP_POL_FREQ_RF_MASK, val))
> +		flags |=3D DRM_BUS_FLAG_SYNC_DRIVE_POSEDGE;
> +	else
> +		flags |=3D DRM_BUS_FLAG_SYNC_DRIVE_NEGEDGE;

[Severity: Medium]
Should dispc_vp_get_bus_flags() check DISPC_VP_POL_FREQ_ONOFF_MASK before
decoding DISPC_VP_POL_FREQ_RF_MASK?

Hardware only uses RF when ONOFF is set (as dispc_vp_prepare() notes).  When
firmware leaves ONOFF at its reset default of 0, hardware ignores RF and
drives sync on the opposite edge from IPC, so readout reports the inverted
DRM_BUS_FLAG_SYNC_DRIVE_* flag whenever RF differs from IPC.

> +
> +	return flags;
> +}

[Severity: Medium]
Can returning all three polarity flags unconditionally here cause false
bus_flags mismatches during post-commit state verification?

tidss_bridge_atomic_check() copies raw downstream bus_flags into
tcrtc_state->bus_flags without normalizing unset polarity flags or masking
non-polarity flags, while dispc_vp_prepare() defaults unset bits to 0 and
forces ieo =3D false on AM65x OLDI.

For panels that only specify a subset of polarity flags (such as
rocktech_rk101ii01d_ct, which only sets DRM_BUS_FLAG_DE_HIGH) or set
non-polarity flags like DRM_BUS_FLAG_DATA_MSB_TO_LSB, exact bus_flags
comparisons against dispc_vp_get_bus_flags() will warn on every commit.

[ ... ]

> @@ -2372,11 +2710,15 @@ static void dispc_vp_init(struct dispc_device *di=
spc)
>  		VP_REG_FLD_MOD(dispc, i, DISPC_VP_CONFIG, 1,
>  			       DISPC_VP_CONFIG_GAMMAENABLE_MASK);
> =20
> -		if (dispc->feat->has_vp_control_dpienable) {
> -			/* Disable DPIENABLE for all VPs */
> +		/*
> +		 * Disable DPIENABLE for all VPs, but the ones left
> +		 * enabled, by the firmware for example, so that their
> +		 * output keeps running and can be read out.
> +		 */
> +		if (dispc->feat->has_vp_control_dpienable &&
> +		    !dispc_vp_is_enabled(dispc, i))
>  			VP_REG_FLD_MOD(dispc, i, DISPC_VP_CONTROL, 0,
>  				       DISPC_VP_CONTROL_DPIENABLE_MASK);
> -		}

[Severity: High]
Does setting DISPC_VP_CONFIG_GAMMAENABLE_MASK unconditionally here break
scanout on firmware-enabled video ports?

dispc_vp_init() runs during readout's runtime resume and stages the shadowed
GAMMAENABLE=3D1 bit without loading the gamma LUT RAM.  Because an active
read-out CRTC skips tidss_crtc_atomic_enable(), the first page flip calls
dispc_vp_setup(..., newmodeset=3Dfalse, ...) and latches it in dispc_vp_go(=
).

If firmware left gamma disabled with a zeroed or uninitialized LUT SRAM,
that first page flip routes live scanout through the unprogrammed LUT and
blanks or corrupts the display until a full modeset or gamma update.
Skipping GAMMAENABLE on already enabled video ports would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D20
