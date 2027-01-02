Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C52606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxBIW9mq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C794210E47D;
	Sat,  2 Jan 2027 11:31:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E295A10E47D
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 11:31:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96F1342A51;
 Sat,  2 Jan 2027 11:31:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F8C1F000C4;
 Sat,  2 Jan 2027 11:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798889494;
 bh=lt95oyG2W4WM4z95X6i23kaQjVAKwYw/aw9kY5IpYIU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FxBIW9mqsobuxAoOF3EtqKdcNz2/z2z1/VNWD8WgXelQJWgCTJgOrkKS1nTuKn+hi
 PYkl0JNo9VqR2JqZ9gFYeHUwfqMw/ZSAn4Th7E7D77pCvV+RbCJScmq+QA5K7wGxIY
 l/oolPWBjnmXXTc0pextvI9P2bzDYJ2BCC5EyCPEFrwEuPCR41b+jBXhJsxt+py0al
 AKTxYudoj8vNwHqEmi99lmJ212aDY917zrYhmnI+xkyAXarRCb4wSBgY0r/zRg0JZQ
 zJUNTwakEwN7jGN1mMsnYbxUrelS2GYSVaE87mwJW9sKKPughg11KN30MAffrUmayD
 qu5o7H8Ve36pA==
Message-ID: <sashiko-outbox-295349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: enable display
To: "Illia Novikov" <illania22@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102112221.5509-4-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
 <20270102112221.5509-4-illania22@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 11:31:33 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: inverted GPIO_ACTIVE_HIGH reset-gpios on pipa
  panel@0
- [Medium] arm64: dts: qcom: conflicting bias-pull-down and output-high
  on gpio75
- [Low] arm64: dts: qcom: non-generic fixed-regulator node names on pipa
--

commit 9b03047fcbfbbba4f26b886cd2decba0be404b17
Author: Illia Novikov <illania22@gmail.com>

arm64: dts: qcom: sm8250-xiaomi-pipa: enable display

This commit enables the display subsystem for the Xiaomi Pad 6 by adding
the panel fixed regulators, dual-DSI nodes, panel endpoint graph, and
TLMM pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64=
/boot/dts/qcom/sm8250-xiaomi-pipa.dts
> index f11e4e244dffd..0a94a3b000898 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
> @@ -79,6 +79,26 @@ bl_vddneg_5p5: bl-vddneg-regulator {
>  		regulator-boot-on;
>  	};
> =20
> +	display_panel_dvdd_buck: display-panel-dvdd-buck {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "display_panel_dvdd_buck";
> +		regulator-min-microvolt =3D <1300000>;
> +		regulator-max-microvolt =3D <1300000>;
> +		gpio =3D <&tlmm 36 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-boot-on;
> +	};
> +
> +	display_panel_dvdd_ldo: display-panel-dvdd-ldo {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "display_panel_dvdd_ldo";
> +		regulator-min-microvolt =3D <1300000>;
> +		regulator-max-microvolt =3D <1300000>;
> +		gpio =3D <&tlmm 13 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-boot-on;
> +	};

[Severity: Low]
Should display-panel-dvdd-buck and display-panel-dvdd-ldo use generic
regulator-* node names, such as regulator-display-panel-dvdd-buck and
regulator-display-panel-dvdd-ldo?  The fixed-regulator.yaml schema marks
non-matching node names as deprecated.

[ ... ]

> +	panel: panel@0 {
> +		compatible =3D "xiaomi,pipa-nt36532", "novatek,nt36532";
> +		reg =3D <0>;
> +
> +		vddio-supply =3D <&vreg_l14a_1p88>;
> +		dvddbuck-supply =3D <&display_panel_dvdd_buck>;
> +		dvddldo-supply =3D <&display_panel_dvdd_ldo>;
> +		reset-gpios =3D <&tlmm 75 GPIO_ACTIVE_HIGH>;

[Severity: High]
Should reset-gpios use GPIO_ACTIVE_LOW instead of GPIO_ACTIVE_HIGH?

panel-common.yaml defines reset-gpios as active-low, and pipa_reset() in
panel-novatek-nt36532.c ends with logical 1 to take the panel out of
reset, confirming the hardware pin is active-low.

In nt36532_unprepare(), the driver sets reset_gpio to logical 1 before
regulator_bulk_disable().  With GPIO_ACTIVE_HIGH, that drives gpio75
physically high while powering off vddio, dvddbuck, and dvddldo, risking
back-powering the panel and locking an inverted polarity into the DT ABI.

Switching reset-gpios to GPIO_ACTIVE_LOW and inverting
pipa_panel_info.reset_gpio_flags and pipa_reset() in
panel-novatek-nt36532.c would align the binding and power-off paths.

[ ... ]

> +&tlmm {
> +	sde_dsi_active: sde-dsi-active-state {
> +		pins =3D "gpio75";
> +		function =3D "gpio";
> +		drive-strength =3D <8>;
> +		bias-disable;
> +		output-high;
> +	};
> +
> +	sde_dsi_sleep: sde-dsi-sleep-state {
> +		pins =3D "gpio75";
> +		function =3D "gpio";
> +		drive-strength =3D <2>;
> +		bias-pull-down;
> +		output-high;
> +	};

[Severity: Medium]
Does sde_dsi_sleep have a conflicting bias-pull-down and output-high
configuration on gpio75?

msm_config_group_set() in pinctrl-msm.c enables the push-pull output
driver at logic high alongside the internal pull-down, causing static
leakage current and holding the active-low reset pin physically high in
sleep.

Both sde_dsi_active and sde_dsi_sleep also force output-high even though
gpio75 is driven via reset-gpios, so omitting output-high from both
states would let gpiolib control the pin level cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102112221.5509=
-1-illania22@gmail.com?part=3D3
