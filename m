Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5877606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z31ndk7Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10C7910E376;
	Fri, 11 Dec 2026 10:40:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7840D10E376
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:39:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CB526622E1;
 Fri, 11 Dec 2026 10:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF2C1F0093B;
 Fri, 11 Dec 2026 10:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796985594;
 bh=cemdG0bkFpVU3uxpIBVH2YqLjcozGxr6yO4p7BtwZhQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z31ndk7QlhHy1cJGiWFDb7YY1+brGttwDLEhjfdLzfISLxVm6c7tpVXrv4KG4NWNX
 KkjQo7m+38egKUuIdgfQ2S/0Zh1TZhSwS7kcUVREzIE2NTpZhHfDjwSxqwGO8dTHP/
 9QhduCnROW9zrnUzUgxCrPZAlLhVHPSJ7YRw21wxDprgk/L0EsIY//d2/mdxCx2SEz
 5VbK7jzlLJIgrOr/xmhZNORivm8dev4kziMsN7g+Fkxd/ruO6PJ4H1dm3wx0euj5O0
 VzSdDD04AwlMsflIZGdZTZZ9TfjTnwC5eEN4wQY9RXyThCywMzKJfHAcqXVYxCQtjW
 iGknMmG7BibGw==
Message-ID: <sashiko-outbox-263124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO
 polarity
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211101618.1473593-2-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
 <20261211101618.1473593-2-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:39:54 +0000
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
- [High] drm/panel: synaptics-r63353: reset polarity inversion lacks DT
  fixup quirk
--

commit 64194623e3fdd20ac3cbce852d2f5dc40e587668
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

drm/panel: synaptics-r63353: Fix the reset GPIO polarity

This commit inverts the reset GPIO logical levels in the Synaptics R63353
panel driver so that 1 asserts reset and 0 releases it.

> diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu=
/drm/panel/panel-synaptics-r63353.c
> index d7f2499c961ea..4992bffb923c4 100644
> --- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
> +++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c

[ ... ]

> @@ -261,7 +261,7 @@ static int r63353_panel_probe(struct mipi_dsi_device =
*dsi)
>  	if (IS_ERR(panel->avdd))
>  		return PTR_ERR(panel->avdd);
> =20
> -	panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>  	if (IS_ERR(panel->reset_gpio)) {
>  		dev_err(dev, "failed to get RESET GPIO\n");
>  		return PTR_ERR(panel->reset_gpio);

[Severity: High]
Does inverting the reset GPIO polarity here without a gpiolib-of quirk break
existing DTBs for imx8mn-bsh-smm-s2 and imx8mn-bsh-smm-s2pro?

Since 33f1be2df81a ("arm64: dts: imx8mn-bsh-smm-s2/pro: add display setup"),
imx8mn-bsh-smm-s2-display.dtsi has declared reset-gpios as GPIO_ACTIVE_HIGH.
With an existing GPIO_ACTIVE_HIGH DTB, r63353_panel_power_on() now drives t=
he
active-low reset line physically low, leaving the panel permanently in rese=
t.

Although commit "arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset
polarity" updates the DTS separately, deployed DTBs and builds with only th=
is
driver patch remain broken.

Adding an active-low quirk for sharp,ls068b3sx02 in
of_gpio_try_fixup_polarity() (drivers/gpio/gpiolib-of.c) would keep legacy
DTBs working alongside updated GPIO_ACTIVE_LOW ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101618.1473=
593-1-dario.binacchi@amarulasolutions.com?part=3D1
