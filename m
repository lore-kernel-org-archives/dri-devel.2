Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE25606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dzfxh/Bd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3483210EA47;
	Tue,  1 Dec 2026 20:24:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C360610FCAF
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:24:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AC509417B9;
 Tue,  1 Dec 2026 20:24:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240D91F00899;
 Tue,  1 Dec 2026 20:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156671;
 bh=skcInkt3Tka2U2axADsuS4+roxByrQABrElPX7B0a5Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Dzfxh/BdD7J9zFl3M41aOvHb0RD+o44z9ocq27udjdKr5Ax0qilScLxj3UIC0qrO0
 sAYpgrnzDSqVqQEKNKVlqhydOnmwW1iMEAgMOiqt5LpyTni6Uvtn+44H4NLtu+ITUA
 zKpHVKQIbMH/CWTRtakA301rLlVHPWQcShJpStSgvI4H+ftalQtcpUIATkB4dPeyVG
 Yurp3hcGFqG62Xe54qKRJFNm+qmZdRmyfE+tR1ysM2dF2IYxCY1k6YQyV2XjLobdLB
 R+9vKoB2ojqBDrxGaj0pnwMmpxY/ijCP2w8WM5w20HdUOU/uaUfrwsYVwIcB1bUIMj
 EMVdtWjQkzWFw==
Message-ID: <sashiko-outbox-244189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/13] soc: amlogic: Add Meson GX HHI system
 controller driver
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-3-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-3-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:24:30 +0000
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
- [High] soc: amlogic: meson_gx_hhi_sysctrl_probe() registers PHY
  provider before PHY
- [High] soc: amlogic: meson_gx_hhi_sysctrl_probe() hijacks child PHY
  node lookups
--

commit 5d78a854bc7adf16d895a668b567c24c0ad39b45
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

soc: amlogic: Add Meson GX HHI system controller driver

This commit adds a driver for the Amlogic Meson GX HHI system controller
that registers a PHY provider and creates an auxiliary device for the
HDMI TX PHY driver.

> diff --git a/drivers/soc/amlogic/meson-gx-hhi-sysctrl.c b/drivers/soc/aml=
ogic/meson-gx-hhi-sysctrl.c
> new file mode 100644
> index 0000000000000..d4ef41e422a27
> --- /dev/null
> +++ b/drivers/soc/amlogic/meson-gx-hhi-sysctrl.c

[ ... ]

> +static int meson_gx_hhi_sysctrl_probe(struct platform_device *pdev)
> +{
> +	struct phy_provider *phy_provider;
> +	struct auxiliary_device *auxdev;
> +	const char *phy_aux_name;
> +	struct device *dev =3D &pdev->dev;
> +
> +	phy_aux_name =3D device_get_match_data(dev);
> +	if (!phy_aux_name)
> +		return dev_err_probe(dev, -ENODEV, "missing PHY match data\n");
> +
> +	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate=
);
> +	if (IS_ERR(phy_provider))
> +		return dev_err_probe(dev, PTR_ERR(phy_provider),
> +				     "failed to register PHY provider\n");

[Severity: High]
Does registering the HHI MFD node with devm_of_phy_provider_register()
intercept lookups for child PHY nodes under the HHI node?

devm_of_phy_provider_register() passes NULL for the children node, which
causes __of_phy_provider_register() to set phy_provider->children to
dev->of_node, and of_phy_provider_lookup() matches any direct child of
phy_provider->children:

drivers/phy/phy-core.c:of_phy_provider_lookup() {
	...
		for_each_child_of_node_scoped(phy_provider->children, child)
			if (child =3D=3D node)
				return phy_provider;
	...
}

On G12A, G12B and SM1 SoCs, the HHI node contains the mipi_analog_dphy
child PHY node (compatible "amlogic,g12a-mipi-dphy-analog").  If
phy_meson_axg_mipi_dphy_probe() calls devm_phy_get(dev, "analog") before
phy_g12a_mipi_dphy_analog_probe() has created that PHY,
of_phy_provider_lookup() returns the HHI phy_provider instead of deferring
and of_phy_simple_xlate() returns -ENODEV, causing the MIPI D-PHY probe to
fail permanently.  Even after the child PHY driver probes,
of_phy_provider_lookup() matches the HHI provider first and pins the wrong
module owner.

> +
> +	auxdev =3D devm_auxiliary_device_create(dev, phy_aux_name, NULL);

[Severity: High]
Does registering phy_provider before the auxiliary HDMI TX PHY driver binds
break probe deferral for HDMI TX PHY consumers?

_of_phy_get_with_args() only returns -EPROBE_DEFER while
of_phy_provider_lookup() finds no provider for the node.  Once
devm_of_phy_provider_register() succeeds here, any consumer requesting the
PHY before the auxiliary driver has bound and called devm_phy_create()
reaches of_phy_simple_xlate(), which fails class_find_device_by_of_node()
and returns -ENODEV instead of -EPROBE_DEFER.  This happens whenever
CONFIG_MESON_GX_HHI_SYSCTRL=3Dy and the HDMI TX PHY driver is built as a
module or probes later, causing devm_phy_get() callers to fail permanently
and devm_phy_optional_get() callers to treat the PHY as absent.  In
addition, phy_provider->owner is set to this module rather than the PHY
driver module, and devres teardown on unbind destroys auxdev and its struct
phy before unregistering phy_provider.

Since auxiliary_device_create() already copies dev->of_node to
auxdev->dev.of_node, could the auxiliary PHY driver register the PHY
provider itself after calling devm_phy_create()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D3
