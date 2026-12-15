Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CD8606A6A6
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVYWkqZr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1BB510FD6A;
	Tue, 15 Dec 2026 10:43:45 +0000 (UTC)
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com
 [209.85.208.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 696EF10F61D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:37 +0000 (UTC)
Received: by mail-lj1-f178.google.com with SMTP id
 38308e7fff4ca-3b02ef6d3fbso5808251fa.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331415; x=1797936215; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
 b=SVYWkqZrYpjtKYUVJy5bn+YaH4betZFUhbA741mgMjyU7Y67R6BlZvw1r3uOoTUTve
 kLLFHLbd+5o8nwB5v/zfWZaK7elMo1y72uuRQXklAqnJMaqXYOYIZ2psQpBy1BtLGgjm
 6pSjhNPg/LALl+MrxPAWBizPzjmv1PCjPjrilNWSjgey427vfXnPg4h8E1XuO98oqpae
 s0JJwdofuRVcLV80iNsUUaR/ICTV3IRwQ+79vFPUINqVU4pCkfz4fiBYOJpt6YAKzQyf
 u8bZpAqXKM7L5lwUtEcCb6LfusHx5U51LHTv8Yfd+BsEVNKcDkUJc9mlQLm0qAdZPJjk
 zbGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331415; x=1797936215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
 b=NrekZOwhdx/Pyco86HkUKylR18PCqR9hmJeYv5/fGMVwQeaZZ6Q6rHqDATq6gI+0/+
 cQ0kTgv8SUp9M/+jCvyGtgl5ynQSfWmvCJYpWEJOckoj7HPuy2kPJUVe5AjdGPhRg000
 JF5CjDhTcwHIJNtsrKqUNDdtGIRyynArgpTmn3YUo2dNddL+6+Ew0ylDDlQNVAozMo6U
 z5ENgLGY7DGeUb+tiv7v2yaxi4iSpVJWXFtlOaDClPNqmhnBLfzkA6u8tJbKdmAw92qP
 NfVobR6UhjQ0p4vakXLVWAWKlLK+rF+wqbCbwnzFOG616DzW8+wNNyzULmC8XDLUsFVq
 ko/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHPeSweG9Z0YxUIPxQk9+84BEtuJT6y8fEGB4sGxvZhN7cgIYHeeUTvNHFvn+Z4wYBkBN6OSpwxxf4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHFYem1vGko4XXT+5rti5NkVl3dghJBcxd9j1It1Zqrbd/Kwc7p
 A8YWCAudp6A3QfBsGrDT4tLP/e0Gp/El5YLc/BpVeUfpSfrkLSRAH3K0
X-Gm-Gg: AZFdTZdIMTCW8ZF/yEhVkbtpdyXOKxZBVjodBH7rIDfcRcIk9OsGYNENEH4Wc8Sm3a6
 zsy9k5UOJsL+Vu6/r0kpDJMYuz84ytTrUdckiTKXq7tBGQmaUID4Jy6CRdMEroJYWYWqoFtHp9c
 VqI7IixCgn2AFoOjkCNU0sfh14om/b/huJKPj+ax84c6oS+NE9I3LKPKLR+AfNIY1zX4UHWrnUQ
 /wdeaR3ejQ0xWL/vbswXndqMHwcKB4LtxM5lfGJz0kwY5bZDoFABvkfC6n3OapP8z67Utmcm9cx
 PzbQPUG3TAwsRO1+/NoXbZ/XqqqsE95JTYw/EOM8Hfi53nlUOYL0+/ytJ+yBdwU1Y7fNYje/G3U
 B1wiLFmfgPWIEgBamYlULVAjvdbZ5OE3B6GBxh2T4PpVCpNW5JDnbC55o6zr3dXCkEELZ7B54UB
 6zCfcVJu1uEebTpqFCTxEx+NMZdpRLOh3/FS9f1+JiRqQRAKkPXRJf8Dc4s54aZUnCqkcO+IJeK
 KbMr6DicO7BWFZxXBBQ4rmai5SeLi0N/S/UU7hC5KJdumm1S4+p71xiSF7By87rhfPDB2nA/DJN
 sd1/X0c6Gw8mD1wxyOZksdQhtXeQgBvnHz+uSzMwhQ9lNWXtlMLWoIkru9qnMUbCZRexs9W0dgo
 =
X-Received: by 2002:ac2:4c4f:0:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c51897d3a9mr2529902e87.54.1797331414893; 
 Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:34 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/15] accel: rocket: Derive DMA width and core count
Date: Tue, 15 Dec 2026 11:43:19 +0100
Message-Id: <20261215104332.1959585-3-midgy971@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 from match data

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has, so the fixed-size cores array can never be overrun.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 16 +++++-----------
 drivers/accel/rocket/rocket_device.h |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 13 ++++++++++++-
 4 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f9939cf24..de71749db 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -16,9 +16,11 @@ struct rocket_core;
 
 /**
  * struct rocket_soc_data - per-SoC configuration data
+ * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
  */
 struct rocket_soc_data {
+	unsigned int num_cores;
 	unsigned int dma_bits;
 };
 
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec..bad736a31 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -6,18 +6,16 @@
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
-#include <linux/of.h>
 
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver)
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
-	unsigned int num_cores = 0;
 	int err;
 
 	rdev = devm_drm_dev_alloc(dev, rocket_drm_driver, struct rocket_device, ddev);
@@ -27,19 +25,15 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
+	rdev->max_cores = soc_data->num_cores;
 
-	rdev->max_cores = num_cores;
-
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(soc_data->dma_bits));
 	if (err)
 		return ERR_PTR(err);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701..b8983553a 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -23,7 +23,8 @@ struct rocket_device {
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..62ca2b209 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -174,9 +174,13 @@ static int rocket_core_hw_index(struct device *dev)
 
 static int rocket_probe(struct platform_device *pdev)
 {
+	const struct rocket_soc_data *soc_data = of_device_get_match_data(&pdev->dev);
 	int index = rocket_core_hw_index(&pdev->dev);
 	int ret;
 
+	if (!soc_data)
+		return -EINVAL;
+
 	if (index < 0)
 		return index;
 
@@ -185,7 +189,7 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, soc_data);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -199,6 +203,12 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= soc_data->num_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			soc_data->num_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
@@ -243,6 +253,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5

