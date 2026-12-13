Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9CF606A682
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLrkJ1f1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF3B110E562;
	Sun, 13 Dec 2026 10:23:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66F1D10E57A
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:23:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C7DCB60DEB;
 Sun, 13 Dec 2026 10:23:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32861F01562;
 Sun, 13 Dec 2026 10:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797157404;
 bh=fHgne4mpWhMIAmWwxnDiQNPN0w+7dK1/fV57qvnoTy4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cLrkJ1f18XmzQzQgo6Wij9yzem1CnRNYEhyX7UhJSvYfOCVJ1mNYc8J1CBakPtGNg
 XwHLRixpMYOB+ZkY4I4AfBVePwx2ZZFBjSAXHaMzGvcGPnxmzh3OkPSwD6y42YPtCx
 lnzV6O9GrLFVx37S3Ex6ON/yFcGv/dg5zD3Lxl+vvyeaDRR3laSGTxWIha7e/lujwU
 XE9YCjVpbabuNq6d+iNa/tUmX56Hgsk83hwJLlIMq4zVs/xTuC+8mDHc5XtCTpXYH9
 JTSJlXNy3rY5syuIxkycV/jEZ0Ow3Y2lajKK1At57JrHil0ES6QyqtF5lOstOZ0KZ0
 naDN/z0hmdysw==
Message-ID: <sashiko-outbox-266630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 17/22] arm64: dts: amlogic: t7: add the VPU and HDMI TX
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-18-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-18-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:23:23 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: amlogic: t7: VPU_0 rate 666666667 Hz can reparent
  VPU_0_SEL
- [Medium] arm64: dts: amlogic: t7: HDMITX output assigned-clock-parents
  are no-ops
- [Medium] arm64: dts: amlogic: monolithic vpu_hdmi spans apb4 without
  OF graph ports
- [Low] arm64: dts: amlogic: t7: board pinctrl hardcoded in SoC dtsi
  with HPD bundled
--

commit e8ccdb3e38b2766d2991aa6421e510a4777aaf9c
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: add the VPU and HDMI TX

This commit adds the VPU and HDMI TX display node, HDMI TX PHY, DDC/HPD
pinctrl group, and power and system controller syscon nodes to the Amlogic
T7 device tree.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-t7.dtsi
> index bdc519a49aa22..43c4a2f5ab94e 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi

[ ... ]

> @@ -337,6 +338,17 @@ gpio: bank@4000 {
>  					gpio-ranges =3D <&periphs_pinctrl 0 0 157>;
>  				};
> =20
> +				hdmitx_ddc_pins: hdmitx-ddc {
> +					mux {
> +						groups =3D "hdmitx_sda_w13",
> +							 "hdmitx_sck_w14",
> +							 "hdmitx_hpd_in";
> +						function =3D "hdmitx";
> +						bias-disable;
> +						drive-strength-microamp =3D <4000>;
> +					};
> +				};

[Severity: Low]
Should hdmitx_hpd_in be split into its own pinmux node, and should
pinctrl-0 on vpu_hdmi be moved to the board dts?

In drivers/pinctrl/meson/pinctrl-amlogic-t7.c, hdmitx_groups exposes two
DDC pin pairs (w13/w14 and w2/w3) plus the input-only hdmitx_hpd_in pin,
so bundling them applies 4000 uA output drive strength to HPD (unlike
meson-g12-common.dtsi, which separates hdmitx_ddc_pins and
hdmitx_hpd_pins).  Hardcoding pinctrl-0 =3D <&hdmitx_ddc_pins> in
amlogic-t7.dtsi also forces boards using the w2/w3 DDC pair or GPIO HPD
to override it, unlike the other peripherals in this file.

[ ... ]

> @@ -894,6 +922,119 @@ hevc_tsensor: temperature-sensor@9a000 {
>  				amlogic,secure-monitor =3D <&sm 5>;
>  			};
>  		};
> +
> +		vpu_hdmi: display@ff000000 {
> +			compatible =3D "amlogic,t7-vpu-hdmi";
> +			reg =3D <0x0 0xff000000 0x0 0x40000>,
> +			      <0x0 0xfe300000 0x0 0x100>,
> +			      <0x0 0xfe380000 0x0 0x1000>;
> +			reg-names =3D "vpu", "hdmitx_top", "hdmitx_cor";

[Severity: Medium]
Should the HDMI TX block be a separate child node under apb4 linked to
the VPU via OF graph ports instead of merged into amlogic,t7-vpu-hdmi?

The hdmitx_top (0xfe300000) and hdmitx_cor (0xfe380000) regions fall
inside apb4's 0xfe000000..0xfe480000 window, so placing vpu_hdmi as a
sibling of apb4 reaches into apb4's address space.  T7 also has MIPI
DSI0/1 and eDP0/1 display outputs (see amlogic,t7-pwrc.h), so a
monolithic amlogic,t7-vpu-hdmi node without OF graph ports locks in a
DT ABI that cannot attach other encoders or board-level hdmi-connector
and bridge nodes, unlike meson-g12-common.dtsi.

[ ... ]

> +					  <&clkc_periphs CLKID_HDMITX_PIXEL_SEL>,
> +					  <&clkc_periphs CLKID_HDMITX_FE_SEL>,
> +					  <&clkc_periphs CLKID_HDMITX_PNX_SEL>;

[ ... ]

> +						 <&clkc_periphs CLKID_HDMI_TX>,
> +						 <&clkc_periphs CLKID_HDMI_TX_FE>,
> +						 <&clkc_periphs CLKID_HDMI_TX_PNX>;

[Severity: Medium]
Do these three assigned-clock-parents entries ever program
ENC_HDMI_CLK_CTRL in hardware?

In drivers/clk/meson/t7-peripherals.c (commit "clk: meson: t7: add the
video, VPU and HDMI TX clocks"), T7_HDMITX_OUT() registers each 2-bit
mux with only one parent (num_parents =3D 1).  __clk_init_parent() skips
get_parent() when num_parents =3D=3D 1 and assumes parent 0, so
clk_core_set_parent_nolock() sees core->parent =3D=3D parent and returns 0
without writing ENC_HDMI_CLK_CTRL.

If firmware or reset state leaves those mux bits non-zero, the HDMI TX
clocks stay routed to the wrong encoder while CCF reports them on
encoder 0, breaking HDMI output.

> +			assigned-clock-rates =3D <0>,
> +					       <666666667>,
> +					       <0>,
> +					       <0>,
> +					       <250000000>,

[Severity: Medium]
Can setting CLKID_VPU_0 to 666666667 Hz reparent CLKID_VPU_0_SEL away
from CLKID_FCLK_DIV3 during probe?

In drivers/clk/meson/t7-peripherals.c (commit "clk: meson: t7: add the
video, VPU and HDMI TX clocks"), T7_COMP_SEL() defines t7_vpu_0_sel and
t7_vapb_0_sel without CLK_SET_RATE_NO_REPARENT, while t7_vpu_0 and
t7_vpu_0_div carry CLK_SET_RATE_PARENT.  Because 666666667 Hz exceeds
CLKID_FCLK_DIV3, clk_divider_bestdiv() misses its exact-match path and
clk_mux_determine_rate_flags() scans all 8 parents in t7_vpu_parents
(the same applies to CLKID_VAPB_0 at 250000000 Hz against
CLKID_FCLK_DIV4).

If a dynamic PLL parent such as vid_pll_sel, gp0, hifi, or mpll1
divides closer to the requested rate, CCF reparents CLKID_VPU_0_SEL
onto it, so later HDMI modesets or audio rate changes on that PLL can
alter or stop the VPU clock.  Adding CLK_SET_RATE_NO_REPARENT to the
VPU/VAPB muxes (and using 666666666 Hz like meson-g12-common.dtsi)
would prevent unexpected reparenting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D17
