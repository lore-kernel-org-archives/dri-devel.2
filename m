Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12156606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MJeHBwUn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9E7C10F81B;
	Tue, 29 Dec 2026 16:34:49 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F28510F80F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:34:41 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so2715908f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798562080; x=1799166880;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
 b=MJeHBwUn2gcasrr0qTHmjrqlzB4hLufUWTYRdamnx7221EgFsE3tXtErGILSdEnMSU
 CvVeWD24j3qPREFqf3P1Uhdil4xRcH5e4Y3U3UsDj0BSFffbTGzQAPkKsssIYRYzMtaL
 QCoS2iznF9N5kqhblApovsiE/dWqqC8pnd5sQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562080; x=1799166880;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
 b=bLAVnZLZyC9JVGruJfiZWS7uG+NRjBSKRyUDJCoGXzICuJr3Un2nCkN4P3a259IpOZ
 qo0dflor76cfaDHI16V1LohVnBUxYAO4jct6LE+h7by+Fc3cV7yradDKs1doC+lnAlMr
 JSQgsqOFTz+BCsNGodBtNc8omfOa2lBvHb8PyvSaONY16ZpRxguFjxx00/cZ9AByNenL
 jxsrFmEpOEPHoHzR85tVdoOEjL7ZFrfuQ/5HYutyZnSaCtDfrE61EJ0NSCKuO+eKRfOT
 QPdh/AMQcXU4BhpOrrGXPBLGPxchftYHu8sdoNOJ+RODUxOd94z+TelvoTIqsK6SRhjf
 qACg==
X-Forwarded-Encrypted: i=1;
 AL+hErGtWhY6qoFHxztyea9oFJc8FWdqie/N6yKvMXlHYzMZaO7reNuyWpQunHw6LfNiU1x1Y0mRmJv+FlQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGU4Q/lqCxZ4SA3+T7Zs41cVMPz41yJbyf7+CnZX6cBFwfegJ0Y
 BmYgd+9swJU6xpQpvqwCfTonCSCcgTHGxFyCXRqHiNLZfkVoJJh+0o4fNhtrOMRMENk=
X-Gm-Gg: AZFdTZdHO+vRd5hw5inDTSpfdsOHwaU9TBjTJgjo2RvnNWLGqyg8h0ZMJtHIa6z8y1x
 UH13CrBtRnXowu84fRBfuOEJtnZVfQuB3swxgXVEU1qVaTghHBF/+mnm55+LhVVMCParhnkcaAO
 FjaILNk3zsuAwGBwMeo1sFSRNvgClwrk+6Y3GLSThtMb/Xck0Z6IDbF59cuig8DzLDSTTUNPLl9
 cFh+I3D9EtxhsPdSENVwI7KmIoyj65AVIWc6JAXaDN+dA48adX1AeGVCT359LNR83hQp4E9U+Uh
 7lih9mzlaZPCprNJ+IuHksUKU9vx+A9Wwty37y4pq8PVOYPzDK+asXnr1Cd5Oau3BagIBgXkLIg
 2Ayn83tEPxiKwFG6t4yygRT8FJ5zSTdrOt85MsrQaBmEQ+w8pfJzM0+FCvnkj4I7YfnQxZ4nYeH
 +oy6p8e+3UtI7+zZdCHrVqdpc4oVrfd//YaEK1eDtzVcb7hY3q7TWyFrQNkUE+KcWiriV35/ODJ
 S8+1rY9kyhuHGaeo3iy8sVtB4s/h7w6BDCjRdgwcgA6fz0CNi9dhrZLqgC6822YpHsOegp7AEHK
 IBcOlhzsXubOCSDrthfggmNGMFAQ5I9jjeB9lK9LkErUr3w9oz1SehEQpqIq23OCy1gp02rRvcj
 ulbV3x8oyBOxbR4T0mL6cout+obHLxVsZUs4lbuY30GrqUNy9DnEmP6J2PA+q4dNNqeDYUS1qZ+
 Y0Mob5l2UyxLlRy6mgOLNo7HhoOoxnUGoxCdKiEvkdZPK2w7sVKRDhMX/iWSgb22iYKw==
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id
 5b1f17b1804b1-4bdcf8aae73mr361382515e9.14.1798562079923; 
 Tue, 29 Dec 2026 08:34:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:34:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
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
Subject: [RFC PATCH 2/6] drm/lcdif: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:34:09 +0100
Message-ID: <20261229163429.400131-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware state can't be read out, a controller left running
by the bootloader is reprogrammed while running on the first enable.
Stop it in the hw_reset hook.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 15 +++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 8e263e6589e6..4849326eea61 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -26,6 +26,7 @@
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
@@ -38,6 +39,7 @@ static const struct drm_mode_config_funcs lcdif_mode_config_funcs = {
 	.fb_create		= drm_gem_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs lcdif_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..f9f72b9cbd8a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -589,6 +589,20 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void lcdif_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
+	struct drm_device *drm = lcdif->drm;
+
+	pm_runtime_get_sync(drm->dev);
+
+	/* The bootloader may have left the controller running */
+	if (readl(lcdif->base + LCDC_V8_DISP_PARA) & DISP_PARA_DISP_ON)
+		lcdif_disable_controller(lcdif);
+
+	pm_runtime_put_sync(drm->dev);
+}
+
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
 					    struct drm_crtc_state *state)
 {
@@ -655,6 +669,7 @@ static const struct drm_crtc_helper_funcs lcdif_crtc_helper_funcs = {
 	.atomic_flush = lcdif_crtc_atomic_flush,
 	.atomic_enable = lcdif_crtc_atomic_enable,
 	.atomic_disable = lcdif_crtc_atomic_disable,
+	.hw_reset = lcdif_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs lcdif_crtc_funcs = {
-- 
2.43.0

