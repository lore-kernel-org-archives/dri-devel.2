Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF2A606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTQQ8eP8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BCFF10F594;
	Mon, 21 Dec 2026 11:57:12 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FF5710E936
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:06 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso34621785e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854224; x=1798459024; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=eTQQ8eP8OLuWLDZrvAVyC/+zEp8MFelgwVxxZw8TArutadxPrxkJyQLOhQaNNBlMpj
 maJ1rr2rJoMBDxnmgaLME/0Km2RUOSbDM9o/GVOY2Cdpd/S4nPcJ+HZ0RavBSVUPFlXQ
 mANPGnT8HW0HPxxNLm87ulLkf4stgUk59ieEkvgZskoG/9bOq9+4QjcoOzUhCwhk+3Qs
 N0+iHik8QNEvthLN1S6o5QBl2lVbv6atX+BJ3/VStqH9aaMwx7YHZL5XUmy/iQFyZDeK
 RV9ViFry6k29BNpYX/EWbaeZWZ2WBk4tbDs5vYfh1i6WABOilp0hxQdJB5ProA+e0WOo
 WLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854224; x=1798459024;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=carDYIwcCxXBpX+7FREdWT6yFUdVrOnXGOSNLhfmsM+ooUchW4SjvoftxdOWGAHlRf
 ZP74mvUkT3tTBFcFuYDdCKvho0KX5QvTKCTz1rcYYIhZQav/RHFzLipIpb5li6j+6xhs
 uQNqw4fmKvElNXUI34Ed1bvyp0AqjprMiD9YY2Zr11H363I8El7GaSppfqJ7zYFg7DTh
 DNKB6qIs/SAsoEKdTq6pnIXGSdhxFhb0KEaTipR7vdM+FKO798Fgu0W1Xv3ADAHB4Sfd
 Kms78l/Pbn6Ct3O/LzSCmujNku+iSkMLFzi5mZ3Ha4nGGEhiWDQ6KrXlbltrTllbZ8aG
 halA==
X-Forwarded-Encrypted: i=1;
 AL+hErEF3UnxfyNMcnGIQBgZb94ZQzkOEvhHeJdTy5iOJDpT9/20/ul5O++Tzu5VihBtO98wSIgNvdrPIPg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHA7hHPqRUFmiiTs6jPu6uF4PL6a9lXTUzn4bflfJYqEfrrqTVT
 xB069T0hI6MYygRkyIkpeH43lqECkG3eX6CE0OLPnVUlmlM/iWyYrheG
X-Gm-Gg: AZFdTZdAjJ4xJXaYqzXWtxbAN6YRYTh5Ky2WU1XGytUWJTFryLmAwHw+es+I01WsU0e
 TlEfHkWbE/cFzfPgY6afB8hZoaH1/cCAtrRXllxG2XG4HVILhMHlvT3ZN4xDK5HHtR9K46dD0sC
 upFo+I2CvCOS19mKvyAC7JtnzzFEyuzMtW4b6Tt9PfrgNOZA+iexc5pgKJEOnC13RGNAYmpZddm
 g8wj+YO295JplQHO7dEc9FkzFSAstqjvphWTjnNlYKTXz5aFsFQh6tgAvVVY2yQxetoerIGM1oq
 4j5WR8AOdEwz9ea+1ptwrF2kkHdb6p/lO2tH1RD6qmW/tSMtIQI/8T/yNwtRGwAqpmG6T75pcxi
 YA0jJdJUs0fHF4aU2ASexsCTJGjHHtBrFaYxNjdRI2DsygwJHyPwWQaueEMnBDNN9BC6cWteety
 yGzaDsK6NNy/zFF20wnrf6yxSM97QQf9481Dum3iB34vZAu5+wvce6YS+nCwTJLDmvn/WNKOP7m
 aDsWthLG5erg44abhjtJB+jzLSWcNIOR5Gps/5FJCI/+4wgF9Pa0RvB6FGVlbOTn7AW3oCE9DZy
 GhI3XKZt+Eqb/Z7hLeEKn84GQr5cs/xcoDjqpihHZZX8wULCaArfxd8m/rw52W6QSEjmfYzs/50
 wSxT+GWjd4+Aec8TFl9OlGYsK07Fnx/IZkz+RUYzhMQ==
X-Received: by 2002:a05:600c:3b8e:b0:4bd:c0fe:61e4 with SMTP id
 5b1f17b1804b1-4bdc0fe6621mr52462975e9.17.1797854224589; 
 Mon, 21 Dec 2026 03:57:04 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:04 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 12:56:54 +0100
Message-Id: <20261221115702.99742-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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

