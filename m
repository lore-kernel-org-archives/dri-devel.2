Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA932606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr7O3MTp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1624710F0D6;
	Tue, 22 Dec 2026 22:43:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EB0C10F0D1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:43:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8586560D27;
 Tue, 22 Dec 2026 22:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5CB1F000D9;
 Tue, 22 Dec 2026 22:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797979406;
 bh=DBy2yw5dVZlhsS0mbMSn1rKZ89W4v5rZ0HlTHcOqBzI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gr7O3MTpov2oHWalerqFuCgvU3jCVrT/W2f0ARMjPwAr+bNMEL4NK19KGkqfN9J9I
 7RGEsOdmpZWhBEFTHi10GLlPRJJRLCQmQSXcAh41XmYUPg9MlkVo690NCB93FEsEDv
 PdqEDNG3IehEAbEijRrpNWSsz7UidT5mV8MkFfXM0GvVHLdHBJ2CLAvCwn3lk5LttV
 l9ih0L+laYaeB4Ojf27AGrwCUAY+PETw3sEH2pNG45/5mE/qKrbBplw1kU2lnovF5e
 Tje2VbjYb29Bch4no24YYtUZQUbQX/KsGVkkrG307WUc5VnrPk1L1a4HjNwUbMX6LC
 4ZzmgFyk2UxzA==
Message-ID: <sashiko-outbox-285119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 3/7] drm/meson: add legacy clkc provider lookup for
 old DTs
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261222-aml-drm-to-ccf-v1-3-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
 <20261222-aml-drm-to-ccf-v1-3-da0a6effd5ab@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:43:25 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/meson: meson_drm_get_clks() reparents vclk2_sel, breaking
  MIPI-DSI
- [High] drm/meson: unchecked ERR_PTR in meson_drm_get_clks() crashes
  clk_set_parent()
--

commit 682d2655cee863a151209dd6ca84eec762c63c25
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: add legacy clkc provider lookup for old DTs

This commit adds per-SoC clock ID tables and a fallback lookup path in
meson_drm_get_clks() so platforms with legacy device trees lacking clocks
and clock-names on the VPU node can look up their video clocks from the
clock controller provider.

> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/me=
son_drv.c
> index 392f4f4ca08f6..da685975a333d 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c
> @@ -197,16 +197,82 @@ static const struct meson_drm_soc_attr meson_drm_so=
c_attrs[] =3D {

[ ... ]

> +static int meson_drm_get_clks(struct device *dev,
> +			      const struct meson_drm_match_data *match,
> +			      struct meson_drm *priv)
>  {
> +	struct clk *vclk_sel, *vclk2_sel, *vdac_sel;
> +	int i, ret;
> =20
>  	for (i =3D 0; i < MESON_CLK_COUNT; i++)
>  		priv->clks[i].id =3D meson_drm_clk_names[i];
> =20
>  	if (of_property_present(dev->of_node, "clock-names"))
>  		return devm_clk_bulk_get(dev, MESON_CLK_COUNT, priv->clks);
> =20
> +	/* DT legacy (downstream, U-Boot) */
> +	dev_warn_once(dev, "no clocks in DT, using legacy clkc provider lookup\=
n");
> +
> +	vclk_sel =3D meson_drm_get_clk(dev, match->clkc_match,
> +				     match->clk_ids->legacy_ids[MESON_CLK_VCLK_SEL]);
> +	vclk2_sel =3D meson_drm_get_clk(dev, match->clkc_match,
> +				     match->clk_ids->legacy_ids[MESON_CLK_VCLK2_SEL]);
> +	vdac_sel =3D meson_drm_get_clk(dev, match->clkc_match,
> +				     match->clk_ids->legacy_ids[MESON_CLK_CTS_VDAC_SEL]);

[Severity: High]
Can vclk_sel, vclk2_sel, or vdac_sel be an ERR_PTR when passed to
clk_set_parent() below?

Because legacy DTs have no clocks phandle on the VPU node, fw_devlink does
not order clkc probing before meson-drm:

CPU0                                CPU1
meson_drm_get_clks()
  vclk_sel =3D meson_drm_get_clk()
    -> ERR_PTR(-EPROBE_DEFER)
                                    clkc probe
                                      of_clk_add_hw_provider()
  meson_drm_get_provider_clks()
    -> 0
  clk_set_parent(vclk_sel, ...)     <-- ERR_PTR dereference

clk_set_parent() only checks for NULL, acquires the global prepare_lock, and
immediately dereferences clk->exclusive_count and clk->core, causing a
kernel oops while holding prepare_lock (and component_mutex on the component
bind path).  The return values of the clk_set_parent() calls below are also
ignored.

> +
> +	ret =3D meson_drm_get_provider_clks(dev, match->clkc_match, match->clk_=
ids, priv);
> +	if (ret)
> +		return ret;
> +	clk_set_parent(vclk_sel, priv->clks[MESON_CLK_VID_PLL].clk);
> +	clk_set_parent(vclk2_sel, priv->clks[MESON_CLK_VID_PLL].clk);
> +	clk_set_parent(vdac_sel, priv->clks[MESON_CLK_VCLK2_DIV1].clk);

[Severity: High]
Does reparenting vclk2_sel to vid_pll here break MIPI-DSI on G12A/G12B/SM1?

On G12 platforms with MIPI-DSI, the mipi_dsi DT node uses assigned-clocks to
parent CLKID_VCLK2_SEL to CLKID_GP0_PLL so CLKID_CTS_ENCL drives the DSI
pixel clock.  meson_dw_mipi_dsi_probe() enables mipi_dsi->px_clk before
meson_drv_bind_master() completes and never reparents vclk2_sel afterwards.

Because g12a_vclk2_sel carries CLK_SET_RATE_NO_REPARENT, later
clk_set_rate() calls on mipi_dsi->px_clk in dw_mipi_dsi_phy_init() cannot
switch vclk2_sel back to gp0_pll, leaving the DSI pixel clock sourced from
vid_pll.  Previously, meson_vclk_setup() only routed VCLK2_SEL to vid_pll
during CVBS modeset.

The commit message also does not mention that this fallback path reparents
vclk_sel, vclk2_sel, and cts_vdac_sel at bind time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml-drm-to=
-ccf-v1-0-da0a6effd5ab@aliel.fr?part=3D3
