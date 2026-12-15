Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CD1606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=APvyFDP4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4B54112080;
	Tue, 15 Dec 2026 15:49:49 +0000 (UTC)
X-Greylist: delayed 603 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 15:49:00 UTC
Received: from mta-64-227.siemens.flowmailer.net
 (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4468710ED2A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:49:00 +0000 (UTC)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id
 20261215153855382a32ae0e00020732
 for <dri-devel@lists.freedesktop.org>;
 Tue, 15 Dec 2026 16:38:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Fg/l50Z9XVHYPDKKuTQbTy+dGF9NvV5Q5Ev5lOLq9EM=;
 b=APvyFDP41Cl9OFupzfKnDejRjp8DnJ0/NyAIVU4bjdcEeD5OCzeOZTrUQwHFxUvKUgozKh
 IjZ9zjt0K2c0kpM9GqkqCElGcf7Npv0F4l4QOvQbMEC4rVOWcXAjDDC7mdYZO4U5tUrILf+0
 v5JAvhQ+RjnNkYpEqYqAI+uZcJMy0a5SN94szRDmf1E2/npjVaLKfsRJrL582+k7dYuYhA1U
 5NiUnKwKXJlTAxO3ScDZQll+rL4qMEm/Ocr0+V2fCGHhBoLQ2Bd5XAVgPFwgIrDVFuP6Jscs
 uPlAGY/H1KDHXykYIcxE5sWK2FIc+flAdwTxD2oNhOkF5WOawJJKlakA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, thierry.reding@gmail.com, sam@ravnborg.org,
 victor.liu@nxp.com, miquel.raynal@bootlin.com,
 maudspierings@gocontroll.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 2/2] drm/panel: simple: Add optional reset GPIO
Date: Tue, 15 Dec 2026 16:38:40 +0100
Message-ID: <20261215153840.352578-3-alessandro.zini@siemens.com>
In-Reply-To: <20261215153840.352578-1-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some panels have a reset input. panel-common.yaml documents reset-gpios
and the panel-simple bindings accept it, but the driver ignores it, so
the pin stays wherever the bootloader left it. In-tree, the GOcontroll
Moduline Display with the BOE AV101HDT-A10 already describes one; the
Goworld TFM19048B and the Techshine TS-P0700031A, whose support is
under review separately, need it too.

Request the GPIO asserted and assert it again before power is removed.
Do it in the runtime PM callbacks, next to the enable GPIO, so the
reset state follows the panel power state. On power-up, keep reset
asserted for 10 ms after the supply and the enable GPIO are on, then
release it before the prepare delay: this gives the supply time to
settle and the panel a defined minimum reset pulse. No panel
description has reset timing yet; a panel_desc field can replace the
constant once a panel needs another value.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8ee..02ec1fbf40ed0 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -43,6 +43,9 @@
 #include <drm/drm_panel.h>
 #include <drm/drm_of.h>
 
+/* Reset hold time after power-up, while no panel describes its own */
+#define PANEL_SIMPLE_RESET_MS	10
+
 /**
  * struct panel_desc - Describes a simple panel.
  */
@@ -156,6 +159,7 @@ struct panel_simple {
 	struct i2c_adapter *ddc;
 
 	struct gpio_desc *enable_gpio;
+	struct gpio_desc *reset_gpio;
 
 	const struct drm_edid *drm_edid;
 
@@ -306,6 +310,7 @@ static int panel_simple_suspend(struct device *dev)
 {
 	struct panel_simple *p = dev_get_drvdata(dev);
 
+	gpiod_set_value_cansleep(p->reset_gpio, 1);
 	gpiod_set_value_cansleep(p->enable_gpio, 0);
 	regulator_disable(p->supply);
 	p->unprepared_time = ktime_get_boottime();
@@ -338,6 +343,11 @@ static int panel_simple_resume(struct device *dev)
 
 	gpiod_set_value_cansleep(p->enable_gpio, 1);
 
+	if (p->reset_gpio) {
+		msleep(PANEL_SIMPLE_RESET_MS);
+		gpiod_set_value_cansleep(p->reset_gpio, 0);
+	}
+
 	if (p->desc->delay.prepare)
 		msleep(p->desc->delay.prepare);
 
@@ -669,6 +679,12 @@ static struct panel_simple *panel_simple_probe(struct device *dev)
 		return dev_err_cast_probe(dev, panel->enable_gpio,
 					  "failed to request GPIO\n");
 
+	panel->reset_gpio = devm_gpiod_get_optional(dev, "reset",
+						    GPIOD_OUT_HIGH);
+	if (IS_ERR(panel->reset_gpio))
+		return dev_err_cast_probe(dev, panel->reset_gpio,
+					  "failed to request reset GPIO\n");
+
 	err = drm_of_get_panel_orientation(dev->of_node, &panel->orientation);
 	if (err) {
 		dev_err(dev, "%pOF: failed to get orientation %d\n", dev->of_node, err);
-- 
2.56.1

