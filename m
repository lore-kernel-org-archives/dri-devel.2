Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEE8606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YE7xY8Y9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4363110EA0A;
	Fri, 11 Dec 2026 20:04:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43FB310E90D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:04:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0ECA42A71
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:04:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C147E1F01563;
 Fri, 11 Dec 2026 20:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797019492;
 bh=eNUNaKfPJbLPbz06E+SlteDHihaauC+LnaSjayNQb9g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YE7xY8Y9RV9U3yGxy444ISHncQqGVthINIVhj5zvO6VNZeyiaNsGnLLUhzV4jkGJ2
 WgIEwYWM6eGGoh+p3+RuyTb//LqsJpPsqOGh3rCEgUSobhDZzFpGxRqED10PiQ04rR
 /PuH2FB/e9vBD7cRcB+aWygx/hLGhkAvwQXp5JQ/l7MROHByxkym0F1EUX6fhNkr9Y
 XBou7dcyM+mWWcQuLyZGPFpFbNexzgCpIXmqraYNz1Oc+E5RtOoeEXbJweATkaVadP
 6zc4po7zluiTuxeJJVBLaEVhJzlLBT+O2t8OA+PXcY15UApSjIBygciIUpsdij8lQq
 mqGtoapDdBpJw==
Message-ID: <sashiko-outbox-264498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 20/30] drm/tidss: dispc: Add hardware state readout
 helpers
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-20-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-20-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:04:52 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/tidss: dispc_vp_init() sets GAMMAENABLE on active firmware
  VPs
- [Medium] drm/tidss: dispc_vp_readout_mode() truncates pixel_clock to
  kHz
- [Medium] drm/tidss: dispc_vp_get_bus_flags() decodes RF without
  checking ONOFF
- [Medium] drm/tidss: dispc_vp_get_bus_flags() causes post-commit
  bus_flags mismatches
- [Low] drm/tidss: commit message cites nonexistent SRO helper name
- [Low] drm/tidss: dispc_plane_get_row_inc() returns u32 for signed
  ROW_INC register
--

commit 84ac1d0142efdf009e3fa9a626b2f977e921ccf3
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: dispc: Add hardware state readout helpers

This commit adds DISPC register readout helpers for video ports and
planes, preserves DPIENABLE on firmware-enabled video ports in
dispc_vp_init(), and splits dispc_vp_set_dpi_output() out of
dispc_vp_setup().

> Add helpers to read out the video ports: whether one is enabled, its
> display mode, its bus format and its bus flags. The timing registers
> don't hold the refresh rate, so dispc_vp_readout_mode() derives it from
> the video port clock rate with
> drm_atomic_helper_sro_find_refresh_from_clk_with_tolerance(), and fails
> if the rate isn't within 5% of a standard one, like
> dispc_vp_set_clk_rate().

[Severity: Low]
This isn't a bug, but the helper called in dispc_vp_readout_mode() is
drm_atomic_helper_sro_find_refresh_rate_with_tolerance(), not
drm_atomic_helper_sro_find_refresh_from_clk_with_tolerance().

> diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/=
tidss_dispc.c
> index e186c63ba5fb9..d5b9c8fb62ae5 100644
> --- a/drivers/gpu/drm/tidss/tidss_dispc.c
> +++ b/drivers/gpu/drm/tidss/tidss_dispc.c

[ ... ]

> @@ -1401,6 +1408,151 @@ int dispc_vp_set_clk_rate(struct dispc_device *di=
spc, u32 hw_videoport,
>  	return 0;
>  }
> =20
> +int dispc_vp_readout_mode(struct dispc_device *dispc,
> +			  u32 hw_videoport,
> +			  struct drm_display_mode *mode)
> +{

[ ... ]

> +	refresh =3D drm_atomic_helper_sro_find_refresh_rate_with_tolerance(dev,
> +									     clk,
> +									     mode->htotal,
> +									     mode->vtotal,
> +									     50,
> +									     &pixel_clock);
> +	if (!refresh)
> +		return -EINVAL;
> +
> +	mode->clock =3D pixel_clock / 1000;

[Severity: Medium]
Should this use DIV_ROUND_CLOSEST(pixel_clock, 1000) instead of truncating?

For standard 640x480@59.94Hz (25175 kHz),
drm_atomic_helper_sro_find_refresh_rate_with_tolerance() returns
25174825 Hz, which truncates to 25174 kHz.  Because drm_mode_match_clock()
compares KHZ2PICOS(clock) (39721 vs 39723), drm_mode_equal() rejects the
read-out mode and fails post-commit comparison in
drm_atomic_helper_crtc_compare_state().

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
Should this check DISPC_VP_POL_FREQ_ONOFF_MASK before decoding
DISPC_VP_POL_FREQ_RF_MASK?

Hardware only uses the RF bit when ONOFF is set; when firmware leaves
ONOFF at its reset value of 0, HSYNC/VSYNC are driven on the opposite
pixel-clock edge from IPC, so reading RF directly can report an inverted
DRM_BUS_FLAG_SYNC_DRIVE_* flag during boot readout.

> +
> +	return flags;
> +}

[Severity: Medium]
Can unconditionally setting all three polarity flags here cause
post-commit bus_flags comparison failures?

tidss_bridge_atomic_check() copies downstream bus_flags into
tcrtc_state->bus_flags without normalizing unset polarity flags or
stripping non-polarity flags, and dispc_vp_prepare() forces IEO to 0 on
AM65x OLDI.  With a panel that only sets a subset of flags (such as
rocktech_rk101ii01d_ct) or sets DRM_BUS_FLAG_DATA_MSB_TO_LSB (such as
panel-lvds), dispc_vp_get_bus_flags() will not match the committed
bus_flags under exact equality in tidss_crtc_compare_state() and
drm_atomic_helper_bridge_compare_state().

[ ... ]

> @@ -2210,12 +2460,101 @@ void dispc_plane_setup(struct dispc_device *disp=
c, u32 hw_plane,
>  				DISPC_VID_ATTRIBUTES_PREMULTIPLYALPHA_MASK);
>  }
> =20

[ ... ]

> +u32 dispc_plane_get_row_inc(struct dispc_device *dispc, u32 hw_plane)
> +{
> +	return dispc_vid_read(dispc, hw_plane, DISPC_VID_ROW_INC);
> +}

[Severity: Low]
Should dispc_plane_get_row_inc() return s32 instead of u32 (here and in
tidss_dispc.h)?

DISPC_VID_ROW_INC holds a signed 32-bit byte increment, as modeled by
pixinc().  In follow-up commit "drm/tidss: plane: Implement hardware state
readout", tidss_plane_readout_fb() adds the u32 return value directly into
fb->pitches[0], so a firmware-programmed negative ROW_INC would wrap around
to a bogus pitch instead of letting the caller reject row_inc < 1.

[ ... ]

> @@ -2373,11 +2712,15 @@ static void dispc_vp_init(struct dispc_device *di=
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
>  	}
>  }

[Severity: High]
Can setting DISPC_VP_CONFIG_GAMMAENABLE_MASK unconditionally here blank or
corrupt a firmware-enabled display on the first page flip?

During initial state readout, tidss_runtime_get() invokes
dispc_runtime_resume() -> dispc_initial_config() -> dispc_vp_init(),
staging GAMMAENABLE=3D1 in the shadow register without programming the
hardware gamma LUT RAM.  Because a read-out active CRTC skips
tidss_crtc_atomic_enable(), the first non-modeset commit in
tidss_crtc_atomic_flush() returns early from dispc_vp_set_color_mgmt()
(since color_mgmt_changed and newmodeset are both false) and calls
dispc_vp_go(), latching GAMMAENABLE=3D1 against an uninitialized or zeroed
LUT.

Skipping GAMMAENABLE on already-enabled video ports (or programming the
default linear gamma LUT for them) would avoid corrupting scanout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D20
