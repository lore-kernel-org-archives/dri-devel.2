Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDCA606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnX2PzaS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C4A21138DB;
	Fri, 18 Dec 2026 16:52:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBF6A1138DB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:52:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C4B2B40BD0;
 Fri, 18 Dec 2026 16:52:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624F51F000DD;
 Fri, 18 Dec 2026 16:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612722;
 bh=AgjtX2IR4m1fTvPr66bF30QZearCE9QZWG4DaWb4DcI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OnX2PzaSQ2JztwV8wepqchumjB9INcVQOb07qMH2APxZUuVudYJOJ3LEhOPZTXGiK
 vRZnd5GTnK8UmRBm0V0kxoOgDQ6f8kcWZCvonGuIYfeNvSKg9Y9nYgtUmsMnf8yMNR
 Q7AEG5IjsDtLWiY+QhlcX/JMB4HGnAjz3TMHcHju/xIs+OWtfJkslyu+reKMk7yjXX
 xFkzny0yDtl5NDNjf+nLYEY2M6h1S4D1y+QtXqi8Ne6j1zyPAnSP3z8DLUEtReOt49
 zXoByYGZRMbToXCA1wUEPLAygMVX/N/PVdlssTe1ESY5ihBubJ01FYVrZVjVXSWtbo
 z4So+XZBX9RTg==
Message-ID: <sashiko-outbox-278208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:52:02 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: Fairphone 4 display breaks without
  SPMI_PMIC_CLKDIV
--

commit 55be67f4949e29afb4aad79e4b9a2e328080379c
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge

This commit adds the Pixelworks PX8618 bridge node along with its 1.8V
fixed regulator, pinctrl states, and PMK8350 clkdiv clock, and rewires the
DSI0 endpoint and display panel to route through the bridge.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm=
64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> index 601ea23bd0f8a..fc4ff55feed62 100644
> --- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> @@ -81,6 +81,23 @@ lcdb_dummy: regulator-lcdb-dummy {
>  		regulator-max-microvolt =3D <5500000>;
>  	};
> =20
> +	vreg_px8618_1p8: regulator-px8618-1p8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "VDD_PX8618_1P8";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +
> +		gpio =3D <&tlmm 10 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		vin-supply =3D <&vreg_bob>;
> +
> +		regulator-boot-on;
> +
> +		pinctrl-0 =3D <&px8618_1p8_en_default>;
> +		pinctrl-names =3D "default";
> +	};

[ ... ]

> @@ -804,7 +821,45 @@ vreg_l7p: ldo7 {
>  		};
>  	};
> =20
> -	/* PX8618 @ 26 */
> +	bridge@26 {
> +		compatible =3D "pixelworks,px8618";
> +		reg =3D <0x26>;
> +
> +		clocks =3D <&pmk8350_clkdiv1 1>;
> +		assigned-clocks =3D <&pmk8350_clkdiv1 1>;
> +		assigned-clock-rates =3D <19200000>;
> +
> +		reset-gpios =3D <&tlmm 28 GPIO_ACTIVE_LOW>;
> +		wakeup-gpios =3D <&tlmm 49 GPIO_ACTIVE_HIGH>;
> +		ready-gpios =3D <&tlmm 8 GPIO_ACTIVE_HIGH>;
> +
> +		vdd-supply =3D <&vreg_px8618_1p8>;

[ ... ]

> @@ -844,7 +899,7 @@ panel_in: endpoint {
> =20
>  &mdss_dsi0_out {
>  	data-lanes =3D <0 1 2 3>;
> -	remote-endpoint =3D <&panel_in>;
> +	remote-endpoint =3D <&px8618_bridge_in>;
>  };

[Severity: High]
Does rewiring mdss_dsi0_out through bridge@26 break Fairphone 4 display
bringup on arm64 defconfig because CONFIG_SPMI_PMIC_CLKDIV is disabled?

bridge@26 requires pmk8350_clkdiv1 (provided by CONFIG_SPMI_PMIC_CLKDIV),
which defaults to n and stays disabled in arch/arm64/configs/defconfig even
after commit "arm64: defconfig: Enable Pixelworks PX8618 DRM bridge".

Without it, bridge@26 defers probe indefinitely and dsi_bind() never
completes devm_drm_of_get_bridge(), so the MSM DRM display pipeline never
binds.

With no active consumer, regulator_late_cleanup() then disables
vreg_px8618_1p8 (which sets regulator-boot-on without regulator-always-on)
and drives TLMM GPIO 10 low, powering down the PX8618 bridge and blanking
even the bootloader simple-framebuffer display.

Should the defconfig patch in this series also enable
CONFIG_SPMI_PMIC_CLKDIV, and should the commit message note the DTB
compatibility impact on existing configs and older kernels?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com?part=3D6
