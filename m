Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EA4606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPFouEud
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE8B511378F;
	Fri, 18 Dec 2026 14:58:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EED611378F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:58:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3E7796020D;
 Fri, 18 Dec 2026 14:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D823B1F000DB;
 Fri, 18 Dec 2026 14:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797605894;
 bh=7RCh/zEfAIo6SemPSCOWXz7Tw+fCStwdDy5rlLuFW7Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dPFouEudJI2e187Bqjn6DKt+kl1G9pFKGGvshAURwvz4Lh/gt8S7ImJMokXvdFbmL
 lQza/PdA4VNVMyP3N6epLbwdRwdi3zqoayRl74EoXGQw8jXSvQaYwRP/iifMzhVxg2
 BKUAOX8rEN5s/TU9aemNZ6VASxJ16RAU28kuQ94Cq7hjG8+l+ERB3s9ARoWvk5m2da
 I4Qxb2y6VbKg4ECh5GycP01jCY/njMbJqnLnmoJqSSUv5d3nrerhyFQNaJ6emeEbus
 B0zyHi13FYhk0vtP5UEiSmjXBKMHfG9ty53LN7Q7cgN0kXZfG2JtyhdSCfg5UeAUoX
 WrhLYwhGMMCEw==
Message-ID: <sashiko-outbox-277971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/8] drm/msm/dsi_phy_10nm: Do not overwrite
 PHY_CMN_CLK_CFG1 when choosing bitclk source
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-10nm-phy-fixes-v1-4-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
 <20261218-10nm-phy-fixes-v1-4-d1cf48dbd918@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:58:13 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dsi_phy_10nm: missing Fixes trailer for register
  overwrite fix
--

commit 38e63048eff3e7c76327a51ab8f8cab630adc952
Author: Luca Weiss <luca.weiss@fairphone.com>

> drm/msm/dsi_phy_10nm: Do not overwrite PHY_CMN_CLK_CFG1 when choosing bit=
clk source
>
> PHY_CMN_CLK_CFG1 register has three fields being used in the driver: DSI
> clock divider, source of bitclk and one for enabling the DSI PHY PLL
> clock.
>
> dsi_10nm_set_usecase() sets only the source of bitclk, so should leave
> all other bits untouched.  Use newly introduced
> dsi_pll_cmn_clk_cfg1_update() to update respective bits without
> overwriting the rest.
>
> While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
> make the code more readable and obvious.
>
> Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.
>
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

[Severity: Low]
This fixes a full-register overwrite of REG_DSI_10nm_PHY_CMN_CLK_CFG1 in
dsi_10nm_set_usecase() that clobbered the other clock configuration bits.
Should this include a Fixes tag?

  Fixes: 28e4309ab9c2 ("drm/msm/dsi: Populate PLL 10nm clock ops")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-10nm-phy-f=
ixes-v1-0-d1cf48dbd918@fairphone.com?part=3D4
