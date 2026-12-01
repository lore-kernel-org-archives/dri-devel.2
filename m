Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38984606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgKnKqNH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9846910F766;
	Tue,  1 Dec 2026 10:25:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D526110F766
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:25:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A332940BFB;
 Tue,  1 Dec 2026 10:25:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796120722;
 b=FsaACB8qatkTffc2I49f73uNk7BYGXI6aggKrmaYtjZLDgDtjk/bIquZgGYfYT7pvumY
 swtz+SklvVGqd50E8xuVkD2OyHblc9RgGMlWpkIPHMoGhFxhhDN0fBsMgl7nCdsp7wTBl
 z6xvm2d9JaVCacNOu2FKrFwmbrUXXTxuTDvJVplU4sJm5o8HhhJ430HRBK4ygcHlyB4mS
 /Y+jLKtAFYlMlkGVfjhbtefgHCg+dSNQGjyN7sdmnS/IupRanXzc0gvz7eB0Ugo2yPiag
 ZjJZNMfs96e6JC4tyIP9LSCsHpQ43V5erYN86KEVEpli/3wBPcWNXybilW/AJWLznFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796120722;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=iXyY+UYmKdflgbYV1YHbe5m1ibrRAzHSBYj2RsZcPe8=;
 b=fJgisRmLgy7vecb8gm/Cd3qGfIB2x/f/7I9tHB7VTijzotiocVjHFhu5mrN8uTBBug2p
 r3tAxtFanTwilszg0LhdWnkFFAGnLc2b9jnvziIuvsofe6OqScA7f3Wgu8hBgHSQS+YAQ
 ZMM9hMYma86vlEZc3unZ0LDa5gQC2ouXuLWLjRv5tekH1MqVzt0N3SlAv5MvUUBs4wX8v
 rRgKB/7HYSUmqCuzSOifOy7+G98T7vh1Br2M/JdgjaV6CJ769XYIvvTUyn57oS/bIMBO6
 ZTxmW6K9eDX3qH+1N54WVdSuZdEoX3I10U6UAptt8hs/dWtWfXNnLNWtA1Nj9dXngFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A9DA61F00899;
 Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796120722;
 bh=iXyY+UYmKdflgbYV1YHbe5m1ibrRAzHSBYj2RsZcPe8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YgKnKqNHqSc1nBhpxjF+694g8YWGidML72gWwtUJrA6pSzZmtpfQh0fG6h0slvoeu
 c1UN4Zz9BDUdBJ6VAi9M0/7yw8BkTEMAnLNtRYCTzVxieEoQOOfipIMSKGaJPpYNT+
 yO2nJfhuwQ7T2NtfULW+gMRJxFYDLvpA142G9M8eXR+554kwmzjyMxj5jqM9rOEs7/
 5Y12c89pP33B+eytIysLiUpCzMRcfKJqwmbCdmEO5Yc7lNl2JuOUvZn32iOpFxaBzc
 BPI5yAlqMaRE/etw4luqRMdazxBJK1wZjPYcMhQg6F9c74Suy6k5rc6Gf0GNh9PxRY
 /Ngn5gSR1gf+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 33CED4ED02;
 Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:25:09 +0000
Subject: [PATCH RESEND 1/2] drm/rockchip: vop2: Reject double clocked modes
 on RK3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-rk3588-interlace-v1-1-53b9a9153499@gmail.com>
References: <20261201-rk3588-interlace-v1-0-53b9a9153499@gmail.com>
In-Reply-To: <20261201-rk3588-interlace-v1-0-53b9a9153499@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Dmitry Baryshkov <lumag@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120708; l=1221;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=552SdLdmG+KybFPqh32b97uQLYRUzbBP6Eh4nDlCs5k=;
 b=e+8kkBei2OH2R2yCv6nBsKwTPARkubkxFtZ4zakMPTdql3M/tvBIya+5ydykb+YKGSHWk+YIi
 +q/roYPV5mfB0MEYBD5bARZHi7aOC+F1tALm5J2T+DN8EJ36Ho5fgtC
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

Pixel repeated modes (DRM_MODE_FLAG_DBLCLK, e.g. 720(1440)x480i) need
each pixel sent twice. RK3588 cannot do that: DSP_CTRL.CORE_DCLK_DIV is
reserved, dclk_core already runs at dclk/4 and the HDMI QP TX has no
pixel repetition. The doubled dclk then sends a timing that does not
match the VIC. Reject such modes on RK3588.

Fixes: 5a028e8f062f ("drm/rockchip: vop2: Add support for rk3588")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..1458d8ae79d6 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -1581,6 +1581,11 @@ static enum drm_mode_status vop2_crtc_mode_valid(struct drm_crtc *crtc,
 	if (mode->hdisplay > vp->data->max_output.width)
 		return MODE_BAD_HVALUE;
 
+	/* RK3588 cannot repeat pixels: no CORE_DCLK_DIV, dclk_core at dclk/4 */
+	if (mode->flags & DRM_MODE_FLAG_DBLCLK &&
+	    vp->vop2->version == VOP_VERSION_RK3588)
+		return MODE_H_ILLEGAL;
+
 	return MODE_OK;
 }
 

-- 
2.55.0


