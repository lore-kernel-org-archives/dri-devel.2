Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853C2606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w1D+SdPV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98E1A1120C7;
	Fri, 11 Dec 2026 03:25:03 +0000 (UTC)
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com
 [203.205.221.149])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3236010ECB3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796959492; bh=cxpUn6KqKirqYGSsBrm8g9TOYofiJC9ca4LMpbiCejU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=w1D+SdPVWkhCK9y1m+VDnfn8bu/N599a3qAm5ktwh+Ax5F/rHdzLp1/zv3lN2Oggh
 9ahgfyLwsyNLedn1xAsYgCutKzYtDrgtv5SYcUzCfKr5Jb90YVqdmMWz4WNOq7aCKu
 U1gb9RG/oyMuhuMPeP17JhPZyM1AECVWBr6n+9Qo=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959487tzcnrq97g
Message-ID: <tencent_73EF500BC6613EEEAD74BE2309B39EA67E09@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5jzpVBdqnRs+/hrAccFFR0Jv6yEQQ1uL5M3O6yHIY8+drrvz8qR
 OPJcbpUpYOBoLKSY63hghdpF1Q6YFGbldNfeC85WsLgDnv62k/Is2iI1/y/0JjF6i6yl2El5cCPj
 TFHmpF57dXoA7b0R/+K1eDrQN46IM0UTgJBGdxQDWqr0exNL2BhTCy9pA8abmUegjjeWXxtI+NPF
 JduTgKPiVVhCVCokbmqIYXPMd0Ra6+t3pFbjhskJSsbe5vRb6KVju18sYlEHc460Pnqr5tSaXWID
 25qGKzllShaEhRLsU52yzH3ASdKQDy5O76NDNsuA7dSO6FvxVwvFfmGj1LVeA91VprTYwrWaVHWP
 ln5Fc1e4yuqJY4MGpss3rDnYm4ZlVH+TcT2uvlDun0vBlK2R+F4DNxEHn7FFLRCC4Rdr8VLsJ+tQ
 YtTmPxvKCC58Ob8WwY41gvKmgPsHOZ9sTr5FPaRi/PsHQUoq++AnZWebeRmpgUoYcI9fB4Ssgu5V
 6AmLBbLWRgu8UzNJvCjjEQB2tNAM57bZiOdzXeJxte4SRZwfQ7f6M5zcSTVzNaCW6BF9RyjWqYzU
 GyLJVobOnMzkSC1CWwiohMBKz1mlBXzZZOwMTZTBV6/6NdmYFzfYNDuo5z5LDz5XzM1onzpubc/3
 5jebbL3Yk3nZQ9fIYxxk+R4ho9XoLad8T39JIDue10QYxIxqHLak9yt9JJCb9QfU6P+1obkLkoer
 EAguzqmE6PBiJEwuM20MIOt/M/R14xoH9uQml+CK2P0OyRLyFXWkEgUTCF7muHkd7NKD9uGVSVTg
 8hIWUN/2znsbbKyXIrFXHb1O4JsQCfuOMlnBOzI40zDzuOn4F5e9XuJEOo27o/yXKI+ZXfWV+vw7
 EmDPSNsas1hS8tAQEM76pX2+9QkhnytGkd7RPYCz+Em7qI+2Ov6oGoku6fNIptNYvk8YCPW6E2CE
 VjkAif/dPo04YsVetneep3b82zPPzGeZ/yuOfFOrj9GikB3iAgNHC26JCXw7bnJFauu9SU6cg9jT
 RYWyG7OXPNx7YgzOMm0W4QyP7nZWqSk2WccGs1mr7THkkTlV4lTGJfB4nXGivIaCAOF/m4aiMdBv
 D8e+iu
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, airlied@gmail.com,
 simona@ffwll.ch, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, rydberg@bitmath.org, deller@gmx.de, 3066883572@qq.com
Subject: [PATCH v7 6/6] backlight: add VIEWE 7KF82 I2C backlight driver
Date: Fri, 11 Dec 2026 11:24:31 +0800
X-OQ-MSGID: <20261211032431.586-6-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261211032431.586-1-3066883572@qq.com>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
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

