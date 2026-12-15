Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF05606A33B
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hQKHjkos
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2A7E112113;
	Tue, 15 Dec 2026 17:38:51 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011033.outbound.protection.outlook.com
 [40.107.130.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 593B010FFFE
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rJaWQxJBg5JP2yjK7ZvfgSD42fm4dj+Vw4OcB6Sr9ygisqeZsljp2VYT1Y5GfWxsYJzvfbDNiJkmiOSkryZ9+K4KX9KhpajqlvOtz/coh0V14khTkIOweWqRsFzhY9XhqVQgddNeDRszyXczacODyTBJ3roQUYgxgMCaHLL2gn/Bq6WibOW9ScXH6kApOMZQMQnui05p3Uj/BkexpR/CNIAU1gMKJdqWUrVvfNK9C5pIynLFu2hQVG9p9Z11haF+9OKXCaVaWWMcjdr90f9yxAkyXAOZrDN/jZI4vvGm+qgefDQcEetr0W0yfWL5uBQ19TrVXYXZpithNaKBaetsWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DBwgeC5yWNCFHCHveJ+rEE2pVDswsukitP5qYzAayE=;
 b=PFpgRElnF+BI22UICM9KHhfPf+4nGXis/Kd40OGJtgZZgbxuQCRsUSgFIq8PzK2LBDq8O0QtHsVSEnIclARBwiwybNzhD7/G7SwAp3GLvlGcNbdpJKzNXGfW3KAqCmFXUfSWLcmNN/yZzATzZC8iAKDXmWNFtO8zLnwNoIn4I3DTV48gAgCSkfPmvBPHFDWRVWYG4nlTQ98WkIgIvWDDegw222GlesTISgypUM9kU/3D24dYHgEIyy4rvCMrroIfdPZDM0daLjMXZwXWpP/SPxZQ7wqqS3pID+r0CIIjv9mrrHQCNbhk9HQQ/MDnSsSRHavEbtX186BpfppUc2mBYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1DBwgeC5yWNCFHCHveJ+rEE2pVDswsukitP5qYzAayE=;
 b=hQKHjkosqG6pK1kCpV6iCENIU1Q4Bzkml1BYbh6MLlB5SCoq//58zagEMsoJ3PFpH1Z4Ze6T4IUHMfnQ9AQVFWWkF8zw1rr48uZZQEEFeuF3ea88x32dLZy6IjJQk2MGuKRq9mKcQct6oI9jHx50/X8S/KXq5qGXWrxFTm77/rMx3wibVGrP62g9IuBTkNyf1od1DPDfU66dLY9sRxP4vOjSQknTo5GXPfRPmVAMRh1TJU7jIs+mHLz4uQqGRIhuuXyWznqC2eWth04ndOnNvbDx+NaxflUFGf2BI5a2wANOAVeSFcO0B6vciwEQMPK8SPquF4+FEG4e0RbDz0f9yw==
Received: from DUZPR01CA0093.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::21) by PA1PR10MB8587.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:442::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 17:38:34 +0000
Received: from DU2PEPF00028D01.eurprd03.prod.outlook.com
 (2603:10a6:10:4bb:cafe::94) by DUZPR01CA0093.outlook.office365.com
 (2603:10a6:10:4bb::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D01.mail.protection.outlook.com (10.167.242.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:34 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:40:07 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:30 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:09 +0100
Subject: [PATCH v3 04/12] iio: adc: stm32-mdf: add serial interfaces
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-4-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D01:EE_|PA1PR10MB8587:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b1d12de-a560-41ba-6a43-08df5ad23e10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|7416014|376014|36860700016|11063799006|56012099006|261009223027099003|261009221227099003|6133799003|3023799007|921020|22082099003|18002099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261102130727099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: mTTdMJ1SEYYvLh7+d4Bl7/Q5woN40iBhNaPn4Ryp2o8BQJuMj1PAVmZZk/28OVIvyQucAsKECo5pr+w3m+WLWytCJQU5loyPbLn2IixXMhCIzL7OIBecCwGXpg6IFWH+mHZtRuqwIZvNhGij+Va61fZU+J3NRDqa3VoRvtBUDt/NZvMgPraJATqj8yEIBHyt9lQ73NNFeRryN0PqSLpik4M4QMkwOveXMSuRG8N9dAcR9KfkT3cXDJjP3nzQnn3GCfBl57XWTYOeBaVJrYnXK2xYrggYcorkKvUfazH8k6dk+JGN1/8QNBImCXiTiAyhhCiLg9fwmuGDEjP5eTUS+YHlEMzmWd5SSKbkOhFVDkZgNatp7DAveQucISmdqfER3lSo3YXHBeUpuZrn78tuEZYKs4MRRUMkUxcrMIGCR7atl1zyESjzBJfmOAYPYbC8yCu3ePpj5YJhAlxeL3Wh8a0yfhjAW00FRlMJU0HBW+VYofB4m7bbXn6MbQAw/UwQEypvXEdyrDvs9wim95vaL88u0abQTA2MGvyC3wtGn96kxzDbulZzNR8hobxurk3uPNq61dWRFemt25e0NIFwr5SuGeIiuUj7S4GiBCn//9i6csjnFBmarVe/1vaXUtYvmlhokj+J+XEjZK49Z2BjoYrU3/KYlMppOy7mCfOYN4KW0lte7SzxqHsTzkoQBzTrFmDBkB7Pk0FOOVfXrULdAz/Yr76sL34bTyV9y/uE4pJrkZ7GIPFRoIVFqScqDrD7
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(376014)(36860700016)(11063799006)(56012099006)(261009223027099003)(261009221227099003)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261102130727099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XywtBg9vqYyEXSrsB/ruj+j2BXQdgbTY5ZQYz3xHQZTrRFVfHo/xRNW8aRe7oUMK4GqFiU45bvCxtu0TQ7Q7EP/dSqnwQAN5+0wGLBFEqKa9AUnOfsgEHpDOJk5FApi98fuVFcjrtzrz9u8gEENhWdkQt/hQ7CLgDdGHt8HOMi3iBzovDyzl1RsvUhTYUNynAyTgAcotnWi0G2ZE57ci/BvQpTm3O3DcFsQ+YpTYjJr9R7SVSEfzfXQPjXwQBscD7jA2UyMu4Nu/sIY4aUp8+OzqXmtrj1p0UFjD1TNmwpc8tcJs0YKIy00kt2Nd90kVRMFAXiuesWtX6CyPwN6Cy2bMisiGUEL3HElYpCRcNV7WRGzo3B0HhjksdoJxf/FoSddjVz5VB79t9FfngRxCuUPfXmGIlzQHKeD1YZMdVTCFfy94PIdWCkKGxfwllkuA
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:34.0001 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b1d12de-a560-41ba-6a43-08df5ad23e10
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8587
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

The MDF serial interfaces receive the bitstreams from external sigma delta
modulators supporting SPI and Manchester protocols.

Select an external serial clock or an MDF CCK output, validate the clock
requirements of each mode and program the serial interface.
Expose reference-counted start and stop helpers so that multiple filters
can share an interface.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/Makefile           |   2 +-
 drivers/iio/adc/stm32-mdf-core.c   |  50 ++++++--
 drivers/iio/adc/stm32-mdf-serial.c | 240 +++++++++++++++++++++++++++++++++++++
 drivers/iio/adc/stm32-mdf.h        |  46 +++++++
 4 files changed, 329 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index d5fc809c33ca..811ef85a88fb 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -147,7 +147,7 @@ obj-$(CONFIG_STM32_ADC) += stm32-adc.o
 obj-$(CONFIG_STM32_DFSDM_ADC) += stm32-dfsdm-adc.o
 obj-$(CONFIG_STM32_DFSDM_CORE) += stm32-dfsdm-core.o
 obj-$(CONFIG_STM32_MDF_CORE) += stm32-mdf.o
-stm32-mdf-y := stm32-mdf-core.o
+stm32-mdf-y := stm32-mdf-core.o stm32-mdf-serial.o
 obj-$(CONFIG_STMPE_ADC) += stmpe-adc.o
 obj-$(CONFIG_SUN20I_GPADC) += sun20i-gpadc-iio.o
 obj-$(CONFIG_SUN4I_GPADC) += sun4i-gpadc-iio.o
diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf-core.c
index 766ed5780c40..19d93e44634f 100644
--- a/drivers/iio/adc/stm32-mdf-core.c
+++ b/drivers/iio/adc/stm32-mdf-core.c
@@ -516,6 +516,7 @@ static int stm32_mdf_core_register_clock_provider(struct platform_device *pdev,
 	int index = 0, ret, clk_id;
 	struct clk_hw *mdf_hw[] = { &clk_cck0.hw, &clk_cck1.hw };
 	struct clk_cckx_gate *gate;
+	struct stm32_mdf_sitf *sitf;
 
 	clk_cck.hw.init = CLK_HW_INIT_PARENTS_DATA("clk_cck", clk_cck_parent_data, &clk_cck_ops, 0);
 	clk_cck0.hw.init = CLK_HW_INIT_HW(STM32_MDF_CCK0, &clk_cck.hw, &clk_cckx_gate_ops,
@@ -529,15 +530,16 @@ static int stm32_mdf_core_register_clock_provider(struct platform_device *pdev,
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to register clk_cck");
 
-	clk_data = devm_kzalloc(dev, struct_size(clk_data, hws, STM32_MDF_MAX_CCK), GFP_KERNEL);
+	clk_data = devm_kzalloc(dev, struct_size(clk_data, hws, STM32_MDF_MAX_CCK + priv->mdf.nbf),
+				GFP_KERNEL);
 	if (!clk_data)
 		return -ENOMEM;
 
 	/*
-	 * Set num to max number of clock. This allows any clocks indice below maximum in
-	 * of_clk_hw_onecell_get, whatever the actual number of providers.
+	 * CCKx use fixed IDs 0 and 1, followed by one mux per SITF. IDs of unregistered clocks are
+	 * allowed in of_clk_hw_onecell_get.
 	 */
-	clk_data->num = STM32_MDF_MAX_CCK;
+	clk_data->num = STM32_MDF_MAX_CCK + priv->mdf.nbf;
 
 	of_property_for_each_string(node, "clock-output-names", prop, clk_name) {
 		if (index >= STM32_MDF_MAX_CCK) {
@@ -570,6 +572,8 @@ static int stm32_mdf_core_register_clock_provider(struct platform_device *pdev,
 		index++;
 	}
 
+	list_for_each_entry(sitf, &priv->mdf.sitf_list, entry)
+		clk_data->hws[STM32_MDF_MAX_CCK + sitf->id] = &sitf->mux;
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_data);
 	if (ret) {
 		dev_err(dev, "Failed to add %s clock provider: %d\n",
@@ -577,6 +581,12 @@ static int stm32_mdf_core_register_clock_provider(struct platform_device *pdev,
 		return ret;
 	}
 
+	/* The SITF mux parents are selected by the provider assigned clocks. */
+	list_for_each_entry(sitf, &priv->mdf.sitf_list, entry)
+		if (!clk_hw_get_parent(&sitf->mux))
+			return dev_err_probe(dev, -EINVAL, "Missing CCKx clock for SITF%u\n",
+					     sitf->id);
+
 	/* Configure CKGCR register */
 	return regmap_update_bits(priv->regmap, MDF_CKGCR_REG,
 				  MDF_CKG_CCK1DIR | MDF_CKG_CCK0DIR, ckgcr);
@@ -733,16 +743,22 @@ static int stm32_mdf_core_probe(struct platform_device *pdev)
 		return ret;
 
 	priv->kclk_rate_hz = clk_get_rate(priv->kclk);
-	ret = stm32_mdf_core_register_clock_provider(pdev, priv);
-	if (ret)
-		return ret;
 
 	ret = stm32_mdf_core_configure_interleave(priv);
 	if (ret)
 		return ret;
 
+	INIT_LIST_HEAD(&priv->mdf.sitf_list);
 	INIT_LIST_HEAD(&priv->mdf.filter_list);
 
+	ret = stm32_mdf_sitf_init(dev, &priv->mdf);
+	if (ret)
+		return ret;
+
+	ret = stm32_mdf_core_register_clock_provider(pdev, priv);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, &priv->mdf);
 
 	pm_runtime_get_noresume(dev);
@@ -780,6 +796,7 @@ static int stm32_mdf_core_suspend(struct device *dev)
 {
 	struct stm32_mdf *mdf = dev_get_drvdata(dev);
 	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	struct stm32_mdf_sitf *sitf;
 	int ret;
 
 	ret = pm_runtime_force_suspend(dev);
@@ -795,7 +812,12 @@ static int stm32_mdf_core_suspend(struct device *dev)
 	regcache_cache_only(priv->regmap, true);
 	regcache_mark_dirty(priv->regmap);
 
-	/* Leave the clock prepared for the lifetime of the core regmap. */
+	list_for_each_entry(sitf, &mdf->sitf_list, entry) {
+		regcache_cache_only(sitf->regmap, true);
+		regcache_mark_dirty(sitf->regmap);
+	}
+
+	/* Leave the clock prepared for the lifetime of the core and SITF regmaps. */
 	return 0;
 }
 
@@ -803,6 +825,7 @@ static int stm32_mdf_core_resume(struct device *dev)
 {
 	struct stm32_mdf *mdf = dev_get_drvdata(dev);
 	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
+	struct stm32_mdf_sitf *sitf;
 	int ret;
 
 	ret = pinctrl_pm_select_default_state(dev);
@@ -818,9 +841,20 @@ static int stm32_mdf_core_resume(struct device *dev)
 		goto err_cache;
 	}
 
+	list_for_each_entry(sitf, &mdf->sitf_list, entry) {
+		regcache_cache_only(sitf->regmap, false);
+		ret = regcache_sync(sitf->regmap);
+		if (ret)
+			goto err_cache;
+	}
+
 	return pm_runtime_force_resume(dev);
 
 err_cache:
+	list_for_each_entry(sitf, &mdf->sitf_list, entry) {
+		regcache_cache_only(sitf->regmap, true);
+		regcache_mark_dirty(sitf->regmap);
+	}
 	regcache_cache_only(priv->regmap, true);
 	regcache_mark_dirty(priv->regmap);
 	pinctrl_pm_select_sleep_state(dev);
diff --git a/drivers/iio/adc/stm32-mdf-serial.c b/drivers/iio/adc/stm32-mdf-serial.c
new file mode 100644
index 000000000000..58a1c69169b0
--- /dev/null
+++ b/drivers/iio/adc/stm32-mdf-serial.c
@@ -0,0 +1,240 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * STM32 MDF serial interface configuration and control
+ *
+ * Copyright (C) 2023-2026, STMicroelectronics - All Rights Reserved
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/clk-provider.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/device/devres.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/export.h>
+#include <linux/limits.h>
+#include <linux/list.h>
+#include <linux/of.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/sprintf.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#include "stm32-mdf.h"
+
+static const char * const stm32_mdf_sitf_modes[] = {
+	[STM32_MDF_MODE_SPI] = "spi",
+	[STM32_MDF_MODE_LF_SPI] = "lf_spi",
+	[STM32_MDF_MODE_MANCHESTER_R] = "manchester_r",
+	[STM32_MDF_MODE_MANCHESTER_F] = "manchester_f",
+};
+
+/**
+ * stm32_mdf_sitf_start() - Enable an MDF serial interface
+ * @sitf: Serial interface to enable
+ *
+ * Enable the serial interface and increment its active-user count on success. Each successful call
+ * must be balanced by stm32_mdf_sitf_stop().
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int stm32_mdf_sitf_start(struct stm32_mdf_sitf *sitf)
+{
+	int ret;
+
+	guard(spinlock)(&sitf->lock);
+
+	ret = regmap_set_bits(sitf->regmap, MDF_SITFCR_REG, MDF_SITFCR_SITFEN);
+	if (!ret)
+		sitf->refcnt++;
+
+	return ret;
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_sitf_start, "stm32-mdf-adc");
+
+/**
+ * stm32_mdf_sitf_stop() - Release an MDF serial interface user
+ * @sitf: Serial interface to release
+ *
+ * Decrement the active-user count and disable the serial interface when the last user releases it.
+ *
+ * Return: 0 on success, -EPERM if there are no active users, or a negative error code if disabling
+ * the interface fails.
+ */
+int stm32_mdf_sitf_stop(struct stm32_mdf_sitf *sitf)
+{
+	guard(spinlock)(&sitf->lock);
+
+	if (!sitf->refcnt) {
+		dev_err(sitf->dev, "Unbalanced serial interface stop ?\n");
+		return -EPERM;
+	}
+
+	sitf->refcnt--;
+
+	if (sitf->refcnt)
+		return 0;
+
+	return regmap_clear_bits(sitf->regmap, MDF_SITFCR_REG, MDF_SITFCR_SITFEN);
+}
+EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_sitf_stop, "stm32-mdf-adc");
+
+static u8 stm32_mdf_sitf_clk_get_parent(struct clk_hw *hw)
+{
+	struct stm32_mdf_sitf *sitf = container_of(hw, struct stm32_mdf_sitf, mux);
+	unsigned int val;
+
+	if (regmap_read(sitf->regmap, MDF_SITFCR_REG, &val))
+		return U8_MAX;
+
+	return FIELD_GET(MDF_SITFCR_SCKSRC_MASK, val);
+}
+
+/* Parent indices match the SCKSRC register encoding. */
+static int stm32_mdf_sitf_clk_set_parent(struct clk_hw *hw, u8 index)
+{
+	struct stm32_mdf_sitf *sitf = container_of(hw, struct stm32_mdf_sitf, mux);
+
+	return regmap_update_bits(sitf->regmap, MDF_SITFCR_REG, MDF_SITFCR_SCKSRC_MASK,
+				  FIELD_PREP(MDF_SITFCR_SCKSRC_MASK, index));
+}
+
+static const struct clk_ops stm32_mdf_sitf_clk_ops = {
+	.get_parent = stm32_mdf_sitf_clk_get_parent,
+	.set_parent = stm32_mdf_sitf_clk_set_parent,
+	.determine_rate = clk_hw_determine_rate_no_reparent,
+};
+
+static int stm32_mdf_sitf_register_clk(struct device *dev, struct stm32_mdf_sitf *sitf)
+{
+	static const char *const parents[] = { STM32_MDF_CCK0, STM32_MDF_CCK1 };
+
+	char *name __free(kfree) = NULL;
+	int ret;
+
+	name = kasprintf(GFP_KERNEL, "%s-sitf%u", dev_name(dev), sitf->id);
+	if (!name)
+		return -ENOMEM;
+
+	sitf->mux.init =
+		CLK_HW_INIT_PARENTS(name, parents, &stm32_mdf_sitf_clk_ops, CLK_SET_PARENT_GATE);
+	ret = devm_clk_hw_register(dev, &sitf->mux);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to register %s\n", name);
+
+	sitf->sck = devm_clk_hw_get_clk(dev, &sitf->mux, NULL);
+
+	return PTR_ERR_OR_ZERO(sitf->sck);
+}
+
+static int stm32_mdf_sitf_parse(struct device *dev, struct device_node *np,
+				struct stm32_mdf_sitf *sitf)
+{
+	const char *str;
+	int ret, mode;
+	u32 idx, sitfcr;
+
+	ret = of_property_read_u32(np, "reg", &idx);
+	if (ret)
+		return dev_err_probe(dev, ret, "Could not get interface index for %pOF\n", np);
+
+	if (!idx || idx % 0x80) {
+		dev_err(dev, "Unexpected reg property value [%x]\n", idx);
+		return -EINVAL;
+	}
+
+	idx = idx / 0x80 - 1;
+	if (idx >= sitf->mdf->nbf) {
+		dev_err(dev, "Interface index %u out of range (%u interfaces)\n", idx,
+			sitf->mdf->nbf);
+		return -EINVAL;
+	}
+
+	ret = of_property_read_string(np, "st,sitf-mode", &str);
+	if (ret)
+		return dev_err_probe(dev, ret, "Could not get interface mode for %pOF\n", np);
+
+	mode = match_string(stm32_mdf_sitf_modes, ARRAY_SIZE(stm32_mdf_sitf_modes), str);
+	if (mode < 0) {
+		dev_err(dev, "Unknown serial interface mode [%s]\n", str);
+		return mode;
+	}
+
+	sitf->mode = mode;
+	sitfcr = FIELD_PREP(MDF_SITFCR_SITFMOD_MASK, mode);
+
+	sitf->id = idx;
+	sitf->node = of_fwnode_handle(np);
+	spin_lock_init(&sitf->lock);
+
+	return regmap_update_bits(sitf->regmap, MDF_SITFCR_REG, MDF_SITFCR_SITFMOD_MASK, sitfcr);
+}
+
+static struct regmap *stm32_mdf_sitf_regmap_init(struct device *dev, struct clk *kclk,
+						 void __iomem *base, const char *name)
+{
+	const struct regmap_config config = {
+		.name = name,
+		.reg_bits = 32,
+		.val_bits = 32,
+		.reg_stride = sizeof(u32),
+		.max_register = MDF_SITFCR_REG,
+		.max_register_is_0 = true,
+		.fast_io = true,
+		/* SITFACTIVE is never read: cache SITFCR for system sleep. */
+		.num_reg_defaults_raw = 1,
+		.cache_type = REGCACHE_FLAT,
+	};
+
+	return stm32_mdf_regmap_init(dev, kclk, base, &config);
+}
+
+int stm32_mdf_sitf_init(struct device *dev, struct stm32_mdf *mdf)
+{
+	struct stm32_mdf_sitf *sitf;
+	void __iomem *base;
+	int ret;
+
+	for_each_available_child_of_node_scoped(dev_of_node(dev), child) {
+		char *name __free(kfree) = NULL;
+
+		if (!of_node_name_eq(child, "sitf"))
+			continue;
+
+		name = kasprintf(GFP_KERNEL, "%pOFP", child);
+		if (!name)
+			return -ENOMEM;
+
+		sitf = devm_kzalloc(dev, sizeof(*sitf), GFP_KERNEL);
+		if (!sitf)
+			return -ENOMEM;
+		sitf->dev = dev;
+		sitf->mdf = mdf;
+
+		base = devm_of_iomap(dev, child, 0, NULL);
+		if (IS_ERR(base))
+			return PTR_ERR(base);
+
+		sitf->regmap = stm32_mdf_sitf_regmap_init(dev, mdf->kclk, base, name);
+		if (IS_ERR(sitf->regmap))
+			return dev_err_probe(dev, PTR_ERR(sitf->regmap),
+					     "Failed to init SITF regmap\n");
+
+		ret = stm32_mdf_sitf_parse(dev, child, sitf);
+		if (ret)
+			return ret;
+
+		ret = stm32_mdf_sitf_register_clk(dev, sitf);
+		if (ret)
+			return ret;
+
+		list_add(&sitf->entry, &mdf->sitf_list);
+	}
+
+	return 0;
+}
diff --git a/drivers/iio/adc/stm32-mdf.h b/drivers/iio/adc/stm32-mdf.h
index f870d9c81169..7371e4227875 100644
--- a/drivers/iio/adc/stm32-mdf.h
+++ b/drivers/iio/adc/stm32-mdf.h
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/clk-provider.h>
 #include <linux/err.h>
 #include <linux/regmap.h>
 
@@ -22,6 +23,9 @@
 #define MDF_IPIDR_REG 0xff8
 #define MDF_SIDR_REG 0xffc
 
+/* Registers offsets relative to sitf base address */
+#define MDF_SITFCR_REG 0x00 /* 0x80 * x + offset */
+
 /* Registers offsets relative to filter base address */
 #define MDF_BSMXCR_REG 0x00 /* 0x84 * x + offset */
 #define MDF_DFLTCR_REG 0x04
@@ -180,8 +184,45 @@
 #define STM32_MDF_CCK0 "clk_cck0"
 #define STM32_MDF_CCK1 "clk_cck1"
 
+enum stm32_sitf_mode {
+	STM32_MDF_MODE_LF_SPI,
+	STM32_MDF_MODE_SPI,
+	STM32_MDF_MODE_MANCHESTER_R,
+	STM32_MDF_MODE_MANCHESTER_F,
+	STM32_MDF_MODE_NB,
+};
+
+/*
+ * struct stm32_mdf_sitf - STM32 MDF serial interface data
+ * @entry: serial interface list head
+ * @dev: pointer to parent device
+ * @regmap: regmap for register read/write
+ * @mdf: mdf common data pointer
+ * @node: serial interface node handle
+ * @mux: serial clock mux hardware
+ * @sck: sitf clock handle
+ * @lock: sitf state manegement lock
+ * @refcnt: sitf usage reference counter
+ * @id: serial interface index
+ * @mode: sitf mode
+ */
+struct stm32_mdf_sitf {
+	struct list_head entry;
+	struct device *dev;
+	struct regmap *regmap;
+	struct stm32_mdf *mdf;
+	struct fwnode_handle *node;
+	struct clk_hw mux;
+	struct clk *sck;
+	spinlock_t lock; /* Manage race conditions on sitf state */
+	unsigned int refcnt;
+	u32 id;
+	u32 mode;
+};
+
 /*
  * struct stm32_mdf - STM32 MDF driver common data (for all instances)
+ * @sitf_list: pointer to serial interfaces list
  * @filter_list: pointer to filter interfaces list
  * @kclk: kernel clock shared by the core and its children
  * @fproc: processing clock frequency
@@ -189,6 +230,7 @@
  * @nb_interleave: number of interleaved filters
  */
 struct stm32_mdf {
+	struct list_head sitf_list;
 	struct list_head filter_list;
 	struct clk *kclk;
 	unsigned long fproc;
@@ -227,4 +269,8 @@ int stm32_mdf_core_lock_kclk_rate(struct stm32_mdf *mdf);
 void stm32_mdf_core_unlock_kclk_rate(struct stm32_mdf *mdf);
 unsigned long stm32_mdf_core_get_cck(struct stm32_mdf *mdf);
 
+int stm32_mdf_sitf_init(struct device *dev, struct stm32_mdf *mdf);
+int stm32_mdf_sitf_start(struct stm32_mdf_sitf *sitf);
+int stm32_mdf_sitf_stop(struct stm32_mdf_sitf *sitf);
+
 #endif /* _STM32_MDF_H_ */

-- 
2.43.0

