Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485DA60A2614
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Vd1JylUI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E78811214B;
	Tue, 15 Dec 2026 17:38:45 +0000 (UTC)
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazon11013022.outbound.protection.outlook.com
 [52.101.83.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CCFE112138
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B35dM6l1XShnXvaMkAq5KXyYklXuAyXKhItA3OyFhJaJb7auHDs/md0/0DLwtfb6V75jOngddT8l5/1HjReiXxtMpUyiuu6glyVDH+xC3YK19aK3ojOvdV7vbwpV0JyThwKVBpRDgr0WDaZehHq+OyvNqegghqa750iBsXljr0kjXJUdnovWmrHpAUpwBObrbVCGeeJy8kwKAC7lYP0f3p/L+I4WXKoVelo+NgGV6dMQkaP3bCg7xZVUPEzGExTQi9AGTI59kTTizwb1733dg2hPNYfdPKsEbgWGOvT01bHfuvb0MYHDPm8QiXqwudfZjxR0r3LSbfnn+lUf2TquGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5yKZYvzhCSHriXQA8glmkmcrXUtuj21O5X34xR1b4Io=;
 b=URIBnpB792lwxrsp2psrCZ2Br8dvy6V4uW3QCXwN7sMnDmcRE1Q5kxhomrBFfrHSj0fGJRDqO1JP34puBTUyJq5xQxWfMGBgcUnfDA7OdzVBvNFdjE3EJK0ixbXKaPXKsSdOYm9LbPRJvmGAKskayjfaL+iPaEjf8qfwGKXIbUy7BCOTtIR1oO11kRLuuBrWQznXvqgqHrNFd3hLZwb+bWNQUVcDXOyiMvG71+6BLExV+SMDUq43xiBZhMiSFkJW9mruPx2BLqpJ/PkwnMvDKLkHOAwbzb5wvBoYhgLs6hQHRnRB0TgB008Jjd6RX8UecQVjHDzrd5NO+FZuvETPiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5yKZYvzhCSHriXQA8glmkmcrXUtuj21O5X34xR1b4Io=;
 b=Vd1JylUIRxOMWxO1+9y3SXUYUVQFN8gP0aL/lm3VvPW5HHGxinYPLpV3FlcETCqU1kH+D2eamhv3tuy3fZVIxlsfrNuyxEczOmPsbylBHUkwyQLvA+2eJxqWjGAfIp/uj1wvu9h9fiMbivQN8aDtBYOVCz6fiwGkQxqMTGx/ogf4sV46GHAsoyX7hkBs+7h6PvUGrWaHTT9Yvs7YDMQ4g1L6hgY/W/KuZnkVXULkHHOJR9enpmrPJaJAVYFeGPSGxitA2hQV/d6pe33bdZy2bL3aAzmtuth7TPqo7DM4cnMMsHWrGHkF8K7nVxPPYB12pLpOWAWPnDC3z1z2VCvntA==
Received: from AS9PR06CA0370.eurprd06.prod.outlook.com (2603:10a6:20b:460::15)
 by AM8PR10MB4084.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1e3::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 17:38:29 +0000
Received: from AMS0EPF00000567.eurprd02.prod.outlook.com
 (2603:10a6:20b:460:cafe::5) by AS9PR06CA0370.outlook.office365.com
 (2603:10a6:20b:460::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF00000567.mail.protection.outlook.com (10.167.242.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:29 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:39:51 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:28 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:07 +0100
Subject: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
In-Reply-To: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>, Jonathan Cameron
 <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel
 <p.zabel@pengutronix.de>, Sumit Semwal <sumit.semwal@linaro.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, Philipp Stanner
 <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, "Liam
 Girdwood" <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
CC: <linux-iio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000567:EE_|AM8PR10MB4084:EE_
X-MS-Office365-Filtering-Correlation-Id: ac34835a-d447-443f-805d-08df5ad23b4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|921020|261021123027099003|10067099003|261026121527099003|261102130727099003|261028144727099003|261102123227099003|261022115727099003|261022075727099003|261022105027099003|261021135927099003|261021121427099003|261026140227099003|261009221727099003|261009223327099003|261009220027099003|261009223027099003|261009221227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Et8fqgxuJeQKuwhLUpyPYsuAPhcubBwSQVw1eRcac4u9AowPjrNPHFWiYEulRXECLN0QKLgUm0zpIH7QcWrZCCj3mnSRqWRF/x4NK5Yd25+XNS7INP58B3AKnienLGkSTm6bXeJO0vLfc6XZg803KdUFGMf7fAPPZ+0w6WGWBxLhL5mNCq4fCtzwCVYhAS0KzprRWQdpWoweePLxgZ5KkdzQb5b4WgXHHTFIfdvQoVXy/CWPIRqo0AmMliUG0F3TFtyGgy8NY6HMUrqMZnufBU9kjEoIytFt8e8bIS6TBakOZLAWaZzpy/N7pquPhfxYlb2tcNYXwidjHvRAV+79KT65Zl3PXEooTLubm7Dmz5wA2Za0Vq/u39/FPz7Wugc/go3pwhrvBxsMT8E1fSm5+Hfx9/l7lMLT3YVlfO8abUTqKrE6tiHjfOQqLsP7YcWUL30jcJsiUz743qhGBrgViAGaVMsODiGx3RogfBAjSmDj57+Gf9S5dld2LDudBPD2AKgdvdjkVXE/kwjl98rJc1t1bqMCKwtkxod5A9DBa1WLFAdhH1yhl6rhNxRYiWkUVU08mESRBsQNKzcj1lWBKQ7+a+AGZAaUk1eZWaV6HQdzJr2mbrg49yrdfbQIQOVpre4I3+C69HEfvPxQlkOPRc1AZS2C4lhQshP/Fd9eI9dhG4vvD5yBNDnF2kQt5BjEHu7y8Imm2IBMIeYYfuqxWt/J7MKQE0Wq0IwPDh2egCDJnZFTgppXj70xvPq4qCJw
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(921020)(261021123027099003)(10067099003)(261026121527099003)(261102130727099003)(261028144727099003)(261102123227099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261009221727099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aA6fwxHsOjVn1UpSKfQgAa356QXqwkH81MfQugUjoi3YN6Z1WP7JHVl1D3aVuCmyVC836ao8zPruluxbuORNmuplpvoskVeKUWSRc1B0oTn3FBiwtGrb1Vhuw8zbBPPmWgIIkMCxMxBNy2XIhmvCeWeinKvJiNwai92BJLsAGlES7Q7+dmNyc0G3IjhZ4cVp8YEV6h6+2l1KKV0w2fJPqklRArJS+sYk9R6WZ0CgAuPdZrF2n401NxtxgAjxaUzPAeh6EC44giBUrIigesiSNYzJSNQAym/DIAbSLLtMV5OMJc28V6nB/JmJt3F/AvwXR3qSRbeBCEBdtJHZZAcKtXKMqZrEQX8FxZpSKqhK3Cchg3cVTSRJJ/mU634VdPwsB+6qUWRh3XIhDB3TmH0NFDGWTPgvJ8NyxZZ45Tg0n+nyY2K5MMXwQKU1VrHezMyi
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:29.3829 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac34835a-d447-443f-805d-08df5ad23b4f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF00000567.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR10MB4084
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The STM32 multifunction digital filter (MDF) shares its register bank,
kernel clock and power resources between serial interfaces and digital
filters. Add a core driver to manage these common resources on STM32MP2.

Check the number of filter actually supported from identification
registers.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/Kconfig          |  12 +
 drivers/iio/adc/Makefile         |   2 +
 drivers/iio/adc/stm32-mdf-core.c | 533 +++++++++++++++++++++++++++++++++++++++
 drivers/iio/adc/stm32-mdf.h      | 225 +++++++++++++++++
 4 files changed, 772 insertions(+)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 1d6ed49041ab..e6e2da5f549a 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1740,6 +1740,18 @@ config STM32_DFSDM_ADC
 	  This driver can also be built as a module.  If so, the module
 	  will be called stm32-dfsdm-adc.
 
+config STM32_MDF_CORE
+	tristate "STMicroelectronics STM32 MDF core"
+	depends on ARCH_STM32 || COMPILE_TEST
+	depends on COMMON_CLK
+	select REGMAP_MMIO
+	help
+	  Select this option to enable the driver for STMicroelectronics
+	  STM32 Multi-function Digital Filter for sigma delta converter.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called stm32-mdf.
+
 config STMPE_ADC
 	tristate "STMicroelectronics STMPE ADC driver"
 	depends on OF && MFD_STMPE
diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index 769965295dcc..d5fc809c33ca 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -146,6 +146,8 @@ obj-$(CONFIG_STM32_ADC_CORE) += stm32-adc-core.o
 obj-$(CONFIG_STM32_ADC) += stm32-adc.o
 obj-$(CONFIG_STM32_DFSDM_ADC) += stm32-dfsdm-adc.o
 obj-$(CONFIG_STM32_DFSDM_CORE) += stm32-dfsdm-core.o
+obj-$(CONFIG_STM32_MDF_CORE) += stm32-mdf.o
+stm32-mdf-y := stm32-mdf-core.o
 obj-$(CONFIG_STMPE_ADC) += stmpe-adc.o
 obj-$(CONFIG_SUN20I_GPADC) += sun20i-gpadc-iio.o
 obj-$(CONFIG_SUN4I_GPADC) += sun4i-gpadc-iio.o
diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf-core.c
new file mode 100644
index 000000000000..3a66a86f0aef
--- /dev/null
+++ b/drivers/iio/adc/stm32-mdf-core.c
@@ -0,0 +1,533 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * STM32 MDF core driver
+ *
+ * Copyright (C) 2023-2026, STMicroelectronics - All Rights Reserved
+ * Author: Olivier Moysan <olivier.moysan@foss.st.com>.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/container_of.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/export.h>
+#include <linux/io.h>
+#include <linux/list.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of_platform.h>
+#include <linux/pinctrl/consumer.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#include "stm32-mdf.h"
+
+static bool stm32_mdf_core_readable_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case MDF_GCR_REG:
+	case MDF_CKGCR_REG:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool stm32_mdf_core_volatile_reg(struct device *dev, unsigned int reg)
+{
+	/*
+	 * Keep CKGCR cached for suspend/resume. Read the volatile CKGACTIVE bit separately with a
+	 * cache-bypassed access.
+	 */
+	return false;
+}
+
+static bool stm32_mdf_core_writeable_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case MDF_GCR_REG:
+	case MDF_CKGCR_REG:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static const struct regmap_config stm32_mdf_regmap_cfg = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = sizeof(u32),
+	.max_register = MDF_CKGCR_REG,
+	.readable_reg = stm32_mdf_core_readable_reg,
+	.volatile_reg = stm32_mdf_core_volatile_reg,
+	.writeable_reg = stm32_mdf_core_writeable_reg,
+	.num_reg_defaults_raw = MDF_CKGCR_REG / sizeof(u32) + 1,
+	.fast_io = true,
+	.cache_type = REGCACHE_FLAT,
+};
+
+/*
+ * struct stm32_mdf_priv - STM32 MDF private data
+ * @mdf: mdf common data
+ * @dev: MDF core device
+ * @regmap: regmap for register read/write
+ * @kclk: mdf kernel clock handle
+ * @kclk_rate_hz: kernel clock rate at probe, in Hz
+ * @n_active_ch: number of active channels
+ * @state_lock: serialize channel startup and shutdown
+ * @lock: lock to manage common resources
+ */
+struct stm32_mdf_priv {
+	struct stm32_mdf mdf;
+	struct device *dev;
+	struct regmap *regmap;
+	struct clk *kclk;
+	unsigned long kclk_rate_hz;
+	int n_active_ch;
+	struct mutex state_lock; /* Protect channel startup and shutdown */
+	spinlock_t lock; /* Manage common resources race conditions */
+};
+
+#define STM32_MDF_MAX_CCK 2
+#define STM32_MDF_MP23_FILTER_NB 4
+
+static struct stm32_mdf_priv *to_stm32_mdf_priv(struct stm32_mdf *mdf)
+{
+	return container_of(mdf, struct stm32_mdf_priv, mdf);
+}
+
+/**
+ * stm32_mdf_core_start_mdf() - Start the MDF clock generator
+ * @mdf: MDF instance
+ *
+ * Enable the MDF clocks on first active channel. The kernel clock rate is made exclusive while
+ * channels are active.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_core_start_mdf(struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	struct device *dev = priv->dev;
+	unsigned int val;
+	int ret;
+
+	guard(mutex)(&priv->state_lock);
+	if (++priv->n_active_ch == 1) {
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			goto err;
+
+		/* Enable PROCDIV and CCKDIV clock dividers */
+		ret = regmap_set_bits(priv->regmap, MDF_CKGCR_REG, MDF_CKG_CKGDEN);
+		if (ret < 0)
+			goto pm_put;
+
+		/* Read the live CKGACTIVE bit without changing the cached configuration. */
+		ret = regmap_read_bypassed(priv->regmap, MDF_CKGCR_REG, &val);
+		if (ret)
+			goto disable_ckg;
+		if (!(val & MDF_CKG_ACTIVE)) {
+			ret = -EINVAL;
+			dev_err(dev, "MDF clock not active\n");
+			goto disable_ckg;
+		}
+
+		ret = clk_rate_exclusive_get(priv->kclk);
+		if (ret)
+			goto disable_ckg;
+	}
+
+	return 0;
+
+disable_ckg:
+	regmap_clear_bits(priv->regmap, MDF_CKGCR_REG, MDF_CKG_CKGDEN);
+pm_put:
+	pm_runtime_put_sync(dev);
+err:
+	priv->n_active_ch--;
+
+	return ret;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_start_mdf, "stm32-mdf-adc");
+
+/**
+ * stm32_mdf_core_trigger() - Trigger MDF filters
+ * @mdf: MDF instance
+ *
+ * Trigger MDF filters via TRGO trigger.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_core_trigger(struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	unsigned int val;
+	int ret;
+
+	guard(spinlock)(&priv->lock);
+
+	/* Keep the self-clearing TRGO bit out of the register cache. */
+	ret = regmap_read_bypassed(priv->regmap, MDF_GCR_REG, &val);
+	if (ret)
+		return ret;
+
+	if (val & MDF_GCR_TRGO)
+		return -EBUSY;
+
+	return regmap_multi_reg_write_bypassed(priv->regmap,
+					       &(const struct reg_sequence) {
+						       .reg = MDF_GCR_REG,
+						       .def = val | MDF_GCR_TRGO,
+					       }, 1);
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_trigger, "stm32-mdf-adc");
+
+/**
+ * stm32_mdf_core_lock_kclk_rate() - Prevent changes to the MDF kernel clock rate
+ * @mdf: MDF instance
+ *
+ * Request an exclusive rate on the kernel clock. Each successful call must be balanced by
+ * stm32_mdf_core_unlock_kclk_rate().
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_core_lock_kclk_rate(struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	struct device *dev = priv->dev;
+	int ret;
+
+	ret = clk_rate_exclusive_get(priv->kclk);
+	if (ret < 0) {
+		dev_err(dev, "Failed to get exclusive rate on kernel clock: [%d]\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_lock_kclk_rate, "stm32-mdf-adc");
+
+/**
+ * stm32_mdf_core_unlock_kclk_rate() - Release the MDF kernel clock rate lock
+ * @mdf: MDF instance
+ *
+ * Release an exclusive rate acquired by stm32_mdf_core_lock_kclk_rate().
+ */
+void stm32_mdf_core_unlock_kclk_rate(struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+
+	clk_rate_exclusive_put(priv->kclk);
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_unlock_kclk_rate, "stm32-mdf-adc");
+
+/**
+ * stm32_mdf_core_stop_mdf() - Stop an MDF channel
+ * @mdf: MDF instance
+ *
+ * Drop one active-channel reference. When the last channel stops, release the exclusive kernel
+ * clock rate and disable the MDF clock.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_core_stop_mdf(struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	int ret;
+
+	guard(mutex)(&priv->state_lock);
+	if (--priv->n_active_ch)
+		return 0;
+
+	clk_rate_exclusive_put(priv->kclk);
+
+	ret = regmap_clear_bits(priv->regmap, MDF_CKGCR_REG, MDF_CKG_CKGDEN);
+	pm_runtime_put_sync(priv->dev);
+
+	return ret;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_stop_mdf, "stm32-mdf-adc");
+
+static int stm32_mdf_core_reset(struct device *dev)
+{
+	struct reset_control *rst;
+	int ret;
+
+	rst = devm_reset_control_get_optional_exclusive(dev, NULL);
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst), "Failed to get reset controller\n");
+
+	ret = reset_control_assert(rst);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to assert MDF reset\n");
+
+	udelay(2);
+
+	ret = reset_control_deassert(rst);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to deassert MDF reset\n");
+
+	return 0;
+}
+
+static int stm32_mdf_core_configure_interleave(struct stm32_mdf_priv *priv)
+{
+	struct device *dev = priv->dev;
+	u32 count;
+	int ret;
+
+	if (!device_property_present(dev, "st,interleave"))
+		return 0;
+
+	ret = device_property_read_u32(dev, "st,interleave", &count);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read interleaved filter count\n");
+
+	if (count < 2 || count > 8 || count > priv->mdf.nbf)
+		return dev_err_probe(dev, -EINVAL, "Invalid interleaved filter count [%u]\n",
+				     count);
+
+	ret = regmap_update_bits(priv->regmap, MDF_GCR_REG, MDF_GCR_ILVNB_MASK,
+				 FIELD_PREP(MDF_GCR_ILVNB_MASK, count - 1));
+	if (ret)
+		return ret;
+
+	priv->mdf.nb_interleave = count;
+
+	return 0;
+}
+
+struct stm32_mdf_chip_info {
+	unsigned int num_filters;
+	u32 ipid;
+};
+
+static const struct stm32_mdf_chip_info stm32mp23_mdf_info = {
+	.num_filters = STM32_MDF_MP23_FILTER_NB,
+};
+
+static const struct stm32_mdf_chip_info stm32mp25_mdf_info = {
+	.ipid = STM32MP25_MDF_IPIDR_NUMBER,
+};
+
+static const struct of_device_id stm32_mdf_of_match[] = {
+	{ .compatible = "st,stm32mp23-mdf", .data = &stm32mp23_mdf_info },
+	{ .compatible = "st,stm32mp25-mdf", .data = &stm32mp25_mdf_info },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, stm32_mdf_of_match);
+
+static int stm32_mdf_core_identification(struct platform_device *pdev, struct stm32_mdf_priv *priv)
+{
+	struct device *dev = priv->dev;
+	const struct stm32_mdf_chip_info *info;
+	u32 ipidr, hwcfgr, verr;
+	void __iomem *base;
+	int ret;
+
+	info = device_get_match_data(dev);
+	if (!info)
+		return -ENODATA;
+
+	/* If filter number is explicitly defined, don't check identification registers */
+	if (info->num_filters) {
+		priv->mdf.nbf = info->num_filters;
+		return 0;
+	}
+
+	/* The second resource starts at HWCFGR. */
+	base = devm_platform_ioremap_resource(pdev, 1);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	ret = clk_prepare_enable(priv->kclk);
+	if (ret)
+		return ret;
+
+	ipidr = readl_relaxed(base + MDF_IPIDR_REG - MDF_HWCFGR_REG);
+	hwcfgr = readl_relaxed(base);
+	verr = readl_relaxed(base + MDF_VERR_REG - MDF_HWCFGR_REG);
+
+	clk_disable_unprepare(priv->kclk);
+
+	if (ipidr != info->ipid) {
+		dev_err(dev, "Unexpected ID number: 0x%x\n", ipidr);
+		return -EINVAL;
+	}
+
+	priv->mdf.nbf = FIELD_GET(MDF_HWCFGR_NBF_MASK, hwcfgr);
+
+	dev_dbg(dev, "MDF version: %lu.%lu\n", FIELD_GET(MDF_VERR_MAJREV_MASK, verr),
+		FIELD_GET(MDF_VERR_MINREV_MASK, verr));
+
+	return 0;
+}
+
+static int stm32_mdf_core_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct stm32_mdf_priv *priv;
+	void __iomem *base;
+	int ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+	priv->dev = dev;
+	mutex_init(&priv->state_lock);
+	spin_lock_init(&priv->lock);
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	priv->kclk = devm_clk_get(dev, NULL);
+	if (IS_ERR(priv->kclk))
+		return dev_err_probe(dev, PTR_ERR(priv->kclk), "Failed to get kernel clock\n");
+	priv->mdf.kclk = priv->kclk;
+
+	ret = stm32_mdf_core_reset(dev);
+	if (ret)
+		return ret;
+
+	priv->regmap = stm32_mdf_regmap_init(dev, priv->kclk, base, &stm32_mdf_regmap_cfg);
+	if (IS_ERR(priv->regmap))
+		return dev_err_probe(dev, PTR_ERR(priv->regmap), "Regmap init error\n");
+
+	ret = stm32_mdf_core_identification(pdev, priv);
+	if (ret)
+		return ret;
+
+	priv->kclk_rate_hz = clk_get_rate(priv->kclk);
+
+	INIT_LIST_HEAD(&priv->mdf.filter_list);
+
+	platform_set_drvdata(pdev, &priv->mdf);
+
+	pm_runtime_get_noresume(dev);
+	pm_runtime_set_active(dev);
+	pm_runtime_enable(dev);
+
+	ret = of_platform_populate(dev_of_node(dev), NULL, NULL, dev);
+	if (ret)
+		goto pm_put;
+
+	pm_runtime_put(dev);
+
+	return 0;
+
+pm_put:
+	pm_runtime_disable(dev);
+	pm_runtime_set_suspended(dev);
+	pm_runtime_put_noidle(dev);
+
+	return ret;
+}
+
+static void stm32_mdf_core_remove(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+
+	pm_runtime_get_sync(dev);
+	of_platform_depopulate(dev);
+	pm_runtime_disable(dev);
+	pm_runtime_set_suspended(dev);
+	pm_runtime_put_noidle(dev);
+}
+
+static int stm32_mdf_core_suspend(struct device *dev)
+{
+	struct stm32_mdf *mdf = dev_get_drvdata(dev);
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	int ret;
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	ret = pinctrl_pm_select_sleep_state(dev);
+	if (ret) {
+		pm_runtime_force_resume(dev);
+		return ret;
+	}
+
+	regcache_cache_only(priv->regmap, true);
+	regcache_mark_dirty(priv->regmap);
+
+	/* Leave the clock prepared for the lifetime of the core regmap. */
+	return 0;
+}
+
+static int stm32_mdf_core_resume(struct device *dev)
+{
+	struct stm32_mdf *mdf = dev_get_drvdata(dev);
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	int ret;
+
+	ret = pinctrl_pm_select_default_state(dev);
+	if (ret) {
+		dev_err(dev, "Failed to set pins default state: %d\n", ret);
+		goto out_runtime;
+	}
+
+	regcache_cache_only(priv->regmap, false);
+	ret = regcache_sync(priv->regmap);
+	if (ret) {
+		dev_err(dev, "Failed to sync cache: %d\n", ret);
+		goto err_cache;
+	}
+
+	return pm_runtime_force_resume(dev);
+
+err_cache:
+	regcache_cache_only(priv->regmap, true);
+	regcache_mark_dirty(priv->regmap);
+	pinctrl_pm_select_sleep_state(dev);
+out_runtime:
+	pm_runtime_force_resume(dev);
+
+	return ret;
+}
+
+static int stm32_mdf_core_runtime_suspend(struct device *dev)
+{
+	return 0;
+}
+
+static int stm32_mdf_core_runtime_resume(struct device *dev)
+{
+	return 0;
+}
+
+static const struct dev_pm_ops stm32_mdf_core_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(stm32_mdf_core_suspend, stm32_mdf_core_resume)
+	RUNTIME_PM_OPS(stm32_mdf_core_runtime_suspend, stm32_mdf_core_runtime_resume, NULL)
+};
+
+static struct platform_driver stm32_mdf_driver = {
+	.probe = stm32_mdf_core_probe,
+	.remove = stm32_mdf_core_remove,
+	.driver = {
+		.name = "stm32-mdf",
+		.of_match_table = stm32_mdf_of_match,
+		.pm = pm_ptr(&stm32_mdf_core_pm_ops),
+	},
+};
+module_platform_driver(stm32_mdf_driver);
+
+MODULE_AUTHOR("Olivier Moysan <olivier.moysan@foss.st.com>");
+MODULE_DESCRIPTION("STMicroelectronics STM32 MDF driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/iio/adc/stm32-mdf.h b/drivers/iio/adc/stm32-mdf.h
new file mode 100644
index 000000000000..7e1056ad2d07
--- /dev/null
+++ b/drivers/iio/adc/stm32-mdf.h
@@ -0,0 +1,225 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * This file is part of STM32 MDF driver
+ *
+ * Copyright (C) 2023, STMicroelectronics - All Rights Reserved
+ * Author: Olivier Moysan <olivier.moysan@foss.st.com>.
+ */
+
+#ifndef _STM32_MDF_H_
+#define _STM32_MDF_H_
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/err.h>
+#include <linux/regmap.h>
+
+/* Register definitions */
+#define MDF_GCR_REG 0x00
+#define MDF_CKGCR_REG 0x04
+#define MDF_HWCFGR_REG 0xff0
+#define MDF_VERR_REG 0xff4
+#define MDF_IPIDR_REG 0xff8
+#define MDF_SIDR_REG 0xffc
+
+/* Registers offsets relative to filter base address */
+#define MDF_BSMXCR_REG 0x00 /* 0x84 * x + offset */
+#define MDF_DFLTCR_REG 0x04
+#define MDF_DFLTCICR_REG 0x08
+#define MDF_DFLTRSFR_REG 0x0c
+#define MDF_DFLTINTR_REG 0x10
+#define MDF_OLDCR_REG 0x14
+#define MDF_OLDTHLR_REG 0x18
+#define MDF_OLDTHHR_REG 0x1c
+#define MDF_DLYCR_REG 0x20
+#define MDF_SCDCR_REG 0x24
+#define MDF_DFLTIER_REG 0x28
+#define MDF_DFLTISR_REG 0x2C
+#define MDF_OECCR_REG 0x30
+#define MDF_SNPSDR 0x64
+#define MDF_DFLTDR_REG 0x6c
+
+/* MDF_GCR: Global Control Register */
+#define MDF_GCR_TRGO BIT(0)
+#define MDF_GCR_ILVNB_MASK GENMASK(7, 4)
+
+/* MDF_CKGCR: Clock Generator Control Register */
+#define MDF_CKG_CKGDEN BIT(0)
+#define MDF_CKG_CCK0EN BIT(1)
+#define MDF_CKG_CCK1EN BIT(2)
+#define MDF_CKG_CKGMOD BIT(4)
+#define MDF_CKG_CCK0DIR BIT(5)
+#define MDF_CKG_CCK1DIR BIT(6)
+#define MDF_CKG_TRGSENS BIT(8)
+#define MDF_CKG_TRGSRC_MASK GENMASK(15, 12)
+#define MDF_CKG_CCKDIV_MASK GENMASK(19, 16)
+#define MDF_CKG_CCKDIV_MAX (FIELD_MAX(MDF_CKG_CCKDIV_MASK) + 1)
+#define MDF_CKG_PROCDIV_MASK GENMASK(30, 24)
+#define MDF_PROCDIV_MAX (FIELD_MAX(MDF_CKG_PROCDIV_MASK) + 1)
+#define MDF_CKG_ACTIVE BIT(31)
+
+/* MDF_OR: Option Register */
+#define MDF_OR_OPTION_MASK GENMASK(31, 0)
+
+/* MDF_SITFCR: Serial Interface Control Register */
+#define MDF_SITFCR_SITFEN BIT(0)
+#define MDF_SITFCR_SCKSRC_MASK GENMASK(2, 1)
+#define MDF_SITFCR_SITFMOD_MASK GENMASK(5, 4)
+#define MDF_SITFCR_STH_MASK GENMASK(12, 8)
+#define MDF_SITFCR_ACTIVE BIT(31)
+
+/* MDF_BSMXCR: Bitstream Matrix Control Register */
+#define MDF_BSMXCR_BSSEL_MASK GENMASK(4, 0)
+#define MDF_BSMXCR_ACTIVE BIT(31)
+
+/* MDF_DFLTCR: Digital Filter Control Register */
+#define MDF_DFLTCR_DFLTEN BIT(0)
+#define MDF_DFLTCR_DMAEN BIT(1)
+#define MDF_DFLTCR_FTH BIT(2)
+#define MDF_DFLTCR_ACQMOD_MASK GENMASK(6, 4)
+#define MDF_DFLTCR_TRGSENS BIT(8)
+#define MDF_DFLTCR_TRGSRC_MASK GENMASK(15, 12)
+#define MDF_DFLTCR_SNPSFMT BIT(16)
+#define MDF_DFLTCR_NBDIS_MASK GENMASK(27, 20)
+#define MDF_DFLTCR_NBDIS_MAX FIELD_MAX(MDF_DFLTCR_NBDIS_MASK)
+#define MDF_DFLTCR_DFLTRUN BIT(30)
+#define MDF_DFLTCR_ACTIVE BIT(31)
+
+/* MDF_DFLTCICR: Digital Filter Configuration Register */
+#define MDF_DFLTCICR_DATSRC_MASK GENMASK(1, 0)
+#define MDF_DFLTCICR_CICMOD_MASK GENMASK(6, 4)
+#define MDF_DFLTCICR_MCICD_MASK GENMASK(16, 8)
+#define MDF_DFLTCICR_MCICD_MIN 2
+#define MDF_DFLTCICR_SCALE_MASK GENMASK(25, 20)
+
+/* MDF_DFLTRSFR: Reshape Filter Configuration Register */
+#define MDF_DFLTRSFR_RSFLTBYP BIT(0)
+#define MDF_DFLTRSFR_RSFLTD BIT(4)
+#define MDF_DFLTRSFR_HPFBYP BIT(7)
+#define MDF_DFLTRSFR_HPFC_MASK GENMASK(9, 8)
+
+/* MDF_DFLTINTR: Integrator Configuration Register */
+#define MDF_DFLTINTR_INTDIV_MASK GENMASK(1, 0)
+#define MDF_DFLTINTR_INTVAL_MASK GENMASK(10, 4)
+
+/* MDF_OLDCR: Out-Of Limit Detector Control Register */
+#define MDF_OLDCR_OLDEN_MASK BIT(0)
+#define MDF_OLDCR_THINB_MASK BIT(1)
+#define MDF_OLDCR_BKOLD_MASK GENMASK(7, 4)
+#define MDF_OLDCR_ACICN_MASK GENMASK(13, 12)
+#define MDF_OLDCR_ACICD_MASK GENMASK(21, 17)
+#define MDF_OLDCR_ACTIVE_MASK BIT(31)
+
+/* MDF_OLDxTHLR: OLD Threshold Low Register */
+#define MDF_OLDTHLR_OLDTHL_MASK GENMASK(25, 0)
+
+/* MDF_OLDxTHHR: OLD Threshold High Register */
+#define MDF_OLDTHHR_OLDTHH_MASK GENMASK(25, 0)
+
+/* MDF_DLYCR: Delay control Register */
+#define MDF_DLYCR_SKPDLY_MASK GENMASK(6, 0)
+
+/* MDF_SCDCR: Short circuit detector control Register */
+#define MDF_SCDCR_CDEN_MASK BIT(0)
+#define MDF_SCDCR_BKSCD_MASK GENMASK(7, 4)
+#define MDF_SCDCR_SCDT_MASK GENMASK(19, 12)
+#define MDF_SCDCR_ACTIVE_MASK BIT(31)
+
+/* MDF_DFLTIER: DFLT Interrupt enable Register */
+#define MDF_DFLTIER_FTHIE_MASK BIT(0)
+#define MDF_DFLTIER_DOVRIE_MASK BIT(1)
+#define MDF_DFLTIER_SSDRIE_MASK BIT(2)
+#define MDF_DFLTIER_OLDIE_MASK BIT(4)
+#define MDF_DFLTIER_SSOVRIE_MASK BIT(7)
+#define MDF_DFLTIER_SCDIE_MASK BIT(8)
+#define MDF_DFLTIER_SATIE_MASK BIT(9)
+#define MDF_DFLTIER_CKABIE_MASK BIT(10)
+#define MDF_DFLTIER_RFOVRIE_MASK BIT(11)
+
+/* MDF_DFLTISR: DFLT Interrupt status Register */
+#define MDF_DFLTISR_FTHF_MASK BIT(0)
+#define MDF_DFLTISR_DOVRF_MASK BIT(1)
+#define MDF_DFLTISR_SSDRF_MASK BIT(2)
+#define MDF_DFLTISR_OLDF_MASK BIT(4)
+#define MDF_DFLTISR_SSOVRF_MASK BIT(7)
+#define MDF_DFLTISR_SCDF_MASK BIT(8)
+#define MDF_DFLTISR_SATF_MASK BIT(9)
+#define MDF_DFLTISR_CKABF_MASK BIT(10)
+#define MDF_DFLTISR_RFOVRF_MASK BIT(11)
+
+/* MDF_OECCR: Offset Error Compensation Control Register */
+#define MDF_OECCR_OFFSET_MASK GENMASK(25, 0)
+
+/* MDF_SNPSDR:  Snapshot Data Register */
+#define MDF_SNPSDR_MCICDC_MASK GENMASK(8, 0)
+#define MDF_SNPSDR_EXTSDR_MASK GENMASK(15, 9)
+#define MDF_SNPSDR_SDR_MASK GENMASK(31, 16)
+
+/* MDF_DFLTDR: Digital Filter Data Register */
+#define MDF_DFLTDR_DR_MASK GENMASK(31, 8)
+
+/* MDF_HWCFGR: Hardware configuration register */
+#define MDF_HWCFGR_FIFO_SIZE_MASK GENMASK(7, 0)
+#define MDF_HWCFGR_NBF_MASK GENMASK(15, 8)
+#define MDF_HWCFGR_FLT_CFG_MASK GENMASK(19, 16)
+#define MDF_HWCFGR_SAD_MASK GENMASK(23, 20)
+#define MDF_HWCFGR_OPTION_MASK GENMASK(31, 24)
+
+/* MDF_VERR: Version Register */
+#define MDF_VERR_MINREV_MASK GENMASK(3, 0)
+#define MDF_VERR_MAJREV_MASK GENMASK(7, 4)
+
+/* MDF_IPIDR: Identification Register */
+#define MDF_IPIDR_ID_MASK GENMASK(31, 0)
+
+/* MDF_SIDR: Size Identification Register */
+#define MDF_SIDR_SID_MASK GENMASK(31, 0)
+
+#define STM32MP25_MDF_IPIDR_NUMBER 0x00110032
+
+/*
+ * struct stm32_mdf - STM32 MDF driver common data (for all instances)
+ * @filter_list: pointer to filter interfaces list
+ * @kclk: kernel clock shared by the core and its children
+ * @fproc: processing clock frequency
+ * @nbf: total number of digital filters
+ * @nb_interleave: number of interleaved filters
+ */
+struct stm32_mdf {
+	struct list_head filter_list;
+	struct clk *kclk;
+	unsigned long fproc;
+	unsigned int nbf;
+	unsigned int nb_interleave;
+};
+
+static inline struct regmap *stm32_mdf_regmap_init(struct device *dev, struct clk *kclk,
+						   void __iomem *base,
+						   const struct regmap_config *config)
+{
+	struct regmap *map;
+	int ret;
+
+	/* Regcache initialization may read registers before the clock is attached. */
+	ret = clk_prepare_enable(kclk);
+	if (ret)
+		return ERR_PTR(ret);
+
+	map = devm_regmap_init_mmio(dev, base, config);
+	if (!IS_ERR(map)) {
+		ret = regmap_mmio_attach_clk(map, kclk);
+		if (ret)
+			map = ERR_PTR(ret);
+	}
+	clk_disable_unprepare(kclk);
+
+	return map;
+}
+
+int stm32_mdf_core_start_mdf(struct stm32_mdf *mdf);
+int stm32_mdf_core_stop_mdf(struct stm32_mdf *mdf);
+int stm32_mdf_core_trigger(struct stm32_mdf *mdf);
+int stm32_mdf_core_lock_kclk_rate(struct stm32_mdf *mdf);
+void stm32_mdf_core_unlock_kclk_rate(struct stm32_mdf *mdf);
+
+#endif /* _STM32_MDF_H_ */

-- 
2.43.0

