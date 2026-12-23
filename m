Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CF1606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSq/Pi6p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C129610E4F4;
	Fri, 25 Dec 2026 09:33:17 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3A7810E763
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:46:28 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f7a4fad4a4so3329975ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 09:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798047988; x=1798652788; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4eYaGUvV34yH+AAXyoFUVfXjTs8qryiX6qoPnFTm2eM=;
 b=wSq/Pi6pm3SLgMA2oJr0BziD9ON87Sr4MJUCVeNFRf8xa4a5Ia+g4vW0AKdh6BYtib
 Vy9PfgWRw25m1WCKE91v/SVjGJLR/TnoamFukHTe+V+ToEujBcpNaEqoaIcp0mPYY4nQ
 xpETQo5Tm7xvHxIijK5GvZ2PAjt4slvnQxEQzXJF4/e56jQlAbPZhoqXN3X6qiuvDril
 /5DZpV4dSspp0MPnXAOQ4oBoHwWjVIJTEpyJhpdoTcgafc3ebPqBSy8qaVsZRLwsnd4F
 HIE0Ml4PVmodhKRQlU79ay2eJKF4K+KbzJCVFLTaV3X+7jI90omomDqXdSbCZolGZR+o
 MXKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798047988; x=1798652788;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4eYaGUvV34yH+AAXyoFUVfXjTs8qryiX6qoPnFTm2eM=;
 b=eX0F1EeSitx389omtLe4WbE6PYRPx0lvNW4ds5BOg64T8OkttUTcz7/IUJDVGtfZd5
 NE7OQrCXEBw8acWpJ5GAM8GBKHe012ErmhNMWHor3OS8Syiz6Y8GZ2LQ9PGbEaCTS+px
 2F6s5Q45mH3L9QcwVaBfnJCwieWx6IbyljKarHHGYEo0NqmCMfxbDNHWeVXdCTj08Eme
 OAKLFPQZvClZU4yDyqp4/DT3yL1F4z/BvkbB0LRWXgZl6MDCfvLGUjD7/Vgx1x+fqj88
 oKP0zgC/jTMPVeoMPpW3v34G4Ld3UU0J+S6yXbtEfh9+l5k6NUpgy8U6e4OtrXx8dyRO
 8Mtg==
X-Forwarded-Encrypted: i=1;
 AL+hErG2mg+0ueolUA2vB+HJ/+y5JpdwCXLZZsDS65UCwSanceSr/X7GsIIck8dzirT5s0hi4OWiB9YE3mM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGUB69UYfilu3Ru56G+NbeB/83jF8f2T5HjcPHsD1vKDq/EeI2a
 3edH0m9FjIeF4/wBAf0n1p4GgkGdqrgPkW1TvoV1nYNpxkn4qfmfT5i0
X-Gm-Gg: AZFdTZfIMAoWoJBYrBS9uVKCt/HUGX8SiJcd8WRgOaB8MHba97c6BI9Oy4fQsH72nRP
 V11x+UpyU+VL6cXizEqSmILJlmQzvHaJJrAFAr8gPVP3o6Yg2df4DyMrW2OJlfwqW6bR3fhjqoY
 gXlsBYcfNyFVsw8dTNi6zckaIyFcY18yAoW0Q/vso/KZ4eHzdjR+AY/Gn7nHUMvLrNkYL1CvbFM
 g+l9lFixZKuf94BxOexy0aOcTO2H+nYGehUVQsubCC6P/BQkNPYZOs5JK9FotLzFCS6ULT40CE2
 eWPYpWr0o/D5OW7GlBg8HfZpdBU9RGPYIN7aA8lmJrDuGL/3+HGcMMsvMABjLly6OcJbmk6nnie
 xlZQQqvM4c7gmdpwoTw21oMxNGy9J81kT+PxOEdgwMoNYnLnt/UO46kJjAWClVEMqiRR7QhDKBo
 aV/SKtqVx7fbTLVN8jnSfkqzPFS+cJaYyI01GaN62kbXyOFa+ryuvN0SkWY0jVGScT+mC+0qzYc
 iiQezv1EtGOdyrX/1fjvJlowhSCKJwhUD0nNY0zLJ5YDGCV0AAcpkJjERChrAmuTNS/qxpmtBWU
 O9wSWe5eU7SZtVpuTlDTAD9lxH0/kbfhP0q0iRDUqnWXClNbJG3mMAFb83X+mw==
X-Received: by 2002:a17:902:ce92:b0:2f0:a112:cf02 with SMTP id
 d9443c01a7336-2f765998eb8mr52085975ad.21.1798047987966; 
 Wed, 23 Dec 2026 09:46:27 -0800 (PST)
Received: from vikash-ThinkPad-P14s-Gen-2i..
 ([2406:7400:56:d913:9274:a43f:e52c:b2c5])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628eef4sm11271139b3a.46.2026.12.23.09.46.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:46:27 -0800 (PST)
From: vikashdyota-star <vikash.dyota@gmail.com>
To: lee@kernel.org
Cc: danielt@kernel.org, jingoohan1@gmail.com, deller@gmx.de,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 vikashdyota-star <vikash.dyota@gmail.com>
Subject: [PATCH] mfd: Add EP93xx MFD driver
Date: Wed, 23 Dec 2026 23:16:12 +0530
Message-Id: <20261223174612.639100-1-vikash.dyota@gmail.com>
X-Mailer: git-send-email 2.34.1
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: vikashdyota-star <vikash.dyota@gmail.com>
---
 drivers/mfd/Kconfig                 | 11 +++++
 drivers/mfd/Makefile                |  1 +
 drivers/mfd/ep93xx-mfd.c            | 68 +++++++++++++++++++++++++++++
 drivers/video/backlight/ep93xx_bl.c | 62 +++++++++++---------------
 drivers/video/fbdev/ep93xx-fb.c     | 47 ++++++++------------
 5 files changed, 123 insertions(+), 66 deletions(-)
 create mode 100644 drivers/mfd/ep93xx-mfd.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 7758b06774f3..f639546eda47 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -6,6 +6,17 @@
 if HAS_IOMEM
 menu "Multifunction device drivers"
 
+config MFD_EP93XX
+	tristate "Cirrus Logic EP93xx Display MFD support"
+	depends on ARCH_EP93XX || COMPILE_TEST
+	select MFD_CORE
+	select REGMAP_MMIO
+	help
+	  Say yes here to enable support for the Cirrus Logic EP93xx
+	  shared display and backlight Multi-Function Device core.
+	  This driver claims the shared MMIO register space and registers
+	  the ep93xx-fb and ep93xx-bl child platform devices.
+
 config MFD_CORE
 	tristate
 	select IRQ_DOMAIN
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 166b25638f7f..99c23d0a7811 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -4,6 +4,7 @@
 #
 
 88pm860x-objs			:= 88pm860x-core.o 88pm860x-i2c.o
+obj-$(CONFIG_MFD_EP93XX)	+= ep93xx-mfd.o
 obj-$(CONFIG_MFD_88PM860X)	+= 88pm860x.o
 obj-$(CONFIG_MFD_88PM800)	+= 88pm800.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM805)	+= 88pm805.o 88pm80x.o
diff --git a/drivers/mfd/ep93xx-mfd.c b/drivers/mfd/ep93xx-mfd.c
new file mode 100644
index 000000000000..db6028665f7e
--- /dev/null
+++ b/drivers/mfd/ep93xx-mfd.c
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/mfd/core.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static const struct mfd_cell ep93xx_cells[] = {
+	{ .name = "ep93xx-fb", },
+	{ .name = "ep93xx-bl", },
+};
+
+static const struct regmap_config ep93xx_mfd_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = 0x400,
+};
+
+static int ep93xx_mfd_probe(struct platform_device *pdev)
+{
+	struct regmap_config const regmap_config = ep93xx_mfd_regmap_config;
+	struct resource *mem_res;
+	void __iomem *base;
+	struct regmap *regmap;
+
+	/* Get the MMIO resource from the platform device */
+	mem_res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!mem_res)
+		return -ENXIO;
+
+	/* Reserve the MMIO resource */
+	if (!devm_request_mem_region(&pdev->dev, mem_res->start,
+				     resource_size(mem_res),
+				     dev_name(&pdev->dev)))
+		return -EBUSY;
+
+	/* Map the MMIO resource into kernel virtual address space */
+	base = devm_ioremap(&pdev->dev, mem_res->start,
+			    resource_size(mem_res));
+	if (!base)
+		return -ENOMEM;
+
+	/* Initialize regmap using the MMIO base address */
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/* Spawn BOTH "ep93xx-fb" and "ep93xx-bl" platform_devices */
+	return devm_mfd_add_devices(&pdev->dev, PLATFORM_DEVID_AUTO,
+				    ep93xx_cells, ARRAY_SIZE(ep93xx_cells),
+				    NULL, 0, NULL);
+}
+
+static struct platform_driver ep93xx_mfd = {
+	.driver = {
+		.name = "ep93xx_mfd",
+	},
+	.probe = ep93xx_mfd_probe,
+};
+module_platform_driver(ep93xx_mfd);
+
+MODULE_AUTHOR("VikashKV");
+MODULE_DESCRIPTION("Parent MFD driver for shared framebuffer and backlight");
+MODULE_LICENSE("GPL");
diff --git a/drivers/video/backlight/ep93xx_bl.c b/drivers/video/backlight/ep93xx_bl.c
index bcfbea77abd1..83cb5399d3d1 100644
--- a/drivers/video/backlight/ep93xx_bl.c
+++ b/drivers/video/backlight/ep93xx_bl.c
@@ -8,25 +8,30 @@
  * BRIGHT, on the Cirrus EP9307, EP9312, and EP9315 processors.
  */
 
+#include <linux/backlight.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
-#include <linux/io.h>
-#include <linux/backlight.h>
+#include <linux/regmap.h>
 
+#define EP93XX_BRIGHTNESS_REG		0x28
 #define EP93XX_MAX_COUNT		255
 #define EP93XX_MAX_BRIGHT		255
 #define EP93XX_DEF_BRIGHT		128
 
 struct ep93xxbl {
-	void __iomem *mmio;
+	struct regmap *regmap;
 	int brightness;
 };
 
 static int ep93xxbl_set(struct backlight_device *bl, int brightness)
 {
 	struct ep93xxbl *ep93xxbl = bl_get_data(bl);
+	int ret;
 
-	writel((brightness << 8) | EP93XX_MAX_COUNT, ep93xxbl->mmio);
+	ret = regmap_write(ep93xxbl->regmap, EP93XX_BRIGHTNESS_REG,
+			   (brightness << 8) | EP93XX_MAX_COUNT);
+	if (ret)
+		return ret;
 
 	ep93xxbl->brightness = brightness;
 
@@ -50,53 +55,38 @@ static const struct backlight_ops ep93xxbl_ops = {
 	.get_brightness	= ep93xxbl_get_brightness,
 };
 
-static int ep93xxbl_probe(struct platform_device *dev)
+static int ep93xxbl_probe(struct platform_device *pdev)
 {
+	struct device *dev = &pdev->dev;
 	struct ep93xxbl *ep93xxbl;
 	struct backlight_device *bl;
-	struct backlight_properties props;
-	struct resource *res;
+	struct backlight_properties props = {
+		.type = BACKLIGHT_RAW,
+		.max_brightness = EP93XX_MAX_BRIGHT,
+	};
 
-	ep93xxbl = devm_kzalloc_obj(&dev->dev, *ep93xxbl);
+	ep93xxbl = devm_kzalloc(dev, sizeof(*ep93xxbl), GFP_KERNEL);
 	if (!ep93xxbl)
 		return -ENOMEM;
 
-	res = platform_get_resource(dev, IORESOURCE_MEM, 0);
-	if (!res)
-		return -ENXIO;
-
-	/*
-	 * FIXME - We don't do a request_mem_region here because we are
-	 * sharing the register space with the framebuffer driver (see
-	 * drivers/video/ep93xx-fb.c) and doing so will cause the second
-	 * loaded driver to return -EBUSY.
-	 *
-	 * NOTE: No locking is required; the framebuffer does not touch
-	 * this register.
-	 */
-	ep93xxbl->mmio = devm_ioremap(&dev->dev, res->start,
-				      resource_size(res));
-	if (!ep93xxbl->mmio)
-		return -ENXIO;
-
-	memset(&props, 0, sizeof(struct backlight_properties));
-	props.type = BACKLIGHT_RAW;
-	props.max_brightness = EP93XX_MAX_BRIGHT;
-	bl = devm_backlight_device_register(&dev->dev, dev->name, &dev->dev,
-					ep93xxbl, &ep93xxbl_ops, &props);
+	ep93xxbl->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!ep93xxbl->regmap)
+		return -ENODEV;
+
+	bl = devm_backlight_device_register(dev, pdev->name, dev, ep93xxbl,
+					    &ep93xxbl_ops, &props);
 	if (IS_ERR(bl))
 		return PTR_ERR(bl);
 
 	bl->props.brightness = EP93XX_DEF_BRIGHT;
 
-	platform_set_drvdata(dev, bl);
+	platform_set_drvdata(pdev, bl);
 
 	ep93xxbl_update_status(bl);
 
 	return 0;
 }
 
-#ifdef CONFIG_PM_SLEEP
 static int ep93xxbl_suspend(struct device *dev)
 {
 	struct backlight_device *bl = dev_get_drvdata(dev);
@@ -111,14 +101,14 @@ static int ep93xxbl_resume(struct device *dev)
 	backlight_update_status(bl);
 	return 0;
 }
-#endif
 
-static SIMPLE_DEV_PM_OPS(ep93xxbl_pm_ops, ep93xxbl_suspend, ep93xxbl_resume);
+static DEFINE_SIMPLE_DEV_PM_OPS(ep93xxbl_pm_ops, ep93xxbl_suspend,
+				ep93xxbl_resume);
 
 static struct platform_driver ep93xxbl_driver = {
 	.driver		= {
 		.name	= "ep93xx-bl",
-		.pm	= &ep93xxbl_pm_ops,
+		.pm	= pm_sleep_ptr(&ep93xxbl_pm_ops),
 	},
 	.probe		= ep93xxbl_probe,
 };
diff --git a/drivers/video/fbdev/ep93xx-fb.c b/drivers/video/fbdev/ep93xx-fb.c
index 801ef427f1ba..702f50648b0d 100644
--- a/drivers/video/fbdev/ep93xx-fb.c
+++ b/drivers/video/fbdev/ep93xx-fb.c
@@ -19,7 +19,7 @@
 #include <linux/slab.h>
 #include <linux/clk.h>
 #include <linux/fb.h>
-#include <linux/io.h>
+#include <linux/regmap.h>
 
 #include <linux/platform_data/video-ep93xx.h>
 
@@ -109,8 +109,7 @@
 struct ep93xx_fbi {
 	struct ep93xxfb_mach_info	*mach_info;
 	struct clk			*clk;
-	struct resource			*res;
-	void __iomem			*mmio_base;
+	struct regmap			*regmap;
 	unsigned int			pseudo_palette[256];
 };
 
@@ -122,13 +121,16 @@ MODULE_PARM_DESC(check_screenpage_bug,
 static inline unsigned int ep93xxfb_readl(struct ep93xx_fbi *fbi,
 					  unsigned int off)
 {
-	return __raw_readl(fbi->mmio_base + off);
+	unsigned int val = 0;
+
+	regmap_read(fbi->regmap, off, &val);
+	return val;
 }
 
 static inline void ep93xxfb_writel(struct ep93xx_fbi *fbi,
 				   unsigned int val, unsigned int off)
 {
-	__raw_writel(val, fbi->mmio_base + off);
+	regmap_write(fbi->regmap, off, val);
 }
 
 /*
@@ -464,13 +466,20 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 	struct ep93xxfb_mach_info *mach_info = dev_get_platdata(&pdev->dev);
 	struct fb_info *info;
 	struct ep93xx_fbi *fbi;
-	struct resource *res;
+	struct regmap *regmap;
 	char *video_mode;
 	int err;
 
+	if (!mach_info && pdev->dev.parent)
+		mach_info = dev_get_platdata(pdev->dev.parent);
+
 	if (!mach_info)
 		return -EINVAL;
 
+	regmap = dev_get_regmap(pdev->dev.parent, NULL);
+	if (!regmap)
+		return -ENODEV;
+
 	info = framebuffer_alloc(sizeof(struct ep93xx_fbi), &pdev->dev);
 	if (!info)
 		return -ENOMEM;
@@ -478,6 +487,7 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, info);
 	fbi = info->par;
 	fbi->mach_info = mach_info;
+	fbi->regmap = regmap;
 
 	err = fb_alloc_cmap(&info->cmap, 256, 0);
 	if (err)
@@ -487,29 +497,6 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 	if (err)
 		goto failed_videomem;
 
-	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-	if (!res) {
-		err = -ENXIO;
-		goto failed_resource;
-	}
-
-	/*
-	 * FIXME - We don't do a request_mem_region here because we are
-	 * sharing the register space with the backlight driver (see
-	 * drivers/video/backlight/ep93xx_bl.c) and doing so will cause
-	 * the second loaded driver to return -EBUSY.
-	 *
-	 * NOTE: No locking is required; the backlight does not touch
-	 * any of the framebuffer registers.
-	 */
-	fbi->res = res;
-	fbi->mmio_base = devm_ioremap(&pdev->dev, res->start,
-				      resource_size(res));
-	if (!fbi->mmio_base) {
-		err = -ENXIO;
-		goto failed_resource;
-	}
-
 	strcpy(info->fix.id, pdev->name);
 	info->fbops		= &ep93xxfb_ops;
 	info->fix.type		= FB_TYPE_PACKED_PIXELS;
@@ -569,7 +556,7 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 failed_videomem:
 	fb_dealloc_cmap(&info->cmap);
 failed_cmap:
-	kfree(info);
+	framebuffer_release(info);
 
 	return err;
 }
-- 
2.34.1

