Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A417606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVV42X/v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A79F910F0C1;
	Fri, 18 Dec 2026 15:01:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 735261137A0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:01:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2F02845AAC;
 Fri, 18 Dec 2026 15:01:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B831F008B4;
 Fri, 18 Dec 2026 15:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797606106;
 bh=TWn/GD96EFUBDvkeXky7l6oMvGOaf0N8M7paxisS+mQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AVV42X/v0n0mvTEQqHzUVpZCDQWL0YngR8Lh1WAJkrKI2ry5NIc5JhlF7HKlSINtm
 5e2357il0Y7SiP5e2lsytG+Lx+fy/WvMvxX2F4ofcrGXfm3GboqK7ZUCXB0dMP4D55
 CvXvgLZYCSVU8EmTxNvO7YsqLCQAAyAkez98aNeUk2qh7kE/8yUSKFDsSRZBvTPcXo
 AFsJCVuIrbLSVJEtkFA7w8IilfDNvUHBTWcsTS/zVK3Wl3KLWk9pcA3Q4QvFIm+QyK
 83EvL7Jqk1B80783ELBzAyYDeiJYWUjpGpwcIcBP/eq1Fr1Dclki3BvwIQQTPFjJeC
 rPiu0JKEEtmTQ==
Message-ID: <sashiko-outbox-277974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0
 updated from driver side
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-10nm-phy-fixes-v1-2-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
 <20261218-10nm-phy-fixes-v1-2-d1cf48dbd918@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:01:45 +0000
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
- [Low] drm/msm/dsi_phy_10nm: missing Fixes trailer for CLK_CFG0 race
  fix
--

commit c2ec60cb5399f31b7423232f6ab4e49857ad1c0d
Author: Luca Weiss <luca.weiss@fairphone.com>

> drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0 updated from driver side
>
> PHY_CMN_CLK_CFG0 register is updated by the PHY driver and by two
> divider clocks from Common Clock Framework:
> devm_clk_hw_register_divider_parent_hw().  Concurrent access by the
> clocks side is protected with spinlock, however driver's side in
> restoring state is not.  Restoring state is called from
> msm_dsi_phy_enable(), so there could be a path leading to concurrent and
> conflicting updates with clock framework.
>
> Add missing lock usage on the PHY driver side, encapsulated in its own
> function so the code will be still readable.
>
> While shuffling the code, define and use PHY_CMN_CLK_CFG0 bitfields to
> make the code more readable and obvious.
>
> Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.
>
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

[Severity: Low]
This looks like a bug fix for the unlocked write to
REG_DSI_10nm_PHY_CMN_CLK_CFG0 in dsi_10nm_pll_restore_state(), which
was introduced alongside postdiv_lock.  Should this include:

  Fixes: 28e4309ab9c2 ("drm/msm/dsi: Populate PLL 10nm clock ops")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-10nm-phy-f=
ixes-v1-0-d1cf48dbd918@fairphone.com?part=3D2
