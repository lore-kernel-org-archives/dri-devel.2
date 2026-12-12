Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830C2606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD/fScNQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7C4F10F0B4;
	Sat, 12 Dec 2026 20:56:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75CE610F0B4
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:56:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 929C860147;
 Sat, 12 Dec 2026 20:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6961F00936;
 Sat, 12 Dec 2026 20:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109012;
 bh=6+aqLyHW2X3T28/O6s/ukL49rc3hxPbJiP0MzLvQEPg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CD/fScNQl8xGBZjuUCHdG4XPV/7ZF5qPnfkDjcpdb2s2IuvzbcfN5viwwCeUkAWAD
 uGZCUutY3U1MCEjZd9dnk2pfN3PQooVrY7P0lEuqix8SsBLs2Hetu0kh27rn/RDNfO
 HA1JzMb5QydZUgwdw+hYwpEknpVriUeF/sFBDxrwiVVKXCzKNaKcn9em2rEkgMXGi0
 60vAPdgDmHCEIscM0pYIRetrlNS5CmZST7sSbYMzJnjcGcsfu6hKmur+AdxFsiAwhq
 g31GaT/Ukm2UDWKwCseDXzVS5fKY+TqivHd7dmdpe6dJDEQoU5HTRncOvw2ooVy9PU
 mhXwVWpN+yS5w==
Message-ID: <sashiko-outbox-266004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 07/18] clk: meson: pll: avoid infinite
 recursion when rolling back rate
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-7-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-7-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:56:51 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clk: meson: pll: missing Fixes trailer on recursion bug fix
- [Low] clk: meson: pll: inconsistent pr_warn/pr_err and silent rollback
  error
--

commit bcc54027d63f41d7bc80870f080794d461461c69
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

> clk: meson: pll: avoid infinite recursion when rolling back rate
>
> When the PLL fails to lock after a rate change, meson_clk_pll_set_rate()
> tries to restore the old rate by calling itself. If the PLL cannot lock
> on the old rate either, this recurses indefinitely, as noted by the
> existing FIXME.
>
> Remove the part of the FIXME about infinite recursion
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

[Severity: Low]
This fixes an infinite recursion bug in meson_clk_pll_set_rate().  Should
this include:

  Fixes: 7a29a869434e ("clk: meson: Add support for Meson clock controller")

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 2caca36f71052..27baf9d23fed4 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c

[ ... ]

> @@ -501,20 +502,31 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
> =20
>  	ret =3D meson_clk_pll_enable(hw);
>  	if (ret) {
> -		pr_warn("%s: pll %s didn't lock, trying to set old rate %lu\n",
> -			__func__, clk_hw_get_name(hw), old_rate);
> -		/*
> -		 * FIXME: Do we really need/want this HACK ?
> -		 * It looks unsafe. what happens if the clock gets into a
> -		 * broken state and we can't lock back on the old_rate ? Looks
> -		 * like an infinite recursion is possible
> -		 */
> -		meson_clk_pll_set_rate(hw, old_rate, parent_rate);
> +		if (try_rollback)
> +			pr_warn("%s: pll %s didn't lock with rate %lu\n",
> +				__func__, clk_hw_get_name(hw), rate);
> +		else
> +			pr_err("%s: pll %s didn't lock with rate %lu\n",
> +				__func__, clk_hw_get_name(hw), rate);
> +
> +		/* FIXME: Do we really need/want this HACK ? */
> +		if (try_rollback && old_rate) {
> +			pr_warn("%s: trying to restore old rate %lu\n",
> +				__func__, old_rate);
> +			__meson_clk_pll_set_rate(hw, old_rate, parent_rate,
> +						 false);
> +		}
>  	}

[Severity: Low]
Should the pr_warn/pr_err check match the rollback condition
(try_rollback && old_rate)?  When try_rollback is true and old_rate is 0,
this logs pr_warn, skips the rollback, and returns -EIO without logging
pr_err.

The recursive __meson_clk_pll_set_rate() return value is also ignored.
If meson_clk_get_pll_mult() returns -EINVAL during rollback (for example,
when a table-based round-down PLL had old_rate below its lowest entry),
the failed multiplier stays programmed with no pr_err logged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D7
