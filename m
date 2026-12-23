Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6ED606A337
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IH0iGCRM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F053B10F920;
	Wed, 23 Dec 2026 12:41:09 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 938B610F6AC
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029525;
 bh=aSpb31Cja8duIHJOvCz8dvDkAGHsh7IN/NR+wld3q+A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=IH0iGCRMv8Se6MQEmA98Rbitv7/wHdbKwl6V1xfEl2x8EPABxAMjmszZbq+8jjBn9
 UPLCdxuL7LE86BtT2FnLSGQ5S6r2UaC/0VGrLvayH552Yw3qC9BUgtJkmVm+3+J/wR
 P8TEi6WXdsQEO9eEW0N3U0CqUJ+NZO74FH+ClsQbQioULrQ5kzE5FmmZma/1vrog4V
 6E9JYzrNy4n4PAJf8A6y9WMqh79AHUhbSKodV0MXEduUCc9GJRh5mzWZ6vJX6ZcOUc
 ScDrAvdK0Ew0vuZJ/lvEzrOKo66cY2IZje641XLA95YYkhtRu1mPF2uHEEsi/bphPR
 C6kLkBWJbxiWg==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id BF76617E11EF;
 Wed, 23 Dec 2026 13:38:45 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:33 +0200
Subject: [PATCH 05/27] drm/display: scdc-helper: Add FRL link training
 control functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-5-ec4c74878c2e@collabora.com>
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

Provide the SCDC primitives required by the source to run the FRL link
training procedure:

- drm_scdc_set_frl() to program the FRL rate and TxFFE levels into the
  sink's SCDC CONFIG_1 register
- drm_scdc_get_ltp_req() to read the per-lane Link Training Patterns
  requested by the sink
- drm_scdc_calc_lower_frl() to compute the next lower FRL rate, as
  needed when the sink requests a rate fallback

Note that only the HDMI 2.1 FRL rates are supported for now, as the
encoding of the HDMI 2.2 specific ones in the SCDC FRL_Rate field is
left as reserved in the current definitions.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_scdc_helper.c | 142 ++++++++++++++++++++++++++++++
 include/drm/display/drm_scdc_helper.h     |   7 ++
 2 files changed, 149 insertions(+)

diff --git a/drivers/gpu/drm/display/drm_scdc_helper.c b/drivers/gpu/drm/display/drm_scdc_helper.c
index 74388481fc55..cda1269d4b74 100644
--- a/drivers/gpu/drm/display/drm_scdc_helper.c
+++ b/drivers/gpu/drm/display/drm_scdc_helper.c
@@ -25,6 +25,7 @@
 #include <linux/debugfs.h>
 #include <linux/delay.h>
 #include <linux/export.h>
+#include <linux/hdmi.h>
 #include <linux/i2c.h>
 #include <linux/minmax.h>
 #include <linux/overflow.h>
@@ -595,3 +596,144 @@ void drm_scdc_debugfs_init(struct drm_connector *connector, struct dentry *root)
 	debugfs_create_file("scdc_status", 0444, root, connector, &scdc_status_fops);
 }
 EXPORT_SYMBOL(drm_scdc_debugfs_init);
+
+/*
+ * FRL rate/lanes pairs indexed by the SCDC FRL_Rate field values.
+ * Only the HDMI 2.1 configurations are supported for now.
+ */
+static const struct {
+	u8 rate_per_lane;
+	u8 lanes;
+} drm_scdc_frl_rates[] = {
+	[SCDC_FRL_RATE_OFF]  = {  0, 0 },
+	[SCDC_FRL_RATE_3X3]  = {  3, 3 },
+	[SCDC_FRL_RATE_6X3]  = {  6, 3 },
+	[SCDC_FRL_RATE_6X4]  = {  6, 4 },
+	[SCDC_FRL_RATE_8X4]  = {  8, 4 },
+	[SCDC_FRL_RATE_10X4] = { 10, 4 },
+	[SCDC_FRL_RATE_12X4] = { 12, 4 },
+};
+
+static int drm_scdc_frl_rate_to_config(u8 rate_per_lane, u8 lanes)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(drm_scdc_frl_rates); i++) {
+		if (drm_scdc_frl_rates[i].rate_per_lane == rate_per_lane &&
+		    drm_scdc_frl_rates[i].lanes == lanes)
+			return i;
+	}
+
+	return -EINVAL;
+}
+
+/**
+ * drm_scdc_set_frl - set FRL rate and FFE
+ * @connector: connector
+ * @rate_per_lane: FRL rate for a single lane (Gbps)
+ * @lanes: FRL lane count (3 or 4)
+ * @max_ffe_level: max TxFFE level for the indicated FRL rate (0..3)
+ *
+ * Writes the FRL_Rate and FFE_Levels fields of the sink's SCDC CONFIG_1
+ * register, according to @rate_per_lane x @lanes and @max_ffe_level,
+ * respectively.  Passing 0 for both @rate_per_lane and @lanes disables FRL.
+ *
+ * Note that only the HDMI 2.1 FRL rates are currently supported.
+ *
+ * Returns:
+ * True if write is successful, false otherwise.
+ */
+bool drm_scdc_set_frl(struct drm_connector *connector,
+		      u8 rate_per_lane, u8 lanes, u8 max_ffe_level)
+{
+	u8 config;
+	int ret;
+
+	ret = drm_scdc_frl_rate_to_config(rate_per_lane, lanes);
+	if (ret < 0 || max_ffe_level > HDMI_2_1_FRL_FFE_LEVEL_MAX) {
+		drm_scdc_dbg(connector, "Invalid FRL config: rate=%ux%u ffe=%u\n",
+			     rate_per_lane, lanes, max_ffe_level);
+		return false;
+	}
+
+	config = FIELD_PREP(SCDC_FRL_RATE, ret) |
+		 FIELD_PREP(SCDC_FFE_LEVELS, max_ffe_level);
+
+	ret = drm_scdc_writeb(connector->ddc, SCDC_CONFIG_1, config);
+	if (ret < 0) {
+		drm_scdc_dbg(connector, "Failed to set FRL: %d\n", ret);
+		return false;
+	}
+
+	return true;
+}
+EXPORT_SYMBOL(drm_scdc_set_frl);
+
+/**
+ * drm_scdc_calc_lower_frl - compute a reduced bandwidth FRL rate
+ * @in_rate_per_lane: input FRL rate for a single lane (Gbps)
+ * @in_lanes: input FRL lane count (3 or 4)
+ * @out_rate_per_lane: output FRL rate for a single lane (Gbps)
+ * @out_lanes: output FRL lane count (3 or 4)
+ *
+ * Determines the FRL rate configuration with the highest bandwidth that is
+ * still lower than the bandwidth of the given input configuration, and
+ * stores it in @out_rate_per_lane and @out_lanes.
+ *
+ * Note that only the HDMI 2.1 FRL rates are currently supported.
+ *
+ * Returns:
+ * True if computation was successful, false otherwise.
+ */
+bool drm_scdc_calc_lower_frl(u8 in_rate_per_lane, u8 in_lanes,
+			     u8 *out_rate_per_lane, u8 *out_lanes)
+{
+	int ret;
+
+	ret = drm_scdc_frl_rate_to_config(in_rate_per_lane, in_lanes);
+	if (ret <= SCDC_FRL_RATE_3X3)
+		return false;
+
+	*out_rate_per_lane = drm_scdc_frl_rates[ret - 1].rate_per_lane;
+	*out_lanes = drm_scdc_frl_rates[ret - 1].lanes;
+
+	return true;
+}
+EXPORT_SYMBOL(drm_scdc_calc_lower_frl);
+
+/**
+ * drm_scdc_get_ltp_req - read LTP requested by the sink for FRL lanes
+ * @connector: connector
+ * @ln0: output LTP request for FRL lane 0
+ * @ln1: output LTP request for FRL lane 1
+ * @ln2: output LTP request for FRL lane 2
+ * @ln3: output LTP request for FRL lane 3
+ *
+ * Reads over SCDC the Link Training Pattern (LTP) requested by the sink for
+ * each of the four FRL lanes and stores the values in @ln0..@ln3.
+ *
+ * Returns:
+ * True on success, false otherwise.
+ */
+bool drm_scdc_get_ltp_req(struct drm_connector *connector,
+			  u8 *ln0, u8 *ln1, u8 *ln2, u8 *ln3)
+{
+	u8 status[2];
+	int ret;
+
+	/* STATUS_FLAGS_1 and STATUS_FLAGS_2 are adjacent, read both at once */
+	ret = drm_scdc_read(connector->ddc, SCDC_STATUS_FLAGS_1, status,
+			    sizeof(status));
+	if (ret < 0) {
+		drm_scdc_dbg(connector, "Failed to read LTP requests: %d\n", ret);
+		return false;
+	}
+
+	*ln0 = FIELD_GET(SCDC_LN_EVEN_TRAIN_PTRN, status[0]);
+	*ln1 = FIELD_GET(SCDC_LN_ODD_TRAIN_PTRN, status[0]);
+	*ln2 = FIELD_GET(SCDC_LN_EVEN_TRAIN_PTRN, status[1]);
+	*ln3 = FIELD_GET(SCDC_LN_ODD_TRAIN_PTRN, status[1]);
+
+	return true;
+}
+EXPORT_SYMBOL(drm_scdc_get_ltp_req);
diff --git a/include/drm/display/drm_scdc_helper.h b/include/drm/display/drm_scdc_helper.h
index 6a8be1f16ce0..d8007e9d8ebf 100644
--- a/include/drm/display/drm_scdc_helper.h
+++ b/include/drm/display/drm_scdc_helper.h
@@ -174,4 +174,11 @@ int drm_scdc_read_state(struct drm_connector *connector,
 			struct drm_scdc_state *state);
 void drm_scdc_debugfs_init(struct drm_connector *connector, struct dentry *root);
 
+bool drm_scdc_set_frl(struct drm_connector *connector,
+		      u8 rate_per_lane, u8 lanes, u8 max_ffe_level);
+bool drm_scdc_calc_lower_frl(u8 in_rate_per_lane, u8 in_lanes,
+			     u8 *out_rate_per_lane, u8 *out_lanes);
+bool drm_scdc_get_ltp_req(struct drm_connector *connector,
+			  u8 *ln0, u8 *ln1, u8 *ln2, u8 *ln3);
+
 #endif

-- 
2.56.0

