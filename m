Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1A4606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM6qcEK7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2021E1138E8;
	Fri, 18 Dec 2026 17:01:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D51561138E8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:01:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0FF656062C;
 Fri, 18 Dec 2026 17:01:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3551F000DB;
 Fri, 18 Dec 2026 17:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797613297;
 bh=Cz2uBXc4oyTNeIs54QXgbXg7hC0OqQvsj2gwlNK7Wws=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TM6qcEK76/GhPUqknYqEL1rEXjLZYVADUIkNYSe5zCDtqAUxRkyZzYVdS/+4T4+Gp
 Xhg8TJ8icJEe9u73PUD6ldT0SKrtT/jR7kjRJeMDBQxuz78UdHJA0X6NvSAlCEiekG
 nyijkZcILDK3+tWU0AWgQpQI8lYyCmiK7u/s4uHaF/MlIYLAsuh3U1nmRML6pSt07R
 gTIFtTXaffIp1uopoT2HX0SbvqVfLugtDUGzuR4mYyj6gIXUyPju5oh1SU6xgidB9t
 P2Toiiu7XVB456i3hEQaOYpP52A1WypKS2wW50yVq7+BeLwfBVJxwIugAQHomq/DAl
 8eBFnFlpbcwlg==
Message-ID: <sashiko-outbox-278244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:01:37 +0000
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
- [Low] arm64: dts: qcom: pmk8350_clkdiv1 sets clock-names without
  clocks
--

commit 00138ecc6eeee65c3aba94111c0cfe2172fcc86c
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: pmk8350: Add clkdiv node

This commit adds the pmk8350_clkdiv1 clock-controller node for the
DIV_CLK1 block in pmk8350.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/=
qcom/pmk8350.dtsi
> index 565752af22041..b846af3f5ec35 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status =3D "disabled";
>  		};
> =20
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible =3D "qcom,spmi-clkdiv";
> +			reg =3D <0x5e00>;
> +			#clock-cells =3D <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names =3D "xo";
> +			qcom,num-clkdivs =3D <1>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Will setting clock-names without clocks trigger dtbs_check warnings on
boards that do not override pmk8350_clkdiv1?

Per Documentation/devicetree/bindings/resource-names.txt, -names
properties must be paired with their resource property, and the core
clock schema enforces clocks as a dependency of clock-names.  Most boards
including pmk8350.dtsi leave pmk8350_clkdiv1 disabled without adding a
clocks property.

Moving clock-names =3D "xo" to the board devicetree overrides alongside
clocks would avoid leaving an orphaned clock-names property on those
boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com?part=3D2
