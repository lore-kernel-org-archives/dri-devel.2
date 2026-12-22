Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E579F606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6xo3PRu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5782010F0C3;
	Tue, 22 Dec 2026 22:40:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98DB110F0C3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:40:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6295F41A88;
 Tue, 22 Dec 2026 22:40:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E511F000D9;
 Tue, 22 Dec 2026 22:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797979220;
 bh=1Mj9oL9u4YBamK4h/XYGVtcO8ZMY+l4kdwWx2wOxEaY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=U6xo3PRufuteIrGrxT0xFfkeTpHceAqih9eIE42cRQnvszu/b27h/glEJS+GPJxo6
 KnvQFx5wVCFAyBKMZjS1bxcn1wkbxyIvXXHuFwpG2siBudKQ0pY7GS1Y8WwgNreunj
 uXasXHzxU69fSRQPCnC05NJnUgaqMWZ0aAWcbMtOWwoekU/AM/e0feUGT3SBIZaQAZ
 66cmrMT8ST92BCn5ctb9hTC/HcWR3UDikEwExNj/iL7bt3hc3siJPjeTcL27w9gsjA
 EgClxIuRLM7mVXuoPlAh+xnB1t97aMG1bL+pkvJ324gbROj9k5p191d/69WfGvXh2z
 xgouzjcwwBXxg==
Message-ID: <sashiko-outbox-285114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 5/7] arm64: dts: amlogic: g12: add VPU clocks
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261222-aml-drm-to-ccf-v1-5-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
 <20261222-aml-drm-to-ccf-v1-5-da0a6effd5ab@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:40:19 +0000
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
- [High] arm64: dts: amlogic: vpu CLKID_VCLK2_SEL parent conflicts with
  mipi_dsi
--

commit 880fb872c6556ad40497aeede4a31e398bfe9214
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

arm64: dts: amlogic: g12: add VPU clocks

This commit adds the video clocks and default clock parent assignments to
the VPU node in meson-g12-common.dtsi for G12A, G12B and SM1 SoCs.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm=
64/boot/dts/amlogic/meson-g12-common.dtsi
> index 3135566df8803..ad6bb5d9e0522 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> @@ -2172,6 +2172,30 @@ vpu: vpu@ff900000 {
[ ... ]
> +			assigned-clocks =3D <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_SEL>,
> +					  <&clkc CLKID_CTS_VDAC_SEL>;
> +			assigned-clock-parents =3D <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PL=
L>,
> +						 <&clkc CLKID_VCLK2_DIV1>;

[Severity: High]
Does assigning CLKID_VCLK2_SEL to CLKID_VID_PLL here conflict with the
mipi_dsi (dsi@7000) node in the same file, which assigns CLKID_VCLK2_SEL
to CLKID_GP0_PLL?

platform_probe() runs of_clk_set_defaults() on every probe and deferred
probe retry, so whichever of vpu or mipi_dsi probes last overwrites
CLKID_VCLK2_SEL.  On DSI boards like meson-g12b-bananapi-cm4-mnt-reform2.dt=
s,
vpu can defer until after mipi_dsi has probed and enabled px_clk.

Because g12a_vclk2_sel sets CLK_SET_RATE_NO_REPARENT and omits
CLK_SET_PARENT_GATE, vpu probing last reparents the active mux to
CLKID_VID_PLL.  dw_mipi_dsi_phy_init() later calls clk_set_rate() on
px_clk without reparenting it back, breaking MIPI-DSI output.

Conversely, if mipi_dsi probes last, meson_venci_cvbs_clock_config() does
not reparent vclk2_sel back to vid_pll, breaking CVBS clocking.  Should
vclk2_sel be reparented at runtime by the active display pipeline instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml-drm-to=
-ccf-v1-0-da0a6effd5ab@aliel.fr?part=3D5
