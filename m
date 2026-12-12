Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9D3606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9J1+e3K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE38F10F0C3;
	Sat, 12 Dec 2026 21:05:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F05AD10F0C3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:05:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B6E961413;
 Sat, 12 Dec 2026 21:05:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0C01F00936;
 Sat, 12 Dec 2026 21:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109541;
 bh=NwW5TdZ88RtsnCoErCYA2+OqTyTGMYTE/4J3qKYeIRI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=h9J1+e3KnlfjMboK9/iO1CLSTpEpuDPdRD+wnVPwgbu1e2YfY9JSyNQjEM4yd773J
 imILoi5U2JjJVlVAT9hdX4NASLHOzhE0Bwmf8fbzmA2WBg/RqAJJPStzcZvTsr/Rpr
 z3Zrp7B/6LKBQ9Vxi4aATCLPqYn7TvI95tt78dlBytxaES2yZm137q/gvU6ZRIgpCt
 H0f86D7eQ4UyIvtC/ZHRACyUdCX2c8qJSILtJu69CRp0PupyBCxp3rX8k8HpYo25dw
 pOfcdyCdP7zrPlXb12onyiCmHWjcZF9gk37oKH7YgviWi1m/094kyon3ma1+4/GtVm
 PEZi+HUMq2WnA==
Message-ID: <sashiko-outbox-266017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH NOT FOR MERGE RFC/RFT v2 18/18] drm/meson: vclk: debug
 register dumps
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-18-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-18-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:05:41 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/meson: throwaway debug commit adds dev_warn() dumps and
  raw HHI reads
- [Medium] drm/meson: unconditional dev_warn() debug dumps flood kernel
  log on modeset
- [Medium] drm/meson: uninitialized pll_params OD fields on failure in
  meson_vclk_set()
- [Low] drm/meson: format mismatches and wrong label in
  meson_vid_pll_set() dump
- [Low] drm/meson: unused HHI_HDMI_PLL_CNTL7 and incomplete G12A dump in
  dump_pll()
- [Low] drm/meson: wrong VID_PLL_DIV_3p75 multiplier in
  meson_vid_pll_set()
--

commit 210cdaa0839d75dccb1b6eb35a33069a91184f43
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: vclk: debug register dumps

This commit adds temporary HHI register definitions, dump helpers, and
dev_warn() logging around VCLK and CVBS clock configuration.

> This commit is for quick debugging only.

[Severity: Medium]
Should this debug-only commit be dropped from the series before submission?

Beyond being marked for quick debugging, it re-introduces raw HHI register
macros and direct regmap_read(priv->hhi, ...) calls into meson_vclk.c,
regressing the clock-controller separation from commit "drm/meson: vclk:
convert to CCF".  Clock rates and hierarchy can be inspected through CCF
debugfs (such as clk_summary) instead of bypassing CCF.

> diff --git a/drivers/gpu/drm/meson/meson_vclk.c b/drivers/gpu/drm/meson/m=
eson_vclk.c
> index 9eebe06dbf3dc..0faecf211c3a5 100644
> --- a/drivers/gpu/drm/meson/meson_vclk.c
> +++ b/drivers/gpu/drm/meson/meson_vclk.c

[ ... ]

> @@ -139,6 +156,9 @@ static void meson_vid_pll_set(struct meson_drm *priv,=
 unsigned int div)
>  	}
> =20
>  	parent =3D clk_get_rate(MESON_CLK(priv, HDMI_PLL));
> +	dev_warn(priv->dev, "clk_hdmi_pll rate: %lu\n", parent);
> +	dev_warn(priv->dev, "mult: %d, divider: %d, final div: %llu\n", mult, d=
ivider,
> +		 DIV_ROUND_CLOSEST_ULL((u64)parent * mult, divider));

[Severity: Low]
Should mult and divider use %u instead of %d since both are declared as
unsigned int?

DIV_ROUND_CLOSEST_ULL((u64)parent * mult, divider) also computes the target
clock rate in Hz passed to clk_set_rate(), not a divider ratio, so labeling
it "final div" is misleading.  In dump_pll() below, CNTL6=3D%08X also uses
uppercase hex inconsistently with %08x used for all other registers.

[ ... ]

> @@ -149,6 +169,40 @@ static void meson_vid_pll_set(struct meson_drm *priv=
, unsigned int div)
>  		dev_err(priv->dev, "Set rate vid_pll_div error: %d\n", ret);
>  }

[Severity: Low]
In meson_vid_pll_set(), does case VID_PLL_DIV_3p75 compute a /7.5 rate
instead of /3.75?

Commit "drm/meson: vclk: convert to CCF" sets divider =3D 15 and mult =3D 2=
 for
VID_PLL_DIV_3p75, matching VID_PLL_DIV_7p5:

drivers/gpu/drm/meson/meson_vclk.c:meson_vid_pll_set() {
	...
	case VID_PLL_DIV_3p75:
		divider =3D 15;
		mult =3D 2;
		break;
	...
}

drivers/clk/meson/vid-pll-div.c defines /3.75 as VID_PLL_DIV(0x6666, 2, 15,
4), so mult needs to be 4 or any caller requesting VID_PLL_DIV_3p75 gets
half the intended frequency.

> +static void dump_viid(struct meson_drm *priv, const char *tag)
> +{
> +	unsigned int v0, v1, v2;
> +
> +	regmap_read(priv->hhi, HHI_VIID_CLK_CNTL, &v0);
> +	regmap_read(priv->hhi, HHI_VIID_CLK_DIV, &v1);
> +	regmap_read(priv->hhi, HHI_VID_PLL_CLK_DIV, &v2);
> +	dev_warn(priv->dev,
> +		 "%s VIID_CNTL=3D%08x VIID_DIV=3D%08x VID_PLL_DIV=3D%08x\n",
> +		 tag, v0, v1, v2);
> +}
> +
> +static void dump_pll(struct meson_drm *priv, const char *tag)
> +{
> +	unsigned int v[10];
> +
> +	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL, &v[0]);
> +	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL2, &v[1]);
> +	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL3, &v[2]);
> +	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL4, &v[3]);
> +	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL5, &v[4]);
> +	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL6, &v[5]);
> +	regmap_read(priv->hhi, HHI_VID_PLL_CLK_DIV, &v[6]);
> +	regmap_read(priv->hhi, HHI_VID_CLK_DIV, &v[7]);
> +	regmap_read(priv->hhi, HHI_VID_CLK_CNTL, &v[8]);
> +	regmap_read(priv->hhi, HHI_HDMI_CLK_CNTL, &v[9]);

[Severity: Low]
Does dump_pll() miss the seventh HDMI PLL register on G12A/G12B/SM1 and
mislabel the registers it dumps?

In drivers/clk/meson/g12a.c, HHI_HDMI_PLL_CNTL0 through HHI_HDMI_PLL_CNTL6
span 0x320..0x338, so stopping at 0x334 omits HHI_HDMI_PLL_CNTL6 (0x338) and
logs G12A CNTL0..CNTL5 under off-by-one GXBB names CNTL..CNTL6.  Meanwhile,
HHI_HDMI_PLL_CNTL7 (defined as 0x338, which is HHI_HDMI_PLL_CNTL_I on
GXBB/GXL/GXM while CNTL7 is 0x33c) is never referenced.

meson_venci_cvbs_clock_config() also calls dump_viid() and dump_pll()
back-to-back, redundantly reading and logging HHI_VID_PLL_CLK_DIV twice.

> +	dev_warn(priv->dev,
> +		 "%s CNTL=3D%08x CNTL2=3D%08x CNTL3=3D%08x CNTL4=3D%08x CNTL5=3D%08x C=
NTL6=3D%08X\n",
> +		 tag, v[0], v[1], v[2], v[3], v[4], v[5]);
> +	dev_warn(priv->dev,
> +		 "%s VID_PLL_DIV=3D%08x VID_DIV=3D%08x VID_CNTL=3D%08x HDMI_CNTL=3D%08=
x\n",
> +		 tag, v[6], v[7], v[8], v[9]);
> +}

[Severity: Medium]
Should these unconditional dev_warn() dumps use drm_dbg_driver() or
dev_dbg() instead?

Every normal HDMI, DMT, or CVBS modeset emits 6 unratelimited warning-level
lines via meson_vclk_set() or meson_venci_cvbs_clock_config(), polluting
dmesg and breaking automated tests that treat kernel warnings as failures.
Any local user holding DRM master access can also trigger this repeatedly
via DRM_IOCTL_MODE_ATOMIC or DRM_IOCTL_MODE_SETCRTC.

[ ... ]

> @@ -555,6 +614,8 @@ static void meson_vclk_set(struct meson_drm *priv,
>  	unsigned long long rate;
>  	int ret;
> =20
> +	dump_pll(priv, "before");
> +
>  	/* Set HDMI PLL rate */
>  	if (!od1 && !od2 && !od3) {
>  		pll_params.freq =3D pll_base_freq;

[Severity: Medium]
Can meson_vclk_set() read uninitialized stack fields pll_params.od1,
pll_params.od2, and pll_params.od3 when meson_hdmi_pll_generic_set() fails?

In commit "drm/meson: vclk: convert to CCF", pll_params is declared
uninitialized on the stack and meson_hdmi_pll_generic_set() returns void
without setting od1, od2, or od3 when meson_hdmi_pll_find_params() fails.
meson_vclk_set() then reads those uninitialized fields and programs
HDMI_PLL_DCO and its OD clocks with the unmultiplied frequency and bogus
dividers instead of aborting.

This is reachable on a non-VIC DMT mode with MEDIA_BUS_FMT_UYYVYY8_0_5X24,
where meson_encoder_hdmi_set_vclk() halves vclk_freq without matching
halving in meson_encoder_hdmi_mode_valid().  Returning an error from
meson_hdmi_pll_generic_set() and aborting meson_vclk_set() on failure avoids
both the uninitialized reads and misprogramming the PLL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D18
