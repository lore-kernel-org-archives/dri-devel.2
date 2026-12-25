Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6F6606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 07:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jxv/A1OH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD1A410E4B5;
	Fri, 25 Dec 2026 07:34:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 657B510E4B5
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 07:34:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3193F41FA9;
 Fri, 25 Dec 2026 07:34:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBE9B1F000D9;
 Fri, 25 Dec 2026 07:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798184049;
 bh=CVfSs1WFQNJfnEDOg3gkyRG6wwtaAqG7AIAtl9HdwLc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Jxv/A1OHML59EQO4AQLLwdLKLd3r36IaGxBsMdQAMBNegAIs+9eqfBnIvO9wjp+Vb
 2GV6TT+pAt3cZqkis8x70r3x8DPvZHyYN3RG0cnSTYMtmEipfPx7vA1hIGRfd1X3Fk
 xvqv2977ELHOYLO4c/vOhJ34JBvUzVC+iHuD1xk56ZhwWrckT34Q687dYFSKYGDYNx
 S2PnlN4/JDKbm5CGDfuiT2mUe7dp34n56XkvEvMcaenj95aXy4e8cTdUMeTNo9dSZR
 80Yl7H5/OsCPv63H9ZCrKpzVRXtwZWFyMDyQqbWoXgowYnhCQJs+a0E3eVwvt7W+/V
 bO8QIzk/iE7EQ==
Message-ID: <sashiko-outbox-287997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] ARM: tegra: roth: Add simple-framebuffer node
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-4-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
 <20261225-lg-lh500wx1-panel-v3-4-bba2e4f7432e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 07:34:08 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: tegra114: init_table reparents DISP1 to PLL_P before
  simpledrm probes
- [Medium] ARM: tegra: roth: chosen/framebuffer pd_core blocks
  tegra_pmc_sync_state()
- [Medium] ARM: tegra: roth: backlight shut off during simpledrm early
  boot
--

commit 4ac35ef161611539b5a442e5a4b7971fe059b03e
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

ARM: tegra: roth: Add simple-framebuffer node

This commit adds a simple-framebuffer node under /chosen and a matching
no-map reserved-memory region for the bootloader-initialized 720x1280
display on NVIDIA SHIELD (tegra114-roth).

> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index dcae5bc66911c..e936a2782dfa6 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -14,6 +14,23 @@ chosen {
>  		/* SHIELD's bootloader will place initrd at this address */
>  		linux,initrd-start =3D <0x82000000>;
>  		linux,initrd-end =3D <0x82800000>;
> +
> +		framebuffer {
> +			compatible =3D "simple-framebuffer";
> +			memory-region =3D <&framebuffer_reserved>;
> +			width =3D <720>;
> +			height =3D <1280>;
> +			stride =3D <(720 * 4)>;
> +			format =3D "a8r8g8b8";
> +			clocks =3D <&tegra_car TEGRA114_CLK_DISP1>,
> +				 <&tegra_car TEGRA114_CLK_DSIA>,
> +				 <&tegra_car TEGRA114_CLK_DSIALP>,
> +				 <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;

[Severity: High]
Does clk-tegra114.c reparent TEGRA114_CLK_DISP1 away from PLL_D_OUT0 before
simpledrm even probes?

drivers/clk/tegra/clk-tegra114.c still lists TEGRA114_CLK_DISP1 (reparented
to TEGRA114_CLK_PLL_P) and TEGRA114_CLK_DSIALP in init_table:

drivers/clk/tegra/clk-tegra114.c:init_table {
	{ TEGRA114_CLK_DISP1, TEGRA114_CLK_PLL_P, 0, 0 },
	{ TEGRA114_CLK_DISP2, TEGRA114_CLK_PLL_P, 0, 0 },
	...
	{ TEGRA114_CLK_DSIALP, TEGRA114_CLK_PLL_P, 68000000, 0 },
}

tegra_clocks_apply_init_table() runs at arch_initcall and switches disp1
immediately to the 408 MHz PLL_P during active scanout, desynchronizing the
DC0 pixel clock from the DSI bit clock and breaking simpledrm output until
tegra-drm takes over.

Tegra20/30 dropped these entries in cb98598e68aa ("clk: tegra20/30: Don't
pre-initialize displays parent clock"); should Tegra114 do the same before
enabling simple-framebuffer?

[Severity: Medium]
Will the LCD backlight stay on while simpledrm is active?

Under tegra_defconfig, tegra_pwm_ops lacks .get_state and tegra_pwm_probe()
runtime-suspends its clock.  pwm_backlight_probe() then sees pwm_is_enabled=
()
as false and pwm_backlight_initial_power_state() drives TEGRA_GPIO(H, 2) lo=
w,
leaving the panel dark until tegra-drm and the panel driver take over.

If CONFIG_PWM_TEGRA is disabled or modular, omitting TEGRA114_CLK_PWM from
clocks also lets clk_disable_unused() gate the PWM clock during simpledrm.

> +			power-domains =3D <&pd_core>;

[Severity: Medium]
Can this power-domains property block tegra_pmc_sync_state() when neither
CONFIG_DRM_SIMPLEDRM nor CONFIG_FB_SIMPLE is enabled?

of_platform_default_populate_init() creates the chosen/framebuffer platform
device unconditionally, and fw_devlink adds a managed consumer link from
pmc@7000e400 via pd_core.  Under tegra_defconfig neither simple-framebuffer
driver is enabled, so that link never reaches DL_STATE_ACTIVE.

With strict sync_state enabled by default, __device_links_queue_sync_state()
then never invokes tegra_pmc_sync_state(), leaving PMC powergates unsynced
and preventing dev_pm_opp_sync_regulators() from releasing boot-time voltage
floor constraints on vdd_core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-lg-lh500wx=
1-panel-v3-0-bba2e4f7432e@gmail.com?part=3D4
