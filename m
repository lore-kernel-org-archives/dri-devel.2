Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC85606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A08sXyM2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EEA4113458;
	Fri, 11 Dec 2026 14:36:10 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A716113450
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:35:51 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so703393f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796999750; x=1797604550;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uS7CJf+DUvfYJfXVAqRXz+P3LjuRN0L2H0o2z4XGoSY=;
 b=A08sXyM2HWKRCIO1kk9EHIjVdhVeX0d9yWxQtDO/sRn6ppvkGrJnWUw25LTkt8wurb
 G4S1zUcbxXSpp5vJkF6Ixj0TwEXsvJ8u4614gqjLKebVCep3joI+2qhCrkjlOox/K4gs
 m3YwBck2tkowzUatA2paVNM9gey9Bjh4fLyIk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999750; x=1797604550;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uS7CJf+DUvfYJfXVAqRXz+P3LjuRN0L2H0o2z4XGoSY=;
 b=emq/V7hR3NmZtddld0I9TBGkdLDmr0XoYoE6TkuFfSnZlWpDhy6FENI7uRS8GLH5wJ
 6rOiLG+nBfjnMFlLNydJiC4yVxE2yN8tjaznfX2Vz3YgYfRZufU1JpEg0A/M39uG3t4b
 /91YT7c8jJtQDl49mpg2lYybQaYAvjwmVn0qPWAjdTcN8vkJJiv1/TZHSa5l8TEMJP7k
 ts8agDcqa/gMFze7gCG7zifLZA5sshi3ogsndzw9kxBDLAdQKb9BLnWYHH3alD8TUFIo
 D5U7BagrFuLEAGy7R6F7DAT83FGOBK3DiniGaZigvlZLKmzxQPLGW7USnAo06o3bJBJo
 nekg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTe3cGVgCdu3jvzh8RwRhul1lVlT9NPRPqpISqrn1d0aZj8c7AFcyLko6CwbsqidhpCvn48w4qft0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHZIaKQGccNjHhSySr6gxMRg1y7xqdee7Hb8rL6x2BUQwWwlaeB
 X47GI204vbFR0ij2s6mZIlvd13U+PjXSn1YHlNIAs/crkcaHJGfAx6O5avYwTi0i7uw=
X-Gm-Gg: AZFdTZegu7oe48ZBxei4yY1ZE3qMbO88JNff+uRi/COcNRGuTGCoT8bYuBW8t4SNDxA
 chvvZNFo3tFlHChKcGXKSt/z5m2qG6HyaH5Pfg1FXwncVVK34Rh3bYwYjgP5ANTK4IrcsZiTUEh
 AssXqqQtZDJamqIfL4et9+J1IPmBSW8aoW+IbHDEl8iGLWxC/DsfBu0s52BLlvIANldu8UpFgty
 8+xmjv1ssXQ2qQu+S7YTpbHGWTb5sL574xQg8aZiaBXi6ZB1vGjg5BHlXOXMynn5mKPkD9cNjWJ
 GmsfzU5nwf08FnG29O7u1Kq8XGlzGG43SnaWTphIpqvmL+fn+t4lPZyla4A1zDsPRcvvWJvBowc
 UaX/DJ2cVLkgdBA9QBo64u/sUq6SMjPIIsSWctSn9zHimu3gW2BY+BGCyIqaa816J5mVhrWk3Sp
 IOdqt+9u9BrfCUGF5lRvuiGDODgfxKQ4iNXsFFToUke1m4xBGJYxN7Y7vrGiMsAWfTnM3CD/f6S
 vUdtWqqJE49FWz4zACwuWmOsHZlaNHuXHAAEM6GkP1UXTUcRsWLQddc7YB386HpTpUU4jo5vdzt
 rW03AToWnkurk8U48LHNj66vBh9LCgCs9YlOoQ/I1rXARcvMbAAWwxUTKkPAUsk9pLzhzqAH6LF
 66HlJ/T7gconukKLOl4aegCvdo+nwPh/U2PPOG6qWTLskr4b+DyBKhGmJwNrremEQ8hDGgeN7j/
 O5Bfdke/eHFwgTvb0drmlJ6QM4m++jFngDISaytGWt+N2qebdsPtA=
X-Received: by 2002:a05:6000:18a9:b0:48b:118e:7454 with SMTP id
 ffacd0b85a97d-4e33ed51a51mr5551104f8f.31.1796999749993; 
 Fri, 11 Dec 2026 06:35:49 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 06:35:49 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 6/6] drm/panel: synaptics-r63353: Support hw state
 readout
Date: Fri, 11 Dec 2026 15:35:11 +0100
Message-ID: <20261211143522.1625424-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

