Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74F7606A686
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eR4/wjsx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1161710F6AE;
	Wed, 23 Dec 2026 12:39:09 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6C2610F5F6
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029535;
 bh=2EnoXlbgx/j4XoPgHDMYg5W5XGfHWLxGZPqqBQRriTs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=eR4/wjsx/ckgmTRmpHsWOWrB0pF5t4ERd5g4SttuXKjVxXVXHivpLsrITETzASKYg
 gHYNn14D7byd/MF+nEp8gN+C/bULy6bLPAaIazntMRTF6rWchogPY+NzB3sYOYhaRW
 GuA71t34cy+K/ytJEZUy9dyVDEIWIzPiQa+E9ox3zc6aJWysQC2M6hrizFZvreCn8y
 +gCRgYHg/QZJ01hT1Upz8d73m3QW9JLkGW9Z+OKvS5aW7+xVv08Q9bTvmV4zXT17po
 fLJ9n2Qgks1P5Q/YGLgwxIvQJBDOHae+AKGz9rc0FwQ/w3xDJotqTLjsaKERLoiCt6
 h9kn8NIFU+S+w==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 6B82717E3CBF;
 Wed, 23 Dec 2026 13:38:55 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:46 +0200
Subject: [PATCH 18/27] drm/connector: Add optional HDMI 2.1 TxFFE level control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-18-ec4c74878c2e@collabora.com>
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

Provide infrastructure to support TxFFE (Transmitter Feed-Forward
Equalization) level control during HDMI 2.1 FRL link training.

Add the supported_ffe_level field to struct drm_connector_hdmi_funcs,
indicating the maximum TxFFE level supported by the source for all FRL
rates (0..3, per HDMI 2.1 spec), along with the optional
frl_set_ffe_level() callback to be invoked by the FRL link training
helper when the sink requests a TxFFE level increase.

The callback is mandatory when supported_ffe_level is non-zero, which
in turn is only allowed for HDMI 2.1+ capable connectors.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/drm_connector.c | 12 ++++++++++--
 include/drm/drm_connector.h     | 29 +++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index a853cbeeb015..887d68b6696e 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -614,18 +614,26 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 	     !hdmi_funcs->frl_set_ltp ||
 	     !hdmi_funcs->frl_tx_start ||
 	     !hdmi_funcs->frl_tx_stop ||
-	     !hdmi_funcs->frl_fallback_tmds)) {
+	     !hdmi_funcs->frl_fallback_tmds ||
+	     (!hdmi_funcs->frl_set_ffe_level && hdmi_funcs->supported_ffe_level))) {
 		drm_err(dev, "FRL callbacks missing for HDMI 2.1+\n");
 		return -EINVAL;
 	}
 
 	if (hdmi_funcs->supported_hdmi_ver < HDMI_VERSION_2_1 &&
 	    (hdmi_funcs->supported_frl_rate_per_lane ||
-	     hdmi_funcs->supported_frl_lanes)) {
+	     hdmi_funcs->supported_frl_lanes ||
+	     hdmi_funcs->supported_ffe_level)) {
 		drm_err(dev, "FRL limits not allowed for HDMI < 2.1\n");
 		return -EINVAL;
 	}
 
+	if (hdmi_funcs->supported_ffe_level > HDMI_2_1_FRL_FFE_LEVEL_MAX) {
+		drm_err(dev, "FFE level exceeds %u spec limit\n",
+			HDMI_2_1_FRL_FFE_LEVEL_MAX);
+		return -EINVAL;
+	}
+
 	if (!(connector_type == DRM_MODE_CONNECTOR_HDMIA ||
 	      connector_type == DRM_MODE_CONNECTOR_HDMIB))
 		return -EINVAL;
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index f19bae9701e3..1b0df6b3a8b0 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -1551,6 +1551,17 @@ struct drm_connector_hdmi_funcs {
 	 */
 	u8 supported_frl_lanes;
 
+	/**
+	 * @supported_ffe_level: Maximum TxFFE (Transmitter Feed-Forward
+	 * Equalization) level supported by the source, applied to all FRL
+	 * rates.
+	 *
+	 * Valid range is 0..3, as defined by the HDMI 2.1 specification. A
+	 * non-zero value requires @frl_set_ffe_level and is only allowed for
+	 * HDMI 2.1+ sources.
+	 */
+	u8 supported_ffe_level;
+
 	/**
 	 * @supported_formats:
 	 *
@@ -1734,6 +1745,24 @@ struct drm_connector_hdmi_funcs {
 	 */
 	int (*frl_fallback_tmds)(struct drm_connector *connector);
 
+	/**
+	 * @frl_set_ffe_level:
+	 *
+	 * Callback invoked by the FRL link training helper to set the TxFFE
+	 * (Transmitter Feed-Forward Equalization) level. The level is reset
+	 * to 0 whenever training starts at a given FRL rate, then raised one
+	 * step at a time, up to @supported_ffe_level, each time the sink
+	 * requests a TxFFE level increase during LTS:3.
+	 *
+	 * This is mandatory if @supported_ffe_level is non-zero, and ignored
+	 * otherwise. In the latter case, any TxFFE level update request from
+	 * the sink makes the helper fall back to LTS:L (legacy TMDS).
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*frl_set_ffe_level)(struct drm_connector *connector, u8 ffe_level);
+
 	/**
 	 * @avi:
 	 *

-- 
2.56.0

