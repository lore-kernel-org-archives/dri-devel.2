Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED95606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux2c8AKZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCB9310E587;
	Tue, 22 Dec 2026 14:43:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5079610E857
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:43:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F067145366;
 Tue, 22 Dec 2026 14:43:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC0C1F008B4;
 Tue, 22 Dec 2026 14:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797950617;
 bh=KjL++3t6XG1cJn4+nN9aVRFQ/2nLmADIkv6780OKp+s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ux2c8AKZVnKKhqnNp3yz7FiHNE7f166cJRX110ii/R3JZsJ4AM1JyqvE8K5JBf4bp
 1/oSW56lFopEK0xAbeYJM1EIPrVUFMzJk9OkPVPJuu7bNajfwk1WMX++Zza9lKpqix
 vE5rFuleDXWhQapQTL+vb76zVYZWAyDPVV89XOE8SyM+9tOGaYRrrk8bMqWGpI4pir
 fQDNjotm1js5GNKtQoDPgssh/UnR3qrVN4AMBnw/Mb1oh/hcqNV8zaNMe7NVB3IwU6
 UDOohLisTG1pPBve5js1ISHfPnFAgFcqnHXFK/U4myt5d4MdmK/4W2Xg02VkvrP45y
 oQtTg/uQGj09g==
Message-ID: <sashiko-outbox-284479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:43:36 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: fp4: missing input-disable in
  px8618_xin_default
--

commit 0060f9f3258f9f2a987b8f47432c36a7f190ecb7
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge

This commit adds the Pixelworks PX8618 display bridge, its 1.8V fixed
regulator, and the PMK8350 clkdiv clock configuration to the Fairphone 4
device tree, and hooks the bridge up between the DSI host and the panel.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm=
64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> index 601ea23bd0f8a..c62406a1d18f8 100644
> --- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts

[ ... ]

> @@ -1091,6 +1147,25 @@ xo-therm@0 {

[ ... ]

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

In drivers/pinctrl/qcom/pinctrl-spmi-gpio.c, pmic_gpio_populate() initializ=
es
pad->input_enabled from the existing hardware mode at probe time, and
pmic_gpio_config_set() handles output-low without clearing pad->input_enabl=
ed.

If firmware left gpio1 with its input buffer enabled, applying this state
programs PMIC_GPIO_MODE_DIGITAL_INPUT_OUTPUT instead of
PMIC_GPIO_MODE_DIGITAL_OUTPUT, leaving the input buffer active on the 19.2 =
MHz
clock output pin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-px8618-v2-=
0-5b8052d07339@fairphone.com?part=3D6
