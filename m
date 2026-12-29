Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93661606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkQh4X/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A01E310F7C7;
	Tue, 29 Dec 2026 16:15:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BBD210F674;
 Tue, 29 Dec 2026 16:14:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C1D4C41941;
 Tue, 29 Dec 2026 16:14:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798560895;
 b=Bs1EqcvUQ0u6S/xWuB/VHauXMCKI3UDJzrx57KwNWTPu+yLLza3kIlzGk6v83XUqDWgk
 3iR9dx82VEKPupoX+mUmYUOd39rkJe+/qJP9AhgxMFXogFziyCP/SSBRUEEvViXFyDF7G
 O/O4PJfFLYjlgCJnB34EIDdWpoqTzHwwIDF2rId4T5nUw2vXL9pNkLMvu7zSDys8awBtK
 6m+ND6/yhQ0u8JNk6Ur3T+20ANwXtEEpqN3P/30dXDeo9LGE8QW944DaLsiOxkylJcMbj
 euDGv+2WSIB5v62BCbavbyP2tnBV21PGoFrnoKpY2z5u83tTkA2gnPq9j6D7I0cyAuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798560895;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=uqPHQ3WdkbheWJacll3vLPRZ9s9JYirdSCDNRRndxf0=;
 b=ybXtcH3vC9b/YQr/z7Zepj0TmUzfzAwEEJH38R6QFblU23cZlbnauzJ9HM7oK8dJ/CRE
 9s0Jwf8Lrpxl/sbOczvvNpdPYf5fr9INrd3us3uaQqNh6ebcCKGg4fGyeUB6InDAAFpkZ
 hX7CCtDYvgYjP93ikYl41dj93r17kW6ezO4IsC69+QWXjCmyxhO+pOB4UJRyZMfdvpKT1
 /9naK2iFlYFN+35PSrfRdoc8rHh4je3tpfghR8e9gFZqdh2zfZOqREppYDsTfDxjOOunI
 XgCV7h3g+aTLcCZ54yUwaqQLklhyJWk6FsS359QB4TonXe34oitedR6S9CMEI+u6xiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 208721F000DE;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560895;
 bh=uqPHQ3WdkbheWJacll3vLPRZ9s9JYirdSCDNRRndxf0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SkQh4X/J2GqWVhZECz4GocNM5fmgp3YSSbNEcU1kt00vDLQlHyKlvRyVD2a9jpUEK
 AkKnKcI7stWnuoP5YAt0jg+ZooVt5RH8POBpyfDg9IianvY4MtmYSRiqbFcHXkbDVV
 McHUG1o/2zUgiZImC2e+bJ1i9bvnpOPpUqJA+C8QHajAdGl+CSMaB23m24IIeh9j48
 M7OinXGnvQDpgabEaBSRHJ6AyiNKLE2J6YSe6VjsGtHYk+MOEAvLOJlX+7tXK7wZuD
 wW4XJLEyPHqtxk9En2navMN+rOoN/UhsXjYmYsiN9SfjrCSIeM5daOm8ZA/BieQtcG
 kiWTkHwzCcMPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9F82658741;
 Tue, 29 Dec 2026 16:14:53 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:14:30 +0200
Subject: [PATCH v2 05/10] drm/msm/hdmi: stop storing the connector in
 struct hdmi
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-drm-msm-bridge-connectors-v2-5-24c961ad07cc@oss.qualcomm.com>
References: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
In-Reply-To: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: Phong LE <ple@baylibre.com>, Francesco Dolcini <francesco@dolcini.it>, 
 Russell King <linux@armlinux.org.uk>, 
 Douglas Anderson <dianders@chromium.org>, 
 Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, platform-driver-x86@vger.kernel.org, 
 linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8450;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vuRRi6Q5p1CAHnkA70eXv2JQxivz7s6KOgGRJl18MD8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bxneKovTnKDRffXPX23vP7WkXS1bs8bn0dqVMZZIRjn
 K5tOnupk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATudfD/t+h78Me0RDzKzaO
 nobTrXNO2YtlFwS8tT/mc8Rlbb76ohdqe0+EWhf8UZsVWVTGX924MPcl4yrRKbNfsohmdwWX3l7
 SoZDqf1O8acK8pc2yfeXffk3+ufTR4/DZ8fWzZXast/o98cuKWHamlBenz756LZb4mDuT15Tp29
 Fm9hnuyvZZXu92aatEx59qNJH7EWwR36MS+3fNO6EJ7cWaXRc4PAPqQ7+m+4hk8592ORBYEJ8RF
 /dXspvzruvmN90vqh/n2FUuKYy127rNT7j4K1eGwP393bfmfOKwPs4mn3xIalFCpKOEgH1Lu8C9
 orsLZzy9zvOp2Fm2NEB+V/Qq3X2fxG+9PubrIPL7hNZHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The HDMI driver stores the drm_connector in struct hdmi so that a few
call sites can check connector->display_info.is_hdmi, and so that the
hotplug work can pass a connector to drm_bridge_detect(). This couples
the HDMI block to a connector it does not own.

Pass the connector to msm_hdmi_audio_update() and the sink type to
msm_hdmi_set_mode(). The atomic bridge callbacks take the connector from
the atomic state, the audio and the HPD callbacks get it as an argument.

The hotplug work now calls msm_hdmi_bridge_detect() directly, which
ignores its connector argument anyway, and the connector becomes local
to msm_hdmi_modeset_init().

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 19 +++++++++----------
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  5 ++---
 drivers/gpu/drm/msm/hdmi/hdmi_audio.c  |  8 ++++----
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 15 +++++++++------
 drivers/gpu/drm/msm/hdmi/hdmi_hpd.c    |  6 +++---
 5 files changed, 27 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..03cff57efe1c 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -18,7 +18,7 @@
 #include "msm_kms.h"
 #include "hdmi.h"
 
-void msm_hdmi_set_mode(struct hdmi *hdmi, bool power_on)
+void msm_hdmi_set_mode(struct hdmi *hdmi, bool power_on, bool is_hdmi)
 {
 	u32 ctrl = 0;
 	unsigned long flags;
@@ -26,7 +26,7 @@ void msm_hdmi_set_mode(struct hdmi *hdmi, bool power_on)
 	spin_lock_irqsave(&hdmi->reg_lock, flags);
 	if (power_on) {
 		ctrl |= HDMI_CTRL_ENABLE;
-		if (!hdmi->connector->display_info.is_hdmi) {
+		if (!is_hdmi) {
 			ctrl |= HDMI_CTRL_HDMI;
 			hdmi_write(hdmi, REG_HDMI_CTRL, ctrl);
 			ctrl &= ~HDMI_CTRL_HDMI;
@@ -162,6 +162,7 @@ static int msm_hdmi_init(struct hdmi *hdmi)
 int msm_hdmi_modeset_init(struct hdmi *hdmi,
 		struct drm_device *dev, struct drm_encoder *encoder)
 {
+	struct drm_connector *connector = NULL;
 	int ret;
 
 	hdmi->dev = dev;
@@ -182,11 +183,11 @@ int msm_hdmi_modeset_init(struct hdmi *hdmi,
 		}
 	}
 
-	hdmi->connector = drm_bridge_connector_init(hdmi->dev, encoder);
-	if (IS_ERR(hdmi->connector)) {
-		ret = PTR_ERR(hdmi->connector);
+	connector = drm_bridge_connector_init(hdmi->dev, encoder);
+	if (IS_ERR(connector)) {
+		ret = PTR_ERR(connector);
 		DRM_DEV_ERROR(dev->dev, "failed to create HDMI connector: %d\n", ret);
-		hdmi->connector = NULL;
+		connector = NULL;
 		goto fail;
 	}
 
@@ -202,10 +203,8 @@ int msm_hdmi_modeset_init(struct hdmi *hdmi,
 	return 0;
 
 fail:
-	if (hdmi->connector) {
-		hdmi->connector->funcs->destroy(hdmi->connector);
-		hdmi->connector = NULL;
-	}
+	if (connector)
+		connector->funcs->destroy(connector);
 
 	return ret;
 }
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 13eabd6dbec1..e0a93b36518d 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -59,7 +59,6 @@ struct hdmi {
 	struct device *phy_dev;
 
 	struct i2c_adapter *i2c;
-	struct drm_connector *connector;
 	struct drm_bridge *bridge;
 
 	struct drm_bridge *next_bridge;
@@ -100,7 +99,7 @@ struct hdmi_bridge {
 };
 #define to_hdmi_bridge(x) container_of(x, struct hdmi_bridge, base)
 
-void msm_hdmi_set_mode(struct hdmi *hdmi, bool power_on);
+void msm_hdmi_set_mode(struct hdmi *hdmi, bool power_on, bool is_hdmi);
 
 static inline void hdmi_write(struct hdmi *hdmi, u32 reg, u32 data)
 {
@@ -218,7 +217,7 @@ static inline int msm_hdmi_pll_8998_init(struct platform_device *pdev)
 struct hdmi_codec_daifmt;
 struct hdmi_codec_params;
 
-int msm_hdmi_audio_update(struct hdmi *hdmi);
+int msm_hdmi_audio_update(struct hdmi *hdmi, struct drm_connector *connector);
 int msm_hdmi_bridge_audio_prepare(struct drm_bridge *bridge,
 				  struct drm_connector *connector,
 				  struct hdmi_codec_daifmt *daifmt,
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_audio.c b/drivers/gpu/drm/msm/hdmi/hdmi_audio.c
index 249c167ab04d..973b91c2ac4d 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_audio.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_audio.c
@@ -13,13 +13,13 @@
 
 #include "hdmi.h"
 
-int msm_hdmi_audio_update(struct hdmi *hdmi)
+int msm_hdmi_audio_update(struct hdmi *hdmi, struct drm_connector *connector)
 {
 	struct hdmi_audio *audio = &hdmi->audio;
 	bool enabled = audio->enabled;
 	u32 acr_pkt_ctrl, vbi_pkt_ctrl, aud_pkt_ctrl, audio_config;
 
-	if (!hdmi->connector->display_info.is_hdmi)
+	if (!connector->display_info.is_hdmi)
 		return -EINVAL;
 
 	DBG("audio: enabled=%d, channels=%d, rate=%d",
@@ -159,7 +159,7 @@ int msm_hdmi_bridge_audio_prepare(struct drm_bridge *bridge,
 	hdmi->audio.channels = params->cea.channels;
 	hdmi->audio.enabled = true;
 
-	return msm_hdmi_audio_update(hdmi);
+	return msm_hdmi_audio_update(hdmi, connector);
 }
 
 void msm_hdmi_bridge_audio_shutdown(struct drm_bridge *bridge,
@@ -174,5 +174,5 @@ void msm_hdmi_bridge_audio_shutdown(struct drm_bridge *bridge,
 	hdmi->audio.channels = 2;
 	hdmi->audio.enabled = false;
 
-	msm_hdmi_audio_update(hdmi);
+	msm_hdmi_audio_update(hdmi, connector);
 }
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 49587927e8a5..25367bf8702c 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -308,13 +308,13 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 	}
 
 	if (connector->display_info.is_hdmi)
-		msm_hdmi_audio_update(hdmi);
+		msm_hdmi_audio_update(hdmi, connector);
 
 	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
 
 	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
 
-	msm_hdmi_set_mode(hdmi, true);
+	msm_hdmi_set_mode(hdmi, true, connector->display_info.is_hdmi);
 
 	if (hdmi->hdcp_ctrl)
 		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
@@ -326,6 +326,9 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	struct hdmi_phy *phy = hdmi->phy;
+	struct drm_connector *connector;
+
+	connector = drm_atomic_get_old_connector_for_encoder(state, bridge->encoder);
 
 	if (hdmi->hdcp_ctrl)
 		msm_hdmi_hdcp_off(hdmi->hdcp_ctrl);
@@ -334,14 +337,14 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 
 	/* Keep the HDMI enabled if the HPD is enabled */
 	mutex_lock(&hdmi->state_mutex);
-	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
+	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled, connector->display_info.is_hdmi);
 
 	msm_hdmi_phy_powerdown(phy);
 
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
-		if (hdmi->connector->display_info.is_hdmi)
-			msm_hdmi_audio_update(hdmi);
+		if (connector->display_info.is_hdmi)
+			msm_hdmi_audio_update(hdmi, connector);
 		power_off(bridge);
 		msm_hdmi_phy_resource_disable(phy);
 	}
@@ -478,7 +481,7 @@ msm_hdmi_hotplug_work(struct work_struct *work)
 		container_of(work, struct hdmi_bridge, hpd_work);
 	struct drm_bridge *bridge = &hdmi_bridge->base;
 
-	drm_bridge_hpd_notify(bridge, drm_bridge_detect(bridge, hdmi_bridge->hdmi->connector));
+	drm_bridge_hpd_notify(bridge, msm_hdmi_bridge_detect(bridge, NULL));
 }
 
 /* initialize bridge */
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c b/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
index c68a36f0b197..ddbb51af2805 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
@@ -78,9 +78,9 @@ void msm_hdmi_hpd_enable(struct drm_bridge *bridge,
 		return;
 
 	mutex_lock(&hdmi->state_mutex);
-	msm_hdmi_set_mode(hdmi, false);
+	msm_hdmi_set_mode(hdmi, false, connector->display_info.is_hdmi);
 	msm_hdmi_phy_reset(hdmi);
-	msm_hdmi_set_mode(hdmi, true);
+	msm_hdmi_set_mode(hdmi, true, connector->display_info.is_hdmi);
 
 	hdmi->hpd_enabled = true;
 	mutex_unlock(&hdmi->state_mutex);
@@ -117,7 +117,7 @@ void msm_hdmi_hpd_disable(struct drm_bridge *bridge,
 
 	mutex_lock(&hdmi->state_mutex);
 	hdmi->hpd_enabled = false;
-	msm_hdmi_set_mode(hdmi, hdmi->power_on);
+	msm_hdmi_set_mode(hdmi, hdmi->power_on, connector->display_info.is_hdmi);
 	mutex_unlock(&hdmi->state_mutex);
 
 	pm_runtime_put(dev);

-- 
2.47.3


