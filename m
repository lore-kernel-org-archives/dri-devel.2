Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF8E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3tQJsjF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76AAC10F7A0;
	Mon, 21 Dec 2026 16:48:21 +0000 (UTC)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 173E810F7CA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:48:15 +0000 (UTC)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-ce1b9b956ecso2309153a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797871694; x=1798476494; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ou+by95Pv+rO+11SHq5c9WREcdFHOlFLtB8L0fMSePw=;
 b=u3tQJsjF+WtUeEAmN4vyMxIE07UgwxoTFJVdNvi7avbZuPa733ZnqXNdP36F/YWJh4
 bf+a03FJrLQNs9G9ntfnX51gsE6vicrDbpR9PhkJU5wvG7Ny9W7TMW8//XbhCeUv2JZZ
 182zLNsGHhaRqg6wfmdUaJ5MFIJDWtzahxTh0WZ+XME4+dr0bmDu+iNnJbiipo4hHjt8
 1FnMuQL3OW+bCvC1N4zVj8F+2iylXeD2oGeJnolH+17/6hO3qEKjpBpINk2zmeLAhcWv
 2xgx3+hFfDu5fKIf47vwGegm+S3by+JlKHGp117LpS7aCmEeussMtfi7EErjOwLAQOek
 ldVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871694; x=1798476494;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ou+by95Pv+rO+11SHq5c9WREcdFHOlFLtB8L0fMSePw=;
 b=hNhz+bvLT6FaPaunfJMpDBw2ilyY3NgdmpjhbsLDPtT3tNhdZp+uMLSOIHoZoJWMkR
 Z2Oo8p8GfW49MTja+J488IHB9Q6pMI7re9TIKf2xIh7JMxvv4s0uxzNBGn3KevDeDqsb
 Ww5xd5diVmmKpGORfPxMcgl6+/zbEBgzWrBw4dQ69mzDBh/tEPGCgSthd/yNt11D/Eji
 ER2NXgg9XDO6m9tjfX/I/ryLVPr15griCVEY13L92L+LTtX8Y0tgfG5FgsJgW3Z/wKdr
 Z8PSasnKobXhzZJz3bxFEY4yPLWsATD9/3hV7SjEAlDPXusueYdLiFku+bDMN7GwE1I+
 C0pA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZhdqSECd3Jrw1+uB9QS0KI+eazqCSdWoiF1Jr3+Gsuc7ZILr1MksIVnXDQKavyan+cjvdf2Mhlhk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFm3uuRqCugWPepcbgXsGfEFnmVHSxzEQYBwYqqyso16S6Pumx4
 ob4T/RPqojeTClpbOeSA+fQaO1D1wQDz3hQFp2wiNJaMYtIBjAz5QxIV
X-Gm-Gg: AZFdTZdFNCIrxIgLaIDHr5MJiUbmswHotVy27JChW/+tuoRGtos53ymyi3qhAYkBF/I
 Xdy7SwN1Efk0lPiWW9fh1t3nCjH1s224P73LXMaxrOFjfNfAjG06h3Q2unTrNlbCkzZh94jgZMX
 p34S1WZydqs/aAM+gDnCT14VpcsgjDO7h37XAJEvXY7sE+CqDFxclCRAcmiG6rcF1KuUrsLeHYK
 5UqAwxlOhZRQfDs63upheNfZfw41xU8BCaJOYsabrnmy+VX37wIKZapKiDKdkxK/Y31JrJne0zj
 VBkebGWWGGRLnJO15o2T6rHsQFtYx3o/eCeQR+uP0nN+6cJBU7eu0rdK9z3kzMJYSB1RbUW17K3
 k+ojkJy9veUuSjcfAVkLMW0R+qc8tsmNQsulFbLUCL+4wTCnWnX4/Iwpiwv9pJVyYOY+CmdfD4B
 kTEA3W+bBBXWiY1vQVRXeXWcTGuOik+9d6T+BvMl1TOYsiNhnM2pEzZdfDwiW97MP8y9c3PmyQX
 iU0coHKmgkuoVbwGMojcweJP3WeguIRwMDrTITyCl6JKPvzux+AwfdPJvwy49cwQEy7sYFELu/R
 u72+SrHMrXxwrC9RHakGmLuJV+K/dMw0Vq2j1RyWGSeF6jU=
X-Received: by 2002:a05:6a20:a111:b0:3e2:8f4:ce69 with SMTP id
 adf61e73a8af0-42cb399a637mr6770441637.5.1797871694465; 
 Mon, 21 Dec 2026 08:48:14 -0800 (PST)
Received: from fedora ([103.176.18.217]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41ce04826sm6567652a12.0.2026.12.21.08.48.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:48:14 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de
Cc: andyshrk@163.com, chaoyi.chen@rock-chips.com, damon.ding@rock-chips.com,
 mripard@kernel.org, luca.ceresoli@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v4] drm/rockchip: rgb: switch to
 of_drm_get_bridge_by_endpoint()
Date: Mon, 21 Dec 2026 22:47:55 +0600
Message-ID: <20261221164757.62669-1-imlunex2011@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panel_bridge API is deprecated now that every drm_panel carries
an embedded drm_bridge (see Documentation/gpu/todo.rst).

Replace drm_of_find_panel_or_bridge() + drm_panel_bridge_add() with
of_drm_get_bridge_by_endpoint(), which returns the downstream bridge
directly with a reference held. Drop drm_panel_bridge_remove() and
release the reference with drm_bridge_put() instead.

Compile-tested only

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
v4: fix teardown ordering, drm_bridge_put() now runs after  
    drm_encoder_cleanup() so the bridge isn't freed while the  
    encoder still references it (potential use-after-free) 
v3: rebase over the (linux-next) conversion to avoid conflicts;
    remove dead NULL checks since of_drm_get_bridge_by_endpoint()
    never returns NULL, it returns a valid bridge pointer or an
    ERR_PTR() on failure.
v2: use of_drm_get_bridge_by_endpoint() instead of the also-
    deprecated devm_drm_panel_bridge_add_typed(); release the
    bridge reference on all paths (reported by Sashiko on [PATCH v1])
---
 drivers/gpu/drm/rockchip/rockchip_rgb.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 4cb12eb67a..a7ac4da317 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -14,7 +14,6 @@
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_of.h>
-#include <drm/drm_panel.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -83,7 +82,6 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	struct device_node *port, *endpoint;
 	u32 endpoint_id;
 	int ret = 0, child_count = 0;
-	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	struct drm_connector *connector;
 
@@ -107,12 +105,14 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 			continue;
 
 		child_count++;
-		ret = drm_of_find_panel_or_bridge(dev->of_node, video_port,
-						  endpoint_id, &panel, &bridge);
-		if (!ret) {
+		bridge = of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
+						       endpoint_id);
+		if (!IS_ERR(bridge)) {
 			of_node_put(endpoint);
+			ret = 0;
 			break;
 		}
+		ret = PTR_ERR(bridge);
 	}
 
 	of_node_put(port);
@@ -123,7 +123,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 	if (ret < 0) {
 		if (ret != -EPROBE_DEFER)
-			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
+			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);
 		return ERR_PTR(ret);
 	}
 
@@ -135,20 +135,12 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	if (ret < 0) {
 		DRM_DEV_ERROR(drm_dev->dev,
 			      "failed to initialize encoder: %d\n", ret);
-		if (panel)
-			drm_panel_put(panel);
+		drm_bridge_put(bridge);
 		return ERR_PTR(ret);
 	}
 
 	drm_encoder_helper_add(encoder, &rockchip_rgb_encoder_helper_funcs);
 
-	if (panel) {
-		bridge = drm_panel_bridge_add(panel);
-		drm_panel_put(panel);
-		if (IS_ERR(bridge))
-			return ERR_CAST(bridge);
-	}
-
 	rgb->bridge = bridge;
 
 	ret = drm_bridge_attach(encoder, rgb->bridge, NULL,
@@ -172,14 +164,15 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 err_free_encoder:
 	drm_encoder_cleanup(encoder);
+	drm_bridge_put(bridge);
 	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
+	drm_bridge_put(rgb->bridge);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_fini);
-- 
2.56.1

