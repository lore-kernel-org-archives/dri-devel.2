Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E5960A2614
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ctk+ANqj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4F9C112147;
	Tue, 15 Dec 2026 17:38:52 +0000 (UTC)
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazon11013033.outbound.protection.outlook.com
 [52.101.83.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0261E11214A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lxL4ed0OW21KkstT0ANOLIOUKafGJzGoJWGZ9iwMNWVWw4NgzIfxMerD5+ld6JyQwQ9pMUYXAzzAsD/0q41bhhsLAKxvmAbAHb45DU+wTyuJoZV6NXYv4P92h3zGO4qsLNdceH+EeIb5OhQhY6UjdCDKdS9RwlZ5JiQmxSaHX8tYNPhUh8HnNZzlZq2p1lb9rKa5r2xiWVe6W1WA0A3r/vj6cRz0Pd7tQPAJz7b/tMDRpxpqlZq3TvhVWtSnBlbUp9McnvMF1A9ne4eW4nUDutr6NoLWkg3saHtRMZsf+9U2c8jAg8XcJBL9B+7g3avXfarMw2nkUGOUpQVAEFLftA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pSmVeQOShPJLSsCN0QbXVqAuUhCk2tdeuC/tbz1iS7c=;
 b=sDm93spuBdTAPn/8+w1MjeJTf7W93YGprNIkQy4DP420H2dAC1JENdS2Qqub4Gesj66LkAlsiEWTwJ3xCK9qz77ilE8wXTDCBefYlt8yEPEmfeVMzbcvKQ0IGHPAn8jPvh3Ru+KOQbcLuAZyaQrRoabCXuyMOflmisucyBVoAK5e8JL6Nc2sxxomXPGLgu6rEviW96xczP5bi9/kXpqVfoUdh8DtIr3AsABrvZdtqx+VHJ1NxBncmFyYTXRrREICNu0HvxzQ5z2wgtkZNL4ZsfPQ+npMn/J+5ikLwgq4uPhx+Oy4/ecmNoWGHvetenNxi4dXTT44o9DZm7rjFZhKuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pSmVeQOShPJLSsCN0QbXVqAuUhCk2tdeuC/tbz1iS7c=;
 b=ctk+ANqjf7PQkNout0TaaCph7BMFv/qD7q+Iq9LBoofFI7OQklExrfT1uiGSlQUBPnUi04sMvEuj4clCLq01LTwk1V/uw0uw0rs7lXRfOHBdPn6f3o+4RcyZYZa6I8R1Zo0pjDFDj3Rj/0nnnDnsJswBZunYjdd73Emkq6RI1kOhGPbQ/Ov2KpKG4TW5tPzK79ZaSH4dgGhV6ySN280Yzne2G2kDP1Wkx/cbkIeD0jpvfKlgpkuSRmxMqTNZvqSj51bVvbedSVJPPLLInmUUN4YeyGYrZ+pVMn00vk07VPt7IIBbY5/sROyHWykF1XzMdz3owC3HE+x3BbrCgDzy4A==
Received: from AS9PR06CA0596.eurprd06.prod.outlook.com (2603:10a6:20b:486::31)
 by VI1PR10MB3504.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:134::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 17:38:35 +0000
Received: from AMS0EPF00000569.eurprd02.prod.outlook.com
 (2603:10a6:20b:486:cafe::ae) by AS9PR06CA0596.outlook.office365.com
 (2603:10a6:20b:486::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF00000569.mail.protection.outlook.com (10.167.242.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:39:57 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:33 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:13 +0100
Subject: [PATCH v3 08/12] iio: adc: stm32-mdf: add dma buffered acquisition
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-8-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS0EPF00000569:EE_|VI1PR10MB3504:EE_
X-MS-Office365-Filtering-Correlation-Id: d20c901c-751b-4ca6-be4e-08df5ad23ef7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|7416014|1800799024|376014|82310400026|18002099003|22082099003|921020|261021123027099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: si/TnLcPBVfifSElOpKXK4Cmtd8AbQCFCj0QaYEm5qsAEwtLvSrSbF1TeF5uMAFHyQf8R5vopxywCjOr4f895uHbBuzpnjLHDqILpys01BuiknjQDiFpNls15lhWfbGajpfRSyOw1PhtjHSAFy+JV9/v4qFRvx96nL7lNi6dtHMt+P4PbXalXlN5N931DFBcOI6XJ1Ne8IjTyrL2VJvi8q1veerKL5KkUO6xjzRoWaLIxDlnz1fc0cFMmgYcwCaPG8nmOf9vAf2xhHrWSIe6EF9mYH4rOZ7iHRec874qDnLOp2maOxejPQzNDrLGdezU3v6cZU9/8cMP5g2Q30DTKRjgxXD5SL9mPfrgRiFPkaosp0eYI2K6XGxyojQ9IoyJWNtbUxNMslwLRnt3iIHxoGnM9EWCU5kIxq7/oRr5nKQrsukNvnOv5GwLRDz3EkPUbbdQaoH12TQLfjOy+Th5EHHngCaU4neD/vpJOFXLLZgFsaF9ERKY/vf4XkUE8Pk4Rsb0ujq8ULS5mOC/CXoVZ4xcIdiJoOefaCE6Zbw3Eh2ra+UMcUlK1mwZH8aYzv3FHWRDdPBn/Jx1xH++KOXs1ehuT4QUQu7xnkni8AlJskSt6QA/3EiGPSNftpYq2L4aO96q5A4o0AOPj7JlVQFN0275YYzHE3AVtzuMlKd3h9M6dXRQkxAPohaEtQ8Dw3oYPrvOf2fpzKR7uDAiAmK2HBs12c2YliFDyAtrxaN5is+hlrpKL1kNHaKVhvdU0+SE
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(7416014)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(921020)(261021123027099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QnyNK9PrIPtO+g1GCYXq0dNVjGfGwlb0nllL2j8nbKc0RgtvX/964HUJW6s29/4lfGFbIF4YAEGHLXdAJjKDQfItN/KK4hfbEKs+zNHrTs7IB4myrNeTyL0KytThiZ/XleFKTY03ZdnaZaaZlhoPYgoo4tdWLJlOk+ogfI8Xbly3zM/dQKzvmSAMX8HwlkLmip7X4A0vH7C6HaGfpN5+rZlNBTjIzNbttb0CXePQ7E+VdekISqzi7w9AUDe6iB0P7KR6ik9Nd0dXRwb7BVs18ooSSCL2ah3HezypriOLxd18T4Fpg4lqakZ1VKrsDC+X+oiMEtlTKcUWQLqSXYDPHrvNMOLO1mKYcNfLcEWTHTcB8ZoDTZnOkQ0Tjc/p1hSpjDaG/Qv+37WWWE5Y4xAptgpiS2+Q2VJWPrecsixtNwES0jwP8YuqA+n59lxyCsXD
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:35.5399 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d20c901c-751b-4ca6-be4e-08df5ad23ef7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF00000569.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3504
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

Add optional cyclic DMA acquisition with buffer enable and disable
operations. Push completed DMA scans to the IIO buffer or deliver periods
to a registered consumer callback.

Add the buffer watermark callback to size a cyclic DMA buffer with two
periods. Limit the requested watermark to the available buffer capacity
and reject invalid scan sizes.

Set up analog IIO buffers when DMA is available, retaining direct-only
operation without DMA. Keep internal TRGO triggering for synchronized
and interleaved acquisition.

Stop active buffers during system suspend and restore their configuration
and acquisition on resume. External timer trigger support follows in a
separate commit.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/Kconfig         |   2 +
 drivers/iio/adc/stm32-mdf-adc.c | 370 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 367 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index a1a3d9abd097..d01fbf48c635 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1759,6 +1759,8 @@ config STM32_MDF_ADC
 	select STM32_MDF_CORE
 	select IIO_BUFFER
 	select IIO_BUFFER_HW_CONSUMER
+	select IIO_KFIFO_BUF
+	select IIO_TRIGGER
 	select IIO_BACKEND
 	help
 	  Select this option to support sigma-delta ADCs connected to the
diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
index 75da6742e705..ef672e0d797b 100644
--- a/drivers/iio/adc/stm32-mdf-adc.c
+++ b/drivers/iio/adc/stm32-mdf-adc.c
@@ -18,9 +18,8 @@
 #include <linux/iio/backend.h>
 #include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/kfifo_buf.h>
 #include <linux/iio/sysfs.h>
-#include <linux/iio/trigger_consumer.h>
-#include <linux/iio/triggered_buffer.h>
 #include <linux/int_log.h>
 #include <linux/interrupt.h>
 #include <linux/jiffies.h>
@@ -105,6 +104,7 @@ struct stm32_mdf_adc_chan {
  * @rsflt_bypass: reshape filter bypass flag
  * @synced: synchronous flag
  * @trgo: TRGO trigger flag
+ * @resume_trgo: issue TRGO after all filters have resumed
  * @interleaved: interleave flag
  */
 struct stm32_mdf_adc {
@@ -141,6 +141,7 @@ struct stm32_mdf_adc {
 	bool rsflt_bypass;
 	bool synced;
 	bool trgo;
+	bool resume_trgo;
 	bool interleaved;
 };
 
@@ -799,7 +800,7 @@ static int stm32_mdf_adc_start_conv(struct iio_dev *indio_dev)
 	if (ret < 0)
 		goto stop_filter;
 
-	if (adc->trgo) {
+	if (adc->trgo && !adc->resume_trgo) {
 		ret = stm32_mdf_core_trigger(adc->mdf);
 		if (ret < 0)
 			goto stop_filter;
@@ -823,6 +824,250 @@ static void stm32_mdf_adc_stop_conv(struct iio_dev *indio_dev)
 	stm32_mdf_sitf_stop(adc->sitf);
 }
 
+static unsigned int stm32_mdf_adc_dma_residue(struct stm32_mdf_adc *adc)
+{
+	struct dma_tx_state state;
+	enum dma_status status;
+
+	status = dmaengine_tx_status(adc->dma_chan, adc->dma_chan->cookie, &state);
+	if (status == DMA_IN_PROGRESS) {
+		/* Residue is size in bytes from end of buffer */
+		unsigned int i = adc->buf_sz - state.residue;
+		unsigned int size;
+
+		/* Return available bytes */
+		if (i >= adc->bufi)
+			size = i - adc->bufi;
+		else
+			size = adc->buf_sz + i - adc->bufi;
+
+		return size;
+	}
+
+	return 0;
+}
+
+static void stm32_mdf_adc_dma_buffer_done(void *data)
+{
+	struct iio_dev *indio_dev = data;
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int available = stm32_mdf_adc_dma_residue(adc);
+	size_t old_pos;
+
+	dev_dbg(&indio_dev->dev, "pos = %d, available = %d\n", adc->bufi, available);
+	old_pos = adc->bufi;
+
+	while (available >= indio_dev->scan_bytes) {
+		s32 *buffer = (s32 *)&adc->rx_buf[adc->bufi];
+
+		adc->bufi += indio_dev->scan_bytes;
+		if (adc->bufi >= adc->buf_sz) {
+			if (adc->cb)
+				adc->cb(&adc->rx_buf[old_pos], adc->buf_sz - old_pos, adc->cb_priv);
+			adc->bufi = 0;
+			old_pos = 0;
+		}
+		if (adc->dev_data->type == STM32_MDF_IIO)
+			iio_push_to_buffers(indio_dev, buffer);
+		available -= indio_dev->scan_bytes;
+	}
+	if (adc->cb && adc->bufi != old_pos)
+		adc->cb(&adc->rx_buf[old_pos], adc->bufi - old_pos, adc->cb_priv);
+}
+
+static int stm32_mdf_adc_dma_start(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct dma_slave_config config = {
+		.src_addr = (dma_addr_t)adc->phys_addr + MDF_DFLTDR_REG,
+		.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES,
+	};
+	struct dma_async_tx_descriptor *desc;
+	int ret;
+
+	if (!adc->dma_chan)
+		return -EINVAL;
+
+	if (!indio_dev->scan_bytes || !adc->buf_sz || (adc->buf_sz / 2) % indio_dev->scan_bytes)
+		return -EINVAL;
+
+	dev_dbg(&indio_dev->dev, "size=%d watermark=%d\n", adc->buf_sz, adc->buf_sz / 2);
+
+	ret = dmaengine_slave_config(adc->dma_chan, &config);
+	if (ret)
+		return ret;
+
+	/* Prepare a DMA cyclic transaction */
+	desc = dmaengine_prep_dma_cyclic(adc->dma_chan, adc->dma_buf, adc->buf_sz, adc->buf_sz / 2,
+					 DMA_DEV_TO_MEM, DMA_PREP_INTERRUPT);
+	if (!desc)
+		return -EBUSY;
+
+	desc->callback = stm32_mdf_adc_dma_buffer_done;
+	desc->callback_param = indio_dev;
+
+	ret = dma_submit_error(dmaengine_submit(desc));
+	if (ret)
+		goto err_stop_dma;
+
+	/* Issue pending DMA requests */
+	dma_async_issue_pending(adc->dma_chan);
+
+	/* Enable regular DMA transfer*/
+	ret = regmap_set_bits(adc->regmap, MDF_DFLTCR_REG, MDF_DFLTCR_DMAEN);
+	if (ret < 0)
+		goto err_stop_dma;
+
+	return 0;
+
+err_stop_dma:
+	dmaengine_terminate_sync(adc->dma_chan);
+
+	return ret;
+}
+
+static void stm32_mdf_adc_dma_stop(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+
+	if (!adc->dma_chan)
+		return;
+
+	regmap_clear_bits(adc->regmap, MDF_DFLTCR_REG, MDF_DFLTCR_DMAEN);
+
+	dmaengine_terminate_sync(adc->dma_chan);
+}
+
+static int stm32_mdf_adc_postenable(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int i = 0;
+	int ret;
+
+	/* Reset adc buffer index */
+	adc->bufi = 0;
+
+	while (i < indio_dev->num_channels && adc->channels[i].backend) {
+		ret = iio_backend_enable(adc->channels[i].backend);
+		if (ret < 0) {
+			while (i > 0)
+				iio_backend_disable(adc->channels[--i].backend);
+
+			return ret;
+		}
+		i++;
+	}
+
+	ret = stm32_mdf_adc_start_mdf(indio_dev);
+	if (ret < 0)
+		goto err_start;
+
+	ret = stm32_mdf_adc_filter_set_mode(adc, true);
+	if (ret)
+		goto err_dma;
+
+	ret = regmap_write(adc->regmap, MDF_DFLTISR_REG,
+			   MDF_DFLTISR_DOVRF_MASK | MDF_DFLTISR_SATF_MASK);
+	if (ret)
+		goto err_dma;
+
+	ret = regmap_set_bits(adc->regmap, MDF_DFLTIER_REG,
+			      MDF_DFLTIER_DOVRIE_MASK | MDF_DFLTIER_SATIE_MASK);
+	if (ret)
+		goto err_irq;
+
+	ret = stm32_mdf_adc_dma_start(indio_dev);
+	if (ret) {
+		dev_err(&indio_dev->dev, "Can't start DMA\n");
+		goto err_irq;
+	}
+
+	ret = stm32_mdf_adc_start_conv(indio_dev);
+	if (ret) {
+		dev_err(&indio_dev->dev, "Can't start conversion\n");
+		goto err_conv;
+	}
+
+	return 0;
+
+err_conv:
+	stm32_mdf_adc_dma_stop(indio_dev);
+err_irq:
+	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG,
+			  MDF_DFLTIER_DOVRIE_MASK | MDF_DFLTIER_SATIE_MASK);
+err_dma:
+	stm32_mdf_adc_stop_mdf(indio_dev);
+err_start:
+	i = 0;
+	while (i < indio_dev->num_channels && adc->channels[i].backend) {
+		iio_backend_disable(adc->channels[i].backend);
+		i++;
+	}
+
+	return ret;
+}
+
+static int stm32_mdf_adc_predisable(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int i = 0;
+
+	stm32_mdf_adc_stop_conv(indio_dev);
+
+	stm32_mdf_adc_dma_stop(indio_dev);
+
+	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG,
+			  MDF_DFLTIER_DOVRIE_MASK | MDF_DFLTIER_SATIE_MASK);
+
+	stm32_mdf_adc_stop_mdf(indio_dev);
+
+	while (i < indio_dev->num_channels && adc->channels[i].backend) {
+		iio_backend_disable(adc->channels[i].backend);
+		i++;
+	}
+
+	return 0;
+}
+
+static const struct iio_buffer_setup_ops stm32_mdf_buffer_setup_ops = {
+	.postenable = &stm32_mdf_adc_postenable,
+	.predisable = &stm32_mdf_adc_predisable,
+};
+
+static void stm32_mdf_dma_release(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+
+	if (adc && adc->dma_chan) {
+		dma_free_coherent(adc->dma_chan->device->dev, MDF_DMA_BUFFER_SIZE, adc->rx_buf,
+				  adc->dma_buf);
+		dma_release_channel(adc->dma_chan);
+	}
+}
+
+static int stm32_mdf_dma_request(struct device *dev, struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct dma_chan *dma_chan;
+
+	dma_chan = dma_request_chan(dev, "rx");
+	if (IS_ERR(dma_chan))
+		return PTR_ERR(dma_chan) ? PTR_ERR(dma_chan) : -ENODEV;
+	adc->dma_chan = dma_chan;
+
+	adc->rx_buf = dma_alloc_coherent(adc->dma_chan->device->dev, MDF_DMA_BUFFER_SIZE,
+					 &adc->dma_buf, GFP_KERNEL);
+	if (!adc->rx_buf) {
+		dma_release_channel(adc->dma_chan);
+		return -ENOMEM;
+	}
+
+	indio_dev->modes |= INDIO_BUFFER_SOFTWARE;
+	indio_dev->setup_ops = &stm32_mdf_buffer_setup_ops;
+
+	return 0;
+}
+
 static int stm32_mdf_channel_parse_properties(struct iio_dev *indio_dev, struct fwnode_handle *node,
 					      struct iio_chan_spec *ch)
 {
@@ -934,6 +1179,27 @@ static int stm32_mdf_adc_chan_init(struct iio_dev *indio_dev, struct iio_chan_sp
 	return chan_idx;
 }
 
+static int stm32_mdf_set_watermark(struct iio_dev *indio_dev, unsigned int val)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	unsigned int scan_bytes = indio_dev->scan_bytes;
+	unsigned int watermark;
+
+	/*
+	 * DMA cyclic transfers are used, buffer is split into two periods.
+	 * There should be :
+	 * - always one buffer (period) DMA is working on
+	 * - one buffer (period) driver pushed to ASoC side.
+	 */
+	if (!val || !scan_bytes || scan_bytes > MDF_DMA_BUFFER_SIZE / 2)
+		return -EINVAL;
+
+	watermark = min(val, MDF_DMA_BUFFER_SIZE / (2 * scan_bytes));
+	adc->buf_sz = 2 * watermark * scan_bytes;
+
+	return 0;
+}
+
 static int stm32_mdf_adc_single_conv(struct iio_dev *indio_dev,
 				     const struct iio_chan_spec *chan, int *res)
 {
@@ -1129,6 +1395,7 @@ static int stm32_mdf_adc_read_label(struct iio_dev *indio_dev, const struct iio_
 }
 
 static const struct iio_info stm32_mdf_info_adc = {
+	.hwfifo_set_watermark = stm32_mdf_set_watermark,
 	.write_raw = stm32_mdf_adc_write_raw,
 	.read_raw = stm32_mdf_adc_read_raw,
 	.read_label = stm32_mdf_adc_read_label,
@@ -1234,6 +1501,37 @@ static int stm32_mdf_adc_init(struct device *dev, struct iio_dev *indio_dev)
 
 	init_completion(&adc->completion);
 
+	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
+		return 0;
+
+	if (num_ch > 1) {
+		unsigned long *scan_masks;
+
+		/* DMA always delivers the full interleaved scan. */
+		scan_masks = devm_kcalloc(dev, 2, sizeof(*scan_masks), GFP_KERNEL);
+		if (!scan_masks)
+			return -ENOMEM;
+
+		scan_masks[0] = GENMASK(num_ch - 1, 0);
+		indio_dev->available_scan_masks = scan_masks;
+	}
+
+	/* Optionally request DMA */
+	ret = stm32_mdf_dma_request(dev, indio_dev);
+	if (ret) {
+		if (ret != -ENODEV)
+			return dev_err_probe(dev, ret, "DMA channel request failed with\n");
+
+		dev_dbg(dev, "No DMA support\n");
+		return 0;
+	}
+
+	ret = devm_iio_kfifo_buffer_setup(dev, indio_dev, &stm32_mdf_buffer_setup_ops);
+	if (ret) {
+		stm32_mdf_dma_release(indio_dev);
+		return dev_err_probe(dev, ret, "Buffer setup failed\n");
+	}
+
 	return 0;
 }
 
@@ -1473,8 +1771,10 @@ static int stm32_mdf_adc_probe(struct platform_device *pdev)
 
 	if (!MDF_IS_INTERLEAVED_FILT_NOT_0(adc)) {
 		ret = iio_device_register(iio);
-		if (ret)
-			return dev_err_probe(dev, ret, "Failed to register IIO device: %d\n", ret);
+		if (ret < 0) {
+			dev_err_probe(dev, ret, "Failed to register IIO device: %d\n", ret);
+			goto err_cleanup;
+		}
 	}
 
 	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc)) {
@@ -1483,6 +1783,11 @@ static int stm32_mdf_adc_probe(struct platform_device *pdev)
 	}
 
 	return 0;
+
+err_cleanup:
+	stm32_mdf_dma_release(iio);
+
+	return ret;
 }
 
 static void stm32_mdf_adc_remove(struct platform_device *pdev)
@@ -1492,6 +1797,7 @@ static void stm32_mdf_adc_remove(struct platform_device *pdev)
 
 	if (!MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
 		iio_device_unregister(indio_dev);
+	stm32_mdf_dma_release(indio_dev);
 
 	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc)) {
 		guard(mutex)(&stm32_mdf_filter_lock);
@@ -1499,10 +1805,64 @@ static void stm32_mdf_adc_remove(struct platform_device *pdev)
 	}
 }
 
+static int stm32_mdf_adc_suspend(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int ret = 0;
+
+	if (iio_buffer_enabled(indio_dev))
+		ret = stm32_mdf_adc_predisable(indio_dev);
+
+	regcache_cache_only(adc->regmap, true);
+	regcache_mark_dirty(adc->regmap);
+
+	return ret;
+}
+
+static int stm32_mdf_adc_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int ret;
+
+	regcache_cache_only(adc->regmap, false);
+	ret = regcache_sync(adc->regmap);
+
+	if (!ret && iio_buffer_enabled(indio_dev)) {
+		/* Issue TRGO once all filters have resumed and are armed */
+		adc->resume_trgo = true;
+		ret = stm32_mdf_adc_postenable(indio_dev);
+		if (ret)
+			adc->resume_trgo = false;
+	}
+
+	return ret;
+}
+
+static void stm32_mdf_adc_complete(struct device *dev)
+{
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+
+	if (!adc->resume_trgo)
+		return;
+
+	adc->resume_trgo = false;
+	if (adc->trgo && stm32_mdf_core_trigger(adc->mdf))
+		dev_err(dev, "Failed to trigger resumed acquisition\n");
+}
+
+static const struct dev_pm_ops stm32_mdf_adc_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(stm32_mdf_adc_suspend, stm32_mdf_adc_resume)
+	.complete = pm_sleep_ptr(stm32_mdf_adc_complete),
+};
+
 static struct platform_driver stm32_mdf_adc_driver = {
 	.driver = {
 		.name = "stm32-mdf-adc",
 		.of_match_table = stm32_mdf_adc_match,
+		.pm = pm_sleep_ptr(&stm32_mdf_adc_pm_ops),
 	},
 	.probe = stm32_mdf_adc_probe,
 	.remove = stm32_mdf_adc_remove,

-- 
2.43.0

