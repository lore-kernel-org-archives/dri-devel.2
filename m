Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F998606A337
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Z8IC/xFb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02DA71125DF;
	Wed,  2 Dec 2026 22:58:57 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90A3610EADC
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=2rfPpFkeo0X1osal/tgQEQ05U6ETy7hC+ILoNoTwZTo=; t=1796252328; x=1797461928; 
 b=Z8IC/xFbx9C9PEBhMdSrZYVF3QQy6TMA6DbRZUW8IYAawZi2mKgOwlIyi7IDWgOD5HgtmDrapHp
 DTkxTyoSN3yChtcdzLRZiTSyLRBYnQWgfznNU0wLjc6b2RxixymxIEmHSKVuuuVMHHh2TUp/yn48R
 eHUcKZOKTDicC82jCJYpCGNea+YgLkOaVR6gpWvYYb352gWqrd4IXUoms+eyRu4IpMRfoi8RE8u1k
 ++Sr3GsOJkPXjMdMjrOPkeiLSg0W7zl3o0yzMFJiF6KTVZo1rB4XM3VI6DHdzkrWfGUU+AxqaHwfk
 xh00ZFMLdJ89yRxKebtVGUUPNDUJlQx27NLg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:37 +0100
Subject: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=13933; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=3B1X/kCzRZNfSTYtuvETr1LEocrlhlyxxTB097Rz0rI=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKKCWJ/ihbj+g3ZS5pyvsTaF01ju4sefAHOJH
 etxZTbLEL6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCiggAKCRCEYUX6QCjc
 8au/D/9Or9LliJftESTQFYQwk/vlI8Im8Nlu/op6wL33kxTZGIWg5+RTJG6B8ruc9i8JG8s3le6
 P8L+2RHivHRQPM5v96o7V439yk9rt+IawreukgiyxmYpnEzrbGjsGm1e2ZbG2s9/NCtkoZ8QtN1
 KWkqj03GRMNXt4NS8riR/l2SL6RZLCT5ekZk2wEx9w7tnZniM+FtUGZfp5xcZVL+YnYCw+Ljqqc
 oEYZuR++QX8utXa65pRpEgfs5T33NVtm/+2r4/1ygIltNGqfIhxGeuktsTZFE0DCUI4iDyRbCJQ
 WZm8OQ5RUjdDKQx3xpsItjbfJ2DOm2O25V2Wh5tWFu+BEkzQ760pFR1P6BnqwpiprrseBYsA4NI
 kTnMK2gY5loeSs+0dkfPsufQ+XByk+rJErMsl/DQn4w0r0T5rbaAjVcEUXdEw+9HPpOBcfUDQtz
 xFQIXgBXKFuhnq4eWZPI78MTYRNSnlm5SpZK6HXHWNkmAyk3pI0McOFLaIlr8h+W0u0AXy3l/Lr
 jjp/PRJkeclkU3mHCFgZFDmTbIMt2QPFWSrkR6+bwbB2yiVWeh2iPYBkrvcBmpuorEUIx9T4avM
 R3ZSdaJ+lJt/T/su6dckgS7m4dFjET+Wh9nprYxnWGoghtlGYAUwxqNBUftml+rQ1iIFqiNzHpn
 L5RwM1XZstwylsw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a driver for the Awinic AW99703. It currently only implements
controlling the brightness via I2C. Controlling it
via PWM input is not supported at the moment.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/video/backlight/Kconfig   |  10 +
 drivers/video/backlight/Makefile  |   1 +
 drivers/video/backlight/aw99703.c | 462 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 473 insertions(+)

diff --git a/drivers/video/backlight/Kconfig b/drivers/video/backlight/Kconfig
index dbf4ca23a9b6d..2df54994d057e 100644
--- a/drivers/video/backlight/Kconfig
+++ b/drivers/video/backlight/Kconfig
@@ -156,6 +156,16 @@ config BACKLIGHT_ATMEL_LCDC
 	  If in doubt, it's safe to enable this option; it doesn't kick
 	  in unless the board's description says it's wired that way.
 
+config BACKLIGHT_AW99703
+	tristate "Backlight Driver for Awinic AW99703"
+	depends on I2C
+	select REGMAP_I2C
+	help
+	  If you have a backlight connected to the Awininc AW99703
+	  and want to set the brightness through I2C, say y here.
+	  Controlling the brightness through PWM input is not supported
+	  by this driver yet.
+
 config BACKLIGHT_AW99706
 	tristate "Backlight Driver for Awinic AW99706"
 	depends on I2C
diff --git a/drivers/video/backlight/Makefile b/drivers/video/backlight/Makefile
index 34469711c6cd9..09ec9bd71c92a 100644
--- a/drivers/video/backlight/Makefile
+++ b/drivers/video/backlight/Makefile
@@ -25,6 +25,7 @@ obj-$(CONFIG_BACKLIGHT_ADP8870)		+= adp8870_bl.o
 obj-$(CONFIG_BACKLIGHT_APPLE)		+= apple_bl.o
 obj-$(CONFIG_BACKLIGHT_APPLE_DWI)	+= apple_dwi_bl.o
 obj-$(CONFIG_BACKLIGHT_AS3711)		+= as3711_bl.o
+obj-$(CONFIG_BACKLIGHT_AW99703)		+= aw99703.o
 obj-$(CONFIG_BACKLIGHT_AW99706)		+= aw99706.o
 obj-$(CONFIG_BACKLIGHT_BD6107)		+= bd6107.o
 obj-$(CONFIG_BACKLIGHT_CGBC)		+= cgbc_bl.o
diff --git a/drivers/video/backlight/aw99703.c b/drivers/video/backlight/aw99703.c
new file mode 100644
index 0000000000000..ef310bda74513
--- /dev/null
+++ b/drivers/video/backlight/aw99703.c
@@ -0,0 +1,462 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * aw99703.c   aw99703 backlight module
+ *
+ * Copyright (c) 2026 Andreas Kemnade <andreas@kemnade.info>
+ *
+ */
+
+#include <linux/bits.h>
+#include <linux/bitfield.h>
+#include <linux/i2c.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+#include <linux/regulator/consumer.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/gpio/consumer.h>
+#include <linux/delay.h>
+#include <linux/backlight.h>
+#include <linux/regmap.h>
+
+#define AW99703_REG_MAX				0x10
+#define AW99703_REG_MODE			0x02
+#define AW99703_REG_LEDCUR			0x03
+#define AW99703_REG_BSTCTR1			0x04
+#define AW99703_REG_LEDLSB			0x06
+#define AW99703_REG_LEDMSB			0x07
+#define AW99703_REG_TURNCFG			0x09
+
+/* MODE:0x02 */
+#define AW99703_MODE_PDIS_MASK			BIT(4)
+#define AW99703_MODE_MAP_MASK			BIT(2)
+#define AW99703_MODE_WORKMODE_MASK		GENMASK(1, 0)
+#define AW99703_MODE_WORKMODE_STANDBY		0
+#define AW99703_MODE_WORKMODE_BACKLIGHT		BIT(0)
+
+/* LEDCUR:0x03 */
+#define AW99703_LEDCUR_BLFS_MASK		GENMASK(7, 3)
+#define AW99703_LEDCUR_CHANNEL_MASK		GENMASK(2, 0)
+
+/* BSTCTR1:0x04 */
+#define AW99703_BSTCTR1_OVPSEL_MASK		GENMASK(4, 2)
+#define AW99703_BSTCTR1_OCPSEL_MASK		GENMASK(1, 0)
+
+/* BSTCTR2:0x05 */
+#define AW99703_BSTCTR2_IDCTSEL_MASK		BIT(6)
+#define AW99703_REG_BSTCTR2			0x05
+
+/* TURNCFG:0x09 */
+#define AW99703_TURNCFG_ON_TIM_MASK		GENMASK(7, 4)
+#define AW99703_TURNCFG_OFF_TIM_MASK		GENMASK(3, 0)
+
+#define MAX_BRIGHTNESS		(2047)
+
+struct aw99703_data {
+	struct device *dev;
+	struct regmap *regmap;
+	struct regulator *vin;
+	unsigned int brightness;
+	bool enable;
+	u8 pwm_cfg;
+	u8 full_scale_current;
+	struct gpio_desc *hwen_gpio;
+	const char *label;
+	u8 ovp_level;
+	u8 ocp_level;
+	u8 channel_mask;
+	u8 map_type;
+	u8 inductor;
+
+	struct backlight_device *bl_dev;
+};
+
+static int aw99703_set_channel_mask(struct aw99703_data *drvdata)
+{
+	int ret = 0;
+	unsigned int val = FIELD_PREP(AW99703_LEDCUR_CHANNEL_MASK, drvdata->channel_mask);
+
+	ret = regmap_update_bits(drvdata->regmap,
+				 AW99703_REG_LEDCUR,
+				 AW99703_LEDCUR_CHANNEL_MASK,
+				 val);
+
+	return ret;
+}
+
+static int aw99703_i2c_mode_enable(struct aw99703_data *drvdata)
+{
+	unsigned int v = FIELD_PREP(AW99703_MODE_PDIS_MASK, 1);
+
+	return regmap_update_bits(drvdata->regmap, AW99703_REG_MODE,
+				  AW99703_MODE_PDIS_MASK,
+				  v);
+}
+
+static int aw99703_set_ovp_level(struct aw99703_data *drvdata)
+{
+	unsigned int v;
+
+	v = FIELD_PREP(AW99703_BSTCTR1_OVPSEL_MASK, drvdata->ovp_level);
+
+	return regmap_update_bits(drvdata->regmap,
+				  AW99703_REG_BSTCTR1,
+				  AW99703_BSTCTR1_OVPSEL_MASK, v);
+}
+
+static int aw99703_set_ocp_level(struct aw99703_data *drvdata)
+{
+	unsigned int v = FIELD_PREP(AW99703_BSTCTR1_OCPSEL_MASK,
+				    drvdata->ocp_level);
+
+	return regmap_update_bits(drvdata->regmap,
+				  AW99703_REG_BSTCTR1,
+				  AW99703_BSTCTR1_OCPSEL_MASK,
+				  v);
+}
+
+static int aw99703_set_full_scale_cur(struct aw99703_data *drvdata)
+{
+	unsigned int v = FIELD_PREP(AW99703_LEDCUR_BLFS_MASK,
+				    drvdata->full_scale_current);
+
+	return regmap_update_bits(drvdata->regmap,
+				  AW99703_REG_LEDCUR,
+				  AW99703_LEDCUR_BLFS_MASK,
+				  v);
+}
+
+static int aw99703_set_work_mode(struct aw99703_data *drvdata, int work_mode)
+{
+	int v = FIELD_PREP(AW99703_MODE_WORKMODE_MASK,
+			   work_mode);
+
+	return regmap_update_bits(drvdata->regmap,
+				  AW99703_REG_MODE,
+				  AW99703_MODE_WORKMODE_MASK,
+				  v);
+}
+
+static int aw99703_set_inductor(struct aw99703_data *drvdata)
+{
+	int v = FIELD_PREP(AW99703_BSTCTR2_IDCTSEL_MASK, drvdata->inductor);
+
+	return regmap_update_bits(drvdata->regmap,
+				  AW99703_REG_BSTCTR2,
+				  AW99703_BSTCTR2_IDCTSEL_MASK,
+				  v);
+}
+
+static int aw99703_set_map_type(struct aw99703_data *drvdata)
+{
+	unsigned int v = FIELD_PREP(AW99703_MODE_MAP_MASK, drvdata->map_type);
+
+	return regmap_update_bits(drvdata->regmap,
+				  AW99703_REG_MODE,
+				  AW99703_MODE_MAP_MASK,
+				  v);
+}
+
+static int aw99703_backlight_init(struct aw99703_data *drvdata)
+{
+	int r;
+
+	r = aw99703_set_ovp_level(drvdata);
+	if (r)
+		return r;
+
+	r = aw99703_set_ocp_level(drvdata);
+	if (r)
+		return r;
+
+	r = aw99703_set_full_scale_cur(drvdata);
+	if (r)
+		return r;
+
+	r = aw99703_set_channel_mask(drvdata);
+	if (r)
+		return r;
+
+	r = aw99703_set_inductor(drvdata);
+	if (r)
+		return r;
+
+	r = aw99703_i2c_mode_enable(drvdata);
+	if (r)
+		return r;
+
+	return aw99703_set_map_type(drvdata);
+
+}
+
+static int aw99703_powerup(struct aw99703_data *drvdata)
+{
+	int ret;
+
+	ret = regulator_enable(drvdata->vin);
+	if (ret < 0)
+		return ret;
+
+	ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
+	if (ret < 0) {
+		regulator_disable(drvdata->vin);
+		return ret;
+	}
+
+	usleep_range(250, 1000);
+	return 0;
+}
+
+static int aw99703_powerdown(struct aw99703_data *drvdata)
+{
+	int ret;
+
+	ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 0);
+	if (ret < 0)
+		return ret;
+
+	ret = regulator_disable(drvdata->vin);
+	if (ret < 0) {
+		gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
+		return ret;
+	}
+
+	return 0;
+}
+
+
+static int aw99703_set_brightness(struct aw99703_data *drvdata, int brt_val)
+{
+	int ret;
+
+	if (!drvdata->enable && brt_val > 0) {
+		ret = aw99703_powerup(drvdata);
+		if (ret < 0)
+			return ret;
+
+		ret = aw99703_backlight_init(drvdata);
+		if (ret < 0) {
+			aw99703_powerdown(drvdata);
+			return ret;
+		}
+
+		drvdata->enable = true;
+	}
+
+	if (brt_val > 0) {
+		ret = regmap_write(drvdata->regmap,
+				   AW99703_REG_LEDLSB,
+				   brt_val & 0x07);
+		if (ret < 0)
+			return ret;
+
+		ret = regmap_write(drvdata->regmap,
+				   AW99703_REG_LEDMSB,
+				   (brt_val >> 3) & 0xff);
+		if (ret < 0)
+			return ret;
+
+		ret = aw99703_set_work_mode(drvdata, AW99703_MODE_WORKMODE_BACKLIGHT);
+		if (ret < 0)
+			return ret;
+	} else if (drvdata->enable) {
+		ret = aw99703_set_work_mode(drvdata, AW99703_MODE_WORKMODE_STANDBY);
+		if (ret < 0)
+			return ret;
+	}
+
+	drvdata->brightness = brt_val;
+
+	if (drvdata->brightness == 0) {
+		if (drvdata->enable) {
+			/*
+			 * do not report error, the backlight is off with a bit
+			 * more power consumption, turning it back on together
+			 * with an error is probably even worse.
+			 */
+			ret = aw99703_powerdown(drvdata);
+			if (ret < 0)
+				return 0;
+		}
+		drvdata->enable = false;
+	}
+
+	return 0;
+}
+
+static int aw99703_bl_update_status(struct backlight_device *bl_dev)
+{
+	struct aw99703_data *drvdata = bl_get_data(bl_dev);
+	int brt;
+
+	brt = backlight_get_brightness(bl_dev);
+
+	return aw99703_set_brightness(drvdata, brt);
+}
+
+static const struct backlight_ops aw99703_bl_ops = {
+	.update_status = aw99703_bl_update_status,
+	.options = BL_CORE_SUSPENDRESUME,
+};
+
+static const struct regmap_config aw99703_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.max_register = AW99703_REG_MAX,
+};
+
+static void parse_dt_prop_list(struct device *dev, const char *name, u32 def,
+			       const u32 *values, u8 num_values,
+			       u8 *dest, int *err)
+{
+	int ret;
+	u32 dt_val;
+	u8 i;
+
+	if (*err)
+		return;
+
+	ret = device_property_read_u32(dev, name, &dt_val);
+	if (ret < 0)
+		dt_val = def;
+
+	for (i = 0; i < num_values; i++)
+		if (values[i] == dt_val) {
+			*dest = i;
+			return;
+		}
+
+	*err = -EINVAL;
+	dev_err_probe(dev, *err, "invalid value for prop %s\n", name);
+}
+
+#define PARSE_DT_LIST(name, def, values, dest, err) \
+	parse_dt_prop_list(dev, name, def, values, ARRAY_SIZE(values), dest, err)
+
+static const u32 ovp_level_vals[] = {17500000, 24000000, 31000000, 38000000, 41500000};
+static const u32 ocp_level_vals[] = {900000, 1800000, 2700000, 3400000};
+/* auto freq high/low */
+static const u32 channel_mask_vals[] = {0, 1, 2, 3, 4, 5, 6, 7};
+static const u32 map_type_vals[] = {0, 1};
+static const u32 henry_vals[] = {4700, 10000};
+
+static int aw99703_get_dt_data(struct aw99703_data *drvdata)
+{
+	int rc = 0;
+	u32 dtval;
+	struct device *dev = drvdata->dev;
+
+	PARSE_DT_LIST("awinic,ovp-microvolt", 38000000, ovp_level_vals, &drvdata->ovp_level, &rc);
+	PARSE_DT_LIST("awinic,ocp-microamp", 2700000, ocp_level_vals, &drvdata->ocp_level, &rc);
+	PARSE_DT_LIST("awinic,inductor-nanohenry", 4700, henry_vals, &drvdata->inductor, &rc);
+
+	if (rc < 0)
+		return rc;
+
+	if (device_property_read_u32(dev, "awinic,iled-max-microamp", &dtval) < 0)
+		dtval = 20000;
+
+	if ((dtval % 800) || dtval < 4800 || dtval > 29600)
+		return dev_err_probe(dev, -EINVAL, "invalid value for max current\n");
+
+	drvdata->full_scale_current = dtval / 800 - 6;
+
+	PARSE_DT_LIST("awinic,channel-mask", 7, channel_mask_vals, &drvdata->channel_mask, &rc);
+	PARSE_DT_LIST("awinic,map-type", 0, map_type_vals, &drvdata->map_type, &rc);
+	if (device_property_read_string(dev, "label", &drvdata->label) < 0)
+		drvdata->label = dev_name(dev);
+
+	return rc;
+}
+
+static void aw99703_disable(void *d)
+{
+	struct aw99703_data *drvdata = d;
+
+	aw99703_set_brightness(drvdata, 0);
+}
+
+static int aw99703_probe(struct i2c_client *client)
+{
+	struct aw99703_data *drvdata;
+	struct backlight_device *bl_dev;
+	struct backlight_properties props = {};
+	int ret = 0;
+
+	drvdata = devm_kzalloc(&client->dev, sizeof(struct aw99703_data),
+			       GFP_KERNEL);
+	if (!drvdata)
+		return -ENOMEM;
+
+	drvdata->dev = &client->dev;
+	drvdata->brightness = 0;
+	drvdata->enable = false;
+	ret = aw99703_get_dt_data(drvdata);
+	if (ret < 0)
+		return ret;
+
+	i2c_set_clientdata(client, drvdata);
+
+	drvdata->regmap = devm_regmap_init_i2c(client, &aw99703_regmap_config);
+	if (IS_ERR(drvdata->regmap))
+		return dev_err_probe(&client->dev, PTR_ERR(drvdata->regmap),
+				    "Failed to init regmap\n");
+
+	drvdata->hwen_gpio = devm_gpiod_get_optional(&client->dev, "enable",
+						     GPIOD_OUT_LOW);
+	if (IS_ERR(drvdata->hwen_gpio))
+		return dev_err_probe(&client->dev,
+				     PTR_ERR(drvdata->hwen_gpio),
+				     "Failed to get gpio\n");
+
+	drvdata->vin = devm_regulator_get(&client->dev, "vin");
+	if (IS_ERR(drvdata->vin))
+		return dev_err_probe(&client->dev,
+				     PTR_ERR(drvdata->vin),
+				     "Failed to get regulator\n");
+
+	props.type = BACKLIGHT_RAW;
+	props.scale = drvdata->map_type ? BACKLIGHT_SCALE_LINEAR :
+					  BACKLIGHT_SCALE_NON_LINEAR;
+	props.max_brightness = MAX_BRIGHTNESS;
+
+	ret = devm_add_action_or_reset(&client->dev, aw99703_disable, drvdata);
+	if (ret)
+		return ret;
+
+	bl_dev = devm_backlight_device_register(&client->dev,
+						drvdata->label,
+						&client->dev, drvdata,
+						&aw99703_bl_ops, &props);
+	if (IS_ERR(bl_dev))
+		return dev_err_probe(&client->dev, PTR_ERR(bl_dev),
+				     "Failed to register backlight!\n");
+
+	return 0;
+}
+
+static const struct i2c_device_id aw99703_id[] = {
+	{ .name = "aw99703" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, aw99703_id);
+
+static const struct of_device_id match_table[] = {
+	{.compatible = "awinic,aw99703"},
+	{ }
+};
+MODULE_DEVICE_TABLE(of, match_table);
+
+static struct i2c_driver aw99703_i2c_driver = {
+	.probe = aw99703_probe,
+	.id_table = aw99703_id,
+	.driver = {
+		.name = "aw99703",
+		.of_match_table = match_table,
+	},
+};
+
+module_i2c_driver(aw99703_i2c_driver);
+MODULE_DESCRIPTION("Backlight driver for aw99703");
+MODULE_LICENSE("GPL");
+

-- 
2.47.3

