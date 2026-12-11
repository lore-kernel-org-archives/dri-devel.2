Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E04606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Q1ziSeyc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BCAA10E993;
	Fri, 11 Dec 2026 13:57:17 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED81610E9BC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:57:07 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo480235f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796997426; x=1797602226;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
 b=Q1ziSeycVhq01KJ385dy4u572p6ftYsNyjdijg59gxGJ29jRVNYVjjAfuqTrc4XOL9
 Jvt45Nkt5k92uMWd5Wt3qtZ4nuBmAjS5R/iBmtGrO3K5tYcLA236mKpi7Q79tEKKymQP
 sJ91Vp4aHxY39TJMZUk4I2mXnqya6Tv+q31U0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997426; x=1797602226;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
 b=SRbS5eeFYggk9oGZwLRe9s9hCfYxvJQlQD9dFWSOo37pb+swUs8UHKQUEn+80wSjzU
 /IaDjJkjPmQjr0jY5R3Gh0uhwz/Bq1kyYHYfmUVVn4oqFCd95jDXHmbu0XRSj2/0ogam
 h/yTukoITkGnPOaK3T8/2TrZUzXXSIGvlho+dfS3KEPKSGOOlUoEI4sR+zppKKC34UYh
 Ekfu1I8MHAuJz4/A6G8/SL64GWnoerf5Dij0jEft3Sq1Oe6QgCxoeYIlzYjmqtaUqe8l
 ZbrOTbD8yRdGcPGWosfe/zcJSLrLSMiOuwlufbpsLSlPhUjTxesaj9INEW7NdDYKjW/m
 FTgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGP9mf50rY3zA1CQGhNWbxUVRZ+sP49WxpcNLMjAnaWXGMldX3YFEbYXL/3f+02+mb4pF3AoKa6lDw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHK8mQ7RQV/f2F7E4KOkRUFHdebPkG1GOau2EXtFcdzUEhU5a4R
 ip4motP2pYUDZvoICGPp+4bHEQ43VweffPKQxR63Y8+dLJEHi2+oM/u1vAaYoB4+JcY=
X-Gm-Gg: AZFdTZcujAs57mn1Br4b42mp6YLQFYTA+1xh4YBvkdKQf6Rznpe/WkbIzT1RiRKt4D5
 yMrUHbK4pq0UcTfDfVlkcka55+n4V51td2OxfOUC3XqjlmpJiWV3CWiFHU4HP55LYbv9YCWn5fh
 Y4jNHk4wqfwtlF7WsGwTEQFabj0sBpXRcU3tJJ1anjKB4N6ztFXiJ9Qa1Vj69zpyY8+jJVzLyMv
 wbnKcj6Ib7k2Vj1d/KtBcRzwNdT7MN6FXpyzVSWsidGblIwbFAuwODRIs97pBA0W27fhGvE/pGy
 Qt92e4bavssiEywQcflP+mu0l6rtr1feoJ03ijxxLO13Uv+vETiddxhY7iPYTq85RVpoO8Yo5qF
 I1eWawkmilUFGQ1/QfhG4eHuzeRlND9ah3zav+4acPNTHjH82sKuRI8IZR32rhUvI3ovqTF+z5w
 8BD1+9RTE/ufbvOYrU2yqi3IUjlZvA431E3CRQKy2lIWURuVLzh3fxBDaX6c+D/nmSrbdpxkwGX
 WfNRpedIQPZBUw9sSuHFYtUzUtJVAxr8bLG5Z9PARlqpW931/SD2UP8fqxDQ5bttT74t3sujisd
 BFvTnZqYy661JWfIDgaknPJlezL4HiOiD9oKKW4zCxnMAD3sFcGsolbWrgWo1TRRNo4rT+LA4la
 5HA0jiYYyl3h/mGbYei6NgGGQek94vvtcqNtAuNauI93j/9G1usVvzjBBsxaOw/iHHzrOvLKymI
 D8614OAh+XQ0U8vb2N0UfpYiIoFA==
X-Received: by 2002:a05:6000:2912:b0:4a4:da59:aa60 with SMTP id
 ffacd0b85a97d-4e3967353d5mr3352735f8f.3.1796997426294; 
 Fri, 11 Dec 2026 05:57:06 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:57:05 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Bartosz Golaszewski <brgl@kernel.org>, David Airlie <airlied@gmail.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO
 polarity
Date: Fri, 11 Dec 2026 14:56:53 +0100
Message-ID: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

Invert the values, so that 1 asserts the reset, and add a polarity
quirk to gpiolib-of for the existing device trees.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Add the polarity quirk for the existing device trees

 drivers/gpio/gpiolib-of.c                      | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 8 ++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index f36e4b171fa7..77d0bb08ddea 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -248,6 +248,14 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
 		 * compatible.
 		 */
 		{ "sdw10217201000",	"powerdown-gpios", false },
+#endif
+#if IS_ENABLED(CONFIG_DRM_PANEL_SYNAPTICS_R63353)
+		/*
+		 * The reset line of the Sharp LS068B3SX02 panel is active
+		 * low, but the DTS of the BSH SMM S2 boards incorrectly
+		 * specified it as active high.
+		 */
+		{ "sharp,ls068b3sx02",	"reset-gpios",	false },
 #endif
 	};
 	unsigned int i;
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

