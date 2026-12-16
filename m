Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0856606A32D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=gwbutT0Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B7DF1124F9;
	Wed, 16 Dec 2026 10:01:23 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B928A1124F9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
 s=altu2504; t=1797415200;
 bh=NBYenWHYHsZwLdzYuanrk2tMkjgcJoTVrZwqemEISzE=;
 h=From:Date:Subject:MIME-Version:Message-Id:To;
 b=gwbutT0ZosJ/Dc/pxdIKAopcJCW5LP2C2uEdHzdsPQtn9an11Et1eLx1w2AmYRCna
 4bhLr5duLzsf+E5nYbameWE51v3rdVG9UtUDILzGnMrnk89xmeDbi7G4Zdo5IYUXrL
 A9TSPVaB8WJ8t31xPC9yQcB6JoZBXXpWisB2yTtA=
X-QQ-mid: esmtpsz11t1797415198t364a4b63
X-QQ-Originating-IP: EXyJrtVpKrCRVsYh+95yEYkQhkjFHSbnO1cvxn+novQ=
Received: from [127.0.1.1] ( [58.22.7.114]) by bizesmtp.qq.com (ESMTP) with 
 id ; Wed, 16 Dec 2026 17:59:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2416611850065881258
From: Chaoyi Chen <kernel@airkyi.com>
Date: Wed, 16 Dec 2026 17:59:55 +0800
Subject: [PATCH] drm/rockchip: vop2: Fix gamma LUT update on rk3576
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rk3576-gamma-v1-1-79504fa23ac5@rock-chips.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3aJsY1NzM930xNzcRF1jA3PTZAtjwyRjQ0sloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loA3kjzaXAAAAA=
X-Change-ID: 20261216-rk3576-gamma-3075c831b319
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MMnP0fEUKo/hf9P41wr8EK/Dj2qZa8TWsX0iQGHlWyEVM7oEzopiQJpw
 TzJWyDQvcCHycnbOut4feNtaBZZ88sAjzv687uO5oS5SqoQuAey7iIdaE6erCcFudoVXy4X
 Zc7m6FYFwKbLztPlyBA3v0JuxEDPBwWbuePMKt6oKyvbmtUUjrOdG0s5DKJRBxfMybwrNci
 Z2Tgwo0Ywj5dFruvgZy3fEG3irTyWIbvsMoVBxT2t5f9UcukASf27LLHuXlk2I7GcQ6JRDQ
 UsRpPCYH5ioDF3XSp/sKF54I0XmGogTUCtHm+4BKa1K+sjTdjKCYklR83zp0z+N2Nu50EiO
 KictYw9jV2erLNBkfs6egHQIIdej74QmEdN60p34wYGt2yGONE6olAVSBsHXI0e4014uwi9
 bAdaIKBzhw2f/tOW2hY0dx5vglch+vVYjWdxbfJe6tV6Q9PVMEYrrhMbUAt9yG6ACQL6kQU
 CRLMXWf2oWNCbGqvqgBGVJKVbK5Ed5WHylM0StLVW2S+ZM4+uZd7MOuRjGZKA/Kb6HBBRx0
 NaPvxVzlmyyX6Ydb4w5wMKSIlkXBfkb4dIimchaBXYAeYKwkMfx4Z74hEp24LVIK1sB6SPR
 11/W1D1fUBRfCQIKTJdeL/d0yxieOE9KfbgH0rV1ymwZlZYDIMB+LNMZVo15R5g9vNR5zqW
 oMJfnMJJtQTOJtf2xg+hxbIGv9MHSBMZYLph7u8DhMdUm9JIK4fqIlmpduNa80JrTnrM5GM
 3jFJTv7L1rFSTXwqQ7eHITa5sxQWQDf/IHjhmDd+CnrAFxSRF9gNLvnIC5Lcftvbuz+61S4
 giqG9CBA9r+BuqeB7+9VtMzRRmXJLrhCB8am1H0+5vh8eHxfcIvf13yVjKoS6WgH7qc+mYX
 5vEDzZ9wrO8cmDCILtrKAMpJ113jKnVSudlcy4XH8oXXUajmYbSLVB+lCiybQMdn4d3Aeq+
 obtntMidk2rjsC10e3PkIKM29EysMdParQQFICkdZcM7TiYbbg3bkJpyO
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

On rk3576, LUT_PORT_SEL register has a write mask, so we need to set
it at the same time when writing.

Fixes: 944757a4cba6 ("drm/rockchip: vop2: Add support for rk3576")
Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
It seems KDE Plasma likes to use an Identity LUT on my machine,
which would cause incorrect color output before this patch.

Sorry I didn't catch this earlier.
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..704537aa9d24 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -1615,8 +1615,12 @@ static void vop2_crtc_atomic_set_gamma_seamless(struct vop2 *vop2,
 						struct vop2_video_port *vp,
 						struct drm_crtc *crtc)
 {
-	vop2_writel(vop2, RK3568_LUT_PORT_SEL,
-		    FIELD_PREP(RK3588_LUT_PORT_SEL__GAMMA_AHB_WRITE_SEL, vp->id));
+	u32 sel = FIELD_PREP(RK3588_LUT_PORT_SEL__GAMMA_AHB_WRITE_SEL, vp->id);
+
+	if (vop2->version == VOP_VERSION_RK3576)
+		sel |= RK3588_LUT_PORT_SEL__GAMMA_AHB_WRITE_SEL << 16;
+
+	vop2_writel(vop2, RK3568_LUT_PORT_SEL, sel);
 	vop2_vp_dsp_lut_enable(vp);
 	vop2_crtc_write_gamma_lut(vop2, crtc);
 	vop2_vp_dsp_lut_update_enable(vp);

---
base-commit: a9083f011185065cf8a5118ee16750175cf130a3
change-id: 20261216-rk3576-gamma-3075c831b319

Best regards,
--  
Chaoyi Chen <chaoyi.chen@rock-chips.com>

