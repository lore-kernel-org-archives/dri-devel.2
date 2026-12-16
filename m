Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91A8606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0YcaLWP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5536E10E43B;
	Wed, 16 Dec 2026 10:55:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E0FB10E43B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:55:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4F01162342;
 Wed, 16 Dec 2026 10:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3461F00936;
 Wed, 16 Dec 2026 10:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797418537;
 bh=stTEpDvi82sOscOf/HEt42WTbPFNLax3ZzydfGIOIpM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F0YcaLWPoTmx8O1Ru7ByWhI3I+RlCRTBcoFCgBlbTGXSWXzssXo9MzWghBbLhmR0J
 ML1DQWjBpW592T/bekEfva9C6Ee7BlMv7AYYt/YzTPvt3f7Uyk7fbY7Y3bsQkaw/cd
 7jtw3arsRQjghwF8FgfD+CuKi9Y7kVl77BjQyaszni8Bia5FgbFkWdxYzLQjKdOa1E
 v7DMYr83mRLnB0nnrqCO8VgutVj3HnAxhQV1RikZJQEqci3yWVykDMJRsmnLCjBUeM
 4jDg0cGjOrPoPcIRDirRij6sg9PDmCWyUgXdCcA/pCKQ+GfISTxi+LIwyUYedMVZjM
 wUc+vCCZcXSqg==
Message-ID: <sashiko-outbox-272809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
To: "Maksym Holovach" <nergzd@nergzd723.xyz>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:55:36 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: kaanapali: mdss_dsi1_phy uses 38.4 MHz ref
  clock
- [Low] arm64: dts: qcom: kaanapali: mdss_dsi1 uses deprecated phy-names
--

commit c1e057216af62b29ac47f6e55183b33a0f8ea100
Author: Maksym Holovach <nergzd@nergzd723.xyz>

arm64: dts: qcom: kaanapali: Add the second DSI controller and PHY

This commit adds the mdss_dsi1 controller and mdss_dsi1_phy nodes to
kaanapali.dtsi, links INTF2 of the DPU to mdss_dsi1, and wires the PHY's
byte and pixel clocks into dispcc.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index cf17ccd20d3a1..4de925ee43550 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi

[ ... ]

> @@ -4363,6 +4364,91 @@ mdss_dsi0_phy: phy@9ac1000 {
> =20
>  				status =3D "disabled";
>  			};
> +
> +			mdss_dsi1: dsi@9ac3000 {

[ ... ]

> +				phys =3D <&mdss_dsi1_phy>;
> +				phy-names =3D "dsi";

[Severity: Low]
Should phy-names be dropped from mdss_dsi1?
Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
marks phy-names as deprecated, and dsi_get_phy() parses phys by index 0
without reading phy-names.

[ ... ]

> +			mdss_dsi1_phy: phy@9ac4000 {
> +				compatible =3D "qcom,kaanapali-dsi-phy-3nm";
> +				reg =3D <0x0 0x09ac4000 0x0 0x1cc>,
> +				      <0x0 0x09ac4200 0x0 0x280>,
> +				      <0x0 0x09ac4500 0x0 0x400>;
> +				reg-names =3D "dsi_phy",
> +					    "dsi_phy_lane",
> +					    "dsi_pll";
> +
> +				clocks =3D <&dispcc DISP_CC_MDSS_AHB_CLK>,
> +					 <&rpmhcc RPMH_CXO_CLK>;
> +				clock-names =3D "iface",
> +					      "ref";

[Severity: Medium]
Should the ref clock of mdss_dsi1_phy be <&bi_tcxo_div2> instead of
<&rpmhcc RPMH_CXO_CLK>?

On Kaanapali, xo_board is 76.8 MHz and kaanapali_rpmh_clocks maps
RPMH_CXO_CLK to clk_rpmh_bi_tcxo_div2 (38.4 MHz).  bi_tcxo_div2 divides
that by 2 to provide the 19.2 MHz SoC CXO clock.

pll_7nm_register() parents dsi1vco_clk to ref while the 3nm PHY expects
19.2 MHz, exposing twice the rate to the clock framework and misprogramming
the PLL if the driver uses parent_rate.  See f4d7c5875a21 ("arm64: dts:
qcom: sm8750: Fix DSI1 phy reference clock rate").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-iceland-up=
stream-v1-0-2476ee171ea2@nergzd723.xyz?part=3D5
