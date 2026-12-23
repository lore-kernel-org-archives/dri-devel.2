Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CD0606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Q49nDkmv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 513F610F8E9;
	Wed, 23 Dec 2026 12:40:00 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 055C110F697
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029537;
 bh=A5htFML6OGG/O3Ua3AEeo+98PV6wErftCejEFnJXgT4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Q49nDkmvZIVx9xqJkZjHjn9YZjnjiqkOPjq45YUViwAX/m1ylwpV7za7jFCqFkeET
 pMn8UHGiBHK6NEAirPIr030QC0e9IIsSEqgFedeZmxDoYRwMl3kokohEHFA0MRg5Os
 fIUplkhp/NoG8OXBT5ytwca19/rR81JgZL6itEHje455gWSG6ES1sceQkJm2hXPHBF
 aft5mrtBkxMWvA8z+9YiVB/t47i3tI+/xDYDqHx/JUMy4n/ktiCd5nUGuc/iGqPGAL
 xxMDfh7590zbgcpGsmN44VnjBmNPVne1zhvQMb+qpL5d1AD6LCFlzh4wJpWpQYeHVC
 QJdpXVUKh8JQQ==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id A1B4C17E3CC5;
 Wed, 23 Dec 2026 13:38:57 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:49 +0200
Subject: [PATCH 21/27] drm/bridge: dw-hdmi-qp: Add TxFFE level control support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-21-ec4c74878c2e@collabora.com>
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

Extend the QP bridge configuration with a .hdmi_frl_set_ffe_level()
callback that forwards to a new optional .set_ffe_level() PHY op,
allowing platform drivers to adjust the source TxFFE level during FRL
link training.

Also add a max_ffe_level field so platform drivers can advertise the
maximum supported TxFFE level, allowing the common FRL link training
helper to incrementally increase the level on sink TxFFE update requests
during LTS:3, instead of dropping straight back to legacy TMDS.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 14 ++++++++++++++
 include/drm/bridge/dw_hdmi_qp.h              |  4 ++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index a45f8f067ab6..77cfc30661fc 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -799,6 +799,17 @@ static int dw_hdmi_qp_bridge_frl_fallback_tmds(struct drm_bridge *bridge)
 	return 0;
 }
 
+static int dw_hdmi_qp_bridge_frl_set_ffe_level(struct drm_bridge *bridge,
+					       u8 ffe_level)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+
+	if (!hdmi->phy.ops->set_ffe_level)
+		return -EOPNOTSUPP;
+
+	return hdmi->phy.ops->set_ffe_level(hdmi, hdmi->phy.data, ffe_level);
+}
+
 static int dw_hdmi_qp_bridge_scrambler_enable(struct drm_bridge *bridge)
 {
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
@@ -1209,6 +1220,7 @@ static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
 	.hdmi_frl_tx_start = dw_hdmi_qp_bridge_frl_tx_start,
 	.hdmi_frl_tx_stop = dw_hdmi_qp_bridge_frl_tx_stop,
 	.hdmi_frl_fallback_tmds = dw_hdmi_qp_bridge_frl_fallback_tmds,
+	.hdmi_frl_set_ffe_level = dw_hdmi_qp_bridge_frl_set_ffe_level,
 	.hdmi_scrambler_enable = dw_hdmi_qp_bridge_scrambler_enable,
 	.hdmi_scrambler_disable = dw_hdmi_qp_bridge_scrambler_disable,
 	.hdmi_clear_avi_infoframe = dw_hdmi_qp_bridge_clear_avi_infoframe,
@@ -1355,6 +1367,8 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,
 			hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_1;
 			hdmi->bridge.max_frl_rate_per_lane = plat_data->max_frl_rate_per_lane;
 			hdmi->bridge.max_frl_lanes = plat_data->max_frl_lanes;
+			if (plat_data->phy_ops->set_ffe_level)
+				hdmi->bridge.max_ffe_level = plat_data->max_ffe_level;
 		}
 	}
 
diff --git a/include/drm/bridge/dw_hdmi_qp.h b/include/drm/bridge/dw_hdmi_qp.h
index a8173257f9c0..dc301e00a964 100644
--- a/include/drm/bridge/dw_hdmi_qp.h
+++ b/include/drm/bridge/dw_hdmi_qp.h
@@ -21,6 +21,8 @@ struct dw_hdmi_qp_phy_ops {
 	void (*enable_hpd)(struct dw_hdmi_qp *hdmi, void *data);
 	void (*disable_hpd)(struct dw_hdmi_qp *hdmi, void *data);
 	int (*set_frl_rate)(struct dw_hdmi_qp *hdmi, void *data, u8 rate_per_lane, u8 lanes);
+	/* Optional, required for TxFFE level control during FRL training */
+	int (*set_ffe_level)(struct dw_hdmi_qp *hdmi, void *data, u8 ffe_level);
 };
 
 struct dw_hdmi_qp_plat_data {
@@ -36,6 +38,8 @@ struct dw_hdmi_qp_plat_data {
 	/* FRL limits */
 	u8 max_frl_rate_per_lane;
 	u8 max_frl_lanes;
+	/* Max TxFFE level (0..3), requires phy_ops->set_ffe_level() */
+	u8 max_ffe_level;
 };
 
 struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,

-- 
2.56.0

