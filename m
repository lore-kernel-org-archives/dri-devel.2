Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B13606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzX52wc3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B669210F0BD;
	Sat, 12 Dec 2026 21:01:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4310F10F0BB
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:01:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AB63961413;
 Sat, 12 Dec 2026 21:01:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1315A1F01562;
 Sat, 12 Dec 2026 21:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109273;
 bh=IOdkKiH1MqwDQ0sBpi5l8hkO2ha2UXVFBXrfwCiM0bY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JzX52wc309BBFwQqE5oW3r7RlJWe0EAf2kYwHAhLs4PTv5IM8TJP5O69yKvIiDfRX
 UMFQNfKUbCnAlgY04ikeoxeLp63b4MEu4uRZY6hFaaw9rVRNtDJBJFbM5uu01tlOQe
 U0Uj3uIOKYP78w9mJriq2/d9qxxLNcyU5/mj1mCBYW3ohX3JePaEWjHTOojWxbI4S3
 0AnGb+MnhClwqoVAAShg3O5RCqJOvYFvSHt0i9pZ3LMuKSYN976WEfieHsKi5H2E2S
 jj9CSrDwiR64VczzJo47nNlAT1jRFPswNrY3sFfTzIBOAX7sZvRNB7ZwYIMLImO7cV
 mxqZOVLdYVRdw==
Message-ID: <sashiko-outbox-266013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 15/18] arm64: dts: amlogic: g12: add VPU clocks
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-15-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-15-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:01:12 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: amlogic: g12: read-only vid_pll_div breaks HDMI
  clock setup
--

commit dcc94cd0f881c0c920f698eebe26027e1a363cb1
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

arm64: dts: amlogic: g12: add VPU clocks

This commit adds the VPU video clock properties to the vpu node in
meson-g12-common.dtsi so the meson DRM driver can configure the video clock
tree through the common clock framework on G12A, G12B, and SM1.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm=
64/boot/dts/amlogic/meson-g12-common.dtsi
> index 3135566df8803..872b2a4303615 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> @@ -2172,6 +2172,26 @@ vpu: vpu@ff900000 {
>  			reg =3D <0x0 0xff900000 0x0 0x100000>,
>  			      <0x0 0xff63c000 0x0 0x1000>;
>  			reg-names =3D "vpu", "hhi";
> +			clocks =3D <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK_DIV>,
> +				 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK_DIV2>,
> +				 <&clkc CLKID_VCLK_DIV4>, <&clkc CLKID_VCLK_DIV6>,
> +				 <&clkc CLKID_VCLK_DIV12>, <&clkc CLKID_VCLK2_SEL>,
> +				 <&clkc CLKID_VCLK2_DIV>, <&clkc CLKID_VCLK2_DIV1>,
> +				 <&clkc CLKID_CTS_ENCI_SEL>, <&clkc CLKID_CTS_ENCP_SEL>,
> +				 <&clkc CLKID_CTS_VDAC_SEL>, <&clkc CLKID_HDMI_TX_SEL>,
> +				 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>,
> +				 <&clkc CLKID_CTS_VDAC>, <&clkc CLKID_HDMI_TX>,
> +				 <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>,
> +				 <&clkc CLKID_HDMI_PLL_OD2>, <&clkc CLKID_HDMI_PLL>,
> +				 <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL_SEL>,
> +				 <&clkc CLKID_VID_PLL_DIV>;

[Severity: High]
Does wiring CLKID_VID_PLL_DIV break HDMI modeset on G12A, G12B, and SM1 whi=
le
g12a_vid_pll_div is still read-only?

In drivers/clk/meson/g12a.c, g12a_vid_pll_div still uses
meson_vid_pll_div_ro_ops, omits the preset bitfield, and sets
CLK_SET_RATE_PARENT.  When meson_vid_pll_set() calls clk_set_rate() on
vid_pll_div, clk_calc_new_rates() passes the divided rate to g12a_hdmi_pll.

Since g12a_hdmi_pll now uses writable clk_regmap_divider_ops, that leaves
HHI_VID_PLL_CLK_DIV unprogrammed and silently overwrites the HDMI PLL OD3
divider in HHI_HDMI_PLL_CNTL0 while returning 0.

Updating g12a_vid_pll_div to add the preset bitfield, use
meson_vid_pll_div_ops, and drop CLK_SET_RATE_PARENT (as done for
gxbb_vid_pll_div in commit "clk: meson: gxbb: enable rate setting for
vid_pll_div") would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D15
