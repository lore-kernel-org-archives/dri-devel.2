Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC9A606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C26dL0oV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2273110F091;
	Mon, 28 Dec 2026 17:42:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8500710F091
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:41:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5615B430B0;
 Mon, 28 Dec 2026 17:41:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47BB1F000D9;
 Mon, 28 Dec 2026 17:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479714;
 bh=GxLcoo1NnjUVBN3BLut74KaLauCRUFhF5n8pGGqlaQo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=C26dL0oVNgk6LZ8r8asrAgC+N7Gb5ymO9sZY4WuGQs0CgDJTXeRwirw6uIQ64UHZp
 alDRcPSTXzyk9VGHof2zUQBhMIdgxt0IN8Lx11+ETracOgR1ScNoTTTPa+Qbmv6BXr
 rv6opXWpG4tR8tg2mhwC7KC8ZvOu2/haJI9iBrhXPDtbB9lv6xpUrkvBftVn6ufTP4
 4SMlBEpxYHhJUhxVqbQZtKUOsem5F4a5OIS0tSTJ+XIlsW3g3XUIBGHrP8XqoB3IU5
 jm0T7At9DBLegxhceG1PSQo1p6ZpO42bi3sjVX8zauHM9BCtapD3QaTceh77Qzw6Fc
 rFElZKhfF10aQ==
Message-ID: <sashiko-outbox-290684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/11] phy: amlogic: rename Meson8 HDMI TX PHY driver
 to be SoC-generic
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-4-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-4-69cab331c28c@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:41:53 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: amlogic: renaming Kconfig, module, and driver breaks
  compatibility
--

commit fc56b2383b8ca66c2c93595acab522580f53357f
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

phy: amlogic: rename Meson8 HDMI TX PHY driver to be SoC-generic

This commit renames the Meson8 HDMI TX PHY driver file, Kconfig symbol,
module name, and internal symbols to be SoC-generic in preparation for
supporting GXBB, GXL, GXM, and G12A SoCs.

> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e5..294996869e832 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -2,14 +2,15 @@
>  #
>  # Phy drivers for Amlogic platforms
>  #
> -config PHY_MESON8_HDMI_TX
> -	tristate "Meson8, Meson8b and Meson8m2 HDMI TX PHY driver"
> -	depends on (ARCH_MESON && ARM) || COMPILE_TEST
> +config PHY_MESON_HDMI_TX
> +	tristate "Meson HDMI TX PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
>  	depends on OF
> +	select GENERIC_PHY
>  	select MFD_SYSCON
>  	help
>  	  Enable this to support the HDMI TX PHYs found in Meson8,
> -	  Meson8b and Meson8m2 SoCs.
> +	  Meson8b, Meson8m2, GXBB, GXL, GXM and G12A SoCs.
>  	  If unsure, say N.
> =20
>  config PHY_MESON8B_USB2
> diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
> index 91e3b9790c03e..2611ec8a056db 100644
> --- a/drivers/phy/amlogic/Makefile
> +++ b/drivers/phy/amlogic/Makefile
> @@ -1,5 +1,5 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> -obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+=3D phy-meson8-hdmi-tx.o
> +obj-$(CONFIG_PHY_MESON_HDMI_TX)			+=3D phy-meson-hdmi-tx.o
>  obj-$(CONFIG_PHY_MESON8B_USB2)			+=3D phy-meson8b-usb2.o
>  obj-$(CONFIG_PHY_MESON_GXL_USB2)		+=3D phy-meson-gxl-usb2.o
>  obj-$(CONFIG_PHY_MESON_G12A_USB2)		+=3D phy-meson-g12a-usb2.o
> diff --git a/drivers/phy/amlogic/phy-meson8-hdmi-tx.c b/drivers/phy/amlog=
ic/phy-meson-hdmi-tx.c
> similarity index 68%
> rename from drivers/phy/amlogic/phy-meson8-hdmi-tx.c
> rename to drivers/phy/amlogic/phy-meson-hdmi-tx.c
> index f6b5df74a58f5..e4e606ab4eefa 100644
> --- a/drivers/phy/amlogic/phy-meson8-hdmi-tx.c
> +++ b/drivers/phy/amlogic/phy-meson-hdmi-tx.c

[ ... ]

> @@ -140,21 +140,21 @@ static int phy_meson8_hdmi_tx_probe(struct platform=
_device *pdev)
>  	return PTR_ERR_OR_ZERO(phy_provider);
>  }
> =20
> -static const struct of_device_id phy_meson8_hdmi_tx_of_match[] =3D {
> +static const struct of_device_id meson_hdmi_phy_of_match[] =3D {
>  	{ .compatible =3D "amlogic,meson8-hdmi-tx-phy" },
>  	{ /* sentinel */ }
>  };
> -MODULE_DEVICE_TABLE(of, phy_meson8_hdmi_tx_of_match);
> +MODULE_DEVICE_TABLE(of, meson_hdmi_phy_of_match);
> =20
> -static struct platform_driver phy_meson8_hdmi_tx_driver =3D {
> -	.probe	=3D phy_meson8_hdmi_tx_probe,
> +static struct platform_driver meson_hdmi_phy_driver =3D {
> +	.probe	=3D meson_hdmi_phy_probe,
>  	.driver	=3D {
> -		.name		=3D "phy-meson8-hdmi-tx",
> -		.of_match_table	=3D phy_meson8_hdmi_tx_of_match,
> +		.name		=3D "meson-hdmi-tx-phy",
> +		.of_match_table	=3D meson_hdmi_phy_of_match,
>  	},
>  };

[Severity: Low]
Does renaming PHY_MESON8_HDMI_TX to PHY_MESON_HDMI_TX without a default
clause break existing kernel configurations?  Running make olddefconfig on
a .config with CONFIG_PHY_MESON8_HDMI_TX enabled will silently drop the
symbol and leave the driver disabled.

Renaming the module from phy-meson8-hdmi-tx to phy-meson-hdmi-tx without a
MODULE_ALIAS also breaks explicit modprobe or initramfs references.
Changing platform_driver.driver.name from phy-meson8-hdmi-tx to
meson-hdmi-tx-phy similarly changes the /sys/bus/platform/drivers/ path.

Keeping the existing Kconfig, module, and driver names (as
PHY_MESON8B_USB2 does when supporting newer SoCs) avoids these regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D4
