Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3A7606A6AC
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kME9fijk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 075E910FD76;
	Tue, 15 Dec 2026 10:43:50 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7A2710F9FA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:35 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso458684f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331414; x=1797936214; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
 b=kME9fijkDsBKX7KSuOJy4Zz/6owWp5OSrc50lQDDlZLFML5g0MeoHaGOsDIX+yK2C4
 XGsSuu7hUS00svUmIWggdIwgEe/UZsnFBR0/ctldVHk4W5RrwqyNJRfLqzK8+0udu/KQ
 O+mHoochjky3I1ccsRkjWN78VAa5YDJ83sDx/Ur2CBqwyc8iTnYNQpBvvt0DzQErIq2o
 aiyLLw0DnpK79mc3ftN+4DXKBZMs4PMKnw8XrnHgc6FKlIYTf3ZfCIYU4Wg4nDQm6yI8
 C9ErvU5UE1dVrQWhZRIwTu9NLPCaK4m788BWxSP8+p0lZsTRnwcmVxZpJgxDcj978jK0
 uOsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331414; x=1797936214;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
 b=rQGQiVW45wfWkdIxl4T2bz/1biCzEUQHltCQbrZbtFz8O2VEAUg211Nu4C979J76Lc
 gs5Qp0mknVlNJELdKeCbbYPZDZt5X6nyy8rs85cwzMMbmotMGvF8arHnqTiTaC1clYAz
 G8DEvevqU8kCMVOgOibEHTtREeHuYhRzOcso55b7yUWbD8FvI/5RncsJ/ObKCCr4GR75
 MwD3pIleHv2avfPRKtD7q/w3/ZHSorvJHvZ/VAhGuPZDksYzddxwMHbwYnTxaiboe9rC
 bV+pmiIIEPM9kM8rPHi8X3n/sy7HZ7oIC140AYrXHfxH/dfeJTL9r480lR4rQ5FKjHUB
 qYPg==
X-Forwarded-Encrypted: i=1;
 AL+hErHN9C2TvxBxQMxQyLsXOFl1TYg12rXlnUmvjIEY/3Ys9uIp+pyDWw1FtCmLEifNMCpDjfngjav/qI4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8dd5NF+xZQrYjfvaiCiU9IbQVlR5apd7GxWppBE/xMxyDwBEiG
 YoGJxbagGUdacKCiIYK1vGsRjnVkwUufkBAnTGu1z/M5ADhUv6gQsz5u
X-Gm-Gg: AZFdTZeLshziJFim5nXyZgmYyX3+F0+szc/2mddA3hZ+vvCCd6Y03ASdtAWQXLFCbDN
 SKYE142SuYJeAMRRdNrsMF2uloOyb2P8yUGbKok4fOQVe+2kPgBoydPzDzWZ222d0d1x59cigVZ
 Wlmtjcq2lz7PhlZlztMh4zxFWYPlUlUtWgyGGuOruOfWAT+E/r7RvFobTdtADEqYEE7tjVYtRfx
 /Wei8ttBM6JZ3/fknjdMfEpRxlGIj2cKFL2qj2+thILhxrOpNucTfvGQ5it6SbJVUlwYV2a0adK
 olu71ZUO4/l+W3FnRbl1iEEKcyt5o48NAxIbpbE2LcMNhc/5Y8X8yEj1+BCLYb2o4AriP26dfcn
 muaiGYPVhyZByqO+EbbRMwgBNTYjoVpWdFbp7Y2wpA/GsJWFKcuacr6EMvEHZFGQGW57XyHwRE3
 vIgeASwiWyIaBhtgD0UG4byZNKwguC+llLHhyVhguG6W0CcxDGc5wf8ThBoYwVyoZRC/I7P0kUX
 cLzloKufIYch00y/8/pjqmYkkqpkVgbevCVmR4rvAmAGV4kTpsQDzNeKhkifg/Hm9m9T7ZIKoEt
 zRwz0nvzB3sY2bEnDpW9JEz9UWsuYqXjXojnFqs+z18v9nIDKps3v8/ghhOMHCr4RTST7yCJLiI
 =
X-Received: by 2002:a05:600c:c167:b0:4bd:88e5:58aa with SMTP id
 5b1f17b1804b1-4bd88e558cdmr64088445e9.15.1797331414240; 
 Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:33 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/15] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 15 Dec 2026 11:43:18 +0100
Message-Id: <20261215104332.1959585-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  7 ++++++-
 drivers/accel/rocket/rocket_core.h | 11 +++++++++++
 drivers/accel/rocket/rocket_drv.c  |  6 +++++-
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4b..bacd4456d 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -21,6 +22,10 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
+	core->soc_data = of_device_get_match_data(dev);
+	if (!core->soc_data)
+		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
+
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
@@ -56,7 +61,7 @@ int rocket_core_init(struct rocket_core *core)
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(core->soc_data->dma_bits));
 	if (err)
 		return err;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7..f9939cf24 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,16 @@
 
 #include "rocket_registers.h"
 
+struct rocket_core;
+
+/**
+ * struct rocket_soc_data - per-SoC configuration data
+ * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ */
+struct rocket_soc_data {
+	unsigned int dma_bits;
+};
+
 #define rocket_pc_readl(core, reg) \
 	readl((core)->pc_iomem + (REG_PC_##reg))
 #define rocket_pc_writel(core, reg, value) \
@@ -43,6 +53,7 @@ struct rocket_core {
 	 * the devicetree.
 	 */
 	unsigned int index;
+	const struct rocket_soc_data *soc_data;
 
 	int irq;
 	void __iomem *pc_iomem;
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20ede..306962f0c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -242,8 +242,12 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3588_soc_data = {
+	.dma_bits = 40,
+};
+
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
-- 
2.39.5

