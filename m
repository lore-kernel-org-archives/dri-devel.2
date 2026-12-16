Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598F7606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGdO4O8P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BB5011273B;
	Wed, 16 Dec 2026 10:41:08 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 972C511273B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:40:58 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4eb1151b3easo194704f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797417657; x=1798022457; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eQuFXP5Zwajp6dRE9nkaAd1yegF2k04EhwUqVKszqs0=;
 b=DGdO4O8Pp+2GLzxIjl4YvIgDI/vOu6hwNhDvX1FRezM38KEp6r/xzbbJVL+xQyTHDS
 qP+KPU8dB/P3rwYsPSXviTGPKxR4l04RDPiCZmROPxvWpETAUNBBBpOMngYUAmodwwui
 zeAl/vlDZwnLl4ihlbYHn8gglvEFvxHPuIehTAqpt1lquW5oyvG23ahtpzsj8OwasHiz
 j6Pptz6K1s0I3Su2aKCvQ+bmD6sDEJhCqZV539unhZFT3foANIXguAa/eKcViS76QRV1
 L6RHMO0ASldgrPHegzGycc5mI/BBzxuGmeIH4pnFMGW7YtAWzrGPcR5J1dmM5l5d2H8d
 5jUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417657; x=1798022457;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eQuFXP5Zwajp6dRE9nkaAd1yegF2k04EhwUqVKszqs0=;
 b=zAhuJWbkMoNXkBRInKCX9Pz/3XqBemwFhgy5kFrbBexixuxtc2RSjjQlL4WYv5rnqb
 2hAjKWGNfCJGBZ3x2kVYHikBLD55IHm7c/PZiGwibMaHZ1qzFnqVEmnAwBHTDa4n/FbM
 lhuVX9R1tgYCh6sAcfdOX5yfZ1Y44fJyUMcg3jx6RUL9sjIikWqFRkm9iwhfe8tv428o
 71nfbFKjej6Cnq6FFb+zku2vFsl1/6cbDTO7q1QV0qlt2ag8VdmJdLxSW3OTpUn/4tPb
 3pBKPLZriUS4CdlADkKkwd1z6rOmO8Kd2BBkJXDY8HwA8qjy65/k2QuwX1XkatRNWEgy
 2X3g==
X-Forwarded-Encrypted: i=1;
 AL+hErEkkj5hIZ4YfGqYUsZhFh58bPgyZsO5tYrSlEnb3X4HT7mlje+dZA8kEW72Fb4SWwr/QngxkO9Bnw4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHm4EDP0FeLyRWbWx1/kFzsOuzXmoSyAe2nAhku4pZiffVuF1SH
 DW3KtQ03Cpg7cJMdS4z8/MA1xB5G6LuZf4BEM7icIAknhQ8po8e2zCkF
X-Gm-Gg: AZFdTZdvhD0NPyO52wnELUbswjlkFbOfX6QtHeWKChWbPIdo5Pbvi6hq2g/GAASltAW
 RR3qZs3VM3b1pcr+Cg/HGR0nQNKIvrTKXCag6o3S5kF5QRy5MKgo/2JZowmxBqweM1k0AyjH2DW
 7hZcbpD9BAhlC4HacCPXJXrIsL/Yr6n/j5Q65l3iAupMua8ggCp8i+FlCmGemMO6cglFDLrTBjZ
 t3Zx7tnG5+e8tiym1t/tRE40CUg8MYH76BSU4KjBPN84WSexThdyRC7SS03R/1K5kSD61mt0zIM
 KWnSADn72tC9bqvJUcN9gEKxqU7zqLDKtSqihctBh2ywQpGfHlfbelAwl81+vU7P1M1RXdw3VTz
 YCTgFG9KpMQMw1g65Ipr2g0qV+konZRAto6b9oTYEewT/nunYeOi2sb/+LJDge5C/JpM0yjULSj
 WLNgVA1Hq7YcFpHq24rGdc1V9I+PL5Ze3t078dwDZ0SaIPFtuRw2FU325jX3MAf4kjwyO+rw7jW
 SJzDXDfqAWS+PbFyGtixNUZKBN0eBSgxdw9n6n8nqlXYw8j3/ZPqyr6Ba9QYJtx7pWCLHqEUcwe
 dxnPmS/BvcTrFa9CgW0h+HxfTlB/ikLaDTK7xvE1ekIuaKUSRn0KVBwViUPzDw1vsoJ9S71QuI5
 uyMQ=
X-Received: by 2002:a05:6000:3c9:b0:48e:6264:c373 with SMTP id
 ffacd0b85a97d-4ea7f47f0bfmr3492296f8f.14.1797417656871; 
 Wed, 16 Dec 2026 02:40:56 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e640sm4784380f8f.16.2026.12.16.02.40.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:40:56 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 1/3] drm/tilcdc: Use the CRTC state instead of the
 legacy modes
Date: Wed, 16 Dec 2026 11:40:51 +0100
Message-Id: <20261216104053.3457080-2-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216104053.3457080-1-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

crtc->mode and crtc->hwmode are legacy fields that atomic drivers aren't
supposed to rely on. The atomic helpers only update crtc->mode on a
modeset, so a commit that doesn't need one, like the first one after a
state readout, would see whatever it held before.

Use the adjusted mode of the CRTC state instead. It only differs from the
requested mode by the sync flags and the skew set in
tilcdc_crtc_mode_fixup(), so the vertical resolution used for the DMA
ceiling and the pixel clock are the same.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/tilcdc/tilcdc_crtc.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
index f619b7a6e70d..1ca4a9c04bdd 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
@@ -71,7 +71,7 @@ static void set_scanout(struct drm_crtc *crtc, struct drm_framebuffer *fb)
 		crtc->y * fb->pitches[0] +
 		crtc->x * fb->format->cpp[0];
 
-	end = start + (crtc->mode.vdisplay * fb->pitches[0]);
+	end = start + (crtc->state->adjusted_mode.vdisplay * fb->pitches[0]);
 
 	/* Write LCDC_DMA_FB_BASE_ADDR_0_REG and LCDC_DMA_FB_CEILING_ADDR_0_REG
 	 * with a single insruction, if available. This should make it more
@@ -208,7 +208,7 @@ static void tilcdc_crtc_set_clk(struct drm_crtc *crtc)
 	clkdiv = 2; /* first try using a standard divider of 2 */
 
 	/* mode.clock is in KHz, set_rate wants parameter in Hz */
-	pclk_rate = crtc->mode.clock * 1000;
+	pclk_rate = crtc->state->adjusted_mode.clock * 1000;
 
 	ret = clk_set_rate(priv->clk, pclk_rate * clkdiv);
 	clk_rate = clk_get_rate(priv->clk);
@@ -249,7 +249,7 @@ static void tilcdc_crtc_set_clk(struct drm_crtc *crtc)
 	tilcdc_crtc->lcd_fck_rate = clk_rate;
 
 	DBG("lcd_clk=%u, mode clock=%d, div=%u",
-	    tilcdc_crtc->lcd_fck_rate, crtc->mode.clock, clkdiv);
+	    tilcdc_crtc->lcd_fck_rate, crtc->state->adjusted_mode.clock, clkdiv);
 
 	/* Configure the LCD clock divisor. */
 	tilcdc_write(dev, LCDC_CTRL_REG, LCDC_CLK_DIVISOR(clkdiv) |
@@ -404,10 +404,7 @@ static void tilcdc_crtc_set_mode(struct drm_crtc *crtc)
 
 	set_scanout(crtc, fb);
 
-	drm_mode_copy(&crtc->hwmode, &crtc->state->adjusted_mode);
-
-	tilcdc_crtc->hvtotal_us =
-		tilcdc_mode_hvtotal(&crtc->hwmode);
+	tilcdc_crtc->hvtotal_us = tilcdc_mode_hvtotal(mode);
 }
 
 static void tilcdc_crtc_enable(struct drm_crtc *crtc)
-- 
2.39.5

