Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3161606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KiPyShxf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFC8D10F8D0;
	Wed, 23 Dec 2026 12:39:59 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41ED410EA59
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029528;
 bh=phLnh0qv6mC1BiDGlwsN4IgozXwWO9dSGR5rzPA5Cpo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=KiPyShxfXsqz+2S7UXCyQ3+4ZWuRd8fkZINamZ9K9KFIdqlMaUdT/oQzlZZ0kXg8e
 pmasXTipvIBrr/mlyjzWvSYJ1qKVFU6L3WHvkr/YLBh3ECgkAH4DV3WXQWX3t6Z8u7
 pjwlej19dFTfw88XnD3gJzqCn6J0xhcZJBQrfw3cviwNZDbi4Qs8fjj2f0+KZMGWwE
 6mUhbz3FSF+40wDPcZJfJ7PnHkhL0yKzghNnuq0kon28I0j8naQv/my+IIxQywgOsy
 seh4Fvav5bstTTo6o8pMZ5E1TL84goZcthXuymFdU1Cl+cvHDyB9E9SQuqrVdm6+Bh
 lzHBqdTCQyHWg==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 010D217E3BF2;
 Wed, 23 Dec 2026 13:38:48 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:36 +0200
Subject: [PATCH 08/27] drm/display: hdmi: Add FRL link training helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-8-ec4c74878c2e@collabora.com>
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

Provide a generic implementation of the HDMI 2.1 FRL link training (FLT)
state machine, driving the SCDC handshake with the sink across all the
training states (LTS:1 to LTS:L), including sink requested rate
fallback, test mode (FLT_no_timeout) handling and timeout recovery.

The source specific operations are delegated to the driver through the
drm_connector_hdmi_funcs.frl_*() callbacks, while the training is
controlled via the new drm_connector_hdmi_{enable,disable}_frl()
helpers, to be called from the driver's atomic enable and disable paths.

The state machine runs from the existing SCDC work item, which now
dispatches to either FRL training or scrambling monitoring, depending on
the active link mode.  After the link is up, the work item re-arms
itself to poll for sink re-training requests, as required by the HDMI
2.1 specification.

Make the scrambling and FRL enable paths mutually exclusive, and extend
drm_connector_hdmi_sync_scdc() to restore the FRL link when the sink
resets it on reconnect.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_helper.c | 701 +++++++++++++++++++++++++++++-
 include/drm/display/drm_hdmi_helper.h     |   3 +
 include/drm/drm_connector.h               |  17 +
 3 files changed, 707 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_helper.c b/drivers/gpu/drm/display/drm_hdmi_helper.c
index 278cfda38e18..44f7cf542cbc 100644
--- a/drivers/gpu/drm/display/drm_hdmi_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_helper.c
@@ -1,6 +1,8 @@
 // SPDX-License-Identifier: MIT
 
+#include <linux/delay.h>
 #include <linux/export.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 
 #include <drm/display/drm_hdmi_helper.h>
@@ -18,6 +20,10 @@
 
 #define DRM_HDMI_SCDC_SOURCE_VERSION	1
 #define DRM_HDMI_SCDC_POLL_DELAY_MS	1000
+/* HDMI 2.1 requires polling FLT_update at least once per 250 ms */
+#define DRM_HDMI_FRL_POLL_DELAY_MS	100
+/* Timeout for each FLT polling stage, i.e. LTS:2, LTS:3 and LTS:P */
+#define DRM_HDMI_FRL_TIMEOUT_MS		500
 
 static inline bool is_eotf_supported(u8 output_eotf, u8 sink_eotf)
 {
@@ -470,6 +476,15 @@ static bool drm_scdc_sink_supports_scrambling(struct drm_connector *connector)
 	       info->hdmi.scdc.scrambling.supported;
 }
 
+static bool drm_scdc_sink_supports_frl(struct drm_connector *connector)
+{
+	const struct drm_display_info *info = &connector->display_info;
+
+	return info->is_hdmi &&
+	       info->hdmi.max_frl_rate_per_lane &&
+	       info->hdmi.max_lanes;
+}
+
 static void drm_connector_hdmi_reset_sink_scrambling(struct drm_connector *connector)
 {
 	struct drm_device *dev = connector->dev;
@@ -511,6 +526,13 @@ static int drm_connector_hdmi_try_scrambling_setup(struct drm_connector *connect
 	return 0;
 }
 
+static bool drm_connector_hdmi_frl_active(struct drm_connector *connector)
+{
+	return READ_ONCE(connector->hdmi.frl_enabled);
+}
+
+static void drm_connector_hdmi_frl_flt_work(struct drm_connector *connector);
+
 static void drm_connector_hdmi_scdc_work(struct work_struct *work)
 {
 	struct drm_connector *connector;
@@ -529,6 +551,11 @@ static void drm_connector_hdmi_scdc_work(struct work_struct *work)
 	if (drm_connector_is_unregistered(connector))
 		return;
 
+	if (drm_connector_hdmi_frl_active(connector)) {
+		drm_connector_hdmi_frl_flt_work(connector);
+		return;
+	}
+
 	if (READ_ONCE(connector->hdmi.scrambler_enabled) &&
 	    !drm_scdc_get_scrambling_status(connector))
 		drm_connector_hdmi_try_scrambling_setup(connector);
@@ -590,6 +617,8 @@ int drm_connector_hdmi_enable_scrambling(struct drm_connector *connector,
 	if (!connector->ddc)
 		return -EINVAL;
 
+	drm_connector_hdmi_disable_frl(connector);
+
 	/*
 	 * Advertise our SCDC source version. This is purely informational and
 	 * does not gate scrambling, so failures are non-fatal.
@@ -700,21 +729,21 @@ int drm_connector_hdmi_sync_scdc(struct drm_connector *connector, bool plugged,
 	if (ret)
 		return ret;
 
-	/* TODO: Also handle HDMI 2.1 FRL link training */
-
 	conn_state = connector->state;
 	if (!conn_state)
 		return 0;
 
 	/*
 	 * Rely on the committed connector state rather than on the current
-	 * scrambler status: a source driver may force scrambler_enabled at
-	 * init to get a disable at boot (e.g. vc4), and that value would
+	 * scrambler or FRL status: a source driver may force scrambler_enabled
+	 * at init to get a disable at boot (e.g. vc4), and that value would
 	 * remain stale until the first disable actually happens, leading to
 	 * a spurious CRTC reset whenever the active mode needs no scrambling.
+	 * Similarly, frl_enabled remains set after a link training failure.
 	 */
 	if (!drm_connector_hdmi_scrambler_supported(connector) ||
-	    !conn_state->hdmi.scrambler_needed)
+	    (!conn_state->hdmi.scrambler_needed &&
+	     !conn_state->hdmi.frl_rate_per_lane))
 		return 0;
 
 	crtc = conn_state->crtc;
@@ -735,14 +764,29 @@ int drm_connector_hdmi_sync_scdc(struct drm_connector *connector, bool plugged,
 	    !try_wait_for_completion(&conn_state->commit->hw_done))
 		return 0;
 
-	ret = drm_scdc_readb(connector->ddc, SCDC_TMDS_CONFIG, &config);
-	if (ret) {
-		drm_dbg_kms(dev, "Failed to read TMDS config: %d\n", ret);
-		return ret;
-	}
+	if (conn_state->hdmi.frl_rate_per_lane) {
+		/*
+		 * Scrambling is not controlled via SCDC in FRL mode, hence
+		 * check the FRL rate, which is cleared by the sink on reset.
+		 */
+		ret = drm_scdc_readb(connector->ddc, SCDC_CONFIG_1, &config);
+		if (ret) {
+			drm_dbg_kms(dev, "Failed to read FRL config: %d\n", ret);
+			return ret;
+		}
 
-	if (config & SCDC_SCRAMBLING_ENABLE)
-		return 0;
+		if (config & SCDC_FRL_RATE)
+			return 0;
+	} else {
+		ret = drm_scdc_readb(connector->ddc, SCDC_TMDS_CONFIG, &config);
+		if (ret) {
+			drm_dbg_kms(dev, "Failed to read TMDS config: %d\n", ret);
+			return ret;
+		}
+
+		if (config & SCDC_SCRAMBLING_ENABLE)
+			return 0;
+	}
 
 	/*
 	 * HDMI 2.0 requires that one should not send scrambled data prior
@@ -753,8 +797,9 @@ int drm_connector_hdmi_sync_scdc(struct drm_connector *connector, bool plugged,
 	 * settings on the fly.
 	 *
 	 * The disable/re-enable cycle triggered by the reset should call
-	 * drm_connector_hdmi_enable_scrambling() during re-enable, thus
-	 * properly configuring the sink before data transmission resumes.
+	 * drm_connector_hdmi_enable_scrambling() or
+	 * drm_connector_hdmi_enable_frl(), as applicable, during re-enable,
+	 * thus properly configuring the sink before data transmission resumes.
 	 */
 	drm_dbg_kms(dev, "Resetting CRTC to restore SCDC status\n");
 
@@ -765,3 +810,631 @@ int drm_connector_hdmi_sync_scdc(struct drm_connector *connector, bool plugged,
 	return ret;
 }
 EXPORT_SYMBOL(drm_connector_hdmi_sync_scdc);
+
+enum drm_hdmi_frl_lts {
+	DRM_HDMI_FRL_LTS1,	/* Read sink version & FLT capabilities */
+	DRM_HDMI_FRL_LTS2,	/* Configure PHY for target FRL operating point */
+	DRM_HDMI_FRL_LTS3,	/* Apply per-lane LTP requested by sink */
+	DRM_HDMI_FRL_LTS4,	/* Fall back to a lower FRL operating point */
+	DRM_HDMI_FRL_LTSP,	/* Training passed, wait for FRL_START */
+	DRM_HDMI_FRL_LTSL,	/* Training failed, drop to TMDS (legacy) */
+	DRM_HDMI_FRL_MON,	/* Link up, poll for re-train request */
+	DRM_HDMI_FRL_WAIT,	/* Link up, exit until next poll */
+	DRM_HDMI_FRL_STOP,	/* Link disabled, exit */
+};
+
+/*
+ * Check sink version and FLT no-timeout mode.
+ */
+static enum drm_hdmi_frl_lts
+drm_connector_hdmi_frl_lts1(struct drm_connector *connector)
+{
+	int ret;
+	u8 val;
+
+	ret = drm_scdc_readb(connector->ddc, SCDC_SINK_VERSION, &val);
+	if (ret) {
+		drm_dbg_kms(connector->dev, "FRL LTS:1 SCDC read failed: %d\n", ret);
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	if (!val) {
+		drm_dbg_kms(connector->dev, "FRL LTS:1 unsupported sink version\n");
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	/*
+	 * Advertise our SCDC source version. This is purely informational and
+	 * does not gate FRL, so failures are non-fatal.
+	 */
+	drm_scdc_set_source_version(connector, DRM_HDMI_SCDC_SOURCE_VERSION);
+
+	ret = drm_scdc_readb(connector->ddc, SCDC_SOURCE_TEST_CONFIG, &val);
+	if (ret) {
+		drm_dbg_kms(connector->dev, "FRL LTS:1 SCDC read failed: %d\n", ret);
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	connector->hdmi.scdc_work_data.flt_no_timeout = !!(val & SCDC_FLT_NO_TIMEOUT);
+
+	drm_dbg_kms(connector->dev, "FRL LTS:1 flt_no_timeout=%d\n",
+		    connector->hdmi.scdc_work_data.flt_no_timeout);
+
+	return DRM_HDMI_FRL_LTS2;
+}
+
+/*
+ * Check if sink is ready to training. Set FRL rate.
+ */
+static enum drm_hdmi_frl_lts
+drm_connector_hdmi_frl_lts2(struct drm_connector *connector)
+{
+	unsigned long timeout;
+	int ret;
+	u8 val;
+
+	ret = connector->hdmi.funcs->frl_tx_stop(connector);
+	if (ret) {
+		drm_err(connector->dev, "FRL LTS:2 tx_stop failed: %d\n", ret);
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	timeout = jiffies + msecs_to_jiffies(DRM_HDMI_FRL_TIMEOUT_MS);
+
+	while (true) {
+		if (!drm_connector_hdmi_frl_active(connector)) {
+			drm_dbg_kms(connector->dev, "FRL LTS:2 link disabled\n");
+			return DRM_HDMI_FRL_STOP;
+		}
+
+		ret = drm_scdc_readb(connector->ddc, SCDC_STATUS_FLAGS_0, &val);
+		if (ret) {
+			drm_dbg_kms(connector->dev, "FRL LTS:2 SCDC read failed: %d\n", ret);
+			return DRM_HDMI_FRL_LTSL;
+		}
+
+		if (val & SCDC_FLT_READY) {
+			u8 rate_per_lane = connector->hdmi.scdc_work_data.frl_rate_per_lane;
+			u8 lanes = connector->hdmi.scdc_work_data.frl_lanes;
+
+			ret = connector->hdmi.funcs->frl_configure(connector,
+								   rate_per_lane, lanes);
+			if (ret) {
+				drm_err(connector->dev,
+					"FRL LTS:2 configure failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			drm_dbg_kms(connector->dev, "FRL LTS:2 set rate=%ux%u\n",
+				    rate_per_lane, lanes);
+
+			/*
+			 * Disable Read Requests and allow the sink to request
+			 * re-training.
+			 */
+			if (drm_scdc_set_frl(connector, rate_per_lane, lanes, 0))
+				ret = drm_scdc_writeb(connector->ddc, SCDC_CONFIG_0, 0);
+			else
+				ret = -EIO;
+
+			if (ret) {
+				drm_dbg_kms(connector->dev,
+					    "FRL LTS:2 SCDC write failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			return DRM_HDMI_FRL_LTS3;
+		}
+
+		if (time_after(jiffies, timeout))
+			break;
+
+		msleep(20);
+	}
+
+	drm_dbg_kms(connector->dev, "FRL LTS:2 sink FLT not ready\n");
+
+	return DRM_HDMI_FRL_LTSL;
+}
+
+/*
+ * Check the per-lane LTP requests against @pattern, taking only the active
+ * lanes into account, as Ln3_LTP_req is not meaningful in 3-lane mode.
+ */
+static bool drm_hdmi_frl_ltp_all(const u8 *ltp, u8 lanes, u8 pattern)
+{
+	int i;
+
+	for (i = 0; i < min(lanes, 4); i++) {
+		if (ltp[i] != pattern)
+			return false;
+	}
+
+	return true;
+}
+
+static bool drm_hdmi_frl_ltp_any(const u8 *ltp, u8 lanes, u8 pattern)
+{
+	int i;
+
+	for (i = 0; i < min(lanes, 4); i++) {
+		if (ltp[i] == pattern)
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Conduct link training for the specified FRL rate.
+ */
+static enum drm_hdmi_frl_lts
+drm_connector_hdmi_frl_lts3(struct drm_connector *connector)
+{
+	struct drm_connector_hdmi *hdmi = &connector->hdmi;
+	struct drm_device *dev = connector->dev;
+	unsigned long timeout;
+	int ret;
+	u8 val;
+
+	timeout = jiffies + msecs_to_jiffies(DRM_HDMI_FRL_TIMEOUT_MS);
+
+	while (true) {
+		usleep_range(1000, 2000);
+
+		/* No timeout in test mode, restart the timer upon exit */
+		if (hdmi->scdc_work_data.flt_no_timeout)
+			timeout = jiffies + msecs_to_jiffies(DRM_HDMI_FRL_TIMEOUT_MS);
+		else if (time_after(jiffies, timeout))
+			break;
+
+		if (!drm_connector_hdmi_frl_active(connector)) {
+			drm_dbg_kms(dev, "FRL LTS:3 link disabled\n");
+			return DRM_HDMI_FRL_STOP;
+		}
+
+		ret = drm_scdc_readb(connector->ddc, SCDC_UPDATE_0, &val);
+		if (ret) {
+			drm_dbg_kms(dev, "FRL LTS:3 SCDC read failed: %d\n", ret);
+			return DRM_HDMI_FRL_LTSL;
+		}
+
+		if (val & SCDC_SOURCE_TEST_UPDATE) {
+			u8 test_cfg;
+
+			ret = drm_scdc_readb(connector->ddc, SCDC_SOURCE_TEST_CONFIG,
+					     &test_cfg);
+			if (ret) {
+				drm_dbg_kms(dev, "FRL LTS:3 SCDC read failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			if (hdmi->scdc_work_data.flt_no_timeout &&
+			    !(test_cfg & SCDC_FLT_NO_TIMEOUT)) {
+				drm_dbg_kms(dev, "FRL LTS:3 exit test mode\n");
+				hdmi->scdc_work_data.flt_no_timeout = false;
+			} else if (!hdmi->scdc_work_data.flt_no_timeout &&
+				   (test_cfg & SCDC_FLT_NO_TIMEOUT)) {
+				drm_dbg_kms(dev, "FRL LTS:3 enter test mode\n");
+				hdmi->scdc_work_data.flt_no_timeout = true;
+			}
+
+			/* Clear SCDC_SOURCE_TEST_UPDATE flag */
+			ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0,
+					      SCDC_SOURCE_TEST_UPDATE);
+			if (ret) {
+				drm_dbg_kms(dev, "FRL LTS:3 SCDC write failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+		}
+
+		if (val & SCDC_FLT_UPDATE) {
+			u8 lanes = hdmi->scdc_work_data.frl_lanes;
+			u8 ltp[4];
+
+			if (!drm_scdc_get_ltp_req(connector, &ltp[0], &ltp[1],
+						  &ltp[2], &ltp[3])) {
+				drm_dbg_kms(dev, "FRL LTS:3 SCDC read failed\n");
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			drm_dbg_kms(dev, "FRL LTS:3 ln0=0x%x ln1=0x%x ln2=0x%x ln3=0x%x\n",
+				    ltp[0], ltp[1], ltp[2], ltp[3]);
+
+			if (drm_hdmi_frl_ltp_all(ltp, lanes, 0xf)) {
+				drm_dbg_kms(dev, "FRL LTS:3 rate change request\n");
+				return DRM_HDMI_FRL_LTS4;
+			}
+
+			if (drm_hdmi_frl_ltp_any(ltp, lanes, 0xe)) {
+				drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
+				return DRM_HDMI_FRL_LTSL;
+			} else if (drm_hdmi_frl_ltp_any(ltp, lanes, 0x3) &&
+				   !hdmi->scdc_work_data.flt_no_timeout) {
+				drm_dbg_kms(dev, "FRL LTS:3 ignore Nyquist clock pattern\n");
+			} else {
+				ret = hdmi->funcs->frl_set_ltp(connector, ltp[0],
+							       ltp[1], ltp[2], ltp[3]);
+				if (ret) {
+					drm_err(dev, "FRL LTS:3 set_ltp failed: %d\n", ret);
+					return DRM_HDMI_FRL_LTSL;
+				}
+
+				/* FLT_update gets cleared on LTS:P entry */
+				if (drm_hdmi_frl_ltp_all(ltp, lanes, 0))
+					return DRM_HDMI_FRL_LTSP;
+			}
+
+			/* Clear FLT_update flag */
+			ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0,
+					      SCDC_FLT_UPDATE);
+			if (ret) {
+				drm_dbg_kms(dev, "FRL LTS:3 SCDC write failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+		}
+	}
+
+	drm_dbg_kms(dev, "FRL LTS:3 timed out\n");
+
+	return DRM_HDMI_FRL_LTSL;
+}
+
+/*
+ * Handle FRL rate change request from sink.
+ */
+static enum drm_hdmi_frl_lts
+drm_connector_hdmi_frl_lts4(struct drm_connector *connector)
+{
+	u8 try_rate_per_lane, try_lanes;
+	int ret;
+
+	if (!drm_scdc_calc_lower_frl(connector->hdmi.scdc_work_data.frl_rate_per_lane,
+				     connector->hdmi.scdc_work_data.frl_lanes,
+				     &try_rate_per_lane, &try_lanes)) {
+		drm_err(connector->dev, "FRL LTS:4 no lower FRL rate available\n");
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	drm_dbg_kms(connector->dev, "FRL LTS:4 switching to %ux%u\n",
+		    try_rate_per_lane, try_lanes);
+
+	ret = connector->hdmi.funcs->frl_configure(connector, try_rate_per_lane,
+						   try_lanes);
+	if (ret) {
+		drm_err(connector->dev, "FRL LTS:4 configure failed: %d\n", ret);
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	connector->hdmi.scdc_work_data.frl_rate_per_lane = try_rate_per_lane;
+	connector->hdmi.scdc_work_data.frl_lanes = try_lanes;
+
+	if (drm_scdc_set_frl(connector, try_rate_per_lane, try_lanes, 0))
+		ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0, SCDC_FLT_UPDATE);
+	else
+		ret = -EIO;
+
+	if (ret) {
+		drm_dbg_kms(connector->dev, "FRL LTS:4 SCDC write failed: %d\n", ret);
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	return DRM_HDMI_FRL_LTS3;
+}
+
+/*
+ * Training passed, wait for FRL_START.
+ */
+static enum drm_hdmi_frl_lts
+drm_connector_hdmi_frl_ltsp(struct drm_connector *connector)
+{
+	struct drm_device *dev = connector->dev;
+	unsigned long timeout;
+	int ret;
+	u8 val;
+
+	ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0, SCDC_FLT_UPDATE);
+	if (ret) {
+		drm_dbg_kms(dev, "FRL LTS:P SCDC write failed: %d\n", ret);
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	timeout = jiffies + msecs_to_jiffies(DRM_HDMI_FRL_TIMEOUT_MS);
+
+	while (true) {
+		usleep_range(1000, 2000);
+
+		if (time_after(jiffies, timeout))
+			break;
+
+		if (!drm_connector_hdmi_frl_active(connector)) {
+			drm_dbg_kms(dev, "FRL LTS:P link disabled\n");
+			return DRM_HDMI_FRL_STOP;
+		}
+
+		ret = drm_scdc_readb(connector->ddc, SCDC_UPDATE_0, &val);
+		if (ret) {
+			drm_dbg_kms(dev, "FRL LTS:P SCDC read failed: %d\n", ret);
+			return DRM_HDMI_FRL_LTSL;
+		}
+
+		if (val & SCDC_FRL_START) {
+			ret = connector->hdmi.funcs->frl_tx_start(connector);
+			if (ret) {
+				drm_err(dev, "FRL LTS:P tx_start failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0,
+					      SCDC_FRL_START);
+			if (ret) {
+				drm_dbg_kms(dev, "FRL LTS:P SCDC write failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			drm_dbg_kms(dev, "FRL LTS:P training succeeded\n");
+			return DRM_HDMI_FRL_MON;
+		}
+
+		if (val & SCDC_FLT_UPDATE) {
+			ret = connector->hdmi.funcs->frl_tx_stop(connector);
+			if (ret) {
+				drm_err(dev, "FRL LTS:P tx_stop failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0,
+					      SCDC_FLT_UPDATE);
+			if (ret) {
+				drm_dbg_kms(dev, "FRL LTS:P SCDC write failed: %d\n", ret);
+				return DRM_HDMI_FRL_LTSL;
+			}
+
+			return DRM_HDMI_FRL_LTS3;
+		}
+	}
+
+	drm_dbg_kms(dev, "FRL LTS:P timed out waiting for FRL_START\n");
+
+	return DRM_HDMI_FRL_LTSL;
+}
+
+/*
+ * Link is up, check for re-train request and re-arm the work otherwise.
+ */
+static enum drm_hdmi_frl_lts
+drm_connector_hdmi_frl_mon(struct drm_connector *connector)
+{
+	struct drm_connector_hdmi *hdmi = &connector->hdmi;
+	struct drm_device *dev = connector->dev;
+	int ret;
+	u8 val;
+
+	hdmi->scdc_work_data.flt_passed = false;
+
+	ret = drm_scdc_readb(connector->ddc, SCDC_UPDATE_0, &val);
+	if (ret) {
+		drm_dbg_kms(dev, "FRL LTS:P SCDC read failed: %d\n", ret);
+		return DRM_HDMI_FRL_LTSL;
+	}
+
+	if (val & SCDC_FLT_UPDATE) {
+		ret = hdmi->funcs->frl_tx_stop(connector);
+		if (ret) {
+			drm_err(dev, "FRL LTS:P tx_stop failed: %d\n", ret);
+			return DRM_HDMI_FRL_LTSL;
+		}
+
+		ret = drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0,
+				      SCDC_FLT_UPDATE);
+		if (ret) {
+			drm_dbg_kms(dev, "FRL LTS:P SCDC write failed: %d\n", ret);
+			return DRM_HDMI_FRL_LTSL;
+		}
+
+		return DRM_HDMI_FRL_LTS3;
+	}
+
+	hdmi->scdc_work_data.flt_passed = true;
+	schedule_delayed_work(&hdmi->scdc_work,
+			      msecs_to_jiffies(DRM_HDMI_FRL_POLL_DELAY_MS));
+
+	return DRM_HDMI_FRL_WAIT;
+}
+
+/*
+ * Make the sink leave FRL mode.  Sinks not advertising FRL support cannot be
+ * operating in this mode, hence skip accessing SCDC, which might not even be
+ * implemented, e.g. for HDMI 1.x or DVI sinks.
+ */
+static void drm_connector_hdmi_frl_reset_sink(struct drm_connector *connector)
+{
+	if (!connector->ddc || !drm_scdc_sink_supports_frl(connector))
+		return;
+
+	drm_scdc_set_frl(connector, 0, 0, 0);
+	drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0, SCDC_FLT_UPDATE);
+}
+
+/*
+ * FLT failed or FRL not selected, fallback to legacy TMDS mode.
+ */
+static void drm_connector_hdmi_frl_ltsl(struct drm_connector *connector)
+{
+	/* The FRL callbacks are only mandatory for HDMI 2.1+ sources */
+	if (!drm_connector_hdmi_frl_supported(connector))
+		return;
+
+	drm_connector_hdmi_frl_reset_sink(connector);
+
+	connector->hdmi.funcs->frl_fallback_tmds(connector);
+}
+
+static void drm_connector_hdmi_frl_flt_work(struct drm_connector *connector)
+{
+	enum drm_hdmi_frl_lts state = connector->hdmi.scdc_work_data.flt_passed ?
+				      DRM_HDMI_FRL_MON : DRM_HDMI_FRL_LTS1;
+
+	while (true) {
+		/*
+		 * Bail out as soon as the link got disabled, to avoid touching
+		 * the source hardware being concurrently torn down.
+		 */
+		if (state != DRM_HDMI_FRL_STOP &&
+		    !drm_connector_hdmi_frl_active(connector)) {
+			drm_dbg_kms(connector->dev, "FRL link disabled\n");
+			state = DRM_HDMI_FRL_STOP;
+		}
+
+		switch (state) {
+		case DRM_HDMI_FRL_LTS1:
+			state = drm_connector_hdmi_frl_lts1(connector);
+			break;
+		case DRM_HDMI_FRL_LTS2:
+			state = drm_connector_hdmi_frl_lts2(connector);
+			break;
+		case DRM_HDMI_FRL_LTS3:
+			state = drm_connector_hdmi_frl_lts3(connector);
+			break;
+		case DRM_HDMI_FRL_LTS4:
+			state = drm_connector_hdmi_frl_lts4(connector);
+			break;
+		case DRM_HDMI_FRL_LTSP:
+			state = drm_connector_hdmi_frl_ltsp(connector);
+			break;
+		case DRM_HDMI_FRL_MON:
+			state = drm_connector_hdmi_frl_mon(connector);
+			break;
+		case DRM_HDMI_FRL_LTSL:
+			drm_connector_hdmi_frl_ltsl(connector);
+			return;
+		case DRM_HDMI_FRL_WAIT:
+		case DRM_HDMI_FRL_STOP:
+			return;
+		default:
+			drm_err(connector->dev,
+				"unexpected FRL FLT state: %d\n", state);
+			state = DRM_HDMI_FRL_LTSL;
+			break;
+		}
+	}
+}
+
+/**
+ * drm_connector_hdmi_enable_frl() - Start the FRL link training state machine
+ * @connector: HDMI connector
+ * @conn_state: connector state
+ *
+ * Schedules the FLT work item. Must be called from within the atomic
+ * enable path after the source-side FRL prerequisites are in place, e.g.
+ * PHY powered, OPMODE set to FRL, etc.
+ *
+ * This is expected to be called on every enable, regardless of the link
+ * mode, as it also takes care of switching both the sink and the source,
+ * via &drm_connector_hdmi_funcs.frl_fallback_tmds, to TMDS mode when FRL is
+ * not required by @conn_state.
+ *
+ * Returns:
+ * Zero on success, including when @conn_state doesn't require FRL and the
+ * link has been switched to TMDS mode, or when the source doesn't support
+ * FRL at all, or a negative error code otherwise.
+ */
+int drm_connector_hdmi_enable_frl(struct drm_connector *connector,
+				  const struct drm_connector_state *conn_state)
+{
+	struct drm_connector_hdmi *hdmi = &connector->hdmi;
+	struct drm_device *dev = connector->dev;
+
+	if (!conn_state)
+		return -EINVAL;
+
+	if (!conn_state->hdmi.frl_rate_per_lane || !conn_state->hdmi.frl_lanes) {
+		/* Clear any stale FRL status, e.g. after a link training failure */
+		drm_connector_hdmi_disable_frl(connector);
+		drm_connector_hdmi_frl_ltsl(connector);
+		return 0;
+	}
+
+	if (!drm_connector_hdmi_frl_supported(connector)) {
+		drm_dbg_kms(dev, "Source doesn't support FRL.\n");
+		return -EINVAL;
+	}
+
+	if (!connector->ddc)
+		return -EINVAL;
+
+	if (!drm_scdc_sink_supports_frl(connector)) {
+		drm_dbg_kms(dev, "Sink doesn't support FRL.\n");
+		return -EINVAL;
+	}
+
+	drm_connector_hdmi_disable_scrambling(connector);
+
+	/*
+	 * Make sure the FLT work is idle before handing over a new link
+	 * configuration, e.g. in case FRL was left enabled after falling back
+	 * to TMDS.
+	 */
+	drm_connector_hdmi_disable_frl(connector);
+
+	if (!hdmi->scdc_work_initialized) {
+		INIT_DELAYED_WORK(&hdmi->scdc_work,
+				  drm_connector_hdmi_scdc_work);
+		hdmi->scdc_work_initialized = true;
+	}
+
+	drm_dbg_kms(dev, "Starting FRL\n");
+
+	/*
+	 * Hand over a snapshot of the link configuration to the FLT work,
+	 * which must not access @conn_state: it can be swapped and freed by
+	 * later commits while the work keeps monitoring the link, and the
+	 * work may lower the rate on sink request.
+	 */
+	hdmi->scdc_work_data.frl_rate_per_lane = conn_state->hdmi.frl_rate_per_lane;
+	hdmi->scdc_work_data.frl_lanes = conn_state->hdmi.frl_lanes;
+	hdmi->scdc_work_data.flt_passed = false;
+
+	WRITE_ONCE(hdmi->frl_enabled, true);
+
+	schedule_delayed_work(&hdmi->scdc_work, 0);
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_connector_hdmi_enable_frl);
+
+/**
+ * drm_connector_hdmi_disable_frl() - Stop and synchronise the FRL state machine
+ * @connector: HDMI connector
+ *
+ * Cancels any in-flight FLT work and waits for it to complete, then makes
+ * the sink leave FRL mode. Must be called from within the atomic disable path
+ * before tearing down the source-side FRL configuration.
+ *
+ * Returns:
+ * Zero.
+ */
+int drm_connector_hdmi_disable_frl(struct drm_connector *connector)
+{
+	struct drm_connector_hdmi *hdmi = &connector->hdmi;
+	struct drm_device *dev = connector->dev;
+
+	if (!drm_connector_hdmi_frl_active(connector))
+		return 0;
+
+	drm_dbg_kms(dev, "Disabling FRL\n");
+
+	WRITE_ONCE(hdmi->frl_enabled, false);
+
+	if (hdmi->scdc_work_initialized)
+		cancel_delayed_work_sync(&hdmi->scdc_work);
+
+	/*
+	 * The work might have been cancelled while pending, hence make sure
+	 * the sink leaves FRL mode.
+	 */
+	drm_connector_hdmi_frl_reset_sink(connector);
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_connector_hdmi_disable_frl);
diff --git a/include/drm/display/drm_hdmi_helper.h b/include/drm/display/drm_hdmi_helper.h
index 2cdd6e3bc090..0b88e4dc08c6 100644
--- a/include/drm/display/drm_hdmi_helper.h
+++ b/include/drm/display/drm_hdmi_helper.h
@@ -50,4 +50,7 @@ int
 drm_connector_hdmi_sync_scdc(struct drm_connector *connector, bool plugged,
 			     struct drm_modeset_acquire_ctx *ctx);
 
+int drm_connector_hdmi_enable_frl(struct drm_connector *connector,
+				  const struct drm_connector_state *conn_state);
+int drm_connector_hdmi_disable_frl(struct drm_connector *connector);
 #endif
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 1b83f3c87989..f19bae9701e3 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2365,6 +2365,9 @@ struct drm_connector_hdmi {
 	/**
 	 * @frl_enabled: Tracks whether HDMI 2.1 FRL is currently enabled.
 	 *
+	 * Note this remains set after a link training failure, until
+	 * drm_connector_hdmi_disable_frl() gets called.
+	 *
 	 * May be read locklessly, hence accesses must use READ_ONCE() and
 	 * WRITE_ONCE().
 	 */
@@ -2394,6 +2397,14 @@ struct drm_connector_hdmi {
 
 	/**
 	 * @scdc_work_data: Data for @scdc_work exclusive usage.
+	 *
+	 * In FRL mode, this is initialized by drm_connector_hdmi_enable_frl()
+	 * from the connector state before scheduling @scdc_work, which then
+	 * owns it until drm_connector_hdmi_disable_frl() returns.  Since the
+	 * link training may lower the FRL rate on sink request, the link
+	 * configuration may diverge from &drm_connector_state.hdmi, hence
+	 * drivers needing the actual configuration should track it through
+	 * &drm_connector_hdmi_funcs.frl_configure.
 	 */
 	struct {
 		/**
@@ -2411,6 +2422,12 @@ struct drm_connector_hdmi {
 		 * into FLT no-timeout test mode (see SCDC_FLT_NO_TIMEOUT).
 		 */
 		bool flt_no_timeout;
+
+		/**
+		 * @flt_passed: Tracks whether link training succeeded, hence
+		 * @scdc_work only monitors the link for re-train requests.
+		 */
+		bool flt_passed;
 	} scdc_work_data;
 
 	/**

-- 
2.56.0

