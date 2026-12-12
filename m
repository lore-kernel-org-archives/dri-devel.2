Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF76E606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqGqxeAI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2460A10F0B9;
	Sat, 12 Dec 2026 20:59:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60AB710F0BA
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:59:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D961260CD6;
 Sat, 12 Dec 2026 20:59:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F84D1F00936;
 Sat, 12 Dec 2026 20:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109142;
 bh=jsv+uAiH1zzAATv1lM7TYppnFT8gokt7nUkK06NrruU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KqGqxeAIlfofi5nKhGGxLzYx6RJsZcnYzLZl9ayw97UGvUPefQzHPa21mmpTMteuO
 EqySZt1wsvimqX/otGIWT7+F29DH/8VZ8+TlyM/y2L1c0IdbhGT0BwCZwAKx25756O
 cUl537qncDhoogDNPMdyg/CZdQkAGJm70SVBYRndQPR9j8unMoBNy9MuHU9yLU10kL
 IG+yG3d5g4Sqwb52OPVD1HEHCW3EqzxqiSbRI0sSkkcoXLK85ubOhKAGwGQc4N3VtX
 s2uQsymAm3JRiiC/OUE5aedxrxce3qMWMPIUQZhdfXADh49484tduZ/vRsME+0Szna
 ov1NIbTB7gqXg==
Message-ID: <sashiko-outbox-266009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 10/18] clk: meson: g12a: enable rate setting
 for HDMI PLL
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-10-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-10-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:59:01 +0000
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
- [High] clk: meson: g12a: missing CLK_MESON_PLL_NOINIT_ENABLED resets
  active HDMI PLL
- [High] clk: meson: g12a: HHI_HDMI_PLL_CNTL0 prediv and control bits
  unprogrammed
- [Medium] clk: meson: g12a: single-bit lock check and no reset retry
  for HDMI PLL
- [Low] clk: meson: g12a: HHI_HDMI_PLL_CNTL1 omitted from
  g12a_hdmi_pll_init_regs
--

commit 9da941853b96141582d64098a3a5f556f480f4c7
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: g12a: enable rate setting for HDMI PLL

This commit switches the G12A HDMI PLL DCO and its three output dividers
from read-only to read-write clock ops, adding a multiplier range, an
initialization register sequence, and a prepare_lock() callback.

> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index 667ae27dcadc6..969b6e9d10031 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
> @@ -851,6 +851,40 @@ static struct clk_regmap g12a_hdmi_prediv =3D {

[ ... ]

> +static const struct reg_sequence g12a_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL2, .def =3D 0x00000000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x0a691c00 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x33771290 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x39270000 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x50540000 },
> +};

[Severity: Low]
Should g12a_hdmi_pll_init_regs also zero HHI_HDMI_PLL_CNTL1?

g12a_hdmi_pll_dco's .frac field only updates bits [16:0] via
meson_parm_write(), so non-zero bits left in [31:17] by reset or the
bootloader are never cleared.  Other G12A PLL init tables (like
g12a_gp0_pll_init_regs) and meson_hdmi_pll_set_params() clear it.

[ ... ]

> @@ -878,10 +912,15 @@ static struct clk_regmap g12a_hdmi_pll_dco =3D {
>  			.shift   =3D 29,
>  			.width   =3D 1,
>  		},
> +		.range =3D &g12a_hdmi_pll_mult_range,
> +		.init_regs =3D g12a_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(g12a_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST,
> +		.prepare_lock =3D g12a_hdmi_pll_prepare_lock,
>  	},

[Severity: High]
Will omitting CLK_MESON_PLL_NOINIT_ENABLED from g12a_hdmi_pll_dco reset
an active bootloader-configured HDMI PLL during probe?

With meson_clk_pll_ops, __clk_core_init() calls meson_clk_pll_init() at
registration time.  Without CLK_MESON_PLL_NOINIT_ENABLED, it asserts PLL
reset and overwrites HHI_HDMI_PLL_CNTL2..CNTL6 with the m < 0xf7 defaults
even when the PLL is already enabled, glitching or blanking the display.

On a bootloader mode with m >=3D 0xf7 (such as 5.94 GHz), this breaks PLL
locking while leaving m and frac intact, so a later clk_set_rate() for
the same rate returns early in clk_core_set_rate_nolock() without calling
g12a_hdmi_pll_prepare_lock(), and meson_clk_pll_enable() fails with -EIO.

Setting CLK_MESON_PLL_NOINIT_ENABLED (as s7_hdmi_pll_vco does in
drivers/clk/meson/s7-pll.c) avoids reinitializing an enabled PLL.

>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,

[Severity: Medium]
Can meson_clk_pll_ops reliably lock g12a_hdmi_pll_dco with only bit 30
checked and no reset retry?

g12a_hdmi_pll_dco defines .l as bit 30 only, whereas G12A HDMI PLL lock
detection in meson_hdmi_pll_set_params() requires both bits 31 and 30
(HDMI_PLL_LOCK_G12A =3D 3 << 30).  Because meson_clk_pll_wait_lock() tests
only for non-zero, it can report lock before bit 31 asserts.

In addition, meson_clk_pll_enable() pulses reset only once and returns
-EIO if lock is not acquired, whereas meson_hdmi_pll_set_params() retries
the reset pulse because G12A HDMI PLL hardware can fail to lock on a
single pulse, which can leave HDMI or CVBS output unclocked on modeset.

>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&g12a_hdmi_prediv.hw
>  		},
> @@ -890,7 +929,7 @@ static struct clk_regmap g12a_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: High]
Does leaving g12a_hdmi_prediv read-only and omitting CLK_SET_RATE_PARENT
on g12a_hdmi_pll_dco leave HHI_HDMI_PLL_CNTL0 unprogrammed on cold boot?

On a cold boot where the bootloader did not initialize HDMI,
HHI_HDMI_PLL_CNTL0[14:10] is 0.  Because g12a_hdmi_prediv still uses
clk_regmap_divider_ro_ops with CLK_DIVIDER_ALLOW_ZERO and the DCO lacks
CLK_SET_RATE_PARENT, CCF reports 24 MHz without ever writing N =3D 1.

If firmware left N > 1, CCF also cannot reprogram it back to 1,
invalidating the [106, 247] multiplier range.  The other writable G12A
PLLs (such as g12a_sys_prediv) use clk_regmap_divider_ops,
g12a_pll_prediv_div_table, CLK_DIVIDER_INVALID_ZERO, and CLK_SET_RATE_PAREN=
T.

Neither g12a_hdmi_pll_init_regs nor g12a_hdmi_pll_prepare_lock() sets
HHI_HDMI_PLL_CNTL0[27:24] (0x0b000000 in meson_hdmi_pll_set_params()),
leaving those control bits uninitialized once meson_vclk.c stops writing
HHI_HDMI_PLL_CNTL directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D10
