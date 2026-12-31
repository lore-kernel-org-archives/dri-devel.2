Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8872606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=SHi2cdEu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DD9F10E146;
	Thu, 31 Dec 2026 08:14:23 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FFC810E069
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:15 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so11082443a12.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704853; x=1799309653; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r1sMaQI0158XPBBbUWaFljoujlqdDRi9CnStDPk5QRc=;
 b=SHi2cdEuuSz4kNpFMMTxWtEkxj2POI3OvWkOsr84S/WyPOJP/9DPM1B101d+uTyFYk
 Z1ciFD62khzBZuWlQD4LaGIgcVCF+X9ekjVKTvXSzHvqNJfAof3MCWyxIgfTyD9cNnRK
 A7VQXzYAdvYkVNkxX5iUpnAQa1kzHrXVVLyqOFk+CD2qYMhHjGMRS1AafvZhd4epWj30
 ITo3BcC7rczDevwXDQonU+Z0WUdO2m53LOag5fmjJ90phDwJF3vEfTLg5KMgBxxYkRq4
 e+J25CyuLMla7gDlfkF+yEhqn4bR1UeQ2VwbcwY9F90iad2Ev8W5vJKvLjqNs7CUB/WQ
 7H8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704853; x=1799309653;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r1sMaQI0158XPBBbUWaFljoujlqdDRi9CnStDPk5QRc=;
 b=SILcBWcSIW9x0x/05x08ta5R3Hj1cMl0pZBAsIQB3gy22WK/6opVV7C/7ZuDlcalje
 aU7XrwlZTuMCS3G4jBnH+qW4gNBRz8bjsMZxKPKTnk5d+H7gEPo2yOEga4hj8/0bW+WG
 tMkyQhl/EFSd8phUgoYMjkJd6WcJEam6OrMqk7bVa4ucZoBevzcWJqh0roTgx/cOGkQE
 Z82Svei41of+9CfII6m/hNx5cF3OY+ayGTI9jx5F2fXHPjAR9Dd/GrGXOY9HvX3P5XC9
 NZLMv87+YjA98ryTo43Znx3ezpPtIfpfZD6aFoL4bBHip2TZAgxpXUxlablMk1UbqhHR
 ox1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH8sDjDzmEPqYKcg6skQDx4avF36KtVlBixJwk3kARhLklcxlKD2rAZaW8biYWlpd85usCcba0gAIA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTqQLGPKcC/H7sAuKN3xU49L6bksby3a308jyYvlBVCxKE2tKn
 p8HfE2obwVzbgCR0L1d+npDLvSYfqLfC28INWohrh6BOCKTOyJtKigMzeYuQcHo9u/E=
X-Gm-Gg: AZFdTZekP4acSgs5tV3HtGKT4KGwzmkDfOmanxZyfTvwt4XenlDfNF0GAK1R210HmK1
 MBIa+rd0x/VrycJxeWBYm7FDXM3Mp2bpOIwF13325e8uifknT87cgkijZBo62FK3PnCXAvajUB+
 KI+3a33uZMVrsPqGPzCrstcnb/zsYeJErylWDZGor+O/T8T6XvZcUYQ2V8rP2wDO+aWm08CfNtL
 vBk3ulY8G+J2GbM4gPXvZdC2psMaR+vQC66wXrt4GxvRVrVskTcJ2sf3pjQTGPeE7niTDfIKpvs
 vV/EyavxdH4yogzVEJkpBQ52b3PglF07U9JVFLW95B37Ge++EFvWaYuSC5U/Iv7/tOgIROXS6E5
 t9EO+CzNu0wwYafOir0MW0yggKb66HfhfyG7+o9SYCTCEVbEYGOFzsJTUlQDaDA0QkKfRQMuM05
 6PxxV2cMoIZ88QQ1qoZTP8HmMqLHVOHdkia1Df4MljNZU9VxONVlPwrm1BxTZZ8a3iDXNDNqNA5
 zkubXzxiZPgpjhxJ8S5Ez70bGGOYftbnERX7Ba7NfAdOy8cImQYggc82w0YVOViiBhWEecmYmvN
 hU3oZP9fhjU8iFlsSvbyNccSi0mv58QD8fPD5Cxy4kOgDF+aBAp8UThab9rxgnWwcYEYKLHRfGE
 IKEuX3V4elbNNIJ746OspV7gr3cMBat80WnjxT3SuGXQ8h//rd8eXHlH7ly3feKjybk8XVvO6k1
 7soES9VYrtvOJgTtgY
X-Received: by 2002:a05:6402:4598:b0:6d4:c1fc:201c with SMTP id
 4fb4d7f45d1cf-6d4c1fc2387mr12148311a12.2.1798704853558; 
 Thu, 31 Dec 2026 00:14:13 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:13 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:03 +0100
Subject: [PATCH v3 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-5-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=9128;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=miWAs1e3m3hDCltuYr/mrnwZmUwCJfXwKULiBQLRX4A=;
 b=c4cV65gSzl/yqsZOm3He3u8zWYmmSkDC59teLbZeYtpro4nGdwSSf1D4RKt+nIY2HJpZeNoIQ
 +AnHdt/sLaQC37tv9qr8H4+Ko1OmWAQFNkwEaY/X6HKSaNWpb2WXjs/
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
and the display panel. It can support lots of functionality for various
kinds of 'display enhancements' and can be controlled via a one-wire
protocol (via the 'wakeup' GPIO) and via I2C for different
functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/bridge/Kconfig             |   8 +
 drivers/gpu/drm/bridge/Makefile            |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c | 229 +++++++++++++++++++++++++++++
 3 files changed, 238 insertions(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..e970614e523f 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
 	  The PS8640 is a high-performance and low-power
 	  MIPI DSI to eDP converter
 
+config DRM_PIXELWORKS_PX8618
+	tristate "Pixelworks PX8618 DSI bridge"
+	depends on I2C
+	depends on OF
+	select DRM_KMS_HELPER
+	help
+	  Pixelworks PX8618 DSI bridge chip driver.
+
 config DRM_SAMSUNG_DSIM
 	tristate "Samsung MIPI DSIM bridge driver"
 	depends on COMMON_CLK
diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
index 15cc821d85b7..597c443da235 100644
--- a/drivers/gpu/drm/bridge/Makefile
+++ b/drivers/gpu/drm/bridge/Makefile
@@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
 obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
 obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
 obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
+obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
 obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
 obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
 obj-$(CONFIG_DRM_SII902X) += sii902x.o
diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
new file mode 100644
index 000000000000..4c750e4ebfb0
--- /dev/null
+++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
@@ -0,0 +1,229 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
+ */
+
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_atomic_state_helper.h>
+#include <drm/drm_bridge.h>
+
+struct px8618_bridge {
+	struct drm_bridge bridge;
+	struct device *dev;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
+	struct gpio_desc *ready_gpio;
+	struct regulator *vdd;
+	struct clk *xin_clk;
+	bool enabled;
+};
+
+static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
+{
+	return container_of(bridge, struct px8618_bridge, bridge);
+}
+
+static int px8618_bridge_attach(struct drm_bridge *bridge,
+				struct drm_encoder *encoder,
+				enum drm_bridge_attach_flags flags)
+{
+	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
+		return -EINVAL;
+
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	return drm_bridge_attach(encoder, next_bridge, bridge,
+				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+}
+
+/*
+ * Release resources taken by px8618_bridge_atomic_pre_enable().
+ *
+ * Invoked by px8618_bridge_atomic_post_disable() normally, or by devres after
+ * px8618_bridge_remove() in case this happens before atomic_post_disable.
+ */
+static void px8618_bridge_release_resources(void *data)
+{
+	struct px8618_bridge *px = data;
+	int ret;
+
+	px->enabled = false;
+
+	ret = gpiod_set_value_cansleep(px->reset_gpio, 1);
+	if (ret)
+		dev_err(px->dev, "Failed to assert reset GPIO: %d\n", ret);
+
+	clk_disable_unprepare(px->xin_clk);
+
+	ret = regulator_disable(px->vdd);
+	if (ret)
+		dev_err(px->dev, "Failed to disable regulator: %d\n", ret);
+}
+
+static void px8618_bridge_atomic_pre_enable(struct drm_bridge *bridge,
+					    struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int ready_asserted;
+	int ret;
+	int idx;
+
+	if (!drm_bridge_enter(bridge, &idx))
+		return;
+
+	ret = regulator_enable(px->vdd);
+	if (ret) {
+		dev_err(px->dev, "Failed to enable regulator: %d\n", ret);
+		goto err_exit;
+	}
+
+	ret = clk_prepare_enable(px->xin_clk);
+	if (ret) {
+		dev_err(px->dev, "Failed to enable xin clk: %d\n", ret);
+		goto err_disable_reg;
+	}
+
+	fsleep(3000);
+
+	ret = gpiod_direction_output(px->reset_gpio, 0);
+	if (ret) {
+		dev_err(px->dev, "Failed to de-assert reset GPIO: %d\n", ret);
+		goto err_disable_clk;
+	}
+
+	ret = readx_poll_timeout(gpiod_get_value_cansleep,
+				 px->ready_gpio, ready_asserted,
+				 ready_asserted != 0, 500, 20000);
+	if (ready_asserted < 0) {
+		dev_err(px->dev, "Failed to check for ready_gpio assertion: %d\n", ready_asserted);
+		goto err_assert_reset;
+	}
+	if (ret) {
+		dev_err(px->dev, "Waiting for ready_gpio assertion failed: %d\n", ret);
+		goto err_assert_reset;
+	}
+
+	px->enabled = true;
+
+	ret = devm_add_action_or_reset(px->dev, px8618_bridge_release_resources, px);
+	if (ret)
+		dev_err(px->dev, "Failed to register release action: %d\n", ret);
+
+	drm_bridge_exit(idx);
+	return;
+
+err_assert_reset:
+	gpiod_set_value_cansleep(px->reset_gpio, 1);
+err_disable_clk:
+	clk_disable_unprepare(px->xin_clk);
+err_disable_reg:
+	regulator_disable(px->vdd);
+err_exit:
+	drm_bridge_exit(idx);
+}
+
+static void px8618_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					      struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int idx;
+
+	if (!drm_bridge_enter(bridge, &idx))
+		return;
+
+	if (px->enabled)
+		devm_release_action(px->dev, px8618_bridge_release_resources, px);
+
+	drm_bridge_exit(idx);
+}
+
+static const struct drm_bridge_funcs px8618_bridge_funcs = {
+	.attach = px8618_bridge_attach,
+	.atomic_pre_enable = px8618_bridge_atomic_pre_enable,
+	.atomic_post_disable = px8618_bridge_atomic_post_disable,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+};
+
+static int px8618_bridge_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct px8618_bridge *px;
+
+	px = devm_drm_bridge_alloc(dev, struct px8618_bridge, bridge, &px8618_bridge_funcs);
+	if (IS_ERR(px))
+		return PTR_ERR(px);
+
+	px->dev = dev;
+	i2c_set_clientdata(client, px);
+
+	px->xin_clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(px->xin_clk))
+		return dev_err_probe(dev, PTR_ERR(px->xin_clk), "Failed to get xin clock\n");
+
+	/* Don't disturb the reset, keep the continuous splash from the bootloader intact. */
+	px->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
+	if (IS_ERR(px->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->reset_gpio), "Failed to get reset GPIO\n");
+
+	px->wakeup_gpio = devm_gpiod_get(dev, "wakeup", GPIOD_OUT_LOW);
+	if (IS_ERR(px->wakeup_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->wakeup_gpio), "Failed to get wakeup GPIO\n");
+
+	px->ready_gpio = devm_gpiod_get(dev, "ready", GPIOD_IN);
+	if (IS_ERR(px->ready_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->ready_gpio), "Failed to get ready GPIO\n");
+
+	px->vdd = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(px->vdd))
+		return dev_err_probe(dev, PTR_ERR(px->vdd), "Failed to get vdd regulator\n");
+
+	px->bridge.of_node = dev->of_node;
+	px->bridge.pre_enable_prev_first = true;
+
+	drm_bridge_add(&px->bridge);
+
+	return 0;
+}
+
+static void px8618_bridge_remove(struct i2c_client *client)
+{
+	struct px8618_bridge *px = i2c_get_clientdata(client);
+
+	drm_bridge_unplug(&px->bridge);
+}
+
+static const struct of_device_id px8618_bridge_of_ids[] = {
+	{ .compatible = "pixelworks,px8618" },
+	{ /* sentinel */ }
+};
+
+MODULE_DEVICE_TABLE(of, px8618_bridge_of_ids);
+
+static struct i2c_driver px8618_bridge_driver = {
+	.driver = {
+		.name = "pixelworks-px8618",
+		.of_match_table = px8618_bridge_of_ids,
+	},
+	.probe = px8618_bridge_probe,
+	.remove = px8618_bridge_remove,
+};
+module_i2c_driver(px8618_bridge_driver);
+
+MODULE_AUTHOR("Luca Weiss <luca.weiss@fairphone.com>");
+MODULE_DESCRIPTION("Pixelworks PX8618 bridge driver");
+MODULE_LICENSE("GPL");

-- 
2.98.0

