Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D81606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xrl28ili
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5236F10E087;
	Fri, 25 Dec 2026 23:35:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3C2310E087
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:35:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CCAF260243;
 Fri, 25 Dec 2026 23:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661671F000DA;
 Fri, 25 Dec 2026 23:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241709;
 bh=8/SaQHNCaU/873MT51Kxg6PsDwt1m4mkMA14SgWt5KE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Xrl28ilit2Y6mNoeSqnUSSGc9sC2XoWX1TpzPoPDsySChPmUS/MKoA9ots8jXHC0a
 /1SDQaQAjEnIt+iSZRM5t1YLBrSwOKvIVdF2BrkiBj7i5amxbLkQNihn0aTzmRw35D
 503MePDWkDDxw7pTJu8oxhHnXIhi34fzEpg7x7s2tVstNRloheHOU+hsLBSZK43yll
 U8MFAUBv5zf3sgGNc2a2zw1JU+oG/iiGdQ3vvQFjKuR6bSm0q58pvOoddc5PQGVjdY
 K5qoZo9syhec9A1QPIceXcwBbuF+C96e79U8JUnU9KaNB7tn+n6YdDahkBip+DKjqz
 3soba9DwYM28g==
Message-ID: <sashiko-outbox-288519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] drm/msm/dp: reset cached link_info before
 reading DPCD capabilities
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232445.23102-3-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
 <20261225232445.23102-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:35:08 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dp: in-place link_info memset leaves rate/lanes zero
  on AUX error
- [Medium] drm/msm/dp: in-place link_info memset races with lockless DP
  readers
--

commit 9c3e3afec02a539af8badcfc02baa8ca4a0a9c48
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: reset cached link_info before reading DPCD capabilities

This commit zeroes out msm_dp_panel->link_info at the start of
msm_dp_panel_read_dpcd() so stale link parameters from a previous sink do
not persist across hotplug cycles.

> diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/d=
p_panel.c
> index bc7bad5ca3b18..fb494efa7c7fe 100644
> --- a/drivers/gpu/drm/msm/dp/dp_panel.c
> +++ b/drivers/gpu/drm/msm/dp/dp_panel.c
> @@ -195,6 +195,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel=
 *msm_dp_panel)
>
>  	msm_dp_panel->vsc_sdp_supported =3D drm_dp_vsc_sdp_supported(panel->aux=
, dpcd);
>  	link_info =3D &msm_dp_panel->link_info;
> +	memset(link_info, 0, sizeof(*link_info));
>  	link_info->revision =3D dpcd[DP_DPCD_REV];
>  	major =3D (link_info->revision >> 4) & 0x0f;
>  	minor =3D link_info->revision & 0x0f;

[Severity: Medium]
Can clearing link_info in place leave rate and num_lanes at zero if one of
the subsequent eDP DPCD AUX reads fails?

msm_dp_panel_read_dpcd() returns early on an error from reading
DP_EDP_DPCD_REV, DP_SUPPORTED_LINK_RATES, or DP_LINK_BW_SET, whereas
previously the cached values were preserved on failure.  During eDP
re-enable, msm_dp_display_set_mode_helper() ignores the return value from
msm_dp_hpd_plug_handle(), which also sets dp->plugged =3D true despite the
error.

Modeset then proceeds into msm_dp_display_prepare_link() ->
msm_dp_ctrl_on_link(), copying zero rate and num_lanes into link_params,
configuring the PHY and OPP clock with zero lanes, and underflowing
(num_lanes - 1) into REG_DP_CONFIGURATION_CTRL in
msm_dp_ctrl_config_ctrl_link().

Populating a zero-initialized local struct msm_dp_link_info and assigning
msm_dp_panel->link_info only after the AUX reads succeed would avoid
corrupting the cached state on error.

[Severity: Medium]
Does zeroing msm_dp_panel->link_info in place race with lockless readers
during HPD processing?

msm_dp_panel_read_dpcd() runs under dp->plugged_lock without DRM modeset
locks, since drm_bridge_connector_handle_hpd() drops dev->mode_config.mutex
before notifying the bridge.

Readers such as msm_dp_display_mode_valid() and msm_dp_ctrl_on_link() do
not hold dp->plugged_lock.  Because the memset() happens before blocking
eDP AUX reads and field updates, a concurrent reader can observe an
all-zero or partially populated link_info:

CPU0                              CPU1
msm_dp_hpd_plug_handle()
  mutex_lock(&dp->plugged_lock)
  msm_dp_panel_read_dpcd()
    memset(link_info, 0, ...)
    drm_dp_dpcd_read_byte(...)
                                  msm_dp_display_mode_valid()
                                    num_lanes =3D link_info->num_lanes
                                    rate =3D link_info->rate  <-- reads 0

In this window msm_dp_display_mode_valid() rejects valid modes with
MODE_BAD, and a racing msm_dp_ctrl_on_link() can copy zero or mismatched
link parameters into link_params and fail link training.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232445.2310=
2-1-gianfranco.mariotti94@gmail.com?part=3D2
