Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD569606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fefwvRcx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4965110F79F;
	Tue, 29 Dec 2026 16:18:49 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3759210F79F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:18:25 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so46162095e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798561104; x=1799165904;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3UpdOLg2TQI4th3bBo1Ug7PRW6dGuiF+UbyOuImk87c=;
 b=fefwvRcxjIti1LVuuHICO1s9REb7+sWFzclxSjMUMIT6/+q6TP1SOk7HuFJh50Eseh
 s9NEyBG5ZjADwpRbDvkHy0HjDuZWoPoryuBozkeDiEugxwMg5+SlhhIIVy6TVAWWVFMY
 TFURX7CAmEs8sXUnzzSfUJZ25bR6fUGir2KhA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798561104; x=1799165904;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3UpdOLg2TQI4th3bBo1Ug7PRW6dGuiF+UbyOuImk87c=;
 b=R5TGwKeER2F10VFBWdQSAnOy6I3lIptsbBvy9P+VshiDUOrjMXTOzNzp3utKYNzuwx
 WHAf5LxB3uy+yY/DP6Jp8IwLApn35X4+Eye2gffCiGBMAovR31CYyVLlDhSIBDFUm78p
 Sg7V1OXnAvDK+VNG1e0N4MYQbmepfHmOr35FCHJPo1hTeGRVqb2SAXq//Jf1K1v2KUIh
 7ik8ON7J/xDr7PUBQXpFH30ntreWyw5eAN0FY9HYeiqGrnjQc7WoBxv8BDEkb16gSxpq
 QIxEO4Z0hpNbbUtgAm5T64Z8yBATGQNw27Mv0uj/3pUj8F9yoFZzVRPB23UdNuymFLL0
 wUhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHwAr4eG6yRAWcACJA98vYARuwnIyVGfuDXh02HLT0MTskUpGAz5rA+svVk7nAujRlNAn4mPnC40/k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGJgxWco4SA455AJhIXhPNeAqHPtqY8HhfpCA9k6vVn1RYBckp8
 e6skL3foaeqrtf9yIOK4hdQqFbsicEWodZz3eXGCo0/mv8nzNhCh6UBa2XShTZRhaOc=
X-Gm-Gg: AZFdTZd7FYgL9mkLuH8WXjXbBpPdBJKI7UDP2bDvMkSX2FTwgzMIb0NLb7DWyt550rX
 TPn79xH3Ek2wZpMj+IYWojPY2gnIYrOAATLxc4ubkxU2+RrhY8fKXzbtAt+5pBkEGZP/vUu0SWj
 cHuxx+G8fiGr1k674ooszr5zYxEuA2DGc0PQ6fouSwHDacUMT4fjINduY9a2Y8t009/GbCjTa8U
 gr8oR2AgaGbaHpsCXGfGGyBTQQiapMvLelsvD44lkEBwcjHan/rwysi11D5XsIRQtl102vqThXQ
 xvlKDhOSNXBD2kUQv1iLr2LGm/fhhAbMdRrdIxW8fTSndzG2wXrO3fIWBlZcaE4MBZfYR3Dw4rI
 7ZepoDOceIihp5cklK6iAwCn1gQUPKyeYuoGq1btbdFIym6GvwwKYvvlNemez0N5oUDNXDMTqfO
 60/dbxO56h+pyULseDe2AT2uHpXXxOlkn0XkHq0x+GY+X09djMEswaCTOyOXY//Ic3MtqKgjlvW
 NNaDd7hBkYm4D/UCdJzKGjL2O5LbcETx289ZjKanqd2bPyF76C8bKWZdA1IJqCDAqLXJJPg4fFg
 vAHXbXzDGD4ddDnRJ5+s/QHwFve7ENd2PT57Df7zqAOO+vg4nfzTMJ250ZwAIsREBFKI16JWpfu
 zQ/O9XS973soQjn6FRpLpwR6d2yI5pYhgXW4rSAwDJAOSQpB8lLMvidcUSqSiIpbY7VhoIN1WQU
 7lRSj8kWDUooNgpADuuf+h9pOF+vQpCQBbbRgG+LlE7bRA
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id
 5b1f17b1804b1-4bdcf8cb7demr391508205e9.13.1798561103550; 
 Tue, 29 Dec 2026 08:18:23 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:18:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 6/6] drm/panel: synaptics-r63353: Support hw state
 readout
Date: Tue, 29 Dec 2026 17:18:02 +0100
Message-ID: <20261229161806.384921-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Take over a panel left enabled by the bootloader without turning it
off. The reset line is no longer asserted at probe, since that would
turn the panel off, but when the panel is powered on.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

(no changes since v3)

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Rebase on the fix of the reset GPIO polarity
- Request the reset GPIO deasserted at probe instead of as is
- Drop the check of the reset line from the hook

Changes in v2:
- Rename the hook to sro_enable_resources

 .../gpu/drm/panel/panel-synaptics-r63353.c    | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 4992bffb923c..2f5f0355053e 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -72,6 +72,8 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 	struct device *dev = &dsi->dev;
 	int ret;
 
+	gpiod_set_value(rpanel->reset_gpio, 1);
+
 	ret = regulator_enable(rpanel->avdd);
 	if (ret) {
 		dev_err(dev, "Failed to enable avdd regulator (%d)\n", ret);
@@ -188,6 +190,24 @@ static int r63353_panel_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
+static int r63353_panel_atomic_sro_enable_resources(struct drm_panel *panel)
+{
+	struct r63353_panel *rpanel = to_r63353_panel(panel);
+	int ret;
+
+	ret = regulator_enable(rpanel->avdd);
+	if (ret)
+		return ret;
+
+	ret = regulator_enable(rpanel->dvdd);
+	if (ret) {
+		regulator_disable(rpanel->avdd);
+		return ret;
+	}
+
+	return 0;
+}
+
 static const struct drm_display_mode sharp_ls068b3sx02_timing = {
 	.clock = 63861,
 	.hdisplay = 640,
@@ -228,6 +248,7 @@ static const struct drm_panel_funcs r63353_panel_funcs = {
 	.prepare = r63353_panel_prepare,
 	.unprepare = r63353_panel_unprepare,
 	.get_modes = r63353_panel_get_modes,
+	.atomic_sro_enable_resources = r63353_panel_atomic_sro_enable_resources,
 };
 
 static int r63353_panel_probe(struct mipi_dsi_device *dsi)
@@ -261,7 +282,7 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(panel->avdd))
 		return PTR_ERR(panel->avdd);
 
-	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
+	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
 	if (IS_ERR(panel->reset_gpio)) {
 		dev_err(dev, "failed to get RESET GPIO\n");
 		return PTR_ERR(panel->reset_gpio);
-- 
2.43.0

