Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D76D606A6BC
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPYztTiw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 805FD10F4FF;
	Wed, 16 Dec 2026 08:12:02 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34C4B10FDB6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:51 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4eb1151b3easo75508f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408709; x=1798013509; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
 b=qPYztTiwB/8W+tPg0okzAn/mlF1EWZ9isGHECk5vVj7BU/+U0I7buBosyM9xIVg7SQ
 09m19+y67WzX/mGq14kRjqJ2yohrADu9/O6mGq7bvj4dT9rCUJV0XC9j6ztf6sISpe/f
 Ur0YiKtQuyM7PmSx4xwXqsy4iq0bDrw8cHUZkgQR/ohrSaSCebjni6VckBXjg1Ds0Xnz
 E75DkUDGAQUGVWHYkzYPh+wTkTRJPCr+hoJ9q7qPtJb7PGt9uM+qwNy9/HntEoCSY5Cu
 6FP+fCdwYtnUUrbh6fkzSCdpJpzvHRVVbKL7I7B3VkncyDd62kNKbtHDZFEy/dAuACwJ
 dCdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408709; x=1798013509;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
 b=glThuzaDFcYeZ9YoKaaqkf5B1dkVdUihmb1Hz2eNNHBd50yEBP4OmvRxhg3P8LOSRm
 Qbk7i9MqX7nbjDpGuyN9II5ed79pz75iZIyoBHjPxNBsKE4UAN+258G+ypLJjVpdJpqq
 /HGszrO+0oV9M/HFBasCN9lVUf/+YZ5iXFp9mdMPG8OGdJYYXDbu2EFszvgY7UJUYuMD
 c5BcmXCC5620XDn4tMpVtXj6DmLfVOqNLimtsEnGGYa1AQwdA+0y0/0j/sC0yDmcZCQB
 IDmONnuwOY2ynegjZw7onxBjrTxrifPJ90CAopViWU3UO2udC9EGWWBUGIuwe8lFG7Nq
 MeJg==
X-Forwarded-Encrypted: i=1;
 AL+hErFRNP2PRE4QYhNwAlFDNsffOI+7dCgNGQOyIod/8LLexID0J4rhIDHuR9jZzYHloXQtDrcBNf0Qb/M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBRRbBkKTAya5LuMlgJ+x7iw+SLh103JuMfveeigrpRUAIITOf
 oV5WsQYhKcBlAb8r49JEqxmhYfClCRVcd1/7b+FDJnRpZ2mjgdjdy3RM
X-Gm-Gg: AZFdTZcCMwPK73SK57SCOhySzEADRqqVUa67E2EsTOzDcGQGz8JrCVce33NYnqyhGgc
 7koKnadK3+Sc1j5esp3o8crEuaWWoMVnrVQHr0iD+0G044emZbK7UaU9O+KK/I0H/PfTfBA1wps
 WY7buVo+SWTmwUcpBIyxqLzhMH54/04EHgG+likxrjDM4oMC9ukTnv0xmhGl5qF7C6Rl//QlwB6
 qtk6m3xriX30u8k7nN1bSXteQ2y8UWREFlSjNYZxEty9FHU2FQ45E26bOOUu9ACNqWnOefsXOUl
 Tet6WqoQaUxxYsiGoWfcAh/ajdfKHyDrBeEAH97DTWjZFDvefxMXGrLszhguavjmToUUt+ZUGKz
 /joh7fxNpmUrKiIxmK0JruMHagJJCo3bcMsd5K8dHs9CFALvbBxO+Hzrd1985QwcDtNWIynqntq
 ypiF7jqJBN9xnn7s9QDv6/NlpWPbURtgJFd/M3FSgHNPIWQBKzS0oO8keoTngNL2dQwTmAwTqbW
 d9jorHZ37wAiuPY/ThkurA4cd7Gz31HJVLdpNZFOFJTC4VkzsJq7CDo636Gg1X5JLtTXqQS0maC
 TSuq6DgVRaqiybp/mE9xJ9N5Mb25y/eF96MjhUEpkV0JArOsWkFWy/buTkUoGb0Tvyq0W1qT/6Y
 q7qhkSsVxY3OpNqqvOjHkKsiytFG+C2Xc5O1KCaWAMQ==
X-Received: by 2002:a05:6000:2011:b0:4b7:66fb:b15d with SMTP id
 ffacd0b85a97d-4ea7f47eeb5mr2540509f8f.11.1797408709441; 
 Wed, 16 Dec 2026 00:11:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:48 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 09:11:35 +0100
Message-Id: <20261216081143.2332759-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

