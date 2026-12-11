Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5A4606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OfBEMInV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E80210E96A;
	Fri, 11 Dec 2026 14:50:50 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAD4F11344C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:35:42 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so7567215e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796999741; x=1797604541;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
 b=OfBEMInV8ELvczsfNqUDdp9YH/YRrdWSSFR0O45yf9czK67lFxGinMcwKSF8YB0zC4
 320lxlVh5z1j8zfMp4YgGgYzaBQbfJLqRdAQX+Tnn3qfQ5R4TVVrMebD9IzSHb5fAM9P
 PmL/V2tWAyTza8UfSkkWXbEUE0Q+HgYoTBPwY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999741; x=1797604541;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
 b=AqAkJlQ6vhM0JXJc0WDA9veaRb4fHbf2gjAKtRqfngIupKYPuyBjxac2vCDsHyb4QO
 /7XUl7Sjfs46k4+spFWq8IwOh7EFSwRokF+CqEBI3kd1eqLWfA7cZpmUC+ZEWrU5LzWu
 TuRwybpFsKQziWJXVRlPKDLAyYbjBSsKD6SK4dzxtYQxeOHDKS/0mDqFE+3jFKfZF8HR
 Z3W+C5RmlTXVI7rJ1BURBpc+lrXhaT8ZHrpjwKde9DLxZyezz+YyoGU/zj8AfOci251Y
 vxlj8DJuywpEw/nyr8GEby+EhD106b4D0QgTgUHl5+GGhln68YJ6RcpVIgJJPqihpeUD
 FOSg==
X-Forwarded-Encrypted: i=1;
 AL+hErFbsIs48SiCmql9jTBxuY5XH6SpH9aiEjaHDNsFh6hThiPrFlkkhZ0N3oVFVV1jxxzOR14Eevfc5FQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Y5uHfIJOoq+9UrN6K5hkKQooN9PYwxQ5ep+B5+2kbwWEvxHpV
 8b2228MXa+6oJ5f7whnXF8riLiJd8meYCdGobcsHoZrSb1JIKOgoTyUGPeQrKEsA6XE=
X-Gm-Gg: AZFdTZfyLjbBfPfNH2oNqal8BHrFwek5dHkmmFtc6uvOyLyJ5Xy+FzYEhFGNoL33JZz
 9vUy0fGhgQlBFwXwQ8MHXI4gNn+KJt9HGt9e6cP++UWW7FDJj57PFMYavieT5ht6eByaA5Q7/Uy
 BO6h4NgmQgFkxzAI8Pyzqyt4zXwjQqhn/sj7rn/xOUg1caDWtio/3jZbV6tMqsxwnfPmMUl42Xz
 Mi1GiQqh82s2i9I2JN1jO3PBZLcPt7EflAxSOM829FrZZzztCFOGIdK/y4CWOmkhg3PApJbwX12
 hEhhZsoKzTBbFHSppzPLfqfKNehaFgREE3ZNpNM5EUxZSVP9zpOHiL5Le9QfssjGeTqfp+KYtWG
 og+QC/NPWtGKq61T0+SBqsJvjYnNno+mVFIm39EBOiVeSi06Zh6aE+4SeAP3NZffdO1NZUjV1Ab
 cnkCAjADEiz27JJ7l1dUJJjy0TRBc1Ane2s2i2LMTlRRinrnv+qlLN1kMwpCs0r9k8dwGNKTj0G
 bOsIeN8w6gbZ/4B0dc4Xbr1vo6mO+LA1e39upfCk6oNRlbonFhqdmmNnwwZfpDpSpCW3R07RmHu
 GJ4iukxQFND5j9PQYDDwTVfrSB+XNiJpHie0Wwm/NIZrJSNIUHuRcLh87iK49dI3YjZb7N+G/3z
 4i1tBQC0Kt65utaradWYA6nwxfMjbm9FZ9jw6UlzB6KdE5uArbP5HIrGkSF7mO7KEG2S6SKiId8
 P/ht8rqrHP2VRFAhWks14ccHSc3Vnh
X-Received: by 2002:a05:600c:8715:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bc27b5273amr60302885e9.34.1796999741164; 
 Fri, 11 Dec 2026 06:35:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 06:35:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>,
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
Date: Fri, 11 Dec 2026 15:35:07 +0100
Message-ID: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The state readout of a connector is implemented by the bridge
connector helper. Use it, as the LCDIF driver already does, in place
of the connector each bridge creates on its own.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
The bridges used with this driver have not been checked one by one
for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

(no changes since v1)

 drivers/gpu/drm/mxsfb/Kconfig     |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_drv.c | 20 ++++++++++----------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/Kconfig b/drivers/gpu/drm/mxsfb/Kconfig
index 31db7a824a93..78e983b71ec0 100644
--- a/drivers/gpu/drm/mxsfb/Kconfig
+++ b/drivers/gpu/drm/mxsfb/Kconfig
@@ -15,6 +15,8 @@ config DRM_MXSFB
 	select DRM_GEM_DMA_HELPER
 	select DRM_PANEL
 	select DRM_PANEL_BRIDGE
+	select DRM_DISPLAY_HELPER
+	select DRM_BRIDGE_CONNECTOR
 	help
 	  Choose this option if you have an LCDIF or eLCDIF LCD controller.
 	  Those devices are found in various i.MX SoC (including i.MX23,
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 30eefcc5cfdd..43d5590b1829 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -23,6 +23,7 @@
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -118,7 +119,7 @@ static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
 static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 {
 	struct drm_device *drm = mxsfb->drm;
-	struct drm_connector_list_iter iter;
+	struct drm_connector *connector;
 	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	int ret;
@@ -138,19 +139,18 @@ static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 	if (!bridge)
 		return -ENODEV;
 
-	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL, 0);
+	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret)
 		return dev_err_probe(drm->dev, ret, "Failed to attach bridge\n");
 
-	mxsfb->bridge = bridge;
+	connector = drm_bridge_connector_init(drm, &mxsfb->encoder);
+	if (IS_ERR(connector))
+		return dev_err_probe(drm->dev, PTR_ERR(connector),
+				     "Failed to init bridge connector\n");
 
-	/*
-	 * Get hold of the connector. This is a bit of a hack, until the bridge
-	 * API gives us bus flags and formats.
-	 */
-	drm_connector_list_iter_begin(drm, &iter);
-	mxsfb->connector = drm_connector_list_iter_next(&iter);
-	drm_connector_list_iter_end(&iter);
+	mxsfb->bridge = bridge;
+	mxsfb->connector = connector;
 
 	return 0;
 }
-- 
2.43.0

