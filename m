Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA703606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a53vm0UD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AEEE10EC97;
	Sun, 20 Dec 2026 22:50:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F4E310E187
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:50:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 25BCD41FE1;
 Sun, 20 Dec 2026 22:50:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2721F000D9;
 Sun, 20 Dec 2026 22:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797807033;
 bh=2MPYDimWrPVzT048ZMHp+mmqnIVTpMB8vTTiyzDLXKg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=a53vm0UDHbxc1aNn6vpzRVBmAdoHdFxepIP1HC8BpywcDrr8uDy2AWMDl93ExfVjE
 DPtxoRc/JS4ZbWKwwz87TM/TSDFuUdktamqTMczeKay4E5F6jA9yiajaokEqbkFBpN
 wX3bTJuI9S02TQwo8vRnctIDqfBW4QiOCrzuwPfuEJM/SqsU9BgQP831hw8rAnENLu
 FkJ4T6dqSraXmDJGd+Zzd3Mpgh3mY/ggNca6MJ1mNNeqETQIDxbvRmpnwF86veGB9Q
 TsaRJiPAQXALCc+yf6bB/D1dOLto0yA97FxNGyO0fYCyGQRC38fYjVQCaE9nTw9lQK
 P5K+NyBEqp/OA==
Message-ID: <sashiko-outbox-280702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND 7/7] arm64: dts: rockchip: Add Higole F8R tablet
To: Philip <dieselnutjob@tuxtab.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220223720.483103-8-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-8-dieselnutjob@tuxtab.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:50:32 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] arm64: dts: rockchip: unreferenced vcc5v0_otg leaves OTG host
  without VBUS
- [Medium] arm64: dts: rockchip: vcc_camera binds unrelated camera_rst
  pinctrl
- [Low] arm64: dts: rockchip: non-generic node name rk817-sound for
  audio card
- [Low] arm64: dts: rockchip: missing rockchip,hw-tshut-polarity on
  tsadc
- [Low] arm64: dts: rockchip: touchscreen node claims six unrelated pins
  via tp_pins
- [Low] arm64: dts: rockchip: combphy2 enabled with no enabled consumer
- [Low] arm64: dts: rockchip: vdd_logic mixes off-in-suspend and
  suspend-microvolt
--

commit db0c7df145ade4999ccb31a5b61e5786a133f1cc
Author: Philip <dieselnutjob@tuxtab.com>

arm64: dts: rockchip: Add Higole F8R tablet

This commit adds the device tree for the Higole F8R RK3566 tablet and wires
it into the Rockchip arm64 devicetree Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3566-higole-f8r.dts b/arch/ar=
m64/boot/dts/rockchip/rk3566-higole-f8r.dts
> new file mode 100644
> index 0000000000000..1d00c761ffb49
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3566-higole-f8r.dts
> @@ -0,0 +1,878 @@

[ ... ]

> +	/* camera power switch; kept on as on the factory firmware */
> +	vcc_camera: regulator-vcc-camera {
> +		compatible =3D "regulator-fixed";
> +		enable-active-high;
> +		gpio =3D <&gpio2 RK_PB1 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&camera_rst>;
> +		regulator-name =3D "vcc_camera";
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};

[Severity: Medium]
Should vcc_camera bind a pinctrl group for GPIO2_B1 instead of camera_rst?

camera_rst configures GPIO4_B1 and GPIO4_A6, so probing this always-on
regulator permanently claims pinctrl ownership of two unrelated camera reset
pins in pin_request(), causing any camera driver or overlay claiming them to
fail with -EINVAL while leaving GPIO2_B1 unconfigured.

[ ... ]

> +	/*
> +	 * 5V output to the USB OTG port. Not referenced on purpose: the
> +	 * mainline usb2phy only offers an always-on phy-supply, which would
> +	 * also drive VBUS while a charger is attached. Switch it on by hand
> +	 * (or hook it to a role switch) when host mode on that port is needed.
> +	 */
> +	vcc5v0_otg: regulator-vcc5v0-otg {
> +		compatible =3D "regulator-fixed";
> +		enable-active-high;
> +		gpio =3D <&gpio3 RK_PA5 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&vcc5v0_otg_en>;
> +		regulator-name =3D "vcc5v0_otg";
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		vin-supply =3D <&dcdc_boost>;
> +	};

[Severity: Medium]
Can vcc5v0_otg actually be switched on by hand for USB OTG host mode as the
comment suggests?  Because usb_host0_xhci has dr_mode =3D "otg" with no VBUS
supply reference, reg_fixed_voltage_probe() requests GPIO3_A5 with
GPIOD_OUT_LOW and holds the line.

Regulator sysfs attributes are read-only (DEVICE_ATTR_RO), and userspace GP=
IO
requests fail with -EBUSY while the fixed regulator driver owns the pin, so
bus-powered OTG host devices get no 5V VBUS unless the regulator is unbound
first.

> +
> +	rk817-sound {
> +		compatible =3D "simple-audio-card";

[Severity: Low]
Devicetree conventions call for generic node names rather than chip-specific
ones; should this node be named sound instead of rk817-sound?

[ ... ]

> +&combphy2 {
> +	status =3D "okay";
> +};

[Severity: Low]
Is combphy2 needed here?  Its only consumers in rk356x-base.dtsi (sata2_por=
t0
and pcie2x1) remain disabled, so enabling it probes rockchip_combphy_probe()
and registers an unused PHY provider.

[ ... ]

> +			vdd_logic: DCDC_REG1 {
> +				regulator-always-on;
> +				regulator-boot-on;
> +				regulator-min-microvolt =3D <500000>;
> +				regulator-max-microvolt =3D <1350000>;
> +				regulator-ramp-delay =3D <6001>;
> +				regulator-initial-mode =3D <0x2>;
> +				regulator-name =3D "vdd_logic";
> +				regulator-state-mem {
> +					regulator-off-in-suspend;
> +					regulator-suspend-microvolt =3D <900000>;
> +				};
> +			};

[Severity: Low]
Why does vdd_logic specify regulator-suspend-microvolt alongside
regulator-off-in-suspend?  regulator-suspend-microvolt is deprecated in the
regulator binding, and __suspend_set_state() still invokes
set_suspend_voltage() on a rail that is disabled in suspend.

[ ... ]

> +	tp {
> +		/* copied from the BSP: touch pins plus other board pin defaults */
> +		tp_pins: tp-pins {
> +			rockchip,pins =3D <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_up>,
> +					<4 RK_PC4 RK_FUNC_GPIO &pcfg_pull_up>,
> +					<3 RK_PB2 RK_FUNC_GPIO &pcfg_pull_up>,
> +					<0 RK_PA0 RK_FUNC_GPIO &pcfg_output_low_pull_down>,
> +					<3 RK_PA7 RK_FUNC_GPIO &pcfg_pull_up>,
> +					<3 RK_PD7 RK_FUNC_GPIO &pcfg_pull_up>,
> +					<4 RK_PA0 RK_FUNC_GPIO &pcfg_pull_down>,
> +					<0 RK_PC2 RK_FUNC_GPIO &pcfg_pull_none>;
> +		};
> +	};

[Severity: Low]
Should the six pins not used by touchscreen@14 be split out of tp_pins?

touchscreen@14 only uses GPIO0_B0 and GPIO0_C2, so bundling the other six
board pins here gives the touchscreen device pinctrl ownership over them
(blocking other consumers with -EINVAL) and ties their default configuration
to whether the goodix driver binds.

[ ... ]

> +&tsadc {
> +	/* tshut mode 0:CRU 1:GPIO; CRU reset as on the factory firmware */
> +	rockchip,hw-tshut-mode =3D <0>;
> +	status =3D "okay";
> +};

[Severity: Low]
Should tsadc also specify rockchip,hw-tshut-polarity?  rk356x-base.dtsi does
not set a default, and rockchip_configure_from_dt() unconditionally checks
for it regardless of tshut_mode, logging a boot-time dev_warn() fallback
message on every boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220223720.4831=
03-1-dieselnutjob@tuxtab.com?part=3D7
