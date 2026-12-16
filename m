Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D9C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EHsh0K/Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0E3C10E7C3;
	Wed, 16 Dec 2026 08:08:55 +0000 (UTC)
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 923251124BE
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797408382; bh=cxpUn6KqKirqYGSsBrm8g9TOYofiJC9ca4LMpbiCejU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=EHsh0K/ZgDxZ8VCvzfrizVzNmZc4u73GntTFqNLHUr6cXGCaYu6FiBxnRgBh0D8Ac
 3q2FBI9BqQZKgnMn6VvzCeS1qqBCpD334ALveq7B8AOpVPZvdDBf8p0U7MYBKo9tJi
 JCPbAhoBSGWHsBrfb5IWxNUJsjHGXEc2J9OjU72A=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 184A8ADC; Wed, 16 Dec 2026 16:06:04 +0800
X-QQ-mid: xmsmtpt1797408377tjyyk0842
Message-ID: <tencent_DD1F84AD4F79BF76A81DE34D1FDE5657DF08@qq.com>
X-QQ-XMAILINFO: MDn9VHkQNqMSLRVF2Esp9Rv16cdXKPpDWOkaiUvJS6X/uQPDkQJjXtXQ1qW0Iz
 A48SHhuIXUuBTyYnXW2K4eLjVu8wPbxzvcSItloBiyDHQ9Af55MlDHIPdjIaV7f5JZeDxzmpx+rR
 hFULlxhPIfC98Ur4bskiXrDUuVoSam0quTAtSIuhnaxbh5gVGM1WT6kDpLXfVRoRqZSIyihkxGV9
 1A9MCTmC/NdPdpDNyeGBT42NrZBgiTiBTXsHKAHgYumgMFSbXlQW4eAd8mVbw5nTbAikXG+clhns
 JB0Cz35iBQDBFWziM9Mu5RDNuY8osSONv2u+qWKm10WKdVE7hW7ZoPDHuyPIfOwzvDqHUqoysEuc
 hyOdYAg0x6LLPWnKmDX6m/4KNlV8RMS8zEzepe2lDW1rv1JHlFSTLwMKrVRz4GYXrkdhVnJRH67e
 EXh7JGtZ1rwJ4sybCwdxKhookoQAu0b8IAjMbLlZJAz+JokJnuBgyanJTTrn5xZ9EP+Hs5P7KwAs
 CbWYKrhryzsEbkf3vRZhJm6CdkdYXSYQd4F+FqyesCnKiwPacdJue7ZydjQ+hDA4P6mSifFubrT7
 81eT6KljY5GtQfIVlN7miKYXNLRuBhsptkFfBInDPveqRYRvreFUvQcEi1CZTACYrlYh90mpY236
 NSssTkVkuQz8UsXfzaJLvX24VcuXVZU86r3nSgZO16lccJ/Pzduo5jollFf6xfFp8uHVc4JtVr/z
 881be1VDP+FzDRYki6B0agGZiBQAV/MZGuyp4aPA2OFKIVzDv2lVgiNq/4y0zd1M74Se3u8lukFj
 IuFSpG1HCevBM3DK1FU1MaOqQYPw3h7qBVGm7rtPsAU0gNzDoy+WitTFh2mYpJdftZtYFtQdNYv9
 ozQsriXZ8ykMcPnfPDaLgeZs3cd4oh7dGTJggEcQn5VA41jGUVTjkLlVm5MDMLLCNcuU9xhiSXWs
 ClY+dQE6gMonTZpxhy0oyPK1FXiyrpdTlqtAVoFP7MLUnJbrlQW5dyfVQ3eSHGYdmmK4C00ETfny
 Qv6WH9BNok5LNSGl0leogsKHp8d+PQHASkUEZRcBypHaRy9Tuw6AbxTPESgcpax6XuijYrebSMCi
 vBYIkqqpM/2G5OnEnrDCQmei8/xA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, rydberg@bitmath.org, deller@gmx.de, 3066883572@qq.com
Subject: [PATCH v8 6/6] backlight: add VIEWE 7KF82 I2C backlight driver
Date: Wed, 16 Dec 2026 16:06:04 +0800
X-OQ-MSGID: <20261216080604.1798-6-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an I2C backlight driver for the VIEWE 7KF82 module MCU at
address 0x45, register 0x86 (brightness 0..255).

Signed-off-by: Hefei <3066883572@qq.com>
---
 MAINTAINERS                            |  1 +
 drivers/video/backlight/Kconfig        | 11 ++++
 drivers/video/backlight/Makefile       |  1 +
 drivers/video/backlight/viewe_bl_i2c.c | 83 ++++++++++++++++++++++++++
 4 files changed, 96 insertions(+)
 create mode 100644 drivers/video/backlight/viewe_bl_i2c.c

diff --git a/MAINTAINERS b/MAINTAINERS
index e56c881..10e5fb6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29594,6 +29594,7 @@ M:	Hefei <3066883572@qq.com>
 L:	dri-devel@lists.freedesktop.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
+F:	drivers/video/backlight/viewe_bl_i2c.c
 
 VIRT LIB
 M:	Alex Williamson <alex@shazbot.org>
diff --git a/drivers/video/backlight/Kconfig b/drivers/video/backlight/Kconfig
index dbf4ca2..fbf02c1 100644
--- a/drivers/video/backlight/Kconfig
+++ b/drivers/video/backlight/Kconfig
@@ -529,6 +529,17 @@ config BACKLIGHT_LED
 	  If you have a LCD backlight adjustable by LED class driver, say Y
 	  to enable this driver.
 
+config BACKLIGHT_VIEWE_I2C
+	tristate "VIEWE I2C backlight"
+	depends on I2C
+	help
+	  Say Y here to enable the I2C backlight driver for VIEWE DSI
+	  modules such as 7KF82. Brightness 0..255 is written to the
+	  panel MCU at I2C address 0x45, register 0x86.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called viewe_bl_i2c.
+
 endif # BACKLIGHT_CLASS_DEVICE
 
 endmenu
diff --git a/drivers/video/backlight/Makefile b/drivers/video/backlight/Makefile
index 3446971..d716ffe 100644
--- a/drivers/video/backlight/Makefile
+++ b/drivers/video/backlight/Makefile
@@ -64,3 +64,4 @@ obj-$(CONFIG_BACKLIGHT_WM831X)		+= wm831x_bl.o
 obj-$(CONFIG_BACKLIGHT_ARCXCNN) 	+= arcxcnn_bl.o
 obj-$(CONFIG_BACKLIGHT_RAVE_SP)		+= rave-sp-backlight.o
 obj-$(CONFIG_BACKLIGHT_LED)		+= led_bl.o
+obj-$(CONFIG_BACKLIGHT_VIEWE_I2C)	+= viewe_bl_i2c.o
diff --git a/drivers/video/backlight/viewe_bl_i2c.c b/drivers/video/backlight/viewe_bl_i2c.c
new file mode 100644
index 0000000..bef7ab3
--- /dev/null
+++ b/drivers/video/backlight/viewe_bl_i2c.c
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 VIEWE
+ *
+ * I2C backlight for VIEWE 7KF82 DSI modules (MCU @0x45, register 0x86, 0..255).
+ */
+
+#include <linux/backlight.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/property.h>
+
+#define VIEWE_BL_REG		0x86
+#define VIEWE_BL_MAX		255
+#define VIEWE_BL_DEFAULT	200
+
+static int viewe_bl_update_status(struct backlight_device *bd)
+{
+	struct i2c_client *client = bl_get_data(bd);
+
+	return i2c_smbus_write_byte_data(client, VIEWE_BL_REG,
+					 backlight_get_brightness(bd));
+}
+
+static const struct backlight_ops viewe_bl_ops = {
+	.options = BL_CORE_SUSPENDRESUME,
+	.update_status = viewe_bl_update_status,
+};
+
+static int viewe_bl_probe(struct i2c_client *client)
+{
+	struct backlight_properties props = {
+		.type = BACKLIGHT_RAW,
+		.max_brightness = VIEWE_BL_MAX,
+	};
+	struct backlight_device *bd;
+	u32 brightness = VIEWE_BL_DEFAULT;
+	int error;
+
+	device_property_read_u32(&client->dev, "default-brightness", &brightness);
+	if (brightness > VIEWE_BL_MAX)
+		brightness = VIEWE_BL_MAX;
+	props.brightness = brightness;
+
+	bd = devm_backlight_device_register(&client->dev,
+					    dev_name(&client->dev),
+					    &client->dev, client,
+					    &viewe_bl_ops, &props);
+	if (IS_ERR(bd))
+		return PTR_ERR(bd);
+
+	error = backlight_update_status(bd);
+	if (error)
+		return error;
+
+	return 0;
+}
+
+static const struct of_device_id viewe_bl_of_match[] = {
+	{ .compatible = "viewe,7kf82-backlight" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, viewe_bl_of_match);
+
+static const struct i2c_device_id viewe_bl_id[] = {
+	{ .name = "7kf82-backlight" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, viewe_bl_id);
+
+static struct i2c_driver viewe_bl_driver = {
+	.driver = {
+		.name = "viewe_bl_i2c",
+		.of_match_table = viewe_bl_of_match,
+	},
+	.probe = viewe_bl_probe,
+	.id_table = viewe_bl_id,
+};
+module_i2c_driver(viewe_bl_driver);
+
+MODULE_AUTHOR("Hefei <3066883572@qq.com>");
+MODULE_DESCRIPTION("VIEWE 7KF82 I2C backlight");
+MODULE_LICENSE("GPL");
-- 
2.55.0.windows.5

