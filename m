Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F844606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdHCkf3F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0DD910EAD7;
	Sat,  2 Jan 2027 00:33:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A25AC10EB01
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:33:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8C2F74429B;
 Sat,  2 Jan 2027 00:33:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798850019;
 b=yItKs7UFR04MEraxK5XyxI1pr7vxGO8BX42/2W3R0EYpoWt6sVAelyx6p4OgNIJW07l1
 zF5DtwQerbXGzkA3SabfngBPugkexVsWjcsJo7QlULecx0fU3ZFykBDft6aj63AxzTw2E
 +RDG8gyci9O+85u9GgU0Si0wd2MQhZU6HGvWKSCWbnHmRskf7uDTGb/eI4vz2mllGp9lq
 /mSB1sJlsQibet2L1X/U5ft66cztA1FhkWBlbWe1r3186FuXvuhepZssW8EjPM93pD8Lf
 4gNQxxB7F3bcDhVeOpVpmrv5SNx0fU7+St8u7ir2ojdPkY9L5tV+VBM0fbT20wc6j2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798850019;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=sd4n3MhLWrBGlAONwBNTEH9jtDu4cPWhs7D+SpRilm8=;
 b=sG9FSEdxJxmuTOuzoRRnz5g7DlHGVdaTG5pjughtyxQpRyvcB1uOAMjvEhWovImKxLBu
 +OWBCGaMGn2h8rVRV/7TJC+wysxLCO8jKkzoiEiYzayKTXWAn6sNbdME42y1qol2U0GYj
 OxFjhvY6zIHjE1A1E+ZEMH8uivU9mdu2GbslROH+XGqoBT6oO4c2sozc84KVbhiXDZWlB
 LW+EGxKMw+xosbX/FyH5Roopp2V5HfZxFMyCs9D1xeYSd6ZccbKcsDfPyRJEa0yuwxBSg
 mdxW4pA4sLNkPgcQT/GdfMD0gKob1cidk9ojgrsY15mXs2wm5YoOIlXcqGRyxW5uCJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E1D971F000D0;
 Sat,  2 Jan 2027 00:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798850019;
 bh=sd4n3MhLWrBGlAONwBNTEH9jtDu4cPWhs7D+SpRilm8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ZdHCkf3FBi9mVUdU33KSlnxIy7BTFfJF000JsopH3Ghibl1EX9+qXjMA4xAesboMJ
 hJ6VvBA/jPBurBJmRsPI0TBuDc6AJsF/93T/wHBXB/i9jRH0PWaTlD9UTcG4imnFZy
 maNOY7om3WUfMjz+yL4jIPhE1eDEjd4soD0vRo0lgKKHIxs8Y0SXBuOqwiXGuqPH0f
 4SEYFRzkzUwgiVmppSgW8cYttoQE1LeYNc5t2EhDsB+/KfYhaEx2gdUUjglp+9rlwr
 PGQuHro3SnAGUlkVDb80zoHoCAE4LeYSnxiUWFIjeXyspvG5nUZGKzxwYYqCQvqIYx
 HhTPQeANzTd8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7013D593AB;
 Sat,  2 Jan 2027 00:33:38 +0000 (UTC)
From: Alex Novak via B4 Relay <devnull+alx.linux.dev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 01:33:39 +0100
Subject: [PATCH 2/2] drm/mediatek: rdma: configure direct-link ultra
 thresholds on MT8173
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-mt8173-disp-qos-v1-2-7e7a764fc3d4@gmail.com>
References: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
In-Reply-To: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Alex Novak <alx.linux.dev@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798850017; l=5066;
 i=alx.linux.dev@gmail.com; s=20261226; h=from:subject:message-id;
 bh=f4EM09oaPoHXgga4H3mr7lsswnVddjkkh3HfmMvbCVQ=;
 b=9YuDwpLvwkhVMFrZKvqf4QkgBB1nVJ9+AoV4VyDQaeC98FKF91pNjUWZCQiffcQ9y/VeEdJ1F
 7q3nXO+wRfRDV/RpY+CSCqEZjc5iPz81uimAN/eXxuPKmHOwLtrE89i
X-Developer-Key: i=alx.linux.dev@gmail.com; a=ed25519;
 pk=G7jVgBc7XKQx+3Ek60SH4eVBlzoE+8TqkQ686Par6xk=
X-Endpoint-Received: by B4 Relay for alx.linux.dev@gmail.com/20261226 with
 auth_id=2002
X-Original-From: Alex Novak <alx.linux.dev@gmail.com>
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
Reply-To: alx.linux.dev@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Novak <alx.linux.dev@gmail.com>

In direct-link mode, mtk_rdma_config() only sets the output-valid FIFO
threshold to 70% of the FIFO size and never programs
DISP_RDMA_MEM_GMC_SETTING_0, leaving the ultra and pre-ultra thresholds
at reset defaults. Under concurrent 1080p60 hardware video playback
(mtk-mdp and mtk-vcodec) on a 1536x2048@60 dual-DSI panel (Xiaomi Mi Pad
3 / MT8176), DISP_RDMA0 hits FIFO underflows (INT_STATUS bit 4 set,
FIFO_LOG = 0).

Add a .set_direct_link_ultra flag enabled for MT8173 and a helper
mtk_rdma_config_direct_link_ultra() to compute and program
DISP_RDMA_MEM_GMC_SETTING_0 using GENMASK()/FIELD_PREP() bitfield
definitions from the active mode consumption rate (worst-case 4 Bpp
XRGB8888, width * height * fps * 4 * 1.15 / 16 bytes per FIFO slot,
using 6/8/9 us windows for ultra-low, pre-ultra-low and pre-ultra-high).
Clamp all fields to stay within their 8-bit hardware ranges and below
fifo_size, and align the FIFO output-valid threshold to the programmed
GMC threshold (min(ultra_low + pre_ultra_low_ofs, fifo_slots - 1) * 16).

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/gpu/drm/mediatek/mtk_disp_rdma.c | 47 ++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_rdma.c b/drivers/gpu/drm/mediatek/mtk_disp_rdma.c
index 67bd9e1ca..3fe810768 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_rdma.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_rdma.c
@@ -5,8 +5,10 @@
 
 #include <drm/drm_fourcc.h>
 
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/component.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -45,6 +47,10 @@
 #define MEM_MODE_INPUT_SWAP				BIT(8)
 #define DISP_RDMA_MEM_SRC_PITCH			0x002c
 #define DISP_RDMA_MEM_GMC_SETTING_0		0x0030
+#define RDMA_PRE_ULTRA_THRESHOLD_HIGH_OFS		GENMASK(31, 24)
+#define RDMA_ULTRA_THRESHOLD_HIGH_OFS			GENMASK(23, 16)
+#define RDMA_PRE_ULTRA_THRESHOLD_LOW_OFS		GENMASK(15, 8)
+#define RDMA_ULTRA_THRESHOLD_LOW			GENMASK(7, 0)
 #define DISP_REG_RDMA_FIFO_CON			0x0040
 #define RDMA_FIFO_UNDERFLOW_EN				BIT(31)
 #define RDMA_FIFO_PSEUDO_SIZE(bytes)			(((bytes) / 16) << 16)
@@ -72,6 +78,7 @@ struct mtk_disp_rdma_data {
 	unsigned int fifo_size;
 	const u32 *formats;
 	size_t num_formats;
+	bool set_direct_link_ultra;
 };
 
 /*
@@ -181,6 +188,40 @@ void mtk_rdma_stop(struct device *dev)
 	rdma_update_bits(dev, DISP_REG_RDMA_GLOBAL_CON, RDMA_ENGINE_EN, 0);
 }
 
+static u32 mtk_rdma_config_direct_link_ultra(struct mtk_disp_rdma *rdma,
+					     struct cmdq_pkt *cmdq_pkt,
+					     unsigned int width,
+					     unsigned int height,
+					     unsigned int vrefresh,
+					     unsigned int fifo_size)
+{
+	/* Worst-case XRGB8888 (4 Bpp) in direct-link mode. */
+	unsigned int fps = vrefresh ? vrefresh : 60;
+	u32 fifo_slots = fifo_size / 16;
+	u64 consume = div_u64((u64)width * height * fps * 4 * 115, 16 * 100);
+	u32 ultra_low = div_u64(consume * 6, 1000000);
+	u32 pre_ultra_low = div_u64(consume * 8, 1000000);
+	u32 pre_ultra_high = div_u64(consume * 9, 1000000);
+	u32 pre_ultra_low_ofs, pre_ultra_high_ofs, gmc;
+
+	ultra_low = clamp_t(u32, ultra_low, 1, 0xff);
+	pre_ultra_low = min_t(u32, pre_ultra_low, fifo_slots - 1);
+	pre_ultra_high = min_t(u32, pre_ultra_high, fifo_slots - 1);
+	pre_ultra_low_ofs = pre_ultra_low > ultra_low ?
+			    min_t(u32, pre_ultra_low - ultra_low, 0xff) : 1;
+	pre_ultra_high_ofs = pre_ultra_high > pre_ultra_low ?
+			     min_t(u32, pre_ultra_high - pre_ultra_low, 0xff) : 1;
+
+	gmc = FIELD_PREP(RDMA_ULTRA_THRESHOLD_LOW, ultra_low) |
+	      FIELD_PREP(RDMA_PRE_ULTRA_THRESHOLD_LOW_OFS, pre_ultra_low_ofs) |
+	      FIELD_PREP(RDMA_ULTRA_THRESHOLD_HIGH_OFS, 1) |
+	      FIELD_PREP(RDMA_PRE_ULTRA_THRESHOLD_HIGH_OFS, pre_ultra_high_ofs);
+	mtk_ddp_write(cmdq_pkt, gmc, &rdma->cmdq_reg, rdma->regs,
+		      DISP_RDMA_MEM_GMC_SETTING_0);
+
+	return min_t(u32, ultra_low + pre_ultra_low_ofs, fifo_slots - 1) * 16;
+}
+
 void mtk_rdma_config(struct device *dev, unsigned int width,
 		     unsigned int height, unsigned int vrefresh,
 		     unsigned int bpc, struct cmdq_pkt *cmdq_pkt)
@@ -207,6 +248,11 @@ void mtk_rdma_config(struct device *dev, unsigned int width,
 	 * threhold will not overflow
 	 */
 	threshold = rdma_fifo_size * 7 / 10;
+	if (rdma->data->set_direct_link_ultra)
+		threshold = mtk_rdma_config_direct_link_ultra(rdma, cmdq_pkt,
+							      width, height,
+							      vrefresh,
+							      rdma_fifo_size);
 	reg = RDMA_FIFO_UNDERFLOW_EN |
 	      RDMA_FIFO_PSEUDO_SIZE(rdma_fifo_size) |
 	      RDMA_OUTPUT_VALID_FIFO_THRESHOLD(threshold);
@@ -386,6 +432,7 @@ static const struct mtk_disp_rdma_data mt8173_rdma_driver_data = {
 	.fifo_size = SZ_8K,
 	.formats = mt8173_formats,
 	.num_formats = ARRAY_SIZE(mt8173_formats),
+	.set_direct_link_ultra = true,
 };
 
 static const struct mtk_disp_rdma_data mt8183_rdma_driver_data = {

-- 
2.98.0


