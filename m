Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AB5606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um5bQ/Xr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D65C10E8C8;
	Fri, 25 Dec 2026 23:40:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1842310E8C8
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:40:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3FF3260243;
 Fri, 25 Dec 2026 23:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDC01F000D9;
 Fri, 25 Dec 2026 23:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798242049;
 bh=ZavCcd2FXUIW707d1M5rU50IKEfUMIWNq2DooQEqdmw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Um5bQ/Xr9bOKkNCIVj02WwhM2HUz4KwJvrQIWx++Olftq6p1Ittz0flVmd26dYpns
 0aX4xRvlKu3eFQuJXXXv7p7lpI2w5aJRlfXId92my7ykh3+XVSaZ3tYtFPivn57DLl
 oLdtr/Ykr8Nd8RRHgpqqvhmdC5AQusd0wXndxVjLkZKketHYYLaw4Duz9lst53XlMr
 z9x0L6G/trJQA86nGg3cOeqf7fuPTrl+BhNTxpH8pUBn4ttvZunMwKIb1GKGhadx3t
 3zggdGrMxr0FWvPEvqDXTJdGjmViFfcN/r8j89m+tlqwRsYDWSqR6tTN8pgtzyJWfs
 iyXv2f1m1ityg==
Message-ID: <sashiko-outbox-288526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/6] drm/msm/dp: track DP_SINK_COUNT capability and
 sync prev_sink_count
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232936.23323-2-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
 <20261225232936.23323-2-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:40:48 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dp: zeroing sink_count on unplug breaks
  msm_dp_display_unprepare()
- [Medium] drm/msm/dp: msm_dp_link_parse_sink_status_field() sets
  sink_count on error
- [Medium] drm/msm/dp: fatal drm_dp_read_desc() in
  msm_dp_panel_read_link_caps()
--

commit c02b8eef2270b131667921e86f934b8332baf4c4
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: track DP_SINK_COUNT capability and sync prev_sink_count

This commit tracks DP_SINK_COUNT support in link->has_sink_count,
defaults sinks without it to a sink count of 1, keeps sink_count and
prev_sink_count synchronized via msm_dp_link_set_sink_count(), and
resets both on unplug or failed plug bring-up.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index f0b8170bf17bc..9925eae78ebe7 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -493,6 +497,9 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_dis=
play_private *dp)
>  	if (dp->link->sink_count =3D=3D 0)
>  		msm_dp_display_host_phy_exit(dp);
> =20
> +	dp->link->has_sink_count =3D false;
> +	msm_dp_link_set_sink_count(dp->link, 0);

[Severity: Medium]
Does zeroing sink_count here break teardown in msm_dp_display_unprepare()?

On an active external DP unplug, msm_dp_hpd_unplug_handle() skips
msm_dp_display_host_phy_exit(), disables AUX transfers, and zeroes
sink_count.  When msm_dp_display_unprepare() runs next, it treats
sink_count =3D=3D 0 as a connected dongle with no sinks.

It then calls msm_dp_link_psm_config() (failing with -ENXIO over disabled
AUX) and msm_dp_ctrl_reinit_phy() instead of msm_dp_display_host_phy_exit(),
leaving the external DP PHY initialized across unplugged runtime suspend
since msm_dp_pm_runtime_suspend() only exits the PHY for eDP.

Later in the series, commit "drm/msm/dp: keep PHY initialized while plugged
across link unprepare" fixes this; reordering that change earlier or
gating the msm_dp_display_unprepare() checks on dp->plugged would avoid
the regression in this commit.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp=
_link.c
> index d5b3d6c526e60..e4054931e8fa2 100644
> --- a/drivers/gpu/drm/msm/dp/dp_link.c
> +++ b/drivers/gpu/drm/msm/dp/dp_link.c
> @@ -720,12 +720,16 @@ static int msm_dp_link_parse_sink_status_field(stru=
ct msm_dp_link_private *link)
>  	int ret;
> =20
>  	link->prev_sink_count =3D link->msm_dp_link.sink_count;
> -	ret =3D drm_dp_read_sink_count(link->aux);
> -	if (ret < 0) {
> -		DRM_ERROR("DP parse sink count failed\n");
> -		return ret;
> +	if (link->msm_dp_link.has_sink_count) {
> +		ret =3D drm_dp_read_sink_count(link->aux);
> +		if (ret < 0) {
> +			DRM_ERROR("DP parse sink count failed\n");
> +			return ret;
> +		}
> +		link->msm_dp_link.sink_count =3D ret;
> +	} else {
> +		link->msm_dp_link.sink_count =3D 1;
>  	}
> -	link->msm_dp_link.sink_count =3D ret;
> =20
>  	ret =3D drm_dp_dpcd_read_link_status(link->aux,
>  					   link->link_status);

[Severity: Medium]
Can this leave sink_count stuck at 1 when drm_dp_dpcd_read_link_status()
fails?

When has_sink_count is false, sink_count is set to 1 before any AUX
transaction.  If an IRQ_HPD arrives while disconnected or after a failed
plug bring-up and drm_dp_dpcd_read_link_status() fails, the error return
leaves sink_count set to 1 instead of 0.

That bypasses sink_count =3D=3D 0 checks in msm_dp_display_prepare_link() a=
nd
causes msm_dp_hpd_unplug_handle() to skip msm_dp_display_host_phy_exit().
Even with the later HPD patches in the series, a failed downstream-port
re-probe followed by a failing IRQ_HPD still corrupts sink_count to 1.

Setting sink_count =3D 1 only after drm_dp_dpcd_read_link_status() succeeds
would avoid fabricating a connected sink on AUX error.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/d=
p_panel.c
> index fb494efa7c7fe..981635a583da7 100644
> --- a/drivers/gpu/drm/msm/dp/dp_panel.c
> +++ b/drivers/gpu/drm/msm/dp/dp_panel.c

[ ... ]

> @@ -356,12 +357,22 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel=
 *msm_dp_panel,
>  		return -EINVAL;
>  	}
> =20
> -	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
> +	rc =3D drm_dp_read_desc(panel->aux, &desc, drm_dp_is_branch(msm_dp_pane=
l->dpcd));
> +	if (rc)
> +		return rc;
> +
> +	panel->link->has_sink_count =3D
> +		drm_dp_read_sink_count_cap(connector, msm_dp_panel->dpcd, &desc);

[Severity: Medium]
Should drm_dp_read_desc() be fatal here for eDP and non-branch sinks?

drm_dp_read_sink_count_cap() only inspects desc for non-eDP branch devices
with DPCD rev >=3D 1.1.  However, eDP panels reach msm_dp_panel_read_link_c=
aps()
via msm_dp_display_set_mode_helper() -> msm_dp_hpd_plug_handle(), so this
introduces a fatal DPCD 0x400 (DP_SINK_OUI) read to eDP bring-up.

If an eDP panel or SST sink NACKs DPCD 0x400,
msm_dp_display_process_hpd_high() aborts, resets sink_count to 0, and fails
display bring-up with -ENOTCONN.  The commit message also does not explain
why reading DPCD 0x400/0x500 is safe in every operating context.

Guarding drm_dp_read_desc() to non-eDP DPCD >=3D 1.1 branch devices (or
continuing with a zeroed desc on error) would avoid regressing those panels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232936.2332=
3-1-gianfranco.mariotti94@gmail.com?part=3D1
