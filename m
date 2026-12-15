Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF152606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dKPBOPth
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2004911215A;
	Tue, 15 Dec 2026 17:39:19 +0000 (UTC)
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazon11013027.outbound.protection.outlook.com
 [52.101.83.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D58E310FE7D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sOCkkoDtqfd57zhd/A9ypfSG8srugrGbRfvjxvTEOlHFC+dqeGXVe+kdCU5QM1GjRU4Kb+2rxrr3LM4LQcTDb8qdOJyQ8/AfZOtDUXn6ks3LpB5vi1Fim1cDxaVJ1RUqhUHTcFboTSBk6QLn442GjXoz1lfIa5NJqca8OY161ZbsImPjVZDck/fAOEDuM+aI7GUH2/ndPoi5GIKfh3qqQ89zoGb5BsQNkEWxwUbizv9yTSMu1qAlSkD5QN8h01vJ8OFTDEfjiDqxZ9mcEo1wEhGaGqVLphKb1tZwMQQjlGFaC+a23tczi1EZkSLA+NjuDdmk8HNVTPkeVoAS6rSQJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vLws65/ndl9+6k1mfAuRNzfWE7GflvozoUZMXmyrqHI=;
 b=VVeSjQE90Wo6L9oEGUrh60SIUt9MA0iD/OQvuOV+xK/SSZYAIFVrABS/NTBxPVZiiOIUOEYjhzezHk9QvLWpDQtMConbsE5EA3T7xMvyMqil1TBdYCLciVq7vyMBShGrlmnyjD9/p1yGsXyeZ5unrSTRwpMZUXxSHmZFa4qVZG8jky2okhj+vjyTFERBqyheBEH/8V8J0q4N9Dk7VgSDD8PlBNqRN0UG3qXhFmzztdbigrSOI0LvUbRTqsf3nQY0OoFZBUrK/QAGGiBVkaqq7wjZ3z/Wy36hNKxjJRsHlBb/K8CfFI8nIFPYsryXEove6CPNYGGw5GVedCEIrDUCwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vLws65/ndl9+6k1mfAuRNzfWE7GflvozoUZMXmyrqHI=;
 b=dKPBOPth9f4qxns8eWOeLuk/oSD5pDhVwijYhUH+A9kV4wmqdUofJRI6pB03eVOjvWSNjKS0TIBXC/zU+UAXJePHj3UEIkVjp1WKJEn8TZ6c+t9uI0/V740bAH8CS0A1kKMxdW0HY3jg6YJpQbSDR0d3HS0Od9wfOqgmRnMOq6FT88vrAY9izV2azDRt4xwjss/E/xWzuqliLUbGPNGYZVOC/UdPNfTwT0rn1zrPQMKAAaXWlfohaJt8arv1vFWl8fAuzl8jWNiblwvFW26vg7KQT61Qou5tnqmpK/rTv2iTL5XfZUBoVyzmJvFBm4u5eptcUnnMOeBXlfZkdV6nEA==
Received: from DU2PR04CA0224.eurprd04.prod.outlook.com (2603:10a6:10:2b1::19)
 by GVXPR10MB5863.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:7::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Tue, 15 Dec
 2026 17:38:36 +0000
Received: from DU2PEPF00028CFF.eurprd03.prod.outlook.com
 (2603:10a6:10:2b1:cafe::61) by DU2PR04CA0224.outlook.office365.com
 (2603:10a6:10:2b1::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028CFF.mail.protection.outlook.com (10.167.242.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:40:08 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:34 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:14 +0100
Subject: [PATCH v3 09/12] iio: adc: stm32-mdf: add external timer trigger
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-9-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFF:EE_|GVXPR10MB5863:EE_
X-MS-Office365-Filtering-Correlation-Id: f525790e-6918-47b7-067b-08df5ad23efc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|7416014|36860700016|1800799024|11063799006|6133799003|261009223027099003|921020|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: TIdg303pT4WScwxXFeq2haXzv1TH9yk+U+p+no6wPP/D9SrcNBmWCHG1/WFDK27Wov+hwyRJPVb0+ncgZ5Sv4szIJPQbir64UJjWuMIgN8tZ7Gm4AcQv6rTPFdV3WSso1OPoVL0jFV1+x/wUQazX7yqyb1JxNrTsr27x2Dzne8czQh7qPGmmzwVJx+xAIQ+xPCq410RSqRPwiLViVNsBunZjq0eHjMrwct33Js4Ag3RnWGlvwzL5nw4e8MwW1TqGhdfiXvtS52VNyluF2diyOGCmM52cG2IXSoKI8OhkCIFHFghgJTdp+N7RfQRw6OasJ/i8WrTauBCr2vQETNMypzHEJtO3XWhe5R0ytg8wk/vwKeBuNF8Htv+npt0j8ELmQmUOH2Cg6hVc52m0jtgOX3hD5dm1ZobTVoGcogP5kl8tiSEi6onpHArPkLXm7/d7uRJPC6JUiJ7txtt/gypP8Mm732sBJnQfj+EcYggwlr7kxbkvbwBgMtdZXbWGfDivyjPsyk9QEs3VBgyfDLHp8z/awf7jmwp8FfIMSz+CUkUDEJVXOMWYFJaEf2lJ2iT1sqsPSwhR+JbI5eVcyVBb3G7YdmqqdaQFzjAbqSqEkV1TjyMlxQNMyYxBygN8IUbEkM0iUuJQmn5oTecVrAkZzL2wi6SAkJMBNbQBjM/C3rxtYG5rUKhpoEkUbDw94q/KlrEsCUvK79sJaSV4FNL93M9K5nJHZ9//uT+r0cRYcaMqvULx8N4YP49d1XsayPzI
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WsmAXNzFtCXDJZFvhry1ales9favRaniqiJ9f9EQWFlYUAMR5DcQBF6SCWBi31W3ybAIyZ5wd/yZmcIHpgGUh5vw+Qwr1No4Ld2wRzXvzXJqhUNeZNRtjFRp5lu+OuqIowqPmqpBgBEcZRONaON7PJNIKuNZh7/5G7J89HPsjy3oO3EEN2weaHJSXdaDipicwQywjQj4KXSdhZJ9ou7smRpXxFEhN0PIOu71pg4dWa3mtns2e020j0iBMkX+2GtrGslMHxJy5JUf45IIvGaGt/tkHK8pbucr+7t6GfQDST9Wo/0YRHkD7D9RaSm0jVhdjBzb4SqXB+bOrmkIRTAOEc6hQYHKFQMJyFvKgOqXOBd5re/B8OT8HIB81KW/1+Fd0p9zJHfdW7HRrmS189tapPnTVNN8FhyQL8wCylmOsXc12Vww4G9l0SsW/hRITNPX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:35.5242 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f525790e-6918-47b7-067b-08df5ad23efc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFF.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB5863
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

Introduce the STM32 timer and low-power timer trigger source definitions
and lookup table. Add the IIO trigger validation hook and filter trigger
source and polarity programming.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/stm32-mdf-adc.c | 142 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 134 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
index ef672e0d797b..5add4ae8edf2 100644
--- a/drivers/iio/adc/stm32-mdf-adc.c
+++ b/drivers/iio/adc/stm32-mdf-adc.c
@@ -20,6 +20,9 @@
 #include <linux/iio/iio.h>
 #include <linux/iio/kfifo_buf.h>
 #include <linux/iio/sysfs.h>
+#include <linux/iio/timer/stm32-lptim-trigger.h>
+#include <linux/iio/timer/stm32-timer-trigger.h>
+#include <linux/iio/trigger.h>
 #include <linux/int_log.h>
 #include <linux/interrupt.h>
 #include <linux/jiffies.h>
@@ -181,6 +184,43 @@ enum stm32_trig_type {
 	STM32_MDF_TRGSRC_NB,
 };
 
+enum stm32_trig_sens {
+	STM32_MDF_TRGSENS_RISING_EDGE,
+	STM32_MDF_TRGSENS_FALLING_EDGE,
+};
+
+enum stm32_trig_src {
+	STM32_MDF_TRGSRC_TIM1_TRGO2 = 0x2,
+	STM32_MDF_TRGSRC_TIM8_TRGO2,
+	STM32_MDF_TRGSRC_TIM20_TRGO2,
+	STM32_MDF_TRGSRC_TIM16_OC1,
+	STM32_MDF_TRGSRC_TIM6_TRGO,
+	STM32_MDF_TRGSRC_TIM7_TRGO,
+	STM32_MDF_TRGSRC_EXTI11,
+	STM32_MDF_TRGSRC_EXTI15,
+	STM32_MDF_TRGSRC_LPTIM1_CH1,
+	STM32_MDF_TRGSRC_LPTIM2_CH1,
+	STM32_MDF_TRGSRC_LPTIM3_CH1,
+};
+
+struct stm32_mdf_ext_trig_src {
+	const char *name;
+	unsigned int trgsrc;
+};
+
+static const struct stm32_mdf_ext_trig_src stm32_mdf_trigs[] = {
+	{ TIM1_TRGO2, STM32_MDF_TRGSRC_TIM1_TRGO2 },
+	{ TIM8_TRGO2, STM32_MDF_TRGSRC_TIM8_TRGO2 },
+	{ TIM20_TRGO2, STM32_MDF_TRGSRC_TIM20_TRGO2 },
+	{ TIM16_OC1, STM32_MDF_TRGSRC_TIM16_OC1 },
+	{ TIM6_TRGO, STM32_MDF_TRGSRC_TIM6_TRGO },
+	{ TIM7_TRGO, STM32_MDF_TRGSRC_TIM7_TRGO },
+	{ LPTIM1_CH1, STM32_MDF_TRGSRC_LPTIM1_CH1 },
+	{ LPTIM2_CH1, STM32_MDF_TRGSRC_LPTIM2_CH1 },
+	{ LPTIM3_CH1, STM32_MDF_TRGSRC_LPTIM3_CH1 },
+	{},
+};
+
 static const unsigned int stm32_mdf_hpf_cutoff_ratio[] = {
 	625, 1250, 2500, 9500
 };
@@ -408,9 +448,84 @@ static void stm32_mdf_adc_stop_filter(struct stm32_mdf_adc *adc)
 			stm32_mdf_adc_stop_filter(adc_inter);
 }
 
+static int stm32_mdf_adc_get_trig(struct iio_dev *indio_dev, struct iio_trigger *trig)
+{
+	int i;
+
+	/* lookup triggers registered by stm32 timer trigger driver */
+	for (i = 0; stm32_mdf_trigs[i].name; i++) {
+		/**
+		 * Checking both stm32 timer trigger type and trig name should be safe against
+		 * arbitrary trigger names.
+		 */
+		if ((is_stm32_timer_trigger(trig) || is_stm32_lptim_trigger(trig)) &&
+		    !strcmp(stm32_mdf_trigs[i].name, trig->name)) {
+			dev_dbg(&indio_dev->dev, "Trigger [%d] found\n", i);
+			return stm32_mdf_trigs[i].trgsrc;
+		}
+	}
+
+	return -EINVAL;
+}
+
+static int stm32_mdf_adc_validate_trigger(struct iio_dev *indio_dev, struct iio_trigger *trig)
+{
+	int ret;
+
+	ret = stm32_mdf_adc_get_trig(indio_dev, trig);
+	return ret < 0 ? ret : 0;
+}
+
+static int stm32_mdf_adc_filter_write_trig(struct stm32_mdf_adc *adc, u32 val)
+{
+	return regmap_update_bits(adc->regmap, MDF_DFLTCR_REG,
+				  MDF_DFLTCR_TRGSRC_MASK | MDF_DFLTCR_TRGSENS, val);
+}
+
+static int stm32_mdf_adc_filter_set_trig(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev), *adc_inter;
+	struct iio_trigger *trig = indio_dev->trig;
+	u32 trgsrc = STM32_MDF_TRGSRC_TRGO;
+	u32 val;
+	int ret;
+
+	if (trig) {
+		ret = stm32_mdf_adc_get_trig(indio_dev, trig);
+		if (ret < 0)
+			return ret;
+		trgsrc = ret;
+	}
+
+	dev_dbg(adc->dev, "Set trigger source [%d] on filter [%d]\n", trgsrc, adc->fl_id);
+	val = FIELD_PREP(MDF_DFLTCR_TRGSRC_MASK, trgsrc) |
+	      FIELD_PREP(MDF_DFLTCR_TRGSENS, STM32_MDF_TRGSENS_RISING_EDGE);
+
+	if (MDF_IS_FILTER0(adc))
+		list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry) {
+			ret = stm32_mdf_adc_filter_write_trig(adc_inter, val);
+			if (ret)
+				return ret;
+		}
+
+	return stm32_mdf_adc_filter_write_trig(adc, val);
+}
+
+static void stm32_mdf_adc_filter_clear_trig(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev), *adc_inter;
+
+	stm32_mdf_adc_filter_write_trig(adc, 0);
+	if (MDF_IS_FILTER0(adc))
+		list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry)
+			stm32_mdf_adc_filter_write_trig(adc_inter, 0);
+}
+
 static int stm32_mdf_adc_filter_set_mode(struct stm32_mdf_adc *adc, bool cont)
 {
 	struct stm32_mdf_adc *adc_inter;
+	struct iio_dev *indio_dev = dev_get_drvdata(adc->dev);
+	struct iio_trigger *trig = indio_dev->trig;
 	u32 mode;
 	int ret;
 
@@ -422,7 +537,7 @@ static int stm32_mdf_adc_filter_set_mode(struct stm32_mdf_adc *adc, bool cont)
 		}
 	}
 
-	if (adc->synced || MDF_IS_INTERLEAVED_FILT(adc)) {
+	if (adc->synced || MDF_IS_INTERLEAVED_FILT(adc) || trig) {
 		if (cont)
 			mode = STM32_MDF_ACQ_MODE_SYNC_CONT;
 		else
@@ -787,7 +902,7 @@ static void stm32_mdf_adc_stop_mdf(struct iio_dev *indio_dev)
 	clk_disable_unprepare(adc->sitf->sck);
 }
 
-static int stm32_mdf_adc_start_conv(struct iio_dev *indio_dev)
+static int stm32_mdf_adc_start_conv(struct iio_dev *indio_dev, bool external_trigger)
 {
 	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
 	int ret;
@@ -800,7 +915,7 @@ static int stm32_mdf_adc_start_conv(struct iio_dev *indio_dev)
 	if (ret < 0)
 		goto stop_filter;
 
-	if (adc->trgo && !adc->resume_trgo) {
+	if (!external_trigger && adc->trgo && !adc->resume_trgo) {
 		ret = stm32_mdf_core_trigger(adc->mdf);
 		if (ret < 0)
 			goto stop_filter;
@@ -982,15 +1097,20 @@ static int stm32_mdf_adc_postenable(struct iio_dev *indio_dev)
 		goto err_irq;
 	}
 
-	ret = stm32_mdf_adc_start_conv(indio_dev);
+	ret = stm32_mdf_adc_filter_set_trig(indio_dev);
+	if (ret < 0)
+		goto err_trig;
+
+	ret = stm32_mdf_adc_start_conv(indio_dev, !!indio_dev->trig);
 	if (ret) {
 		dev_err(&indio_dev->dev, "Can't start conversion\n");
-		goto err_conv;
+		goto err_trig;
 	}
 
 	return 0;
 
-err_conv:
+err_trig:
+	stm32_mdf_adc_filter_clear_trig(indio_dev);
 	stm32_mdf_adc_dma_stop(indio_dev);
 err_irq:
 	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG,
@@ -1014,6 +1134,8 @@ static int stm32_mdf_adc_predisable(struct iio_dev *indio_dev)
 
 	stm32_mdf_adc_stop_conv(indio_dev);
 
+	stm32_mdf_adc_filter_clear_trig(indio_dev);
+
 	stm32_mdf_adc_dma_stop(indio_dev);
 
 	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG,
@@ -1225,7 +1347,7 @@ static int stm32_mdf_adc_single_conv(struct iio_dev *indio_dev,
 	/* Force trgo as a workaround for STM32_MDF_ACQ_MODE_ASYNC_SINGLE_SHOT mode */
 	adc->trgo = true;
 
-	ret = stm32_mdf_adc_start_conv(indio_dev);
+	ret = stm32_mdf_adc_start_conv(indio_dev, false);
 	if (ret < 0) {
 		regmap_update_bits(adc->regmap, MDF_DFLTIER_REG, MDF_DFLTIER_FTHIE_MASK, 0);
 		goto err_conv;
@@ -1399,6 +1521,7 @@ static const struct iio_info stm32_mdf_info_adc = {
 	.write_raw = stm32_mdf_adc_write_raw,
 	.read_raw = stm32_mdf_adc_read_raw,
 	.read_label = stm32_mdf_adc_read_label,
+	.validate_trigger = stm32_mdf_adc_validate_trigger,
 };
 
 static irqreturn_t stm32_mdf_irq(int irq, void *arg)
@@ -1532,6 +1655,9 @@ static int stm32_mdf_adc_init(struct device *dev, struct iio_dev *indio_dev)
 		return dev_err_probe(dev, ret, "Buffer setup failed\n");
 	}
 
+	/* lptimer/timer hardware triggers */
+	indio_dev->modes |= INDIO_HARDWARE_TRIGGERED;
+
 	return 0;
 }
 
@@ -1849,7 +1975,7 @@ static void stm32_mdf_adc_complete(struct device *dev)
 		return;
 
 	adc->resume_trgo = false;
-	if (adc->trgo && stm32_mdf_core_trigger(adc->mdf))
+	if (adc->trgo && !indio_dev->trig && stm32_mdf_core_trigger(adc->mdf))
 		dev_err(dev, "Failed to trigger resumed acquisition\n");
 }
 

-- 
2.43.0

