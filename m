Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FF1606A330
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAhPv7nX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9711110ED55;
	Mon, 21 Dec 2026 16:33:19 +0000 (UTC)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 280F910ED55
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:33:13 +0000 (UTC)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b602512f9aso2289693a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797870793; x=1798475593; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=32jQBDfWlkwW5jPSU+h8iRzRa0X1hr2hOIDoXyL1xNA=;
 b=dAhPv7nXg87V9vMVOYeehgMOo9Y3omhkh/dqfwXTf6iFB/uMIj3MKtTf66A66Qm4sv
 /3th6vmJb2++0pGDmFTy/XqZBEDLGhO2tRuG2mfTl1ijouao68A1EBrYB9ZXzIN7eKN9
 mCcLwobP0I8eVmU4sO0lLMCyncH1KRYAWt25D5syX3F+L1AJHOZ+K/ISbaMcl+GT3LPS
 imAvUEY/1hlt37FQxrFHEN0NlxgMdSoFqgJBGRT9n1R/Y/dUV6JWwJoJgwarSS+UpeqD
 lYMFp71/3aE9u/2RkZ6l5EbaRdMaNGRCQZQLkam+ZV9jyP24JcdmwB9ZQMUFST37inRU
 f5Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797870793; x=1798475593;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=32jQBDfWlkwW5jPSU+h8iRzRa0X1hr2hOIDoXyL1xNA=;
 b=Rdo7AszFa6uHfa5Z/hWFPH3aISFjuubUAPYSgD0CVifvC5R6YVufQjmk+IqHeGMwOu
 INfUPRnugomv3kC0weInbCLMHoh5jo87zz+t2J1zFETPy+NCugSyqBhWHkUBsa9lXG2t
 T7lVC6HvHuBKpaN22x5VORo0WRK0zBqDAwhiY/0hxUkuJMZZKU8S169/1FhASDB5f7bw
 XLUmiafQTlwOdmqXDdL8VF4zrQ/4Fy+lugm1bIJHHVbil15q80zdxkZPCpHuFOVsBn35
 skMGnXD4ChV2W0GSwLUXs3GJz6BVT5X8U3IhTvMjrI76AoRuaZwSL+2mC4SeaMZekBMO
 wZPg==
X-Forwarded-Encrypted: i=1;
 AL+hErGmUi67wVSjgUrFLRYAZGnS0BB37P9kQyLYbuuirszaMBpnKoMCVXLtv8ouBUhBZM6ZMRWD3WYNBJc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHIHAj6h3OJhyIGQ06nCUS4D98kv3Cs2JrRlqF6tHijoWqbu4Vx
 uwoNEcM8Zp1Uy6GnJxj8utpgRmB2CXtkBb2eIzPWHjYu5yCmUYMsbFm/
X-Gm-Gg: AZFdTZc+WuZQCdnt0ooAazvUlEJjNLQkKI6XQIzor3pe5jQsTv54WbH9mDaFlbMGd+h
 hqSSYKpqXY/GP6nvloL9wh0G0JCd+6GEZlzFQ/jip8pSywzx/orKu7dIPZ+mt9BNPCJN400oUgL
 iMto6DKBDgKcOPdVBqOsDd2rbLhJADNSZAGmA1vrzqe2lQqV6dHQTzctBsaEA6xznALcGqtIlYr
 xxWV/PcQsC1LE6cwIuVVaXqFoBSaU0bqUgGELxcNFbmzd9u0NeM3zv/pARGTDlGrs3ZiY3m6emQ
 k9yYtuqtSHdTZmQHBD5SUj7z0rP+P+rDSGzk8GpG+qGxRLAhcmJfgqNdMVIAofyxhMMpNUgOLog
 WGHT86hMSCsAC+BJ9bUeWJB7RLrsJfDuXchnNqm+xRC1EGcM+OsitHTio/UGbVg1Vdu0qTKATYb
 mBxAuOVrd2VhCa+/dv9RqqXpry66qz7HmDkyDBm8u66i2pYMUrm6PRYDGGKIjhJqH4BiEo/0hLN
 oWet14RDrRMxVrsk3DzWExunF9XnYXJ0n0OeVlHQOqVlo4K4qNu7jY0mTyA6KbWvsfH9/pCAwcK
 dIyZa4YJKJ2S0OfJlPasq20xJyfeW9zTzFAktM/q1VUi1QMQPBp38qx6YJzu4/w1OiS/
X-Received: by 2002:a17:90b:2ec7:b0:3bb:ab70:928f with SMTP id
 98e67ed59e1d1-3bbab709300mr746010a91.20.1797870792515; 
 Mon, 21 Dec 2026 08:33:12 -0800 (PST)
Received: from fedora ([103.176.18.219]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm10471159a91.10.2026.12.21.08.33.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:33:12 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de
Cc: andyshrk@163.com, chaoyi.chen@rock-chips.com, damon.ding@rock-chips.com,
 mripard@kernel.org, luca.ceresoli@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v3] drm/rockchip: rgb: switch to
 of_drm_get_bridge_by_endpoint()
Date: Mon, 21 Dec 2026 22:32:51 +0600
Message-ID: <20261221163253.60472-1-imlunex2011@gmail.com>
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
index 4cb12eb67a..cb37927869 100644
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
@@ -171,6 +163,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	return rgb;
 
 err_free_encoder:
+	drm_bridge_put(bridge);
 	drm_encoder_cleanup(encoder);
 	return ERR_PTR(ret);
 }
@@ -178,7 +171,7 @@ EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
+	drm_bridge_put(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
 }
-- 
2.56.1

