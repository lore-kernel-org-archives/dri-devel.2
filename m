Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C29A606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=P6iFKgVq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE00710FD39;
	Wed, 23 Dec 2026 16:45:08 +0000 (UTC)
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8B0410E757
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:44:50 +0000 (UTC)
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net
 [178.82.167.143])
 by mail11.truemail.it (Postfix) with ESMTPA id 9429220629;
 Wed, 23 Dec 2026 17:44:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1798044289;
 bh=LguW8XdTBDVZTG0LGseVyXC2uoed8ZPQEBOuqEgu+bo=; h=From:To:Subject;
 b=P6iFKgVqFasF/fBkUpTTMljTSc4mE4E6/03e7RXSKjxN2DkeD7dzms8r337LFalug
 hQEanVK8g04IhCPrbNnVXuJ31Ec8NvL12kG4nU6gN9dxSIiBEy6J/oP8rIVhPP08Fl
 On4igVsNGGI7bnjacTMGZJxPxCl+V1kdEJcnZ/VwahHhBqgn47yQ6KJ46ASSJ1SxzJ
 xsKjXa/dmDOqclG2ttewjYMrLDbVBsdUU+ifX/X7eZzFFMOYTnzwgzl1aqJHe/uXVy
 qg30cR1azLOEfkVAJ8dzX6TIGtaPcnKoI66KVXWXjZTQuhnCNEsev9Jc5nRpKIKVA3
 hZkMu4TI1nfyQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco@dolcini.it>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-bsp@toradex.com
Subject: [PATCH v3 3/4] ARM: dts: imx7d-colibri-emmc: Add Toradex Capacitive
 Touch Display 10" LVDS
Date: Wed, 23 Dec 2026 17:44:34 +0100
Message-ID: <20261223164437.382072-4-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223164437.382072-1-francesco@dolcini.it>
References: <20261223164437.382072-1-francesco@dolcini.it>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
the touch input is provided by an Atmel MaxTouch capacitive touch
controller.

The LVDS transmitter, panel, backlight and LCDIF description is kept in
a separate dtsi shared between the Colibri iMX6ULL and Colibri iMX7
modules, so that it can be reused by the Colibri iMX6ULL overlay. Only
the LVDS transmitter control GPIOs and the Atmel MaxTouch controller
wiring are SoC specific and are described in the overlay itself.

The overlay is also combined with the Iris v2 carrier board device tree
to provide a ready-to-use DTB.

Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
v3:
 - add the tdx vendor prefix and the -v1 display version to the file
   names, as for the other Toradex display overlays
 - place pinctrl-0 before pinctrl-names
 - add the display datasheet link
 - update the GPIO comments to match the Iris datasheet
 - add Acked-by from Luca
v2:
 - move the LVDS transmitter, panel, backlight and LCDIF description to
   a dtsi shared with the Colibri iMX6ULL overlay
 - override the lcdif_out endpoint by label instead of redefining it
 - rename the panel node to panel-lvds, add SODIMM comments to the
   LVDS transmitter control GPIOs
 - keep the Makefile dtbs rule separate from the 7" overlays group
---
 arch/arm/boot/dts/nxp/imx/Makefile            |  6 ++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtsi | 71 +++++++++++++++++++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtso | 48 +++++++++++++
 3 files changed, 125 insertions(+)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 8bbc326c6be0..4f2a1e061f4a 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -638,6 +638,10 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ulz-bsh-smm-m2.dtb \
 	imx6ulz-bsh-smm-m2b.dtb
 
+imx7d-colibri-emmc-iris-v2-tdx-panel-cap-touch-10inch-lvds-v1-dtbs := \
+	imx7d-colibri-emmc-iris-v2.dtb \
+	imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
+
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
 	imx7d-colibri-emmc-tdx-panel-cap-touch-7inch-parallel.dtbo
@@ -677,8 +681,10 @@ dtb-$(CONFIG_SOC_IMX7D) += \
 	imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel.dtb \
 	imx7d-colibri-emmc-aster-vga.dtb \
 	imx7d-colibri-emmc-iris.dtb \
+	imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtbo \
 	imx7d-colibri-emmc-iris-vga.dtb \
 	imx7d-colibri-emmc-iris-v2.dtb \
+	imx7d-colibri-emmc-iris-v2-tdx-panel-cap-touch-10inch-lvds-v1.dtb \
 	imx7d-colibri-emmc-iris-v2-tdx-panel-cap-touch-7inch-parallel.dtb \
 	imx7d-colibri-emmc-iris-v2-vga.dtb \
 	imx7d-colibri-emmc-eval-v3.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
new file mode 100644
index 000000000000..8afa3f742ef4
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * LVDS transmitter, panel, backlight and LCDIF part of the Toradex Capacitive
+ * Touch Display 10.1" LVDS overlays, connected through the Iris v2 carrier
+ * board X7 / X5 connectors and the on-carrier LVDS transmitter, shared by the
+ * Colibri iMX6ULL eMMC and Colibri iMX7 eMMC overlays.
+ *
+ * The LVDS transmitter control GPIOs and the Atmel MaxTouch controller wiring
+ * are SoC specific and are described by the overlay including this file.
+ *
+ * https://docs.toradex.com/105952-10-1-inch-lvds-capacitive-touch-display-1280x800-datasheet.pdf
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
+ * https://www.toradex.com/accessories/capacitive-touch-display-10.1-inch-lvds
+ * https://developer.toradex.com/hardware/colibri-som-family/carrier-boards/iris-carrier-board/
+ * https://www.toradex.com/products/carrier-board/iris-carrier-board
+ * https://docs.toradex.com/108421-colibri_arm_iris_carrier_board_datasheet.pdf
+ */
+
+&{/} {
+	lvds_encoder: lvds-encoder {
+		compatible = "thine,thc63lvd827";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				lvds_bridge_in: endpoint {
+					pclk-sample = <1>;
+					remote-endpoint = <&lcdif_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				lvds_bridge_out: endpoint {
+					remote-endpoint = <&lvds_panel_in>;
+				};
+			};
+		};
+	};
+
+	panel-lvds {
+		compatible = "logictechno,lt170410-2whc";
+		backlight = <&backlight>;
+		power-supply = <&reg_3v3>;
+
+		port {
+			lvds_panel_in: endpoint {
+				remote-endpoint = <&lvds_bridge_out>;
+			};
+		};
+	};
+};
+
+&backlight {
+	status = "okay";
+};
+
+&lcdif {
+	status = "okay";
+};
+
+&lcdif_out {
+	remote-endpoint = <&lvds_bridge_in>;
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso b/arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
new file mode 100644
index 000000000000..2399b70c1255
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
@@ -0,0 +1,48 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex Capacitive Touch Display 10.1" LVDS
+ *
+ * Toradex Capacitive Touch Display 10.1" on Iris v2 carrier board X7 / X5
+ * connectors through on-carrier LVDS transmitter
+ *
+ * https://docs.toradex.com/105952-10-1-inch-lvds-capacitive-touch-display-1280x800-datasheet.pdf
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
+ * https://www.toradex.com/accessories/capacitive-touch-display-10.1-inch-lvds
+ * https://developer.toradex.com/hardware/colibri-som-family/carrier-boards/iris-carrier-board/
+ * https://www.toradex.com/products/carrier-board/iris-carrier-board
+ * https://docs.toradex.com/108421-colibri_arm_iris_carrier_board_datasheet.pdf
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+#include "imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi"
+
+&atmel_mxt_ts {
+	pinctrl-0 = <&pinctrl_atmel_connector>;
+	/* SODIMM 107 / TOUCH_INT# */
+	interrupt-parent = <&gpio2>;
+	interrupts = <15 IRQ_TYPE_EDGE_FALLING>;
+	/* SODIMM 106 / TOUCH_RST# */
+	reset-gpios = <&gpio2 28 GPIO_ACTIVE_LOW>;
+
+	status = "okay";
+};
+
+&lvds_encoder {
+	pinctrl-0 = <&pinctrl_lvds_transceiver>;
+	pinctrl-names = "default";
+	/* SODIMM 63 / 6B/8B */
+	b6b8-gpios = <&gpio7 2 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 95 / MAP */
+	map-gpios = <&gpio2 13 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 55 / MODE */
+	mode-gpios = <&gpio7 3 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 99 / /PWRDN */
+	powerdown-gpios = <&gpio7 11 GPIO_ACTIVE_LOW>;
+};
-- 
2.47.3

