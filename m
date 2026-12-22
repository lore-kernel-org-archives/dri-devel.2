Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5063E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQIZzS1x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC84C10EF8E;
	Tue, 22 Dec 2026 12:33:56 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B039910E4EC
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:45 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so5296795e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942824; x=1798547624; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=YQIZzS1xXLGni8OJuYp6Cp7LR+N4vq2gvVRZrDtiUgCtYVYD7Q/EK7G7yNoaiNKX9O
 ESEGKvtSYnZvrbv7Pn/RFgJSFAKk7D+arwyVOd9Scu9SEomk5US7XSmsrbF7WlgKUufz
 CZxMRYYx/WeMfmYf1rV9AvlTlpBkSNNQShIfnO9VYKiXRqRr7Wgynhsx3zLoJPXdyoLH
 vQS3V3GGpsfeuhxqRODQVViMaBAk1w/etowYruaPlvURQgVtRtKxSSxCBY/EyxPOT6CX
 UF9MxFsAra3DRRSwwSJsED7DC8Zk6P7szLAW4xUC2YYRUbLOQEszyOLh/po3cHpxy0fq
 W3og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942824; x=1798547624;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=NSeBkxktqHHnLSeU9b9GFomZXpUqjxLs2bNsxS6xzT333d0sCWGq9pCHDi24IQonKi
 3fiOQSMHolmPcw7KqneS7TxMJNM+2jUKJEsRG9RchReVkKcqEUt3z7jJRLlo8WRn2pCE
 PqpfjVtf4uSdB3jedbIrmlL0sgAF7xeMBBtC/BCOhAujFSkEOV4PS1A+8L3W5VEycrj8
 SE9MuPd8JK3WGA3qotg554EwAX6ZiiV3ADI/K/TqLOZO6DEqVvfY230ng870urbB1puM
 lr49ISHvMNaSlJTjz57WHv3g8atcIfbWljtQQbNcI6d4JVVgukfj+vTboRcyhtgVTyAF
 gC7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEumJ/pp5SgKkXXQwrrwv/MWDdwTeSPcDH5gO/zUmEXECm1hIPSDsFT/4Y9i3f//ef0OMJRJBVbJWM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0nEuX9DalH5QcGqEaQCadBzhFMoAscEyMhJy8lD0ATBM3JpoH
 cwFeobAK/jlHGkGPPaht0jJ7wteCgXNike3HbFfEnw3f/lW9GPhNz97fxC1fZdzX
X-Gm-Gg: AZFdTZfgxGm4/L3IdNEsJAu6RynQ63+ZhPch9h6+FlUbB9bAqY/5jFUyVKEj5dtDntT
 AIKXBHXqvfvV3OASo4qRJntBN3Nbt2En7dLrjJhMT/jkHZfD/ZOdq0QhSRyNcVlrfg9DWAkz2ny
 c42O4rVhW9uEa0RDPy73/ZuMAPeWFO3r5ldh7/8MdxgT0MdHtzjrh7rZ8nMaQV7X2lRtXu3/nKl
 7LkUhIKw/KECrBbNlGdKYmuHA08I1ZtwEBg3HDUN961HzR8VdWDNNo6z/zO7KRNsVW8QZIucb0T
 44Lo+8K6vz7rvliU+m3qW7eRWm2TAgsbxNO56wFQEjqN10rLd4nBEzIJkd30cpo4t9jey1tc/M5
 I4zjWSZ+4crJRZ5YoZhEEyWGG75FTino4ZWYoznbGlk2F6KyZqFXZHq3E5nhG9C/8y3fUzO1CCD
 dNawx8eDhbOLnYRsbf00/1wiEAlo+yOIkZs+fqwEaJyhYb2MYYqis87bc1uRyZCZmXhv56iqQL4
 bSRWeSGxRXCNDgfbe1ReHdmoyQ71nBdTdDSs/uMp1WwNyrLIuGKaCWUyRqCEn7mB/D36tNIHGYw
 mXEoHyrZne2MhWA861XAA3rHJxi6MqtybxeiLSag7WgY+uT8T4Li2otTbPr/TlY4icBrL+Lzfmi
 Iq/gRPdTRD+5/uW+wwy6I
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id
 5b1f17b1804b1-4bdd20f7c6cmr28749945e9.7.1797942823690; 
 Tue, 22 Dec 2026 04:33:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 22 Dec 2026 13:33:33 +0100
Message-Id: <20261222123341.89205-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

