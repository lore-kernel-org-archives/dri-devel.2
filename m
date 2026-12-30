Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8284D606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvfbRLgR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE39310EB7C;
	Wed, 30 Dec 2026 10:36:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F368410EB7C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:36:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 363066020D;
 Wed, 30 Dec 2026 10:36:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A409C1F000DB;
 Wed, 30 Dec 2026 10:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798626987;
 bh=g1evsv55whFbi0jhy01PZuz8aPatspoeAUkGKCgBp5E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IvfbRLgRbuUIDJX/Da9Xmov/Ya9z4po7AAff9Yt422Vh74q+cNudPLyiXYCzyZZDf
 aN2j93+u53lU4aJ4BEXaAdcOXdeGWAs0MMwflVUFU/JdMOvATxMwgh9BTL/0M7u1g9
 jgNIbFuxboy3r/oN/IsuSRdAbhTOfQIcXnqqw3ukUCbcfV62dAZtrfe+hiWjRqWppz
 766SlFNgpqC/yDrS8evrZyk+4b4Xn00m88w0UzVekNZUchYYH/IhcgpMrGY462lB4F
 R5n/JZ63bCRnQ3aYPm2EztO6wbyD0o9uPOsC4RDVBYgjNAHwW88KnpVtLUQZISH+oZ
 w34xPEdvwLIig==
Message-ID: <sashiko-outbox-292702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] arm64: dts: qcom: add Radxa DragonStation 6
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-b4-ps786-dts-v1-4-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
 <20261230-b4-ps786-dts-v1-4-75d7b44a4204@radxa.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:36:27 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: qcom: unreferenced boot-on GPIO regulators disabled
  30s after boot
- [Medium] arm64: dts: qcom: duplicate vcc_3v3_ekey supply on pcie4 and
  wlan-connector
- [Medium] arm64: dts: qcom: missing pinctrl assignment on uart2 in
  DragonStation 6
- [Low] arm64: dts: qcom: wrong LED function on user-led3 and deprecated
  label usage
- [Low] arm64: dts: qcom: usb_2 child hub@3 marks other root-hub ports
  unused and fixed
--

commit feaea5354e6fb9e994529b316291c48b13692949
Author: Songjun Li <lisongjun@radxa.com>

arm64: dts: qcom: add Radxa DragonStation 6

This commit adds the devicetree and Makefile entries for the Radxa
DragonStation 6 board, pairing the RC786 carrier with the rCore-Q8280
module.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts =
b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
> new file mode 100644
> index 0000000000000..2fb641bd0cdc3
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
> @@ -0,0 +1,1454 @@

[ ... ]

> +		user-led2 {
> +			label =3D "carrier:blue:status";
> +			color =3D <LED_COLOR_ID_BLUE>;
> +			function =3D LED_FUNCTION_STATUS;
> +			gpios =3D <&tlmm 115 GPIO_ACTIVE_HIGH>;
> +			linux,default-trigger =3D "heartbeat";
> +		};
> +
> +		user-led3 {
> +			label =3D "carrier:green:power";
> +			color =3D <LED_COLOR_ID_GREEN>;
> +			function =3D LED_FUNCTION_STATUS;
> +			gpios =3D <&tlmm 158 GPIO_ACTIVE_HIGH>;
> +			linux,default-trigger =3D "default-on";
> +		};

[Severity: Low]
Should user-led3 use LED_FUNCTION_POWER instead of LED_FUNCTION_STATUS,
and can the deprecated label property be dropped from both user-led2 and
user-led3?

When label is present, led_parse_fwnode_props() returns early and ignores
both color and function, which also masks the wrong function on user-led3.

[ ... ]

> +	phy0_dvdd_0v8: regulator-phy0-dvdd-0v8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "phy0_dvdd_0v8";
> +		regulator-min-microvolt =3D <800000>;
> +		regulator-max-microvolt =3D <800000>;
> +		vin-supply =3D <&vcc_3v3>;
> +		gpio =3D <&tlmm 182 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		/* The enable input has a 1 ms RC filter */
> +		startup-delay-us =3D <3000>;
> +		pinctrl-0 =3D <&phy0_dvdd_en>;
> +		pinctrl-names =3D "default";
> +		regulator-boot-on;
> +	};
> +
> +	phy1_dvdd_0v8: regulator-phy1-dvdd-0v8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "phy1_dvdd_0v8";
> +		regulator-min-microvolt =3D <800000>;
> +		regulator-max-microvolt =3D <800000>;
> +		vin-supply =3D <&vcc_3v3>;
> +		gpio =3D <&tlmm 181 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		/* The enable input has a 1 ms RC filter */
> +		startup-delay-us =3D <3000>;
> +		pinctrl-0 =3D <&phy1_dvdd_en>;
> +		pinctrl-names =3D "default";
> +		regulator-boot-on;
> +	};

[ ... ]

> +	vcc_1v8: regulator-vcc-1v8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vcc_1v8";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +		vin-supply =3D <&vcc_1v8a>;
> +		gpio =3D <&tlmm 161 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		/* Longer delay for I2C pull-up to stabilize */
> +		startup-delay-us =3D <50000>;
> +		pinctrl-0 =3D <&vcc_1v8_reg_en>;
> +		pinctrl-names =3D "default";
> +		regulator-boot-on;
> +	};
> +
> +	vcc_1v8a: regulator-vcc-1v8a {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vcc_1v8a";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +		gpio =3D <&pmc8280c_gpios 4 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-boot-on;
> +		startup-delay-us =3D <1000>;
> +		pinctrl-0 =3D <&eth_phy_pwr_en>;
> +		pinctrl-names =3D "default";
> +	};

[Severity: High]
Will regulator_late_cleanup() disable phy0_dvdd_0v8, phy1_dvdd_0v8,
vcc_1v8, and vcc_1v8a 30 seconds after boot?

None of phy0_dvdd_0v8, phy1_dvdd_0v8, or vcc_1v8 has a DT consumer, and
vcc_1v8a is only referenced as vin-supply of vcc_1v8.  Because all four
set regulator-boot-on without regulator-always-on, their use_count stays
zero and regulator_late_cleanup() drives their enable GPIOs low, cutting
carrier 1.8 V (including I2C pull-ups) and Ethernet PHY power.  Adding
regulator-always-on (or connecting their consumers) would keep them
enabled.

[ ... ]

> +/* J18 E-KEY */
> +&pcie4 {
> +	vddpe-3v3-supply =3D <&vcc_3v3_ekey>;
> +	pinctrl-0 =3D <&pcie4_default>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +};

[Severity: Medium]
Should vddpe-3v3-supply be removed from pcie4 since wlan-connector
already claims vcc_3v3_ekey via vpcie3v3-supply?

With both properties set, qcom_pcie_init_2_7_0() enables vcc_3v3_ekey
before pci_pwrctrl_power_on_devices() runs pwrseq-pcie-m2 and holds its
own enable reference until host deinit.  That bypasses M.2 E-key power
sequencing and prevents pwrseq-pcie-m2 from powering the rail off while
the host bridge remains initialized.

[ ... ]

> +/* E-key Bluetooth */
> +&uart2 {
> +	uart-has-rtscts;
> +	status =3D "okay";
> +
> +	port {
> +		uart2_ep: endpoint {
> +			remote-endpoint =3D <&wlan_uart_ep>;
> +		};
> +	};
> +};

[Severity: Medium]
Is uart2 missing pinctrl-0 =3D <&qup_uart2_default> and
pinctrl-names =3D "default"?

Neither sc8280xp.dtsi nor sc8280xp-radxa-rcore-q8280.dtsi assigns
pinctrl to uart2.  Without it, the kernel never muxes gpio121 through
gpio124 to the qup2 function, breaking UART2 and hardware RTS/CTS for
M.2 E-key Bluetooth unless firmware pre-configured those pins.

[ ... ]

> +&usb_2 {
> +	status =3D "okay";
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	usb_hub_m2: hub@3 {
> +		compatible =3D "usb1a86,8091";
> +		reg =3D <3>;

[Severity: Low]
Does describing only hub@3 under usb_2 cause the other enabled root-hub
ports to be reported as unused and fixed?

Once any child with a reg property exists under the HCD node,
usb_of_get_connect_type() defaults every other undescribed port to
USB_PORT_NOT_USED instead of USB_PORT_CONNECT_TYPE_UNKNOWN.
set_usb_port_removable() then marks external devices attached to the
remaining HS and SS ports on usb_2 as DEVICE_FIXED in sysfs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-ps786-d=
ts-v1-0-75d7b44a4204@radxa.com?part=3D4
