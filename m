Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F10606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpCZRee9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A21BA113236;
	Fri, 11 Dec 2026 08:58:16 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2D86113236
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 08:58:10 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-168de2167deso14194c88.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 00:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796979490; x=1797584290; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uzOtdrbr6W8L58VnQjmWXZODPyxrK6ggU63RJHzrGKI=;
 b=kpCZRee9mAa/y4SOkgT4yDhVxBz5b8GXlqozb4z9PHeTEXjMNxF2RXY4jP/9/5uc0N
 GVYLSmQSEJqrfwBbcjBBGTOiqRzDceOcMg7cdFhbkQ4M4kTUWgvJVVlL8EJTuSeEtGEB
 LKgDCkTlwasdtDiAeHDoR7dxCEdoBkcfiNopGesbXWO6tfSRv8EDll+cWNeHKN0iSIuD
 xSA4b4LjX4nG9Z6/0IcO69xvta/uou3c4Z/LCP4UtogEbUHufUyNoff/xzkOA8a0ZwUV
 C4bf6f+u15ztbImWcf9AjNc0TDdCCTI50VpSLZzJNS0PUCXKXF4tek2235fwyV3U/A/a
 ArRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796979490; x=1797584290;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uzOtdrbr6W8L58VnQjmWXZODPyxrK6ggU63RJHzrGKI=;
 b=Jv7R8VR1HyKaiYftR8GUzXpx2+FmojAjw+biyZTnh5LkOXya7blM2OIua7MvEMF3Lw
 p/N0sELqPrFzY5MLbNv6U+7Iqc1GZ7iCsjFzuYeXaMjUwxTbeJCyelW7N9o3nUz6ECvm
 pesj1v/jGww7+Qt4a2ZDt9yaxNJNOZBsoc4WlWvg4ftPwmlMGpqv1+btZJac7P/TA9m/
 wQWX5SlKFcFV+J77clV7iganlx64FEifh8krwnEAygtTMUQ8crgxygPE/qgR/KWfzjSA
 dNOv9VSRjUEOZ5sP3RFzlQYhusDSgJ0ICzZP8VuADAUq4tFxYcUZRaUM7M1R5E1DjnyL
 Ubpg==
X-Gm-Message-State: AB4q+uFR3uZFhod30qQT6cIrJKpql02kl0s9HFV6yjcYSsJW4W+AFSBB
 rZQDI+ES8MZauCnWg4/J57RfGkTdojhH4Q+PY28Lqs8KCT3EYfDzdPGw
X-Gm-Gg: AZFdTZfNyDtyS8YVdwDNpUkHGZvZ37NZV4CV+uH8GoZKr8fx7ldq9Kg7ldloTiVbK3N
 PI+sUWhuSuCvnkjoaBzrrvHTt22HTHbjIdSiP9owQxvKvcmONm9cN/hvU0PKiX7azs6VkivpEe5
 SnAkKJ6/3N1MIDpCe7FKVm/qFP/8dVE4eTQL7zWz0cy7QpqnitSOjaJjfjxJS1/fPsOyVi1yGvd
 7KPEVJR4Uc9xVEWA6e55t+d1NgayA1/dTFpRwXxoMjJoI5Rzh5ctWLYC5c0Cz5qxoxIMZtMxD1p
 kaUOzdv2Lk0g7Kw6aTbBaXzz/OENWBB4L9lf9uGuF8LqvZJTP2nRbRCdkTqeSGJBxO69ZRFt2km
 IzpSElmmX4sc44sC+BifvFKMxblFnh+zMSMN/B3kEzH3AIcMO35Z1XXku5RC0xuRis6mDrAHA9q
 mfYyJFvich0qUAJ9z5J3asCQ2cLNlDq6tNgfJ2LRGf5aHqD6P2G/wNmmQIcar9eJZjTIFswlPiz
 RODnwe2cfxR5z8nih3XY8xqc74apCz+eaWo5ZvVd/nUf/N1wiTytVjr844ZAZaUv+APJ9GV/yu4
 fGCszIAHMXoJNdobIkS8rsuEdevpt6ip4RW4JFbGOYrs/93BNocw7FiY3AY4
X-Received: by 2002:a05:693c:8359:b0:36d:5fbc:8c8d with SMTP id
 5a478bee46e88-389e35afeeamr2393326eec.2.1796979489938; 
 Fri, 11 Dec 2026 00:58:09 -0800 (PST)
Received: from orangepi-5-plus.lan (45.62.127.193.16clouds.com.
 [45.62.127.193]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77f760asm3576664eec.29.2026.12.11.00.57.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 00:58:09 -0800 (PST)
From: Frank Zhang <rmxpzlb@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Igor Paunovic <royalnet026@gmail.com>, Tim Surber <me@timsurber.de>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v9] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
 with PHY enable/disable
Date: Fri, 11 Dec 2026 16:57:51 +0800
Message-ID: <20261211085751.123514-1-rmxpzlb@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following panic was observed during system reboot. It can also be
triggered by the following sequence:

Enable the HDMI drm display and start audio stream on the HDMI PCM
device, then switch the HDMI drm display to disable, stop and close
audio stream.

Kernel panic - not syncing: Asynchronous SError Interrupt
CPU: 6 UID: 1000 PID: 2348 Comm: pipewire ... 7.0.5+ #4 PREEMPT(full)
Call trace:
 ...
 regmap_update_bits_base+0x70/0xa8
 dw_hdmi_qp_bridge_clear_audio_infoframe+0x3c/0x58 [dw_hdmi_qp]
 drm_bridge_connector_clear_audio_infoframe+0x2c/0x48 [drm_display_helper]
 ...
 dw_hdmi_qp_audio_disable+0x28/0xa8 [dw_hdmi_qp]
 drm_bridge_connector_audio_shutdown+0x38/0x68 [drm_display_helper]
 drm_connector_hdmi_audio_shutdown+0x28/0x40 [drm_display_helper]
 hdmi_codec_shutdown+0x60/0x90 [snd_soc_hdmi_codec]
 ...
 snd_pcm_release_substream+0xcc/0x120 [snd_pcm]
 snd_pcm_release+0x4c/0xc0 [snd_pcm]
 ...

The crash occurs when HDMI audio callbacks access registers after DRM
atomic framework disabled the PHY.

The root cause is a race condition exists between ALSA and DRM atomic
framework. During a modeset disable sequence, the DRM path disables the
PHY, while ALSA may still execute HDMI audio callbacks such as
audio_shutdown(), leading to accessing registers while the PHY is down
and eventually a kernel panic.

Use `tmds_char_rate` as PHY state indicator, and use mutex lock to
serialize PHY state transitions with HDMI audio callbacks, ensuring
registers are only accessed while the PHY is enabled.

Fixes: fd0141d1a8a2 ("drm/bridge: synopsys: Add audio support for dw-hdmi-qp")
Cc: stable@vger.kernel.org # 247695b19afc ("drm/bridge: dw-hdmi-qp: Return -EOPNOTSUPP in HDMI audio functions")
Signed-off-by: Frank Zhang <rmxpzlb@gmail.com>
Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com> # Radxa ROCK 5B (RK3588)

---
Changes in v2:
- Move drm_atomic_helper_connector_hdmi_clear_audio_infoframe() inside
  the if (hdmi->tmds_char_rate) of dw_hdmi_qp_audio_disable().
- Link to v1: https://lore.kernel.org/all/20260416093150.13853-1-rmxpzlb@gmail.com/

Changes in v3:
- Add a tmds_char_rate guard in clear_audio_infoframe path.
- Decouple write_audio_infoframe from clear_audio_infoframe.
- Balance the PKTSCHED_AMD_TX_EN bit enable/disable.
- Link to v2: https://lore.kernel.org/all/20260418101936.7731-1-rmxpzlb@gmail.com/

Changes in v4:
- Update panic stack on 7.0.5.
- Link to v3: https://lore.kernel.org/all/20260423081514.15444-1-rmxpzlb@gmail.com/

Changes in v5:
- Reuse the origin dw_hdmi_qp_bridge_clear_audio_infoframe and add
  tmds_char_rate guard in new callback function.
- Link to v4: https://lore.kernel.org/all/20260512103153.8861-1-rmxpzlb@gmail.com/

Changes in v6:
- Add mutex and state to serialize HDMI audio callbacks with the PHY enable/disable.
- Link to v5: https://lore.kernel.org/all/20260908070220.41574-1-rmxpzlb@gmail.com/

Changes in v7:
- Update commit message, add more triggering sequences.
- Rebase patch to mainline v7.4-rc2, clean up the connector reference in
  phy init fail path.
- Link to v6: https://lore.kernel.org/lkml/20260915103433.13163-1-rmxpzlb@gmail.com/

Changes in v8:
- Reuse tmds_char_rate & mutex in dw_hdmi_qp as phy indicator and lock.
- Reduce lock scope in atomic enable/disable.
- Rebase patch to branch: drm-misc-next.
- Link to v7: https://lore.kernel.org/all/20261112101155.47777-1-rmxpzlb@gmail.com/

Changes in v9:
- Drop the first trigger case.
- Modify mutex comment in struct dw_hdmi_qp.
- Simplify tmds_char_rate assignment in dw_hdmi_qp_bridge_atomic_enable().
- Add backport dependency commit to Cc: stable@vger.kernel.org.
- Drop Tested-by tags from Igor Paunovic & Tim Surber due to lock changes.
  A new round of testing would be appreciated.
- Add Reviewed-by and Tested-by tags from Cristian Ciocaltea.
- Link to v8: https://lore.kernel.org/all/20261207102634.179537-1-rmxpzlb@gmail.com/

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index 984220928836..50fcbff7c416 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -82,7 +82,10 @@ struct dw_hdmi_qp {
 	struct regmap *regm;
 	int main_irq;
 
-	/* Guards curr_conn between atomic hooks and HPD notify readers */
+	/*
+	 * Guards curr_conn and tmds_char_rate, which are updated by the atomic
+	 * hooks and read from the HPD notify and HDMI audio paths.
+	 */
 	struct mutex mutex;
 	struct drm_connector *curr_conn;
 	unsigned long tmds_char_rate;
@@ -262,6 +265,7 @@ static int dw_hdmi_qp_audio_enable(struct drm_bridge *bridge,
 {
 	struct dw_hdmi_qp *hdmi = dw_hdmi_qp_from_bridge(bridge);
 
+	guard(mutex)(&hdmi->mutex);
 	if (!hdmi->tmds_char_rate)
 		return -EOPNOTSUPP;
 
@@ -278,23 +282,24 @@ static int dw_hdmi_qp_audio_prepare(struct drm_bridge *bridge,
 	struct dw_hdmi_qp *hdmi = dw_hdmi_qp_from_bridge(bridge);
 	bool ref2stream = false;
 
-	if (!hdmi->tmds_char_rate)
-		return -EOPNOTSUPP;
+	scoped_guard(mutex, &hdmi->mutex) {
+		if (!hdmi->tmds_char_rate)
+			return -EOPNOTSUPP;
 
-	if (fmt->bit_clk_provider | fmt->frame_clk_provider) {
-		dev_err(hdmi->dev, "unsupported clock settings\n");
-		return -EINVAL;
-	}
+		if (fmt->bit_clk_provider | fmt->frame_clk_provider) {
+			dev_err(hdmi->dev, "unsupported clock settings\n");
+			return -EINVAL;
+		}
 
-	if (fmt->bit_fmt == SNDRV_PCM_FORMAT_IEC958_SUBFRAME_LE)
-		ref2stream = true;
+		if (fmt->bit_fmt == SNDRV_PCM_FORMAT_IEC958_SUBFRAME_LE)
+			ref2stream = true;
 
-	dw_hdmi_qp_set_audio_interface(hdmi, fmt, hparms);
-	dw_hdmi_qp_set_sample_rate(hdmi, hdmi->tmds_char_rate, hparms->sample_rate);
-	dw_hdmi_qp_set_channel_status(hdmi, hparms->iec.status, ref2stream);
-	drm_atomic_helper_connector_hdmi_update_audio_infoframe(connector, &hparms->cea);
+		dw_hdmi_qp_set_audio_interface(hdmi, fmt, hparms);
+		dw_hdmi_qp_set_sample_rate(hdmi, hdmi->tmds_char_rate, hparms->sample_rate);
+		dw_hdmi_qp_set_channel_status(hdmi, hparms->iec.status, ref2stream);
+	}
 
-	return 0;
+	return drm_atomic_helper_connector_hdmi_update_audio_infoframe(connector, &hparms->cea);
 }
 
 static void dw_hdmi_qp_audio_disable_regs(struct dw_hdmi_qp *hdmi)
@@ -323,6 +328,7 @@ static void dw_hdmi_qp_audio_disable(struct drm_bridge *bridge,
 
 	drm_atomic_helper_connector_hdmi_clear_audio_infoframe(connector);
 
+	guard(mutex)(&hdmi->mutex);
 	if (hdmi->tmds_char_rate)
 		dw_hdmi_qp_audio_disable_regs(hdmi);
 }
@@ -560,7 +566,6 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
 		mode = &crtc_state->mode;
 
 		op_mode = 0;
-		hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;
 
 		ret = drm_connector_hdmi_enable_scrambling(connector, conn_state);
 		if (ret)
@@ -578,11 +583,14 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
 		dev_dbg(hdmi->dev, "%s mode=DVI\n", __func__);
 	}
 
+	hdmi->phy.ops->init(hdmi, hdmi->phy.data);
+
 	drm_connector_get(connector);
-	scoped_guard(mutex, &hdmi->mutex)
+	scoped_guard(mutex, &hdmi->mutex) {
 		hdmi->curr_conn = connector;
-
-	hdmi->phy.ops->init(hdmi, hdmi->phy.data);
+		if (!op_mode)
+			hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;
+	}
 
 	dw_hdmi_qp_mod(hdmi, HDCP2_BYPASS, HDCP2_BYPASS, HDCP2LOGIC_CONFIG0);
 	dw_hdmi_qp_mod(hdmi, op_mode, OPMODE_DVI, LINK_CONFIG0);
@@ -601,10 +609,9 @@ static void dw_hdmi_qp_bridge_atomic_disable(struct drm_bridge *bridge,
 			drm_connector_put(hdmi->curr_conn);
 			hdmi->curr_conn = NULL;
 		}
+		hdmi->tmds_char_rate = 0;
 	}
 
-	hdmi->tmds_char_rate = 0;
-
 	connector = drm_atomic_get_old_connector_for_encoder(state, bridge->encoder);
 	drm_connector_hdmi_disable_scrambling(connector);
 
@@ -699,10 +706,8 @@ static int dw_hdmi_qp_bridge_clear_spd_infoframe(struct drm_bridge *bridge)
 	return 0;
 }
 
-static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
+static int dw_hdmi_qp_clear_audio_infoframe_regs(struct dw_hdmi_qp *hdmi)
 {
-	struct dw_hdmi_qp *hdmi = bridge->driver_private;
-
 	dw_hdmi_qp_mod(hdmi, 0,
 		       PKTSCHED_ACR_TX_EN |
 		       PKTSCHED_AUDS_TX_EN |
@@ -712,6 +717,17 @@ static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
 	return 0;
 }
 
+static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+
+	guard(mutex)(&hdmi->mutex);
+	if (!hdmi->tmds_char_rate)
+		return 0;
+
+	return dw_hdmi_qp_clear_audio_infoframe_regs(hdmi);
+}
+
 static void dw_hdmi_qp_write_pkt(struct dw_hdmi_qp *hdmi, const u8 *buffer,
 				 size_t start, size_t len, unsigned int reg)
 {
@@ -806,7 +822,11 @@ static int dw_hdmi_qp_bridge_write_audio_infoframe(struct drm_bridge *bridge,
 {
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
 
-	dw_hdmi_qp_bridge_clear_audio_infoframe(bridge);
+	guard(mutex)(&hdmi->mutex);
+	if (!hdmi->tmds_char_rate)
+		return -EOPNOTSUPP;
+
+	dw_hdmi_qp_clear_audio_infoframe_regs(hdmi);
 
 	/*
 	 * AUDI_CONTENTS0: { RSV, HB2, HB1, RSV }
-- 
2.56.1

