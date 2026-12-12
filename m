Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A7E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+q5rdd2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6D7810F0B6;
	Sat, 12 Dec 2026 20:58:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3139D10F0B8
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:58:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5AFAB60CD6;
 Sat, 12 Dec 2026 20:58:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B799A1F00936;
 Sat, 12 Dec 2026 20:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109100;
 bh=2vgWrKTs6cNbubggYamhmUhPYEpknm+AHKiNZDOR9vY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=U+q5rdd2wOfnLT+BiZ6C6Lh+VI45gQcsXCS0cva8aDY0PZ1kKXADGtz2gQLFq3P7w
 brzTUaxUs2/DEuzTC9bkEeSGj0e5yIc4I5DcVc6fzsAHacYqkDRnghkxYehHCpil6s
 dcM1bBD+Gzbr7mbVm4SEzLOze7GD6NN8zkS+mQmSVjGJ1M/Ug5+/5r0iFVLk6VfkoV
 iWZ/PlcmxcazihwG1wWK1uUu6KWB5ctUnjF1MsG3Kv+tSxjAZ/ATsrSiGrOAfiCNIG
 wtPF0YWouVDAV0a/6hh8bwLvGf0k97NKrcCj7CD/lwpboRpM0U017DXpV9WOYXIwNo
 66rQNz6D7Be1Q==
Message-ID: <sashiko-outbox-266007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 04/18] clk: meson: gxbb: enable rate setting
 for HDMI PLL
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-4-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-4-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:58:19 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clk: meson: gxbb: incomplete HDMI PLL init and read-only prediv
  break lock
- [Medium] clk: meson: gxbb: missing NOINIT_ENABLED resets active HDMI
  PLL on probe
- [Low] clk: meson: pll: meson_clk_pll_recalc_rate() ignores frac_mode
  enable bit
--

commit 52abb62c298dc20570b9eadfbf1666470cc7d16e
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: gxbb: enable rate setting for HDMI PLL

This commit switches the GXBB HDMI PLL DCO and its output dividers from
read-only to writable clock ops, adding a multiplier range, init_regs
sequence, and frac_mode parameter to gxbb_hdmi_pll_dco.

> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 69ba06c367f24..e33d355056920 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -233,6 +233,18 @@ static struct clk_regmap gxbb_hdmi_prediv =3D {
>  	},
>  };
> =20
> +static const struct pll_mult_range gxbb_hdmi_pll_mult_range =3D {
> +	.min =3D 53,
> +	.max =3D 123,
> +};
> +
> +static const struct reg_sequence gxbb_hdmi_pll_init_regs[] =3D {
> +	{ .reg =3D HHI_HDMI_PLL_CNTL3, .def =3D 0x0d5c5091 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL4, .def =3D 0x801da72c },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL5, .def =3D 0x71486980 },
> +	{ .reg =3D HHI_HDMI_PLL_CNTL6, .def =3D 0x00000e55 },
> +};

[Severity: High]
Will gxbb_hdmi_pll_dco lock on a cold boot when firmware has not already
programmed the HDMI PLL?

gxbb_hdmi_pll_init_regs only writes HHI_HDMI_PLL_CNTL3..6.  By contrast,
meson_hdmi_pll_set_params() in drivers/gpu/drm/meson/meson_vclk.c also sets
bit 27 (0x08000000), clears bit 29, writes N =3D 1 in HHI_HDMI_PLL_CNTL[13:=
9],
and clears stale bits in HHI_HDMI_PLL_CNTL2.

gxbb_hdmi_prediv also remains read-only with CLK_DIVIDER_ALLOW_ZERO while
gxbb_hdmi_pll_dco omits CLK_SET_RATE_PARENT, so N =3D 1 is never written wh=
en
HHI_HDMI_PLL_CNTL starts at 0.  Once display drivers configure the PLL via
CCF, meson_clk_pll_enable() can fail with -EIO or lock to the wrong rate.

[ ... ]

> @@ -250,6 +262,11 @@ static struct clk_regmap gxbb_hdmi_pll_dco =3D {
>  			.shift   =3D 0,
>  			.width   =3D 12,
>  		},
> +		.frac_mode =3D {
> +			.reg_off =3D HHI_HDMI_PLL_CNTL2,
> +			.shift   =3D 14,
> +			.width   =3D 1,
> +		},

[Severity: Low]
Does meson_clk_pll_recalc_rate() account for frac_mode when calculating the
rate?

In drivers/clk/meson/clk-pll.c, meson_clk_pll_recalc_rate() reads pll->frac
unconditionally whenever MESON_PARM_APPLICABLE(&pll->frac) is true.  If
HHI_HDMI_PLL_CNTL2 bit 14 is 0 (integer mode) while bits 11:0 still hold
non-zero residual bits from boot, the reported rate will be wrong.

[ ... ]

> @@ -260,10 +277,14 @@ static struct clk_regmap gxbb_hdmi_pll_dco =3D {
>  			.shift   =3D 28,
>  			.width   =3D 1,
>  		},
> +		.range =3D &gxbb_hdmi_pll_mult_range,
> +		.init_regs =3D gxbb_hdmi_pll_init_regs,
> +		.init_count =3D ARRAY_SIZE(gxbb_hdmi_pll_init_regs),
> +		.flags =3D CLK_MESON_PLL_ROUND_CLOSEST,
>  	},
>  	.hw.init =3D &(struct clk_init_data){
>  		.name =3D "hdmi_pll_dco",
> -		.ops =3D &meson_clk_pll_ro_ops,
> +		.ops =3D &meson_clk_pll_ops,
>  		.parent_hws =3D (const struct clk_hw *[]) {
>  			&gxbb_hdmi_prediv.hw
>  		},
> @@ -272,7 +293,7 @@ static struct clk_regmap gxbb_hdmi_pll_dco =3D {
>  		 * Display directly handle hdmi pll registers ATM, we need
>  		 * NOCACHE to keep our view of the clock as accurate as possible
>  		 */
> -		.flags =3D CLK_GET_RATE_NOCACHE,
> +		.flags =3D CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
>  	},
>  };

[Severity: Medium]
Should gxbb_hdmi_pll_dco also set CLK_MESON_PLL_NOINIT_ENABLED in pll->flag=
s?

With meson_clk_pll_ops and init_regs populated, meson_clk_pll_init() resets
the PLL and rewrites HHI_HDMI_PLL_CNTL3..6 during clock controller probe
unless CLK_MESON_PLL_NOINIT_ENABLED is set.  Even with CLK_IGNORE_UNUSED,
that will glitch or break a bootloader-enabled HDMI display at boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D4
