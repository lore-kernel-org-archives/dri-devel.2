Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0466606A32C
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FhE3HuS6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08560112154;
	Tue, 15 Dec 2026 17:39:07 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012056.outbound.protection.outlook.com [52.101.66.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2C7610FFFE
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yFan+f+VAxEbTvpat7FjLdHg/QSX6b3emAHroMSH/xtVlbL2RO8ZuPrGbcxDTM05nooV8ttNSSN1jU2du4ZchFxqXIWoYpUxi54AtoPBZ3kiAmV6qrBNA4xAsCJNnvPiTw4x8ojIULYHcne1IUl1SgVTZv9qj2bXo4ZqX4vz3R7OnlbdcQY8xG17stMFt8ZCzp+lj5VgtbSL9dvm1HlNc1v60iebfyQ99Evvbd/V/LG9K81VPynGvDW96cDLuFqPulNIjgJTocLXU0R2aQJSrqdX19mZ+JMseStGqPjESbrJyaKvdFDc3o6R1wp5fdqEzUZJ5gSLKYY1wZB8svGo1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vVs0pbBHsYBlmoQYhHyBHSq4pOkBIhHdWzIzRW0Fcr4=;
 b=FvYK6I+OG1ikXnnIUh/PGxjESEesR2UVjLlE94QKb+kmPF7PUxCDqbQ3ZQa7Kv9gwPMZyvUjP2GRixHmUfenv6AQGPA2e88SvV0pL9MXqln+craeRRjowt5itOXyutik/LsEY+d1+FIh8oGBmtXwyUojy7TUMEgR3EK+7NYMpJRJMY16CbCDfR6PeFw3YFK6Rr0tjGfufjgqSr8eNviYg3URsU0X5leA+FMXWq3MhlVAod3uvO/bL0lrNbOkD5NRMfwJZDjBwzqxlBNhXZODqXlmXbHEdrnCrBcZK9MX9QqcvbtjLXyF5CX6zWMM7u4JaxnjyHBnrklf9OhhbMZgkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vVs0pbBHsYBlmoQYhHyBHSq4pOkBIhHdWzIzRW0Fcr4=;
 b=FhE3HuS6pWzb3TtZUJt/zt2gJ/CJrhvUem9AcUaJAT8/d35/PW5uVvZnXw154wZgpBVl4T4S7JN6r2D8gSdSJw05uIPUe0XjvFlv7ulaU4Bxes92Pq5+gcKiJHUqsjJW6i7/EU7gdH2vX2MPdxwBkTHzkOJMs65T/4S1kIf8SdY7C/z73zd702wr/0OnZIHU/GdcOv8RuhBghOsNZ53XieoXRUr/rD089QiMOsvqOgKJ/GhvQLWPUGsZTvOB3Mqsd+qewON5Td8pvIL8aFtOZSmGPjpR8vBoqVixy1d7QLBTijoRgwhI/mOVBtCChjQOKmFVPgKf3xjyVB6K0Rc/5g==
Received: from DB8PR06CA0040.eurprd06.prod.outlook.com (2603:10a6:10:120::14)
 by AM7PR10MB3621.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:13c::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 17:38:30 +0000
Received: from DU2PEPF00028CFD.eurprd03.prod.outlook.com
 (2603:10a6:10:120:cafe::6e) by DB8PR06CA0040.outlook.office365.com
 (2603:10a6:10:120::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 17:38:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028CFD.mail.protection.outlook.com (10.167.242.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:30 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:40:03 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:29 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:08 +0100
Subject: [PATCH v3 03/12] iio: adc: stm32-mdf: provide cck clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-3-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFD:EE_|AM7PR10MB3621:EE_
X-MS-Office365-Filtering-Correlation-Id: 40086724-be5c-4ad0-dc07-08df5ad23bbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|921020|261026140227099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261102130727099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|261009221227099003|6133799003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 8MHFle6pNNra8S/zUn2b+0L823daC//SBKAdsf8JtuBMlmuMINHO78URwHfuWeXuO4gYiP8vEr3NZoYTHZ11GM7l+U+h+bSZbvSu4pEgnPbO/RLJS2oWCisdKIRRKnSOsDoUGLXD2sEMsUyf1Oc7yEjZea3MaUttv+bufqFdzID6ne23dQxrDsUpEKAMg2QR76YNVpvdaoTZtTK2GbLSDVZoG5CE+vYpTsYd9GWEg7eVcDorH3SUJIXK+UfJQzcVhnV7gKjwexX5YubJ47/LdcQeQpOb8DlCSF6Haj2KZ03zUyPb4utObOgwU1JM6Z/R5GGt7gO+UvGD6wCaTRV/2pfEJS83P2Y6qJbDmp9OVtUvWB8XVa4UcsGBfPxDpc4Jcx/3DuPmS1BRE5GcD/UAwTmGa5MSGaqKXn2ixJCIggGds15eLfxNC+qjMpx58tOpE+oPD2uBZZUiILjWGygF7ireNg6++ts0nNuBVbxEScvj3S4DJtms1S7JEN14eaMzU8QSJ1Hq6pErn+KiiTSWDp8F4KcDBs3mbUSBfqz9GvfYbcO8lWUJ5nFJz/W+5KDPzpFMVDl8YPXC7uEkyHGh9dVWoFNlzmP96RFB23mSsPi/h5lwgF2RsCjcEc5kRn6fjvs1qtiMCLra6ZyR0jMqICF7poOBoZhPisr+FNJotIFomm18JuvhP9nPbtlL99RSzm1nR1911BTpbm73ZOWxySmK2DCseDZdULv/zfLCCqN7QIo+ox8Ty2r/CwD9XZ72
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(921020)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261102130727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(261009221227099003)(6133799003)(5023799004)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 11qnpW0iPYo015JTo+gDXnb3gjzbH4M4W0Jy7rC2ed1bQ0aPyHyojent9W/DJkFQ5Jnzc4ruY/+6olrgSSdd5mWhcxtW7siJHcHcVb0xYBKT36FCPDRTWT3NHikTKzi2rX/f6FRc9duLSJmMdvcupd8cfi11aD+PiQ5md2Ep1V5H7CL2B42c3n2gbispvRuH5T7X+OSsJxm5a/DqtnuoO8vCAql4XgooNzSumq2NMJt4d29PUpAhTyJBzKDxv26hJz9RTr2ISfTKeg+oNPGmhaU2uvvPLwf0nL7jljMNVtMx/Itp9D+KvbPfCjSj2OXGla1LnP3e9xfhK/AqrtfSlFTwEpoADyzPuSK4K4/04eQHApVBc2Hk0aTozZVJcRf2S3+lhkkAxgTyktWIzwb4A+Rl6kH/YJDzYTX4HnEsnJaDS1vgUsvhey5ETKeDILJN
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:30.1044 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40086724-be5c-4ad0-dc07-08df5ad23bbd
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFD.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3621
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

MDF clock outputs can supply the serial interfaces and their external
converters. Register CCK0 and CCK1 with the common clock framework so that
consumers can configure and gate these outputs through the clock API.

Implement rate selection using the processing and CCK dividers, checking
the hardware limits and clock accuracy.

Expose helpers for child drivers to retrieve the CCK rate and restore its
configuration.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/stm32-mdf-core.c | 334 ++++++++++++++++++++++++++++++++++++++-
 drivers/iio/adc/stm32-mdf.h      |   5 +
 2 files changed, 336 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf-core.c
index 3a66a86f0aef..766ed5780c40 100644
--- a/drivers/iio/adc/stm32-mdf-core.c
+++ b/drivers/iio/adc/stm32-mdf-core.c
@@ -9,18 +9,25 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/clk-provider.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/device.h>
+#include <linux/device-id/of.h>
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/export.h>
+#include <linux/gfp_types.h>
 #include <linux/io.h>
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/math.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/of_platform.h>
+#include <linux/overflow.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
@@ -28,8 +35,8 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
-#include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
 #include <linux/types.h>
 
 #include "stm32-mdf.h"
@@ -88,6 +95,7 @@ static const struct regmap_config stm32_mdf_regmap_cfg = {
  * @n_active_ch: number of active channels
  * @state_lock: serialize channel startup and shutdown
  * @lock: lock to manage common resources
+ * @cck_freq_actual: actual output cck clocks frequency
  */
 struct stm32_mdf_priv {
 	struct stm32_mdf mdf;
@@ -98,12 +106,25 @@ struct stm32_mdf_priv {
 	int n_active_ch;
 	struct mutex state_lock; /* Protect channel startup and shutdown */
 	spinlock_t lock; /* Manage common resources race conditions */
+	unsigned long cck_freq_actual;
 };
 
 #define STM32_MDF_MAX_CCK 2
 #define STM32_MDF_MP23_FILTER_NB 4
+#define STM32_MDF_MAX_CCK_RATE 25000000
 
-static struct stm32_mdf_priv *to_stm32_mdf_priv(struct stm32_mdf *mdf)
+struct clk_mdf_cck {
+	struct clk_hw	hw;
+	struct stm32_mdf_priv *priv;
+};
+
+static const struct clk_parent_data clk_cck_parent_data[] = {
+	{ .index = 0 },
+};
+
+#define to_clk_mdf_cck(_hw) container_of(_hw, struct clk_mdf_cck, hw)
+
+static inline struct stm32_mdf_priv *to_stm32_mdf_priv(struct stm32_mdf *mdf)
 {
 	return container_of(mdf, struct stm32_mdf_priv, mdf);
 }
@@ -195,6 +216,20 @@ int stm32_mdf_core_trigger(struct stm32_mdf *mdf)
 }
 EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_trigger, "stm32-mdf-adc");
 
+/**
+ * stm32_mdf_core_get_cck() - Get the configured CCK frequency
+ * @mdf: MDF instance
+ *
+ * Return: The actual CCK frequency, in Hz.
+ */
+unsigned long stm32_mdf_core_get_cck(struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+
+	return priv->cck_freq_actual;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_get_cck, "stm32-mdf-adc");
+
 /**
  * stm32_mdf_core_lock_kclk_rate() - Prevent changes to the MDF kernel clock rate
  * @mdf: MDF instance
@@ -234,6 +269,33 @@ void stm32_mdf_core_unlock_kclk_rate(struct stm32_mdf *mdf)
 }
 EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_unlock_kclk_rate, "stm32-mdf-adc");
 
+/**
+ * stm32_mdf_core_restore_cck() - Restore the MDF kernel clock rate
+ * @mdf: MDF instance
+ *
+ * Set the kernel clock to the rate recorded when the MDF core was probed.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_core_restore_cck(struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	struct device *dev = priv->dev;
+	int ret;
+
+	ret = clk_set_rate(priv->kclk, priv->kclk_rate_hz);
+	if (ret) {
+		dev_err(dev, "Failed to change kernel clock rate from [%lu]Hz to [%lu]Hz: [%d]\n",
+			clk_get_rate(priv->kclk), priv->kclk_rate_hz, ret);
+		return ret;
+	}
+
+	dev_dbg(dev, "MDF kernel clock rate changed to [%lu]Hz.\n", priv->kclk_rate_hz);
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_restore_cck, "stm32-mdf-adc");
+
 /**
  * stm32_mdf_core_stop_mdf() - Stop an MDF channel
  * @mdf: MDF instance
@@ -261,6 +323,265 @@ int stm32_mdf_core_stop_mdf(struct stm32_mdf *mdf)
 }
 EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_stop_mdf, "stm32-mdf-adc");
 
+static int stm32_mdf_core_cck_dividers(struct device *dev, unsigned long rate,
+				       unsigned long parent_rate, unsigned long *procdiv,
+				       unsigned int *cckdiv)
+{
+	unsigned long ratio, delta, delta_ppm;
+
+	if (!rate || rate > STM32_MDF_MAX_CCK_RATE || !parent_rate)
+		return -EINVAL;
+
+	ratio = DIV_ROUND_CLOSEST(parent_rate, rate);
+	if (!ratio) {
+		dev_err(dev, "CCK frequency above kernel frequency\n");
+		return -EINVAL;
+	}
+
+	delta = abs(parent_rate - (ratio * rate));
+
+	delta_ppm = div64_ul(1000000ULL * delta, parent_rate);
+	if (delta_ppm > 1000) {
+		/* If frequency deviation is higher than 1000 ppm return error */
+		dev_dbg(dev, "CCK clock deviation [%lu] ppm too large: [%lu] vs [%lu] Hz\n",
+			delta_ppm, DIV_ROUND_CLOSEST(parent_rate, ratio), rate);
+		return -EINVAL;
+	} else if (delta_ppm) {
+		dev_dbg(dev, "CCK clock frequency not accurate: [%lu] ppm deviation\n", delta_ppm);
+	}
+
+	/*
+	 * The total divider ratio must be split between proc divider and cck divider. Try to
+	 * maximize cck divider first, to help fulfilling frequency ratio requirements between fproc
+	 * and fcck.
+	 */
+	*cckdiv = min_t(unsigned long, ratio, MDF_CKG_CCKDIV_MAX);
+	while (ratio % *cckdiv)
+		(*cckdiv)--;
+	*procdiv = ratio / *cckdiv;
+
+	if (*procdiv > MDF_PROCDIV_MAX) {
+		dev_err(dev, "Proc divider out of range: %lu > %lu\n", *procdiv, MDF_PROCDIV_MAX);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int stm32_mdf_core_cck_divider_set_rate(struct stm32_mdf_priv *priv, unsigned long rate,
+					       unsigned long parent_rate)
+{
+	struct device *dev = priv->dev;
+	unsigned long procdiv;
+	unsigned int cckdiv;
+	int ret;
+
+	ret = stm32_mdf_core_cck_dividers(dev, rate, parent_rate, &procdiv, &cckdiv);
+	if (ret)
+		return ret;
+
+	/* Configure CKGCR register */
+	dev_dbg(dev, "Set MDF dividers: CCKDIV [%u], PROCDIV [%lu]\n", cckdiv, procdiv);
+	ret = regmap_update_bits(priv->regmap, MDF_CKGCR_REG,
+				 MDF_CKG_CCKDIV_MASK | MDF_CKG_PROCDIV_MASK,
+				 FIELD_PREP(MDF_CKG_CCKDIV_MASK, cckdiv - 1) |
+				 FIELD_PREP(MDF_CKG_PROCDIV_MASK, procdiv - 1));
+	if (!ret)
+		priv->cck_freq_actual = DIV_ROUND_CLOSEST(parent_rate, procdiv * cckdiv);
+
+	return ret;
+}
+
+static int stm32_mdf_core_cck_set_rate(struct clk_hw *hw, unsigned long rate,
+				       unsigned long parent_rate)
+{
+	struct clk_mdf_cck *clk = to_clk_mdf_cck(hw);
+	struct stm32_mdf_priv *priv = clk->priv;
+
+	return stm32_mdf_core_cck_divider_set_rate(priv, rate, parent_rate);
+}
+
+static int stm32_mdf_core_cck_determine_rate(struct clk_hw *hw, struct clk_rate_request *req)
+{
+	struct clk_mdf_cck *clk = to_clk_mdf_cck(hw);
+	struct stm32_mdf_priv *priv = clk->priv;
+	unsigned long procdiv;
+	unsigned int cckdiv;
+	int ret;
+
+	/* CCF ignores set_rate() errors: validate the requested rate here. */
+	ret = stm32_mdf_core_cck_dividers(priv->dev, req->rate, req->best_parent_rate, &procdiv,
+					  &cckdiv);
+	if (ret)
+		return ret;
+
+	req->rate = DIV_ROUND_CLOSEST(req->best_parent_rate, procdiv * cckdiv);
+	if (req->rate > STM32_MDF_MAX_CCK_RATE)
+		return -EINVAL;
+
+	return 0;
+}
+
+static unsigned long stm32_mdf_core_cck_divider_recalc_rate(struct clk_hw *hw,
+							    unsigned long parent_rate)
+{
+	struct clk_mdf_cck *clk = to_clk_mdf_cck(hw);
+	struct stm32_mdf_priv *priv = clk->priv;
+	unsigned int val;
+	unsigned int ratio;
+	int ret;
+
+	ret = regmap_read(priv->regmap, MDF_CKGCR_REG, &val);
+	if (ret)
+		/* Gives a hint that something is wrong */
+		return 0;
+
+	ratio = (FIELD_GET(MDF_CKG_PROCDIV_MASK, val) + 1) *
+		(FIELD_GET(MDF_CKG_CCKDIV_MASK, val) + 1);
+
+	return DIV_ROUND_CLOSEST_ULL((u64)parent_rate, ratio);
+};
+
+static const struct clk_ops clk_cck_ops = {
+	.recalc_rate = stm32_mdf_core_cck_divider_recalc_rate,
+	.set_rate = stm32_mdf_core_cck_set_rate,
+	.determine_rate = stm32_mdf_core_cck_determine_rate,
+};
+
+static struct clk_mdf_cck clk_cck;
+
+struct clk_cckx_gate {
+	struct clk_hw hw;
+	struct regmap	*map;
+	u32		map_offset;
+	u8		bit_idx;
+	u8		flags;
+};
+
+#define to_clk_cckx_gate(_hw) container_of(_hw, struct clk_cckx_gate, hw)
+
+/*
+ * Regmap accesses enable kclk under the regmap lock. Gate from prepare, as the enable callbacks run
+ * under the CCF enable lock and could deadlock.
+ */
+static int clk_cckx_gate_endisable(struct clk_hw *hw, int enable)
+{
+	struct clk_cckx_gate *gate = to_clk_cckx_gate(hw);
+
+	return regmap_assign_bits(gate->map, gate->map_offset, BIT(gate->bit_idx), enable);
+}
+
+static int clk_cckx_gate_prepare(struct clk_hw *hw)
+{
+	return clk_cckx_gate_endisable(hw, 1);
+}
+
+static void clk_cckx_gate_unprepare(struct clk_hw *hw)
+{
+	clk_cckx_gate_endisable(hw, 0);
+}
+
+static int clk_cckx_gate_is_prepared(struct clk_hw *hw)
+{
+	struct clk_cckx_gate *gate = to_clk_cckx_gate(hw);
+
+	return regmap_test_bits(gate->map, gate->map_offset, BIT(gate->bit_idx)) > 0;
+}
+
+static const struct clk_ops clk_cckx_gate_ops = {
+	.prepare = clk_cckx_gate_prepare,
+	.unprepare = clk_cckx_gate_unprepare,
+	.is_prepared = clk_cckx_gate_is_prepared,
+};
+
+static struct clk_cckx_gate clk_cck0 = {
+	.map_offset = MDF_CKGCR_REG,
+	.bit_idx = 1,
+};
+
+static struct clk_cckx_gate clk_cck1 = {
+	.map_offset = MDF_CKGCR_REG,
+	.bit_idx = 2,
+};
+
+static int stm32_mdf_core_register_clock_provider(struct platform_device *pdev,
+						  struct stm32_mdf_priv *priv)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *node = dev_of_node(dev);
+	struct clk_hw_onecell_data *clk_data;
+	struct property *prop;
+	const char *clk_name;
+	u32 ckgcr = 0;
+	int index = 0, ret, clk_id;
+	struct clk_hw *mdf_hw[] = { &clk_cck0.hw, &clk_cck1.hw };
+	struct clk_cckx_gate *gate;
+
+	clk_cck.hw.init = CLK_HW_INIT_PARENTS_DATA("clk_cck", clk_cck_parent_data, &clk_cck_ops, 0);
+	clk_cck0.hw.init = CLK_HW_INIT_HW(STM32_MDF_CCK0, &clk_cck.hw, &clk_cckx_gate_ops,
+					  CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);
+	clk_cck1.hw.init = CLK_HW_INIT_HW(STM32_MDF_CCK1, &clk_cck.hw, &clk_cckx_gate_ops,
+					  CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);
+
+	clk_cck.priv = priv;
+
+	ret = devm_clk_hw_register(dev, &clk_cck.hw);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to register clk_cck");
+
+	clk_data = devm_kzalloc(dev, struct_size(clk_data, hws, STM32_MDF_MAX_CCK), GFP_KERNEL);
+	if (!clk_data)
+		return -ENOMEM;
+
+	/*
+	 * Set num to max number of clock. This allows any clocks indice below maximum in
+	 * of_clk_hw_onecell_get, whatever the actual number of providers.
+	 */
+	clk_data->num = STM32_MDF_MAX_CCK;
+
+	of_property_for_each_string(node, "clock-output-names", prop, clk_name) {
+		if (index >= STM32_MDF_MAX_CCK) {
+			dev_err(dev, "Too many cck providers defined\n");
+			return -EINVAL;
+		}
+
+		if (!strncmp(clk_name, "cck0", 4)) {
+			clk_id = 0;
+		} else if (!strncmp(clk_name, "cck1", 4)) {
+			clk_id = 1;
+		} else {
+			dev_err(dev, "Unexpected cck clock provider name [%s]\n", clk_name);
+			return -EINVAL;
+		}
+
+		gate = to_clk_cckx_gate(mdf_hw[clk_id]);
+		gate->map = priv->regmap;
+
+		ret = devm_clk_hw_register(dev, mdf_hw[clk_id]);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to register %s clock provider",
+					     clk_name);
+
+		clk_data->hws[clk_id] = mdf_hw[clk_id];
+
+		/* Configure the CCKx clock as output */
+		ckgcr |= clk_id ? MDF_CKG_CCK1DIR : MDF_CKG_CCK0DIR;
+
+		index++;
+	}
+
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_data);
+	if (ret) {
+		dev_err(dev, "Failed to add %s clock provider: %d\n",
+			clk_name ? clk_name : "", ret);
+		return ret;
+	}
+
+	/* Configure CKGCR register */
+	return regmap_update_bits(priv->regmap, MDF_CKGCR_REG,
+				  MDF_CKG_CCK1DIR | MDF_CKG_CCK0DIR, ckgcr);
+}
+
 static int stm32_mdf_core_reset(struct device *dev)
 {
 	struct reset_control *rst;
@@ -412,6 +733,13 @@ static int stm32_mdf_core_probe(struct platform_device *pdev)
 		return ret;
 
 	priv->kclk_rate_hz = clk_get_rate(priv->kclk);
+	ret = stm32_mdf_core_register_clock_provider(pdev, priv);
+	if (ret)
+		return ret;
+
+	ret = stm32_mdf_core_configure_interleave(priv);
+	if (ret)
+		return ret;
 
 	INIT_LIST_HEAD(&priv->mdf.filter_list);
 
diff --git a/drivers/iio/adc/stm32-mdf.h b/drivers/iio/adc/stm32-mdf.h
index 7e1056ad2d07..f870d9c81169 100644
--- a/drivers/iio/adc/stm32-mdf.h
+++ b/drivers/iio/adc/stm32-mdf.h
@@ -177,6 +177,9 @@
 
 #define STM32MP25_MDF_IPIDR_NUMBER 0x00110032
 
+#define STM32_MDF_CCK0 "clk_cck0"
+#define STM32_MDF_CCK1 "clk_cck1"
+
 /*
  * struct stm32_mdf - STM32 MDF driver common data (for all instances)
  * @filter_list: pointer to filter interfaces list
@@ -219,7 +222,9 @@ static inline struct regmap *stm32_mdf_regmap_init(struct device *dev, struct cl
 int stm32_mdf_core_start_mdf(struct stm32_mdf *mdf);
 int stm32_mdf_core_stop_mdf(struct stm32_mdf *mdf);
 int stm32_mdf_core_trigger(struct stm32_mdf *mdf);
+int stm32_mdf_core_restore_cck(struct stm32_mdf *mdf);
 int stm32_mdf_core_lock_kclk_rate(struct stm32_mdf *mdf);
 void stm32_mdf_core_unlock_kclk_rate(struct stm32_mdf *mdf);
+unsigned long stm32_mdf_core_get_cck(struct stm32_mdf *mdf);
 
 #endif /* _STM32_MDF_H_ */

-- 
2.43.0

