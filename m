Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D876D606A691
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ubuz7Ran
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF68011213A;
	Tue, 15 Dec 2026 17:38:51 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011071.outbound.protection.outlook.com [52.101.65.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91A5B112144
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b/2sdmJk6bZAzGlh8nlVjOrgtcQfz+sE2ryyBwNCXFurG59hl0Qwd3CFRmbh5t/cOiGkaLq8/UZ2ts83f0alweA3oBJTgtBRb30e+Excdo6jbNTfbZp5F3RvrChB5d94QS9UCf5O/5RnrZs43ZvKbW2Epc9iysSb+sDTBUvsxz5eXtBMH8zxsvF80PHFxqxBIkhZrEJ2yic3udb2BFG3RvjMJfKAqu4nfPmBoQjIIMUuKvjPxTUi59cRx0AGhU/rqH60/SDa5J4QZSS7yFisswoM1Jk/aCx0RER/+31xO36FIbJW7cGCBgKam2IkJWusc1LzOTZRo6+tcJBzLNoIhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0VxH3jO2u2zR29HhXDZiBGljV9FH9jHBMxEoarkfQwU=;
 b=LtusU+OyFS7vKAHk5j+mxK994xN4GotaHlF6eEwPvCBhXhf/5CgInaElu9BEv/zy3sQ408P7RSvVimBgxRfOvdHQsf5V0yIuwmT3F7w3XzKvakiZgVi98Ia6SoYQu/IAHcj1bIWsUhOOR98M/CvMpxnipz9j7znV1Inld/LfGbuEdBkhWKvPnqQIhgn0TxnhiuaT1MDX3lVeH1L9huON4a3c/HOWtpVC4QImaJfOmY0FpXu+IoA3/7XY45DHzzeSdAxsWV30mDrBYd+GKYYqm4uepiROgEmbvskx07JhS65WyU58R15y00tsxopuLDz5uq8d7MAtkpPbVUj1dxO9Wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0VxH3jO2u2zR29HhXDZiBGljV9FH9jHBMxEoarkfQwU=;
 b=Ubuz7RanfjLpmB3JpncaSIce4GPkuejgKE0ghv6y50fmSJ4K72WhV1biplfhvz7Kg9Gjwbbv+l7dxqcep3eviTI1rndOjd+t/c0cunkAxAkMv1d56f9lMixe0vBhqvTwKlOb9m4Ay5ExIRVjCVkrZdUeaRA6xARLBVm1pUQJsFoNoBcsrNRDMnQTXgLaj3exRHF2nGMmnpxLViQO/AnemR/uWayADLGH8px7rHlYMjqExnpLtGT+Bg/3ZVUgUJKMA+pSlTcUMH/7HPFdw3TiiBECzpqcH/IhwXjUYnTA2qnCd5b1EmBW783Ez6P270lRB0jq8hXShQrsajhgUb6gjw==
Received: from DU7P251CA0008.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:551::21)
 by GV1PR10MB6074.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:9e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 17:38:33 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:10:551:cafe::28) by DU7P251CA0008.outlook.office365.com
 (2603:10a6:10:551::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:32 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:40:06 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:32 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:11 +0100
Subject: [PATCH v3 06/12] iio: adc: stm32-mdf: configure cic filters and
 sample rates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-6-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D03:EE_|GV1PR10MB6074:EE_
X-MS-Office365-Filtering-Correlation-Id: eb4ac4eb-a14f-400e-ac71-08df5ad23d60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|7416014|82310400026|18002099003|22082099003|921020|10067099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261102130727099003|261009221227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: +g9Dna70zpwqFNtPK1jDxh0nAt1JZxiHcYFsRkdmk5sNbifPXr38ZbliL41APEQgWM7Dq8W30bxyGQWR0pR0d4XDwYch2VmIp8GGEIrhEaqonWtB5ya3iknr8exKIWrJlidyFRKj62aUmI4SZrEZo4OEfYz6ugWqtyjnDEc5gqGsDO30wr0L3EhYEK3M0OOWfSxMvL5lUZZYAVdqPnM/4Vc1FDVrfSNgw/3zyqF9XATyGHlO85x6GsmZj9osv5bWgzhajXP4CsUHIZHz1aE67OSSOGMg/Jhc29wJe/cdIZGLSlmNpMfaahqv2noyqTLCpoLWjzlLA3QfBVcbf4P5Lly/3kogYyiEd4KzQDjUj2YdyszV6zK2zR4Z5oCcsLu7EQsAC1WilA0oJhV/wxtFbnP8rbXoWBBmtQreOSNjJeJvIMXvd+thChGZ/5rLGOyKl7xTx4M8ekR55HCqEdIkwY3v56sZNdo2eApPiKHmTaH6LQuKqIBvwvOyV985ns6b8p2o0I/rYSqtJcXgClLevKpLetqkOc2/s7C1Wx8J5vPtVtiTO974jfiYGId2Dgh5gwhYEJiNQ9Y38/DS5tmRqWwfcpzidpwEn+QTAGH6gDCJ5a3bKxN6lyo0ttSSO9HW+HjHZSru5jUB+BRaXGigsQy0d+OYYPOMnZT98JNESYkN+bJrr2m3qb8+0KM2KeMOZV+C98SuEyqORi77MAHA1sPmOa8CMKTMTIRU4EWmn6jkObyUvAGDquHk03Ii4m7A
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(7416014)(82310400026)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261102130727099003)(261009221227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: K8IHB6Vq5lUz3O2lCmM394NleRzonqSM8gtYbZOhoNWwhC9D04fUFB8gFpnaOgX6UzWpgc8b4FyAJUvb5y7YLs+0nqEIvVkuwYMVFyiXLtmUK1RqqtT0DY4dLNoSjL6xNc7njnhkbtEMHdYFqFjyIR0ATJu+NocHKtUvHO7oUwQhw6kTpY5wVFMg+/AWRR5eP45fVbt19TWiraMGPdaH+2ZBNblEYultJ9LKKRw0fakH6L2NjYEq5OhLRmyebK3qBn2o5qXUVItw1hv5QLgV9mF3g6UOg+KIUT1tT8G+aNAV/9aYyFhDtaRQMsgggiia+2J9jXJ+p/ostofQ86bBdCsYFS3Exf/wvXrA73jShp6dML6ZGxydDYWJmDa3MJaVR3XnCSvaBP41vMhdN9Sq9bOTX0MVFOSxgyLSbfyIqimX+xoKX7R6hmxsa/TpE/cd
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:32.8419 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb4ac4eb-a14f-400e-ac71-08df5ad23d60
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6074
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

MDF output sample rates depend on the serial clock and the decimation
applied by the CIC and reshape filters. Add the calculations needed to
derive these settings from a requested sampling frequency.

Compute CIC gain and data scaling for the selected filter order and
decimation to maximize output signal dynamic.

Check serial and processing clock constraints, and configure the CCK
rate when needed.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/stm32-mdf-adc.c  | 359 ++++++++++++++++++++++++++++++++++++++-
 drivers/iio/adc/stm32-mdf-core.c |  17 ++
 drivers/iio/adc/stm32-mdf.h      |   3 +-
 3 files changed, 372 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
index e906bf727257..f4435856de1a 100644
--- a/drivers/iio/adc/stm32-mdf-adc.c
+++ b/drivers/iio/adc/stm32-mdf-adc.c
@@ -21,6 +21,7 @@
 #include <linux/iio/sysfs.h>
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
+#include <linux/int_log.h>
 #include <linux/interrupt.h>
 #include <linux/jiffies.h>
 #include <linux/module.h>
@@ -39,6 +40,7 @@
 #define STM32_MDF_DATA_RES 24
 #define STM32_MDF_HPF_BYPASS -1
 #define STM32_MDF_TIMEOUT_MS msecs_to_jiffies(100)
+#define MDF_RSFLT_DECIM_RATIO 4
 /*
  * Choose a default sampling ratio supported for all filter orders with RSFLT active. 32 is the
  * maximum decimation ratio for filter order 5, with RSFLT active.
@@ -149,11 +151,6 @@ struct stm32_mdf_scales {
 	int gain_lin;
 };
 
-struct stm32_mdf_log10 {
-	unsigned int raw;
-	unsigned int log;
-};
-
 enum stm32_mdf_converter_type {
 	STM32_MDF_AUDIO,
 	STM32_MDF_IIO,
@@ -194,6 +191,55 @@ static const unsigned int stm32_mdf_hpf_cutoff_ratio[] = {
  * where N is filter order and D the CIC decimation factor.
  * Following table gives the maximum decimation ratio for filter order [0..5].
  */
+static const unsigned int stm32_mdf_cic_max_decim_sitf[] = {
+512, 512, 512, 322, 76, 32
+};
+
+/* Gain (dB) x 10 according to scale value in hex */
+static const struct stm32_mdf_scales stm32_mdf_scale_table[] = {
+	{0x20, -482, -2558},
+	{0x21, -446, -1706},
+	{0x22, -421, -1280},
+	{0x23, -386, -853},
+	{0x24, -361, -640},
+	{0x25, -326, -427},
+	{0x26, -301, -320},
+	{0x27, -266, -213},
+	{0x28, -241, -160},
+	{0x29, -206, -107},
+	{0x2A, -181, -80},
+	{0x2B, -145, -53},
+	{0x2C, -120, -40},
+	{0x2D, -85,  -27},
+	{0x2E, -60,  -20},
+	{0x2F, -25,  -13},
+	{0x00, 0,    10},
+	{0x01, 35,   15},
+	{0x02, 60,   20},
+	{0x03, 95,   30},
+	{0x04, 120,  40},
+	{0x05, 156,  60},
+	{0x06, 181,  80},
+	{0x07, 216,  120},
+	{0x08, 241,  160},
+	{0x09, 276,  240},
+	{0x0A, 301,  320},
+	{0x0B, 336,  480},
+	{0x0C, 361,  640},
+	{0x0D, 396,  960},
+	{0x0E, 421,  1280},
+	{0x0F, 457,  1920},
+	{0x10, 482,  2560},
+	{0x11, 517,  3840},
+	{0x12, 542,  5120},
+	{0x13, 577,  7680},
+	{0x14, 602,  10240},
+	{0x15, 637,  15360},
+	{0x16, 662,  20480},
+	{0x17, 697,  30720},
+	{0x18, 722,  40960},
+};
+
 static bool stm32_mdf_adc_readable_reg(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
@@ -283,6 +329,309 @@ static struct stm32_mdf_adc *stm32_mdf_get_filter_by_handle(struct stm32_mdf *md
 	return NULL;
 }
 
+static int stm32_mdf_adc_apply_filters_config(struct stm32_mdf_adc *adc, unsigned int scale)
+{
+	struct stm32_mdf_adc *adc_inter;
+	u32 msk, val;
+	int ret, cnt = 0;
+
+	/* Apply conf from filter0 to interleaved filters if any */
+	if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave) {
+		list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry) {
+			if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc_inter)) {
+				adc_inter->datsrc = adc->datsrc;
+				adc_inter->cicmode = adc->cicmode;
+				adc_inter->decim_cic = adc->decim_cic;
+				adc_inter->nbdis = adc->nbdis;
+				adc_inter->hpf_cutoff = adc->hpf_cutoff;
+				adc_inter->rsflt_bypass = adc->rsflt_bypass;
+
+				ret = stm32_mdf_adc_apply_filters_config(adc_inter, scale);
+				if (ret)
+					return ret;
+				cnt++;
+			}
+		}
+		if (cnt != adc->mdf->nb_interleave - 1) {
+			dev_err(adc->dev, "Interleaved filter number [%d] / expected [%d]\n", cnt,
+				adc->mdf->nb_interleave - 1);
+			return -EINVAL;
+		}
+	}
+
+	/* Configure delay */
+	ret = regmap_update_bits(adc->regmap, MDF_DLYCR_REG, MDF_DLYCR_SKPDLY_MASK, adc->delay);
+	if (ret)
+		return ret;
+
+	/* Configure NBDIS */
+	if (adc->nbdis) {
+		ret = regmap_update_bits(adc->regmap, MDF_DFLTCR_REG, MDF_DFLTCR_NBDIS_MASK,
+					 FIELD_PREP(MDF_DFLTCR_NBDIS_MASK, adc->nbdis));
+		if (ret)
+			return ret;
+	}
+
+	/* Configure CICR */
+	msk = MDF_DFLTCICR_DATSRC_MASK | MDF_DFLTCICR_CICMOD_MASK |
+	      MDF_DFLTCICR_MCICD_MASK | MDF_DFLTCICR_SCALE_MASK;
+	val = FIELD_PREP(MDF_DFLTCICR_DATSRC_MASK, adc->datsrc) |
+	      FIELD_PREP(MDF_DFLTCICR_CICMOD_MASK, adc->cicmode) |
+	      FIELD_PREP(MDF_DFLTCICR_MCICD_MASK, adc->decim_cic - 1) |
+	      FIELD_PREP(MDF_DFLTCICR_SCALE_MASK, scale);
+
+	ret = regmap_update_bits(adc->regmap, MDF_DFLTCICR_REG, msk, val);
+	if (ret)
+		return ret;
+
+	/* Configure RSFR & HPF */
+	if (adc->hpf_cutoff == STM32_MDF_HPF_BYPASS)
+		val = MDF_DFLTRSFR_HPFBYP;
+	else
+		val = FIELD_PREP(MDF_DFLTRSFR_HPFC_MASK, adc->hpf_cutoff);
+	val |= adc->rsflt_bypass ? MDF_DFLTRSFR_RSFLTBYP : 0;
+	msk = MDF_DFLTRSFR_RSFLTBYP | MDF_DFLTRSFR_HPFBYP | MDF_DFLTRSFR_HPFC_MASK;
+
+	return regmap_update_bits(adc->regmap, MDF_DFLTRSFR_REG, msk, val);
+}
+
+static int stm32_mdf_adc_get_cic_decim(struct stm32_mdf_adc *adc, unsigned int decim)
+{
+	unsigned int decim_cic = decim;
+
+	if (!adc->rsflt_bypass) {
+		/* Check if total decimation factor is a multiple of reshape filter decimation */
+		if (decim % MDF_RSFLT_DECIM_RATIO) {
+			dev_err(adc->dev, "Total decimation factor [%u] not a multiple of %u\n",
+				decim, MDF_RSFLT_DECIM_RATIO);
+			return -EINVAL;
+		}
+		decim_cic = decim / MDF_RSFLT_DECIM_RATIO;
+	}
+
+	if (decim_cic < MDF_DFLTCICR_MCICD_MIN ||
+	    decim_cic > stm32_mdf_cic_max_decim_sitf[adc->cicmode]) {
+		dev_err(adc->dev, "Decimation factor [%u] out of range for CIC filter order [%u]\n",
+			decim_cic, adc->cicmode);
+		return -EINVAL;
+	}
+
+	return decim_cic;
+}
+
+static int stm32_mdf_adc_set_filters_config(struct iio_dev *indio_dev, unsigned int decim_cic)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct device *dev = &indio_dev->dev;
+	unsigned int data_size = adc->rsflt_bypass ? STM32_MDF_DATA_RES : STM32_MDF_DATA_RES - 2;
+	unsigned int order = adc->cicmode;
+	s64 log2 = intlog10(2);
+	s64 log_decim, log_gain;
+	u64 max;
+	int i, scale, max_scale, gain_lin;
+
+	/* CIC gain: D^N for Sinc order N, 2 * D^2 for FastSinc. */
+	log_decim = intlog10(decim_cic);
+	log_gain = order ? order * log_decim : log2 + 2 * log_decim;
+
+	/*
+	 * Max scale = 20 * log10(2^(DS - 1) / CIC gain).
+	 * Keep Q24 precision until rounding to tenths of a dB for the scale table.
+	 */
+	max_scale = DIV_ROUND_CLOSEST(200 * ((data_size - 1) * log2 - log_gain), 1 << 24);
+
+	dev_dbg(dev, "Filter order [%d], decimation [%d], data size [%d], max scale [%d]\n", order,
+		decim_cic, data_size, max_scale / 10);
+
+	/* Find scale register setting. */
+	i = ARRAY_SIZE(stm32_mdf_scale_table) - 1;
+	while (i > 0) {
+		if (stm32_mdf_scale_table[i].gain_db < max_scale)
+			break;
+		i--;
+	};
+	scale = stm32_mdf_scale_table[i].scale;
+	gain_lin = stm32_mdf_scale_table[i].gain_lin;
+
+	dev_dbg(dev, "Set scale to [%d]dB: [0x%x]\n", stm32_mdf_scale_table[i].gain_db / 10, scale);
+
+	adc->decim_cic = decim_cic;
+
+	/*
+	 * Calculate maximum DFLT output filter
+	 * max = K * G
+	 * - Fastsinc (order 0):	G = 2 * d^2 * gain_lin
+	 * - Sinc order 1 to 5:		G = d^N * gain_lin
+	 * - RSFLT off:			K = 1
+	 * - RSFLT on:			K = 2.98
+	 * N = CIC filter order, d = CIC decimation ratio
+	 * gain_lin is multiplied by a 10 factor in stm32_mdf_scale_table, and K with a 100 factor.
+	 */
+	max = adc->rsflt_bypass ? 100 : 298;
+
+	if (order) {
+		i = 0;
+		while (i < order) {
+			max *= decim_cic;
+			i++;
+		}
+	} else {
+		max *= 2 * decim_cic * decim_cic;
+	}
+
+	if (gain_lin > 0) {
+		max *= gain_lin;
+		max = DIV_ROUND_CLOSEST_ULL(max, 1000);
+	}
+	if (gain_lin < 0) {
+		max = DIV_ROUND_CLOSEST_ULL(max, -gain_lin);
+		max = DIV_ROUND_CLOSEST_ULL(max,  10);
+	}
+
+	adc->dflt_max = max;
+
+	dev_dbg(dev, "DFLT maximum output [%d]\n", adc->dflt_max);
+
+	return stm32_mdf_adc_apply_filters_config(adc, scale);
+}
+
+static int stm32_mdf_adc_check_clock_config(struct stm32_mdf_adc *adc, unsigned long sck_freq,
+					    unsigned int decim_cic)
+{
+	unsigned long fproc;
+	int error = 0, ret;
+
+	ret = stm32_mdf_core_get_fproc(adc->mdf, &fproc);
+	if (ret)
+		return ret;
+
+	/*
+	 * Mode SPI:    check Fproc >= 4 * Fsck
+	 * Mode LF SPI: check Fproc >= 2 * Fsck
+	 */
+	if ((adc->sitf->mode == STM32_MDF_MODE_SPI && fproc < 4ULL * sck_freq) ||
+	    (adc->sitf->mode == STM32_MDF_MODE_LF_SPI && fproc < 2ULL * sck_freq)) {
+		dev_dbg(adc->dev, "Wrong Fproc/Fsck ratio [%lu/%lu]. SITF mode [%u]\n", fproc,
+			sck_freq, adc->sitf->mode);
+		error |= STM32_MDF_ERR_MODE_RATIO;
+	}
+
+	/* RSFLT enabled: check Fproc > 24 * Fsck / (MCICD+1) */
+	if (!adc->rsflt_bypass && (u64)fproc * decim_cic <= 24ULL * sck_freq)
+		error |= STM32_MDF_ERR_DECIM_RATIO;
+
+	return error;
+}
+
+static int __maybe_unused mdf_adc_set_samp_freq(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct device *dev = &indio_dev->dev;
+	unsigned long decim_ratio;
+	unsigned long delta, delta_ppm, sck_freq, sample_freq;
+	unsigned long cck_expected_freq = stm32_mdf_core_get_cck(adc->mdf);
+	bool restored = false;
+	u64 nbdis;
+	int decim_cic, ret;
+
+retry:
+	sck_freq = clk_get_rate(adc->sitf->sck);
+	if (!sck_freq) {
+		dev_err(dev, "Unexpected serial clock frequency: 0Hz\n");
+		ret = -EINVAL;
+		goto err;
+	}
+
+	/* A changed CCK can make an otherwise valid sample rate unusable. */
+	if (cck_expected_freq && sck_freq != cck_expected_freq) {
+		dev_dbg(dev, "Wrong sck_freq [%lu]Hz. Expected [%lu]Hz.\n",
+			sck_freq, cck_expected_freq);
+		ret = STM32_MDF_ERR_SCK_FREQ;
+		goto restore_cck;
+	}
+
+	/*
+	 * In analog use cases, the sampling frequency may not be already set in IIO sysfs.
+	 * (In audio use cases, the sampling frequency is always provided on stream startup)
+	 * If requested sampling frequency is 0, set a default frequency. The default frequency is
+	 * computed from the default decimation ratio. This ensures that a filter configuration can
+	 * be found whatever the selected filter order. (Most constrained case is order 5)
+	 */
+	sample_freq = adc->requested_sample_freq;
+	if (!sample_freq)
+		sample_freq = sck_freq / MDF_DEFAULT_DECIM_RATIO;
+
+	if (!sample_freq || sample_freq > sck_freq) {
+		dev_err(dev, "Invalid sample frequency %lu Hz for serial clock %lu Hz\n",
+			sample_freq, sck_freq);
+		return -EINVAL;
+	}
+
+	decim_ratio = DIV_ROUND_CLOSEST(sck_freq, sample_freq);
+	if (decim_ratio > UINT_MAX)
+		return -EINVAL;
+
+	decim_cic = stm32_mdf_adc_get_cic_decim(adc, decim_ratio);
+	if (decim_cic < 0)
+		return decim_cic;
+
+	ret = stm32_mdf_adc_check_clock_config(adc, sck_freq, decim_cic);
+	if (ret < 0)
+		return ret;
+
+	if (ret)
+		goto restore_cck;
+
+	delta = abs(sck_freq - (decim_ratio * sample_freq));
+	delta_ppm = (1000000 * delta) / sck_freq;
+	if (delta_ppm > 1000)
+		dev_warn(dev, "Sample rate deviation [%lu] ppm: [%lu] vs [%lu] Hz\n", delta_ppm,
+			 sck_freq / decim_ratio, sample_freq);
+	else if (delta)
+		dev_dbg(dev, "Sample rate deviation [%lu] ppm: [%lu] vs [%lu] Hz\n", delta_ppm,
+			sck_freq / decim_ratio, sample_freq);
+
+	/*
+	 * Convert settling time into a minimum number of output sample to discard before releasing
+	 * the data. This allows to drop the samples affected by the impulse response of the filter
+	 * and wait for stable data.
+	 */
+	nbdis = DIV_ROUND_UP_ULL((u64)adc->stu * sample_freq, 1000000);
+	if (nbdis > MDF_DFLTCR_NBDIS_MAX) {
+		dev_warn(dev, "NBDIS [%llu] too large. Force to [%lu]\n",
+			 nbdis, MDF_DFLTCR_NBDIS_MAX);
+		adc->nbdis = MDF_DFLTCR_NBDIS_MAX;
+	} else {
+		adc->nbdis = nbdis;
+		dev_dbg(dev, "Settling time [%u] us. NBDIS set to [%u] samples\n", adc->stu,
+			adc->nbdis);
+	}
+
+	ret = stm32_mdf_adc_set_filters_config(indio_dev, decim_cic);
+	if (ret < 0)
+		goto err;
+
+	adc->sample_freq = DIV_ROUND_CLOSEST(sck_freq, decim_ratio);
+	adc->decim_ratio = decim_ratio;
+
+	return 0;
+
+restore_cck:
+	if (restored) {
+		dev_err(dev, "Wrong clock configuration after recovery [0x%x]\n", ret);
+		return -EINVAL;
+	}
+
+	ret = stm32_mdf_core_restore_cck(adc->mdf);
+	if (!ret) {
+		restored = true;
+		goto retry;
+	}
+
+err:
+	return ret;
+}
+
 static int stm32_mdf_get_sitf(struct device *dev, struct stm32_mdf_adc *adc,
 			      struct fwnode_handle *sitf_node)
 {
diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf-core.c
index 19d93e44634f..d3f5ea01dc8c 100644
--- a/drivers/iio/adc/stm32-mdf-core.c
+++ b/drivers/iio/adc/stm32-mdf-core.c
@@ -230,6 +230,23 @@ unsigned long stm32_mdf_core_get_cck(struct stm32_mdf *mdf)
 }
 EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_get_cck, "stm32-mdf-adc");
 
+int stm32_mdf_core_get_fproc(struct stm32_mdf *mdf, unsigned long *fproc)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	unsigned int val, procdiv;
+	int ret;
+
+	ret = regmap_read(priv->regmap, MDF_CKGCR_REG, &val);
+	if (ret)
+		return ret;
+
+	procdiv = FIELD_GET(MDF_CKG_PROCDIV_MASK, val) + 1;
+	*fproc = DIV_ROUND_CLOSEST(clk_get_rate(priv->kclk), procdiv);
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_get_fproc, "stm32-mdf-adc");
+
 /**
  * stm32_mdf_core_lock_kclk_rate() - Prevent changes to the MDF kernel clock rate
  * @mdf: MDF instance
diff --git a/drivers/iio/adc/stm32-mdf.h b/drivers/iio/adc/stm32-mdf.h
index 7371e4227875..511f258bca0d 100644
--- a/drivers/iio/adc/stm32-mdf.h
+++ b/drivers/iio/adc/stm32-mdf.h
@@ -225,7 +225,6 @@ struct stm32_mdf_sitf {
  * @sitf_list: pointer to serial interfaces list
  * @filter_list: pointer to filter interfaces list
  * @kclk: kernel clock shared by the core and its children
- * @fproc: processing clock frequency
  * @nbf: total number of digital filters
  * @nb_interleave: number of interleaved filters
  */
@@ -233,7 +232,6 @@ struct stm32_mdf {
 	struct list_head sitf_list;
 	struct list_head filter_list;
 	struct clk *kclk;
-	unsigned long fproc;
 	unsigned int nbf;
 	unsigned int nb_interleave;
 };
@@ -268,6 +266,7 @@ int stm32_mdf_core_restore_cck(struct stm32_mdf *mdf);
 int stm32_mdf_core_lock_kclk_rate(struct stm32_mdf *mdf);
 void stm32_mdf_core_unlock_kclk_rate(struct stm32_mdf *mdf);
 unsigned long stm32_mdf_core_get_cck(struct stm32_mdf *mdf);
+int stm32_mdf_core_get_fproc(struct stm32_mdf *mdf, unsigned long *fproc);
 
 int stm32_mdf_sitf_init(struct device *dev, struct stm32_mdf *mdf);
 int stm32_mdf_sitf_start(struct stm32_mdf_sitf *sitf);

-- 
2.43.0

