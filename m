Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE6B606A338
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n9Eb+aDr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BFFE10F926;
	Wed, 23 Dec 2026 12:41:04 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DC8510F5A7
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029536;
 bh=n3F0mqUWwjj8i8Z4Is49skbD7kcNkV/01orxgoNA17c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=n9Eb+aDrYQ8jIwxXuHq6RyODPBih6+VEIH4gtjuWiQkLtB4cvAeCmQKSZ6PC4xoFB
 A+Bo3ngPM5uwPikYNzM5E96xE02Gx19JfDmLJNGr+86wcAgSBRhsBphFW6vOcEyWMH
 kvs+9TaMEvOHoZXmutr97jt8fcfxoRqNEs3rmXWxsx7ICbrfi6i22LcMXSHe3CDHzA
 k3CewC7ubnBq1MeZJfmZgfmyOOT/vD32OyZY1YA/1DaWDSrD7mlJWCjF9X6JosYZHg
 gJGyVbAWcg0hK0Jecun7vPtHZZoFOEg8Xe7qfOOMPoQpz1Tj4R7lTRU2dKBJA+XMQK
 ltPMjV/mJNpNA==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 2EF4E17E3CC1;
 Wed, 23 Dec 2026 13:38:56 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:47 +0200
Subject: [PATCH 19/27] drm/display: bridge-connector: Wire up HDMI 2.1
 TxFFE level control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-19-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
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

Add the optional hdmi_frl_set_ffe_level() bridge op and the
max_ffe_level field to struct drm_bridge, allowing HDMI 2.1 bridges to
support TxFFE (Transmitter Feed-Forward Equalization) level control
during FRL link training.

Wire them up to the frl_set_ffe_level() callback and supported_ffe_level
field of the HDMI connector, while ensuring the op is provided whenever
max_ffe_level is non-zero.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 24 +++++++++++++++++++++++-
 include/drm/drm_bridge.h                       | 24 ++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 1421a254a136..a750d8c331a0 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -700,6 +700,20 @@ static int drm_bridge_connector_frl_fallback_tmds(struct drm_connector *connecto
 	return bridge->funcs->hdmi_frl_fallback_tmds(bridge);
 }
 
+static int drm_bridge_connector_frl_set_ffe_level(struct drm_connector *connector,
+						  u8 ffe_level)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return -EINVAL;
+
+	return bridge->funcs->hdmi_frl_set_ffe_level(bridge, ffe_level);
+}
+
 static const struct drm_edid *
 drm_bridge_connector_read_edid(struct drm_connector *connector)
 {
@@ -1042,7 +1056,8 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 			     !bridge->funcs->hdmi_frl_set_ltp ||
 			     !bridge->funcs->hdmi_frl_tx_start ||
 			     !bridge->funcs->hdmi_frl_tx_stop ||
-			     !bridge->funcs->hdmi_frl_fallback_tmds))
+			     !bridge->funcs->hdmi_frl_fallback_tmds ||
+			     (!bridge->funcs->hdmi_frl_set_ffe_level && bridge->max_ffe_level)))
 				return ERR_PTR(-EINVAL);
 
 			bridge_connector->bridge_hdmi = drm_bridge_get(bridge);
@@ -1156,6 +1171,10 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 			bridge_connector->hdmi_funcs.supported_frl_lanes =
 				bridge_connector->bridge_hdmi->max_frl_lanes;
 
+		if (bridge_connector->bridge_hdmi->max_ffe_level)
+			bridge_connector->hdmi_funcs.supported_ffe_level =
+				bridge_connector->bridge_hdmi->max_ffe_level;
+
 		if (bridge_connector->bridge_hdmi->max_bpc)
 			bridge_connector->hdmi_funcs.max_bpc =
 				bridge_connector->bridge_hdmi->max_bpc;
@@ -1190,6 +1209,9 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 				drm_bridge_connector_frl_tx_stop;
 			bridge_connector->hdmi_funcs.frl_fallback_tmds =
 				drm_bridge_connector_frl_fallback_tmds;
+			if (bridge_connector->bridge_hdmi->max_ffe_level)
+				bridge_connector->hdmi_funcs.frl_set_ffe_level =
+					drm_bridge_connector_frl_set_ffe_level;
 		}
 
 		ret = drmm_connector_hdmi_init(drm, connector,
diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index 915f2cc1f566..df39fb1727e4 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -688,6 +688,22 @@ struct drm_bridge_funcs {
 	 */
 	int (*hdmi_frl_fallback_tmds)(struct drm_bridge *bridge);
 
+	/**
+	 * @hdmi_frl_set_ffe_level:
+	 *
+	 * Set the TxFFE (Transmitter Feed-Forward Equalization) level during
+	 * FRL link training, i.e. reset it to 0 when training starts at a
+	 * given FRL rate and raise it, up to &drm_bridge->max_ffe_level, when
+	 * the sink requests stronger equalization during LTS:3.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure, when
+	 * &drm_bridge->max_ffe_level is non-zero; unused otherwise.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_set_ffe_level)(struct drm_bridge *bridge, u8 ffe_level);
+
 	/**
 	 * @hdmi_frl_rate_valid:
 	 *
@@ -1274,6 +1290,14 @@ struct drm_bridge {
 	 */
 	u8 max_frl_lanes;
 
+	/**
+	 * @max_ffe_level: Maximum TxFFE (Transmitter Feed-Forward Equalization)
+	 * level the HDMI bridge supports, in the 0..3 range defined by the
+	 * HDMI 2.1 specification, or 0 if TxFFE control is not supported.
+	 * Only allowed for bridges advertising HDMI 2.1.
+	 */
+	u8 max_ffe_level;
+
 	/**
 	 * @max_bpc: Maximum bits per char the HDMI bridge supports. Allowed
 	 * values are 8, 10 and 12. This is only relevant if

-- 
2.56.0

