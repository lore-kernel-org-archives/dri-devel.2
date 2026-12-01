Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFA7606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKSw2RKb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CB6610FCAF;
	Tue,  1 Dec 2026 20:25:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0A8F10FCAF
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:25:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EC81F600D9;
 Tue,  1 Dec 2026 20:25:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375DC1F00893;
 Tue,  1 Dec 2026 20:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156747;
 bh=UXkIjU+myqxnbmd4zAm8+kP4oN7MZfMRl1XcvOPSPnk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JKSw2RKbi72ZTjEbWo83RfnAWLrSKtaTI1TRGk/8DRsjZFyyVpV4Z9Foh7MYMudBS
 ifZzYrOsqRQ+kUKgMUy87JmDVhB84M4kWpL8pDKPS3sb9+Uep/drVpjy6gmOwuws3a
 1ymOQ2LYP0ZQGVkJnMdtrPdthnR9EoxbA/XGnhcztDQXvptZxz95Eng3hqkRAOrWKk
 fxqJaRLFGfzwkKDaso6h73P+/jsHK6JcauE7gsfpkqZfQ0t9JstRtEia3+SXI6Lztb
 Jaieos51VC8a5DKQCEs3fovSR6qOsDhZViKCHyRCTJv0nsd2tapT1dchO9K+gmz97z
 AL2jSvyd3K4mg==
Message-ID: <sashiko-outbox-244195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL,
 GXM and G12A support
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:25:46 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: amlogic: missing PHY provider registration in
  meson_hdmi_phy_aux_probe()
--

commit 9c83a9c8c670c3d3e57ee4e8af9227943e479a17
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM and G12A support

This commit extends the Meson HDMI TX PHY driver to support GXBB, GXL, GXM,
and G12A SoCs as auxiliary devices, implementing generic PHY HDMI
configuration callbacks and a legacy creation helper.

> diff --git a/drivers/phy/amlogic/phy-meson-hdmi-tx.c b/drivers/phy/amlogi=
c/phy-meson-hdmi-tx.c
> index e4e606ab4eefa..66bf841411fd2 100644
> --- a/drivers/phy/amlogic/phy-meson-hdmi-tx.c
> +++ b/drivers/phy/amlogic/phy-meson-hdmi-tx.c
[ ... ]
> +static int meson_hdmi_phy_aux_probe(struct auxiliary_device *auxdev,
> +				    const struct auxiliary_device_id *id)
> +{
> +	const struct meson_hdmi_phy_data *data;
> +	struct device *dev =3D &auxdev->dev;
> +	struct device_node *parent_np =3D dev->parent->of_node;
> +	struct regmap *hhi;
> +	struct phy *phy;
> +
> +	data =3D (const struct meson_hdmi_phy_data *)id->driver_data;
> +	if (!data)
> +		return -EINVAL;
> +
> +	hhi =3D syscon_node_to_regmap(parent_np);
> +	if (IS_ERR(hhi))
> +		return dev_err_probe(dev, PTR_ERR(hhi),
> +				     "failed to get HHI regmap\n");
> +
> +	phy =3D meson_hdmi_phy_alloc(dev, parent_np, hhi, NULL, data);
> +	if (IS_ERR(phy))
> +		return dev_err_probe(dev, PTR_ERR(phy),
> +				     "failed to create PHY\n");
> +
> +	return 0;
> +}

[Severity: Medium]
Should meson_hdmi_phy_aux_probe() register the OF PHY provider with
devm_of_phy_provider_register() after meson_hdmi_phy_alloc(), instead of
relying on the parent sysctrl driver registering it before creating the
auxiliary device?

drivers/soc/amlogic/meson-gx-hhi-sysctrl.c:meson_gx_hhi_sysctrl_probe() {
    ...
	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate);
	if (IS_ERR(phy_provider))
		return dev_err_probe(dev, PTR_ERR(phy_provider),
				     "failed to register PHY provider\n");

	auxdev =3D devm_auxiliary_device_create(dev, phy_aux_name, NULL);
    ...
}

Because the provider is already live with of_phy_simple_xlate() before the
struct phy exists, any consumer lookup before meson_hdmi_phy_aux_probe()
completes (or when this driver is a not-yet-loaded module, defers, or is
unbound) gets -ENODEV from of_phy_simple_xlate() instead of -EPROBE_DEFER.
In addition, devm_phy_create() inside meson_hdmi_phy_alloc() publishes
phy->dev to phy_class before phy_set_drvdata(phy, priv) runs, leaving a
window where a concurrent consumer can look up the PHY and invoke phy_ops
with a NULL priv pointer.

Since auxiliary_device_create() already copies the parent OF node to
auxdev->dev.of_node, registering the provider here on dev after
meson_hdmi_phy_alloc() (as meson_hdmi_phy_platform_probe() does) avoids
both issues and ties the provider lifetime to the auxiliary driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D5
