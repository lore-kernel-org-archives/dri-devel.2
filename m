Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42328606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ETt9iWcT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 804C910F48D;
	Tue, 29 Dec 2026 10:20:11 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9701310E0DC
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 02:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1798512997; x=1798772197;
 bh=c8RObt0IsMJ6kTxD6J+dx0KV35D7z7G1p6kX/CCG+XM=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=ETt9iWcT0CSkRC702hnn1IpiqhMMd+RSfGf3ASuiQiuTEVunr8vmns4pnx6gujQKA
 M2WtVcc+lVkfr+J/Hj0oYJ2RPOqBmr1gnoWdX91Du81Dt5rA280yCIvfkEWVBV/qAC
 sWQvb5Lc3BS6QzPq+y6ewZnOqls8UeHeDhozN953GwFMPilIUlsva6WQ1Ta8vq6ZUt
 QQVAkY1FSBUt2w4eJE4Jq6shTs45aGjBLx/oirbWggPMjPeVHjdHTNGfkcQRBWB4K1
 ZEmPFlpMVArXr5sbMNuU6RXFNbpTMZpMX+FGQkqmj+bTIpqialioOv1PDN94rcSIEB
 g+AzkXZDFKR0g==
Date: Tue, 29 Dec 2026 02:56:31 +0000
To: Sandy Huang <hjc@rock-chips.com>,
 =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>
From: Cole Munz <Munzzyy1@proton.me>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 alchark <alchark@flipper.net>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/rockchip: vop2: Clear stale sync polarity on RK3576
Message-ID: <c76243af0047b8ae88158890309230145d0730e0.1798512978.git.Munzzyy1@proton.me>
Feedback-ID: 209578162:user:proton
X-Pm-Message-ID: bdcd5fe961d55ac52d32d37bea9686ae09746250
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rk3576_set_intf_mux() reads the interface control register back, clears
the fields it is about to program and ORs in the new values. It never
clears RK3576_DSP_IF_PIN_POL, so the sync polarity bits can be set but
not cleared again. After a mode with positive sync has run, a later mode
with negative hsync or vsync keeps the old positive polarity.

This matches a report on an RK3576 board where every switch from a +h+v
mode to one with a negative sync sends the monitor to standby, while
booting straight into the same mode works.

Clear the field first, as rk3568_set_intf_mux() already does.

I don't have RK3576 hardware, so this is not tested on a board. It is
build tested for arm64. I also ran the function in a userspace harness
over six boot and mode switch sequences: two ended with the wrong
polarity bits before the change, none after it.

An LLM coding assistant found the bug from the report and wrote the fix,
the harness and this changelog.

Link: https://github.com/flipperdevices/flipperone-linux-build-scripts/issu=
es/198
Fixes: 944757a4cba6 ("drm/rockchip: vop2: Add support for rk3576")
Cc: stable@vger.kernel.org
Signed-off-by: Cole Munz <Munzzyy1@proton.me>
---
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/drm=
/rockchip/rockchip_vop2_reg.c
index c44648e1bc0d..ecf1b36e9d13 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
@@ -1526,6 +1526,7 @@ static unsigned long rk3576_set_intf_mux(struct vop2_=
video_port *vp, int id, u32
 =09ctrl &=3D ~RK3576_DSP_IF_DCLK_SEL_OUT;
 =09ctrl &=3D ~RK3576_DSP_IF_PCLK_DIV;
 =09ctrl &=3D ~RK3576_DSP_IF_MUX;
+=09ctrl &=3D ~RK3576_DSP_IF_PIN_POL;
 =09ctrl |=3D RK3576_DSP_IF_CFG_DONE_IMD;
 =09ctrl |=3D if_dclk_sel | if_pixclk_div;
 =09ctrl |=3D RK3576_DSP_IF_CLK_OUT_EN | RK3576_DSP_IF_EN;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
--=20
2.56.1


