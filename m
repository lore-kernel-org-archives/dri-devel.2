Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545E4606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=na5/QhHb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A26C10F7CB;
	Tue, 29 Dec 2026 16:18:33 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0791D10F7CB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:18:18 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso56221675e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798561096; x=1799165896;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
 b=na5/QhHbNXK9is5YVbBOFOqcDNeQUi4VESl+ogQaTU2OSeyb6s8xKyx3PFzJcGOHxA
 0T9FLsqSvHK3FTrKmqkwhgyCRRRj7Dx0mgO5irFlXs7Z+D8iHIbMG+3pJyITqH71SCvm
 9MV1KnmgSs+Bay9w1JKfUX3LvQUQQh5T0SokI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798561096; x=1799165896;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
 b=vOC1SdcomjKFNcXt75qugLQMf44KlX/2xsqPB43xMr5trVMhDfhBhGf9GC3uxiqbhp
 9KTRf1o1eNoMGglpij7tuqCAapp2JEScTzJK3IngXBfHAJfsikCpXJ0DdbKYUMxc3J2p
 GwZhL0WkmVg7IvTipx1I+9zpvIHpetWTzRpMZZDWpIiSLonsrj+PQ9JfF5Qja2FjDg1M
 J3NcHbo5qNDoBlTK+6bjFQ4je9gH0lPI6e1xZz0OAwPtVrWVikIQcyeaFyqJKZr8sL0y
 AzfZRgdlPagDS4C+9mekC9rbF2kshA9VIH2fg3g6dYnmakJTKRKl3mMMr6yWfLyerPzA
 d3xg==
X-Forwarded-Encrypted: i=1;
 AL+hErGge7JH63xmQTlqyZe/aEhMSE16huGhyJBbkNZTNCNmBJPfSMCjlpzq1pVSVzgsnZRMGgVKVS9TYtg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhugMM5ix6OuOx4xT3FFHBr3BWgLSMEmHgKFV+kRHJlEhJgQDU
 fTx+kKIwcrrS9ZFsLRtfWgSI+hGzy0XWARi4nJi3f8tiViYP5CrhFh83QyxkoongIPE=
X-Gm-Gg: AZFdTZdSy3hHlbW390lvKiC5fFox9yEUW+gO8P97hguzpy1dcrIghB+jhHZTomupHvi
 Sotnj+uQPkosfQ0Xoohqxla3LJdWTqo+mHh6u9a/1z0qKCuLxzC+LhWPB3QvYak1clhp1i0bh1C
 WHBK32H+kSEI05qCMEqKTVAedUJgaE0i+yAWgvBDWEI6IvaVnbi/Xiq445g2DxCACTOg5xXdmJJ
 p4mxX3Oa0o0rGOrErTXlrztT9re2ybrz7jjABd2yA3YOlY1y7eSQ6aLePUi14NMqu6icTht9re2
 jpyp6x0RYj7xTINaHF39EstxwlAUQHlZk3iphubSa3HfnhWBAhvVgxYcjomthvRIa4lu5WxfX9C
 MV1EYt+BqcPBrgjizcDHhclraRKIdqMA0U3ShMj0lfyjaQ9WZQ0dLrP+OIGAxYuerb+FfMfTeAm
 cs7bfz0LyQSji+enNNoBMZXU72XVB7ayAwvF5ywmexsvJj91buuRKtv/eLtXITb70u5jFLKbxc9
 27Pi/GyM6dvkCMP3hElClXsXO0uMi6Fb1leLZuyqJc+ajZceHNQ1C9AJEFX0M7w4Jp+BNcVzWHC
 bnZHYSXDWIQIgyKtcnkCpWzqEx/4fUV5173tomuu49N9m707aOIOCyVKCetSUUp5QfEHUSqdyT6
 hvB2c36xU4BpNvNQbx3ThMPXTTcE5YPNStgXMgiqcqw56TGwDNJ/uokoRPBl57JAptD4yJHU8oW
 Hgle/FdVy3MmdLSD8L33KsazK3G3XAArSiLnPJWIdwcAXzVw==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id
 5b1f17b1804b1-4bdcf8d6685mr391971865e9.23.1798561096410; 
 Tue, 29 Dec 2026 08:18:16 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:18:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>,
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 2/6] drm/mxsfb: Use the bridge connector
Date: Tue, 29 Dec 2026 17:17:58 +0100
Message-ID: <20261229161806.384921-3-dario.binacchi@amarulasolutions.com>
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

The state readout of a connector is implemented by the bridge
connector helper. Use it, as the LCDIF driver already does, in place
of the connector each bridge creates on its own.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>


---
From reading the code, all the bridges connected to this driver in the
in-tree DTs handle DRM_BRIDGE_ATTACH_NO_CONNECTOR. Only samsung-dsim
with a panel was tested.

Changes in v4:
- Update the note on the bridges used with this driver

 drivers/gpu/drm/mxsfb/Kconfig     |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_drv.c | 20 ++++++++++----------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/Kconfig b/drivers/gpu/drm/mxsfb/Kconfig
index 31db7a824a93..78e983b71ec0 100644
--- a/drivers/gpu/drm/mxsfb/Kconfig
+++ b/drivers/gpu/drm/mxsfb/Kconfig
@@ -15,6 +15,8 @@ config DRM_MXSFB
 	select DRM_GEM_DMA_HELPER
 	select DRM_PANEL
 	select DRM_PANEL_BRIDGE
+	select DRM_DISPLAY_HELPER
+	select DRM_BRIDGE_CONNECTOR
 	help
 	  Choose this option if you have an LCDIF or eLCDIF LCD controller.
 	  Those devices are found in various i.MX SoC (including i.MX23,
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 30eefcc5cfdd..43d5590b1829 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -23,6 +23,7 @@
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -118,7 +119,7 @@ static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
 static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 {
 	struct drm_device *drm = mxsfb->drm;
-	struct drm_connector_list_iter iter;
+	struct drm_connector *connector;
 	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	int ret;
@@ -138,19 +139,18 @@ static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 	if (!bridge)
 		return -ENODEV;
 
-	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL, 0);
+	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret)
 		return dev_err_probe(drm->dev, ret, "Failed to attach bridge\n");
 
-	mxsfb->bridge = bridge;
+	connector = drm_bridge_connector_init(drm, &mxsfb->encoder);
+	if (IS_ERR(connector))
+		return dev_err_probe(drm->dev, PTR_ERR(connector),
+				     "Failed to init bridge connector\n");
 
-	/*
-	 * Get hold of the connector. This is a bit of a hack, until the bridge
-	 * API gives us bus flags and formats.
-	 */
-	drm_connector_list_iter_begin(drm, &iter);
-	mxsfb->connector = drm_connector_list_iter_next(&iter);
-	drm_connector_list_iter_end(&iter);
+	mxsfb->bridge = bridge;
+	mxsfb->connector = connector;
 
 	return 0;
 }
-- 
2.43.0

