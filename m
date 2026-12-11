Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE32D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=vXa+57Pj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50E9A1132F8;
	Fri, 11 Dec 2026 10:15:44 +0000 (UTC)
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com
 [74.125.227.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FA611132F8
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:15:38 +0000 (UTC)
Received: by mail-pj2-f11.google.com with SMTP id
 d9443c01a7336-2efb7c0225bso1512055ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1796984138; x=1797588938;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
 b=vXa+57PjwdZCUl+ha4/5xellnsHFCUDf7rKURQqY8dz3eKJLyMl6LAw4Yx1xieX9te
 4v8tI1IqZZVZO1HrR8gltBnrC5OqkB+/fkpEMRI5PmQirEe2i74SRDp8tBW9V3S7ZiKp
 3GuVBm+rqKYhJ1+u2TJyu7ifoiF6wqsD7E7/jVdwqTwycExWfsJfp6tbI7Sd+in0EaVX
 VRojSl2MglfyClchrBkGPVRedJLGrQIwYyo1canliq+c7rWXUBdAh2YoCcCZQDZxwy2H
 DznxcrVzOpSGodD7myOillQBcexcmW3GGHCOzs4VJ/C2uEcxy5LwNjWa1XHkLZOtAJkx
 ttoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984138; x=1797588938;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
 b=x3HVZxdiwv8KyPtAjuVdZ7/k5AT9R+WDC8E3onX5eHtvy7muCYfvnq0SLKNUY3TtMs
 SJPOBquGF/BSQcMlyE9Oo03vzmlugGROwGxP5Q4pBpNbz2tcwGL/8fuViwK8PaJTI5OC
 DVCp1V5GPU1+xbC55WjmXJEfsjkZYJlbquGIAqxsQYBitUpsVEA1wpxV7j+1Ql3uWqMK
 vi/4VO30PIE746rIjpal6rFeKd10N1ceqRh5QAIBnMaBZWe9SHkfqKEDr5QVZ5U4XKkD
 PRsOypejB1wpM9TiLDlfHYO/dhytH3LjFz0EyK1ZejWY7zdn5VkSrB2Lv3qYdUW1++m9
 IstA==
X-Forwarded-Encrypted: i=1;
 AL+hErHIOBHamYb7yn+wrTUJco09Y2zq3QbuGSyuhthAcUso8sa+VGF992qoCqnmW7S72pDvDNdrZFsgPNk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYKPW9ZEYJ+2lLegEcerXD2PZzpsrpnUeShiPEseBYPuHNVV85
 4nnLNDxXlATxflwYywunmdMv9O1LIa/nK9uAKjUsrvfOEIaZmM8itAM1ZELNDKgSZco=
X-Gm-Gg: AZFdTZfwUvkxY8gtffWx3vbcHsGYM+yGlrtLBceVJwSsJe7UuGcnYVHIf9fzkrMPyXy
 EwuGE4l2foH0cugM4STECKU61D+yvquiM+/DP99N/GhhGhIFRLZY07ECQy9uyO3cOX2zqueh15n
 PX7+Fk6Wq5GsfF4jjF6QbAd/oERuC4MZhHu8bkknkZyAW/N3sqnoFd6BesYgTTE5QRaC8BqAOn1
 P8bObJ+YZ1sawM67bM0NPKQ9Eq6QylUBxD0VJCLnhqqR5nH1p38dsqWEZ6MxT3l7jb9fjQpIget
 pQ1YHtmpblpnuMhVpGOyOHuzpI0IaJc9oAIN+mhZiA1MQECwmNMjbGdqBb+PwuHPMSSTWRn707h
 MDV9ni/soDZymR2J9Q1Z5FblcDFM5+RFazo7hLe1DV0avE9LJ/dd/Qp7N5lNFGrDmoXnXivAFpt
 CCipuXhmlsUkkW7NTpY8kd2R2/wH2UEirFMwcdA3WBMR8K6VKG/kbYft5H+axNxu6wwe+0mjOBH
 dVo4SVyWW4J6Z+RvWAFM8hXk7jgVtOLQaeIGUVToU0iQF1rsVmDzR7QaxunCoB57/XHe8o6lGS6
 gzHSCLIZb8BTIx6gWPNF1GVG2F81T0E6xfpY0PdjKDWxe1uqJvoH73ohPStIDxTp/ZYjJYQ=
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id
 98e67ed59e1d1-3b8c2fc01a9mr745153a91.29.1796984137964; 
 Fri, 11 Dec 2026 02:15:37 -0800 (PST)
Received: from fedora.taild9c4b8.ts.net ([49.36.103.94])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bededf1fsm3010858a91.1.2026.12.11.02.15.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:15:37 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Mufeed Ali <mufeeda@mechasystems.com>,
 Advait Dhamorikar <advaitd@mechasystems.com>
Subject: [PATCH] drm/lcdif: remove generic graphics drivers during probe
Date: Fri, 11 Dec 2026 15:44:53 +0530
Message-ID: <20261211101453.146516-1-advaitd@mechasystems.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A generic driver such as efifb binds early in boot to a framebuffer
left by the bootloader. imx-lcdif later takes over and reprograms the
display controller, but never removes the firmware framebuffer driver,
so it stays bound for the lifetime of the system.

Use aperture helpers to remove all generic graphics drivers before
loading imx-lcdif, as done for mxsfb.

Co-developed-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index e2173c4d6fc2..c4215edd4663 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -5,6 +5,7 @@
  * This code is based on drivers/gpu/drm/mxsfb/mxsfb*
  */
 
+#include <linux/aperture.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -267,6 +268,13 @@ static int lcdif_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_free;
 
+	ret = aperture_remove_all_conflicting_devices(lcdif_driver.name);
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret,
+			      "can't kick out existing framebuffers\n");
+		goto err_unload;
+	}
+
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto err_unload;
-- 
2.56.1

