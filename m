Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD09606A691
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UEF58GBX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E5F010E80E;
	Wed,  2 Dec 2026 10:39:24 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35BAF1120B5
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:39:18 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so65465915e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207957; x=1796812757;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5L4KSupTnbsZF58/S7ZTK7y6vtw9PX1HAhxTuhRHZH0=;
 b=UEF58GBXvAWd+YScd3/RW75jJ/vdqdQ59/2pUxGmsvyO71h75KKtHVYFDA6iImoVhU
 oSbtguj4bqIh/UFvPtXPGvRlYAMOFKOnNzyioOuJieNrzk5QXx9mf5hUl78YYvY0sSFU
 7VFijV/PxYciRp7JHg9b9Ou6q5vVDcDG2upw8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207957; x=1796812757;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5L4KSupTnbsZF58/S7ZTK7y6vtw9PX1HAhxTuhRHZH0=;
 b=OC8xgqVg3uyNeAtp14MDrw5wN/68Js0I29bnaQq/1ufOLMJ+oveMZhEFqLeXPY1IP8
 N/vruybtLOZSHg07fHK9UA0m9FDXN7JO/W9TTsxaEWaZnk4W29cvWGfIldKfpIumahkC
 fiCyf+dqBCVGcuDJpLdPG0ZeHsWRnPtr2UylrsYD7uVZOk+VlTEX6T2kRpF10TstdFff
 GbI8Qg/PmX2c/azIuJtB0NMQfT5hk82OWm0OCN+eTrFH/JVho6bP2KeDrLx7V81qh+wj
 20nZDeDWox8rP9CgTMMHBuWNKS+H4mqhoNap6VHc/wQ77chQctzHERQ4iWek3BBWs9UG
 mjww==
X-Forwarded-Encrypted: i=1;
 AL+hErHrxC48eN3wIWkLKHLsyiwxpPChJ/c2/8zbgl/kUOCg/xyF/OrRmAbLKWP2W9w2slZ31Tbb8hJekeE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/13TPl3P0uKRB/gnxEzn+o/hOfaelFI8QQ0fhkZtxQrCxGLc8W
 8D+5MS7ewybAc8Dm9mAhw0oa/fEKJdUpAyHhoJL+emQRb2cMZMpyVWZ0E6psVOx/oQs=
X-Gm-Gg: AZFdTZdsmNR+kDd5jzRj/yGG336T9Kdt8PssRAi/ORFy6ah3EZ0EhzHoAei9ZgOztUb
 rv6wytFk3r8KXc2KDiFYWba8v4NFQsInhVv3Nxjhu1vZGQfGU8ntEYa7hodJe8KjNaXf5i9XFuz
 wZB+KqyZF2Czdj8KlNSlPCS7sTOTOz1lb1wvZOaPB7bLn64yJjl9lpo1/vDUzmU3slutwO1vO2D
 PBv/VvJHCnX88owiSJPAwIJoqG8HyoSOmHUhDTF+pnMCW2e0y2cYenn3Bep0qktjZp4Jr0BeI82
 Nz1LeBRzzRpdlNOcKv1Uv8DcTOJcMwQHmnH1vm0A7g0SGHiZdnWujPW81lzNNhyaddIM2OZv0kk
 TR3l9svD/F5pM+KU3lVGkZymYYJx2oQYWvHN5RKTrWpsF7DUC06ESqzTtqBKmqvSuUE7M0Vclkm
 XHEmIpsClkZyB//UrbZygF+zZERHRoPJzcUC4OsTrBNqKZeI1SI83/mS3G2fKKzrw2k1w6IY6Mj
 z9wJPOHYwcpyrKcfinvq7wdFRE15lHvYJUvLkPpAc8+ygyAwMfLS/WB11959r8EUhJKabjnOoK3
 TioDwJTp1rTSPZ1Vg5VueGVKtOo28cZxIlxHPlDBanm/UUgCPuV35Ehh+VvdKb9vRzs6W1BwqUE
 cTksd1MvR9xXU3qsy2kuC
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bb88944bf5mr779290265e9.35.1796207956576; 
 Wed, 02 Dec 2026 02:39:16 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:39:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 6/6] drm/panel: synaptics-r63353: Support hw state
 readout
Date: Wed,  2 Dec 2026 11:38:54 +0100
Message-ID: <20261202103901.577431-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Changes in v2:
- Rename the hook to sro_enable_resources

 .../gpu/drm/panel/panel-synaptics-r63353.c    | 33 ++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index d7f2499c961e..7db770dee73d 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -72,6 +72,13 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 	struct device *dev = &dsi->dev;
 	int ret;
 
+	/* The bootloader may have left the panel out of reset */
+	ret = gpiod_direction_output(rpanel->reset_gpio, 0);
+	if (ret) {
+		dev_err(dev, "Failed to assert RESET GPIO (%d)\n", ret);
+		return ret;
+	}
+
 	ret = regulator_enable(rpanel->avdd);
 	if (ret) {
 		dev_err(dev, "Failed to enable avdd regulator (%d)\n", ret);
@@ -188,6 +195,28 @@ static int r63353_panel_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
+static int r63353_panel_sro_enable_resources(struct drm_panel *panel)
+{
+	struct r63353_panel *rpanel = to_r63353_panel(panel);
+	int ret;
+
+	/* A panel held in reset can't be displaying anything */
+	if (!gpiod_get_value_cansleep(rpanel->reset_gpio))
+		return -ENODEV;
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
@@ -228,6 +257,7 @@ static const struct drm_panel_funcs r63353_panel_funcs = {
 	.prepare = r63353_panel_prepare,
 	.unprepare = r63353_panel_unprepare,
 	.get_modes = r63353_panel_get_modes,
+	.sro_enable_resources = r63353_panel_sro_enable_resources,
 };
 
 static int r63353_panel_probe(struct mipi_dsi_device *dsi)
@@ -261,7 +291,8 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(panel->avdd))
 		return PTR_ERR(panel->avdd);
 
-	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	/* The line is driven when the panel is powered on */
+	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(panel->reset_gpio)) {
 		dev_err(dev, "failed to get RESET GPIO\n");
 		return PTR_ERR(panel->reset_gpio);
-- 
2.43.0

