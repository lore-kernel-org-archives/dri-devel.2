Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E52E606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inFxN0Jx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 896DE10E6C6;
	Mon, 28 Dec 2026 06:48:57 +0000 (UTC)
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com
 [209.85.216.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F21D310ED13
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:48:47 +0000 (UTC)
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b9b4c43f12so2177462a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 22:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798440527; x=1799045327; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6SBB1XSaH7nEjF5s8tzLulaxbv/+NlO1n0qK/KwjQ/w=;
 b=inFxN0Jxo+ddnatFZ+uPDjBPfabpEAKbJZBxpSzZarcg3S7oXVRjFvl0hcdyvcHlHs
 F94nRbWLzvgBZlb3qxoQKehBDIPsQZKh3l5RW68mkeZCrBqEBd0W0PcvtFwRF2XfZEbX
 BjXi2lq1TO6DUiP/2oIjlpD3llO64x56e0AhZSJvnOq07t3dhRGSUmJBS14RUnJXOe2a
 r3Wu+SDPEylgdlPlT2h3lKRsrQvbAK4vtvqHGjNigBHxLe7kCIH/vGJb5aiOT5VnLugU
 cRpdmdgAyAZxisk93y7DBIJl6NPpy/9TPwXgmHzs8pUiNWa4ayinfRGPYHOS+DRkYICE
 y7eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798440527; x=1799045327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6SBB1XSaH7nEjF5s8tzLulaxbv/+NlO1n0qK/KwjQ/w=;
 b=H8YQfxD+14AmlzV7OrNOKTVGtHoAHy+Zd9lkB3zRG+Ouo7yB71N1RIBweNfcjXA49c
 CFR+2oNteykUzDkvQB9VMQPZqaI0dIlOdFCZG1CM/IgY1CIhCBrjFa0355Tx6rhi36rC
 rE7znCn2m+H2aWp92OPR20zUva4y2JVIde5m92SWNsb8H/V4F2dug1XCEr8SyIqjWr/P
 yv20ZfVD7CSr0wfDbUkNWv00tkFYsAViuPcTnk3N4Rg6hXFwhWxEmuaMfZ23wdkZwJMP
 4oXMrtOzAt86AgRgvOu8S2oseX/DfeZcfx/ilhN35X2P8JGwqkmZoh0pUE+A94Yl9n8s
 kHPg==
X-Forwarded-Encrypted: i=1;
 AL+hErFC8DrEY0FcMVXuLi36I/gpWiK/rlOU+WashgY88bXnncao1ByhQV1rRb3KnCmz2HQejdpcXPYRVVE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGuMIgRmv8x4Rr8LRv0x/Cv0xRDjnGYoSrIltsnkOrvYZQ2qjDT
 SgExyjJDB5X8Z0WhQEXXjDPdQpQ/qlWKhadaWL6viALA3HQR7vCoTvEXw7MeFxIPkioMqA==
X-Gm-Gg: AZFdTZchyvoO8rlydxpbUUgEHM2/pzIShewnJTCXByKwkKrvJGKulTEnebaxMRUa+CV
 HRmtrS0VoB/nmC/pv6DpjQL4rn2fu085hzpKsTxXAR32ZgyRgii6vJeM4Jnw6ftTfpgb66IsgPg
 RurhnaRC9PHmrYwRU2qAjD+HvWv2PLCuPopf3QVo7mFscOWPRuwbQb2Yoh/Gg4F2VZab3nat6lf
 xbjnXdD/ZFNkvkZnAGFBa1WPcMpGpmEfpu7KkeJj5ADEgJuK++rulqA6G5pGiyZKItJErvjo4+a
 Q8eooYUPw1M2P5Gisa77p2FSptcJt/pNaTKGuvJIJe6unqJSrstXeQNveHzMDZLcnBL0uhZ3OsZ
 QGKC8jfU20+bJm/ub7hEPGhXF4xSOlEIljOpYlLhJb7HkfQmXsswnH+lpZp6QCtZbEHc8xO9oZe
 0W20062n9lMGw+gqR67b+VGIvOVUFdXZrvjaBhfyfWu8issd/dNpC5NW2OrQzRF8smfjRtgyHG4
 pTKj6328m9/rCFckDW3YN2Qn4W8Ulv9nMPN56vQW6x1ThmzlCjze3ympdK+C79iNVKs5Vhomgva
 DMub9umjyR491St+WfRiO7aH0at33DP5DxeMYlcOJzPXx6x0D0+yjZaWN1LUFRPfpLj88vJ3Lpt
 K+i8xT35AsHIqA8eh
X-Received: by 2002:a17:90b:33cc:b0:3b9:48d8:46d5 with SMTP id
 98e67ed59e1d1-3bbbb7d3e31mr15563844a91.42.1798440527362; 
 Sun, 27 Dec 2026 22:48:47 -0800 (PST)
Received: from anarsoul-xps15.lan (d75-157-219-253.bchsia.telus.net.
 [75.157.219.253]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm45001896a91.10.2026.12.27.22.48.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:48:46 -0800 (PST)
From: Vasily Khoruzhick <anarsoul@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Albert Esteve <aesteve@redhat.com>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?=
 <u.kleine-koenig@baylibre.com>, Icenowy Zheng <icenowy@aosc.io>,
 Torsten Duwe <duwe@suse.de>, dri-devel@lists.freedesktop.org
Cc: Vasily Khoruzhick <anarsoul@gmail.com>
Subject: [PATCH 4/5] drm/bridge: analogix-anx6345: mark bridge as off if
 poweroff fails
Date: Sun, 27 Dec 2026 23:45:57 -0700
Message-ID: <20261228064814.2216800-5-anarsoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228064814.2216800-1-anarsoul@gmail.com>
References: <20261228064814.2216800-1-anarsoul@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anx6345_poweroff() returns early if regulator_disable() fails and leaves
anx6345->powered set. At this point the reset is already asserted and
the panel is unprepared, so the flag does not match the hardware state:
the next anx6345_start() skips anx6345_poweron() and talks to a chip
that is held in reset, and the next anx6345_poweroff() unprepares the
panel once again. If it is dvdd12 that failed, dvdd25 is disabled twice
as well.

There is no sensible way to recover from a failed regulator_disable(),
so log the error, disable the remaining regulator and always mark the
bridge as powered off. The next power on goes through the whole sequence
then.

Fixes: 6aa192698089 ("drm/bridge: Add Analogix anx6345 support")
Signed-off-by: Vasily Khoruzhick <anarsoul@gmail.com>
---
 drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
index d89c5d4cb354..4483e2da01c3 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
@@ -418,21 +418,23 @@ static void anx6345_poweroff(struct anx6345 *anx6345)
 	if (anx6345->panel)
 		drm_panel_unprepare(anx6345->panel);
 
+	/*
+	 * There is no way to recover from a failed regulator_disable(), so
+	 * carry on and mark the bridge as powered off. The reset is asserted
+	 * and the panel is off at this point, so the next power on has to go
+	 * through the whole sequence anyway.
+	 */
 	err = regulator_disable(anx6345->dvdd25);
-	if (err) {
+	if (err)
 		DRM_ERROR("Failed to disable dvdd25 regulator: %d\n",
 			  err);
-		return;
-	}
 
 	usleep_range(5000, 10000);
 
 	err = regulator_disable(anx6345->dvdd12);
-	if (err) {
+	if (err)
 		DRM_ERROR("Failed to disable dvdd12 regulator: %d\n",
 			  err);
-		return;
-	}
 
 	usleep_range(1000, 2000);
 
-- 
2.56.1

