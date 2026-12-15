Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03568606A332
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=a10WxcdG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 057B0112151;
	Tue, 15 Dec 2026 17:39:07 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013042.outbound.protection.outlook.com [52.101.72.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFA1B112138
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ininK4zFhmLuIFsXGzNjwsKWCZuuA/76x7xVYjRtbysRpKUyUz6gwip382nCjEoNpGiKkNw0QpMaPzjam1lQSZtQ7Q1RFRQkAU4Iws0NQ1xIVwbvhm58VdbTg0/JkFrJ2ug5g5YnApPJVBJA1SNigmrxMxgs/3nm48tzSd/xNt4FMkbYONawLtskgYobQtKaWdggqWI1zJQZMPFS8O36WMDpvn9BuR0T2b62Xz59IaaLWK2rko7nApcVHxOCDSWfMoKMc2zUDn0nZChjvQLRNsU5NUzBVCkAZz3xkevF4y08jIJmkqX/Z6lLi/EAo33q61AEqjT3G98lVC0AbFWFQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+rIoqv2F8U5XzcSoiaZxnk7ae4ZgPprmPeHm8cizz50=;
 b=qjfN96z+Zx5uG/avon6q+UijvzAvCRYxsRl49tqGDhtmujPJcFK+nECLj/wv74rKjhxoS59yCImvlq2anmYD6dUTqAADYMUms+u6xyQdpwQBlXf3MrOptOjADWiABfgs9RnsZgz2C60OI+AK4bjDO9Kl+2E1rDJ81UKoZCFPUb+XiXIXQ46d3Zn1SoCYmJRL4KS/os/gZnaixcU33Z/V/czZoUKj3X3wJFR4CT2aVsTiMu6+q+Qw3thTGl05nzuhtNpDf2+a9IfVJkgeAiPXKUhQNya9oc+ok79amYrFSSZR2H/7phHBrfVLWpw5O2KgJrPCB0fWHgSBSqoKdsPNqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+rIoqv2F8U5XzcSoiaZxnk7ae4ZgPprmPeHm8cizz50=;
 b=a10WxcdGPhUsLQS5lmeWjmLDEEt4uLH+Y37F7eWEyLs/Q9iidZ6bUIY9lsGARylYDl/n+mhPiKsaVXEQAKfDqD7TsDK2AdVZiFfrl6xkfoj9MBhr21WMCIHhQWtV+4+yVw236aBx81JGttUtep2vrdrSVuiXIdxxNVLO96nJwI/Rs6oZkZPrNLHZ4bB00Hncc5C188jAkqFnxPjZZsr9AdeR+DAOWadI8gP8QSg1qVXi5vdsdxo13787gUrzBBUcFu0W30352B6BVbOco6LOfH35q6mIqDZVCwx3Lbv3lQPl1zxSO9b7QPvDm8Q8Ib7ju6Xka3/TPSd0gOPJY9pqeA==
Received: from PR1P264CA0089.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:345::16)
 by AS4PR10MB6278.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:58d::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Tue, 15 Dec
 2026 17:38:36 +0000
Received: from MAD0EPF000008AF.eurprd04.prod.outlook.com
 (2603:10a6:102:345:cafe::73) by PR1P264CA0089.outlook.office365.com
 (2603:10a6:102:345::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008AF.mail.protection.outlook.com (10.167.241.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:36 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:39:58 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:35 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:15 +0100
Subject: [PATCH v3 10/12] iio: adc: stm32-mdf: add dmic audio filter
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-10-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AF:EE_|AS4PR10MB6278:EE_
X-MS-Office365-Filtering-Correlation-Id: 22962742-a9be-401a-55ed-08df5ad23f77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|82310400026|376014|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|921020|18002099003|22082099003|261102130727099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: ILwaZW3vrZMwukboDiD0eOSW2khURW0Fhrzga34zUytsliNCakMkIn5udQeJZkbBHUIbGl3wkW3e+aeUIFis0Vr3UOXyuw9zKDsAivUAsvYXF9Yp0gGnd4++IDkinN0DfyG4tLu9rHhQVx9Z6yU0tCUH4qmJq9FaqHIRXVyPeIUQ2bOwLkkTOEgTA+KqZRcwHk5IZLk31zRgHEK0xs+EOJUslnQEkL+AGfR+ryKhuXIze6kWtGV+mvVpB56tQH5p4B/QcjQn0e4a524LFCW9ZEfr7NTKlOvkR9jzNQPz4QcAc9rqtCIZ+e08GvZQ29vKbywoPdrzznkfqnPLyN4HQXO5a4yZccrM83rDdOdILwiqsL5hNNxduuWx0dg6WOAnXSgLjvCTX87ZHIpuNlKQ2nTIP6tSuwbTVOQ9oJFv5KM8ml/3sNh1NsvBUQlQCFY8w5I12ClSpvX0HWPKi3tE/qLX2WqX0BBM91soqj/6pbNHLd1YCDGEclKsg9OrqJ2MSJERBbQymyoPLgy6UZCnUVBceYaLb3MSGfIHUhTCsl2vE8P1ijOOv7e+dlYyMfkmitcobC2uRI4+CS3YPX44aV5lnPH4PrCf9P9uM6cGgwaV0a7FbH4hQBYcsZgYEHrffkcmTPixmtN9M2yiEX1OYCjHBkIWQazEQCeH24a2zYSZXibkqccaETvcgNALkeJ9U4N6ptILcrcRsdS9TBsDqMe+rPCBIltL/kZfRgsXFvM4CM++e3LoWAPcez9YJZn2
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wmi3mP2vQArVAlmXmVJgQst8nJvK/re3ea+d0mMbF2jyblU5WHs/218NjSjISzdoK0o9X29GkY6eAUj2YIejca8S0JFBjyuqnJUEsrLraQqTLDuqoD4dxZmgc9xfJqdlYQ5d4P2EQa4v3zZveQ2lwVD6cF7WV1tXvoJcO44giXcZjfo9G3xaw3lcFvBW9fcBJjQoAj3FWJGvCbwvIuH/6T9XssBBpaiisvs5JFq6HJrqxG31Hfr4MXGN4El8fprTf47HugAEFond/7d4yfP/yym0sRt5iE2RQ90NYnpQdnP809f/V9Hv51PZ5V4WdZ4sbPXF1GHJ2OOzZ7HIlvdw3X/2MPXRN6s58djdhMasLJ2k5AWlCn8cdH0NcaDIJvj36o/WGrn4cNHlv80aMVJ8L95P7Mg8ZbQ8ChMynIWnk+LbCtdh8M46A0BF4AROlUYH
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:36.3504 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22962742-a9be-401a-55ed-08df5ad23f77
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6278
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

Extend the MDF filter driver to support digital microphones and provide
the interface required by an audio consumer.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/stm32-mdf-adc.c       | 205 ++++++++++++++++++++++++++++++++--
 include/linux/iio/adc/stm32-mdf-adc.h |  19 ++++
 2 files changed, 216 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
index 5add4ae8edf2..dcb4ddfb06b1 100644
--- a/drivers/iio/adc/stm32-mdf-adc.c
+++ b/drivers/iio/adc/stm32-mdf-adc.c
@@ -7,33 +7,45 @@
 
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/completion.h>
 #include <linux/dmaengine.h>
 #include <linux/dma-mapping.h>
+#include <linux/device-id/of.h>
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/export.h>
+#include <linux/fwnode.h>
+#include <linux/iio/adc/stm32-mdf-adc.h>
 #include <linux/iio/backend.h>
 #include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/kfifo_buf.h>
-#include <linux/iio/sysfs.h>
 #include <linux/iio/timer/stm32-lptim-trigger.h>
 #include <linux/iio/timer/stm32-timer-trigger.h>
 #include <linux/iio/trigger.h>
 #include <linux/int_log.h>
 #include <linux/interrupt.h>
+#include <linux/ioport.h>
 #include <linux/jiffies.h>
+#include <linux/limits.h>
+#include <linux/list.h>
+#include <linux/math.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
-#include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
-#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
 #include <linux/types.h>
 
 #include "stm32-mdf.h"
@@ -1156,6 +1168,42 @@ static const struct iio_buffer_setup_ops stm32_mdf_buffer_setup_ops = {
 	.predisable = &stm32_mdf_adc_predisable,
 };
 
+/**
+ * stm32_mdf_get_sub_channels_nb() - Get the number of MDF sub-channels
+ * @indio_dev: MDF IIO device
+ *
+ * Return: Number of interleaved filters for filter 0 in interleaved mode, otherwise 1.
+ */
+unsigned int stm32_mdf_get_sub_channels_nb(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+
+	if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave)
+		return adc->mdf->nb_interleave;
+
+	return 1;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_get_sub_channels_nb, "stm32_amdf");
+
+static ssize_t stm32_mdf_adc_audio_get_channels(struct iio_dev *indio_dev, uintptr_t priv,
+						const struct iio_chan_spec *chan, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", stm32_mdf_get_sub_channels_nb(indio_dev));
+}
+
+/*
+ * IIO channel extended info used by the audio device IIO channel consumer.
+ * sub_channels_nb: provides the number of audio channels associated to the IIO channel.
+ */
+static const struct iio_chan_spec_ext_info stm32_mdf_adc_audio_ext_info[] = {
+	{
+		.name = "sub_channels_nb",
+		.shared = IIO_SHARED_BY_TYPE,
+		.read = stm32_mdf_adc_audio_get_channels,
+	},
+	{},
+};
+
 static void stm32_mdf_dma_release(struct iio_dev *indio_dev)
 {
 	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
@@ -1270,6 +1318,9 @@ static int stm32_mdf_adc_chan_init_one(struct iio_dev *indio_dev, struct fwnode_
 		ch->scan_type.shift = 8;
 	}
 
+	if (adc->dev_data->type == STM32_MDF_AUDIO)
+		ch->ext_info = stm32_mdf_adc_audio_ext_info;
+
 	ch->info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ);
 	ch->scan_type.sign = 's';
 	ch->scan_type.realbits = STM32_MDF_DATA_RES;
@@ -1278,7 +1329,8 @@ static int stm32_mdf_adc_chan_init_one(struct iio_dev *indio_dev, struct fwnode_
 	return 0;
 }
 
-static int stm32_mdf_adc_chan_init(struct iio_dev *indio_dev, struct iio_chan_spec *channels)
+static int stm32_mdf_adc_chan_init(struct iio_dev *indio_dev, struct iio_chan_spec *channels,
+				   unsigned int num_channels)
 {
 	struct fwnode_handle *child;
 	int chan_idx = 0, ret;
@@ -1288,6 +1340,12 @@ static int stm32_mdf_adc_chan_init(struct iio_dev *indio_dev, struct iio_chan_sp
 		if (fwnode_property_present(child, "compatible"))
 			continue;
 
+		if (chan_idx == num_channels) {
+			fwnode_handle_put(child);
+			return dev_err_probe(indio_dev->dev.parent, -EINVAL,
+					     "Too many channel nodes\n");
+		}
+
 		ret = stm32_mdf_adc_chan_init_one(indio_dev, child, &channels[chan_idx], chan_idx);
 		if (ret < 0) {
 			fwnode_handle_put(child);
@@ -1298,6 +1356,9 @@ static int stm32_mdf_adc_chan_init(struct iio_dev *indio_dev, struct iio_chan_sp
 		chan_idx++;
 	}
 
+	if (!chan_idx)
+		return dev_err_probe(indio_dev->dev.parent, -EINVAL, "No channel nodes found\n");
+
 	return chan_idx;
 }
 
@@ -1516,6 +1577,13 @@ static int stm32_mdf_adc_read_label(struct iio_dev *indio_dev, const struct iio_
 	return sysfs_emit(label, "%s\n", name);
 }
 
+static const struct iio_info stm32_mdf_info_audio = {
+	.hwfifo_set_watermark = stm32_mdf_set_watermark,
+	.write_raw = stm32_mdf_adc_write_raw,
+	.read_raw = stm32_mdf_adc_read_raw,
+	.read_label = stm32_mdf_adc_read_label,
+};
+
 static const struct iio_info stm32_mdf_info_adc = {
 	.hwfifo_set_watermark = stm32_mdf_set_watermark,
 	.write_raw = stm32_mdf_adc_write_raw,
@@ -1579,6 +1647,42 @@ static irqreturn_t stm32_mdf_irq(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
+static int stm32_mdf_audio_init(struct device *dev, struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct iio_chan_spec *ch;
+	int ret;
+
+	/* Secondary filters feed filter 0 and expose no IIO channel. */
+	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
+		return 0;
+
+	ch = devm_kzalloc(&indio_dev->dev, sizeof(*ch), GFP_KERNEL);
+	if (!ch)
+		return -ENOMEM;
+
+	adc->channels = devm_kzalloc(&indio_dev->dev, sizeof(*adc->channels), GFP_KERNEL);
+	if (!adc->channels)
+		return -ENOMEM;
+
+	ret = stm32_mdf_adc_chan_init(indio_dev, ch, 1);
+	if (ret < 0)
+		return ret;
+
+	indio_dev->num_channels = 1;
+	indio_dev->channels = ch;
+
+	ret = stm32_mdf_dma_request(dev, indio_dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get DMA\n");
+
+	ret =  stm32_mdf_adc_filter_set_mode(adc, true);
+	if (ret)
+		stm32_mdf_dma_release(indio_dev);
+
+	return ret;
+}
+
 static int stm32_mdf_adc_init(struct device *dev, struct iio_dev *indio_dev)
 {
 	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
@@ -1613,9 +1717,9 @@ static int stm32_mdf_adc_init(struct device *dev, struct iio_dev *indio_dev)
 		if (!adc->channels)
 			return -ENOMEM;
 
-		ret = stm32_mdf_adc_chan_init(indio_dev, ch);
+		ret = stm32_mdf_adc_chan_init(indio_dev, ch, num_ch);
 		if (ret < 0)
-			return dev_err_probe(dev, ret, "Channels init failed\n");
+			return ret;
 		num_ch = ret;
 	}
 
@@ -1666,12 +1770,78 @@ static const struct stm32_mdf_dev_data stm32h7_mdf_adc_data = {
 	.init = stm32_mdf_adc_init,
 };
 
+static const struct stm32_mdf_dev_data stm32_mdf_audio_data = {
+	.type = STM32_MDF_AUDIO,
+	.init = stm32_mdf_audio_init,
+};
+
+/**
+ * stm32_mdf_get_buff_cb() - register a callback that will be called when
+ *                           DMA transfer period is achieved.
+ *
+ * @iio_dev: Handle to IIO device.
+ * @cb: Pointer to callback function:
+ *      - data: pointer to data buffer
+ *      - size: size in byte of the data buffer
+ *      - private: pointer to consumer private structure.
+ * @private: Pointer to consumer private structure.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_get_buff_cb(struct iio_dev *iio_dev,
+			  int (*cb)(const void *data, size_t size, void *private), void *private)
+{
+	struct stm32_mdf_adc *adc;
+
+	if (!iio_dev)
+		return -EINVAL;
+	adc = iio_priv(iio_dev);
+
+	if (!adc)
+		return -EINVAL;
+
+	adc->cb = cb;
+	adc->cb_priv = private;
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_get_buff_cb, "stm32_amdf");
+
+/**
+ * stm32_mdf_release_buff_cb() - Unregister the buffer callback
+ *
+ * @iio_dev: Handle to IIO device.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_release_buff_cb(struct iio_dev *iio_dev)
+{
+	struct stm32_mdf_adc *adc;
+
+	if (!iio_dev)
+		return -EINVAL;
+	adc = iio_priv(iio_dev);
+
+	if (!adc)
+		return -EINVAL;
+
+	adc->cb = NULL;
+	adc->cb_priv = NULL;
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_release_buff_cb, "stm32_amdf");
+
 static const struct of_device_id stm32_mdf_adc_match[] = {
 	{
 		.compatible = "st,stm32mp25-mdf-adc",
 		.data = &stm32h7_mdf_adc_data,
 	},
-	{}
+	{
+		.compatible = "st,stm32mp25-mdf-dmic",
+		.data = &stm32_mdf_audio_data,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, stm32_mdf_adc_match);
 
@@ -1845,6 +2015,9 @@ static int stm32_mdf_adc_probe(struct platform_device *pdev)
 	int ret, irq;
 
 	dev_data = device_get_match_data(dev);
+	if (!dev_data)
+		return -ENODATA;
+
 	iio = devm_iio_device_alloc(dev, sizeof(*adc));
 	if (!iio) {
 		dev_err(dev, "Failed to allocate IIO device\n");
@@ -1882,7 +2055,10 @@ static int stm32_mdf_adc_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to request IRQ\n");
 
-	iio->info = &stm32_mdf_info_adc;
+	if (dev_data->type == STM32_MDF_AUDIO)
+		iio->info = &stm32_mdf_info_audio;
+	else
+		iio->info = &stm32_mdf_info_adc;
 	iio->name = dev_name(dev);
 
 	adc->dev = dev;
@@ -1903,6 +2079,14 @@ static int stm32_mdf_adc_probe(struct platform_device *pdev)
 		}
 	}
 
+	if (dev_data->type == STM32_MDF_AUDIO) {
+		ret = of_platform_populate(dev_of_node(dev), NULL, NULL, dev);
+		if (ret) {
+			dev_err_probe(dev, ret, "Failed to find an audio DAI\n");
+			goto err_unregister;
+		}
+	}
+
 	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc)) {
 		guard(mutex)(&stm32_mdf_filter_lock);
 		list_add(&adc->entry, &adc->mdf->filter_list);
@@ -1910,6 +2094,9 @@ static int stm32_mdf_adc_probe(struct platform_device *pdev)
 
 	return 0;
 
+err_unregister:
+	if (!MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
+		iio_device_unregister(iio);
 err_cleanup:
 	stm32_mdf_dma_release(iio);
 
@@ -1921,6 +2108,8 @@ static void stm32_mdf_adc_remove(struct platform_device *pdev)
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
 
+	if (adc->dev_data->type == STM32_MDF_AUDIO)
+		of_platform_depopulate(&pdev->dev);
 	if (!MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
 		iio_device_unregister(indio_dev);
 	stm32_mdf_dma_release(indio_dev);
diff --git a/include/linux/iio/adc/stm32-mdf-adc.h b/include/linux/iio/adc/stm32-mdf-adc.h
new file mode 100644
index 000000000000..9cea5f1cf6c2
--- /dev/null
+++ b/include/linux/iio/adc/stm32-mdf-adc.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * This file describe the STM32 MDF IIO driver API for audio part
+ *
+ * Copyright (C) 2023, STMicroelectronics.
+ * Author(s): Olivier Moysan <olivier.moysan@foss.st.com>.
+ */
+
+#ifndef STM32_MDF_ADC_H
+#define STM32_MDF_ADC_H
+
+#include <linux/iio/iio.h>
+
+int stm32_mdf_get_buff_cb(struct iio_dev *iio_dev,
+			  int (*cb)(const void *data, size_t size, void *private), void *private);
+int stm32_mdf_release_buff_cb(struct iio_dev *iio_dev);
+unsigned int stm32_mdf_get_sub_channels_nb(struct iio_dev *iio_dev);
+
+#endif

-- 
2.43.0

