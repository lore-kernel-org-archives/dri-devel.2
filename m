Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A702606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OgvwC/Xf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 683C91130E9;
	Thu, 17 Dec 2026 14:23:47 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8FED1130E1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:23:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7B2D91A1AFB;
 Thu, 17 Dec 2026 14:23:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 46CF3604ED;
 Thu, 17 Dec 2026 14:23:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D58B8103C110D; Thu, 17 Dec 2026 15:23:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797517417; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=O+7CRQmMzCoXCWbqwa+6WlvsaNwYRMKj8uIYtN1coXY=;
 b=OgvwC/XfppAUpWINEegAGR1kBZ2jUj+WhS+p9PZawxmI/fgNjjHpSBiv05TOLVW/ArTvp8
 NeK6m9wuTdjK8Cl1KB0/eLaM7BAr0a9Wdx5z6Pi1QtRumto0i1SkevQaxtagZHxHb8kveE
 09lfXpBZI3gspHqLzVCOmld8CKY4jgkjx9OTr/lFF0LHOKcXwE2O9tT6A8ah2gJ2YPB7cK
 7rm1FMDUePOtWk+kSe+2Y+GT3bB92pTEbkSuL1WMkiB0V98P2iyaUbkktUdYjfPIgZKLzv
 pN25EPZfOelwI+X11WNWl6Fpe9fqhrDvkYe0xjp3ukpx88sIP/AY6Lg8Z+pzaA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:36 +0100
Subject: [PATCH 17/23] drm/bridge: parade-ps8640: replace "panel [bridge]"
 naming with "next bridge"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-17-ef065e26b301@bootlin.com>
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

The panel bridge abstraction is gone. Now panels are themsenves bridges,
and bridges just refer to the next bridge.

Adapt the naming.

Also fix a typo in a comment.

No functional changes, just renaming functions and updating comments.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/parade-ps8640.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/bridge/parade-ps8640.c b/drivers/gpu/drm/bridge/parade-ps8640.c
index 9e8948e24d95..35ee01c89315 100644
--- a/drivers/gpu/drm/bridge/parade-ps8640.c
+++ b/drivers/gpu/drm/bridge/parade-ps8640.c
@@ -616,7 +616,7 @@ static int ps8640_bridge_get_dsi_resources(struct device *dev, struct ps8640 *ps
 	return 0;
 }
 
-static void ps8640_unlink_panel(void *data)
+static void ps8640_unlink_next_bridge(void *data)
 {
 	struct ps8640 *ps_bridge = data;
 
@@ -628,7 +628,7 @@ static void ps8640_unlink_panel(void *data)
 	drm_bridge_clear_and_put(&ps_bridge->bridge.next_bridge);
 }
 
-static int ps8640_bridge_link_panel(struct drm_dp_aux *aux)
+static int ps8640_bridge_link_next_bridge(struct drm_dp_aux *aux)
 {
 	struct ps8640 *ps_bridge = aux_to_ps8640(aux);
 	struct device *dev = aux->dev;
@@ -639,9 +639,9 @@ static int ps8640_bridge_link_panel(struct drm_dp_aux *aux)
 	 * NOTE about returning -EPROBE_DEFER from this function: if we
 	 * return an error (most relevant to -EPROBE_DEFER) it will only
 	 * be passed out to ps8640_probe() if it called this directly (AKA the
-	 * panel isn't under the "aux-bus" node). That should be fine because
-	 * if the panel is under "aux-bus" it's guaranteed to have probed by
-	 * the time this function has been called.
+	 * next bridge isn't under the "aux-bus" node). That should be fine
+	 * because if the next bridge is under "aux-bus" it's guaranteed to
+	 * have probed by the time this function has been called.
 	 */
 
 	if (ps_bridge->bridge_registered) {
@@ -662,7 +662,7 @@ static int ps8640_bridge_link_panel(struct drm_dp_aux *aux)
 
 	ret = devm_mipi_dsi_attach(dev, ps_bridge->dsi);
 	if (ret)
-		ps8640_unlink_panel(ps_bridge);
+		ps8640_unlink_next_bridge(ps_bridge);
 
 	return ret;
 }
@@ -755,19 +755,19 @@ static int ps8640_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ret = devm_add_action_or_reset(dev, ps8640_unlink_panel, ps_bridge);
+	ret = devm_add_action_or_reset(dev, ps8640_unlink_next_bridge, ps_bridge);
 	if (ret)
 		return ret;
 
-	ret = devm_of_dp_aux_populate_bus(&ps_bridge->aux, ps8640_bridge_link_panel);
+	ret = devm_of_dp_aux_populate_bus(&ps_bridge->aux, ps8640_bridge_link_next_bridge);
 
 	/*
 	 * If devm_of_dp_aux_populate_bus() returns -ENODEV then it's up to
-	 * usa to call ps8640_bridge_link_panel() directly. NOTE: in this case
+	 * us to call ps8640_bridge_link_next_bridge() directly. NOTE: in this case
 	 * the function is allowed to -EPROBE_DEFER.
 	 */
 	if (ret == -ENODEV)
-		return ps8640_bridge_link_panel(&ps_bridge->aux);
+		return ps8640_bridge_link_next_bridge(&ps_bridge->aux);
 
 	return ret;
 }

-- 
2.56.1

