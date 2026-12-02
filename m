Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9812606A339
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GCrwWLbk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 290AA1120BD;
	Wed,  2 Dec 2026 10:39:20 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 381F910E8DB
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:39:13 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a358881793so6854562f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207952; x=1796812752;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
 b=GCrwWLbk6wqx5KhD6VpYs/Uu2wWw9tBaBo/60fPNCOP9KGfKbKCxDGe+MZdtCNHv/R
 FXzQ5fN+by2+DPVpOx6/pEHH5xpY1hzEGZoBtkUvgf6mnJm9EIr//j7adpHGyNnuT+mt
 lO8x8g2LFfrH1/KQ82Z2k6bnGjECZRlOvievM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207952; x=1796812752;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
 b=RGEWg/HBvlqxT2Kzw6SQ3WUOefYy+L1bnn/Hlmr2CeVO851Lj4C7El8cvDOP0ifeWE
 EO9ljg3ZV+Tp0SHUw0Vqh1V8pv65M27aZ/YquEazyXp+p9hqRLjhLoC7S1nGwjVZxJjr
 8O5BEdCY6zCFUxQEHYMRSz5qHUTzWT81yKsAdEUFNt1uZqXv54iOCH8ilAr5DNIvLDB3
 ZJGJkmlSRziHR7IhzkmDhUC33fP+a2NyTthM8mXjpuz4gebZMcWDHg3OIh3gnH2Waxbz
 jMc5U+UNIPczHqnBKgaJAnXx/CvodmJD/4WYg1kkoNvqEVz9XWXzCyvw0VoUpptBe7iS
 aWMw==
X-Forwarded-Encrypted: i=1;
 AL+hErENynl3VQ5/+Gy3cDmaWOjuwZMN5yuXN/hq2AuYdiCIOYh8Gt7Lh7v59HJpt6dLUfQcEEU8/DXa1X0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/1RuzP4dS/qgb1RhtOm0x2IaCaVRw0RbKALTZcX6Q4lSQTaPlB
 6Sp4N4N9izfE/ettJ5W52pvJR0c/9F+rnTFWA60lhi2/1psyb1dOJ9Ef6ZxVrWYl1Rw=
X-Gm-Gg: AZFdTZe3I1ElKvjuejgNIqyvlX6Ik6OK1fe1KWVGtpgydU2+IW0Co85BSfTGToTo9dQ
 OH+y9RuCZbGzgv3rfZhgk0oIKgcIN8ibxdPIYjY5XnWAWQvPGihRlW20vLBaj3OId/GSKsb5s0a
 u7ljlLbpFUFn1jTDEgRgSP0375z6C+myV1zRqN0JYx4hB8MZ5tp9sBgpzvx1hQf076TAedPf7t3
 /66D1Y/LTC551DoLq27LrHUeGXHau9PkkKTqG6HiTRRWCqTzZbnatomo7j6s5AsxQmZQjkHN+TY
 p5sNXDIemKoeTcN0kf+DellP5dnKQ6/9kkZJ61G2c4ITFpnzp6SKkbR2QFv4m1vs8/LT2tbZ2o+
 ySaTbMrm95zfWFTpaHBaF6P0tSNKxY9bK/gTsIr4bu+dTka0vGoyU5II9ZVr7k0xdWLsn3yjrxD
 QpzRvGI3F0zKWX5tLhTRLhwJn52QvgQV/QxSqmP6ddmgvECqwez9QeSYFGb3JjMS0K7Yr0vdFXw
 uY946YS0kFlajibXqvy8Z31i67Kpo8LXdHslPYQIqo4Wb35F0kggr2e3xNywh5K9AIeCsKBRmC9
 3F+DT8e/siZqPWBr8KOxToUb283CpWZshCTv0dKdV6pdLO5pcdKZxB9+Tt4p+ti98BYTmtYzutd
 AFmhf9c1Et4Wn9Zhs5OjY
X-Received: by 2002:a05:6000:18ab:b0:488:7787:469d with SMTP id
 ffacd0b85a97d-4abb47b24dcmr76182671f8f.25.1796207951573; 
 Wed, 02 Dec 2026 02:39:11 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:39:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>,
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Wed,  2 Dec 2026 11:38:51 +0100
Message-ID: <20261202103901.577431-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware state can't be read out, a controller left running
by the bootloader is reprogrammed while running on the first enable.
Stop it in the hw_reset hook.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/gpu/drm/mxsfb/mxsfb_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 33 ++++++++++++++++++++++++++++++-
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 43d5590b1829..f0d4739f860f 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -31,6 +31,7 @@
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_panel.h>
@@ -110,6 +111,7 @@ static const struct drm_mode_config_funcs mxsfb_mode_config_funcs = {
 	.fb_create		= mxsfb_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..96cd80c6e76c 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -35,6 +35,18 @@
 /* 1 second delay should be plenty of time for block reset */
 #define RESET_TIMEOUT		1000000
 
+static void mxsfb_hw_get(struct mxsfb_drm_private *mxsfb)
+{
+	pm_runtime_get_sync(mxsfb->drm->dev);
+	mxsfb_enable_axi_clk(mxsfb);
+}
+
+static void mxsfb_hw_put(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_disable_axi_clk(mxsfb);
+	pm_runtime_put_sync(mxsfb->drm->dev);
+}
+
 /* -----------------------------------------------------------------------------
  * CRTC
  */
@@ -205,7 +217,7 @@ static void mxsfb_enable_controller(struct mxsfb_drm_private *mxsfb)
 	writel(CTRL_RUN, mxsfb->base + LCDC_CTRL + REG_SET);
 }
 
-static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+static void mxsfb_stop_controller(struct mxsfb_drm_private *mxsfb)
 {
 	u32 reg;
 
@@ -221,6 +233,11 @@ static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
 	reg = readl(mxsfb->base + LCDC_VDCTRL4);
 	reg &= ~VDCTRL4_SYNC_SIGNALS_ON;
 	writel(reg, mxsfb->base + LCDC_VDCTRL4);
+}
+
+static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_stop_controller(mxsfb);
 
 	clk_disable_unprepare(mxsfb->clk);
 	if (mxsfb->clk_disp_axi)
@@ -433,6 +450,19 @@ static void mxsfb_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void mxsfb_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
+
+	mxsfb_hw_get(mxsfb);
+
+	/* The bootloader may have left the controller running */
+	if (readl(mxsfb->base + LCDC_CTRL) & CTRL_RUN)
+		mxsfb_stop_controller(mxsfb);
+
+	mxsfb_hw_put(mxsfb);
+}
+
 static int mxsfb_crtc_enable_vblank(struct drm_crtc *crtc)
 {
 	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
@@ -493,6 +523,7 @@ static const struct drm_crtc_helper_funcs mxsfb_crtc_helper_funcs = {
 	.atomic_flush = mxsfb_crtc_atomic_flush,
 	.atomic_enable = mxsfb_crtc_atomic_enable,
 	.atomic_disable = mxsfb_crtc_atomic_disable,
+	.hw_reset = mxsfb_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs mxsfb_crtc_funcs = {
-- 
2.43.0

