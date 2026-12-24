Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42B5606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cX9C+IXK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF86F10E90D;
	Fri, 25 Dec 2026 09:33:17 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D78CD10E546
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 12:11:52 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f1540b4945so66571f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 04:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798114311; x=1798719111; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BHHjer/VqeYPamromATcB3EDibbGAy3YLdF7L0UNRjo=;
 b=cX9C+IXKr/PLwjB58qfWf8KKsw9aSgb9xjwgIVd9v48K2CnWpTA49lEoiVnRbmLNhh
 LQIqe7JJtYctKCDGJQSe3oOM7t/d2Vnd3/IBo4lG94E3E0rpvP/doZ+yNozrmrWy2Brn
 yQaicigxy5bS5sZQtrxWkYLAP3iE566HA37EKDZRr1HPLAdH3+Y1lBLnPifhtr3tB+Gp
 l/fIYjBnpCg9cnaE1YOe/uUuL0e/Ng6c6s5aYDwdY6q7H9NZGcNdTGzXYApBGlhUcex7
 I48keTKF3RqNpYPHE8hzsA06gd54W9uftdGulzHaLeSTrAFD+p49Mw2Xa1wK966UqgP+
 8zFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114311; x=1798719111;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BHHjer/VqeYPamromATcB3EDibbGAy3YLdF7L0UNRjo=;
 b=cg4liFeKgP2lrD1XpJWUsahRDUp/friF7OvdrVt9L7OHoWdKEy4yJhBXcfy8vm7l9M
 qVGbKE/eCPcOlEicB1hlbS5W78hNqYSJcHChaTS7LnmKbCwvh1qvsUdOc1AypnoqP8hz
 HWxYcheF80zh46nBr1VbMpc8BbyGWGclzjoNsa67S8jaMe0+4gwHAsyrYyDZt4adlxEP
 JTsW+x4EGSmkR4klM7CKWv1aaU6Ch7DSrG40KdnoNK8tPZJmgzj3YVHSUHPZKzkWgof2
 ahkbLP3dft5LXylIwnl73DVPoL8jLjtDh16o5OgPAxjhBqFw3KhOideO62K8Z/gH5aGu
 Q8Hg==
X-Forwarded-Encrypted: i=1;
 AL+hErHFKyEnlMTyGFL62t6WmRoY8hnHKb1Kfat8St2ZR1Joj2ZCCEFPZG3vkrQkiMHTi/m0qGDINZrPyNk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9NtzyxVFFzd5q+3rWqOL1pF++1xccD2VOCwGB1fd48z6nJ9P7
 5Fxc+hu+9fPNQINqRxBvO/AxZhNx0S0oJe4u1vifDqws+fL9L0BcydSi
X-Gm-Gg: AZFdTZfsnmHMemY801heUevCORU/O/Gh2pzolsmjIpN/huSvoy5ndLVhb5R8m/zMu6T
 7orw5sAdMUmQf/sm1Xv4F6JCN87g+ZHJ0jD9dmlPr4SZsX0Dc+5y02ejNu/TaztFQY3jz59m51K
 iyeD9NEgAvBtftPLVdSpHaAe/3n4UH0yZaxsKmWEDtdRF06ayoIFTBW1HDI+WWDjlYawubCU2hW
 ZLwqm8pn7VKQdnZdnUwBGWyfLmblnpTSat31r18d+wWLyWomsI2/TSTfFEmHu+8HFN4YB9Jx1KS
 aj9DyExVnADbmRUEBzmmWGHZJUKUg9/9PXvOt1Dn8K4rM2KRY+iylG8eYx5Z0GAF5vNgxA2No4I
 AgNmCwaGZO2DRN9vASjPrUDUpjbmxFxWtEvtUONYR5VV7dEhU3tYwM6neMpzWlTWOgSSl3q51cG
 LwZ0MhHYRD8SqQXk0bb8iqzCzWis6BlpZT3pvqVLgALVs93Y1SG2ZCCCo18gRLgZav2cuFWmfbR
 zdav1mYsf4EGEUplFGFcX6txDZQ6jaLFcy1xNahS+2l3eNBpJ7RBfGu0kviCj0ftoW8evO7Fwyu
 O9UMqOMh++PUBIR/EfXBxkf+vyLRkA1Q+5CBW2fdUbAadZG7YT2KbNC4KRxvlSwQTDewHE1hh8s
 CIm/t2dNwvqPq68XisDGfWf5Y1tCAJW/U
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id
 ffacd0b85a97d-4effb7b554dmr17506632f8f.3.1798114310816; 
 Thu, 24 Dec 2026 04:11:50 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at.
 [217.149.162.234]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a620sm5676381f8f.2.2026.12.24.04.11.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:11:50 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>,
 Dharma Balasubiramani <dharma.b@microchip.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org,
 Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] drm/atmel-hlcdc: convert to
 drm_mode_config_helper_suspend/resume()
Date: Thu, 24 Dec 2026 13:11:46 +0100
Message-ID: <20261224121146.106905-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

Use drm_mode_config_helper_suspend() and drm_mode_config_helper_resume()

instead of open-coding suspend/resume state handling with

drm_atomic_helper_suspend/resume(), and remove the now unused

suspend.state field from struct atmel_hlcdc_dc.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c | 13 ++++++-------
 drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h |  2 --
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c
index 2f41bce574..034c00c6c8 100644
--- a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c
+++ b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c
@@ -24,6 +24,7 @@
 #include <drm/drm_fourcc.h>
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -983,13 +984,11 @@ static int atmel_hlcdc_dc_drm_suspend(struct device *dev)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct atmel_hlcdc_dc *dc = drm_dev->dev_private;
 	struct regmap *regmap = dc->hlcdc->regmap;
-	struct drm_atomic_commit *state;
-
-	state = drm_atomic_helper_suspend(drm_dev);
-	if (IS_ERR(state))
-		return PTR_ERR(state);
+	int ret;
 
-	dc->suspend.state = state;
+	ret = drm_mode_config_helper_suspend(drm_dev);
+	if (ret)
+		return ret;
 
 	regmap_read(regmap, ATMEL_HLCDC_IMR, &dc->suspend.imr);
 	regmap_write(regmap, ATMEL_HLCDC_IDR, dc->suspend.imr);
@@ -1006,7 +1005,7 @@ static int atmel_hlcdc_dc_drm_resume(struct device *dev)
 	clk_prepare_enable(dc->hlcdc->periph_clk);
 	regmap_write(dc->hlcdc->regmap, ATMEL_HLCDC_IER, dc->suspend.imr);
 
-	return drm_atomic_helper_resume(drm_dev, dc->suspend.state);
+	return drm_mode_config_helper_resume(drm_dev);
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(atmel_hlcdc_dc_drm_pm_ops,
diff --git a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h
index 390dfbf3c7..cbd44a2f24 100644
--- a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h
+++ b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h
@@ -343,7 +343,6 @@ atmel_hlcdc_layer_to_plane(struct atmel_hlcdc_layer *layer)
  * @layers: active HLCDC layers
  * @suspend: used to store the HLCDC state when entering suspend
  * @suspend.imr: used to read/write LCDC Interrupt Mask Register
- * @suspend.state: Atomic commit structure
  */
 struct atmel_hlcdc_dc {
 	const struct atmel_hlcdc_dc_desc *desc;
@@ -354,7 +353,6 @@ struct atmel_hlcdc_dc {
 	struct atmel_hlcdc_layer *layers[ATMEL_HLCDC_MAX_LAYERS];
 	struct {
 		u32 imr;
-		struct drm_atomic_commit *state;
 	} suspend;
 };
 
-- 
2.53.0

