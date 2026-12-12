Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32B7606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPFl13sp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42C2410F0BB;
	Sat, 12 Dec 2026 21:02:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18CCE10F0C0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:02:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F1E7E42E26;
 Sat, 12 Dec 2026 21:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A51C1F00936;
 Sat, 12 Dec 2026 21:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109366;
 bh=wu/0KDMhk7yZTc6+m8Lx6twDzv6Rip2+0zTTJZ09HSM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cPFl13spUS8rbxa+Yym2dHZuwPR2gnshUq5B6VXc2/+jUYVZ/ExKTd5dT2p6LN0zt
 gZp9+lVM4DclSvTtMwZXDuv00JRZCHuAOszy5akkW3sGKLYyKrMtkztDsKpxdQ2OFq
 iJ+RnXxHoMelR+KtmGGReuvWBCGv0OQKffZvEIXrgZR5ubn+2MukVxyYvOzcVtXstI
 gykO9oKPUIShPVUwoKSICMhxJq1YycCMkecNwUvIu+5bUg1IOkQP4/IoHLYUaeWT0I
 as08frQKb0BdvECsNI5Mg+SyjQZNmw28xzfR/Sdc9MyPa3QDXqzYb5/Zo40Ix0O71F
 y3GwC0y3jjtTA==
Message-ID: <sashiko-outbox-266016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate
 and determine_rate support
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:02:46 +0000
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
- [Medium] clk: meson: vid_pll_div recalc_rate() and determine/set
  rounding mismatch
- [Medium] clk: meson: vid-pll-div: ignore min_rate and max_rate in
  determine_rate()
- [Medium] clk: meson: vid-pll-div: ungated shift-register reset in
  set_rate()
- [Low] clk: meson: vid-pll-div: reject diff =3D=3D ULONG_MAX in
  determine_rate()
--

commit e8cf5291654bc3a78164b1b213f140c213f121c3
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: vid-pll-div: add set_rate and determine_rate support

This commit adds a preset parameter to struct meson_vid_pll_div_data and
implements determine_rate() and set_rate() callbacks for the Amlogic video
PLL divider, exporting them as meson_vid_pll_div_ops.

> diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-=
div.c
> index 2a3cdbe6d86a8..0cf1657dd0935 100644
> --- a/drivers/clk/meson/vid-pll-div.c
> +++ b/drivers/clk/meson/vid-pll-div.c
> @@ -89,6 +89,85 @@ static unsigned long meson_vid_pll_div_recalc_rate(str=
uct clk_hw *hw,
>  	return DIV_ROUND_UP_ULL(parent_rate * div->multiplier, div->divider);
>  }
> =20
> +static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
> +					    struct clk_rate_request *req)
> +{
> +	const struct vid_pll_div *div, *best =3D NULL;
> +	unsigned long best_rate =3D 0, rate;
> +	unsigned long best_diff =3D ULONG_MAX, diff;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
> +		div =3D &vid_pll_div_table[i];
> +		rate =3D DIV_ROUND_CLOSEST_ULL((u64)req->best_parent_rate *
> +					     div->multiplier, div->divider);

[Severity: Medium]
Does the rounding mismatch between meson_vid_pll_div_recalc_rate()
(DIV_ROUND_UP_ULL) and the new determine_rate() / get_div() helpers
(DIV_ROUND_CLOSEST_ULL) break parent rate updates and rate no-ops?

Whenever (parent_rate * div->multiplier) % div->divider is non-zero and
less than div->divider / 2, the two calculations differ by 1 Hz.  During
a parent rate change, clk_calc_subtree() populates child->new_rate from
recalc_rate(), so meson_vid_pll_div_get_div()'s exact match against
DIV_ROUND_CLOSEST_ULL fails and set_rate() returns -EINVAL.

Re-setting the current rate also bypasses the no-op check in
clk_core_set_rate_nolock(), reprogramming the divider and leaving
PRE_RATE_CHANGE notifiers unbalanced because clk_recalc() lands back on
old_rate and clk_change_rate() skips POST_RATE_CHANGE.  A shared helper
with consistent rounding and 64-bit multiplication across all three
callbacks would keep them in sync.

> +		diff =3D abs_diff(rate, req->rate);
> +		if (diff < best_diff) {
> +			best_diff =3D diff;
> +			best =3D div;
> +			best_rate =3D rate;
> +		}
> +	}

[Severity: Medium]
Should meson_vid_pll_div_determine_rate() skip candidates outside
[req->min_rate, req->max_rate]?

If a consumer constrains the clock range and the nearest divider falls
outside [req->min_rate, req->max_rate] while another entry in
vid_pll_div_table[] fits, this picks the out-of-range rate and
clk_calc_new_rates() fails clk_set_rate() with -EINVAL.

> +
> +	if (!best)
> +		return -EINVAL;

[Severity: Low]
Can this return -EINVAL when req->best_parent_rate is 0 and req->rate is
ULONG_MAX?

In that case every table entry has rate 0 and diff =3D=3D ULONG_MAX, so
diff < best_diff is always false and best stays NULL.  Checking
!best || diff < best_diff handles this boundary.

[ ... ]

> +static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long r=
ate,
> +				      unsigned long parent_rate)
> +{

[ ... ]

> +	/* Clear sel, preset, val */
> +	meson_parm_write(clk->map, &pll_div->sel, 0);
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
> +		meson_parm_write(clk->map, &pll_div->preset, 0);
> +	meson_parm_write(clk->map, &pll_div->val, 0);
> +
> +	/* Setup sel, then val under preset */
> +	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
> +		meson_parm_write(clk->map, &pll_div->preset, 1);
> +	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
> +		meson_parm_write(clk->map, &pll_div->preset, 0);

[Severity: Medium]
Could reprogramming sel, preset, and val here glitch or stall an active
video clock?

Clearing val to 0 and asserting preset=3D1 holds the shift register in
load state while VID_PLL_EN (bit 19) is owned by the separate downstream
vid_pll gate clock.  On a live rate change or initial modeset after
bootloader setup, this can disturb downstream VCLK/HDMI logic.

For comparison, drivers/gpu/drm/meson/meson_vclk.c:meson_vid_pll_set()
disables VID_PLL_EN before clearing these fields and re-enables it only
after preset returns to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D3
