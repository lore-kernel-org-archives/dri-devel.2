Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE15606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=7/LJ/TsP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6380610F44E;
	Mon, 30 Nov 2026 20:25:23 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AE8610F44B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=EdYFzlxvxopsNqfF+VOX8ZVNPc/WzMtjRjw1sdPsa5c=; t=1796070316; x=1797279916; 
 b=7/LJ/TsPsc1cmiYFzMAP3rvHfn6BmJluM9NBFg22/4CDLF4y3CcVSX+Jsu+G45duFUmZ1om9N47
 D6Agoj2powRtbVbp3R331claUT9xERyECK3XYZMXReE4racV8FPNVv/ifTr+lKK3/6y+GSiqI/xM1
 t6+TH0BDsvQCZDsTrGsaP1se1u48fGnxNqS/2MlIN8ERRqvEYzJH7qjZoX3W6L+M8uqzftG0cPab3
 ck7f899QqhXxRJ/Tr5jeE/9g/PmJ4pTi0v8P4DSatNF6TIvnY70/Y9tipEwxSl/vQV1pQoIloRLNI
 rN6RYXvVHN4Gv1JyS96t+cDtwH8oKND/LrXg==;
Date: Mon, 30 Nov 2026 21:25:09 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
Message-ID: <20261130212509.137eb5d8@kemnade.info>
In-Reply-To: <sashiko-outbox-241910@kernel.org>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
 <sashiko-outbox-241910@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 19:32:08 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ARM: dts: imx: missing IOMUXC pinmux for Kobo Clara 2E
>   backlight GPIOs
> --
> 
> commit ebce1ef7c96a74606867ed907a6a2fdadf34c40a
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> ARM: dts: imx: Add backlight for Kobo Clara 2e
> 
> This commit adds the fixed power regulator and the two aw99703 backlight
> nodes for the Kobo Clara 2e device tree.
> 
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> > index 6f2deb366e029..6b60c94e21579 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
> > @@ -53,6 +53,14 @@ memory@80000000 {
> >  		reg = <0x80000000 0x20000000>;
> >  	};
> >  
> > +	reg_bl: regulator-backlight {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "bl_power";
> > +		gpio = <&gpio5 13 GPIO_ACTIVE_HIGH>;
> > +		startup-delay-us = <20000>;
> > +		enable-active-high;
> > +	};
> > +
> >  	reg_wifi: regulator-wifi {
> >  		compatible = "regulator-fixed";
> >  		regulator-name = "SD3_SPWR";
> > @@ -80,7 +88,18 @@ &i2c1 {
> >  	clock-frequency = <100000>;
> >  	status = "okay";
> >  
> > -	/* backlight aw99703 at 0x36 */
> > +	backlight@36 {
> > +		compatible = "awinic,aw99703";
> > +		reg = <0x36>;
> > +		vin-supply = <&reg_bl>;
> > +		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
> > +		label = "cold";
> > +
> > +		awinic,ovp-microvolt = <24000000>;
> > +		awinic,ocp-microamp = <900000>;
> > +		awinic,channel-mask = <1>;
> > +		awinic,inductor-nanohenry = <10000>;
> > +	};
> >  };
> >  
> >  &i2c2 {
> > @@ -90,7 +109,18 @@ &i2c2 {
> >  	clock-frequency = <100000>;
> >  	status = "okay";
> >  
> > -	/* backlight aw99703 at 0x36 */
> > +	backlight@36 {
> > +		compatible = "awinic,aw99703";
> > +		reg = <0x36>;
> > +		vin-supply = <&reg_bl>;
> > +		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
> > +		label = "warm";  
> 
> [Severity: Medium]
> Are pinctrl configurations missing for the backlight GPIOs in reg_bl
> (gpio5 13, MX6SLL_PAD_SD1_DATA2__GPIO5_IO13) and the backlight@36 nodes
> (gpio2 10, MX6SLL_PAD_EPDC_PWR_CTRL3__GPIO2_IO10)?
> 
> On i.MX6SLL, imx_pmx_ops does not implement .gpio_request_enable, so
> requesting a GPIO does not switch the IOMUXC pad mux mode to GPIO.  Both
> pads reset to ALT0 rather than ALT5 GPIO mode, leaving the backlight
> power and enable pins unmuxed unless configured by the bootloader.
> 
According to page 1101 of IMX6SLL TRM 
IOMUXC_SW_MUX_CTL_PAD_EPDC_PWR_CTRL3 resets to ALT5 = GPIO
Same for
IOMUXC_SW_MUX_CTL_PAD_SD1_DATA2 according to page 1160.

If I would add muxes directly at the backlights, they would conflict,
adding them to i2c parents would also conflict because they
are at different i2c controllers. So I would have to specify them
far away, e.g. at the iomuxc node itself.

Regards,
Andreas
