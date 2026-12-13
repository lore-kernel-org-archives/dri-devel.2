Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1EB60707BE
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK/yzJwn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D17310E2AE;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96A0F10E26F
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:34:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7CA4C45087;
 Sun, 13 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150893;
 b=S6AvrEux/DTaGekw3NCS6RiyinQIksqOmT/9X8LWmKCodJwG14FMR+DaFvx3ftD5uHgH
 EDN3v7ESA59ntHk2GDDOsYvOOWzbqChusDZvO0MI+HBnGexPcazBfNZmra45UwQQPHmMp
 q/i/yyeOmoFPfGtuIhYBfGZn6X5dRkf41lSaq+LCBTBGQir/hkku6M8gTqKpBI/Kpjbyh
 fO6Cs9yOa9VPe+gfx2jPRuSx+cDclB1QGHxy/u3LyKg5lwHh7O2rbvSQeDInbFBFGfes6
 PC9Wwf+bvHtkJO/nRuloEPC2i8wlgr/2qLqlvIrVH3pQh4gRyZtL9cVyM2RrdAUrISQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150893;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=l54LRnU7MEHMTiiB/eRtk+h2X32uWMh6/TCA0oBlkn4=;
 b=n5uwB05SBjbLeQTYuVxb078Rco3W90lsYfKR56U554zG2Z/3/YtZY0OIeM6GJG1SL6a1
 5gWG3s/Awm0Y1X6cCmCoE6SM7l0OMrAOG6sBn6cEfNOoChZTvYvHGs8CMTUK+Jb8sEzoN
 rbeZdz3+stdC6NrMTg7IpnaCjhzOD9FalY81BOhErRtKrWh1RTK9TPKH3joEWCRWfmXCU
 vi5ZPXAYaUMbRhCem/Ayq97rnd/oNllxC5RbtfzUE11C+eHJ7TMXbCy8azFPMKQDN/lWA
 i5mxXb6l3b3g9gNN4Nde7O0AUMhuCXsT0Pdg3iovI3F9PGYBaWzQQ6U22dYR0hKyxsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A68351F01811;
 Sun, 13 Dec 2026 08:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150893;
 bh=l54LRnU7MEHMTiiB/eRtk+h2X32uWMh6/TCA0oBlkn4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DK/yzJwnAOvTAfeQ9/bSxtGOYjbz2vfZfR9j2ZX5OcMZ066mmwybuuosNqydrYQgl
 S64Z74nu679YYmKNogJIuL9FdcVZAdC0SQpOt3slsw01RrHnC7+LXZjP5w8zhCxXNq
 EkqXT4zBgX+b5C/+UdqU99arVvUceOYHxq6t2LSUzowH6YFJw3N0/qHfFlbtljm4Xd
 w3GfP8gNTHTEt/gH1DXB6+NcsPuV/1q3PHGUlLBtbfEYH86IMunHaoQYOMRwY4oyAP
 3uWmdRfTr/pulgaAGAitCEf9qWi+AQ4lcaFh2bhutQ+TdlkQHJpWetNasY5LymHNjq
 ooLBInnQ6CdUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9176253396;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:42 +0530
Subject: [PATCH 5/6] pmdomain: mediatek: mtk-mfg: Move the firmware ABI to
 the variant
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-gpu-v1-5-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
In-Reply-To: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=6373;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=V03GPXKV98FeMt5/6pnTU7iJGMZvZ6TKsSmCZ+LvwUw=;
 b=2B72ytGLcJlieIUVIZGHPwvfwcgj/ZwB1Jdc5XUg2DlzLXDhjhTGJL/2Hgg6Ggue2D0r6TXtk
 Z7o6xYc8b3nAfVAzZKoU7M/kawwhZjLexALk48akWxsmETvpQp1hRle
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Older GPUEB firmware, as on the MT6983, has a different IPI message
format and command set, and a different shared memory layout.

Move the IPI commands and the shared memory offsets to the variant data,
and factor out sending an IPI and waiting for its reply. Also clear a
reply that arrived after its request timed out before sending the next
request, so that it isn't taken for the reply to that one.

No functional change otherwise.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 72 +++++++++++++++++++++-------
 1 file changed, 56 insertions(+), 16 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index a52e71b3912a..8607da69caf4 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -284,7 +284,19 @@ struct mtk_mfg_variant {
 	unsigned int num_regulators;
 	/** @turbo_below: opp indices below this value are considered turbo */
 	unsigned int turbo_below;
+	/** @ipi_timeout_ms: how long to wait for a GPUEB reply */
+	unsigned int ipi_timeout_ms;
+	/** @reg_freq_gpu: shared memory offset of current GPU freq in kHz */
+	u16 reg_freq_gpu;
+	/** @reg_freq_stack: shared memory offset of current stack freq in kHz */
+	u16 reg_freq_stack;
+	/** @reg_shader_present: shared memory offset of the shader core mask */
+	u16 reg_shader_present;
 	int (*init)(struct mtk_mfg *mfg);
+	int (*init_shared_mem)(struct mtk_mfg *mfg);
+	int (*read_opp_tables)(struct mtk_mfg *mfg);
+	int (*power_control)(struct mtk_mfg *mfg, bool enabled);
+	int (*set_oppidx)(struct mtk_mfg *mfg, unsigned int opp_idx);
 };
 
 static inline struct mtk_mfg *mtk_mfg_from_genpd(struct generic_pm_domain *pd)
@@ -307,7 +319,7 @@ static unsigned long mtk_mfg_recalc_rate_gpu(struct clk_hw *hw,
 {
 	struct mtk_mfg *mfg = container_of(hw, struct mtk_mfg, clk_core_hw);
 
-	return readl(mfg->shared_mem + GF_REG_FREQ_OUT_GPU) * HZ_PER_KHZ;
+	return readl(mfg->shared_mem + mfg->variant->reg_freq_gpu) * HZ_PER_KHZ;
 }
 
 static unsigned long mtk_mfg_recalc_rate_stack(struct clk_hw *hw,
@@ -315,7 +327,7 @@ static unsigned long mtk_mfg_recalc_rate_stack(struct clk_hw *hw,
 {
 	struct mtk_mfg *mfg = container_of(hw, struct mtk_mfg, clk_stack_hw);
 
-	return readl(mfg->shared_mem + GF_REG_FREQ_OUT_STK) * HZ_PER_KHZ;
+	return readl(mfg->shared_mem + mfg->variant->reg_freq_stack) * HZ_PER_KHZ;
 }
 
 static const struct clk_ops mtk_mfg_clk_gpu_ops = {
@@ -420,6 +432,33 @@ static int mtk_mfg_eb_off(struct mtk_mfg *mfg)
 	return 0;
 }
 
+/* Send @msg on the gpufreq channel and wait for the reply to land in rx_data */
+static int mtk_mfg_ipi_xfer(struct mtk_mfg *mfg, void *msg)
+{
+	struct device *dev = &mfg->pdev->dev;
+	unsigned long wait;
+	int ret;
+
+	/*
+	 * A reply that arrived after a previous request timed out has already
+	 * completed rx_done: don't take it for the reply to this one.
+	 */
+	reinit_completion(&mfg->gf_mbox->rx_done);
+
+	ret = mbox_send_message(mfg->gf_mbox->ch, msg);
+	if (ret < 0) {
+		dev_err(dev, "Cannot send GPUFreq IPI command: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	wait = wait_for_completion_timeout(&mfg->gf_mbox->rx_done,
+					   msecs_to_jiffies(mfg->variant->ipi_timeout_ms));
+	if (!wait)
+		return -ETIMEDOUT;
+
+	return 0;
+}
+
 /**
  * mtk_mfg_send_ipi - synchronously send an IPI message on the gpufreq channel
  * @mfg: pointer to this driver instance's private &struct mtk_mfg
@@ -434,20 +473,13 @@ static int mtk_mfg_eb_off(struct mtk_mfg *mfg)
 static int mtk_mfg_send_ipi(struct mtk_mfg *mfg, struct mtk_mfg_ipi_msg *msg)
 {
 	struct device *dev = &mfg->pdev->dev;
-	unsigned long wait;
 	int ret;
 
 	msg->magic = mfg->ipi_magic;
 
-	ret = mbox_send_message(mfg->gf_mbox->ch, msg);
-	if (ret < 0) {
-		dev_err(dev, "Cannot send GPUFreq IPI command: %pe\n", ERR_PTR(ret));
+	ret = mtk_mfg_ipi_xfer(mfg, msg);
+	if (ret)
 		return ret;
-	}
-
-	wait = wait_for_completion_timeout(&mfg->gf_mbox->rx_done, msecs_to_jiffies(500));
-	if (!wait)
-		return -ETIMEDOUT;
 
 	msg = mfg->gf_mbox->rx_data;
 
@@ -624,7 +656,15 @@ static const struct mtk_mfg_variant mtk_mfg_mt8196_variant = {
 	.regulator_names = mtk_mfg_mt8196_regulators,
 	.num_regulators = ARRAY_SIZE(mtk_mfg_mt8196_regulators),
 	.turbo_below = 7,
+	.ipi_timeout_ms = 500,
+	.reg_freq_gpu = GF_REG_FREQ_OUT_GPU,
+	.reg_freq_stack = GF_REG_FREQ_OUT_STK,
+	.reg_shader_present = GF_REG_SHADER_PRESENT,
 	.init = mtk_mfg_mt8196_init,
+	.init_shared_mem = mtk_mfg_init_shared_mem,
+	.read_opp_tables = mtk_mfg_read_opp_tables,
+	.power_control = mtk_mfg_power_control,
+	.set_oppidx = mtk_mfg_set_oppidx,
 };
 
 static void mtk_mfg_mbox_rx_callback(struct mbox_client *cl, void *mssg)
@@ -724,7 +764,7 @@ static int mtk_mfg_power_on(struct generic_pm_domain *pd)
 
 	mfg->ipi_magic = readl(mfg->gpr + GPR_IPI_MAGIC);
 
-	ret = mtk_mfg_power_control(mfg, true);
+	ret = mfg->variant->power_control(mfg, true);
 	if (ret)
 		goto err_eb_off;
 
@@ -756,7 +796,7 @@ static int mtk_mfg_power_off(struct generic_pm_domain *pd)
 	struct device *dev = &mfg->pdev->dev;
 	int ret;
 
-	ret = mtk_mfg_power_control(mfg, false);
+	ret = mfg->variant->power_control(mfg, false);
 	if (ret) {
 		dev_err(dev, "power_control failed: %pe\n", ERR_PTR(ret));
 		return ret;
@@ -896,7 +936,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
 		return dev_err_probe(dev, PTR_ERR(nvdev), "Couldn't register nvmem provider\n");
 
 	cell.name = "shader-present";
-	cell.offset = GF_REG_SHADER_PRESENT;
+	cell.offset = mfg->variant->reg_shader_present;
 	cell.bytes = 4;
 	cell.np = of_get_child_by_name(dev->of_node, cell.name);
 
@@ -1006,13 +1046,13 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 		goto err_free_mbox;
 	}
 
-	ret = mtk_mfg_init_shared_mem(mfg);
+	ret = data->init_shared_mem(mfg);
 	if (ret) {
 		dev_err_probe(dev, ret, "Couldn't initialize EB shared memory\n");
 		goto err_power_off;
 	}
 
-	ret = mtk_mfg_read_opp_tables(mfg);
+	ret = data->read_opp_tables(mfg);
 	if (ret) {
 		dev_err_probe(dev, ret, "Error reading OPP tables from EB\n");
 		goto err_power_off;

-- 
2.56.1


