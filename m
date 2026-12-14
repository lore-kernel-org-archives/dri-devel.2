Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EB8606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UTzqDk8a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33A7910E51D;
	Mon, 14 Dec 2026 08:29:13 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC80610E51D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:29:06 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70d382e6c;
 Mon, 14 Dec 2026 16:29:03 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/verisilicon: request the DC IRQ after vblank
 initialization
Date: Mon, 14 Dec 2026 16:29:02 +0800
Message-ID: <20261214082902.2496948-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273ab69e703a1kunmb19195f519021b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDS0lNVkxLTUsaH00fTUhJGlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=UTzqDk8am4aM7fnNmBf4ejf5+zbY+0PIZpprUI8rvoQCHcTX/5ninbgK8kieNTndcNDCjbx+kotXC2AWBo+Lyzjt4Cs3ytQiaQaIp6vM0x6dzk3AL6Gx0RDgO6Y0JkrZptLT1MdjqoKTzJ+6iwQIYpMOVs3eoPgMWoNPlbij+Uo=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=Chwpy5I7aY6pzIfVAvBWqriSHaic/5UcK51pxgZYbQM=;
 h=date:mime-version:subject:message-id:from;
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

vs_dc_probe() requests the display interrupt before vs_drm_initialize()
assigns dc->drm_dev and creates the CRTCs.  A VSYNC interrupt left active
by the bootloader runs vs_dc_irq_handler() in that window, and
vs_drm_handle_irq() dereferences the still-NULL dc->drm_dev.

Pass the IRQ into vs_drm_initialize() and request it after
drm_vblank_init() and drm_mode_config_reset(), but before
drm_dev_register() and drm_client_setup(), so dc->drm_dev and the CRTCs
are ready before the handler can run while vblank interrupts remain
available for initial client modesets.

Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on v7.4-rc6 (292ac9b693fa) with the default flags and
with W=1: no new warnings.  checkpatch.pl --strict is clean.  No runtime
test was possible.

 drivers/gpu/drm/verisilicon/vs_dc.c  | 11 ++---------
 drivers/gpu/drm/verisilicon/vs_dc.h  |  3 +++
 drivers/gpu/drm/verisilicon/vs_drm.c | 10 +++++++++-
 drivers/gpu/drm/verisilicon/vs_drm.h |  2 +-
 4 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/verisilicon/vs_dc.c b/drivers/gpu/drm/verisilicon/vs_dc.c
index f912da6..2043693 100644
--- a/drivers/gpu/drm/verisilicon/vs_dc.c
+++ b/drivers/gpu/drm/verisilicon/vs_dc.c
@@ -28,7 +28,7 @@ static const struct of_device_id vs_dc_driver_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, vs_dc_driver_dt_match);
 
-static irqreturn_t vs_dc_irq_handler(int irq, void *private)
+irqreturn_t vs_dc_irq_handler(int irq, void *private)
 {
 	struct vs_dc *dc = private;
 	u32 irqs;
@@ -152,16 +152,9 @@ static int vs_dc_probe(struct platform_device *pdev)
 		}
 	}
 
-	ret = devm_request_irq(dev, irq, vs_dc_irq_handler, 0,
-			       dev_name(dev), dc);
-	if (ret) {
-		dev_err(dev, "can't request irq\n");
-		goto err_rst_assert;
-	}
-
 	dev_set_drvdata(dev, dc);
 
-	ret = vs_drm_initialize(dc, pdev);
+	ret = vs_drm_initialize(dc, pdev, irq);
 	if (ret)
 		goto err_rst_assert;
 
diff --git a/drivers/gpu/drm/verisilicon/vs_dc.h b/drivers/gpu/drm/verisilicon/vs_dc.h
index ed1016f..5159ec7 100644
--- a/drivers/gpu/drm/verisilicon/vs_dc.h
+++ b/drivers/gpu/drm/verisilicon/vs_dc.h
@@ -10,6 +10,7 @@
 #define _VS_DC_H_
 
 #include <linux/clk.h>
+#include <linux/irqreturn.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
 
@@ -35,4 +36,6 @@ struct vs_dc {
 	struct vs_chip_identity identity;
 };
 
+irqreturn_t vs_dc_irq_handler(int irq, void *private);
+
 #endif /* _VS_DC_H_ */
diff --git a/drivers/gpu/drm/verisilicon/vs_drm.c b/drivers/gpu/drm/verisilicon/vs_drm.c
index fd259d5..083bc8c 100644
--- a/drivers/gpu/drm/verisilicon/vs_drm.c
+++ b/drivers/gpu/drm/verisilicon/vs_drm.c
@@ -5,6 +5,7 @@
 
 #include <linux/aperture.h>
 #include <linux/dma-mapping.h>
+#include <linux/interrupt.h>
 #include <linux/platform_device.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
@@ -82,7 +83,7 @@ static void vs_mode_config_init(struct drm_device *drm)
 	drm->mode_config.helper_private = &vs_mode_config_helper_funcs;
 }
 
-int vs_drm_initialize(struct vs_dc *dc, struct platform_device *pdev)
+int vs_drm_initialize(struct vs_dc *dc, struct platform_device *pdev, int irq)
 {
 	struct device *dev = &pdev->dev;
 	struct vs_drm_dev *vdrm;
@@ -132,6 +133,13 @@ int vs_drm_initialize(struct vs_dc *dc, struct platform_device *pdev)
 
 	drm_mode_config_reset(drm);
 
+	ret = devm_request_irq(dev, irq, vs_dc_irq_handler, 0,
+			       dev_name(dev), dc);
+	if (ret) {
+		dev_err(dev, "can't request irq\n");
+		goto err_fini_poll;
+	}
+
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto err_fini_poll;
diff --git a/drivers/gpu/drm/verisilicon/vs_drm.h b/drivers/gpu/drm/verisilicon/vs_drm.h
index 6063382..bbbf6d2 100644
--- a/drivers/gpu/drm/verisilicon/vs_drm.h
+++ b/drivers/gpu/drm/verisilicon/vs_drm.h
@@ -20,7 +20,7 @@ struct vs_drm_dev {
 	struct vs_crtc *crtcs[VSDC_MAX_OUTPUTS];
 };
 
-int vs_drm_initialize(struct vs_dc *dc, struct platform_device *pdev);
+int vs_drm_initialize(struct vs_dc *dc, struct platform_device *pdev, int irq);
 void vs_drm_finalize(struct vs_dc *dc);
 void vs_drm_shutdown_handler(struct vs_dc *dc);
 void vs_drm_handle_irq(struct vs_dc *dc, u32 irqs);
-- 
2.43.0
