Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88E8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6aXZG1h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B8CE10E00F;
	Tue, 15 Dec 2026 11:03:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A638010E00F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:03:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 626DE41B37;
 Tue, 15 Dec 2026 11:03:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111421F00936;
 Tue, 15 Dec 2026 11:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332613;
 bh=p4CGfts9pWHDAcC/8YEoPiudl/vE5Q0mQbyo++ERfXw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=D6aXZG1hc9jS2z7G+zETe/aJGfj2USt+y20mmNBbf7gxre8UMsAHbtm0iAO/ht0tR
 8RlCYPHkzukVAnJLHB6ASnYfVomL+Bix+/UMntpblTkAre6m/EW5X3+xyt6SdCHQ4i
 hcMv4effZ1RWXbMGh2b1e5uoMRUW+HLr3LrJkLd4jr25lQdSmp8HdiDqmpomzc0hJ1
 nhzOLEMXDFDZUXqm80L234oibgA6ABiGsnfG5pXnLPFXvHcPOwzw6rMUMMlvci6qOB
 m2PONvym1zqOyqifbyyRbb0727LZT9ZVpAtGA3tZG1wdxlmFVz8M/NgwDnYnFE6RBK
 f1QpJb8D77jgg==
Message-ID: <sashiko-outbox-270448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/15] arm64: dts: rockchip: rk3568-rock-3b: Enable the
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-9-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-9-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:03:32 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: rockchip: undisclosed vdd_npu boot-on and min-uV
  changes
- [Medium] arm64: dts: rockchip: missing vdd_npu enable ramp delay for
  pd_npu
- [Low] arm64: dts: rockchip: commit subject line split across a blank
  line
--

commit 5f2016e7c9dfc5ec833025334cb61a033c5dab8a
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: Enable the

This patch enables the NPU and its IOMMU on the Radxa ROCK 3B, wires
vdd_npu as the NPU power domain supply, and updates the vdd_npu
regulator properties.

> arm64: dts: rockchip: rk3568-rock-3b: Enable the
>
>  NPU

[Severity: Low]
An accidental blank line splits the commit subject in half, leaving
"NPU" as an indented paragraph in the commit body.  It should be
rejoined onto one line as "arm64: dts: rockchip: rk3568-rock-3b: Enable
the NPU".

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64=
/boot/dts/rockchip/rk3568-rock-3b.dts
> index b9f09087b1766..fe5350f2fc255 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> @@ -383,8 +383,9 @@ regulator-state-mem {
> =20
>  			vdd_npu: DCDC_REG4 {
>  				regulator-name =3D "vdd_npu";
> +				regulator-boot-on;
>  				regulator-initial-mode =3D <0x2>;
> -				regulator-min-microvolt =3D <500000>;
> +				regulator-min-microvolt =3D <825000>;
>  				regulator-max-microvolt =3D <1350000>;
>  				regulator-ramp-delay =3D <6001>;

[Severity: Medium]
Are the regulator-boot-on addition and the regulator-min-microvolt bump
on vdd_npu intentional?  Neither change is mentioned in the commit
message.

Per Documentation/devicetree/bindings/regulator/regulator.yaml,
regulator-boot-on is only for regulators whose enable state software
cannot read back, whereas RK809 DCDC_REG4 supports readback via
rk8xx_is_enabled_wmsk_regmap().

Setting it makes set_machine_constraints() enable vdd_npu at PMIC probe
even when pd_npu is off or the NPU driver is not loaded, which works
against genpd managing the rail via domain-supply.

Raising regulator-min-microvolt to 825000 also causes
machine_constraints_voltage() to actively raise DCDC_REG4 to 825 mV at
probe if it started lower, and blocks future OPP tables from using
voltages between 500 mV and 825 mV.

> @@ -852,3 +853,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
>  		remote-endpoint =3D <&hdmi_in_vp0>;
>  	};
>  };
> +
> +&pd_npu {
> +	domain-supply =3D <&vdd_npu>;
> +};

[Severity: Medium]
Does vdd_npu need regulator-enable-ramp-delay now that pd_npu power
cycles it dynamically?

In drivers/regulator/rk808-regulator.c, rk809_reg for DCDC_REG4 has no
.enable_time and rk817_buck_ops_range provides no .enable_time callback.
Because vdd_npu only sets regulator-ramp-delay (used for voltage
changes, not enabling from off), _regulator_get_enable_time() returns 0.

As a result, _regulator_do_enable() calls fsleep(0) and
rockchip_pd_power_on() runs rockchip_pd_power(pd, true) right after the
I2C enable write, risking a power-domain timeout or unstable NPU
bring-up if DCDC_REG4 has not finished ramping from 0 V.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D8
