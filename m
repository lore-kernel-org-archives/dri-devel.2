Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC374606A682
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/9rpae3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F56710E100;
	Sun, 13 Dec 2026 10:21:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B00810E100
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:21:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AEDCE605E3;
 Sun, 13 Dec 2026 10:21:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0521F00936;
 Sun, 13 Dec 2026 10:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797157311;
 bh=txK2htXotrS2VgfRUI/R3ozO3AqfuH41vy+6oIRxLho=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Y/9rpae3xGRWUulqvHSrsh2qG3VKjd9oU2gAwOPkhzWnoufNFEVYPEeRn4ugOfkdG
 gvst3i6AXZbRbic3UtThqJWDFvc4UyRd2b09wEMJ8XgU+vzdMCbM3bxnjlo5KPQi9t
 oLYCh4atOIcbCwPCyuF4kvDZY5HBDecLCRBnGjys218XY9l+VG1CynebuKbA1gnuRL
 QJN+MpKuz+6K3c6dVAoGaX6AY9P3Qcg5yHFrqL7b2W7+z2CM6KfALkomKDTyBtrwQU
 c3Gzsth6fulDsfu+p2FZ+Myzyz7o9ggGPhga+4X+huYgsLOL3mvhW+i9B/jN03XZ+X
 W8oUb20KYdGJQ==
Message-ID: <sashiko-outbox-266627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 12/22] clk: meson: t7: add the video, VPU and HDMI
 TX clocks
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-13-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-13-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:21:50 +0000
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
- [High] clk: meson: t7: t7_vclk_div and t7_vclk omit VCLK enable and
  reset bits
- [Medium] clk: meson: t7: HDMI_VID_PLL_CLK_DIV 0x204 exceeds 0x1c8 DT
  regmap window
- [Medium] clk: meson: t7: single-parent T7_HDMITX_OUT muxes never read
  or write HW
--

commit b23252f6f6476263fd73fdb23ad5392f0f94af67
Author: Lucas Tanure <tanure@linux.com>

clk: meson: t7: add the video, VPU and HDMI TX clocks

This commit adds the video clock tree, VPU, VAPB, and HDMI transmitter cloc=
ks
to the Amlogic T7 peripherals clock controller driver, and selects
COMMON_CLK_MESON_VID_PLL_DIV in Kconfig.

> diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-pe=
ripherals.c
> index 2f429ea86796d..b219e2a026d00 100644
> --- a/drivers/clk/meson/t7-peripherals.c
> +++ b/drivers/clk/meson/t7-peripherals.c

[ ... ]

> @@ -46,6 +58,7 @@
>  #define PWM_CLK_AO_GH_CTRL	0x1ac
>  #define SPICC_CLK_CTRL1		0x1c0
>  #define SPICC_CLK_CTRL2		0x1c4
> +#define HDMI_VID_PLL_CLK_DIV	0x204

[Severity: Medium]
Does accessing HDMI_VID_PLL_CLK_DIV at 0x204 exceed the 0x1c8 MMIO window
in existing DTBs?

meson_clkc_mmio_probe() sets regmap_cfg.max_register to resource_size(res)
minus reg_stride, which is 0x1c4 for the 0x1c8 reg size in amlogic-t7.dtsi.
All regmap reads and writes to 0x204 then fail with -EIO.

During registration, meson_vid_pll_div_recalc_rate() -> meson_parm_read()
ignores -EIO and reads an uninitialized stack variable, while
clk_regmap_mux_get_parent() truncates -EIO to u8 and orphans
t7_hdmi_vid_pll_sel and t7_vid_pll_sel.

Later commit "arm64: dts: amlogic: t7: describe the video clocks of the
peripheral clock controller" widens amlogic-t7.dtsi to 0x208, but bisection
and existing 0x1c8 DTBs remain broken.  Skipping registration of clocks
beyond resource_size(res) would preserve backwards compatibility.

[ ... ]

> +static struct clk_regmap t7_vclk_div =3D {
> +	.data =3D &(struct clk_regmap_div_data){
> +		.offset =3D VID_CLK0_DIV,
> +		.shift =3D 0,
> +		.width =3D 8,
> +	},
> +	.hw.init =3D &(struct clk_init_data){
> +		.name =3D "vclk_div",
> +		.ops =3D &clk_regmap_divider_ops,
> +		.parent_hws =3D (const struct clk_hw *[]) { &t7_vclk_sel.hw },
> +		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
> +	},
> +};
> +
> +static struct clk_regmap t7_vclk =3D {
> +	.data =3D &(struct clk_regmap_gate_data){
> +		.offset =3D VID_CLK0_CTRL,
> +		.bit_idx =3D 19,
> +	},
> +	.hw.init =3D &(struct clk_init_data) {
> +		.name =3D "vclk",
> +		.ops =3D &clk_regmap_gate_ops,
> +		.parent_hws =3D (const struct clk_hw *[]) { &t7_vclk_div.hw },
> +		.num_parents =3D 1,
> +		.flags =3D CLK_SET_RATE_PARENT,
> +	},
> +};

[Severity: High]
Do t7_vclk_div and t7_vclk omit the VCLK divider enable and reset bits?

Using plain clk_regmap_divider_ops and clk_regmap_gate_ops means nothing
sets VID_CLK0_DIV bit 16 (divider enable), clears VID_CLK0_DIV bit 17
(divider reset), or pulses VID_CLK0_CTRL bit 15 (soft reset) after ungating
bit 19.

On a cold boot where the bootloader has not initialized HDMI, downstream
display clocks will have no running divider output even though the clock
framework reports them enabled.  Using meson_vclk_div_ops and
meson_vclk_gate_ops from drivers/clk/meson/vclk.c would handle these bits.

[ ... ]

> +/*
> + * Last stage before the HDMI transmitter: a source select, a divider an=
d a
> + * gate for each of its pixel, front end and PNX clocks. Source 0 is the
> + * encoder 0 clock above; the encoder 2 clocks are not described.
> + */
> +#define T7_HDMITX_OUT(_name, _parent, _shift)				\
> +static const struct clk_parent_data t7_##_name##_parents[] =3D {		\
> +	{ .hw =3D &t7_##_parent.hw },					\
> +};									\
> +static MESON_COMP_SEL(t7_, _name, ENC_HDMI_CLK_CTRL, (_shift) + 5, 0x3,	\
> +		      t7_##_name##_parents, NULL, 0,			\
> +		      CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);	\
> +static T7_COMP_DIV(_name, ENC_HDMI_CLK_CTRL, (_shift), 4);		\
> +static T7_COMP_GATE(_name, ENC_HDMI_CLK_CTRL, (_shift) + 4, 0)
> +
> +T7_HDMITX_OUT(hdmitx_pixel, hdmi_tx, 0);
> +T7_HDMITX_OUT(hdmitx_fe, hdmi_tx_fe, 8);
> +T7_HDMITX_OUT(hdmitx_pnx, hdmi_tx_pnx, 16);

[Severity: Medium]
Can the ENC_HDMI_CLK_CTRL muxes in T7_HDMITX_OUT ever read or write
hardware when registered with num_parents =3D=3D 1?

__clk_init_parent() skips get_parent() when core->num_parents <=3D 1 and
caches parent 0 without reading ENC_HDMI_CLK_CTRL.  Later clk_set_parent()
or assigned-clock-parents calls for source 0 then short-circuit in
clk_core_set_parent_nolock(), so clk_regmap_mux_set_parent() never runs.

If reset state or firmware leaves any of these 2-bit fields selecting a
non-zero source such as encoder 2, the clock framework reports encoder 0
while hardware stays routed to the other source, breaking HDMI TX output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D12
