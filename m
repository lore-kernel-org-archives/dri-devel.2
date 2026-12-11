Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8DE606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Q087ZExz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C1921132FC;
	Fri, 11 Dec 2026 10:16:43 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 870AD1132FA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:16:35 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso4622985e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796984194; x=1797588994;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LN1RjoZs/YMjhzE7qZ5F90G1UuNdQ6ABBBp0S0rBWZc=;
 b=Q087ZExzVdgCdWN1dfzGaG3axPkTLQuZrqvvKBU7cG/NvKUdAR1m6Qk2leTzjYAhWR
 pBngOd8yPITZPWObBOr0J1m1Xtl7QgogtcjTWtwd0xGrLjMgRLj42nAobsqXJ58T4wCA
 LJxR8koB6x0QbTRhu0m+Jg5FP8vm0VQnG/6eA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984194; x=1797588994;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LN1RjoZs/YMjhzE7qZ5F90G1UuNdQ6ABBBp0S0rBWZc=;
 b=hnBf6aDx0x3ptRFg6/ZM+WXWW5f96Mc8QSpJVF5OIdJVYxTi79JvuXxq9CTcNzM8lq
 oH/o/GNomiUhZtASz+jL8gSc8iOuUhqSDAAUpH/CmLqrjUOKCy3NInHRZckUcvKZHiuc
 aAgZMp9mx8oALf4jQQYhEYe+v4hh/A5Y0SyNFQz26Zjw/TiLKlPkHXbp4qGnwHsoawO0
 O/a+hTJluSAjA3v+aL5BhbZd8tk3XMk2e2N+VnShw3VmI1Ff5Yd70vZINh4BdB4j+Nuk
 Ug/7/WbPcLkEGFMXQmrIoYJdxwzLgiL8DeGuPNfx+JlL2GzE16vv7zMs9cRVONYk+rAy
 DnoA==
X-Forwarded-Encrypted: i=1;
 AL+hErEh9iScMFi2RhzQjqkr51yGOo50R94fnT9h9uQFZUEEuN4jKiiZioJ/ayhN4TNAkx+8SIbj53H8i48=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8gX+0vNPpVLV22GQu+ZGAuD/0nsQBFW2lOS4b9PpU9jhp7brUp
 uY/brsQrbBuu9BdDSz3YvAciFxYKrae6rgThqHK3IWqRle1ICMokdlXptAgTTWGPSLE=
X-Gm-Gg: AZFdTZeAOsJpz38oabp0QGyb+0EFziV1s8P3pMgR25KQ9yGoGoibcLn9Ao0qaKl1Quo
 1mOt3fjtZIorhPNS36nM5mPO/CcjOxagTpotFPE8mQhMTqXGHd5sSSyILFmwcWzAcy/hqqQxWci
 4kFUfLL6ETBkODgCRso1/o8UM7MlkwPQXyEQW1RiNtrGWbc7zwxO00cGZEsnHRA24ioSyu0+gdd
 5R5N6joTA08zawUP4iLAs1+0H3RMMMpxuXSisBJS90WOnBOdHttZSsfeWzpBqEUstEvmtOb3/lV
 Y5k7T6cjUNlpg32aZa/czz2PQrTQ5dd2OGqI9lsuvO5at3ms0gjD+U1lKsiIOveJKActxUwWLQc
 /MfPdkKOaGA1Mk4xdZmCV4t0wMFGAj33o2XDtj0f0svd0gKEZmX27KtqdEbdqVYB1oWjWTSLgnb
 bFr0che9DnkgtsaMfapyLHNUwcDXSmr4jJmd6evuTfoGxZgpEoLQBgDe9nr3i1GR0POsbwRo3Lc
 fNfULWQjVglBA4n8vO3Hrq2zBa8iuZqGIs9gT6asl22VQw17Ur3ogT7ijze8gxZ+kvzdgYJ2QI8
 44wscUIqYaPeQ9kryhFNLtu2W6YlzVaUBQd4N9lGxTo2wc2Lk4VotANIGHsrao8VERm9eDShK7g
 GKi2sbbf6cDqHd+K9M2R4F5BTmZCquCAaCExPRMHy8vAgURjgtw6nFiMXnC1ns+VNIoyIVCNVGw
 ==
X-Received: by 2002:a05:600c:6995:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bc27a450d9mr39668365e9.6.1796984194033; 
 Fri, 11 Dec 2026 02:16:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:16:33 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO polarity
Date: Fri, 11 Dec 2026 11:16:14 +0100
Message-ID: <20261211101618.1473593-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reset line of the panel is active low, but the driver sets the
GPIO to 0 to hold the panel in reset and to 1 to release it, so it
only works with a device tree that declares the line as active high.

Invert the values, so that 1 asserts the reset.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index d7f2499c961e..4992bffb923c 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -88,7 +88,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 	}
 
 	usleep_range(300000, 350000);
-	gpiod_set_value(rpanel->reset_gpio, 1);
+	gpiod_set_value(rpanel->reset_gpio, 0);
 	usleep_range(15000, 25000);
 
 	return 0;
@@ -96,7 +96,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 
 static int r63353_panel_power_off(struct r63353_panel *rpanel)
 {
-	gpiod_set_value(rpanel->reset_gpio, 0);
+	gpiod_set_value(rpanel->reset_gpio, 1);
 
 	/*
 	 * Sharp requires 300 ms after the reset and 300 ms more
@@ -138,7 +138,7 @@ static int r63353_panel_activate(struct r63353_panel *rpanel)
 	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
 	if (dsi_ctx.accum_err)
-		gpiod_set_value(rpanel->reset_gpio, 0);
+		gpiod_set_value(rpanel->reset_gpio, 1);
 
 	return dsi_ctx.accum_err;
 }
@@ -261,7 +261,7 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(panel->avdd))
 		return PTR_ERR(panel->avdd);
 
-	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(panel->reset_gpio)) {
 		dev_err(dev, "failed to get RESET GPIO\n");
 		return PTR_ERR(panel->reset_gpio);
-- 
2.43.0

