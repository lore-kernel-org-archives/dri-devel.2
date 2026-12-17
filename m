Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E35C606AB3C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fe9o2XYB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C42FB11325C;
	Thu, 17 Dec 2026 17:14:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38CCB113257
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:14:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF7A342DEF;
 Thu, 17 Dec 2026 17:14:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2241F000DA;
 Thu, 17 Dec 2026 17:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797527691;
 bh=5wzZR3tfiKK2uhVRls/nt01xfaE59Bty9beEix7YJfU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Fe9o2XYBk6/Coo/NCJynoG1qGOZQQxHW8Ke3BrNQ6aNw1Vu67HZewRHaUEHe1mlUe
 Zd+K4z3Nq3KYBkFLFRObVCuL5i6VI6bGfPmxqFsNNZb4DLfWxRII5f92zDAYF473UM
 L5t0Nk1efY3sndWEjj+s90gbdES25KGIL9ywgcpweZXndPpDzHmqNtUqIKZrx19AAD
 vxIMlq1ETJTsNCFEwR3TJ1cF0A56hQTFpNKCP0oHscb2d/hxFlRQ06iPvzNXATpLvF
 C1ybMYODrbYUdVifPM4syneEc8ZWdtB5jf/ciWt8DCmVjKSuowYUQWgL/9TG1lxci8
 bF+/h1Dc/JkCQ==
Message-ID: <sashiko-outbox-275742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/10] arm64: dts: ti: k3-am62p-j722s-common-main:
 Add support for DSS
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-beagley-ai-display-v7-9-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
 <20261217-beagley-ai-display-v7-9-cc226a0642d0@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:14:49 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: ti: missing required ports nodes on DSS, OLDI,
  and DSI nodes
- [Low] arm64: dts: ti: duplicate dss0_vp1_clk and dss1_vp1_clk across
  SoC dtsis
- [Low] arm64: dts: ti: non-generic node name oldi-io-controller@8600
  for syscon
--

commit 190730885af87f72b2eb2e462584b08107401969
Author: Jayesh Choudhary <j-choudhary@ti.com>

arm64: dts: ti: k3-am62p-j722s-common-main: Add support for DSS

This commit adds the DSS0, DSS1, OLDI, DPHY-TX, and DSI device tree nodes
for AM62P and J722S, along with their bus address ranges and OLDI divider
clocks.

> diff --git a/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi b/arc=
h/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
> index e93f4ddbb2ddc..378459164a91e 100644
> --- a/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
> +++ b/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
> @@ -64,6 +64,11 @@ audio_refclk1: clock-controller@82e4 {
>  			#clock-cells =3D <0>;
>  		};
> =20
> +		dss_oldi_io_ctrl: oldi-io-controller@8600 {
> +			compatible =3D "ti,am625-dss-oldi-io-ctrl", "syscon";
> +			reg =3D <0x8600 0x200>;
> +		};
> +
>  		phy_gmii_sel: phy@4044 {
>  			compatible =3D "ti,am654-phy-gmii-sel";
>  			reg =3D <0x4044 0x8>;

[Severity: Low]
Should this node use the generic syscon@8600 name instead of
oldi-io-controller@8600?  The Devicetree specification and syscon.yaml
expect syscon@<offset> for syscon nodes, matching the other syscon nodes
in k3-am62p-j722s-common-wakeup.dtsi.

[ ... ]

> +	dss0: dss@30200000 {
> +		compatible =3D "ti,am62p-dss";
> +		reg =3D <0x00 0x30200000 0x00 0x1000>, /* common */
> +		      <0x00 0x30202000 0x00 0x1000>, /* vidl1 */
> +		      <0x00 0x30206000 0x00 0x1000>, /* vid */
> +		      <0x00 0x30207000 0x00 0x1000>, /* ovr1 */
> +		      <0x00 0x30208000 0x00 0x1000>, /* ovr2 */
> +		      <0x00 0x3020a000 0x00 0x1000>, /* vp1: Used for OLDI */
> +		      <0x00 0x3020b000 0x00 0x1000>, /* vp2: Used as DPI */
> +		      <0x00 0x30201000 0x00 0x1000>; /* common1 */
> +		reg-names =3D "common", "vidl1", "vid",
> +			    "ovr1", "ovr2", "vp1", "vp2", "common1";
> +		power-domains =3D <&k3_pds 186 TI_SCI_PD_EXCLUSIVE>;	/* DSS0 */
> +		clocks =3D <&k3_clks 186 6>,
> +			 <&dss0_vp1_clk>,
> +			 <&k3_clks 186 2>;
> +		clock-names =3D "fck", "vp1", "vp2";
> +		interrupts =3D <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH>;
> +		status =3D "disabled";
> +
> +		oldi-transmitters {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			dss0_oldi0: oldi@0 {
> +				reg =3D <0>;
> +				clocks =3D <&k3_clks 186 0>;
> +				clock-names =3D "serial";
> +				ti,oldi-io-ctrl =3D <&dss_oldi_io_ctrl>;
> +				power-domains =3D <&k3_pds 243 TI_SCI_PD_EXCLUSIVE>; /* OLDI0_VD */
> +				status =3D "disabled";
> +			};
> +
> +			dss0_oldi1: oldi@1 {
> +				reg =3D <1>;
> +				clocks =3D <&k3_clks 186 0>;
> +				clock-names =3D "serial";
> +				ti,oldi-io-ctrl =3D <&dss_oldi_io_ctrl>;
> +				power-domains =3D <&k3_pds 244 TI_SCI_PD_EXCLUSIVE>; /* OLDI1_VD */
> +				status =3D "disabled";
> +			};
> +		};
> +	};

[ ... ]

> +	dss1: dss@30220000 {
> +		compatible =3D "ti,am62p-dss";
> +		reg =3D <0x00 0x30220000 0x00 0x1000>, /* common */
> +		      <0x00 0x30222000 0x00 0x1000>, /* vidl1 */
> +		      <0x00 0x30226000 0x00 0x1000>, /* vid */
> +		      <0x00 0x30227000 0x00 0x1000>, /* ovr1 */
> +		      <0x00 0x30228000 0x00 0x1000>, /* ovr2 */
> +		      <0x00 0x3022a000 0x00 0x1000>, /* vp1: Used for DPI/OLDI */
> +		      <0x00 0x3022b000 0x00 0x1000>, /* vp2: Used for DPI/DSI */
> +		      <0x00 0x30221000 0x00 0x1000>; /* common1 */
> +		reg-names =3D "common", "vidl1", "vid",
> +			    "ovr1", "ovr2", "vp1", "vp2", "common1";
> +		power-domains =3D <&k3_pds 232 TI_SCI_PD_EXCLUSIVE>;	/* DSS1 */
> +		clocks =3D <&k3_clks 232 8>,
> +			 <&dss1_vp1_clk>,
> +			 <&k3_clks 232 4>;
> +		clock-names =3D "fck", "vp1", "vp2";
> +		interrupts =3D <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
> +		status =3D "disabled";
> +
> +		oldi-transmitters {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			dss1_oldi1: oldi@1 {
> +				reg =3D <1>;
> +				clocks =3D <&k3_clks 232 0>;
> +				clock-names =3D "serial";
> +				ti,oldi-io-ctrl =3D <&dss_oldi_io_ctrl>;
> +				power-domains =3D <&k3_pds 244 TI_SCI_PD_EXCLUSIVE>; /* OLDI1_VD */
> +				status =3D "disabled";
> +			};
> +		};
> +	};
> +
> +	dsi0: dsi@30500000 {
> +		compatible =3D "ti,j721e-dsi";
> +		reg =3D <0x0 0x30500000 0x0 0x100000>, <0x0 0x30270000 0x0 0x100>;
> +		clocks =3D <&k3_clks 231 2>, <&k3_clks 231 5>;
> +		clock-names =3D "dsi_p_clk", "dsi_sys_clk";
> +		power-domains =3D <&k3_pds 231 TI_SCI_PD_EXCLUSIVE>;
> +		interrupt-parent =3D <&gic500>;
> +		interrupts =3D <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH>;
> +		phys =3D <&dphy_tx0>;
> +		phy-names =3D "dphy";
> +		status =3D "disabled";
> +	};

[Severity: Medium]
Are dss0, dss1, their OLDI child nodes, and dsi0 missing their required
ports subnodes?

ti,am65x-dss.yaml validates oldi@0 and oldi@1 inline against
ti,am625-oldi.yaml, which requires ports (with port@0 and port@1) even
when the OLDI child is disabled.  Enabling dss0 or dss1 for DPI or DSI
without populating unused OLDI children fails make dtbs_check.

cdns,dsi.yaml similarly requires ports with port@1 on dsi0.  Adding
skeleton ports subnodes with labels here, as in k3-am62-main.dtsi and
k3-j721e-main.dtsi, keeps unused OLDI nodes schema-valid and lets board
files attach endpoints by phandle.

> diff --git a/arch/arm64/boot/dts/ti/k3-am62p.dtsi b/arch/arm64/boot/dts/t=
i/k3-am62p.dtsi
> index 9d6266d6ddb82..08541e615fb6e 100644
> --- a/arch/arm64/boot/dts/ti/k3-am62p.dtsi
> +++ b/arch/arm64/boot/dts/ti/k3-am62p.dtsi

[ ... ]

> @@ -144,6 +148,22 @@ cbass_wakeup: bus@b00000 {
>  		};
>  	};
> =20
> +	dss0_vp1_clk: clock-divider-oldi-dss0 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 186 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
> +	dss1_vp1_clk: clock-divider-oldi-dss1 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 232 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
>  	#include "k3-am62p-j722s-common-thermal.dtsi"
>  };
> =20
> diff --git a/arch/arm64/boot/dts/ti/k3-j722s.dtsi b/arch/arm64/boot/dts/t=
i/k3-j722s.dtsi
> index ca10c6904b69f..dd04accfc5189 100644
> --- a/arch/arm64/boot/dts/ti/k3-j722s.dtsi
> +++ b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
> @@ -228,6 +228,22 @@ cbass_wakeup: bus@b00000 {
>  		};
>  	};
> =20
> +	dss0_vp1_clk: clock-divider-oldi-dss0 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 186 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
> +	dss1_vp1_clk: clock-divider-oldi-dss1 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 232 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
>  	#include "k3-am62p-j722s-common-thermal.dtsi"
>  };

[Severity: Low]
Can dss0_vp1_clk and dss1_vp1_clk live once under a root / { ... }; node
in k3-am62p-j722s-common-main.dtsi instead of being duplicated in both
k3-am62p.dtsi and k3-j722s.dtsi?  Those two files are the only includers
of k3-am62p-j722s-common-main.dtsi, which is the sole consumer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-beagley-ai=
-display-v7-0-cc226a0642d0@ideasonboard.com?part=3D9
