Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F03606A682
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bScDZDpR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 999AF10E0D4;
	Sun, 13 Dec 2026 10:18:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A36AE10E514
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:18:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 49EA3446C5;
 Sun, 13 Dec 2026 10:18:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F89F1F01563;
 Sun, 13 Dec 2026 10:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797157105;
 bh=+oHqDhkBWECxWs1fsFOkaqWRa3Yq4GNwx7GF7rUs+FQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bScDZDpRPvjh+WH/tXda4ZyxkVyuIk/RfcAjXSbvfNGH1DqZW343SWo8V/b0+FNiV
 PqPUy/7p/gNMf/+QGMda0JjWNfUhxMGwARrDqMZaRDLszRWAJy+8jNIov0rWu4HphH
 EvjO10brX946CR2JADuck6nDNRnszVHSLc8AlnXGc48NFSFFNz53jHtFJmrAGygtRj
 F9k1jouCfp7ygWW2GpJk0FATK70QCm8dIuFWuoRFFGlpgVI0JSUgYZrrCUA8DFP7Bx
 MVe2MbD4dqR+5iHoy0TiX8deuRJT9juQDxzJBvAd4Z8Xlr51pumtrO6xSCycQQDCpb
 fQtZgVlgdnkXQ==
Message-ID: <sashiko-outbox-266624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 11/22] clk: meson: vid-pll-div: add rate setting
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-12-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-12-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:18:24 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: meson: vid-pll-div: inverted val/sel order in
  meson_vid_pll_div_set_rate()
- [Low] clk: meson: vid-pll-div: meson_vid_pll_div_best() returns NULL
  on ULONG_MAX
--

commit 21ba5ff0f550dc5b4b0832926dbd0506207a29d9
Author: Lucas Tanure <tanure@linux.com>

clk: meson: vid-pll-div: add rate setting

This commit adds determine_rate and set_rate clock operations for the
Amlogic video PLL divider so the clock framework can select and program
the closest divider from vid_pll_div_table.

> diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-=
div.c
> index 2a3cdbe6d86a8..be36d04d6cf2f 100644
> --- a/drivers/clk/meson/vid-pll-div.c
> +++ b/drivers/clk/meson/vid-pll-div.c

[ ... ]

> @@ -95,6 +96,71 @@ const struct clk_ops meson_vid_pll_div_ro_ops =3D {
>  };
>  EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ro_ops, "CLK_MESON");
> =20
> +static const struct vid_pll_div *
> +meson_vid_pll_div_best(unsigned long rate, unsigned long parent_rate)
> +{
> +	const struct vid_pll_div *best =3D NULL;
> +	unsigned long best_diff =3D ULONG_MAX;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
> +		const struct vid_pll_div *div =3D &vid_pll_div_table[i];
> +		unsigned long r =3D DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplie=
r,
> +						   div->divider);
> +		unsigned long diff =3D abs_diff(r, rate);
> +
> +		if (diff < best_diff) {
> +			best_diff =3D diff;
> +			best =3D div;
> +		}
> +	}
> +
> +	return best;
> +}

[Severity: Low]
Can meson_vid_pll_div_best() return NULL when parent_rate is 0 and rate
is ULONG_MAX?

An unprogrammed parent PLL reports 0 Hz from meson_clk_pll_recalc_rate(),
so every table entry computes r =3D 0 and diff =3D ULONG_MAX.  With the
strict diff < best_diff check, best stays NULL and
clk_round_rate(clk, ULONG_MAX) fails with -EINVAL instead of returning 0.

Checking if (!best || diff < best_diff) avoids this boundary failure.

[ ... ]

> +static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long r=
ate,
> +				      unsigned long parent_rate)
> +{
> +	struct clk_regmap *clk =3D to_clk_regmap(hw);
> +	struct meson_vid_pll_div_data *pll_div =3D meson_vid_pll_div_data(clk);
> +	const struct vid_pll_div *div;
> +
> +	div =3D meson_vid_pll_div_best(rate, parent_rate);
> +	if (!div)
> +		return -EINVAL;
> +
> +	meson_parm_write(clk->map, &pll_div->preset, 0);
> +	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
> +	meson_parm_write(clk->map, &pll_div->preset, 1);
> +	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
> +	meson_parm_write(clk->map, &pll_div->preset, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Are val and sel written in the inverted order relative to preset here?

The existing Amlogic driver programs the same VID_PLL_CLK_DIV register
layout in the opposite order: it disables VID_PLL_EN, clears sel, preset,
and val, writes sel before asserting VID_PLL_PRESET, and writes val while
VID_PLL_PRESET is asserted:

drivers/gpu/drm/meson/meson_vclk.c:meson_vid_pll_set() {
    ...
		/* Clear sel */
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   3 << 16, 0);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   VID_PLL_PRESET, 0);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   0x7fff, 0);

		/* Setup sel and val */
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   3 << 16, shift_sel << 16);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   VID_PLL_PRESET, VID_PLL_PRESET);
		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   0x7fff, shift_val);

		regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV,
				   VID_PLL_PRESET, 0);
    ...
}

Writing val while preset is 0, asserting preset while sel still holds the
old mode, and updating sel afterwards without clearing prior fields or
gating VID_PLL_EN off can latch the wrong shift-register pattern or
glitch the video clock, causing a wrong pixel clock or blank display.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D11
