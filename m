Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E0E606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 03:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjqUwzNV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE6ED10E0C7;
	Sun,  6 Dec 2026 03:26:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2E5310E0C7
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:26:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64849430A8;
 Sun,  6 Dec 2026 03:26:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1215A1F0093B;
 Sun,  6 Dec 2026 03:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796527575;
 bh=wstxzyyAc7Xva441VsAIkGPGPSPelHyDZPZNcwYqP24=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QjqUwzNV9BDx4794dctTZbMiLXR7PVgSHul5nrTy7NRTV9LwHzMgf6SiWGlsckWfs
 B6wEh6rShd0yGOffPHkEJLEK1fG95QcmoGrb4nxyE3MXu2Pn+Xh14HVpdx6MuOHH9z
 UbvOnswN6QKd+KeV6AjDca4+8v8N636MB6gqsit7ENUBiS7ByhlAo/E3CO8uT0wGs4
 U0Cyp7XHl16/W0PZsgyEzYKcFbQiUlBtUdBGqqRk0YhJOH67NS8JwfbuY8BLv4JPvG
 c4vo/3t99Keb+R/CezOBRE4mjNfUR/DxI4V0+ToM3ZqBA53VEtDATkVtAWnmxoBv8C
 3knOnde5taZ9g==
Message-ID: <sashiko-outbox-252125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] drm/rockchip: lvds: Add RK3128 support
To: =?utf-8?b?TW9sbsOhciBNw6F0w6k=?= <matemolnar88@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:26:14 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/rockchip: Inno D-PHY left uncycled across RK3128 LVDS
  disable/enable
- [Low] drm/rockchip: unbalanced pm_runtime_put() on rk3128 LVDS enable
  error
--

commit 167c38fbb5c46d1d5b1e6afa49ade12ee926ef77
Author: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>

drm/rockchip: lvds: Add RK3128 support

This commit adds RK3126/RK3128 LVDS transmitter support to the Rockchip
LVDS driver, configuring GRF_LVDS_CON0 in new encoder enable/disable
callbacks and factoring D-PHY initialization out of px30_lvds_probe() into
a shared helper.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/r=
ockchip/rockchip_lvds.c
> index 231258974639a..a187e1caf3238 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> @@ -422,6 +422,43 @@ struct drm_encoder_helper_funcs px30_lvds_encoder_he=
lper_funcs =3D {
[ ... ]
> +static void rk3128_lvds_encoder_enable(struct drm_encoder *encoder)
> +{
> +	struct rockchip_lvds *lvds =3D encoder_to_lvds(encoder);
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(lvds->dev);
> +	if (ret < 0) {
> +		DRM_DEV_ERROR(lvds->dev, "failed to get pm runtime: %d\n", ret);
> +		return;
> +	}

[Severity: Low]
Can this early return cause an unbalanced pm_runtime_put() in
rk3128_lvds_encoder_disable()?

Because drm_encoder_helper_funcs.enable is void, DRM still treats the
encoder as enabled if pm_runtime_resume_and_get() fails (for example,
via the dphy supplier in RK3128_PD_VIO).  The later disable then calls
pm_runtime_put(lvds->dev), underflowing the runtime PM usage count.

Tracking whether runtime PM was acquired on struct rockchip_lvds before
calling pm_runtime_put() would avoid the imbalance.

> +	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
> +		     RK3128_LVDS_P2S_EN(1) | RK3128_LVDS_MODE_EN(1) |
> +		     RK3128_LVDS_MSBSEL(1) | RK3128_LVDS_FORMAT(lvds->format));
> +}
> +
> +static void rk3128_lvds_encoder_disable(struct drm_encoder *encoder)
> +{
> +	struct rockchip_lvds *lvds =3D encoder_to_lvds(encoder);
> +
> +	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
> +		     RK3128_LVDS_P2S_EN(0) | RK3128_LVDS_MODE_EN(0));
> +	pm_runtime_put(lvds->dev);
> +}

[Severity: High]
Does leaving lvds->dphy uncycled across disable and enable break LVDS
output after system suspend/resume?

rockchip_lvds_dphy_init() calls phy_power_on(lvds->dphy) once at probe
time, while rk3128_lvds_encoder_disable() and rk3128_lvds_encoder_enable()
never call phy_power_off() or phy_power_on().  During system suspend,
RK3128_PD_VIO is powered off and the Inno D-PHY loses its register state.

Because inno_dsidphy_driver has no suspend/resume callbacks and
rockchip_drm_sys_resume() relies on drm_mode_config_helper_resume() to
re-enable the encoder, the D-PHY is never reinitialized on resume.
It also keeps its PLL, clocks, and RK3128_PD_VIO active during DPMS off.

Cycling phy_power_off()/phy_power_on() in disable/enable (while ensuring
rockchip_lvds_unbind() does not disable an already-disabled encoder) would
restore D-PHY state on resume and allow it to power down when blanked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-rk3128-lvd=
s-v1-0-09543f8e1e9f@gmail.com?part=3D4
