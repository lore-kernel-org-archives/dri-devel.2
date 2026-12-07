Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E996F606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0Y+iHdH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AC9A10F1B9;
	Mon,  7 Dec 2026 10:27:03 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB3EB10F1B6
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:26:56 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b5d5f4672dso107466c88.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 02:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796639216; x=1797244016; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RR3MM08nadh+LsB0gWrKSIFHZTgOtVGmzAJ4pseLf2w=;
 b=W0Y+iHdHYpcAISNvfjrtKI7MNjiNAPlhBsLDsQQMWGpH/3PQdqn5Mj69GLKoHIktMJ
 4K5mN+m48agCuAS7/s+0cvriQjvHigfigwy9jM4fdhIjq4FZDEs+E3xQ/bnMYt+d5p6j
 lc6sNAYkosM4zCEH9o0mSalTxR0V2dxpTpzFUkQhmA0Eqc2fzkBQZWp83pXvKwS/vxgn
 ZGZTnU9zqIJ1iICWMCiyAksNq+FYWvWYETJ6714TLzR2XjRLLBDzIUL3v+E6Fv1swEzE
 O/htJxsp+YjSVEQ9+mstA0KakuyaOMHCtonO3vk4JNxT7ljCJWB85h/OEErWdZXtlfud
 0Vhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796639216; x=1797244016;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RR3MM08nadh+LsB0gWrKSIFHZTgOtVGmzAJ4pseLf2w=;
 b=nGWP8HJCT8aBTsp5OJ2JDZayMa4xmwbFT5WLZu8Ap4wGs/cQzkZ+PkZupzZZv5GhR4
 6O+fmNrNkEk0UZzL5+FBdaSdBiPCn4VbPkkKAXtV/xSRJ+Qd4FPNrZl19O/UkW2DrUci
 LR3nIpy+yms1cYX63VEIV1gnrz3YZNsKieT78GRSkEz3Z6WPOkZtBaWG8ZmcbJMFXWnq
 +3HStlm7RiT/uiethIF5I6PxvOYn0BzmU3FXDxOX3Nd5BpK8pR57EmRjf72ohnG04le0
 yqE1wM8+yoqEqcSSys+xYwBbSxUVdBsylm3FdUaIBupJEC3A3iZ5lejclJNKdxPmcAIg
 T6hw==
X-Gm-Message-State: AB4q+uGDwz3N2wrXgpT2AGojv3nY/+HqAwf/Cwf0z4ecE2TzROOk1Z3x
 aXsxQlYLXEI6KBxiiSBCcKP8Kmse1jO4f6kSkK4InLYHJecA/b1NBHZu
X-Gm-Gg: AZFdTZe7DiXDHrGpohMsjc3j5Su3shdETGlUOCRPfhfqFx8ks8KjMcZ4MPB8f9Wl7F6
 SisfNGYBxLNJcpAzqIOVY1yTvXLtnUGjG2DaKQAAQNBQejccOk3CkEE7GkZWZDkWYWqqUbFhmd6
 IAhlFSFHEh/IeRCDa6/+Vw+CXIbwANb2SdpvC7kDYGi6l3NPsa96SzrFaoeUTaOQapgQJz9jyGc
 iRPYzQu3Y6t+80vow58wWq/LDwnsHtu7AMB86yI4ik4ujTjsOWS8ebTZJYFCd+LDNXm8fpYzaV2
 Lc1YpVc7RS4WdCKBKzCErLpSQa9aUvLG5+3lPD0KGDofKLNXm6Z4rHJ8MptpzYgbSmh5yehop7E
 QMdr8w/+0IenkvKi2UNgAndgI12S/0GFD2CwU+PKTpro9ChiBWe/OwJbUNToXRuIoQthEriBgRD
 wO/BZxrCqh4qO456izmuOhPROn5bQto1/8cngaRyfg3dNr7S6SUPNaiHFR6LiCVsf8AYSnSQtIN
 HItbJQJaQwHhfXj3q+Ei9usQU3MFQF6dMckKdcyzbL+C6f6DpOWRxottJK4XyxYwGLId2tdtIIy
 ocBdolAtTizVK+nBXoQVgklufR84EXzXJIDiqkWBrQmL9SUmNyYm8I6dXI9aR4MI
X-Received: by 2002:a05:693c:83c4:10b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-3876045daebmr13096227eec.0.1796639215438; 
 Mon, 07 Dec 2026 02:26:55 -0800 (PST)
Received: from fedora (45.62.127.193.16clouds.com. [45.62.127.193])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bc9fsm39109148eec.6.2026.12.07.02.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:26:54 -0800 (PST)
From: Frank Zhang <rmxpzlb@gmail.com>
To: hjc@rock-chips.com, heiko@sntech.de, andyshrk@163.com,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 luca.ceresoli@bootlin.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, cristian.ciocaltea@collabora.com, royalnet026@gmail.com,
 me@timsurber.de
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, stable@vger.kernel.org
Subject: [PATCH v8] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
 with PHY enable/disable
Date: Mon,  7 Dec 2026 18:26:33 +0800
Message-ID: <20261207102634.179537-1-rmxpzlb@gmail.com>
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

The following panic was observed during system reboot, it can also be
triggered by the following sequences:

- Disable the HDMI drm display, open and close the HDMI PCM device.
- Enable the HDMI drm display and start audio stream on the HDMI PCM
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
Cc: stable@vger.kernel.org

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5 Plus (RK3588)
Tested-by: Tim Surber <me@timsurber.de> # FriendlyElec CM3588 NAS (RK3588)
Signed-off-by: Frank Zhang <rmxpzlb@gmail.com>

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

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index 984220928836..926032298efd 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -82,7 +82,10 @@ struct dw_hdmi_qp {
 	struct regmap *regm;
 	int main_irq;
 
-	/* Guards curr_conn between atomic hooks and HPD notify readers */
+	/*
+	 * Guards curr_conn between atomic hooks and HPD notify readers
+	 * Guards tmds_char_rate between atomic enable/disable and audio callbacks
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
@@ -578,12 +583,13 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
 		dev_dbg(hdmi->dev, "%s mode=DVI\n", __func__);
 	}
 
-	drm_connector_get(connector);
-	scoped_guard(mutex, &hdmi->mutex)
-		hdmi->curr_conn = connector;
-
 	hdmi->phy.ops->init(hdmi, hdmi->phy.data);
 
+	drm_connector_get(connector);
+	scoped_guard(mutex, &hdmi->mutex) {
+		hdmi->curr_conn = connector;
+		hdmi->tmds_char_rate = (op_mode ? 0 : conn_state->hdmi.tmds_char_rate);
+	}
 	dw_hdmi_qp_mod(hdmi, HDCP2_BYPASS, HDCP2_BYPASS, HDCP2LOGIC_CONFIG0);
 	dw_hdmi_qp_mod(hdmi, op_mode, OPMODE_DVI, LINK_CONFIG0);
 
@@ -601,10 +607,9 @@ static void dw_hdmi_qp_bridge_atomic_disable(struct drm_bridge *bridge,
 			drm_connector_put(hdmi->curr_conn);
 			hdmi->curr_conn = NULL;
 		}
+		hdmi->tmds_char_rate = 0;
 	}
 
-	hdmi->tmds_char_rate = 0;
-
 	connector = drm_atomic_get_old_connector_for_encoder(state, bridge->encoder);
 	drm_connector_hdmi_disable_scrambling(connector);
 
@@ -699,10 +704,8 @@ static int dw_hdmi_qp_bridge_clear_spd_infoframe(struct drm_bridge *bridge)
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
@@ -712,6 +715,17 @@ static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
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
@@ -806,7 +820,11 @@ static int dw_hdmi_qp_bridge_write_audio_infoframe(struct drm_bridge *bridge,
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

