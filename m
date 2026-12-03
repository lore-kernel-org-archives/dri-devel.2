Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2759606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKfdq9jo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A07510EAF8;
	Thu,  3 Dec 2026 01:47:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA86F11271D
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 01:47:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1A5A044429;
 Thu,  3 Dec 2026 01:47:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C930A1F00893;
 Thu,  3 Dec 2026 01:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796262449;
 bh=2sp7d5e1A6M0oY8N+5M3NfGwC83vQyQ1mxQb3B56k98=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DKfdq9joXzaCe4P2gIhE3WL5uZvAspLh5nJ5tBJDiY3F9+bpNQ4ZDWCuAJHfQDGvC
 IVCLleWTd2RQHhiOVhtBfXhGU2RzsvrRtcFqNzmLb0KcO6Uji6XsarLYLF0B/w7Tmz
 f8O8ZiuvJPJ8bEsglOmJzR0Ett+K7DdnQzDqGTt8oNLDeZr3xQ//sodBJF1KznMLZr
 NEoa3nVNxhpbUnollc20JI7CxaiFwPLghV8flDcSiPUwHKpjq6JVPhwKCJkHZ35Pow
 2WaiOep2PwYNC2ZKUPvpMoE8c2iVSqwhkkZ/uUMsf2vs81xw0YYC6jafr0/Vpekuhq
 Zhcq/SdEEPbvg==
Message-ID: <sashiko-outbox-246905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 01:47:28 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/bridge: missing CPLL normal-mode switch in
  rk628_cru_set_cpll_rate()
- [High] drm/bridge: unhalved dual-link LVDS rate_khz in
  rk628_lvds_enable()
--

commit 34e8a3883e021abde91da05b1e8d453218e0f56a
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

This commit adds an atomic DRM bridge driver for the Rockchip RK628D and
RK628F video interface bridges supporting the HDMI RX to single- or
dual-link LVDS TX pipeline.

> diff --git a/drivers/gpu/drm/bridge/rockchip-rk628.c b/drivers/gpu/drm/br=
idge/rockchip-rk628.c
> new file mode 100644
> index 0000000000000..b4b84788a133f
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/rockchip-rk628.c
[ ... ]
> +static void rk628_cru_init(struct rk628 *rk628)
> +{
> +	unsigned int val =3D 0;
> +	bool mcu_mode;
> +
> +	regmap_read(rk628->regmap, GRF_SYSTEM_STATUS0, &val);
> +	mcu_mode =3D !(val & I2C_ONLY_FLAG);
> +	if (mcu_mode || rk628->version >=3D RK628F_VERSION) {
> +		regmap_write(rk628->regmap, CRU_MODE_CON00,
> +			     RK628_HIWORD_UPDATE(1, 4, 4));
> +		return;
> +	}
[ ... ]
> +static unsigned long rk628_cru_get_pll_rate(struct rk628 *rk628, bool is=
_gpll)
> +{
[ ... ]
> +	regmap_read(rk628->regmap, CRU_MODE_CON00, &mode);
> +	if (!(mode & mode_mask))
> +		return parent_rate;
[ ... ]
> +static void rk628_cru_set_cpll_rate(struct rk628 *rk628, unsigned long r=
ate)
> +{
[ ... ]
> +	regmap_write(rk628->regmap, CRU_CPLL_CON0,
> +		     PLL_BYPASS(0) | PLL_POSTDIV1(postdiv1) | PLL_FBDIV(fbdiv));
> +	regmap_write(rk628->regmap, CRU_CPLL_CON1,
> +		     PLL_DSMPD(dsmpd) | PLL_POSTDIV2(postdiv2) |
> +		     PLL_REFDIV(refdiv));
> +	regmap_write(rk628->regmap, CRU_CPLL_CON2, frac);
> +	regmap_write(rk628->regmap, CRU_CPLL_CON1, PLL_PD(0));
> +
> +	regmap_read_poll_timeout(rk628->regmap, CRU_CPLL_CON1, val,
> +				 val & PLL_LOCK, 200, 10000);
> +}

[Severity: High]
Does rk628_cru_set_cpll_rate() need to set CLK_CPLL_MODE_MASK (bit 0) in
CRU_MODE_CON00 to switch CPLL from slow mode to normal mode?

On RK628F, rk628_cru_init() returns early after setting bit 4 in
CRU_MODE_CON00 without setting CLK_CPLL_MODE_MASK.  When
rk628_hdmirx_enable() calls rk628_cru_set_cpll_rate(), CPLL locks but its
mode bit in CRU_MODE_CON00 remains 0, so CPLL stays in 24 MHz reference
clock bypass and rk628_cru_get_pll_rate() returns 24 MHz instead of the
configured CPLL rate when rk628_cru_set_frac_clk() programs the
CRU_CLKSEL_CON13 and CRU_CLKSEL_CON14 fractional dividers.

[ ... ]

> +static void rk628_lvds_enable(struct rk628 *rk628,
> +			      const struct drm_bridge_state *bridge_state)
> +{
> +	bool data_mirror =3D !!(bridge_state->output_bus_cfg.flags &
> +			      DRM_BUS_FLAG_DATA_LSB_TO_MSB);
> +	u32 rate_khz =3D rk628->dst_mode.clock * 7U;
> +	enum rk628_lvds_format lvds_fmt;
> +	u32 rate_div, mask, val, phy_mod;
> +	unsigned int status =3D 0;
> +	int ret;
[ ... ]
> +	if (rate_khz < 500000U)
> +		rate_div =3D 4;
> +	else if (rate_khz < 1000000U)
> +		rate_div =3D 2;
> +	else
> +		rate_div =3D 1;
> +
> +	regmap_write(rk628->regmap, COMBTXPHY_CON5,
> +		     SW_REF_DIV(0) | SW_PLL_FB_DIV(14) |
> +		     SW_PLL_FRAC_DIV(0) | SW_RATE(rate_div / 2));

[Severity: High]
Should rate_khz be halved in dual-link LVDS mode?

In dual-link LVDS mode, odd and even pixels are split across module A and
module B so each link runs at dst_mode.clock / 2.  Computing rate_khz from
the full dst_mode.clock doubles the per-link serial bit rate for modes at
or above 71429 kHz (such as 1920x1080p60 at 148.5 MHz), selecting half the
required rate_div in COMBTXPHY_CON5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203013324.3065=
0-1-gianfranco.mariotti94@gmail.com?part=3D2
