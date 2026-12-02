Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D95E606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QX+SIBal
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4F001120A4;
	Wed,  2 Dec 2026 10:39:20 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B957D1120B3
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:39:10 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso2506875f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207949; x=1796812749;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
 b=QX+SIBalulvsMMEVjbY1GBdz7rLKy3Xs8QrF0riGGoq/K4q/gKaLgjkAgxy5M0fDUG
 qZ+0wqAhXHL7U9lOWunLFKB3oSYxmF0K51PNNcs0Rt5zYGdz8nJbCEHeUp0m5hwHtquu
 +2kWnQVbCSmEz8s7OkHvuoaNPcxm2PxmBmaaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207949; x=1796812749;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
 b=kz3h2yA1j2EGAvZ5A5tdXvwtpaFYVnOyAiE5nsZfYlcGCvn4BDTbjPMkHpvIXW9nRj
 nc4dtOD19+iLEmJSeFMvVSULENGKt9P3n3PDGq7byMTEfWfghPGlfTy3hihbtvv9J6QY
 uADJd6gh5olFbTElOAIjmaIh9uruwEa+Ex7c2JKL4bFH5K0j602t6azWkMAWqsL5m5ht
 33Kkfi+cz3ann6S4KQXLYEIN+7ka4laNTFzpP+tsM2SsTSq86qlfWMN9bKo1dSEGn6sZ
 xlLS/Y4sH9mF6yO2ZeBWJ2AFe3RH4e3MCRZjhOoLdkEsRsmWHhO7mXOjKGXckuD9buJE
 au9A==
X-Forwarded-Encrypted: i=1;
 AL+hErGxnKNN8oJH3sebD6I4uwKaPTNYTN1d8d7/wmCNR8V7r2RcGxz6170kvIULqTu0nnmtsMw2sU2rotg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+d4kbZDWQ8OpDPEtmL4Dz40s8MUzx0OnWdTHVmguspuk57IQ1V
 fGHWbj9FIbhvn0Cp57TMAdMDDWver4TfRnei33hUeXYmsq1Dgi2jcYIDJ7PyGtYCi1g=
X-Gm-Gg: AZFdTZcgjbrvI/WMg6MgzACGQsJ9lFbY6nyIrOneWPigDnxJIfb20rXDY+7mAUb/GJs
 KnZzxTPsSppTRVK6KIkEmCvFCoqEWFjMdpC5YLAnDRam6oO8Masvx0GmoddPaD7hUD8QF0l7hkI
 +NqiW3gyy9p28R/tpJdOOfLWHRV3BHZakC04755SeTofWUUwiCNumQ3Um9/nJisfHnj9TUd4rA0
 0glKl8oiO/pblXLHc9JIdQKR6bk96X68ZTHi35GnS8XQYTB2O1LypoyazN5lHb2gHQcXToL4iMR
 gIBRqZvAbzM2tu9zU2ppB7w6o9VYHeflzygsXjDE7rHDd5osjvDN+gpC36i8yk24DnzKO4vq3eJ
 PwtxEDC7OxNYXRcF0QikxdfdEH1F/1HodXxJpcrHYfwC6rmMz5I9mDHjnwmSlNHCBRM3Yh+wP0B
 x3/EhNy9097256zcYDDRCtTp94xYdVJcDYgbjxdsoDYS9T61kXiFnThlvxRZmI7vOTDfHbi+J8x
 p38GeHSuD92oiPrNUMF+zPVN4LE8e6GXe4oNnFx7dxPVBsf8s8m//2tcgyVAxCFjp+3jiVjVq15
 hU+x4l2ZfD/UEpIAybEtkOWKWmgpmqv6nLIezxkB9aDCM9Zt3nsM2446yB0Gi2d8abo07ABPbEd
 4Ih8CFBw8XOGg6YKBk9Ma
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id
 ffacd0b85a97d-4abad5ac73dmr77139276f8f.4.1796207949129; 
 Wed, 02 Dec 2026 02:39:09 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:39:08 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 2/6] drm/mxsfb: Use the bridge connector
Date: Wed,  2 Dec 2026 11:38:50 +0100
Message-ID: <20261202103901.577431-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

