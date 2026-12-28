Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CF9606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apD3DMu+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABD6C10EADC;
	Mon, 28 Dec 2026 17:46:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F38FD10EADC
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:45:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9973D43B1B;
 Mon, 28 Dec 2026 17:45:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1981B1F000DA;
 Mon, 28 Dec 2026 17:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479959;
 bh=Bi/glxaP8fgsGtwSa9UZ6lXIG32gx5MQkwN7bW1B+7Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=apD3DMu+qM0NGvOk1A0pe6ngwW/AIBc1ukPxJHcLvou6gKFbEuHvycXZ5CJWLewvv
 Qzj4vB80Zldn0K8816aibfDFp7QuHbw/1Q7SYOphE21hnw/vAHNqHcUPjfSRekV2/P
 Ii0CyFULCGrX9Vis3ZRgvTF0Uyr6IWnu9fBiENbhE+sI/E4MkW7qnKHO8Ft8slHyav
 JW+L+VHEIG1DtyIzKZa1FP92omAYn59rESXv8S5W+Bz0hTyK3j24iCdLrZaQOhee+1
 Zmyg2Elnm6XiD7Rl4uBoY/pfU8IjjuYD3R5NHIAkB5LJgTLiwATzJ6dxeu9ysFqUOd
 MnX/0OKmRSRZQ==
Message-ID: <sashiko-outbox-290691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/11] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL,
 GXM and G12A support
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-5-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-5-69cab331c28c@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:45:58 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] phy: amlogic: meson_hdmi_phy_probe() requires removed clocks
  property on Meson8
- [Medium] phy: amlogic: meson8_data.max_rate caps TMDS rate at 297 MHz,
  breaking higher modes
- [Low] phy: amlogic: commit message omits additional Meson8 behavior
  changes
- [Low] phy: amlogic: meson_hdmi_phy_create_legacy() lacks devm_ prefix
  and API docs
--

commit 5516221a248e25040efb4bd97bca84bc2132f1dc
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM and G12A support

This commit extends the Amlogic Meson HDMI TX PHY driver to support GXBB,
GXL, GXM, and G12A SoCs using per-SoC match data and generic PHY HDMI
configuration callbacks, and exports a legacy PHY creation helper for DTs
lacking a phys property.

> The Meson8 behaviour is preserved,
> except that the analog settings are now programmed from .configure()
> instead of .power_on(), and that the reset sequence uses
> read-modify-write updates of the CNTL1 enable bits.

[Severity: Low]
Does this commit message accurately describe all Meson8 behaviour changes?

The diff also changes meson_hdmi_phy_init() to write HHI_HDMI_PHY_CNTL1 and
HHI_HDMI_PHY_CNTL0 via meson_hdmi_phy_set_init_state(), changes
meson_hdmi_phy_power_off() to clear HHI_HDMI_PHY_CNTL1 before writing
HHI_HDMI_PHY_CNTL0, drops the mandatory IORESOURCE_MEM check in
meson_hdmi_phy_probe(), and restricts accepted TMDS rates to 25..297 MHz.

> diff --git a/drivers/phy/amlogic/phy-meson-hdmi-tx.c b/drivers/phy/amlogi=
c/phy-meson-hdmi-tx.c
> index e4e606ab4eefa..158b13e26a551 100644
> --- a/drivers/phy/amlogic/phy-meson-hdmi-tx.c
> +++ b/drivers/phy/amlogic/phy-meson-hdmi-tx.c

[ ... ]

> +/* Meson8, Meson8b, Meson8m2 */
> +static const struct meson_hdmi_phy_rate meson8_rates[] =3D {
> +	/* 2.97Gbps */
> +	{ 297000000, 0x08c31e8b },
> +	/* below 2.97Gbps, down to 250Mbps */
> +	{ 25000000,  0x08c34d0b },
> +};

[ ... ]

> +static const struct meson_hdmi_phy_data meson8_data =3D {
> +	.rates =3D meson8_rates,
> +	.num_rates =3D ARRAY_SIZE(meson8_rates),
> +	.max_rate =3D 297000000, /* HDMI 1.4b limited to 4k@30 */
> +	.has_tmds_clk =3D true,

[Severity: Medium]
Does setting meson8_data.max_rate equal to meson8_rates[0].min_rate
unintentionally reject valid Meson8 HDMI modes above 297 MHz?

Because meson_hdmi_phy_find_rate() rejects any rate above data->max_rate,
the 297000000 Hz entry in meson8_rates[] only matches that single exact
integer rate.  Previously, meson_hdmi_phy_power_on() applied 0x08c31e8b for
all rates >=3D 297 MHz with no 297 MHz ceiling, and drivers/clk/meson/meson=
8b.c
documents Meson8/8b/8m2 HDMI PLL support for 2975 MHz (297.5 MHz TMDS
character rate), while HDMI 1.4b allows up to 340 MHz.  Any such mode now
fails meson_hdmi_phy_validate() and meson_hdmi_phy_configure() with -EINVAL.

[ ... ]

> +static int meson_hdmi_phy_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	if (data->has_tmds_clk) {
> +		tmds_clk =3D devm_clk_get(dev, NULL);
> +		if (IS_ERR(tmds_clk))
> +			return dev_err_probe(dev, PTR_ERR(tmds_clk),
> +					     "failed to get TMDS clock\n");
> +	}

[Severity: High]
Will meson_hdmi_phy_probe() fail with -ENOENT on any Meson8/8b/8m2 DT that
conforms to the updated binding?

Earlier in this series, commit "dt-bindings: phy: amlogic: add GXBB, GXL and
G12A HDMI TX PHY" removed the clocks property from
amlogic,meson-hdmi-tx-phy.yaml (which has additionalProperties: false) and
from both Meson8 examples because the clock is managed by the VPU.  With
has_tmds_clk set on meson8_data and a mandatory devm_clk_get() here, any
binding-compliant Meson8 DT fails to probe.  Either drop tmds_clk and
has_tmds_clk, or switch to devm_clk_get_optional() if older DTs carrying
clocks still need to be tolerated.

> diff --git a/include/linux/phy/phy-meson-hdmi-tx.h b/include/linux/phy/ph=
y-meson-hdmi-tx.h
> new file mode 100644
> index 0000000000000..fe76a5f7efdb2
> --- /dev/null
> +++ b/include/linux/phy/phy-meson-hdmi-tx.h
> @@ -0,0 +1,19 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef __PHY_MESON_HDMI_TX_H
> +#define __PHY_MESON_HDMI_TX_H
> +
> +struct device;
> +struct regmap;
> +
> +enum meson_hdmi_phy_soc {
> +	MESON_HDMI_PHY_GXBB,
> +	MESON_HDMI_PHY_GXL,	/* GXL and GXM */
> +	MESON_HDMI_PHY_G12A,
> +};
> +
> +/* DEPRECATED: compat for DTs without "phys" on the HDMI TX node */
> +struct phy *meson_hdmi_phy_create_legacy(struct device *dev,
> +					 struct regmap *hhi,
> +					 enum meson_hdmi_phy_soc soc);
> +
> +#endif /* __PHY_MESON_HDMI_TX_H */

[Severity: Low]
Should meson_hdmi_phy_create_legacy() have a devm_ prefix and document its
ownership contract?

It allocates priv and the struct phy with devm_kzalloc_obj() and
devm_phy_create(), so the returned handle is devres-managed and does not
hold the consumer module and device references taken by phy_get().  If a
caller releases it with phy_put() or of_phy_put() instead of
devm_phy_destroy(), of_phy_put() underflows module_put() and drops the
device reference early, leading to a use-after-free on devres teardown.

The header also omits a forward declaration of struct phy and a stub for
when CONFIG_PHY_MESON_HDMI_TX is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D5
