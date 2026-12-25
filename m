Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87771606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orvhp6Wu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECBCB10E8BB;
	Fri, 25 Dec 2026 23:35:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9095B10E8BB
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:35:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42C3144118;
 Fri, 25 Dec 2026 23:35:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086CD1F000DA;
 Fri, 25 Dec 2026 23:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241730;
 bh=0iccNfKnXgD2DosT9bmIDxYB/kAzkvgNRzTCZeELUUI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=orvhp6WusCHNxpmvKNH4Yd8dR2jNX3d8NMje87SzBPYXUeoNjp0UtcMk/r8A4ETKE
 xWN2WAcKQTcqiy1nJ16He3g1ia8T0iaypI9NUM/r4eoJFLB0dnAu8sb4jVpVEkJ03+
 7MEMe7hkV6vk6Lg9fkbTYpKrW+1QDxOuBENJTM5Ao/iRg1wuHwzGV3dVBsw429E1XN
 4wb/3xfA6cG15D9pxxqvzpMOYH3e3ZZj1Xi6JxJC2hWZ4CXkOBvEGhSwNxW9E4LA6d
 IHikytck7fBitTr048Fwv0gCLGZZpGTTsFZYghhImzykvdt7XAN6NxLB+JiwPNxFc7
 kslxSG0VNwNGw==
Message-ID: <sashiko-outbox-288520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] drm/msm/dp: configure voltage swing and
 pre-emphasis for all active lanes
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232445.23102-2-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
 <20261225232445.23102-2-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:35:29 +0000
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
- [Medium] drm/msm/dp: stale inactive-lane levels in ctrl->phy_opts
  after set_vx_px()
- [Medium] drm/msm/dp: msm_dp_ctrl_set_vx_px() desyncs PHY dp_opts from
  live PLL
--

commit 43f0b4933badc2af4f97c70f001543f26f361255
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: configure voltage swing and pre-emphasis for all active lanes

This commit updates msm_dp_ctrl_set_vx_px() to populate phy_opts->dp.lanes
and phy_opts->dp.link_rate from the current link parameters and program
voltage swing and pre-emphasis across all active lanes instead of only lane=
 0.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index c10f77486c9c3..c67c174e66a5f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> @@ -1528,13 +1528,18 @@ static int msm_dp_ctrl_wait4video_ready(struct ms=
m_dp_ctrl_private *ctrl)
>  }
> =20
>  static int msm_dp_ctrl_set_vx_px(struct msm_dp_ctrl_private *ctrl,
> -			     u8 v_level, u8 p_level)
> +				 u8 v_level, u8 p_level)
>  {
>  	union phy_configure_opts *phy_opts =3D &ctrl->phy_opts;
> +	int i;
> +
> +	phy_opts->dp.lanes =3D ctrl->link->link_params.num_lanes;
> +	phy_opts->dp.link_rate =3D ctrl->link->link_params.rate / 100;

[Severity: Medium]
Can updating lanes and link_rate here desync the PHY's cached dp_opts from =
the
running PLL?

When DP_TEST_LINK_TRAINING changes the link rate or lane count,
msm_dp_ctrl_handle_sink_request() calls msm_dp_ctrl_link_maintenance() ->
msm_dp_ctrl_setup_main_link() without reinitializing the PHY, so the SerDes
PLL and powered lanes remain at the previous configuration.

Qualcomm PHY drivers such as qmp_combo_dp_configure() and
qcom_edp_phy_configure() copy dp_opts unconditionally and reprogram TX
settings (swing LUTs and LDO/lane controls) for the new parameters while the
PLL stays at the old rate, and their CCF recalc_rate callbacks also diverge.

Handling rate or lane-count changes during DP_TEST_LINK_TRAINING needs
msm_dp_ctrl_reinitialize_mainlink() rather than overwriting lanes and
link_rate in a set_voltages-only phy_configure() call.

> =20
> -	/* TODO: Update for all lanes instead of just first one */
> -	phy_opts->dp.voltage[0] =3D v_level;
> -	phy_opts->dp.pre[0] =3D p_level;
> +	for (i =3D 0; i < phy_opts->dp.lanes; i++) {
> +		phy_opts->dp.voltage[i] =3D v_level;
> +		phy_opts->dp.pre[i] =3D p_level;
> +	}

[Severity: Medium]
Does this loop leave stale voltage and pre-emphasis levels in inactive lanes
of ctrl->phy_opts?

ctrl->phy_opts is never cleared between link sessions.  If a 4-lane session
sets (v_level=3D3, p_level=3D0) and a later 2-lane session sets (v_level=3D=
1,
p_level=3D2), ctrl->phy_opts.dp retains voltage=3D{1,1,3,3} and pre=3D{2,2,=
0,0}.

On the next 4-lane bring-up, msm_dp_ctrl_enable_mainlink_clocks() widens
lanes to 4 and calls phy_power_on() before link training runs.  In
qmp_combo_dp_power_on(), qmp_combo_configure_dp_swing() takes independent
maxima across all four lanes (v_level=3D3, p_level=3D2) and returns -EINVAL.

In qmp_v3_configure_dp_tx(), that error returns early before programming
QSERDES_V3_TX_HIGHZ_DRVR_EN and QSERDES_V3_TX_TRANSCEIVER_BIAS_EN prior to
configure_dp_phy().  Clearing inactive lane entries here or resetting
voltage[] and pre[] in msm_dp_ctrl_enable_mainlink_clocks() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232445.2310=
2-1-gianfranco.mariotti94@gmail.com?part=3D1
