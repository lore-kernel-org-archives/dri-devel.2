Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD44606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TOxOP2Yj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AADF1130CD;
	Thu, 17 Dec 2026 14:22:32 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E670710E857
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:22:22 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 37DF7C072A5;
 Thu, 17 Dec 2026 14:22:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9F7DB604ED;
 Thu, 17 Dec 2026 14:22:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CC8C8103C1167; Thu, 17 Dec 2026 15:22:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797517339; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=oErPZojio9CSVevLTZrlO6oOYDi5BKopN/Ko1wRNfuU=;
 b=TOxOP2YjITxKkoox3stPDZwTQxmuwwtemfM0Um35nWi1G49Bm5ftvlJLPfB2nitrZfYqaE
 wljPYWXTHMviH5zZEmqho12zU1DP0xbvCQPe+gLADZ1tcJP/rtvK0BBjg7P7o7G/EUVOPI
 QkIGAa/tauph3Yvu4x8eZ2j0nMhKwaOXzqvNC65FER0DuSXWYUKYQMe0rcnXj+ziAqEHmy
 S4KAa8G3ls6xM3afnUlKjVcg4jXUWS1KnWpT7YPuC+nd8mztjoKGXwZpAIqLHTUKkAiYRD
 7EQu3Y0kj0xd8ByLIH2J1r4ka1xSwQ/k3GP41pw1T1CdInKr7QKDmvoo/Yhxjw==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:24 +0100
Subject: [PATCH 05/23] drm/bridge: chipone-icn6211: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-5-ef065e26b301@bootlin.com>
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

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/chipone-icn6211.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/bridge/chipone-icn6211.c b/drivers/gpu/drm/bridge/chipone-icn6211.c
index 14eaae07455c..1a90adf0ebee 100644
--- a/drivers/gpu/drm/bridge/chipone-icn6211.c
+++ b/drivers/gpu/drm/bridge/chipone-icn6211.c
@@ -146,7 +146,6 @@ struct chipone {
 	struct i2c_client *client;
 	struct drm_bridge bridge;
 	struct drm_display_mode mode;
-	struct drm_bridge *panel_bridge;
 	struct mipi_dsi_device *dsi;
 	struct gpio_desc *enable_gpio;
 	struct regulator *vdd1;
@@ -586,7 +585,7 @@ static int chipone_attach(struct drm_bridge *bridge,
 {
 	struct chipone *icn = bridge_to_chipone(bridge);
 
-	return drm_bridge_attach(encoder, icn->panel_bridge, bridge, flags);
+	return drm_bridge_attach(encoder, icn->bridge.next_bridge, bridge, flags);
 }
 
 #define MAX_INPUT_SEL_FORMATS	1
@@ -678,9 +677,9 @@ static int chipone_parse_dt(struct chipone *icn)
 		return PTR_ERR(icn->enable_gpio);
 	}
 
-	icn->panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-	if (IS_ERR(icn->panel_bridge))
-		return PTR_ERR(icn->panel_bridge);
+	icn->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(icn->bridge.next_bridge))
+		return PTR_ERR(icn->bridge.next_bridge);
 
 	return 0;
 }

-- 
2.56.1

