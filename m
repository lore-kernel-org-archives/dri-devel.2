Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87F6606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcGY8JO9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E9E610E06C;
	Thu, 31 Dec 2026 08:24:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6236010E091
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:24:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 28BD5601BE;
 Thu, 31 Dec 2026 08:24:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873C41F000DA;
 Thu, 31 Dec 2026 08:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798705462;
 bh=2/k3VwT7MKdEyA/1y5HzAIN5VcfTDHvPI+On6CYZ3w0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jcGY8JO9qgaJxLWirpGlXiCfRtQsNJJ7NmcA6MJMBRu7ee8MNG23X20m61xxr6e6J
 alL+klmxU7poXNpz5rKqhotAEJ35E31LcbIUfgTDOX/W0f4abX5vaSsZKHEi8VmSWv
 KqxTnEKnJoxbH12VVBZKVE06wfRIzo2DdgCJzKTVFVpGiIWPVszI/4RwiyGuNkceU1
 bsoIptFDsPPPxMfHeJHR/+j0w3hWQBF3+uBVFZhSb5MkQarlVl75vtVZuZb/8ZSnLy
 YsC1Wdah5Y5MCAw3wnEUAXmwDcDTInQyaTmk9nYJqpsD3knnI6SV/QC/E0Ho+Qv5bP
 Ck8ZTtwjgu2Ng==
Message-ID: <sashiko-outbox-293718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
 <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 08:24:22 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: fp4: missing input-disable in
  px8618_xin_default
--

commit 55176b5c9a8a0819f2b9b67535c42d6dab23d4bd
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge

This commit adds the 1.8V fixed regulator, enables the PMK8350 clkdiv1
clock, and hooks up the Pixelworks PX8618 display bridge between the DSI
host and the panel on the Fairphone 4.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm=
64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> index 601ea23bd0f8a..c62406a1d18f8 100644
> --- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts

[ ... ]

> @@ -1091,6 +1147,25 @@ xo-therm@0 {
>  	};
>  };
> =20
> +&pmk8350_clkdiv1 {
> +	clocks =3D <&rpmhcc RPMH_CXO_CLK>;
> +	clock-names =3D "xo";
> +
> +	status =3D "okay";
> +};
> +
> +&pmk8350_gpios {
> +	px8618_xin_default: px8618-xin-default-state {
> +		pins =3D "gpio1";
> +		function =3D PMIC_GPIO_FUNC_FUNC1;
> +		power-source =3D <0>;
> +		drive-push-pull;
> +		bias-disable;
> +		output-low;
> +		qcom,drive-strength =3D <PMIC_GPIO_STRENGTH_HIGH>;
> +	};
> +};

[Severity: Low]
Should px8618_xin_default include input-disable?

In drivers/pinctrl/qcom/pinctrl-spmi-gpio.c, pmic_gpio_populate()
initializes pad->input_enabled from the existing hardware state, and
pmic_gpio_config_set() handles output-low without clearing it.

If the bootloader left gpio1 with its input buffer enabled, the pin ends
up in digital input/output mode instead of digital output mode.  That
leaves the input buffer toggling at 19.2 MHz and may draw extra power.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-px8618-v3-=
0-6d62359c07c0@fairphone.com?part=3D6
