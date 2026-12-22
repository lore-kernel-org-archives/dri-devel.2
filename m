Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FA460A2611
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OG1ATPBy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F6C010FAD6;
	Tue, 22 Dec 2026 13:44:49 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2FB010E92B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:44:37 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso531478f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947076; x=1798551876; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
 b=OG1ATPByK1KnyzHgnoPVHIq266WnphxVTEQr6Rd0sWayZiHXRV7BXU/ZbbSP0DJO/3
 r01CtyTguK+jvHoJMRhuUKZARxvP5HQBz3HewBi9L8KlSs7uc6Qh/r/o6Vfwgrvqbh+4
 65652rL6Tq5oRVv08Yrjnvk22fN6IeI4w3rJmz6L1SYLZ4OCdSFTJAvws9t7hC4HAgK5
 kcl8kOE2IRSkNYuk68AEHlgvytdkaYJqjCn1x2YkjNS75yFj/aAHVA/2OQ/AKI66huH9
 PwsqacfAPeu52X58BtsYxeZ01AK84CYuPkMqtJMuRluaqHaxM4gR4wRfRcJ8WohwVU8J
 hpMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947076; x=1798551876;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
 b=U4fp6eoUWY9e2tKN06Vmk0nz+xN+lJEzGCIople6EtC49d13eAuO9M8nv8XgwXYXV1
 aGZlrra2N3YRDteogQSPduTaRHfDQyQNeGjJDMzoANfXiaGlctbiJQp4Q7/+LjgR7EFv
 6Gmm+C4H4xtU1Xv8XPv3fa01bD+qx6Xvt6boRfKJ/gdP69zl6CMTXMa+AzMP3GhrePAt
 8SrYh5y22F3wCaWBNKrC2A1kgC8WoEvDkq6ic3FZuu1kLXO8fhETyBz4zn7OE+6mlxB4
 Aqr79n4TRzJF7+P6EilkZH7GT2yw/6twDctoOihPk1s9J/l/w2CNt+c5dqzgSl7I9Z+I
 82xw==
X-Forwarded-Encrypted: i=1;
 AL+hErGQy29lQPCo/T8xBxWH/wcqXf83SeVJucKMyvxbJMtlQUYq5UKCdGnq042lt/NEU22ws2KfNE89VR8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/lThSRQ4H47qBRsulaWWMTyLkpRzdFohCPNZjNZKYAc3Qoa89
 e8e8ymT77vf2EvA8ixlVUI7eNe2b3L07mVerZAMvIh//LZ0xyKFwaXIl
X-Gm-Gg: AZFdTZd1PoCrZx625MY+xal6lIKRnmtqlzJglZyV9Gsjgh0RNRSPOh5oqChy8JelcP3
 W1dL7YSCWQdDimmAi7OmKn9WC6H9iaQ+FhT1HPb/jpepUfKeRCfzlhgZaxFvIAQqQAVbgLXNg41
 4kB9IV5iPTKhxpSuh20jNzLC2b/gtWhLD9d8YK8w2hSADoqfnRCVH1L/PsyDLVkXpoW+5LohElW
 QcPCrM7Ep+Yr3xDiW1ughe620ZIRrUgZmAklWFWh6RXQluD97dWXNR6r8NpFn48DML0kmOtdMJ7
 Z5dpCoJ8inrdkEzMhjjT25nHbM5K+CObu9YhJfYV8XzajA45jcBfP93Aj0FU7sAN+IO0QGp4/Uu
 G58Vo0w5LT4Jl/+Uq9JVxhYG+8fQX6OxFUVU4EaA9EcAdEp/VQtEMiGdonmLpHSAmdS5Pg04PGw
 UCqm3LD68rj++P1w5RZ+d/Duuz8emvMOOFoNh/rBVOGyLglCUAj+LxpHQjY8IpAYKD//0yvUzPA
 xgSPtBia46GYBNLimTrzN6iDybTeO9TmA9FOXYZvc2u264G9N8T5fHF+IXbwVH2dNcKnp3OxJHi
 VHtF/EqlcTFdfy//4NRlVGDTWpo5drO3Ee/fRkrWx9RXl8gFxnqfCjbeTFZ98hk0PytmoBnyknc
 UXSaLDWpgAIP+VRATHuE2
X-Received: by 2002:a05:6000:2dc6:b0:4f0:9204:4e0c with SMTP id
 ffacd0b85a97d-4f092044eb7mr3062291f8f.30.1797947076252; 
 Tue, 22 Dec 2026 05:44:36 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:44:35 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 02/08] accel: rocket: Derive DMA width and core count from
 match data
Date: Tue, 22 Dec 2026 14:44:27 +0100
Message-Id: <20261222134433.120031-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes, and cache it in both the rocket_device and the per-core struct
so later code does not have to re-do the match-data lookup.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has (check against rdev->max_cores, the size of the allocated
cores array), so the array can never be overrun even if core nodes of
different SoCs are mixed in one DT.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  5 -----
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 17 ++++++-----------
 drivers/accel/rocket/rocket_device.h |  4 +++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++++++++-
 5 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..1d96db868 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,7 +7,6 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -22,10 +21,6 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
-	core->soc_data = of_device_get_match_data(dev);
-	if (!core->soc_data)
-		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
-
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 97c028879..2fd114adb 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -14,9 +14,11 @@
 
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
index db137e2ec..6753faca9 100644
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
@@ -27,19 +25,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
+	rdev->soc_data = soc_data;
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
index c62d56701..922d667cb 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,13 +17,15 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
+	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..c2de13f6f 100644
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
 
@@ -199,11 +203,18 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= rdev->max_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			rdev->max_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = index;
+	rdev->cores[core].soc_data = soc_data;
 
 	rdev->num_cores++;
 
@@ -243,6 +254,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5

