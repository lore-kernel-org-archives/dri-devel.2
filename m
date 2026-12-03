Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36ED606A680
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqgkLEq7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F75C1126A7;
	Thu,  3 Dec 2026 00:03:55 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37A631126AE
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 00:03:49 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so140856795e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 16:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256228; x=1796861028; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KuYxw5RTaph1mJ2b1X4eR9wz74tU9ifrGd1z1SEb47Q=;
 b=aqgkLEq7fy+6mYdfntfR2flWHwcVY2/I0s8GwhpMfiLasgpf0z1CjtdPA5eymoSkWY
 qPkz3SE/EBvKUJPuRVjkesW0J841S4kOY68u2rgb4wBv/54eUOPCKjw3opKMU2xTPB/6
 lcEuZrxmr9joLp9khMS+v22VNj1xK9iz4mlIjKAk4KcUMY7d1QzEta2foBGSBznF1C/E
 atuL/KGh51uheiLU5s7EcwThpJhCeP+ZYiM8RnRkl7ggqU2GacH6VZR0lizrdNm4VGbj
 8TZgiyNxeOaSJrEtJYbgvAMt/11zWb4i6neyJ4oG140B6p5k8+XVAUMMTtS9Z7A82Wbw
 68tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256228; x=1796861028;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KuYxw5RTaph1mJ2b1X4eR9wz74tU9ifrGd1z1SEb47Q=;
 b=r8kMtNgQSYR3ryDgXGMUTE9t16s+uihY8NWL11FBzwRXZZSeYx7O1BFTVxc70wL+wE
 6ronXxwGEux06SL/8KbHrQ3Pnp9KJ2rCnCUqWnjx8mpvWJ3HovRHEOSR15vfDgVL0U5t
 KYnhHgSnUpkfU0JjWDf4X9r1FMN9/Fdd3615bXGCINhQ1mCXwvxi+VAXrQgv0F06FMhb
 O+xfDFBiV8JPs0952v+3WMLW56VfrSYuab+qwMDom1sTTWVuBMxmq9osSuzwdw35I0IK
 d0isp8H24dQV0TuKZjbJB6zIOs36wZEfcKOfcFYMT0YsTSOo4/IE6Bpq8QIvq/t7rMMo
 TdZg==
X-Forwarded-Encrypted: i=1;
 AL+hErFiOpUm6tOxpVcIwJCBbAruyRSPSZXLMz4cZu13sdYK/xqeQeiJI7GbBtRxL5WU1QbwQJLVukVZagU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+PXCsLzpyoDIWIMLeCQpWenw2YJvP8zSmOmDvKv/vqaCTvGVwd
 eYKJPSKq717rzzKhdgmgRNtFkFB6F0wT4buKqF0Y6HHPpxO6c8ZH/ss=
X-Gm-Gg: AZFdTZc2WFHoOmbxxUpEilbVKbShzwY8TNP/uKAr2pzz7ioZZk99x7K5hYJw7HfwWu3
 UycXvs0KfFct3uk5C9NmfKDFy1QqdOtwr2slRXI7OHrqBdO8w+Cy0pHNi319gH+W/NrmBk3dyq9
 7LX9TLjyG5lmlOzS1ogp4ju2GPHyOQfdnmyZP/wTCyi12v/Th5cI9LRSA1+Dn+0iltrrq8tKH62
 llgziKtREy1Agg/OZ1xZuVpvox6onVPnsb7gXlLHAAqg+P5/C+h+U+YrPMQnUXC8HFHmXRXJBt0
 qskL9iw3+WoiLOML/NxVVDzcKGSKMD6M70hd+nb0vcJfHx+QcUnwY6q1gaNOpEwPLyEIr7oQNXK
 1owyUDkYaqBrA7g5chT53OH4QxAOWjXoPt5NspJzYXR2RrTGA0BtaN05jqcf2/y03IXif3kAIWv
 WfzYn66NGN0grV9P/CFEdj2iFN66zsuSuAlTUJbYAuTmrXFn6NjzHAskWnRRXY7e+XY0Og/XkGq
 7wEOI+N6HzTVSzOl5uM/b+uzSRhOSlgt8JHOwPzy4GMVuA9oWIwnY6GGSfdviWLEKEKzxBtfD8C
 Pbwhbmch/+Bye4BWZQcziWE7cLrVY2jOv8z3lWxhPwZSFayL+RLO5Mtr4sa3pcbZ/ukFuJpVGYk
 FWMNmZbMgZ6450to=
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id
 5b1f17b1804b1-4bb8880988cmr856954695e9.6.1796256227596; 
 Wed, 02 Dec 2026 16:03:47 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0055020sm49508025e9.4.2026.12.02.16.03.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:03:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Liu Ying <victor.liu@nxp.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] drm/bridge: dw-hdmi: use connector->display_info for HDMI
 and audio detection
Date: Thu,  3 Dec 2026 01:03:39 +0100
Message-Id: <20261203000340.10415-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
References: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently dw-hdmi only updates hdmi->sink_is_hdmi and
hdmi->sink_has_audio inside dw_hdmi_edid_read() using the deprecated
drm_edid_raw(), drm_detect_hdmi_monitor(), and drm_detect_monitor_audio()
helpers.

This has three issues:
1. When chained to a standalone display-connector (e.g. hdmi-connector
   with its own ddc-i2c-bus), drm_bridge_connector reads EDID through the
   downstream connector bridge and populates connector->display_info,
   bypassing dw_hdmi_edid_read() and leaving sink_is_hdmi and
   sink_has_audio false even for HDMI monitors.
2. When an EDID override or firmware EDID is active,
   connector->display_info reflects the overridden EDID while
   dw_hdmi_edid_read() may not run.
3. When an EDID read fails after a previous HDMI monitor was unplugged,
   dw_hdmi_edid_read() returns NULL without clearing the stale flags,
   whereas drm_edid_connector_update(connector, NULL) resets
   connector->display_info.

Resolve the FIXME in dw_hdmi_edid_read() by latching
connector->display_info.is_hdmi and connector->display_info.has_audio in
dw_hdmi_bridge_atomic_enable() under hdmi->mutex before calling
dw_hdmi_update_power(). Capturing them in .atomic_enable() (rather than
in dw_hdmi_setup()) also avoids racing with connector->display_info
updates and preserves the cached HDMI/audio flags across transient
hotplug unplug/replug cycles handled inside dw_hdmi_irq() before
userspace re-reads EDID.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index d63cd7a9f243b..e24fd67264ce1 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -2471,7 +2471,6 @@ static const struct drm_edid *dw_hdmi_edid_read(struct dw_hdmi *hdmi,
 						struct drm_connector *connector)
 {
 	const struct drm_edid *drm_edid;
-	const struct edid *edid;
 
 	if (!hdmi->ddc)
 		return NULL;
@@ -2482,19 +2481,6 @@ static const struct drm_edid *dw_hdmi_edid_read(struct dw_hdmi *hdmi,
 		return NULL;
 	}
 
-	/*
-	 * FIXME: This should use connector->display_info.is_hdmi and
-	 * connector->display_info.has_audio from a path that has read the EDID
-	 * and called drm_edid_connector_update().
-	 */
-	edid = drm_edid_raw(drm_edid);
-
-	dev_dbg(hdmi->dev, "got edid: width[%d] x height[%d]\n",
-		edid->width_cm, edid->height_cm);
-
-	hdmi->sink_is_hdmi = drm_detect_hdmi_monitor(edid);
-	hdmi->sink_has_audio = drm_detect_monitor_audio(edid);
-
 	return drm_edid;
 }
 
@@ -3006,10 +2992,14 @@ static void dw_hdmi_bridge_atomic_enable(struct drm_bridge *bridge,
 
 	connector = drm_atomic_get_new_connector_for_encoder(state,
 							     bridge->encoder);
+	if (WARN_ON(!connector))
+		return;
 
 	mutex_lock(&hdmi->mutex);
 	hdmi->disabled = false;
 	hdmi->curr_conn = connector;
+	hdmi->sink_is_hdmi = connector->display_info.is_hdmi;
+	hdmi->sink_has_audio = connector->display_info.has_audio;
 	dw_hdmi_update_power(hdmi);
 	dw_hdmi_update_phy_mask(hdmi);
 	handle_plugged_change(hdmi, true);
-- 
2.25.1

