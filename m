Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA80F606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fszK3Oiy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37F02112567;
	Wed, 16 Dec 2026 08:34:50 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1F5410E5E5
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:26:53 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f03eeda984so7170255ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797355613; x=1797960413; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/4EYIPjAlAjpJZSRL1yajrU2F/aMIf7HIQeoWQFoI2I=;
 b=fszK3OiyanXEZVdMCyBicCnjDV8BzrmLF271Mjf7KROcFTAU7NMSSd9tj0atmj0tZc
 4ekhfPAMSZfrjGaP2FA5pOA/m7Ui2+NYk63kDRvqQccA9nKDtD5eG1r14fcU6LzVkRUp
 HjBaQuzsnSQtbS2SEcbj3oMeTTR9UYYdjL9a797ZRm2oHOhBdeiSEAdTHuLqMgiuu89c
 u7Vt+ZbDfhXiEYMkE2qUYGySZ/A7DgIIOiiVpp1GlYkzvrZbuWzsfX/KYMd5OLSJsTz9
 oR3v7usf5I7Oie9cG9Jq0RpKcK0wu7obTSCz2TW7OtPMnEd3F3fr0D8q1tm4q0UkwTjl
 gXOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797355613; x=1797960413;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/4EYIPjAlAjpJZSRL1yajrU2F/aMIf7HIQeoWQFoI2I=;
 b=WRDE997quZOZjzp/MlMeien1ZhVAmw4YD0c8e2R4q6VZf2bXXUf+XjdLvmgL5FwALs
 m7KSSBryBnnH67Ir3xfi7+1N5lJzDZWehc6jNuFwd67WLWf2m2baB9eWcEPGgCORjCxH
 3oNpwo73aw63tGKT/qWxM0tGvxDaG8sqbSvve2XsC2xTu1LtYXpcaCYHsC04pBl8om4/
 w6q7tOTaAfzan4PpJTpYvT3NEqjDQ1LKoxPxH9SgjpRpqTdoV90xkWaWBPBmKkxUF0CG
 UgDmA22BLntX7Uil7Oc9qSKkdozMP2utk8u0EQ+ht1G16oXfn4+NfcJJXy1Ipr8iUttJ
 2BNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH/W6bjJOwfUc3XwCj0VBoVjHjY6mjy3RraIxkdIIIrSOmsSEtTO382z9/FKcIDSsns2K26YtGx7bQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHia86ZQMiFn5QHAMAnvUBp4Xjkq0bIWkTpdA9siZ5RqEEmM+LA
 XSyqkNQyVGFKwEWwPeZMjAKBABB76/gYc9NjBGGiHGnIex7gITKt0G+x
X-Gm-Gg: AZFdTZccYFJjExHrHwoq7zDmSPlqUuxTsrIiohOR2UF84XE7Lc6HIeRHp23vSnPkY5/
 /pTf24ir4s/vvprtDjv6jK5rFKVHUzBQ1OLc7dUs9H7C2wf4ziyT4G2XtQis4QweTS7afg/jBZr
 /eNTl7J6KXkaZ6XR/jlDcZ2Vqo0kMKB0Fz8RThhVV6hC0fNugirpxNkluNb68lJTqwFrn2bprrc
 N28WsO/EhG3zErYKC+caDePU5VNbhvggwnIVT+Ab1L4uZ4B2H8dRazpuuS3qJI4b8toi++ePfc0
 Lt+dgBDlLl5tDeEL8hJaDtJ04OdoobTXabhL5Si0weXALJL2xASMwC2lBIaI1p+0GRogBGWraKf
 XOHVfQuYwBckwG60HtvAD7tayOQlqDTpJeuBFh2io56ByvxdVch3YqFfg8xTcgvqaaudjMHqkUz
 Dlc9QT9I7v6c/a1YEs3Ow3IQdEAywqoKvidnLGyyIDjmRfD3Cn8u//lFs1g5ouKIphCeO577vUS
 5/yuOSDdkAW+aR0nwmOoV8TLA0zFqUYNMFQuAwq50Uk2rX+gT4a9FybG+T8Y3LOE6JGY+mvM7SY
 T55rGgs+Sz4GXxUdNjdIVbcUle+8kN3eXACsrbtaxW91lw==
X-Received: by 2002:a17:902:f789:b0:2f5:46b:2279 with SMTP id
 d9443c01a7336-2f5046b2799mr26199515ad.26.1797355612933; 
 Tue, 15 Dec 2026 09:26:52 -0800 (PST)
Received: from nixos ([103.176.18.218]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e488csm25342765ad.4.2026.12.15.09.26.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:26:52 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com, heiko@sntech.de, andyshrk@163.com,
 dri-devel@lists.freedesktop.org
Cc: chaoyi.chen@rock-chips.com, damon.ding@rock-chips.com,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 luca.ceresoli@bootlin.com, mripard@kernel.org,
 Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH v2] drm/rockchip: rgb: switch to
 of_drm_get_bridge_by_endpoint()
Date: Tue, 15 Dec 2026 23:26:18 +0600
Message-ID: <20261215172618.24859-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215121917.1097704-1-imlunex2011@gmail.com>
References: <20261215121917.1097704-1-imlunex2011@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

The panel_bridge API is being phased out now that every drm_panel
carries its own embedded drm_bridge (see Documentation/gpu/todo.rst).

The driver currently wraps the remote panel in a temporary bridge
using drm_of_find_panel_or_bridge() and drm_panel_bridge_add_typed(),
then tears it down in rockchip_rgb_fini().

But the replacement API of_drm_get_bridge_by_endpoint() hands us
the downstream bridge directly, for a panel remote it simply
returns the panel's embedded bridge. Switch to the new API, drop the
wrapper and its removal call, and release the bridge reference
with drm_bridge_put().

Compile-tested only.

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
v2: use of_drm_get_bridge_by_endpoint() instead of the also-  
    deprecated devm_drm_panel_bridge_add_typed(); release the  
    bridge reference on all paths (reported by Sashiko on [PATCH v1])  

 drivers/gpu/drm/rockchip/rockchip_rgb.c | 31 +++++++++++--------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 2c6ae70253..b248d6924d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -14,7 +14,6 @@
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_of.h>
-#include <drm/drm_panel.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
@@ -83,8 +82,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	struct device_node *port, *endpoint;
 	u32 endpoint_id;
 	int ret = 0, child_count = 0;
-	struct drm_panel *panel;
-	struct drm_bridge *bridge;
+	struct drm_bridge *bridge = NULL;
 	struct drm_connector *connector;
 
 	rgb = devm_kzalloc_obj(dev, *rgb);
@@ -107,12 +105,15 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 			continue;
 
 		child_count++;
-		ret = drm_of_find_panel_or_bridge(dev->of_node, video_port,
-						  endpoint_id, &panel, &bridge);
-		if (!ret) {
+		bridge = of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
+						       endpoint_id);
+
+		if (!IS_ERR(bridge)) {
 			of_node_put(endpoint);
+			ret = 0;
 			break;
 		}
+		ret = PTR_ERR(bridge);
 	}
 
 	of_node_put(port);
@@ -123,9 +124,11 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 
 	if (ret < 0) {
 		if (ret != -EPROBE_DEFER)
-			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
+			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);
 		return ERR_PTR(ret);
 	}
+	if (!bridge)
+		return ERR_PTR(-ENODEV);
 
 	encoder = &rgb->encoder.encoder;
 	encoder->possible_crtcs = drm_crtc_mask(crtc);
@@ -135,21 +138,12 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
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
-		bridge = devm_drm_panel_bridge_add_typed(dev, panel,
-							 DRM_MODE_CONNECTOR_LVDS);
-		drm_panel_put(panel);
-		if (IS_ERR(bridge))
-			return ERR_CAST(bridge);
-	}
-
 	rgb->bridge = bridge;
 
 	ret = drm_bridge_attach(encoder, rgb->bridge, NULL,
@@ -172,6 +166,8 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	return rgb;
 
 err_free_encoder:
+	if (bridge)
+		drm_bridge_put(bridge);
 	drm_encoder_cleanup(encoder);
 	return ERR_PTR(ret);
 }
@@ -181,5 +177,6 @@ void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
+	drm_bridge_put(rgb->bridge);
 }
 EXPORT_SYMBOL_GPL(rockchip_rgb_fini);
-- 
2.54.0

