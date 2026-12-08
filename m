Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B8B606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naUnWvHV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B93EE10E38B;
	Tue,  8 Dec 2026 11:32:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C59F610E38B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:31:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ABA4A423C3;
 Tue,  8 Dec 2026 11:31:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8CB1F0092B;
 Tue,  8 Dec 2026 11:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729519;
 bh=cQzRJriIGPVYkWg6sqp1oxWqjoAj1EGdbAiA1yBcJDQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=naUnWvHVGHt6rpwtSa/cARuBZwJwI9gDKeIZmefbjMnKc2rpqgdNkzsBdTzGyOIzn
 o80vV3LU5QsCUcRm2EWBl3pA4xaKDTIfMGUlB8zxRcLeYiIN8d+MduJGqIw9Y+dkGt
 WhXyhO3zJL4R/NxtaFExWyeZPwp5KGUgFVxUvIPz9lFQ0WG8eZC04jkl02ITItVmOu
 +iMGt9so4Kx+NsTptFTMAoKjhsYMtk3AdSiFFCs0TDwsJW3YLI0eFTsSF/SAjfRnEq
 nTLR8yJA7cf7higRXEPQ9e+VoVwNH4ikQWYsT1JG9LOKnHMGSyiVmhhD0pmcekB9lk
 MIQDrgD0FywWg==
Message-ID: <sashiko-outbox-256285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 17/31] drm/msm/dp: move link capabilities to dp_link
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-17-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-17-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:31:59 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: unsynchronized link_caps memset in
  msm_dp_panel_read_dpcd()
--

commit 9c8b888d8099f7228bb3f4c39ef6fc4caa749074
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: move link capabilities to dp_link

This commit moves link_info (renamed to link_caps) and vsc_sdp_supported
from struct msm_dp_panel to struct msm_dp_link so SST and MST share the
same link capabilities, and zeroes link_caps before repopulating it in
msm_dp_panel_read_dpcd().

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/d=
p_panel.c
> index 8592166573e12..260deb56a3ea1 100644
> --- a/drivers/gpu/drm/msm/dp/dp_panel.c
> +++ b/drivers/gpu/drm/msm/dp/dp_panel.c
> @@ -193,13 +193,14 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_pan=
el *msm_dp_panel)
>  	if (rc)
>  		return rc;
> =20
> -	msm_dp_panel->vsc_sdp_supported =3D drm_dp_vsc_sdp_supported(panel->aux=
, dpcd);
> -	link_info =3D &msm_dp_panel->link_info;
> +	link =3D panel->link;
> +	link->vsc_sdp_supported =3D drm_dp_vsc_sdp_supported(panel->aux, dpcd);
> +	link_info =3D &link->link_caps;
> +	memset(link_info, 0, sizeof(*link_info));
>  	link_info->revision =3D dpcd[DP_DPCD_REV];
>  	major =3D (link_info->revision >> 4) & 0x0f;
>  	minor =3D link_info->revision & 0x0f;
> =20
> -	link =3D panel->link;
>  	drm_dbg_dp(panel->drm_dev, "max_lanes=3D%d max_link_rate=3D%d\n",
>  		   link->max_dp_lanes, link->max_dp_link_rate);

[Severity: Medium]
Can zeroing link->link_caps in place here race with concurrent readers or
leave link_caps zeroed on an eDP AUX error?

msm_dp_panel_read_dpcd() runs under dp->plugged_lock during hotplug or
replug handling, while readers such as msm_dp_ctrl_on_link() and
msm_dp_display_mode_valid() access link->link_caps without taking
dp->plugged_lock.

CPU0 (HPD IRQ thread)             CPU1 (modeset)
msm_dp_hpd_plug_handle()          msm_dp_display_prepare_link()
  mutex_lock(&dp->plugged_lock)     msm_dp_ctrl_on_link()
  msm_dp_panel_read_dpcd()
    memset(&link->link_caps, 0)
                                      rate =3D link_caps.rate  <-- reads 0
                                      msm_dp_ctrl_core_clk_enable()
                                      num_lanes =3D link_caps.num_lanes
    /* sleeping eDP AUX reads */
    link_caps.rate =3D ...

If msm_dp_ctrl_on_link() copies a zero rate or num_lanes into link_params,
msm_dp_ctrl_config_ctrl_link() underflows (num_lanes - 1) into
REG_DP_CONFIGURATION_CTRL, and _dp_ctrl_calc_tu() can divide by zero if
link training passes on zero lanes.

Separately, if a subsequent eDP AUX read such as DP_EDP_DPCD_REV fails
after the memset(), msm_dp_panel_read_dpcd() returns early leaving rate
and num_lanes zeroed.  On eDP re-enable, msm_dp_display_prepare_link()
ignores msm_dp_hpd_plug_handle()'s error and runs msm_dp_ctrl_on_link().

Populating a local struct msm_dp_link_info and copying it into
link->link_caps under a shared lock only after parsing and validation
succeed, while propagating errors from msm_dp_hpd_plug_handle() in
msm_dp_display_prepare_link(), would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D17
