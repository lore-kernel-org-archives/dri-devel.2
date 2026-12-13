Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC2F606A6A0
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6oL70nw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4124D10E41B;
	Sun, 13 Dec 2026 10:12:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 205DD10E3EE
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:12:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB11A4024D;
 Sun, 13 Dec 2026 10:12:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE6C1F00936;
 Sun, 13 Dec 2026 10:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797156750;
 bh=9OjorjxI0fLQSFAP0JQgHfRNFEcbWeIO26A9RvlP6og=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Y6oL70nwKLR4vUOqQvxbt7/pK379VX9ejBNI2sbeIOnNKVKBuWf1eI5EIlQzoB9tk
 Q1mNKjX2VRQFzbqxRXxqmUGsKKbo1vrrh13TvsCnTFq368rXJZQExUxvw+CtciFefh
 Cg9qL2FmD4cRASkFKcWV3azfxtf9Ay0CNBB2BHmaVlt6VVPYQmQozjyKj96/7Qry1W
 +fee5rzMMgv0/adqSxVGj/SiT4ReSJFuM6czX1/0xsRu1VnbRqFtKAv2/Bckyfcjsz
 d87oaBTwI55diCIN8K19b7Akx1XCmfa5KgcCRl4EiU7n2RRJHBWUHXBI7awLdWvFUk
 xLFRBxSl68ENA==
Message-ID: <sashiko-outbox-266613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:12:29 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: amlogic: phy_meson_t7_hdmi_tx_power_off() does not clear
  CTRL1
--

commit d94fb4fea1bfac81e4c586981763700de125824c
Author: Lucas Tanure <tanure@linux.com>

phy: amlogic: add the T7 HDMI TX PHY driver

This commit adds a generic PHY driver for the Amlogic T7 HDMI TX PHY to
power the TMDS transmitter on and off.

> diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/aml=
ogic/phy-meson-t7-hdmi-tx.c
> new file mode 100644
> index 0000000000000..687823adb97e8
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> @@ -0,0 +1,132 @@

[ ... ]

> +static int phy_meson_t7_hdmi_tx_power_off(struct phy *phy)
> +{
> +	struct phy_meson_t7_hdmi_tx *priv =3D phy_get_drvdata(phy);
> +
> +	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
> +	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, 0);
> +	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Should phy_meson_t7_hdmi_tx_power_off() also clear T7_HDMI_PHY_CTRL1_ENABLE
in T7_HDMI_PHY_CTRL1?

phy_meson_t7_hdmi_tx_power_on() leaves T7_HDMI_PHY_CTRL1_ENABLE set.
Without clearing it here, phy_power_off() leaves the PHY digital clock,
FIFO, and FIFO write logic active while the analog registers are zeroed.

In drivers/gpu/drm/meson/meson_dw_hdmi.c, dw_hdmi_phy_disable() writes
cntl1_init back to HHI_HDMI_PHY_CNTL1 to clear bits 3:0.  Writing
T7_HDMI_PHY_CTRL1_CFG_ON or 0 to T7_HDMI_PHY_CTRL1 would complete the
teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D6
