Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB71606A327
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 12:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztje1W3L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E95010E518;
	Sun, 29 Nov 2026 12:48:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0993A10E518
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 12:48:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AF31C41141;
 Sun, 29 Nov 2026 12:48:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2398A1F00898;
 Sun, 29 Nov 2026 12:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795956489;
 bh=wIPcpmEXzhk/6m18sM4IovqviFX8EkAzGxiMEgR1G/M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ztje1W3Lffz9rMbMEEN5ZXB3Ycvb/YWU/S3pOEMgedeE3rTnH3ECgwsGXjD5N25al
 buHgO5sYwILtcXSPoZCSt/Uz2vOBpO3386XSbrXx6hNk8HjhrHH5bOFJMKXoOSDh4Z
 kKxIiamnS6ieHYHDgUsMhd/dbT3imUwMtx8/gU41G9idMtKy4moO9/FEVwxb1rJwcj
 T50Kafsmb8qDmp6FG7B3+RdO42KxGdTAWTaaiOdyDjR1bhxmtDfZXlVryTK9IiiADK
 Md6xZRThGMJmrAJ2I0nUTnsyHR3Rp4BuKqxxp36lDITurWWxQGP5jzzyAKV8eXKEfX
 Qa7ORWRmkiDGw==
Message-ID: <sashiko-outbox-239604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:48:08 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] riscv: dts: spacemit: k3: syscon_apmu clock-names mismatch with
  ccu-k3.c
--

commit ae676ef5f4ab9bc45c70f9e62a3c06fdadbd5d6b
Author: Cody Kang <codykang@vsit.ai>

riscv: dts: spacemit: k3: add display nodes

This commit adds k3-display.dtsi defining the two Saturn DPU nodes, the
two DP/eDP controller nodes with their PHY children, and an override on
syscon_apmu to supply the PHY PLL pixel clocks.

> diff --git a/arch/riscv/boot/dts/spacemit/k3-display.dtsi b/arch/riscv/bo=
ot/dts/spacemit/k3-display.dtsi
> new file mode 100644
> index 0000000000000..c870b0372d381
> --- /dev/null
> +++ b/arch/riscv/boot/dts/spacemit/k3-display.dtsi

[ ... ]

> +/*
> + * Feed the PHY PLL pixel clocks back in as the APMU mux parents. This l=
ives
> + * here, not in k3.dtsi: the PHYs only exist where this file is included.
> + */
> +&syscon_apmu {
> +	clocks =3D <&osc_32k>, <&vctcxo_1m>, <&vctcxo_3m>, <&vctcxo_24m>,
> +		 <&edp0_phy>, <&dp1_phy>;
> +	clock-names =3D "osc", "vctcxo_1m", "vctcxo_3m", "vctcxo_24m",
> +		      "edp0_pll_pxclk", "edp1_pll_pxclk";
> +};

[Severity: High]
Do the clock-names "edp0_pll_pxclk" and "edp1_pll_pxclk" match what the K3
APMU clock driver looks up for the eDP pixel clock mux parents?

In drivers/clk/spacemit/ccu-k3.c, both edp0_pclk_parents and
edp1_pclk_parents specify CCU_PARENT_NAME(external_clk), which sets
.fw_name =3D "external_clk":

drivers/clk/spacemit/ccu-k3.c {
    ...
static const struct clk_parent_data edp0_pclk_parents[] =3D {
	CCU_PARENT_HW(lcd_pxclk),
	CCU_PARENT_NAME(external_clk),
};
CCU_MUX_GATE_DEFINE(edp0_pxclk, edp0_pclk_parents, APMU_LCD_EDP_CTRL, 2, 1,=
 BIT(1), 0);

static const struct clk_parent_data edp1_pclk_parents[] =3D {
	CCU_PARENT_HW(dsi4ln2_lcd_pxclk),
	CCU_PARENT_NAME(external_clk),
};
    ...
}

Because syscon_apmu does not have a clock named "external_clk", the clock
core cannot resolve the PHY PLL parent for edp0_pxclk or edp1_pxclk, and
spacemit_dp_probe() -> clk_set_parent(dp->pxclk, dp->pll_clk) will fail
with -EINVAL when edp0 or dp1 is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-k3-display=
-v4-0-ce6cf7988202@gmail.com?part=3D13
