Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE7D606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iaNz5FIW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0238310E59B;
	Thu, 17 Dec 2026 14:22:12 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95E0410E59B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:22:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 655031A1AFA;
 Thu, 17 Dec 2026 14:22:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 321C2604ED;
 Thu, 17 Dec 2026 14:22:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 40663103C1167; Thu, 17 Dec 2026 15:21:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797517317; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=/7HmYJlWmbuOTGlEgvcRpkv+TnlR8uh2DOgOilFwhX8=;
 b=iaNz5FIWcgDJYmYgzfQTW5gDpXq7n/MqLHREDKVL4scNYOdWqp5IjFmFENsAK3+QaBatw8
 rlve1OevAAAGWQqxLP18IOX7qOnnqIJQMroJnmrQYa0O7xxyxh0PjUAJ1ErGVqV3xfxFuF
 p5NLhU3/qaQ3JGdDwUyFaaWWMzkVQYVSHoSebK5hACiLttVhaKROGaP17YVXoOU1MqjS/L
 gzC1/LD3cRCChAsNAyDIlP+YcR6eQ/UEN5jvUvy4xH/R1nCo1TAWKsjoOlOSage38H2adn
 Efn3fAwIAOVHTz+TnAw2Z0Qpl7tYjyyTb3M/hqy/Y6MafmJgpy3amCyjek8sZg==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:21 +0100
Subject: [PATCH 02/23] drm/bridge: anx7625: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-2-ef065e26b301@bootlin.com>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, Liu Ying <victor.liu@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Manikandan Muralidharan <manikandan.m@microchip.com>, 
 Dharma Balasubiramani <dharma.b@microchip.com>, 
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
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

devm_drm_of_get_bridge() is deprecated and does not get a reference to the
returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
returned bridge is put by using bridge.next_bridge.

This allows to remove the @panel_bridge field, whose name is obsolete
because the panel bridge abstraction is now gone.

Adapt the anx7625_parse_dt_panel() parameters to the fact that the @bridge
field is in struct anx7625_data, not struct anx7625_platform_data like the
old @panel_bridge field was.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 34 ++++++++++++++++---------------
 drivers/gpu/drm/bridge/analogix/anx7625.h |  1 -
 2 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index e9b33e2d7264..685785e0747d 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -1683,7 +1683,7 @@ static int _anx7625_hpd_polling(struct anx7625_data *ctx,
 
 	anx7625_start_dp_work(ctx);
 
-	if (!ctx->pdata.panel_bridge && ctx->bridge_attached)
+	if (!ctx->bridge.next_bridge && ctx->bridge_attached)
 		drm_helper_hpd_irq_event(ctx->bridge.dev);
 
 	return 0;
@@ -1887,21 +1887,22 @@ static int anx7625_parse_dt(struct device *dev,
 }
 
 static int anx7625_parse_dt_panel(struct device *dev,
-				  struct anx7625_platform_data *pdata)
+				  struct anx7625_data *ctx)
 {
 	struct device_node *np = dev->of_node;
+	struct drm_bridge *next_bridge;
 
-	pdata->panel_bridge = devm_drm_of_get_bridge(dev, np, 1, 0);
-	if (IS_ERR(pdata->panel_bridge)) {
-		if (PTR_ERR(pdata->panel_bridge) == -ENODEV) {
-			pdata->panel_bridge = NULL;
+	next_bridge = of_drm_get_bridge_by_endpoint(np, 1, 0);
+	if (IS_ERR(next_bridge)) {
+		if (PTR_ERR(next_bridge) == -ENODEV)
 			return 0;
-		}
 
-		return PTR_ERR(pdata->panel_bridge);
+		return PTR_ERR(next_bridge);
 	}
 
-	DRM_DEV_DEBUG_DRIVER(dev, "get panel node.\n");
+	ctx->bridge.next_bridge = next_bridge;
+
+	DRM_DEV_DEBUG_DRIVER(dev, "get next bridge.\n");
 
 	return 0;
 }
@@ -2337,9 +2338,9 @@ static int anx7625_bridge_attach(struct drm_bridge *bridge,
 		return err;
 	}
 
-	if (ctx->pdata.panel_bridge) {
+	if (ctx->bridge.next_bridge) {
 		err = drm_bridge_attach(encoder,
-					ctx->pdata.panel_bridge,
+					ctx->bridge.next_bridge,
 					&ctx->bridge, flags);
 		if (err)
 			return err;
@@ -2438,7 +2439,7 @@ static bool anx7625_bridge_mode_fixup(struct drm_bridge *bridge,
 	DRM_DEV_DEBUG_DRIVER(dev, "drm mode fixup set\n");
 
 	/* No need fixup for external monitor */
-	if (!ctx->pdata.panel_bridge)
+	if (!ctx->bridge.next_bridge)
 		return true;
 
 	hsync = mode->hsync_end - mode->hsync_start;
@@ -2736,7 +2737,7 @@ static int __maybe_unused anx7625_runtime_pm_suspend(struct device *dev)
 	mutex_lock(&ctx->lock);
 
 	anx7625_stop_dp_work(ctx);
-	if (!ctx->pdata.panel_bridge)
+	if (!ctx->bridge.next_bridge)
 		anx7625_remove_edid(ctx);
 	anx7625_power_standby(ctx);
 
@@ -2774,6 +2775,7 @@ static void anx7625_unlink_bridge(void *data)
 
 	drm_bridge_remove(&platform->bridge);
 	platform->bridge_registered = false;
+	drm_bridge_clear_and_put(&platform->bridge.next_bridge);
 }
 
 static int anx7625_link_bridge(struct drm_dp_aux *aux)
@@ -2787,7 +2789,7 @@ static int anx7625_link_bridge(struct drm_dp_aux *aux)
 		return 0;
 	}
 
-	ret = anx7625_parse_dt_panel(dev, &platform->pdata);
+	ret = anx7625_parse_dt_panel(dev, platform);
 	if (ret) {
 		DRM_DEV_ERROR(dev, "fail to parse DT for panel : %d\n", ret);
 		return ret;
@@ -2797,9 +2799,9 @@ static int anx7625_link_bridge(struct drm_dp_aux *aux)
 	platform->bridge.ops = 0;
 	if (!anx7625_of_panel_on_aux_bus(dev))
 		platform->bridge.ops |= DRM_BRIDGE_OP_EDID;
-	if (!platform->pdata.panel_bridge || !anx7625_of_panel_on_aux_bus(dev))
+	if (!platform->bridge.next_bridge || !anx7625_of_panel_on_aux_bus(dev))
 		platform->bridge.ops |= DRM_BRIDGE_OP_HPD | DRM_BRIDGE_OP_DETECT;
-	platform->bridge.type = platform->pdata.panel_bridge ?
+	platform->bridge.type = platform->bridge.next_bridge ?
 				    DRM_MODE_CONNECTOR_eDP :
 				    DRM_MODE_CONNECTOR_DisplayPort;
 	platform->bridge.support_hdcp = true;
diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.h b/drivers/gpu/drm/bridge/analogix/anx7625.h
index f2f2f882e1dc..f3c82cf87b6e 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.h
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.h
@@ -439,7 +439,6 @@ struct anx7625_platform_data {
 	struct gpio_desc *gpio_p_on;
 	struct gpio_desc *gpio_reset;
 	struct regulator_bulk_data supplies[3];
-	struct drm_bridge *panel_bridge;
 	int intp_irq;
 	int is_dpi;
 	int mipi_lanes;

-- 
2.56.1

