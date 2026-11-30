Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B61606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy16kXZd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 801B410F3E7;
	Mon, 30 Nov 2026 19:32:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1332089089
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:32:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E3CE8605F9;
 Mon, 30 Nov 2026 19:32:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9541F00896;
 Mon, 30 Nov 2026 19:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796067129;
 bh=gpzAutOdIT3kFbVVLBL8iM5dZSaimLfyd0YeunEqu9Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cy16kXZdUErC7+xvP5x+rp9xvzxSm77VFgc6xL+hUMqVnQKzHd7SE1JVAX52tGeO+
 azDjqxKp0khZJ1IBecJUc+EEPX2HGfgKdlZEuUfiM3VJDBsV8auiTatiXfpMXGXD11
 B1wfLhzsvtWGx89rFZ5k3d+Mf4zJ9iU2pNgef8BiTObRITNol+2rkCmLo9it/UPs+4
 +MOslu95aVsZX0AlUKrBymRDOtpcVSM8Cn6PzfcpRAtfhP2BCPIzO5/TTIGh7G2HYx
 wy0YuSrR9IvAibN1j9dCtDob3QT/XmEKu055pTGOEqfL/PwkqAJZ8UW7FPJHIOtWGE
 fk2GkK42+eulw==
Message-ID: <sashiko-outbox-241910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 19:32:08 +0000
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
- [Medium] ARM: dts: imx: missing IOMUXC pinmux for Kobo Clara 2E
  backlight GPIOs
--

commit ebce1ef7c96a74606867ed907a6a2fdadf34c40a
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: dts: imx: Add backlight for Kobo Clara 2e

This commit adds the fixed power regulator and the two aw99703 backlight
nodes for the Kobo Clara 2e device tree.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b=
/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> index 6f2deb366e029..6b60c94e21579 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> @@ -53,6 +53,14 @@ memory@80000000 {
>  		reg =3D <0x80000000 0x20000000>;
>  	};
> =20
> +	reg_bl: regulator-backlight {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "bl_power";
> +		gpio =3D <&gpio5 13 GPIO_ACTIVE_HIGH>;
> +		startup-delay-us =3D <20000>;
> +		enable-active-high;
> +	};
> +
>  	reg_wifi: regulator-wifi {
>  		compatible =3D "regulator-fixed";
>  		regulator-name =3D "SD3_SPWR";
> @@ -80,7 +88,18 @@ &i2c1 {
>  	clock-frequency =3D <100000>;
>  	status =3D "okay";
> =20
> -	/* backlight aw99703 at 0x36 */
> +	backlight@36 {
> +		compatible =3D "awinic,aw99703";
> +		reg =3D <0x36>;
> +		vin-supply =3D <&reg_bl>;
> +		enable-gpios =3D <&gpio2 10 GPIO_ACTIVE_HIGH>;
> +		label =3D "cold";
> +
> +		awinic,ovp-microvolt =3D <24000000>;
> +		awinic,ocp-microamp =3D <900000>;
> +		awinic,channel-mask =3D <1>;
> +		awinic,inductor-nanohenry =3D <10000>;
> +	};
>  };
> =20
>  &i2c2 {
> @@ -90,7 +109,18 @@ &i2c2 {
>  	clock-frequency =3D <100000>;
>  	status =3D "okay";
> =20
> -	/* backlight aw99703 at 0x36 */
> +	backlight@36 {
> +		compatible =3D "awinic,aw99703";
> +		reg =3D <0x36>;
> +		vin-supply =3D <&reg_bl>;
> +		enable-gpios =3D <&gpio2 10 GPIO_ACTIVE_HIGH>;
> +		label =3D "warm";

[Severity: Medium]
Are pinctrl configurations missing for the backlight GPIOs in reg_bl
(gpio5 13, MX6SLL_PAD_SD1_DATA2__GPIO5_IO13) and the backlight@36 nodes
(gpio2 10, MX6SLL_PAD_EPDC_PWR_CTRL3__GPIO2_IO10)?

On i.MX6SLL, imx_pmx_ops does not implement .gpio_request_enable, so
requesting a GPIO does not switch the IOMUXC pad mux mode to GPIO.  Both
pads reset to ALT0 rather than ALT5 GPIO mode, leaving the backlight
power and enable pins unmuxed unless configured by the bootloader.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-bl-aw99703=
-upstr-v1-0-986a15505ad7@kemnade.info?part=3D3
