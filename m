Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE59606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=WSJ/YY38
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8FB3112150;
	Tue, 15 Dec 2026 17:39:18 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013012.outbound.protection.outlook.com [52.101.72.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF845112147
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pZ28l13ICt1ABTKk2CDj7p2iiX6cpcz74URyO+5Y8rz//eve/FEP5mAmImJtLIlFFeAysp5sdY26bUEt+gabG3q61kc0q6Mnck3PYxNum0WhmqO1DITHqHKgxkQ2bamWB4Rv6o9+sXc6SgoZsKTD8McsOWAkv0JC2DjIgNwtxvtweuCbAV3PqIKZesu0KZEgNGxj4KW1qbVlyL5Tmd8TY0qKlGm/R41XdSv3vkNZrQfq176JDfBldKgHxcW5YlMfXN7EADPnxbkI/uJRTjiL6jwAXXzW5B8KjECZhvS5l/5wN5JvQr7P1Agz5SqZ49/N3lTwzParLOI5Ff1nG7MObQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yvADo20/pFNyXcvgKdQ85mxzU5GU2beyyX4fZc+hGC4=;
 b=BiGpidq0UB50k/EZlSFUuUTvaH707TjIisowYg/JXMaZJLG/sGldVRlYyGKTFNvsXvVWjMf8zWUrHdt80rizoM5zEeQZxmUzTYovQnoHTcCDH9xnngHi0xrT5U341HaJ6F9m1tOY5MaGybJDHPpDFYmDaMneuXOZQ/HwZ1a3L88eL0HSI/luc5rVAtAbvqBINzqSzeCrqgqHBL1TRxWyry7zSxuO0or939zr0NnPGdJxBfppjgSQXMNz4RRUadFELwX817CwNvSz7V7dzbSCK/0MfuNF+d7U39zy3KzwZZpLxtXaHvvyxP6814XRJaXFKmlrMFWfosNOU0EwOm1muA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yvADo20/pFNyXcvgKdQ85mxzU5GU2beyyX4fZc+hGC4=;
 b=WSJ/YY38ey0LZruotF636PtBV/Xzd6Gu1LA5pS1aivW1INb3vZ1lwOF3zS+TUW8dDjP1XWOIjA2iu2vIHsCxfnSImyu8l8/X5uJ+rcth16Bcoi8PinRC9yTdVuSzNO3eeQjLTpKaJSjRkfT4nqhh8ndyzQmT/MoVKoNfXhc1Zw94y2oI3HtUdfr5jF0DMGxlTxqaE6loHxZk3X6JExZZoCvLDBE4MGuO459wXJN7RYSCjL6/UsNg8aE7ScOKkgmNgSxct4wbbuPxFTrxx11lNryYUfRYAqhxJTpcR98oVvjc6Rr5HEPBuN+JgOrj7mDs5SeiKEyvEHqHvFNUVjmBsw==
Received: from DU2P251CA0002.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::11)
 by AS8PR10MB7206.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:61a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Tue, 15 Dec
 2026 17:38:37 +0000
Received: from DU2PEPF00028CFC.eurprd03.prod.outlook.com
 (2603:10a6:10:230:cafe::53) by DU2P251CA0002.outlook.office365.com
 (2603:10a6:10:230::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 17:38:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028CFC.mail.protection.outlook.com (10.167.242.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:37 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:40:10 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:36 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:16 +0100
Subject: [PATCH v3 11/12] ASoC: stm32: add mdf dai support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-11-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFC:EE_|AS8PR10MB7206:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ede67a8-0816-403d-0668-08df5ad23fe1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|36860700016|82310400026|23010399003|56012099006|11063799006|6133799003|921020|22082099003|18002099003|261026135527099003|261021121427099003|261021123027099003|261028144727099003|261022115727099003|261022075727099003|261021135927099003|261026121527099003|261021133027099003|261022105027099003|261026140227099003|261009223027099003|261021130227099003|261022113327099003|261102123227099003|261009221227099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: XwHk/z24+fnZrwUSu08gG6eV5nrRFLBfXi98tQNkjDb6i+2d2z8JYgZZ8ZCyPVtbvRL9XlOORyTeQQFb9EHZiKHoAq5n5vJG9WE0lG834AqEllcmA0rQHDA/N728TJVABG6v2zp1zfz1m6ja8u+kd1ldQ5WItSy+4YbyAgXyaF6haMX1TZa1hfyTtN/9VGW2g0WrVNHONLcjrDyV0wf7GbbrckFlW/DFkAk6RK2KPVnCxSDpgiSBXB/5XKkeGU7K+flWiKcJNRSfzLqvtccNzXBXg0i551u6xnCJTb4iYSiAHNfIxMpuVjE9sd0ZFS253MeWEUIT40n6uNw2jcZEZ9I991Tm3mkyrVL6ow0enDGzXH4cX3T5Z1GfWDwSov12mESawa78VtxMr6MOZke8+WdwXrAEcGuumGUhsGYPQl+b+M+dn7zp0E081pQzw5sZMeZfWzzWlwWo4A4CNxaLwS7+Z15+wuL8lNaIQjjmb8fz8xQWH1rGjNWrb5dKO3Rfg6OKf4Mpijz5dCEdWSslu8zqfK+6UWme9D5UHYVuksc1Qh8ay5Mj1IKaEKzuuAiexayqpSoL2cEkv6RyQTvZJxqw6DRg69ubqPP0Trqo+ZQYQQj0ReFdDbMCOQT7EQHuWaGNc1wTrbgDqjVc9J6SvPVkSEuWaLdBH+wOoJgNQE8ry83FUKQlq0nKS6V+x0VVkiQF8ZbuW/yV7bcHR3nUcmroiGv+9Nshkk3GR1VHTeUufCGEBV8dYXgnOs+KP5Tx
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(36860700016)(82310400026)(23010399003)(56012099006)(11063799006)(6133799003)(921020)(22082099003)(18002099003)(261026135527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022115727099003)(261022075727099003)(261021135927099003)(261026121527099003)(261021133027099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021130227099003)(261022113327099003)(261102123227099003)(261009221227099003)(261026130827099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HzG8SbNOGS3XYAjRrObWaPk9GUJSbBk+O/W2jhnjUbF8R7+7JED3b4/do0nP6QJ+WGbImoeSHS3+8cF3C90X1sI5lW5KOiKY7LV1stw+0n+L69ViW/D3XrcwHIDBuxn7iNwDPQ0gvTovZjNW3bM1gAT+qgABD7S2x4INkV35H/b+sjmtBYrmMJHXem5r59sfFwJe01htMEVaT44GEXUCba64+U3nfpMAfmhhS5KpVszgPbkjmPPAlecV5NnBedymtutJ0XCxEQnpEA9EMDxFJIRWUqnVdUM+Y1z24NmqetF4R1rpRL5tq2IOiYV9909id/ELXMTsWUrn9ncYPIOBKF73R5B5G5WqIsCMZPv9ab1njv1/r0rN2EcKbkkN6gQKXtIFjxpyI+1i9sPIRuUMt6UkfHKXo0gJDDYT/cyEYV4vT9Ib6QEPde5LBz7vIAKT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:37.0430 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ede67a8-0816-403d-0668-08df5ad23fe1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7206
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

Add driver to handle DAI interface for PDM microphones connected
to MDF STM32 IP.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/stm32-mdf-adc.c |  16 +-
 sound/soc/stm/Kconfig           |  15 ++
 sound/soc/stm/Makefile          |   3 +
 sound/soc/stm/stm32_amdf.c      | 374 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 405 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
index dcb4ddfb06b1..a496aa1b2762 100644
--- a/drivers/iio/adc/stm32-mdf-adc.c
+++ b/drivers/iio/adc/stm32-mdf-adc.c
@@ -979,15 +979,20 @@ static void stm32_mdf_adc_dma_buffer_done(void *data)
 	struct iio_dev *indio_dev = data;
 	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
 	int available = stm32_mdf_adc_dma_residue(adc);
+	unsigned int scan_bytes = indio_dev->scan_bytes;
 	size_t old_pos;
 
+	/* The audio consumer must always start on the first channel of a frame. */
+	if (adc->dev_data->type == STM32_MDF_AUDIO)
+		scan_bytes *= stm32_mdf_get_sub_channels_nb(indio_dev);
+
 	dev_dbg(&indio_dev->dev, "pos = %d, available = %d\n", adc->bufi, available);
 	old_pos = adc->bufi;
 
-	while (available >= indio_dev->scan_bytes) {
+	while (available >= scan_bytes) {
 		s32 *buffer = (s32 *)&adc->rx_buf[adc->bufi];
 
-		adc->bufi += indio_dev->scan_bytes;
+		adc->bufi += scan_bytes;
 		if (adc->bufi >= adc->buf_sz) {
 			if (adc->cb)
 				adc->cb(&adc->rx_buf[old_pos], adc->buf_sz - old_pos, adc->cb_priv);
@@ -996,7 +1001,7 @@ static void stm32_mdf_adc_dma_buffer_done(void *data)
 		}
 		if (adc->dev_data->type == STM32_MDF_IIO)
 			iio_push_to_buffers(indio_dev, buffer);
-		available -= indio_dev->scan_bytes;
+		available -= scan_bytes;
 	}
 	if (adc->cb && adc->bufi != old_pos)
 		adc->cb(&adc->rx_buf[old_pos], adc->bufi - old_pos, adc->cb_priv);
@@ -1378,6 +1383,11 @@ static int stm32_mdf_set_watermark(struct iio_dev *indio_dev, unsigned int val)
 		return -EINVAL;
 
 	watermark = min(val, MDF_DMA_BUFFER_SIZE / (2 * scan_bytes));
+	if (adc->dev_data->type == STM32_MDF_AUDIO)
+		watermark = rounddown(watermark, stm32_mdf_get_sub_channels_nb(indio_dev));
+	if (!watermark)
+		return -EINVAL;
+
 	adc->buf_sz = 2 * watermark * scan_bytes;
 
 	return 0;
diff --git a/sound/soc/stm/Kconfig b/sound/soc/stm/Kconfig
index 2753d6c2a826..6661b3a8e4f8 100644
--- a/sound/soc/stm/Kconfig
+++ b/sound/soc/stm/Kconfig
@@ -44,4 +44,19 @@ config SND_SOC_STM32_DFSDM
 	  Select this option to enable the STM32 Digital Filter
 	  for Sigma Delta Modulators (DFSDM) driver used
 	  in various STM32 series for digital microphone capture.
+
+config SND_SOC_STM32_MDF
+	tristate "SoC Audio support for STM32 MDF"
+	depends on ARCH_STM32 || COMPILE_TEST
+	depends on SND_SOC
+	depends on STM32_MDF_ADC
+	select SND_SOC_GENERIC_DMAENGINE_PCM
+	select SND_SOC_DMIC
+	select IIO_BUFFER_CB
+	help
+	  Select this option to enable the STM32 Multi-function
+	  Digital Filter (MDF) driver used in STM32MP2 series for
+	  digital microphone capture.
+
+	  Module name is stm32_amdf when the driver is built as a module.
 endmenu
diff --git a/sound/soc/stm/Makefile b/sound/soc/stm/Makefile
index 3372432faa09..4e1b3f943a44 100644
--- a/sound/soc/stm/Makefile
+++ b/sound/soc/stm/Makefile
@@ -16,3 +16,6 @@ obj-$(CONFIG_SND_SOC_STM32_SPDIFRX) += snd-soc-stm32-spdifrx.o
 
 #DFSDM
 obj-$(CONFIG_SND_SOC_STM32_DFSDM) += stm32_adfsdm.o
+
+#MDF
+obj-$(CONFIG_SND_SOC_STM32_MDF) += stm32_amdf.o
diff --git a/sound/soc/stm/stm32_amdf.c b/sound/soc/stm/stm32_amdf.c
new file mode 100644
index 000000000000..4646d904e851
--- /dev/null
+++ b/sound/soc/stm/stm32_amdf.c
@@ -0,0 +1,374 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * STM32 MDF ASoC DAI driver for digital microphone capture
+ *
+ * Copyright (C) 2023, STMicroelectronics.
+ * Author: Olivier Moysan <olivier.moysan@foss.st.com>.
+ */
+
+#include <linux/device.h>
+#include <linux/device-id/of.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/iio/adc/stm32-mdf-adc.h>
+#include <linux/iio/consumer.h>
+#include <linux/iio/iio.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#include <sound/pcm.h>
+#include <sound/soc.h>
+
+#define STM32_AMDF_DRV_NAME "stm32-amdf"
+
+#define MDF_MIN_PERIOD_SIZE	256
+#define MDF_MAX_PERIOD_SIZE	(PAGE_SIZE / 2)
+#define MDF_MAX_PERIODS	6
+
+struct stm32_amdf_priv {
+	struct snd_soc_dai_driver dai_drv;
+	struct snd_pcm_substream *substream;
+	struct device *dev;
+
+	/* IIO */
+	struct iio_channel *iio_ch;
+	struct iio_cb_buffer *iio_cb;
+	bool iio_active;
+
+	/* PCM buffer */
+	unsigned char *pcm_buff;
+	unsigned int pos;
+
+	struct mutex lock; /* protect against race condition on iio state */
+};
+
+static const struct snd_pcm_hardware stm32_amdf_pcm_hw = {
+	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_BLOCK_TRANSFER | SNDRV_PCM_INFO_MMAP,
+	.formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S32_LE,
+
+	.periods_min = 2,
+	.periods_max = MDF_MAX_PERIODS,
+
+	.period_bytes_min = MDF_MIN_PERIOD_SIZE,
+	.period_bytes_max = MDF_MAX_PERIOD_SIZE,
+	.buffer_bytes_max = MDF_MAX_PERIODS * MDF_MAX_PERIOD_SIZE
+};
+
+static void stm32_amdf_shutdown(struct snd_pcm_substream *substream, struct snd_soc_dai *dai)
+{
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(dai);
+
+	mutex_lock(&priv->lock);
+	if (priv->iio_active) {
+		iio_channel_stop_all_cb(priv->iio_cb);
+		priv->iio_active = false;
+	}
+	mutex_unlock(&priv->lock);
+}
+
+static int stm32_amdf_dai_prepare(struct snd_pcm_substream *substream, struct snd_soc_dai *dai)
+{
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(dai);
+	int ret;
+
+	mutex_lock(&priv->lock);
+	if (priv->iio_active) {
+		iio_channel_stop_all_cb(priv->iio_cb);
+		priv->iio_active = false;
+	}
+
+	ret = iio_write_channel_attribute(priv->iio_ch, substream->runtime->rate, 0,
+					  IIO_CHAN_INFO_SAMP_FREQ);
+	if (ret < 0) {
+		dev_err(dai->dev, "%s: Failed to set %d sampling rate\n",
+			__func__, substream->runtime->rate);
+		goto out;
+	}
+
+	if (!priv->iio_active) {
+		ret = iio_channel_start_all_cb(priv->iio_cb);
+		if (!ret)
+			priv->iio_active = true;
+		else
+			dev_err(dai->dev, "%s: IIO channel start failed (%d)\n", __func__, ret);
+	}
+
+out:
+	mutex_unlock(&priv->lock);
+
+	return ret;
+}
+
+static const struct snd_soc_dai_ops stm32_amdf_dai_ops = {
+	.shutdown = stm32_amdf_shutdown,
+	.prepare = stm32_amdf_dai_prepare,
+};
+
+static const struct snd_soc_dai_driver stm32_amdf_dai = {
+	.capture = {
+		    .channels_min = 1,
+		    .channels_max = 1,
+		    .formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S32_LE,
+		    .rates = SNDRV_PCM_RATE_CONTINUOUS,
+		    .rate_min = 8000,
+		    .rate_max = 48000,
+		    },
+	.ops = &stm32_amdf_dai_ops,
+};
+
+static const struct snd_soc_component_driver stm32_amdf_dai_component = {
+	.name = "stm32_mdf_audio",
+};
+
+static void stm32_memcpy_32to16(void *dest, const void *src, size_t n)
+{
+	unsigned int i = 0;
+	u16 *d = (u16 *)dest, *s = (u16 *)src;
+
+	s++;
+	for (i = n >> 1; i > 0; i--) {
+		*d++ = *s++;
+		s++;
+	}
+}
+
+static int stm32_afsdm_pcm_cb(const void *data, size_t size, void *private)
+{
+	struct stm32_amdf_priv *priv = private;
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(priv->substream);
+	u8 *pcm_buff = priv->pcm_buff;
+	u8 *src_buff = (u8 *)data;
+	unsigned int old_pos = READ_ONCE(priv->pos);
+	unsigned int pos = old_pos;
+	size_t buff_size = snd_pcm_lib_buffer_bytes(priv->substream);
+	size_t period_size = snd_pcm_lib_period_bytes(priv->substream);
+	size_t cur_size, src_size = size;
+	snd_pcm_format_t format = priv->substream->runtime->format;
+
+	if (format == SNDRV_PCM_FORMAT_S16_LE)
+		src_size >>= 1;
+	cur_size = src_size;
+
+	dev_dbg(rtd->dev, "%s: buff_add :%p, pos = %u, size = %zu\n",
+		__func__, &pcm_buff[pos], pos, src_size);
+
+	if (pos + src_size > buff_size) {
+		if (format == SNDRV_PCM_FORMAT_S16_LE)
+			stm32_memcpy_32to16(&pcm_buff[pos], src_buff, buff_size - pos);
+		else
+			memcpy(&pcm_buff[pos], src_buff, buff_size - pos);
+		cur_size -= buff_size - pos;
+		pos = 0;
+	}
+
+	if (format == SNDRV_PCM_FORMAT_S16_LE)
+		stm32_memcpy_32to16(&pcm_buff[pos], &src_buff[2 * (src_size - cur_size)], cur_size);
+	else
+		memcpy(&pcm_buff[pos], &src_buff[src_size - cur_size], cur_size);
+
+	/* Publish the PCM data before advancing the pointer. */
+	smp_store_release(&priv->pos, (pos + cur_size) % buff_size);
+
+	if (old_pos % period_size + src_size >= period_size)
+		snd_pcm_period_elapsed(priv->substream);
+
+	return 0;
+}
+
+static int stm32_amdf_trigger(struct snd_soc_component *component,
+			      struct snd_pcm_substream *substream, int cmd)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
+
+	switch (cmd) {
+	case SNDRV_PCM_TRIGGER_START:
+		WRITE_ONCE(priv->pos, 0);
+		fallthrough;
+	case SNDRV_PCM_TRIGGER_RESUME:
+		return stm32_mdf_get_buff_cb(priv->iio_ch->indio_dev, stm32_afsdm_pcm_cb, priv);
+	case SNDRV_PCM_TRIGGER_SUSPEND:
+	case SNDRV_PCM_TRIGGER_STOP:
+		return stm32_mdf_release_buff_cb(priv->iio_ch->indio_dev);
+	}
+
+	return -EINVAL;
+}
+
+static int stm32_amdf_pcm_open(struct snd_soc_component *component,
+			       struct snd_pcm_substream *substream)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
+	int ret;
+
+	ret = snd_pcm_hw_constraint_integer(substream->runtime, SNDRV_PCM_HW_PARAM_PERIODS);
+	if (ret < 0)
+		return ret;
+
+	snd_soc_set_runtime_hwparams(substream, &stm32_amdf_pcm_hw);
+	substream->runtime->hw.channels_min = priv->dai_drv.capture.channels_min;
+	substream->runtime->hw.channels_max = priv->dai_drv.capture.channels_max;
+	priv->substream = substream;
+
+	return 0;
+}
+
+static int stm32_amdf_pcm_close(struct snd_soc_component *component,
+				struct snd_pcm_substream *substream)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
+
+	priv->substream = NULL;
+
+	return 0;
+}
+
+static snd_pcm_uframes_t stm32_amdf_pcm_pointer(struct snd_soc_component *component,
+						struct snd_pcm_substream *substream)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
+
+	/* Pair with the DMA callback's publication of PCM data. */
+	return bytes_to_frames(substream->runtime, smp_load_acquire(&priv->pos));
+}
+
+static int stm32_amdf_pcm_hw_params(struct snd_soc_component *component,
+				    struct snd_pcm_substream *substream,
+				    struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
+
+	priv->pcm_buff = substream->runtime->dma_area;
+
+	/* The MDF audio IIO scan contains one sample, not one PCM frame. */
+	return iio_channel_cb_set_buffer_watermark(priv->iio_cb,
+						   params_period_size(params) *
+						   params_channels(params));
+}
+
+static int stm32_amdf_pcm_new(struct snd_soc_component *component, struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_pcm *pcm = rtd->pcm;
+	struct stm32_amdf_priv *priv = snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
+	unsigned int size = MDF_MAX_PERIODS * MDF_MAX_PERIOD_SIZE;
+
+	snd_pcm_set_managed_buffer_all(pcm, SNDRV_DMA_TYPE_DEV, priv->dev, size, size);
+
+	return 0;
+}
+
+static int stm32_amdf_dummy_cb(const void *data, void *private)
+{
+	/*
+	 * This dummy callback is requested by iio_channel_get_all_cb() API, but the
+	 * stm32_mdf_get_buff_cb() API is used instead, to optimize DMA transfers.
+	 */
+	return 0;
+}
+
+static void stm32_amdf_cleanup(void *data)
+{
+	iio_channel_release_all_cb(data);
+}
+
+static const struct snd_soc_component_driver stm32_amdf_soc_platform = {
+	.open		= stm32_amdf_pcm_open,
+	.close		= stm32_amdf_pcm_close,
+	.hw_params	= stm32_amdf_pcm_hw_params,
+	.trigger	= stm32_amdf_trigger,
+	.pointer	= stm32_amdf_pcm_pointer,
+	.pcm_new	= stm32_amdf_pcm_new,
+	.debugfs_prefix	= "pcm",
+};
+
+static const struct of_device_id stm32_amdf_of_match[] = {
+	{ .compatible = "st,stm32mp25-mdf-dai" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, stm32_amdf_of_match);
+
+static int stm32_amdf_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct stm32_amdf_priv *priv;
+	unsigned int channels_max;
+	int ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	priv->dai_drv = stm32_amdf_dai;
+	priv->dai_drv.name = dev_name(dev);
+	mutex_init(&priv->lock);
+
+	dev_set_drvdata(dev, priv);
+
+	/* Associate iio channel */
+	priv->iio_ch = devm_iio_channel_get_all(dev);
+	if (IS_ERR(priv->iio_ch)) {
+		dev_err(dev, "Failed to get IIO channels %ld\n", PTR_ERR(priv->iio_ch));
+		return PTR_ERR(priv->iio_ch);
+	}
+
+	priv->iio_cb = iio_channel_get_all_cb(dev, &stm32_amdf_dummy_cb, NULL);
+	if (IS_ERR(priv->iio_cb)) {
+		dev_err(dev, "Failed to get IIO callbacks %ld\n", PTR_ERR(priv->iio_cb));
+		return PTR_ERR(priv->iio_cb);
+	}
+
+	ret = devm_add_action_or_reset(dev, stm32_amdf_cleanup, priv->iio_cb);
+	if (ret) {
+		dev_err(dev, "Unable to add action\n");
+		return ret;
+	}
+
+	channels_max = stm32_mdf_get_sub_channels_nb(priv->iio_ch->indio_dev);
+	priv->dai_drv.capture.channels_min = channels_max;
+	priv->dai_drv.capture.channels_max = channels_max;
+
+	ret = devm_snd_soc_register_component(dev, &stm32_amdf_dai_component, &priv->dai_drv, 1);
+	if (ret) {
+		dev_err(dev, "Failed to register %s\n", stm32_amdf_dai_component.name);
+		return ret;
+	}
+
+	ret = devm_snd_soc_register_component(dev, &stm32_amdf_soc_platform, NULL, 0);
+	if (ret) {
+		dev_err(dev, "Failed to register PCM platform\n");
+		return ret;
+	}
+
+	pm_runtime_enable(dev);
+
+	return 0;
+}
+
+static void stm32_amdf_remove(struct platform_device *pdev)
+{
+	pm_runtime_disable(&pdev->dev);
+}
+
+static struct platform_driver stm32_amdf_driver = {
+	.driver = {
+		   .name = STM32_AMDF_DRV_NAME,
+		   .of_match_table = stm32_amdf_of_match,
+		   },
+	.probe = stm32_amdf_probe,
+	.remove = stm32_amdf_remove,
+};
+module_platform_driver(stm32_amdf_driver);
+
+MODULE_DESCRIPTION("stm32 MDF DAI driver");
+MODULE_AUTHOR("Olivier Moysan <olivier.moysan@foss.st.com>");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO_CONSUMER");

-- 
2.43.0

