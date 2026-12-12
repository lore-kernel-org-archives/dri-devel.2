Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71451606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DC8ZSqEq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D69D610F0B1;
	Sat, 12 Dec 2026 20:55:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0F1E10F0B1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:55:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF37161413;
 Sat, 12 Dec 2026 20:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DD41F01562;
 Sat, 12 Dec 2026 20:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108909;
 bh=oVSBOKVzyKZde/LZjscplw1mijFmzXP5SSm52VetRJU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DC8ZSqEqZN1+HMG5dELHj8l5+VDv8iAt+hDJ2Dla4AAi027FwnpGFcycKlYxy9JFd
 itWGkBj/Zl5rMKI85apJP9OXpVObtokCYQ9NYCXWhGH8KRede28NKmD5NXfXCiY5md
 5kpg60ilsFtb3q68gYT8ips0MgGBfxxBPiNIfzR+Tmwo5u0vdst3OxBKEPlAkwxeuU
 Tgb7hE4u1Ku0xprTTC49LVBjTaETGzYQxJrQXNnVBexqu8KbbfLHWYRNXaEOde4E/1
 kkR0ygOQT4v7My1RJF2CP5B5ySrz4Oelo1rDPmeDo3uvczCKUhCZaX5XX9AmmzAPyl
 M145e/Ob8syYw==
Message-ID: <sashiko-outbox-266003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 09/18] clk: meson: pll: add optional
 prepare_lock callback
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-9-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-9-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:55:08 +0000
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
- [Medium] clk: meson: pll: prepare_lock() omitted from
  meson_clk_pll_enable()
- [Low] clk: meson: pll: commit message contradicts
  __meson_clk_pll_set_rate()
--

commit 8d893a0dc7c95a00e1f6303918698f633c11718b
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

clk: meson: pll: add optional prepare_lock callback

This commit adds an optional prepare_lock() callback to struct
meson_clk_pll_data and invokes it from __meson_clk_pll_set_rate() after
programming the multiplier and fractional parameters.

> Add an optional prepare_lock() callback to struct meson_clk_pll_data,
> invoked in meson_clk_pll_set_rate() right after programming m, n and
> frac, and before enabling/locking the PLL.

[Severity: Low]
Is this description accurate?  Neither struct meson_clk_pll_data nor
__meson_clk_pll_set_rate() has an n parameter (only m, frac, and
frac_mode are programmed), and prepare_lock() is called before the
!enabled early return so it also runs when the PLL stays stopped.

> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 27baf9d23fed4..425a63026b7b6 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -496,6 +496,9 @@ static int __meson_clk_pll_set_rate(struct clk_hw *hw=
, unsigned long rate,
>  			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
>  	}
> =20
> +	if (pll->prepare_lock)
> +		pll->prepare_lock(clk, m, frac);
> +
>  	/* If the pll is stopped, bail out now */
>  	if (!enabled)
>  		return 0;

[Severity: Medium]
Can meson_clk_pll_enable() lock the PLL without prepare_lock() ever
running?

If meson_clk_pll_init() writes static init_regs defaults while leaving
existing hardware m and frac intact, a later clk_set_rate() for that
same rate returns early in clk_core_set_rate_nolock() without calling
.set_rate().

meson_clk_pll_enable() then tries to lock the PLL with mismatched analog
loop parameters, which can make meson_clk_pll_wait_lock() time out with
-EIO or leave the clock unstable.

Calling prepare_lock() inside meson_clk_pll_enable() while the PLL is
held in reset, reading m and frac via meson_parm_read(), would ensure
every lock attempt has matching analog settings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D9
