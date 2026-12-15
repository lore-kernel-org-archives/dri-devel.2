Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37BD606A331
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LdNDRT8f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 081D1112152;
	Tue, 15 Dec 2026 17:39:07 +0000 (UTC)
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazon11013045.outbound.protection.outlook.com
 [40.107.162.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A9B811213A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:38:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lA7fSceJlKgoBEoMQgyK6U8tPRGhnGa65Fz3kCw6I56tRWcIm0uAQ3EPy4I8nyAFhjF10nuQ9aC5T8u3ENKUFg5TYY3kaa+rgcNdf1rTHsz90Uy7SC4etjWhkr5JEBS2+wd9Z28ve/68Ch6l1nDKcskMMBx4t6ZXwIOyMtoJ9BComcBc+P454UiiUxLVkq1xOmGN1YM/+8Dk2IFp//eSiya+6xUPBEoZIPpB1VJC3Illg7AuFaRvEe5+hVeLl80lfIBFiIvMwQvw9Wt/GvSTcN7u16zhI+kuhKt1dXNRZD2cEqjNmsRfoHIKyarv6nb5QLVFH7XFItI1FfAvRd1Rwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6wg9kn9RTS9ku9jaw4W25GoKNwxC9QtuDMzLXGCttRQ=;
 b=QHnBcIsREdRI0G9U1FLkS09IrhiaD+18x+g+aKD4pTceKwULpNXpnzpbP9Hlfl6k/JRSa+bJa02v3KBwzoLwLss5BlHzhu+lGi23LUsdLGulLUc+r6VQ9/WSzdQ/DdJWpaT915nlVRik4fiZc7YqhBSr37hUxOLXRdIphreQ2o65Z/Kxa1FXb19dxHsGQNY6O+sZ17Tz1NTPVX9ZGidXT8k9VvltEsEzQhJpxsz37vcqFGllHFV/M3ZCluHzCMtxPxyY5kMaVr6eoA7oGC0D5x7AGwslk5Q839w+7dfU3alOf6Y8yMtbbqwY/VmpKAqwMihrllpLpWak4aTdz9v5CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6wg9kn9RTS9ku9jaw4W25GoKNwxC9QtuDMzLXGCttRQ=;
 b=LdNDRT8foe7A9U0esaFLZtnq3K7BnbIhMbRKQsP2hiB6eCQdpJpXY6SIarHl7FCb9IWTKTp5L3MXNx4OFkdfwfbdpot4S23t5qPDVGwXc4lDZQ8lER/phMRJGIHBra8mEyPL6T8MhnG7CmkyzbyhxSTMqHM5S2n05H/VXkQoX8GU8AOjtJG1VG5xpxPFu/q/kbt1/7bT72XFq7VL0VLr3Jub0wwgPJ1cwPUsVIMKSLy7QQfRhF3E49QBjEadxdaFSov8THgGFx/B1rKeRfx0I6addM0JNszLjD6CjAzT7KyRTvOKHCev4pXcLCUHV5Ah79um+nEAjE7ld6GybL+4MA==
Received: from AS9PR06CA0590.eurprd06.prod.outlook.com (2603:10a6:20b:486::14)
 by PA2PR10MB8990.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:426::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Tue, 15 Dec
 2026 17:38:33 +0000
Received: from AMS0EPF00000569.eurprd02.prod.outlook.com
 (2603:10a6:20b:486:cafe::7b) by AS9PR06CA0590.outlook.office365.com
 (2603:10a6:20b:486::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 17:38:33 +0000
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
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 17:38:33 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:39:56 +0100
Received: from localhost (10.252.17.104) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 18:38:32 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 15 Dec 2026 18:38:12 +0100
Subject: [PATCH v3 07/12] iio: adc: stm32-mdf: add direct iio conversion
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-upstream_mdf_v2-v3-7-62589170d6fd@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS0EPF00000569:EE_|PA2PR10MB8990:EE_
X-MS-Office365-Filtering-Correlation-Id: c3ee503a-3f32-4f35-547b-08df5ad23ddf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|82310400026|376014|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|921020|18092099006|18002099003|22082099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: zOEOM6wlvGhPiLPYe8CPXfoeaF5japY5bF9euZevun95ODOiEKFatKNZgbLOg3sOyWWXWFjcTPXS2ukzfCAvjca8AiHWcVckFPjxiQXrkCpFaJcFq7QLQUvWmDctk3WrkY3pIlRPDlTVvMmbbFzdDgCpKExlibR4FRDpGUGZFUTwmo+MnM9Ho90vNNoxJnIf3syHJ9Zkya4vd0SVb1hmVy62Smxv+0a3vbPEcaHF6ffkM8YZHr4sGcMJV1ClMtQ8N6aGlX4fooqfpaHzdSHnC6c3IcBUkIKOKFWQyonHmbiM4rbShT6W7eBbeaSsWrgQKnBLR4PInG96y8+cYg+tpPZ1B6Fl93bvPW0zi9QCPeYRPQDnSYXwSYKjthYxzhuPHmcNblcmbc1sUUVs4l2JJN9TbEGR8MHva7g6+eI2K20IVB3R6QLp+WuU42OXk+uSW6I937AbwHLPrGZhe92pUORA5Le3ksmquc/caGoEm0evR2IO3qdDmjDSNSGUDGwg22TixVwDIoXV8RA3yG0b0+lh2th/M9Frdx7WrJyLbhjJJnHabvsDz05+kSRztVO2crt54PT2P2e5nnmFMW5OoTbKmjZBar/NWH8W8IX4Cds1ikMz3hiW09v1AynBGsNPC2sGsVsj0zzGeVEfkAsTLVfrmA7gSgEsT18Pq5tXafuwRAzQP8Tv1sWTpSUlB/7HB7hIx2Zt07492jsthWrhlq3spmTm1L26xJdHHG1c+Yhg7AGgD0wothCKUvbPgbNP
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(921020)(18092099006)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lQExmyVnRMcUIsTk3t3stCRMSfAvltJ+QDbagrweQ2lDrtezN350c5i6vqK0NLfSROGhQKA8N7JKTOpCWcrt+lwVitgleEK8gh0oauTyTtvIga1zvxjjals9v/XWU+OqwcKE0cKEVogVFsYcSwsm3m1N1w84O9Bt/ORsS744iQWbKdL0fUcE1LbwZrSv0SbLLGB2BJA9auEVhBecPd6btp8yElVJTWFTikvqX8Cinn6RYUsiou5CTBOr2qcgx0MXv+ouu08TuKk7m0G7Qar7vrleZxK9ZnvoZJvhVOpxQavIMhvQ/lvy8AH+3nVwP4K/aFwg7+/Fql+WY5du3FrlqAPqPv1sgDwwF4hRCJrgj5dLIobC9ZD089Ok5sL4lXo5aw5WPoVHIuJduucKVpJKL8mW6HjfhkzMkaNKm0jMP/FjKiewgANzOeMNrcrDNaTg
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:38:33.7037 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3ee503a-3f32-4f35-547b-08df5ad23ddf
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF00000569.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8990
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

Add single-conversion acquisition and the IIO accessors for raw samples,
scale, offset, sampling frequency and channel labels. Obtain analog scale
and offset information from the associated IIO backend.

Coordinate the MDF core, serial interface and digital filters when starting
and stopping conversions.

Initialize channel and analog IIO backends.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 drivers/iio/adc/stm32-mdf-adc.c | 749 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 694 insertions(+), 55 deletions(-)

diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
index f4435856de1a..75da6742e705 100644
--- a/drivers/iio/adc/stm32-mdf-adc.c
+++ b/drivers/iio/adc/stm32-mdf-adc.c
@@ -25,6 +25,7 @@
 #include <linux/interrupt.h>
 #include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
@@ -75,7 +76,6 @@ struct stm32_mdf_adc_chan {
  * @dev: pointer to filter device
  * @mdf: pointer to mdf common data
  * @regmap: regmap pointer for register read/write
- * @node: pointer to filter node
  * @dma_chan: filter dma channel pointer
  * @channels: pointer to channel descriptors array
  * @dev_data: mdf device data pointer
@@ -112,7 +112,6 @@ struct stm32_mdf_adc {
 	struct device *dev;
 	struct stm32_mdf *mdf;
 	struct regmap *regmap;
-	struct fwnode_handle *node;
 	struct dma_chan *dma_chan;
 	struct stm32_mdf_adc_chan *channels;
 	const struct stm32_mdf_dev_data *dev_data;
@@ -316,17 +315,134 @@ static const struct regmap_config stm32_mdf_regmap_cfg = {
 	.fast_io = true,
 };
 
-static struct stm32_mdf_adc *stm32_mdf_get_filter_by_handle(struct stm32_mdf *mdf,
-							    struct fwnode_handle *node)
+/*
+ * The filter list only holds the probed interleaved filters [1..n]. Filter 0 probes once they are
+ * all listed, and links to them. The links unbind filter 0 first, so the list does not change while
+ * filter 0 is bound, and filter 0 walks it without locking. The lock serializes the list updates
+ * and filter 0 probe.
+ */
+static DEFINE_MUTEX(stm32_mdf_filter_lock);
+
+static int stm32_mdf_adc_link_interleave(struct stm32_mdf_adc *adc)
 {
-	struct stm32_mdf_adc *adc;
+	struct stm32_mdf_adc *adc_inter;
+	struct device_link *link;
+	unsigned int cnt = 0;
+
+	if (!MDF_IS_FILTER0(adc) || !adc->mdf->nb_interleave)
+		return 0;
+
+	guard(mutex)(&stm32_mdf_filter_lock);
+	list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry) {
+		link = device_link_add(adc->dev, adc_inter->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
+		if (!link)
+			return -EINVAL;
+
+		/* The filter may already be unbinding, before its remove callback. */
+		if (READ_ONCE(link->status) != DL_STATE_CONSUMER_PROBE)
+			return -EPROBE_DEFER;
+		cnt++;
+	}
+
+	if (cnt != adc->mdf->nb_interleave - 1)
+		return -EPROBE_DEFER;
+
+	return 0;
+}
+
+static bool stm32_mdf_adc_is_sync_master(struct device *dev)
+{
+	device_for_each_child_node_scoped(dev->parent, child) {
+		struct fwnode_handle *ref;
+		bool match;
+
+		ref = fwnode_find_reference(child, "st,sync", 0);
+		if (IS_ERR(ref))
+			continue;
+
+		match = ref == dev_fwnode(dev);
+		fwnode_handle_put(ref);
+		if (match)
+			return true;
+	}
+
+	return false;
+}
+
+static int stm32_mdf_adc_start_filter(struct stm32_mdf_adc *adc)
+{
+	struct stm32_mdf_adc *adc_inter;
+	struct stm32_mdf *mdf = adc->mdf;
+	unsigned int val;
+	int ret;
 
-	/* Look for filter data from filter node handle */
-	list_for_each_entry(adc, &mdf->filter_list, entry) {
-		if (adc->node == node)
-			return adc;
+	if (MDF_IS_FILTER0(adc))
+		list_for_each_entry(adc_inter, &mdf->filter_list, entry) {
+			ret = stm32_mdf_adc_start_filter(adc_inter);
+			if (ret)
+				return ret;
+		}
+
+	/* Check filter status. Bypass cache to access volatile MDF_DFLTCR_ACTIVE bit */
+	ret = regmap_read_bypassed(adc->regmap, MDF_DFLTCR_REG, &val);
+	if (ret)
+		return ret;
+	if (val & MDF_DFLTCR_ACTIVE) {
+		dev_err(adc->dev, "Filter [%d] is already running\n", adc->fl_id);
+		return -EBUSY;
 	}
-	return NULL;
+
+	return regmap_set_bits(adc->regmap, MDF_DFLTCR_REG, MDF_DFLTCR_DFLTEN);
+}
+
+static void stm32_mdf_adc_stop_filter(struct stm32_mdf_adc *adc)
+{
+	struct stm32_mdf_adc *adc_inter;
+	struct stm32_mdf *mdf = adc->mdf;
+
+	regmap_clear_bits(adc->regmap, MDF_DFLTCR_REG, MDF_DFLTCR_DFLTEN);
+
+	if (MDF_IS_FILTER0(adc))
+		list_for_each_entry(adc_inter, &mdf->filter_list, entry)
+			stm32_mdf_adc_stop_filter(adc_inter);
+}
+
+static int stm32_mdf_adc_filter_set_mode(struct stm32_mdf_adc *adc, bool cont)
+{
+	struct stm32_mdf_adc *adc_inter;
+	u32 mode;
+	int ret;
+
+	if (MDF_IS_FILTER0(adc)) {
+		list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry) {
+			ret = stm32_mdf_adc_filter_set_mode(adc_inter, cont);
+			if (ret)
+				return ret;
+		}
+	}
+
+	if (adc->synced || MDF_IS_INTERLEAVED_FILT(adc)) {
+		if (cont)
+			mode = STM32_MDF_ACQ_MODE_SYNC_CONT;
+		else
+			mode = STM32_MDF_ACQ_MODE_SYNC_SINGLE_SHOT;
+	} else {
+		if (cont)
+			mode = STM32_MDF_ACQ_MODE_ASYNC_CONT;
+		else
+			/*
+			 * The expected mode would be STM32_MDF_ACQ_MODE_ASYNC_SINGLE_SHOT here.
+			 * However, there is an instability depending on "bus/kernel clock ratio" in
+			 * this mode. Use STM32_MDF_ACQ_MODE_SYNC_SINGLE_SHOT mode along with TRGO
+			 * trigger, as a workaround.
+			 */
+			mode = STM32_MDF_ACQ_MODE_SYNC_SINGLE_SHOT;
+	}
+
+	dev_dbg(adc->dev, "Set mode [0x%x] on filter [%d]\n", mode, adc->fl_id);
+
+	return regmap_update_bits(adc->regmap, MDF_DFLTCR_REG, MDF_DFLTCR_ACQMOD_MASK,
+				  FIELD_PREP(MDF_DFLTCR_ACQMOD_MASK, mode));
 }
 
 static int stm32_mdf_adc_apply_filters_config(struct stm32_mdf_adc *adc, unsigned int scale)
@@ -338,19 +454,17 @@ static int stm32_mdf_adc_apply_filters_config(struct stm32_mdf_adc *adc, unsigne
 	/* Apply conf from filter0 to interleaved filters if any */
 	if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave) {
 		list_for_each_entry(adc_inter, &adc->mdf->filter_list, entry) {
-			if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc_inter)) {
-				adc_inter->datsrc = adc->datsrc;
-				adc_inter->cicmode = adc->cicmode;
-				adc_inter->decim_cic = adc->decim_cic;
-				adc_inter->nbdis = adc->nbdis;
-				adc_inter->hpf_cutoff = adc->hpf_cutoff;
-				adc_inter->rsflt_bypass = adc->rsflt_bypass;
-
-				ret = stm32_mdf_adc_apply_filters_config(adc_inter, scale);
-				if (ret)
-					return ret;
-				cnt++;
-			}
+			adc_inter->datsrc = adc->datsrc;
+			adc_inter->cicmode = adc->cicmode;
+			adc_inter->decim_cic = adc->decim_cic;
+			adc_inter->nbdis = adc->nbdis;
+			adc_inter->hpf_cutoff = adc->hpf_cutoff;
+			adc_inter->rsflt_bypass = adc->rsflt_bypass;
+
+			ret = stm32_mdf_adc_apply_filters_config(adc_inter, scale);
+			if (ret)
+				return ret;
+			cnt++;
 		}
 		if (cnt != adc->mdf->nb_interleave - 1) {
 			dev_err(adc->dev, "Interleaved filter number [%d] / expected [%d]\n", cnt,
@@ -488,11 +602,14 @@ static int stm32_mdf_adc_set_filters_config(struct iio_dev *indio_dev, unsigned
 		max = DIV_ROUND_CLOSEST_ULL(max,  10);
 	}
 
-	adc->dflt_max = max;
+	i = stm32_mdf_adc_apply_filters_config(adc, scale);
+	if (i)
+		return i;
 
+	WRITE_ONCE(adc->dflt_max, max);
 	dev_dbg(dev, "DFLT maximum output [%d]\n", adc->dflt_max);
 
-	return stm32_mdf_adc_apply_filters_config(adc, scale);
+	return 0;
 }
 
 static int stm32_mdf_adc_check_clock_config(struct stm32_mdf_adc *adc, unsigned long sck_freq,
@@ -523,7 +640,7 @@ static int stm32_mdf_adc_check_clock_config(struct stm32_mdf_adc *adc, unsigned
 	return error;
 }
 
-static int __maybe_unused mdf_adc_set_samp_freq(struct iio_dev *indio_dev)
+static int mdf_adc_set_samp_freq(struct iio_dev *indio_dev)
 {
 	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
 	struct device *dev = &indio_dev->dev;
@@ -611,7 +728,7 @@ static int __maybe_unused mdf_adc_set_samp_freq(struct iio_dev *indio_dev)
 	if (ret < 0)
 		goto err;
 
-	adc->sample_freq = DIV_ROUND_CLOSEST(sck_freq, decim_ratio);
+	WRITE_ONCE(adc->sample_freq, DIV_ROUND_CLOSEST(sck_freq, decim_ratio));
 	adc->decim_ratio = decim_ratio;
 
 	return 0;
@@ -632,6 +749,508 @@ static int __maybe_unused mdf_adc_set_samp_freq(struct iio_dev *indio_dev)
 	return ret;
 }
 
+static int stm32_mdf_adc_start_mdf(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int ret;
+
+	ret = clk_prepare_enable(adc->sitf->sck);
+	if (ret < 0) {
+		dev_err(&indio_dev->dev, "Failed to enable clock %s\n",
+			__clk_get_name(adc->sitf->sck));
+		return ret;
+	}
+
+	ret = mdf_adc_set_samp_freq(indio_dev);
+	if (ret < 0)
+		goto err;
+
+	ret = stm32_mdf_core_start_mdf(adc->mdf);
+	if (ret < 0)
+		goto err;
+
+	return 0;
+
+err:
+	clk_disable_unprepare(adc->sitf->sck);
+
+	return ret;
+}
+
+static void stm32_mdf_adc_stop_mdf(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+
+	stm32_mdf_core_stop_mdf(adc->mdf);
+
+	clk_disable_unprepare(adc->sitf->sck);
+}
+
+static int stm32_mdf_adc_start_conv(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int ret;
+
+	ret = stm32_mdf_sitf_start(adc->sitf);
+	if (ret < 0)
+		return ret;
+
+	ret = stm32_mdf_adc_start_filter(adc);
+	if (ret < 0)
+		goto stop_filter;
+
+	if (adc->trgo) {
+		ret = stm32_mdf_core_trigger(adc->mdf);
+		if (ret < 0)
+			goto stop_filter;
+	}
+
+	return 0;
+
+stop_filter:
+	stm32_mdf_adc_stop_filter(adc);
+	stm32_mdf_sitf_stop(adc->sitf);
+
+	return ret;
+}
+
+static void stm32_mdf_adc_stop_conv(struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+
+	stm32_mdf_adc_stop_filter(adc);
+
+	stm32_mdf_sitf_stop(adc->sitf);
+}
+
+static int stm32_mdf_channel_parse_properties(struct iio_dev *indio_dev, struct fwnode_handle *node,
+					      struct iio_chan_spec *ch)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct iio_backend *backend;
+	const char *label = fwnode_get_name(node);
+	int ret;
+	u32 channel, stu = 0;
+
+	ret = fwnode_property_read_u32(node, "reg", &channel);
+	if (ret < 0) {
+		dev_err(&indio_dev->dev, "Failed to read channel index: [%d]\n", ret);
+		return ret;
+	}
+	if (channel >= adc->mdf->nbf)
+		return -EINVAL;
+	ch->channel = channel;
+
+	if (fwnode_property_present(node, "label")) {
+		/* label is optional */
+		ret = fwnode_property_read_string(node, "label", &label);
+		if (ret < 0) {
+			dev_err(&indio_dev->dev, " Error parsing 'label' for idx %d\n",
+				ch->channel);
+			return ret;
+		}
+	}
+	adc->channels[ch->scan_index].channel_name = label;
+
+	/* settling-time-us is optional */
+	if (fwnode_property_present(node, "settling-time-us")) {
+		/*
+		 * The settling time is relevant only for the first channel. In case of interleaved
+		 * channels, the settling time of the first configured channel, is applied to other
+		 * channels.
+		 */
+		if (!ch->scan_index) {
+			ret = fwnode_property_read_u32(node, "settling-time-us", &stu);
+			if (ret < 0) {
+				dev_err(&indio_dev->dev, "Failed to read settling time: [%d]\n",
+					ret);
+				return ret;
+			}
+
+			adc->stu = stu;
+		}
+	}
+
+	if (adc->dev_data->type == STM32_MDF_IIO) {
+		backend = devm_iio_backend_fwnode_get(adc->dev, NULL, node);
+		if (IS_ERR(backend))
+			return dev_err_probe(adc->dev, PTR_ERR(backend), "Failed to get backend\n");
+		adc->channels[ch->scan_index].backend = backend;
+	}
+
+	return ret;
+}
+
+static int stm32_mdf_adc_chan_init_one(struct iio_dev *indio_dev, struct fwnode_handle *node,
+				       struct iio_chan_spec *ch, int idx)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int ret;
+
+	ch->type = IIO_VOLTAGE;
+	ch->indexed = 1;
+	ch->scan_index = idx;
+
+	ret = stm32_mdf_channel_parse_properties(indio_dev, node, ch);
+	if (ret < 0) {
+		dev_err(&indio_dev->dev, "Failed to parse channel [%d]\n", idx);
+		return ret;
+	}
+
+	if (adc->dev_data->type == STM32_MDF_IIO) {
+		ch->info_mask_separate = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
+					 BIT(IIO_CHAN_INFO_OFFSET);
+		ch->scan_type.shift = 8;
+	}
+
+	ch->info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	ch->scan_type.sign = 's';
+	ch->scan_type.realbits = STM32_MDF_DATA_RES;
+	ch->scan_type.storagebits = 32;
+
+	return 0;
+}
+
+static int stm32_mdf_adc_chan_init(struct iio_dev *indio_dev, struct iio_chan_spec *channels)
+{
+	struct fwnode_handle *child;
+	int chan_idx = 0, ret;
+
+	device_for_each_child_node(indio_dev->dev.parent, child) {
+		/* Skip the child nodes with a compatible. (e.g. DAI node for audio) */
+		if (fwnode_property_present(child, "compatible"))
+			continue;
+
+		ret = stm32_mdf_adc_chan_init_one(indio_dev, child, &channels[chan_idx], chan_idx);
+		if (ret < 0) {
+			fwnode_handle_put(child);
+			return dev_err_probe(indio_dev->dev.parent, ret,
+					     "Channels [%d] init failed\n", chan_idx);
+		}
+
+		chan_idx++;
+	}
+
+	return chan_idx;
+}
+
+static int stm32_mdf_adc_single_conv(struct iio_dev *indio_dev,
+				     const struct iio_chan_spec *chan, int *res)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	long timeout;
+	bool save_trgo = adc->trgo;
+	int ret;
+
+	reinit_completion(&adc->completion);
+
+	ret = stm32_mdf_adc_start_mdf(indio_dev);
+	if (ret < 0)
+		return ret;
+
+	ret = stm32_mdf_adc_filter_set_mode(adc, false);
+	if (ret)
+		goto err_conv;
+
+	ret = regmap_set_bits(adc->regmap, MDF_DFLTIER_REG, MDF_DFLTIER_FTHIE_MASK);
+	if (ret < 0)
+		goto err_conv;
+
+	/* Force trgo as a workaround for STM32_MDF_ACQ_MODE_ASYNC_SINGLE_SHOT mode */
+	adc->trgo = true;
+
+	ret = stm32_mdf_adc_start_conv(indio_dev);
+	if (ret < 0) {
+		regmap_update_bits(adc->regmap, MDF_DFLTIER_REG, MDF_DFLTIER_FTHIE_MASK, 0);
+		goto err_conv;
+	}
+
+	timeout = wait_for_completion_interruptible_timeout(&adc->completion, STM32_MDF_TIMEOUT_MS);
+
+	regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG, MDF_DFLTIER_FTHIE_MASK);
+
+	if (timeout == 0) {
+		dev_err(&indio_dev->dev, "Timeout reached on channel [%d]", chan->channel);
+		ret = -ETIMEDOUT;
+		goto stop_conv;
+	} else if (timeout < 0) {
+		ret = timeout;
+		goto stop_conv;
+	} else {
+		ret = IIO_VAL_INT;
+	}
+
+	if (MDF_IS_INTERLEAVED_FILT(adc))
+		*res = adc->buffer[chan->scan_index];
+	else
+		*res = adc->buffer[0];
+	*res >>= chan->scan_type.shift;
+
+stop_conv:
+	stm32_mdf_adc_stop_conv(indio_dev);
+
+err_conv:
+	adc->trgo = save_trgo;
+
+	stm32_mdf_adc_stop_mdf(indio_dev);
+
+	return ret;
+}
+
+static int stm32_mdf_adc_write_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
+				   int val, int val2, long mask)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	unsigned long old_rate;
+	int ret = 0;
+
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ || val <= 0 || val2)
+		return -EINVAL;
+
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
+	old_rate = adc->requested_sample_freq;
+	/* Set requested_sample_freq right now, as used by mdf_adc_set_samp_freq() */
+	adc->requested_sample_freq = val;
+
+	if (adc->dev_data->type == STM32_MDF_IIO) {
+		ret = stm32_mdf_core_lock_kclk_rate(adc->mdf);
+		if (!ret) {
+			ret = mdf_adc_set_samp_freq(indio_dev);
+			stm32_mdf_core_unlock_kclk_rate(adc->mdf);
+		}
+	}
+
+	if (ret)
+		adc->requested_sample_freq = old_rate;
+
+	return ret;
+}
+
+static int stm32_mdf_adc_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
+				  int *val, int *val2, long mask)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	int idx = chan->scan_index;
+	int max = BIT(STM32_MDF_DATA_RES - 1) - 1;
+	int dflt_max = READ_ONCE(adc->dflt_max);
+	int scale, offset;
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
+		if (adc->channels[idx].backend) {
+			ret = iio_backend_enable(adc->channels[idx].backend);
+			if (ret)
+				return ret;
+		}
+
+		ret = stm32_mdf_adc_single_conv(indio_dev, chan, val);
+
+		if (adc->channels[idx].backend)
+			iio_backend_disable(adc->channels[idx].backend);
+
+		return ret ? ret : IIO_VAL_INT;
+	}
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		*val = READ_ONCE(adc->sample_freq);
+		if (!*val)
+			return -EAGAIN;
+
+		return IIO_VAL_INT;
+
+	case IIO_CHAN_INFO_SCALE:
+		/*
+		 * Vconv = (raw + offset) * scale.
+		 * (For direct reads, raw value already includes the right shift).
+		 * scale = Vref * k / 2^res (denominator is managed through FRACTIONAL_LOG2 type)
+		 * k correspond to the ratio between max resolution and actual filter maximum
+		 * k = max / dflt_max
+		 * max = 2^(res - 1) - 1
+		 * max_dflt = D^N * gain_lin * gain_rsflt
+		 * scale = Vref * max / dflt_max
+		 */
+		if (adc->channels[idx].backend) {
+			if (!dflt_max)
+				return -EAGAIN;
+
+			ret = iio_backend_read_scale(adc->channels[idx].backend, chan, &scale,
+						     NULL);
+			if (ret < 0)
+				return ret;
+
+			*val = div_u64((u64)scale * max, dflt_max);
+
+			*val2 = chan->scan_type.realbits;
+			if (chan->differential)
+				*val *= 2;
+		} else {
+			return -EPERM;
+		}
+
+		return IIO_VAL_FRACTIONAL_LOG2;
+
+	case IIO_CHAN_INFO_OFFSET:
+		if (adc->channels[idx].backend) {
+			if (!chan->differential && !dflt_max)
+				return -EAGAIN;
+
+			ret = iio_backend_read_offset(adc->channels[idx].backend, chan, &offset,
+						      NULL);
+			if (ret < 0)
+				return ret;
+
+			*val = offset;
+			if (!chan->differential)
+				*val += dflt_max;
+		} else {
+			return -EPERM;
+		}
+
+		return IIO_VAL_INT;
+	}
+
+	return -EINVAL;
+}
+
+static int stm32_mdf_adc_read_label(struct iio_dev *indio_dev, const struct iio_chan_spec *chan,
+				    char *label)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	const char *name = adc->channels[chan->scan_index].channel_name;
+
+	return sysfs_emit(label, "%s\n", name);
+}
+
+static const struct iio_info stm32_mdf_info_adc = {
+	.write_raw = stm32_mdf_adc_write_raw,
+	.read_raw = stm32_mdf_adc_read_raw,
+	.read_label = stm32_mdf_adc_read_label,
+};
+
+static irqreturn_t stm32_mdf_irq(int irq, void *arg)
+{
+	struct iio_dev *indio_dev = arg;
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct regmap *regmap = adc->regmap;
+	unsigned int isr, ier, flags;
+
+	if (regmap_read(regmap, MDF_DFLTISR_REG, &isr))
+		return IRQ_NONE;
+	if (regmap_read(regmap, MDF_DFLTIER_REG, &ier))
+		return IRQ_NONE;
+
+	flags = isr & ier;
+	if (!flags)
+		return IRQ_NONE;
+
+	if (flags & MDF_DFLTISR_FTHF_MASK) {
+		unsigned int i, num_samples = 1;
+
+		if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave)
+			num_samples = adc->mdf->nb_interleave;
+
+		/*
+		 * Filter 0's FIFO holds the full scan in interleaved mode. Reading the data
+		 * register clears the IRQ status.
+		 */
+		for (i = 0; i < num_samples; i++)
+			if (regmap_read(regmap, MDF_DFLTDR_REG, &adc->buffer[i]))
+				goto handle_errors;
+
+		complete(&adc->completion);
+	}
+
+handle_errors:
+	if (flags & MDF_DFLTISR_DOVRF_MASK) {
+		dev_warn(&indio_dev->dev, "Data overflow detected\n");
+		regmap_write(regmap, MDF_DFLTISR_REG, MDF_DFLTISR_DOVRF_MASK);
+	}
+
+	if (flags & MDF_DFLTISR_RFOVRF_MASK) {
+		dev_warn(&indio_dev->dev, "Reshape filter overrun detected\n");
+		regmap_write(regmap, MDF_DFLTISR_REG, MDF_DFLTISR_RFOVRF_MASK);
+	}
+
+	if (flags & MDF_DFLTISR_SATF_MASK) {
+		dev_warn(&indio_dev->dev, "Saturation detected\n");
+		regmap_write(regmap, MDF_DFLTISR_REG, MDF_DFLTISR_SATF_MASK);
+
+		/* Notify only once */
+		regmap_clear_bits(adc->regmap, MDF_DFLTIER_REG, MDF_DFLTIER_SATIE_MASK);
+	}
+
+	return IRQ_HANDLED;
+}
+
+static int stm32_mdf_adc_init(struct device *dev, struct iio_dev *indio_dev)
+{
+	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
+	struct iio_chan_spec *ch = NULL;
+	struct fwnode_handle *child;
+	unsigned int num_ch = 0;
+	int ret;
+
+	device_for_each_child_node(dev, child) {
+		if (!fwnode_property_present(child, "compatible"))
+			num_ch++;
+	}
+
+	if (num_ch) {
+		/* Filter0 may have several channels in interleaved mode */
+		if (num_ch > 1) {
+			if (!MDF_IS_FILTER0(adc)) {
+				dev_err(dev, "Too many channels for filter [%d]\n", adc->fl_id);
+				return -EINVAL;
+			} else if (num_ch != adc->mdf->nb_interleave) {
+				dev_err(dev, "Unexpected channels number for filter0: [%d]\n",
+					num_ch);
+				return -EINVAL;
+			}
+		}
+
+		ch = devm_kcalloc(dev, num_ch, sizeof(*ch), GFP_KERNEL);
+		if (!ch)
+			return -ENOMEM;
+
+		adc->channels = devm_kcalloc(dev, num_ch, sizeof(*adc->channels), GFP_KERNEL);
+		if (!adc->channels)
+			return -ENOMEM;
+
+		ret = stm32_mdf_adc_chan_init(indio_dev, ch);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "Channels init failed\n");
+		num_ch = ret;
+	}
+
+	indio_dev->num_channels = num_ch;
+	indio_dev->channels = ch;
+
+	init_completion(&adc->completion);
+
+	return 0;
+}
+
+static const struct stm32_mdf_dev_data stm32h7_mdf_adc_data = {
+	.type = STM32_MDF_IIO,
+	.init = stm32_mdf_adc_init,
+};
+
+static const struct of_device_id stm32_mdf_adc_match[] = {
+	{
+		.compatible = "st,stm32mp25-mdf-adc",
+		.data = &stm32h7_mdf_adc_data,
+	},
+	{}
+};
+MODULE_DEVICE_TABLE(of, stm32_mdf_adc_match);
+
 static int stm32_mdf_get_sitf(struct device *dev, struct stm32_mdf_adc *adc,
 			      struct fwnode_handle *sitf_node)
 {
@@ -697,9 +1316,7 @@ static int stm32_mdf_get_filters_config(struct device *dev, struct stm32_mdf_adc
 
 static int stm32_mdf_adc_parse_properties(struct device *dev, struct stm32_mdf_adc *adc)
 {
-	struct stm32_mdf_adc *adcm;
 	struct fwnode_handle *sitf_node;
-	struct fwnode_handle *filt_node;
 	struct fwnode_reference_args args;
 	int ret, stream, buf_size = 1;
 	u32 idx, bsmx, val;
@@ -720,24 +1337,12 @@ static int stm32_mdf_adc_parse_properties(struct device *dev, struct stm32_mdf_a
 		dev_err(dev, "Wrong filter index [%d]\n", adc->fl_id);
 		return -EINVAL;
 	}
-	adc->node = dev_fwnode(dev);
-
-	if (device_property_present(dev, "st,sync")) {
-		filt_node = fwnode_find_reference(dev_fwnode(dev), "st,sync", 0);
-		if (IS_ERR(filt_node)) {
-			dev_err(dev, "Failed to get filter sync handle %ld\n", PTR_ERR(filt_node));
-			return PTR_ERR(filt_node);
-		}
-		adc->synced = true;
 
-		adcm = stm32_mdf_get_filter_by_handle(adc->mdf, filt_node);
-		fwnode_handle_put(filt_node);
-		if (!adcm)
-			return dev_err_probe(dev, -EPROBE_DEFER, "Failed to get filter synchro\n");
+	adc->synced = device_property_present(dev, "st,sync");
 
-		/* The Synchronized master filter is the TRGO trigger source */
-		adcm->trgo = true;
-	}
+	/* The Synchronized master filter is the TRGO trigger source */
+	if (stm32_mdf_adc_is_sync_master(dev))
+		adc->trgo = true;
 
 	if (device_property_present(dev, "st,delay")) {
 		ret = device_property_read_u32(dev, "st,delay", &val);
@@ -801,25 +1406,21 @@ static int stm32_mdf_adc_parse_properties(struct device *dev, struct stm32_mdf_a
 	adc->datsrc = STM32_MDF_DATSRC_BSMX;
 
 	/* Configure BSMXCR */
-	ret = regmap_update_bits(adc->regmap, MDF_BSMXCR_REG, MDF_BSMXCR_BSSEL_MASK,
-				 FIELD_PREP(MDF_BSMXCR_BSSEL_MASK, bsmx));
-	if (ret)
-		return ret;
-
-	list_add(&adc->entry, &adc->mdf->filter_list);
-
-	return 0;
+	return regmap_update_bits(adc->regmap, MDF_BSMXCR_REG, MDF_BSMXCR_BSSEL_MASK,
+				  FIELD_PREP(MDF_BSMXCR_BSSEL_MASK, bsmx));
 }
 
 static int stm32_mdf_adc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct stm32_mdf_adc *adc;
+	const struct stm32_mdf_dev_data *dev_data;
 	struct iio_dev *iio;
 	struct resource *res;
 	void __iomem *base;
-	int ret;
+	int ret, irq;
 
+	dev_data = device_get_match_data(dev);
 	iio = devm_iio_device_alloc(dev, sizeof(*adc));
 	if (!iio) {
 		dev_err(dev, "Failed to allocate IIO device\n");
@@ -841,11 +1442,45 @@ static int stm32_mdf_adc_probe(struct platform_device *pdev)
 	if (IS_ERR(adc->regmap))
 		return dev_err_probe(dev, PTR_ERR(adc->regmap), "Failed to init regmap\n");
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return dev_err_probe(dev, irq, "Failed to get IRQ\n");
+
 	ret = stm32_mdf_adc_parse_properties(dev, adc);
 	if (ret)
 		return ret;
 
+	ret = regmap_write(adc->regmap, MDF_DFLTIER_REG, 0);
+	if (ret)
+		return ret;
+
+	ret = devm_request_irq(dev, irq, stm32_mdf_irq, 0, pdev->name, iio);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to request IRQ\n");
+
+	iio->info = &stm32_mdf_info_adc;
+	iio->name = dev_name(dev);
+
 	adc->dev = dev;
+	adc->dev_data = dev_data;
+	ret = stm32_mdf_adc_link_interleave(adc);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to link interleaved filters\n");
+
+	ret = dev_data->init(dev, iio);
+	if (ret < 0)
+		return ret;
+
+	if (!MDF_IS_INTERLEAVED_FILT_NOT_0(adc)) {
+		ret = iio_device_register(iio);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to register IIO device: %d\n", ret);
+	}
+
+	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc)) {
+		guard(mutex)(&stm32_mdf_filter_lock);
+		list_add(&adc->entry, &adc->mdf->filter_list);
+	}
 
 	return 0;
 }
@@ -858,12 +1493,16 @@ static void stm32_mdf_adc_remove(struct platform_device *pdev)
 	if (!MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
 		iio_device_unregister(indio_dev);
 
-	list_del(&adc->entry);
+	if (MDF_IS_INTERLEAVED_FILT_NOT_0(adc)) {
+		guard(mutex)(&stm32_mdf_filter_lock);
+		list_del(&adc->entry);
+	}
 }
 
 static struct platform_driver stm32_mdf_adc_driver = {
 	.driver = {
 		.name = "stm32-mdf-adc",
+		.of_match_table = stm32_mdf_adc_match,
 	},
 	.probe = stm32_mdf_adc_probe,
 	.remove = stm32_mdf_adc_remove,

-- 
2.43.0

