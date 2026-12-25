Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856F6606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dki5cew1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7422010F15B;
	Fri, 25 Dec 2026 09:33:29 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D34E10E231
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798163218; bh=+pyxBXB2TGr6IsBncgmQbqAFMO7jHRkHdYIEKFM+34s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dki5cew1rjqYgMR0qhYA/2scHxJ75oyW2V9k6IVyqH8/Uc3xXYTTtm7b0QHCo/7XE
 l7/rFpwmkQ5wSgyteKUH7qYygKA+GFKHa39fbY00Q2Ai0fHHhC01NvE+f9l5dyZjkK
 qv3wB3sVHdUfIltxdCwTnsDfViQG7AN8JBridFPY=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163213t76ushxl2
Message-ID: <tencent_E9B7060CFB722A4BD767A1F6368F2DFDAC07@qq.com>
X-QQ-XMAILINFO: NQQUvflVuqBOOVA3w/wzDGBgeKzzh2HelXd+J288+zLsSKHukDmcyo5dSwTzfj
 WqHmHmJqKRXMfHgEOTfpXCXtwwB8Dcmro/6SPKaRUPVWaifpklBFJTnVUDTH1xqvMZvwWdLOBOS2
 aDcls65DavKjaNNzYh/anEFjzU7yPV68dFthWiwYm7/UODt+ccVOA3UtFdi7jIRXHRu3bOJD7u2F
 unM1VXKOCNuMa1tcEw6Q1ZjVa06TTPZYRsIlst2dXxkb5WiWbNQWYGuxfHPf0hMdirEKw7RSTz9o
 F53cZEjhIZO3t6/HCc/e8Tbo5KeTOXQ1Vkps2uMkV/ZFCWZaC+CergaUZaxWOK/Y04XBEDpOrkVq
 Xy9NTU9qL8dNduJwJ8RWoHGT3WG2fPt5OjvhLBCPL/+267P/s63r+1Ec4j4Fzrt3tt3fzM6GlfcA
 62sccdwYGGSKffrFEIZmxB3dP5rCCSb9IVOth7QiYHmw/etDNI/j4Elz7VkbX/19bSwaJocZhwvO
 uSj1NTpy6ECuts1rpPfprOoNJ5QOc+hH/QiaDTkj8ZbbtvPw6AhgYeBb+XtNtrzca61KBgW0IPKH
 mmtnRAXl+66MEuj3GrY09zUVQ6C+4p9FlBzoE8TK+0NGngGIsMnB84jbk2EHxaNHPw33Fru8t5nv
 AeyGU08ZgDgsZCRnV0m82BiQg2GvNSnJFGPGmXCuU48vw3pjmxUzheTchVTrWyO8npgbYOUbuw3e
 hZBqrCL07Nv2hp2T2tXNnMHdby9MYypcyaDdokZzpoWHwe/nmU2aEQUx1wBqaSBpwBQYfDymVkNJ
 9IG1rw4aKy2oyKGoAiN/vN4KfyEtRdZGoHUKzjJOG4hxr33c1Sl6WRLVjAdoQhzPKCxxL9qUOhq2
 9+yT/jW9x/tkREKiG0oWFgXvUrmAODB/eouj8ZB0qY1dnJSNfHWdcaTLQDLhSOj0/zuO52c4euzP
 QLj7nvxMXrGd3KVEb8indIzUMQamb3rgOogQDao5xSqNInPGd9870XeINN1yUuTBXbqZsOJ6en6t
 tzY71tgCGu+duaePkbl+4tDRIGAfm51EhuuKbXGsLLLn1q0jHNvmI0y1M2G8hLjIpuwZ7GlBaKIm
 W906zGgBQWmWzo2jc5IVskjPk+OzWYaxzwU1C3ZvMijGnz74XLffgssgDHEMALl0aiURtsb/2CTZ
 bK9e+KuiTw4R7FhxC2TAa0/NCA
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH v2 3/6] gpio: waveshare-dsi: Add support for the Freenove
 panel MCU
Date: Fri, 25 Dec 2026 09:46:25 +0800
X-OQ-MSGID: <20261225014629.197-3-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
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

The Freenove FNK0118C panel MCU uses the Waveshare register map, but its
I2C slave only handles a write after the STOP condition, from its main
loop, so back-to-back transfers can be lost. The vendor protocol
specification requires at least 1 ms between transfers. It also does not
support repeated-start reads.

Add per-compatible match data. Serialise all register writes and delay
after each one when required, and only read the identification registers
on controllers that support combined transfers. Mark all registers of
the Freenove MCU as unreadable, so that regmap debugfs does not issue
such reads either. Add an I2C ID table to keep devices created through
sysfs working. Behaviour for waveshare,dsi-touch-gpio is unchanged.

Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 drivers/gpio/Kconfig              |   4 +-
 drivers/gpio/gpio-waveshare-dsi.c | 129 ++++++++++++++++++++++++------
 2 files changed, 108 insertions(+), 25 deletions(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c..b36eb19b9 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -883,8 +883,8 @@ config GPIO_WAVESHARE_DSI_TOUCH
 	select REGMAP_I2C
 	help
 	  Enable support for the GPIO and PWM controller found on Waveshare DSI
-	  TOUCH panel kits. It provides GPIOs (used for regulator control and
-          resets) and backlight support.
+	  TOUCH panel kits and on the Freenove FNK0118C panel. It provides GPIOs
+	  (used for regulator control and resets) and backlight support.
 
 config GPIO_WCD934X
 	tristate "Qualcomm WCD9340/WCD9341 GPIO controller driver"
diff --git a/drivers/gpio/gpio-waveshare-dsi.c b/drivers/gpio/gpio-waveshare-dsi.c
index bf7fbcc95..781f4b38c 100644
--- a/drivers/gpio/gpio-waveshare-dsi.c
+++ b/drivers/gpio/gpio-waveshare-dsi.c
@@ -5,9 +5,11 @@
  */
 
 #include <linux/backlight.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/fb.h>
 #include <linux/gpio/driver.h>
+#include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/regmap.h>
@@ -31,10 +33,18 @@ enum {
 
 #define NUM_GPIO 16
 
+struct waveshare_gpio_info {
+	const struct regmap_config *regmap_config;
+	bool read_id;
+	unsigned int xfer_delay_us;
+};
+
 struct waveshare_gpio {
 	struct mutex dir_lock;
 	struct mutex pwr_lock;
+	struct mutex xfer_lock;		/* serialises register writes */
 	struct regmap *regmap;
+	const struct waveshare_gpio_info *info;
 	u16 poweron_state;
 
 	struct gpio_chip gc;
@@ -46,6 +56,23 @@ static const struct regmap_config waveshare_gpio_regmap_config = {
 	.max_register = REG_VERSION,
 };
 
+static const struct regmap_range freenove_fnk0118c_no_rd_ranges[] = {
+	regmap_reg_range(0, REG_VERSION),
+};
+
+static const struct regmap_access_table freenove_fnk0118c_rd_table = {
+	.no_ranges = freenove_fnk0118c_no_rd_ranges,
+	.n_no_ranges = ARRAY_SIZE(freenove_fnk0118c_no_rd_ranges),
+};
+
+/* Keeps debugfs from issuing repeated-start reads */
+static const struct regmap_config freenove_fnk0118c_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = REG_VERSION,
+	.rd_table = &freenove_fnk0118c_rd_table,
+};
+
 static int waveshare_gpio_get(struct waveshare_gpio *state, unsigned int offset)
 {
 	u16 pwr_state;
@@ -56,6 +83,20 @@ static int waveshare_gpio_get(struct waveshare_gpio *state, unsigned int offset)
 	return !!pwr_state;
 }
 
+static int waveshare_gpio_write(struct waveshare_gpio *state, unsigned int reg,
+				unsigned int val)
+{
+	int err;
+
+	guard(mutex)(&state->xfer_lock);
+
+	err = regmap_write(state->regmap, reg, val);
+	if (state->info->xfer_delay_us)
+		fsleep(state->info->xfer_delay_us);
+
+	return err;
+}
+
 static int waveshare_gpio_set(struct waveshare_gpio *state, unsigned int offset, int value)
 {
 	u16 last_val;
@@ -71,9 +112,9 @@ static int waveshare_gpio_set(struct waveshare_gpio *state, unsigned int offset,
 
 	state->poweron_state = last_val;
 
-	err = regmap_write(state->regmap, REG_TP, last_val >> 8);
+	err = waveshare_gpio_write(state, REG_TP, last_val >> 8);
 	if (!err)
-		err = regmap_write(state->regmap, REG_LCD, last_val & 0xff);
+		err = waveshare_gpio_write(state, REG_LCD, last_val & 0xff);
 
 	return err;
 }
@@ -104,13 +145,39 @@ static int waveshare_gpio_update_status(struct backlight_device *bl)
 
 	waveshare_gpio_set(state, GPIO_BL_ENABLE, brightness);
 
-	return regmap_write(state->regmap, REG_PWM, brightness);
+	return waveshare_gpio_write(state, REG_PWM, brightness);
 }
 
 static const struct backlight_ops waveshare_gpio_bl = {
 	.update_status = waveshare_gpio_update_status,
 };
 
+static int waveshare_gpio_read_id(struct device *dev, struct regmap *regmap)
+{
+	unsigned int data;
+	int ret;
+
+	ret = regmap_read(regmap, REG_ID, &data);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "Failed to read register\n");
+
+	dev_dbg(dev, "waveshare panel hw id = 0x%x\n", data);
+
+	ret = regmap_read(regmap, REG_SIZE, &data);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "Failed to read register\n");
+
+	dev_dbg(dev, "waveshare panel size = %d\n", data);
+
+	ret = regmap_read(regmap, REG_VERSION, &data);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "Failed to read register\n");
+
+	dev_dbg(dev, "waveshare panel mcu version = 0x%x\n", data);
+
+	return 0;
+}
+
 static int waveshare_gpio_probe(struct i2c_client *i2c)
 {
 	struct backlight_properties props = {};
@@ -118,13 +185,16 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	struct device *dev = &i2c->dev;
 	struct backlight_device *bl;
 	struct regmap *regmap;
-	unsigned int data;
 	int ret;
 
 	state = devm_kzalloc_obj(dev, *state);
 	if (!state)
 		return -ENOMEM;
 
+	state->info = i2c_get_match_data(i2c);
+	if (!state->info)
+		return -ENODEV;
+
 	ret = devm_mutex_init(dev, &state->dir_lock);
 	if (ret)
 		return ret;
@@ -133,30 +203,22 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
-	regmap = devm_regmap_init_i2c(i2c, &waveshare_gpio_regmap_config);
+	ret = devm_mutex_init(dev, &state->xfer_lock);
+	if (ret)
+		return ret;
+
+	regmap = devm_regmap_init_i2c(i2c, state->info->regmap_config);
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to allocate register map\n");
 
 	state->regmap = regmap;
 	i2c_set_clientdata(i2c, state);
 
-	ret = regmap_read(regmap, REG_ID, &data);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "Failed to read register\n");
-
-	dev_dbg(dev, "waveshare panel hw id = 0x%x\n", data);
-
-	ret = regmap_read(regmap, REG_SIZE, &data);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "Failed to read register\n");
-
-	dev_dbg(dev, "waveshare panel size = %d\n", data);
-
-	ret = regmap_read(regmap, REG_VERSION, &data);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "Failed to read register\n");
-
-	dev_dbg(dev, "waveshare panel mcu version = 0x%x\n", data);
+	if (state->info->read_id) {
+		ret = waveshare_gpio_read_id(dev, regmap);
+		if (ret)
+			return ret;
+	}
 
 	ret = waveshare_gpio_set(state, GPIO_TS_RESET, 1);
 	if (ret)
@@ -188,18 +250,39 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	return PTR_ERR_OR_ZERO(bl);
 }
 
+/* The Freenove MCU rejects repeated-start reads and needs >= 1 ms between transfers */
+static const struct waveshare_gpio_info freenove_fnk0118c_info = {
+	.regmap_config = &freenove_fnk0118c_regmap_config,
+	.xfer_delay_us = 1000,
+};
+
+static const struct waveshare_gpio_info waveshare_dsi_touch_info = {
+	.regmap_config = &waveshare_gpio_regmap_config,
+	.read_id = true,
+};
+
 static const struct of_device_id waveshare_gpio_dt_ids[] = {
-	{ .compatible = "waveshare,dsi-touch-gpio" },
+	{ .compatible = "freenove,fnk0118c", .data = &freenove_fnk0118c_info },
+	{ .compatible = "waveshare,dsi-touch-gpio", .data = &waveshare_dsi_touch_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, waveshare_gpio_dt_ids);
 
+/* For devices created without firmware description, e.g. through sysfs */
+static const struct i2c_device_id waveshare_gpio_i2c_ids[] = {
+	{ .name = "fnk0118c", .driver_data = (kernel_ulong_t)&freenove_fnk0118c_info },
+	{ .name = "dsi-touch-gpio", .driver_data = (kernel_ulong_t)&waveshare_dsi_touch_info },
+	{}
+};
+MODULE_DEVICE_TABLE(i2c, waveshare_gpio_i2c_ids);
+
 static struct i2c_driver waveshare_gpio_regulator_driver = {
 	.driver = {
 		.name = "waveshare-regulator",
 		.of_match_table = of_match_ptr(waveshare_gpio_dt_ids),
 	},
 	.probe = waveshare_gpio_probe,
+	.id_table = waveshare_gpio_i2c_ids,
 };
 
 module_i2c_driver(waveshare_gpio_regulator_driver);
-- 
2.56.1.windows.1


