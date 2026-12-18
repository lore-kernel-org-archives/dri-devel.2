Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3065D606A6A7
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt5l+x1H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FA84113B20;
	Fri, 18 Dec 2026 23:13:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D994A113ADC;
 Fri, 18 Dec 2026 23:12:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 68D4146095;
 Fri, 18 Dec 2026 23:12:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635568;
 b=nWV3J4kTelNV55oee0W98uXqVbCRoex7Prm8e2/8+9JH5pMl25ZTcF6vUYFFkr8WyTRm
 pQh/q5NkRXyCi/nGpvs9ohA97/syvQMZR+ETL5H0j3geQHPvaGy2ZCABjjEWRbARgVepZ
 ucaB1ENW9IOyhXj+eE/j5okNlSXuNQ4jYe5+qHoAam4WQos8QBAcnz4+EAXqy2WLcctfv
 Dk4F8Zb3H/EDAXpzOA3FgIhSQD3tdXT7uQ54hI8DiauakBEKmtchH/H7ejp5zNUSmIa4g
 YRL6yErGPo0MKy7QBNB+5pVdR7HXV0eYMUJkurhezOC6ImvPc+efqRntU60tD6TX6AQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635568;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=zdSKREof0V4ckw4axUME5UVmZOZQ4yjGbl8kaqxK8JQ=;
 b=H4G9k259fccX1WXqP4jDLNRDnNTE9T5xjgH903J7+nbZ9xWl8IO6CdSICvIlfToT6QiA
 W1LZsMeKU+OYfZiH/4j3Xq/H5HzbfFz/yqtRxaHJjAAzuqUQB0ySoHNbAQNIcTAqmIVfm
 6/KBaJ4wZIpJ0ICrhdgmLWsXoTabMEiDm4Grb1Uqr+F6axUGM/9Cgdo9MokIQ1tDh/MrV
 idsTH3sEqFGcapWjnW0rVoVOLUrvFoowHokW6B5x6sh8mVIKuYpCZjhGKZJWn9ZFRMvCT
 q2GUaBi47I/GI5+MU+BhfZvCbwGEdENh3Ld38uNzSc8xRNJrSZeHmyoqpH8G0MYJ1fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 557BA1F011CF;
 Fri, 18 Dec 2026 23:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635568;
 bh=zdSKREof0V4ckw4axUME5UVmZOZQ4yjGbl8kaqxK8JQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=nt5l+x1HclUCN6JkZExbFM3gY8dAgy1D5CYzDtK6/HB8yvC54S9WMxkXXoyjTv7XO
 IqHsjdcRTLvmFzwBHDWRTnl5kNa1LpQ8NDdy57SHjA4mGwDYYvv8Z6TuAV2neVRPqp
 H/gbSZIYibmwlfMbRh9WMXB4uw0GKM524lcwOcjhZeA7cUupc29TsINmrsp/MuYs1B
 D47XOsNpPGvAdHdPB3HB4LRC9VtX83QIQ6+2D/IFqUZua0Nmp9OD6Pz/UgpTFDLzbU
 sBjQmKnUViizLC+azDNYxxalJ+HMLHtt1cC8UBb3/p2ymhmoozqDuqYjJ2nHqmb7kY
 zjPryQL4wCOrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D9ECF555F2;
 Fri, 18 Dec 2026 23:12:25 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:16 +0200
Subject: [PATCH v16 50/70] cpufreq: qcom-osm: add SDM630 and SDM660 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-50-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9152;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tx2bG39R/IuCDMkcdW8njf8aYWfXlItSU+CVKPKnVLE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2+0WytuJdIGA0bf/ldZnsxLcnTs9+FBRWom
 i3aocgjpTuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9vgAKCRCLPIo+Aiko
 1VL9B/4vT0ZI5589Z5RspwWqo1EioSzDfeEAyHBAK98A7WV60FXYpREN9hE16XWvKQvPg4OWx/U
 bV9QxP/aJuHimQnVbzXpxt5W9juR+YLHgaM2TL2ljz5aiJ/f/U1/zctYkqUMuM2DWU3QH22HFzp
 16XzKUxJ9bpx23b7ES6+tUhXmnGIV2kRm9f77gAgZ4XvgSUIzBwlD8dhVtg8ZuwvcUHCdlUHoOP
 uEeFP/bO/UHWLsnw8waNlm72NIkkWDmPgQPACuK92S7KC2g60oa2GRxCwYMOHGLWYP1s+bLFHcA
 IblhVW93LGSQimTmNLUUzWHcr1zlLfFwlKxjhBPTQk32Ef+U
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

SDM630 and SDM660 have the same OSM as MSM8998, but the PLL override
values of their LUT rows don't follow the MSM8998 formula (neither the L
value rounding nor the band boundaries are consistent between
frequencies), their MEM-ACC steps are at other frequencies, some speed
bins never reach the third MEM-ACC level, and they have no ACD.

Take the PLL override values from a table when the SoC has one, program
the second MEM-ACC pair as the vendor driver does when only one
crossover exists, skip the ACD on SoCs without one, and add the SDM630
and SDM660 data. Enable the driver by default with the SDM660 GCC too.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/Kconfig.arm        |  13 ++--
 drivers/cpufreq/qcom-cpufreq-osm.c | 121 ++++++++++++++++++++++++++++++++-----
 2 files changed, 114 insertions(+), 20 deletions(-)

diff --git a/drivers/cpufreq/Kconfig.arm b/drivers/cpufreq/Kconfig.arm
index a5ee8ddc7476..dc9e788d2840 100644
--- a/drivers/cpufreq/Kconfig.arm
+++ b/drivers/cpufreq/Kconfig.arm
@@ -169,15 +169,16 @@ config ARM_QCOM_CPUFREQ_OSM
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on COMMON_CLK
 	depends on QCOM_CPRH
-	default MSM_GCC_8998
+	default MSM_GCC_8998 || SDM_GCC_660
 	select PM_OPP
 	select QCOM_SCM
 	help
-	  Support for the Operating State Manager (OSM) of MSM8998. Unlike on
-	  later SoCs, the boot firmware does not program it, so the driver
-	  builds its lookup table from the CPU OPP tables and the CPRh corners
-	  and sets up its sequencer, PLL overrides and Adaptive Clock
-	  Distribution before using it for CPU DVFS.
+	  Support for the Operating State Manager (OSM) of MSM8998, SDM630
+	  and SDM660. Unlike on later SoCs, the boot firmware does not
+	  program it, so the driver builds its lookup table from the CPU OPP
+	  tables and the CPRh corners and sets up its sequencer, PLL
+	  overrides and Adaptive Clock Distribution before using it for CPU
+	  DVFS.
 
 config ARM_RASPBERRYPI_CPUFREQ
 	tristate "Raspberry Pi cpufreq support"
diff --git a/drivers/cpufreq/qcom-cpufreq-osm.c b/drivers/cpufreq/qcom-cpufreq-osm.c
index 13741d242b44..4176cb893ea7 100644
--- a/drivers/cpufreq/qcom-cpufreq-osm.c
+++ b/drivers/cpufreq/qcom-cpufreq-osm.c
@@ -7,8 +7,8 @@
  * Copyright (C) 2020, AngeloGioacchino Del Regno
  *                     <angelogioacchino.delregno@somainline.org>
  *
- * The Operating State Manager (OSM) of MSM8998 is not programmed by the
- * boot firmware: build its lookup table from the CPU OPP
+ * The Operating State Manager (OSM) of MSM8998, SDM630 and SDM660 is not
+ * programmed by the boot firmware: build its lookup table from the CPU OPP
  * tables and the CPRh corners, and program its sequencer, PLL overrides and
  * the Adaptive Clock Distribution before using it for CPU DVFS.
  */
@@ -216,14 +216,59 @@ static const unsigned long msm8998_osm_pll_bands[] = {
 	1478400000, 1670400000, 1881600000, 2112000000,
 };
 
+/**
+ * struct qcom_osm_freq - OSM PLL override of one frequency
+ * @freq:     CPU frequency in Hz
+ * @override: OSM PLL override value
+ */
+struct qcom_osm_freq {
+	unsigned long freq;
+	u32 override;
+};
+
+/* The SDM630/SDM660 override values follow no rule */
+static const struct qcom_osm_freq sdm660_osm_freqs[] = {
+	{  300000000, 0x01200020 },
+	{  614400000, 0x03200020 },
+	{  633600000, 0x03200020 },
+	{  787200000, 0x04200020 },
+	{  883200000, 0x04250025 },
+	{  902400000, 0x04260026 },
+	{ 1094400000, 0x052e002e },
+	{ 1113600000, 0x052e002e },
+	{ 1344000000, 0x07380038 },
+	{ 1382400000, 0x07390039 },
+	{ 1401600000, 0x073a003a },
+	{ 1516800000, 0x073f003f },
+	{ 1536000000, 0x08400040 },
+	{ 1612800000, 0x09430043 },
+	{ 1670400000, 0x08450045 },
+	{ 1728000000, 0x09480048 },
+	{ 1747200000, 0x09480048 },
+	{ 1804800000, 0x094b004b },
+	{ 1843200000, 0x094c004c },
+	{ 1881600000, 0x094e004e },
+	{ 1958400000, 0x0a510051 },
+	{ 2016000000, 0x0a540054 },
+	{ 2150400000, 0x0b590059 },
+	{ 2208000000, 0x0b5c005c },
+	{ 2380800000, 0x0c630063 },
+	{ 2457600000, 0x0c660066 },
+	{ 2515200000, 0x0d680068 },
+};
+
 /**
  * struct qcom_osm_soc_data - SoC specific OSM data
+ * @osm_freqs:     OSM PLL programming per frequency, computed if NULL
+ * @num_osm_freqs: Number of entries in @osm_freqs
  * @memacc:        The two frequencies of each domain at which the memory
  *                 accelerator level steps up, the same for every speed bin
- * @acd:           Adaptive Clock Distribution configuration
+ * @acd:           Adaptive Clock Distribution configuration, if used
  * @pc_override:   Run frequency index 0 while a cluster is power collapsed
  */
 struct qcom_osm_soc_data {
+	const struct qcom_osm_freq *osm_freqs;
+	size_t num_osm_freqs;
 	unsigned long memacc[OSM_NUM_DOMAINS][2];
 	const struct qcom_osm_acd_cfg *acd;
 	bool pc_override;
@@ -245,14 +290,29 @@ static const char * const cprh_genpd_names[] = { "perf" };
 static unsigned long cpu_hw_rate, xo_rate;
 
 /**
- * qcom_osm_pll() - Compute the OSM PLL override of a frequency
- * @freq: CPU frequency in Hz
+ * qcom_osm_pll() - Get the OSM PLL override of a frequency
+ * @freq:     CPU frequency in Hz
+ * @override: Returns the value the OSM applies to the PLL for this frequency
  *
- * Returns: The value the OSM applies to the PLL for this frequency.
+ * Returns: Zero for success, -EINVAL if the frequency is not supported.
  */
-static u32 qcom_osm_pll(unsigned long freq)
+static int qcom_osm_pll(unsigned long freq, u32 *override)
 {
+	const struct qcom_osm_soc_data *soc_data = qcom_osm.soc_data;
 	u32 pll_lval, band;
+	size_t i;
+
+	if (soc_data->osm_freqs) {
+		for (i = 0; i < soc_data->num_osm_freqs; i++) {
+			if (soc_data->osm_freqs[i].freq != freq)
+				continue;
+
+			*override = soc_data->osm_freqs[i].override;
+			return 0;
+		}
+
+		return -EINVAL;
+	}
 
 	pll_lval = max_t(u32, OSM_PLL_OVERRIDE_MIN_LVAL,
 			 DIV_ROUND_CLOSEST(freq, OSM_PLL_OVERRIDE_REF));
@@ -261,7 +321,9 @@ static u32 qcom_osm_pll(unsigned long freq)
 		if (freq < msm8998_osm_pll_bands[band])
 			break;
 
-	return ((band + 1) << 24) | (pll_lval << 16) | pll_lval;
+	*override = ((band + 1) << 24) | (pll_lval << 16) | pll_lval;
+
+	return 0;
 }
 
 /**
@@ -526,7 +588,7 @@ static int qcom_osm_gen_params(struct device *cpu_dev,
 	int acc_uV = cpr_data->mem_acc_threshold_uV;
 	struct device *dev = &qcom_osm.pdev->dev;
 	unsigned long rate = 0;
-	int count, i;
+	int count, i, ret;
 
 	count = dev_pm_opp_get_opp_count(cpu_dev);
 	if (count < 2 || count > LUT_MAX_ENTRIES)
@@ -552,7 +614,10 @@ static int qcom_osm_gen_params(struct device *cpu_dev,
 		uV = dev_pm_opp_get_voltage(opp);
 		dev_pm_opp_put(opp);
 
-		row->override_val = qcom_osm_pll(rate);
+		ret = qcom_osm_pll(rate, &row->override_val);
+		if (ret)
+			return dev_err_probe(dev, ret, "No OSM PLL setting for %lu Hz\n", rate);
+
 		row->spare_val = qcom_osm_spare(index, rate);
 
 		if (lut->apm_vc < 0 && uV >= apm_uV)
@@ -656,7 +721,7 @@ static int qcom_osm_acd_init(struct device *cpu_dev,
 
 	snprintf(acd_resname, sizeof(acd_resname), "osm-acd%d", index);
 
-	if (!platform_get_resource_byname(pdev, IORESOURCE_MEM, acd_resname)) {
+	if (!acd || !platform_get_resource_byname(pdev, IORESOURCE_MEM, acd_resname)) {
 		dev_vdbg(cpu_dev, "Skipping ACD initialization.\n");
 		return 0;
 	}
@@ -794,12 +859,20 @@ static int qcom_osm_write_lut(struct device *cpu_dev,
 		acc_val[acc_idx++] = i;
 	}
 
-	if (acc_idx < SEQ_MEM_ACC_MAX_LEVELS) {
-		dev_err(&pdev->dev, "Only found %d of the two mem-acc crossovers\n",
-			acc_idx / 2);
+	if (acc_idx < 2) {
+		dev_err(&pdev->dev, "No mem-acc crossover found\n");
 		return -EINVAL;
 	}
 
+	/*
+	 * Some speed bins never reach MEM-ACC level 3. Program the second
+	 * pair the way the vendor driver does in that case.
+	 */
+	if (acc_idx < SEQ_MEM_ACC_MAX_LEVELS) {
+		acc_val[2] = 0;
+		acc_val[3] = 1;
+	}
+
 	/* Some MSM8998 parts need MEM-ACC switched one corner early */
 	if (lut->acc_vc >= 0) {
 		int acc_vc = lut->acc_vc;
@@ -1000,8 +1073,28 @@ static const struct qcom_osm_soc_data msm8998_soc_data = {
 	.pc_override = true,
 };
 
+static const struct qcom_osm_soc_data sdm630_soc_data = {
+	.osm_freqs = sdm660_osm_freqs,
+	.num_osm_freqs = ARRAY_SIZE(sdm660_osm_freqs),
+	.memacc = {
+		{ 1094400000, 1843200000 },
+		{ 1344000000, 2208000000 },
+	},
+};
+
+static const struct qcom_osm_soc_data sdm660_soc_data = {
+	.osm_freqs = sdm660_osm_freqs,
+	.num_osm_freqs = ARRAY_SIZE(sdm660_osm_freqs),
+	.memacc = {
+		{ 1113600000, 1843200000 },
+		{ 1401600000, 2208000000 },
+	},
+};
+
 static const struct of_device_id qcom_osm_match[] = {
 	{ .compatible = "qcom,msm8998-cpufreq-hw", .data = &msm8998_soc_data },
+	{ .compatible = "qcom,sdm630-cpufreq-hw", .data = &sdm630_soc_data },
+	{ .compatible = "qcom,sdm660-cpufreq-hw", .data = &sdm660_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, qcom_osm_match);

-- 
2.47.3


