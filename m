Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1AB606A689
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlOvDkP/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78D5A10EF69;
	Thu, 17 Dec 2026 00:17:59 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64EE010EE86
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:43 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso80171f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466662; x=1798071462; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=WlOvDkP/WzAzwQ3tcobZkHA/WPH5eXCzFLW0Mrl8uJqo1du7Mkzq0Qm2wpvwBuAc8y
 5/QGh4i89FwvW+1Ho7EaaKoQkld3m2HqReIaPj5D/alSTXd6yQ9iSsLkTjnt3+hz6fz4
 isCp49wXVuziDUuSYxNnQ7/y3CQmRHYIL2Yyh/sErjJINYcJTLu3z80vunAr3vqQvdTh
 gQOZFZXqyMfxA50JXJOLF6qvH/Eq/obf34tS6koyEm2K8aFDfdjuQcwLQz+G/ZfbEIxb
 MW61eoA6z4rN8F5YpUQVCvhnEdZpYCC6lJHV7fCRDg+or2Fwv7ip1OiC6I6+VzcObs8x
 kzsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466662; x=1798071462;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=O3R9NViEy9XKcWn7XyUy1sieA+EousFfmEXf+2nkdTqecobxLU+usbXzpFynu7SaAZ
 cGjWFTUiHqc2diith6OjMSIRcpSisCWsPfQD6My3kGgbSd/zVSZzn4GrlSIKxBW0lYIK
 XTxoU3t2OVrer46djUjDeCV20ZhgQRevTx+TrPfdxkOcmhXYwehIHjDPS/JRucgeAlqO
 jgRScJDsi3ZgUW1BCz3pqS5Fr+Few/xLXIVYAFi1/l4UsMys935G4v+Jy2b1PqEEBsWk
 MUu1TUloHdIlGTPJz3e8SZqTEVGbEbRu5S8mEi8BAOUx4SV/T2cKxYNKqj3h5SGnrDLC
 LPyw==
X-Forwarded-Encrypted: i=1;
 AL+hErHUeely2m0pCESgLplVghrFvj18uz3ICBdYyL/KCEcn/ZwDkrd17lg+xFI5+OAnSAaad4kuUAH6wFg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHD8BA6HxRGwk7NCbz0sOlMS1Z0uYnFsvtMbULimgq7d4Oa0oBo
 d/sJBouI2K5yzv08naEe3X9uwKmEupG7yw2WO0g00nxopMy00ymTYqZc
X-Gm-Gg: AZFdTZcGcmYSiJdEHnuU6uMqdm8I87z9lGXSi5IawOappN/IgsX/OTtbD8t5uLHG0PS
 ynyxqFGXcEXK0jpslqhHy/Jh0ZYqel1ncz5zyWVZPa9UnSVLFKOY932hP69bD0PXlgqyBhIFmAG
 ijyou6+YkL4DZbKzeuOA4wzhVodbAb4KB+wKufBn3lzosONmwuGo87LszGrQ7xSQr4g4aLzAiz4
 4wQqFRf5WmZV68QyYIA0nF+oFB+caLV2ehQwerMK+tsU5Vd9pw15zJQf1Aeqnu4PX/RJqsMBu52
 SiAcQVTVXDLjs7IVfqu1heDN3KLtTunqlCJqp8YB9gxuV8/FX5v5GAqRUuwj5yQSD1tYCtHBnvx
 Swi4HjXXzFR/2WAESiWFYHXA3EKF/N0FSYl7vCECJHrAqMhMHDyETJzJjq3tnzjFFOmBC0jkeRA
 L7zknb3x4AeA7pvbXiZ+a9Lt1tz7oDgfyCekSJe+4y+ZLxE8R7pRHLSFdwXRBCcgv+EJvezxg3t
 LplnQk1lnhiVmb3bhKx/HqILXhXQ26O8s0yzJbxeOgPlkzl7473ONbEZjISG/KskPM7flFrX9WK
 y8zky5bBZO1cHiLZrVrT4FfERfvQWNgdI2p/rXVDMMVqFXmsen5NtRVtxw3UOEbBWlRTKvsvzOB
 OWPp4zP+XxY9aTnyTf1vlNniE
X-Received: by 2002:a5d:5d82:0:b0:4e7:365e:2819 with SMTP id
 ffacd0b85a97d-4ec1cfe4e69mr239146f8f.26.1797466661775; 
 Wed, 16 Dec 2026 16:17:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:41 -0800 (PST)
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
Subject: [PATCH v8 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Thu, 17 Dec 2026 01:17:27 +0100
Message-Id: <20261217001735.3242899-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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

