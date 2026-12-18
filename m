Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C388606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLK9rtIi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 903A51138D8;
	Fri, 18 Dec 2026 16:51:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D4D21138D3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:50:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8ECD660E81;
 Fri, 18 Dec 2026 16:50:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D791F000DD;
 Fri, 18 Dec 2026 16:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612618;
 bh=D0JDpY3OaJt9mk9AqiKHU1gvb8JWP/teQR2X46zNScM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LLK9rtIiLiARseZd2hefx18PO734PQWpLWE9l/ZsbeaGz8PyUnBAXMpfM0Y36XmuI
 xjqPvYqHhfRZCVSyyRv0xnWaw1NJv0dwBcc8IMywqi2jHqYbjBMSuHhCqngd8DPG88
 n0xgyMh8xp1muKpqsBqmJyfGqn6PbsuDg/QFaH7ENvTP3BsJqWhkR44CGu3nQT42xU
 uk0im41C3xEhwfNMY/zBhE7zRfFHK1g8bBkkMm0vwqFzOp+S5BOzVkm1laykyyJ45Z
 U6hGAashLb2UyrKjhCblO8woPq4yerwRR1oivmICq4rUj78KnqFZnsba1wSjmAFdXo
 ek5ydFusiSuKw==
Message-ID: <sashiko-outbox-278206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261218-px8618-v1-7-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-7-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:50:17 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: dsi_bind() defers on defconfig lacking
  SPMI_PMIC_CLKDIV
- [Medium] arm64: dts: qcom: missing vreg_px8618_1p8 supply in
  simple-framebuffer
--

commit ead16522fe826467a486832541c311dc3e20a6ad
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge

This commit adds the 1.8V fixed regulator, enables the PMK8350 clkdiv1
clock, and wires the Pixelworks PX8618 bridge between mdss_dsi0_out and
the display panel on Fairphone 5.

> diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/ar=
m64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
> index 2758f1f57ac00..e2ac546cf26bb 100644
> --- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
> +++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
> @@ -180,6 +180,23 @@ vreg_oled_vci: regulator-oled-vci {
>  		regulator-boot-on;
>  	};
> =20
> +	vreg_px8618_1p8: regulator-px8618-1p8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "VDD_PX8618_1P8";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +
> +		gpio =3D <&tlmm 42 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		vin-supply =3D <&vreg_bob>;
> +
> +		regulator-boot-on;
> +
> +		pinctrl-0 =3D <&px8618_1p8_en_default>;
> +		pinctrl-names =3D "default";
> +	};

[Severity: Medium]
Does adding vreg_px8618_1p8 without referencing it in chosen/framebuffer
blank simple-framebuffer after regulator_late_cleanup() runs?

Because vreg_px8618_1p8 is regulator-boot-on and px8618_bridge_probe()
does not enable vdd until modeset, its use_count remains zero while
simple-framebuffer is active.  regulator_late_cleanup() then disables
the regulator, cutting 1.8V power to the bridge.

Adding vreg_px8618_1p8 to chosen/framebuffer alongside vreg_oled_vci and
vreg_oled_dvdd (as done in 3d4142cac46b ("arm64: dts: qcom:
qcm6490-fairphone-fp5: Add supplies to simple-fb node")) would keep the
continuous splash powered.

[ ... ]

> @@ -885,7 +902,44 @@ vreg_l7p: ldo7 {
>  		};
>  	};
> =20
> -	/* Pixelworks @ 26 */
> +	bridge@26 {
> +		compatible =3D "pixelworks,px8618";
> +		reg =3D <0x26>;
> +
> +		clocks =3D <&pmk8350_clkdiv1 1>;
> +		assigned-clocks =3D <&pmk8350_clkdiv1 1>;
> +		assigned-clock-rates =3D <19200000>;

[ ... ]

> @@ -1043,7 +1097,7 @@ panel_in: endpoint {
> =20
>  &mdss_dsi0_out {
>  	data-lanes =3D <0 1 2 3>;
> -	remote-endpoint =3D <&panel_in>;
> +	remote-endpoint =3D <&px8618_bridge_in>;
>  };

[Severity: High]
Does rewiring mdss_dsi0_out to bridge@26 break display bring-up on arm64
defconfig?

bridge@26 depends on pmk8350_clkdiv1 (CONFIG_SPMI_PMIC_CLKDIV), which
has no Kconfig default and remains disabled in defconfig even after
commit "arm64: defconfig: Enable Pixelworks PX8618 DRM bridge".

Without that clock provider, px8618_bridge_probe() defers indefinitely,
so dsi_bind() propagates -EPROBE_DEFER from devm_drm_of_get_bridge() and
the MSM DRM display pipeline (both DSI and DisplayPort) never binds.

This change also breaks DT backwards compatibility on older kernels or
configs lacking CONFIG_DRM_PIXELWORKS_PX8618 or CONFIG_SPMI_PMIC_CLKDIV.
Enabling CONFIG_SPMI_PMIC_CLKDIV in arch/arm64/configs/defconfig would
resolve the defconfig regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com?part=3D7
