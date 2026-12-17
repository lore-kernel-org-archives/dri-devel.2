Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B950606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zEG+117S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D1421130E4;
	Thu, 17 Dec 2026 14:23:35 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EDE51130E4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:23:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 216594E41A00;
 Thu, 17 Dec 2026 14:23:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E9DCB604ED;
 Thu, 17 Dec 2026 14:23:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8C637103C110D; Thu, 17 Dec 2026 15:23:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797517401; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=EJIDZyqxEABs7vkK/9IGJGo4wWDpk9gEUnMKU72PVwg=;
 b=zEG+117SS3YQoxiL6fN3C8aLTPprzZZHSG2SsnmuuPh78/8bxrxIiiKNaJwGTZRsu1jM5P
 KiavP7kFzMy8qP/2U9jamq98Pb+kJ77bDur9+qDWBfcszkz30Kcdi9RDn0PQT92scyRlIZ
 p/jqZvZPA/rc/+zV4pPhIA5CxINcBUNnznE0Nhyv15OYhGu57mAHX3kX97EjxHUIQOe/or
 lpuo9HsgchbvrVbob3nZhzF3abG9bw1TiWFbzXD9b+EgmXvgyfujUOgRXlGwMq641T4Prd
 Q1xrl2mxrMRiI0AgkYXlktSRpa8EfyO1tT1QSbFo63z9BMDbXpLtnl8djQ4A3A==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:34 +0100
Subject: [PATCH 15/23] drm/bridge: parade-ps8640: fix bridge relinking
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-15-ef065e26b301@bootlin.com>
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

When the DP AUX endpoint created, the DRM bridge is added and the DSI
device is attached to the DSI host. Under normal usage, these actions are
unwound on device remove, by devres actions.

However if the DP AUX endpoint is unbound and rebound (e.g. through sysfs
unbind/bind):

 - on unbind the bridge is not removed and the DSI device is not detached,
   so on final device removal the bridge will leak;
 - in rebind the bridge is added again, the DSI device is attached again
   and two instances of the bridge removal and DSI detach devm action are
   added

The devm_of_dp_aux_populate_bus() infrastructure has no provision to allow
user drivers to unwind when the DP AUX endpoint is removed. So fix this
issue by:

 - adding a flag to keep track of whether the DRM bridge was added
 - skipping re-registration on relink, based on the flag
 - add code to unwind:
   - explicitly when possible: error path in ps8640_bridge_link_panel
   - with a devm action when it is not possible: probe errors after a
     successful async call to ps8640_bridge_link_panel

These changes avoid leaks and duplicated devm actions, but do not make
relinking fully reliable: on reattach there is no check that the newly
attached AUX endpoint is still the same and has the same features. Given
the unbind/rebind use case is pretty theoretical, and fixing is would be
very complex, do not try fixing it all, and add a dev_err() if it happens,
to make users aware of the risk.

Fixes: 10e619f1f31c ("drm/bridge: parade-ps8640: Handle DP AUX more properly")
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

---

I stumbled upon this issue while working on the following patch converting
from the deprecated devm_drm_of_get_bridge() API, which would have made
this issue even worse. This is a minimal fix to avoid the worst
consequences. A full fix would probably involve changes in the
drm_dp_aux_bus.c framework, but it looks overkill and also risky as I have
no hardware to test on.
---
 drivers/gpu/drm/bridge/parade-ps8640.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/parade-ps8640.c b/drivers/gpu/drm/bridge/parade-ps8640.c
index 56b48f8feab6..9a3c235ededa 100644
--- a/drivers/gpu/drm/bridge/parade-ps8640.c
+++ b/drivers/gpu/drm/bridge/parade-ps8640.c
@@ -104,6 +104,7 @@ struct ps8640 {
 	struct gpio_desc *gpio_reset;
 	struct gpio_desc *gpio_powerdown;
 	struct device_link *link;
+	bool bridge_registered;
 	bool pre_enabled;
 	bool need_post_hpd_delay;
 	struct mutex aux_lock;
@@ -616,6 +617,18 @@ static int ps8640_bridge_get_dsi_resources(struct device *dev, struct ps8640 *ps
 	return 0;
 }
 
+static void ps8640_unlink_panel(void *data)
+{
+	struct ps8640 *ps_bridge = data;
+
+	if (!ps_bridge->bridge_registered)
+		return;
+
+	drm_bridge_remove(&ps_bridge->bridge);
+	ps_bridge->bridge_registered = false;
+	drm_bridge_clear_and_put(&ps_bridge->bridge.next_bridge);
+}
+
 static int ps8640_bridge_link_panel(struct drm_dp_aux *aux)
 {
 	struct ps8640 *ps_bridge = aux_to_ps8640(aux);
@@ -632,16 +645,24 @@ static int ps8640_bridge_link_panel(struct drm_dp_aux *aux)
 	 * the time this function has been called.
 	 */
 
+	if (ps_bridge->bridge_registered) {
+		dev_err(dev, "DP AUX endpoint relink is not reliable!\n");
+		return 0;
+	}
+
 	/* port@1 is ps8640 output port */
 	ps_bridge->panel_bridge = devm_drm_of_get_bridge(dev, np, 1, 0);
 	if (IS_ERR(ps_bridge->panel_bridge))
 		return PTR_ERR(ps_bridge->panel_bridge);
 
-	ret = devm_drm_bridge_add(dev, &ps_bridge->bridge);
+	drm_bridge_add(&ps_bridge->bridge);
+	ps_bridge->bridge_registered = true;
+
+	ret = devm_mipi_dsi_attach(dev, ps_bridge->dsi);
 	if (ret)
-		return ret;
+		ps8640_unlink_panel(ps_bridge);
 
-	return devm_mipi_dsi_attach(dev, ps_bridge->dsi);
+	return ret;
 }
 
 static int ps8640_probe(struct i2c_client *client)
@@ -732,6 +753,10 @@ static int ps8640_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(dev, ps8640_unlink_panel, ps_bridge);
+	if (ret)
+		return ret;
+
 	ret = devm_of_dp_aux_populate_bus(&ps_bridge->aux, ps8640_bridge_link_panel);
 
 	/*

-- 
2.56.1

