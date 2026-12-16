Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB3E606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/nGh5mW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E40410E359;
	Wed, 16 Dec 2026 09:54:13 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7A6811268E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:48 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso14148345e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=L/nGh5mW8+tPU2yYSDdjjmQanyHhPlQqMSekEUPUXgcqBhmHoZ+5NoILAwb/s+4maD
 +YlmWdGA9UIhBXzE2L+dLYN+f1Upu3b+jK3OQWFnH3Kris7tyCp+n43L6SQ+4e3jocQY
 zhim8wMT/qIfqlTSD6Ui6VjKXVMNFpASAuP2puj3JGIgg8s2XyfQpDxxjJV7MQpBGjPl
 zyg0kjQnhkhjPeTFenezNb6/UDwITw0Dvyz02cR9d2Eet0ow+RjyraQo4J18nQ7XQ3V6
 8NmS9HBe1oYg5Hw6VkEfbqIurMM8dRcHhyHKgj+2wpWWSEnt93ddNR0qca638XyUljhZ
 5HzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414827; x=1798019627;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=RhEFPNOWZ+E1L+TY4dS+0W0KckF+hEh1dush0vxp3gYxcUbW2j/bnHfMrx/T0TKWu6
 W51kXPSzGG0uW6o2K17kaUzxIZ9Obynzi8Zu2a6SGearHasfHNyTVZE90Cqx4ha+0LY7
 QVHBRMwTEwIKN/WC9npvaXIieKDZ0/4mPWEbNbz2XeMHu3lhQyRwMp1BIDD5nmrFE1jw
 EqvPTRf5JSACMTK7SpwILuK9oTRjkjNGosVjVxwcSsa32H0uRBv2ootQhSKsu/5jPZ87
 EsOeWx7aywYPdS3Dg4n+rR6gN0u2XOMdaw4tG7xAGK5vUSyxbYULN2goyT0bEiKIXhjb
 dAyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFa5NkOv5wW2SUfwHnVuQ4ilVcIVy+nT1KDuNcy2aHBZubXEyuuq779pDmkX58ln3le1yyiAEIoDFU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyeTOA4AX7iwIOMZRViCulAg++2K110dbFBvWih4t/Vxe2E1Ee
 8wUxyI2BOjk4sPos+OTiSijF9Omk1JCZkZzMxw1+uxfVedu3xCcTU2sf
X-Gm-Gg: AZFdTZeuhaSMuYfzr0aCfNR/mCMHXq8ZgoXjS5IjZ44tDP2pEm4ZxA9anB5ojA7K268
 +USZ2oCqybWGoVmcjrj/NJML4aIvYZOV6VDBorXytBqpNDLadT6InYToEtMHn2TubH4OAnLvPz4
 CB86saxgq8vSvQJN10CPdh4bCgfxwJb38+j1crtD0/M2BzdFuZAlY32XWsuruWH1+45Y/f8vX/w
 4EK/R2xj1F6cSGhJ1iq9KSOLWJ6Cpkkhk/bhAAVVwHWtBAMgG6tUC8jRpUx6iDFrLKKCBVbkhFy
 sJlYCD8XEn4Poi0RSKz72h2UpfN4Bl8TWD7B9b5TpbNSa1iHZtJIRE53Ra1q8oZ+8dIdpN5ifG6
 9Jx6E4cpifYy8ap8K0B66zHse1qu5GX8A5Rkk4En1DESiFDpbxcUt3F+jIapdNZ5w9Q5uLipz3w
 7fz7GsknGHUn2MBTlEuVYUzaUPCpj/qbtvp2S5fF2hFjrxnQCb4ExqQQBMXgyEruyiA7HCUqCl8
 4MYOy5K9jqmGW+I2fbnK6Tn6C2cQAwatEU69GTwdZWA2rz98zMbELlHLZ8VTc61wT2xt5k5M/PN
 r1Pew8ZMHISlwX3UoZG66tsMdr5j9ebK+8o7W5YyFfH2QprPLmmwztpo8abjfLAnHTmiC4k9ag5
 Had/ROF83tIzeoxVaq07Q
X-Received: by 2002:a05:600c:a00d:b0:4bd:8175:c4ea with SMTP id
 5b1f17b1804b1-4bd92d06ba8mr35996665e9.7.1797414827152; 
 Wed, 16 Dec 2026 01:53:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:46 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 10:53:35 +0100
Message-Id: <20261216095343.2504526-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 7 ++++++-
 drivers/accel/rocket/rocket_core.h | 9 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 6 +++++-
 3 files changed, 20 insertions(+), 2 deletions(-)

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
index 0b7e82ae7..97c028879 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,14 @@
 
 #include "rocket_registers.h"
 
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
@@ -43,6 +51,7 @@ struct rocket_core {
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

