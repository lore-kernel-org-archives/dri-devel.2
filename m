Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A975606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=K2ycXGYI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2322E10F8F9;
	Wed, 23 Dec 2026 12:40:05 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19D1E10F727
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029531;
 bh=0qvM3yeudaFcNXH1OE+K7jpQQO2LfnHYCorz/qfahu4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=K2ycXGYI9XTYD679jQwH8WRc38OZAgsTskt9J/0L9ZI0QgVWmdOZ/IUD6Jvm5rDqI
 0cAhXO00DGKRW6fk4Rn45pgg6eRRNsAnem6puKGK11LwE3E4AzCB4s9rHg9+fk7l+a
 feoiBYr76NnrBaLff5V88AGfWZkG6w721BOO7NvjQFyLyXT/eTFSirF6LYpUMr4tJV
 BzvQ6hvSDXhbLRHOyhQnhdZsyLShYX2LzS5g2Pxrxn1vMybRFT4OgEzsHQwmH6v72h
 1hDsop1pk7e6JmUA5ADy85rHS/xyBtTYqOkCWkKZQRm6JDpccN4KOPSVsfUOhm4GH2
 Za0l3Ipcu9fpg==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id B4BD717E3C95;
 Wed, 23 Dec 2026 13:38:51 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:41 +0200
Subject: [PATCH 13/27] drm/bridge: dw-hdmi-qp: Add HDMI 2.1 FRL support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-13-ec4c74878c2e@collabora.com>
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

Allow the DesignWare HDMI QP bridge to operate in HDMI 2.1 Fixed Rate
Link (FRL) mode, in addition to the existing TMDS:

- Extend dw_hdmi_qp_plat_data struct with new fields to manage FRL
  limits, i.e. max rate per lane and lane count.
- Add .set_frl_rate() PHY callback so the bridge can switch the PHY to
  the FRL rate requested during link training, including the rate
  fallback steps.
- Implement the HDMI 2.1 FRL bridge ops, keeping the IP-specific bits in
  the driver.
- Drive the generic FLT state machine from atomic_enable() via
  drm_connector_hdmi_enable_frl(), and synchronise teardown from
  atomic_disable() via drm_connector_hdmi_disable_frl().

Additionally, move GCP/AVMUTE management out of the AVI infoframe
helpers into the TMDS setup and FRL tx_{start,stop} paths, so that it
can be re-toggled across LTS:P transitions without being clobbered by a
fresh AVI write.  While at it, check the PHY init status and switch the
cached TMDS character rate to unsigned long long, matching the type in
the connector state.

Note that the bridge is kept advertising HDMI 2.0 until the FRL support
is also wired to the platform driver, at which point the version will be
bumped to 2.1, along with propagating the FRL limits.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 188 ++++++++++++++++++++++++---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.h |   3 +
 include/drm/bridge/dw_hdmi_qp.h              |   8 +-
 3 files changed, 181 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index 50fcbff7c416..b5fadb2b3679 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -83,12 +83,17 @@ struct dw_hdmi_qp {
 	int main_irq;
 
 	/*
-	 * Guards curr_conn and tmds_char_rate, which are updated by the atomic
-	 * hooks and read from the HPD notify and HDMI audio paths.
+	 * Guards curr_conn, tmds_char_rate and frl_{rate_per_lane,lanes}, which
+	 * are updated by the atomic hooks and the FRL link training, and read
+	 * from the HPD notify, HDMI audio and FRL paths.
 	 */
 	struct mutex mutex;
 	struct drm_connector *curr_conn;
-	unsigned long tmds_char_rate;
+
+	unsigned long long tmds_char_rate;
+	u8 frl_rate_per_lane;
+	u8 frl_lanes;
+
 	bool no_hpd;
 };
 
@@ -255,7 +260,11 @@ static void dw_hdmi_qp_set_sample_rate(struct dw_hdmi_qp *hdmi, unsigned long lo
 {
 	unsigned int n, cts;
 
-	drm_hdmi_acr_get_n_cts(tmds_char_rate, sample_rate, &n, &cts);
+	if (hdmi->frl_rate_per_lane)
+		drm_hdmi_acr_get_frl_n_cts(hdmi->frl_rate_per_lane, sample_rate,
+					   &n, &cts);
+	else
+		drm_hdmi_acr_get_n_cts(tmds_char_rate, sample_rate, &n, &cts);
 
 	dw_hdmi_qp_set_cts_n(hdmi, cts, n);
 }
@@ -542,6 +551,38 @@ static struct i2c_adapter *dw_hdmi_qp_i2c_adapter(struct dw_hdmi_qp *hdmi)
 	return adap;
 }
 
+static void dw_hdmi_qp_tx_enable(struct dw_hdmi_qp *hdmi)
+{
+	dw_hdmi_qp_mod(hdmi, 0, AVP_DATAPATH_VIDEO_SWDISABLE, GLOBAL_SWDISABLE);
+	dw_hdmi_qp_write(hdmi, PKTSCHED_GCP_CLEAR_AVMUTE, PKTSCHED_PKT_CONTROL0);
+	dw_hdmi_qp_mod(hdmi, PKTSCHED_GCP_TX_EN, PKTSCHED_GCP_TX_EN, PKTSCHED_PKT_EN);
+}
+
+static void dw_hdmi_qp_tx_disable(struct dw_hdmi_qp *hdmi)
+{
+	dw_hdmi_qp_write(hdmi, PKTSCHED_GCP_SET_AVMUTE, PKTSCHED_PKT_CONTROL0);
+	dw_hdmi_qp_mod(hdmi, 0, PKTSCHED_GCP_TX_EN, PKTSCHED_PKT_EN);
+	dw_hdmi_qp_mod(hdmi, AVP_DATAPATH_VIDEO_SWDISABLE,
+		       AVP_DATAPATH_VIDEO_SWDISABLE, GLOBAL_SWDISABLE);
+}
+
+static void dw_hdmi_qp_setup_tmds(struct dw_hdmi_qp *hdmi)
+{
+	bool is_hdmi;
+
+	scoped_guard(mutex, &hdmi->mutex) {
+		if (!hdmi->curr_conn)
+			return;
+
+		is_hdmi = hdmi->curr_conn->display_info.is_hdmi;
+	}
+
+	dw_hdmi_qp_mod(hdmi, is_hdmi ? 0 : OPMODE_DVI,
+		       OPMODE_DVI | OPMODE_FRL, LINK_CONFIG0);
+
+	dw_hdmi_qp_tx_enable(hdmi);
+}
+
 static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
 					    struct drm_atomic_commit *state)
 {
@@ -550,7 +591,6 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
 	const struct drm_display_mode *mode;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
-	unsigned int op_mode;
 	int ret;
 
 	connector = drm_atomic_get_new_connector_for_encoder(state, bridge->encoder);
@@ -565,37 +605,50 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
 		crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 		mode = &crtc_state->mode;
 
-		op_mode = 0;
-
 		ret = drm_connector_hdmi_enable_scrambling(connector, conn_state);
 		if (ret)
 			dev_warn(hdmi->dev, "Failed to enable scrambling: %d\n", ret);
 
 		dev_dbg(hdmi->dev,
-			"%s mode=HDMI:%ux%u@%uHz fmt=%s rate=%llu bpc=%u scramb=%d\n",
+			"%s mode=HDMI:%ux%u@%uHz fmt=%s rate=%llu bpc=%u scramb=%d frl=%ux%u\n",
 			__func__, mode->hdisplay, mode->vdisplay,
 			drm_mode_vrefresh(mode),
 			drm_hdmi_connector_get_output_format_name(conn_state->hdmi.output_format),
 			conn_state->hdmi.tmds_char_rate, conn_state->hdmi.output_bpc,
-			connector->hdmi.scrambler_enabled);
+			connector->hdmi.scrambler_enabled,
+			conn_state->hdmi.frl_rate_per_lane, conn_state->hdmi.frl_lanes);
 	} else {
-		op_mode = OPMODE_DVI;
 		dev_dbg(hdmi->dev, "%s mode=DVI\n", __func__);
 	}
 
-	hdmi->phy.ops->init(hdmi, hdmi->phy.data);
+	ret = hdmi->phy.ops->init(hdmi, hdmi->phy.data);
+	if (ret)
+		dev_warn(hdmi->dev, "Failed to enable PHY: %d\n", ret);
 
 	drm_connector_get(connector);
 	scoped_guard(mutex, &hdmi->mutex) {
 		hdmi->curr_conn = connector;
-		if (!op_mode)
+		if (connector->display_info.is_hdmi) {
 			hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;
+			hdmi->frl_rate_per_lane = conn_state->hdmi.frl_rate_per_lane;
+			hdmi->frl_lanes = conn_state->hdmi.frl_lanes;
+		}
 	}
 
 	dw_hdmi_qp_mod(hdmi, HDCP2_BYPASS, HDCP2_BYPASS, HDCP2LOGIC_CONFIG0);
-	dw_hdmi_qp_mod(hdmi, op_mode, OPMODE_DVI, LINK_CONFIG0);
 
 	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
+
+	/*
+	 * Not relying on the TMDS fallback performed by the FRL helper below,
+	 * as that doesn't apply to bridges not advertising HDMI 2.1.
+	 */
+	if (!conn_state->hdmi.frl_rate_per_lane)
+		dw_hdmi_qp_setup_tmds(hdmi);
+
+	ret = drm_connector_hdmi_enable_frl(connector, conn_state);
+	if (ret)
+		dev_warn(hdmi->dev, "Failed to enable FRL: %d\n", ret);
 }
 
 static void dw_hdmi_qp_bridge_atomic_disable(struct drm_bridge *bridge,
@@ -604,6 +657,8 @@ static void dw_hdmi_qp_bridge_atomic_disable(struct drm_bridge *bridge,
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
 	struct drm_connector *connector;
 
+	dw_hdmi_qp_tx_disable(hdmi);
+
 	scoped_guard(mutex, &hdmi->mutex) {
 		if (hdmi->curr_conn) {
 			drm_connector_put(hdmi->curr_conn);
@@ -615,6 +670,18 @@ static void dw_hdmi_qp_bridge_atomic_disable(struct drm_bridge *bridge,
 	connector = drm_atomic_get_old_connector_for_encoder(state, bridge->encoder);
 	drm_connector_hdmi_disable_scrambling(connector);
 
+	/*
+	 * Stop the FLT work before resetting the cached FRL rate, as the
+	 * latter is used by .hdmi_frl_configure() to decide whether the PHY
+	 * must be reconfigured.
+	 */
+	drm_connector_hdmi_disable_frl(connector);
+
+	scoped_guard(mutex, &hdmi->mutex) {
+		hdmi->frl_rate_per_lane = 0;
+		hdmi->frl_lanes = 0;
+	}
+
 	hdmi->phy.ops->disable(hdmi, hdmi->phy.data);
 }
 
@@ -649,6 +716,89 @@ dw_hdmi_qp_bridge_edid_read(struct drm_bridge *bridge,
 	return drm_edid;
 }
 
+static int dw_hdmi_qp_bridge_frl_configure(struct drm_bridge *bridge,
+					   u8 rate_per_lane, u8 lanes)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+	int ret;
+
+	if (hdmi->frl_rate_per_lane == rate_per_lane && hdmi->frl_lanes == lanes)
+		goto link_config;
+
+	hdmi->phy.ops->disable(hdmi, hdmi->phy.data);
+
+	ret = hdmi->phy.ops->set_frl_rate(hdmi, hdmi->phy.data, rate_per_lane,
+					  lanes);
+	if (ret) {
+		dev_err(hdmi->dev, "Failed to set PHY FRL rate: %d\n", ret);
+		/* Keep PHY power on/off calls balanced */
+		hdmi->phy.ops->init(hdmi, hdmi->phy.data);
+		return ret;
+	}
+
+	ret = hdmi->phy.ops->init(hdmi, hdmi->phy.data);
+	if (ret) {
+		dev_err(hdmi->dev, "Failed to re-init PHY for FRL: %d\n", ret);
+		return ret;
+	}
+
+	scoped_guard(mutex, &hdmi->mutex) {
+		hdmi->frl_rate_per_lane = rate_per_lane;
+		hdmi->frl_lanes = lanes;
+	}
+
+link_config:
+	dw_hdmi_qp_mod(hdmi, OPMODE_FRL | (lanes == 4 ? OPMODE_FRL_4LANES : 0),
+		       OPMODE_FRL | OPMODE_FRL_4LANES | OPMODE_DVI, LINK_CONFIG0);
+
+	/* Reset the LTP register at the start of every (re)training cycle. */
+	dw_hdmi_qp_write(hdmi, 0, FLT_CONFIG1);
+
+	return 0;
+}
+
+static int dw_hdmi_qp_bridge_frl_set_ltp(struct drm_bridge *bridge,
+					 u8 ln0, u8 ln1, u8 ln2, u8 ln3)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+	u32 flt_cfg;
+
+	flt_cfg = (ln3 << 16) | (ln2 << 12) | (ln1 << 8) | (ln0 << 4) | 0xf;
+
+	dw_hdmi_qp_write(hdmi, flt_cfg, FLT_CONFIG1);
+
+	return 0;
+}
+
+static int dw_hdmi_qp_bridge_frl_tx_start(struct drm_bridge *bridge)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+
+	dw_hdmi_qp_tx_enable(hdmi);
+
+	return 0;
+}
+
+static int dw_hdmi_qp_bridge_frl_tx_stop(struct drm_bridge *bridge)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+
+	dw_hdmi_qp_tx_disable(hdmi);
+
+	dw_hdmi_qp_write(hdmi, AVP_DATAPATH_SWINIT_P, GLOBAL_SWRESET_REQUEST);
+
+	return 0;
+}
+
+static int dw_hdmi_qp_bridge_frl_fallback_tmds(struct drm_bridge *bridge)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+
+	dw_hdmi_qp_setup_tmds(hdmi);
+
+	return 0;
+}
+
 static int dw_hdmi_qp_bridge_scrambler_enable(struct drm_bridge *bridge)
 {
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
@@ -673,8 +823,7 @@ static int dw_hdmi_qp_bridge_clear_avi_infoframe(struct drm_bridge *bridge)
 {
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
 
-	dw_hdmi_qp_mod(hdmi, 0, PKTSCHED_AVI_TX_EN | PKTSCHED_GCP_TX_EN,
-		       PKTSCHED_PKT_EN);
+	dw_hdmi_qp_mod(hdmi, 0, PKTSCHED_AVI_TX_EN, PKTSCHED_PKT_EN);
 
 	return 0;
 }
@@ -764,8 +913,8 @@ static int dw_hdmi_qp_bridge_write_avi_infoframe(struct drm_bridge *bridge,
 	dw_hdmi_qp_write_infoframe(hdmi, buffer, len, PKT_AVI_CONTENTS0);
 
 	dw_hdmi_qp_mod(hdmi, 0, PKTSCHED_AVI_FIELDRATE, PKTSCHED_PKT_CONFIG1);
-	dw_hdmi_qp_mod(hdmi, PKTSCHED_AVI_TX_EN | PKTSCHED_GCP_TX_EN,
-		       PKTSCHED_AVI_TX_EN | PKTSCHED_GCP_TX_EN, PKTSCHED_PKT_EN);
+	dw_hdmi_qp_mod(hdmi, PKTSCHED_AVI_TX_EN, PKTSCHED_AVI_TX_EN,
+		       PKTSCHED_PKT_EN);
 
 	return 0;
 }
@@ -1055,6 +1204,11 @@ static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
 	.hpd_enable = dw_hdmi_qp_bridge_hpd_enable,
 	.hpd_disable = dw_hdmi_qp_bridge_hpd_disable,
 	.edid_read = dw_hdmi_qp_bridge_edid_read,
+	.hdmi_frl_configure = dw_hdmi_qp_bridge_frl_configure,
+	.hdmi_frl_set_ltp = dw_hdmi_qp_bridge_frl_set_ltp,
+	.hdmi_frl_tx_start = dw_hdmi_qp_bridge_frl_tx_start,
+	.hdmi_frl_tx_stop = dw_hdmi_qp_bridge_frl_tx_stop,
+	.hdmi_frl_fallback_tmds = dw_hdmi_qp_bridge_frl_fallback_tmds,
 	.hdmi_scrambler_enable = dw_hdmi_qp_bridge_scrambler_enable,
 	.hdmi_scrambler_disable = dw_hdmi_qp_bridge_scrambler_disable,
 	.hdmi_clear_avi_infoframe = dw_hdmi_qp_bridge_clear_avi_infoframe,
diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.h b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.h
index c07847e8d7dd..dfb8cb6614ad 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.h
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.h
@@ -23,6 +23,7 @@
 #define GLOBAL_SWRESET_REQUEST				0x40
 #define EARCRX_CMDC_SWINIT_P				BIT(27)
 #define AVP_DATAPATH_PACKET_AUDIO_SWINIT_P		BIT(10)
+#define AVP_DATAPATH_SWINIT_P				BIT(6)
 #define GLOBAL_SWDISABLE				0x44
 #define CEC_SWDISABLE					BIT(17)
 #define AVP_DATAPATH_PACKET_AUDIO_SWDISABLE		BIT(10)
@@ -216,6 +217,8 @@
 #define PKTSCHED_ACR_TX_EN				BIT(1)
 #define PKTSCHED_NULL_TX_EN				BIT(0)
 #define PKTSCHED_PKT_CONTROL0				0xaac
+#define PKTSCHED_GCP_CLEAR_AVMUTE			BIT(1)
+#define PKTSCHED_GCP_SET_AVMUTE				BIT(0)
 #define PKTSCHED_PKT_SEND				0xab0
 #define PKTSCHED_PKT_STATUS0				0xab4
 #define PKTSCHED_PKT_STATUS1				0xab8
diff --git a/include/drm/bridge/dw_hdmi_qp.h b/include/drm/bridge/dw_hdmi_qp.h
index ad33f9cafdeb..a8173257f9c0 100644
--- a/include/drm/bridge/dw_hdmi_qp.h
+++ b/include/drm/bridge/dw_hdmi_qp.h
@@ -1,12 +1,14 @@
 /* SPDX-License-Identifier: GPL-2.0-or-later */
 /*
  * Copyright (c) 2021-2022 Rockchip Electronics Co., Ltd.
- * Copyright (c) 2024 Collabora Ltd.
+ * Copyright (c) 2024-2026 Collabora Ltd.
  */
 
 #ifndef __DW_HDMI_QP__
 #define __DW_HDMI_QP__
 
+#include <linux/types.h>
+
 struct device;
 struct drm_encoder;
 struct dw_hdmi_qp;
@@ -18,6 +20,7 @@ struct dw_hdmi_qp_phy_ops {
 	enum drm_connector_status (*read_hpd)(struct dw_hdmi_qp *hdmi, void *data);
 	void (*enable_hpd)(struct dw_hdmi_qp *hdmi, void *data);
 	void (*disable_hpd)(struct dw_hdmi_qp *hdmi, void *data);
+	int (*set_frl_rate)(struct dw_hdmi_qp *hdmi, void *data, u8 rate_per_lane, u8 lanes);
 };
 
 struct dw_hdmi_qp_plat_data {
@@ -30,6 +33,9 @@ struct dw_hdmi_qp_plat_data {
 	unsigned int supported_formats;
 	/* Maximum bits per color channel: 8, 10 or 12 */
 	unsigned int max_bpc;
+	/* FRL limits */
+	u8 max_frl_rate_per_lane;
+	u8 max_frl_lanes;
 };
 
 struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,

-- 
2.56.0

