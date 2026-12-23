Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BF1606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lhS6uupD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91B7D10F0CC;
	Wed, 23 Dec 2026 08:47:05 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3696110F148
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797993095; bh=ClGqyBP9KsK9CVaWiYb7FeuRGXdKVNzbPMegYelukpU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=lhS6uupDKikfE87yVXh12YH+oGcL4lum5AwROJyl+2eV9dui9/0vZWHCO2D4V3H7h
 +cdnrOLNfEgNlXYJQDgGwcdKn8G5IPKKRQleNpVldZj+QXrFyW5jdbpHf0ylG/hAjz
 r/dg71Dd1iIMDR/jAV0l0GHjXhQz6MQROFo23xrM=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 7D98BAF9; Wed, 23 Dec 2026 10:31:25 +0800
X-QQ-mid: xmsmtpt1797993091towce044m
Message-ID: <tencent_8F2CEF9EBFDB0D3D0CF46DDEF0310ACBE709@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5bHI+uNlSZSvnidsOp16GSH0NFsD2/blk15IkNxud9ckD37J1Ro
 FN762jCftH2h3meOua4cqRfTst0KW1YP18vZnw/vy0HFJglzKnVmBlmReV9sd6NeZ9+QF7M305Hk
 4QIpBFNUpfIqNKTwD2ynnPCKkyNg/vOOTGh5GU0Dmxoc9SfNkZ9SteSzOrwwwPOk2buJbpvi4fSa
 XG/Koy4KgPYZeO2dhWrSZuTKliR7xQT8ElUcZrO0tnKoDOfC48YTetHhUj/6r5sC7GQelD9g+i6K
 67kzVihpY+486PFbHkCJp/tQJl06H+5vwXPPz7iChwBgVdn07+MveaNi6C//FVYK4G3fxMr1UcMw
 Bz92JB1St0+voC03xuKSIQkhGqUNARgCcHRO7KzS8rzQMYu/1YufVMiHKFWGA5IK7e/DL0rSvnOg
 kJwxuVVd3Th/StoXjaZaRJjoX99Zg/n6+h+wrsCi25eKL5UL9j3gQq8CNa8nVOfJzcG9JegEOKnp
 REz463DEa8j20yxPz5YyJbq7oZnXgvUUB6r012v39c1YAf1TpFRoj9JZDrKOKTv0DG3YoRv6oJnj
 YXLRo1HxSRseRufTJZDiYLz2h9vu2YS+K9NWB4vSxJYvMlmtQ6/rnCIjeoS/0MeeeVYES4/ZL3p5
 oXAm7qTEnAl6LbiHCbwbwJGRCghBBrgCeD1vslEfhb4pCn2tjmTdfJeV3uebiKQt3ZY2nrtkCeed
 AeCnvp5XfDAqLEbNBObiRnJFNW2OfjjSUfkTm5m+ecMqLs582T5sRmoS3U9utefnNOCN7nIjFgPw
 7y4QFWhnJuAqrPXopx/WLc6TJEKGWdTrjGI/0CSYD+xsfkRGJ2HH84hq8Z/YmnuWdWYBnfh6SkGy
 17+dn0jcsQoyQFf+2HMohxV8vjEL/GM9qfWts+qXlzeQPAGqY4/szyx+uH0YNPJqDx11947aDiJi
 ofuKVhC73Wx4A1+jT4xlFyJs1LNCl/Ps/GS7lMD7+UFXylYMVSVI7HFl79qgYAYm+89gkNEH9OQp
 +4HJVdpchcC2p1gleI+z23DSKAsEKmumxiH2/IrJvP2YzstlODjzumBJ4pG6bXiwaqy+oCx5NV/N
 xKyKulVjl6/MZ1iyQ+KW3eX9bgHupWol4vcGj68RhTbB5aYNBQ240PEXZbESLYs1nSqAQIFrE7A9
 T1wOsDddk6QsrOwg==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH 3/6] gpio: waveshare-dsi: Add support for the Freenove panel
 MCU
Date: Wed, 23 Dec 2026 10:31:02 +0800
X-OQ-MSGID: <20261223023105.694-3-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
on controllers that support combined transfers. Behaviour for
waveshare,dsi-touch-gpio is unchanged.

Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 drivers/gpio/Kconfig              |  4 +-
 drivers/gpio/gpio-waveshare-dsi.c | 98 ++++++++++++++++++++++++-------
 2 files changed, 78 insertions(+), 24 deletions(-)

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
index bf7fbcc95..fe082c155 100644
--- a/drivers/gpio/gpio-waveshare-dsi.c
+++ b/drivers/gpio/gpio-waveshare-dsi.c
@@ -5,11 +5,13 @@
  */
 
 #include <linux/backlight.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/fb.h>
 #include <linux/gpio/driver.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
 /* I2C registers of the microcontroller. */
@@ -31,10 +33,17 @@ enum {
 
 #define NUM_GPIO 16
 
+struct waveshare_gpio_info {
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
@@ -56,6 +65,20 @@ static int waveshare_gpio_get(struct waveshare_gpio *state, unsigned int offset)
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
@@ -71,9 +94,9 @@ static int waveshare_gpio_set(struct waveshare_gpio *state, unsigned int offset,
 
 	state->poweron_state = last_val;
 
-	err = regmap_write(state->regmap, REG_TP, last_val >> 8);
+	err = waveshare_gpio_write(state, REG_TP, last_val >> 8);
 	if (!err)
-		err = regmap_write(state->regmap, REG_LCD, last_val & 0xff);
+		err = waveshare_gpio_write(state, REG_LCD, last_val & 0xff);
 
 	return err;
 }
@@ -104,13 +127,39 @@ static int waveshare_gpio_update_status(struct backlight_device *bl)
 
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
@@ -118,13 +167,16 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	struct device *dev = &i2c->dev;
 	struct backlight_device *bl;
 	struct regmap *regmap;
-	unsigned int data;
 	int ret;
 
 	state = devm_kzalloc_obj(dev, *state);
 	if (!state)
 		return -ENOMEM;
 
+	state->info = device_get_match_data(dev);
+	if (!state->info)
+		return -ENODEV;
+
 	ret = devm_mutex_init(dev, &state->dir_lock);
 	if (ret)
 		return ret;
@@ -133,6 +185,10 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
+	ret = devm_mutex_init(dev, &state->xfer_lock);
+	if (ret)
+		return ret;
+
 	regmap = devm_regmap_init_i2c(i2c, &waveshare_gpio_regmap_config);
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to allocate register map\n");
@@ -140,23 +196,11 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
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
@@ -188,8 +232,18 @@ static int waveshare_gpio_probe(struct i2c_client *i2c)
 	return PTR_ERR_OR_ZERO(bl);
 }
 
+/* The Freenove MCU rejects repeated-start reads and needs >= 1 ms between transfers */
+static const struct waveshare_gpio_info freenove_panel_mcu_info = {
+	.xfer_delay_us = 1000,
+};
+
+static const struct waveshare_gpio_info waveshare_dsi_touch_info = {
+	.read_id = true,
+};
+
 static const struct of_device_id waveshare_gpio_dt_ids[] = {
-	{ .compatible = "waveshare,dsi-touch-gpio" },
+	{ .compatible = "freenove,panel-mcu", .data = &freenove_panel_mcu_info },
+	{ .compatible = "waveshare,dsi-touch-gpio", .data = &waveshare_dsi_touch_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, waveshare_gpio_dt_ids);
-- 
2.56.1.windows.1

