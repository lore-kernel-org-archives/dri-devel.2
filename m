Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D29606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=b8bwZTb/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53F8510F7D9;
	Tue, 29 Dec 2026 16:18:28 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4E4A10F79F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:18:19 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bf3936422aso14567485e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798561098; x=1799165898;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
 b=b8bwZTb/8lHwqL1Rvrjypv1nXG77rcUhg6xrs6U8pVlg6LUtVWIMdibJnKgPCGlGHY
 qBYBsRrRhgr38qoflAuDogoG7xmxD6aSyHCQRAHha9mkE57kGj3SE9Ja6E+K49HiG2fE
 bWqD1KE0Pt1xYaGrpnVOeAhZVnBf+yXplq/6A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798561098; x=1799165898;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
 b=1eXnEPGwvhCKK7Ge9R9sI+54HtR7AMgn0H81Auluurv8JChPwozerAQzQasOT0ZLi3
 232XrsC1tDDfBF967EL58Vuq29NxEsg9uUVGRFinHYcPU0nmqrQDIImYEo7SN9X0E9qA
 PBD9QowUG4nRiP/LDIpaR4S89km6I6hiOslQaJUNRGHnSdZOTkVqRhLsVK5oWnxBACM9
 x/Lj9FXDo+fIFzx1zExlJT95Wmep+Z81BS7+xOgU0wYjJrlUwV7GVCx24YflXpy7zOwn
 qxnDA3vNgplEcYBfCHyFyU+DW7VRsQKo+3+A5TEH6kAV+guJ1Ok8vXXAQJ6L3w2rUdj1
 XGsw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZTDpH5n+HEYCRWOZdy28bZMlrycUVZpadCbq8/t3xE1Z44FdfkCKypsHClLy7RbJ2eai8SWQc/fI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkJ8WSMLGcWeR8E2S5BMhqjHqOWFnfMFGTUj0jTbvL/72jfOrB
 X9rp2mdYImTGyOJGQ2b5lZs9x6LasvQVIWUSMBAKugvHTqxiiErZhXEY4udgsVpgJ1c=
X-Gm-Gg: AZFdTZeQR3lrNMk4wl33TZka84LFgEztHjrY6f6IzT9ryo6twim124dxIe0Fo1OTEZx
 6wXPr4uy29cAlEufyM8IMUU897JLLwyC8IwSiMmcgL8E2ZCTbk3rkafqcfqchNd9vv4dM0cATFF
 C+tB7Va3OkCs05y5S2IfkH0qrssDABxD03GgZSFlht0+3Gnp6UTBvejdCpA2G4FBpx9D3cE+iyb
 /T6BUTjC/Z1RyQ9+Vd+gywsMsmHnXrPpBAPmSQjKgXOeKSvvJL+eNczNAhTMZhgu2yEHcusRckX
 Yg5wIdzyWjpQoeSybAr5zbg46Y69d5ueb87pxF7QdGS07dv8Ff3VBW1GBoihuDtExYXVYA/5NWw
 k1RwFRd8l/hC26lnOfxzgGf7/bkEfv/pHwhUBc7B4K+1FpAZcAWLQLJ96Kj2xQTJtpJMic3F5XM
 amrnNT80T5nPZu140XcAxGUm+QaebIZaIpfSBK050qDq/P9tnu8e80zysoSBs8MlkfmoOZTgnDF
 FTj9/YI28zYDzhiKykAlLEgbXfkznFNhKHn4HvpPxicuZS+cu0yoGm6aDKFFn7qj4fC09QDqDCT
 IyUEdUYHQOgHWmqdYFnw3KAzommIhGdkRDbViDFlqU8fs5MxfuGA5K7FDu3QU7PWmHzedAzS6YI
 fRTJ+X0fR8KpUUbMKhRu5xD2ZjbuOf5yukwOG2tlxOJYjDwwCn4plStM5/ZXhYy2y0OT+uap+If
 o06Nqyjrx07g+uoFEBcG7C9MdwK+LxvwRa9WP8uGIqKGAP
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id
 5b1f17b1804b1-4bdd38b463dmr358812845e9.24.1798561098181; 
 Tue, 29 Dec 2026 08:18:18 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:18:17 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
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
Subject: [RFC PATCH v4 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:17:59 +0100
Message-ID: <20261229161806.384921-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

