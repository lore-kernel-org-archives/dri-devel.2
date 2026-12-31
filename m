Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A02606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb2Wrhmb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3CC610F25D;
	Thu, 31 Dec 2026 07:00:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3EAE10E238
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 07:00:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DF6BF60DAB;
 Thu, 31 Dec 2026 07:00:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550361F000DA;
 Thu, 31 Dec 2026 07:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798700400;
 bh=pbnI1MJ/NweYoOB7K4I/z/kAfJ2RFfEu67urxt1INmY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Sb2Wrhmbr4I2QapnXXddSyrYtbEgMUhNMhTtIZ8zX1D/E8yIu3lwIkIVfRP6DG0qq
 xW+jIjHtpJdvXyzU3e0Ffyvt41V60GEsSWcyY7ly9BSUDUkqktpg84TmuLE+yEZ6jM
 XvPZ7XNGo1f5NVDKW47Urae2SdiT6IO6h7JcIkCYcPWr+ZlSH0hYJGxDOd6pC5dKco
 XORVLfkcICAQV5PG006C39HH4OVbqDyTidzK0IW0msXwxzXIgVk8wzDnFzDLyb/cmJ
 W6hFkU38ItG/W5Rb2NoYIKAleC+ZfeWMQoByXss2gCqjAoqiH39hujCrKLluvTmfWf
 VaJZfrt7zYnjw==
Message-ID: <sashiko-outbox-293654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: add Radxa DragonStation 6
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-b4-ps786-dts-v2-4-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
 <20261231-b4-ps786-dts-v2-4-c78590cc480e@radxa.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 06:59:59 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: unreferenced fixed regulators vdd12 and
  vcc_12v
- [Low] arm64: dts: qcom: pcie3b_default perst-n-pins uses
  bias-pull-down
--

commit 12bbde8c0dfb482c456fbae46c80b8fb3d25ed9f
Author: Songjun Li <lisongjun@radxa.com>

arm64: dts: qcom: add Radxa DragonStation 6

This commit adds the devicetree for the Radxa DragonStation 6 board based on
the sc8280xp rCore-Q8280 module, and adds its DTB targets to the qcom
Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts =
b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
> new file mode 100644
> index 0000000000000..494886c721624
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
> @@ -0,0 +1,1502 @@

[ ... ]

> +	vcc_12v: regulator-vcc-12v {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vcc_12v";
> +		regulator-min-microvolt =3D <12000000>;
> +		regulator-max-microvolt =3D <12000000>;
> +		regulator-always-on;
> +		vin-supply =3D <&dc_in_19v>;
> +	};

[ ... ]

> +	/* Enabled whenever its input is, the enable GPIO is not fitted */
> +	vdd12: regulator-vdd12 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vdd12";
> +		regulator-min-microvolt =3D <1200000>;
> +		regulator-max-microvolt =3D <1200000>;
> +		vin-supply =3D <&vcc_5v_s>;
> +	};

[Severity: Low]
Are vcc_12v and vdd12 supposed to have consumers in the devicetree?

Neither regulator is referenced anywhere in the board or module DTS, so both
register unused regulator devices, and vdd12 has no GPIO, always-on, or
boot-on constraint that would enable it.  If they are not wired to any DT
consumer, they can be dropped.

[ ... ]

> +	pcie3b_default: pcie3b-default-state {
> +		clkreq-n-pins {
> +			pins =3D "gpio152";
> +			function =3D "pcie3b_clkreq";
> +			drive-strength =3D <2>;
> +			bias-pull-up;
> +		};
> +
> +		perst-n-pins {
> +			pins =3D "gpio153";
> +			function =3D "gpio";
> +			drive-strength =3D <2>;
> +			bias-pull-down;
> +		};

[Severity: Low]
Should perst-n-pins in pcie3b_default use bias-disable instead of
bias-pull-down?

pcie3b_port0 uses gpio153 as an active-low reset-gpios output, so PERST# is
driven high during normal operation and the internal pull-down fights the
output driver, causing static leakage current.  All the other PCIe ports on
this board (pcie2a, pcie2b, pcie3a, and pcie4) use bias-disable for their
perst-n-pins.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ps786-d=
ts-v2-0-c78590cc480e@radxa.com?part=3D4
