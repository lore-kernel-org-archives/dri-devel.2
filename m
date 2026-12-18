Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D23606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHY8gwcW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FCDE113791;
	Fri, 18 Dec 2026 14:59:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0364B113791
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:59:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B308D41533;
 Fri, 18 Dec 2026 14:59:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84DA01F000DB;
 Fri, 18 Dec 2026 14:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797605956;
 bh=vE9R4P4AAD7f+RfdC7Ub0u+ZlJFKdsNbwJakud/o3Vc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IHY8gwcWDjvZQ1fbO/PChopYXxWbskwFWNmtWKRLVi02hInFKHcqQX0xPb7TWlAIq
 9pLrSf9k2KOCwsz9C+/pWLVRtR3o6lazHQsgn/Tz1VQSgwjcrANptjut/7HhdlKzSa
 yHLgusycgoARPhsshOwkF9kUt9VKesOlLqXy28fHUHGr+hjZCHjEJJqVp8UeJoS0Fu
 rDvtKGw9Cg/XQL1okHIiFVAYaf0ksaLqBXuMlNceIwcimBGmZvY1HwODZpP1hVvyQN
 gQhcc53+8Ip+vEUEDB5vgWBTMRQ+Il3WQrG7A3svTi9dTHFlXbwVrjREiH+1ZgD1kc
 zdYp2C94cxjJw==
Message-ID: <sashiko-outbox-277973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1
 against clock driver
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-10nm-phy-fixes-v1-3-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
 <20261218-10nm-phy-fixes-v1-3-d1cf48dbd918@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:59:14 +0000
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
- [Low] drm/msm: missing Fixes tag for dsi_phy_10nm CLK_CFG1 locking fix
--

commit dc872c5b4012a9297c530f43aef094b33561db8a
Author: Luca Weiss <luca.weiss@fairphone.com>

> drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1 against clock driver
>
> PHY_CMN_CLK_CFG1 register is updated by the PHY driver and by a mux
> clock from Common Clock Framework:
> devm_clk_hw_register_mux_parent_hws().  There could be a path leading to
> concurrent and conflicting updates between PHY driver and clock
> framework, e.g. changing the mux and enabling PLL clocks.
>
> Add dedicated spinlock to be sure all PHY_CMN_CLK_CFG1 updates are
> synchronized.
>
> While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
> make the code more readable and obvious.
>
> Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.
>
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

[Severity: Low]
This fixes a concurrency bug on REG_DSI_10nm_PHY_CMN_CLK_CFG1 between the
PHY driver and the clock framework mux.  Should this include:

  Fixes: 28e4309ab9c2 ("drm/msm/dsi: Populate PLL 10nm clock ops")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-10nm-phy-f=
ixes-v1-0-d1cf48dbd918@fairphone.com?part=3D3
