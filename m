Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F98606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFceoNZd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17E5910E296;
	Sun,  6 Dec 2026 13:05:18 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F69410E7E7
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 13:05:11 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-38190551625so2998553eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 05:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796562310; x=1797167110; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uQP5XsloOktasRUG8HNbWlxkhceGSwiEtSHbiA02HMw=;
 b=bFceoNZdqsuNVgrHepH+R2t8pcglyjuJ3oJ5t4Nqie5cadOCm8qzjlRsLYliPFViQB
 bHFyAE7punda7NpyLDc7f/yapsFf1qYZ9YnivokXFZFLN70UuZwplkveGZGAQ+0LzHBo
 I0eoyUw4ePlYY4PR/N3EcCgRNg0t8KW6NyIHwq19yehS2dGXROYTTeK3UyXpwYOGOpFg
 EPHKsJWGfpKZvO2GBKuW9LZfaRrOSK6LJq004wwlP2iNUDCwz58zQLmumDHv8jXbe7t4
 bONx9FGt78pGc8QUHXE2m+8OFfgopi1AtRhwvTlPY78d1yjLq3QrNNUf1rXgXtnfRbSf
 6HjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796562310; x=1797167110;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uQP5XsloOktasRUG8HNbWlxkhceGSwiEtSHbiA02HMw=;
 b=NWREaj/Kh8ibzclnu4slKCF9/8sWYn38MxMyZBNA5RlBPfn1kTFfvo7L3H5YrMBhVZ
 51NwoyxdT+Ct4J4gYbBapiMZjZWj0IClrUGMgjIHLaWiuJqXkjADR+3I8oR2S3H/9jAa
 P+PxMcryWNsg4IQDhC45WRTyw9m59gQyjTB9BpbH3fvry0DZyGi93FEdFwfJUq8w1iZ9
 GsgGepTeHrChSCpXjwVpxnTjKBGC6KsbQ+mPob8dlP4R+uFbiU1l1hKo7luxJxv7+g02
 910dtFiMm3SjumvmFuuY6/B+uVD6MKHu0hlJgfpE6twpBHn/NZ6L8p1t+6L6jtSlcH6p
 qw3A==
X-Gm-Message-State: AB4q+uFz07mkYiF1rrH27DjndI/OnXiSF/M8754pMB0d/EDT9Zfa6f0U
 GD+N03xUg2i/CzePW9BgJJcZxQvrfpZzedIKzhS+suG6TpafXIyC3HUV
X-Gm-Gg: AZFdTZeLHquJRncffzau2uWXlCfrMwVr7lMH3DbZ8BXoDZR3Tzz1Be8izlU8xhsKUmN
 o1gjpmkibO7+rC3OMv+QidHpaGJUyxtJsqJVs7YSMv9zzcTrU1xhKQXKCUDP5qoHXadaTNR3UDS
 WgtBFRTJA+HXybJ9p8zWVbSy469IjjUQdxTegapUZUOZe26BQiq+zayg3GOncD4I+EA2taJ86d0
 o39ksvITN1YyNKaOGCQ2jzjLLGVejU2FKCEOgy4gekve9XfFXNiBoNooeek8YYXmXrgeIE7RuB/
 CPFs0S8oxZJjPi2ISiOCQAg2wuLD/3hb2Ze7iAXc+KYJLq2j4MMu5f31TIWB0qGOTh2KHwH4MbY
 cbhTCJ6inxD8GL8ImjiMxNVzUjsOGHGHArvUtz7WCpIu8jGbHpEhp7Iq7u7wGkqUIk4dTWV91ag
 CvzkbPhN/GVTWN1l4fnkQpvDyRP9m1+N8Gbe9BP1d7uwLVCJlzG5VgQG1OwZSAZFoHrxtcyN4Wg
 ahg9oy7Cz7ZT7kTrD9Wg5jeCyqTfdHzKCnLDwPPcbyfTcQPIwmH4fjYgfzZr/uz84JuogHcmFsC
 lxHq/rfkbArijx/pQNOIBLYVre1Y7wbg88WoBBCDvY36zu4=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id
 5a478bee46e88-387521cab7fmr6719105eec.27.1796562310035; 
 Sun, 06 Dec 2026 05:05:10 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm43195604eec.7.2026.12.06.05.05.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 05:05:09 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 06 Dec 2026 22:04:47 +0900
Subject: [PATCH RFC] accel/rocket: Use the component framework to aggregate
 the cores
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAG5dFWsC/zWMwQrCMBBEf6Xs2cUmlEq9Cn6AV/GQbLY2SpKSR
 CmU/ruJ4m3eMPNWSBwtJzg2K0R+22SDLyB2DdCk/J3RmsIgW9kL2fYYAz05IwU3B88+oxkG1Rk
 eDx0JKLc58miXr/IKl/MJbr8yvfSDKVdZnWmVGHVUnqZamejQ2UT7f0DPS4Zt+wDt3E8LogAAA
 A==
X-Change-ID: 20261206-rocket-component-d99a4def74c1
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>, 
 Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Sidong Yang <sidong.yang@furiosa.ai>, 
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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

The DRM device is registered when the first RKNN core probes, so it is
already exposed to userspace while the remaining cores are still
probing. open() can then put a core whose scheduler is not initialized
yet in its scheduler list, or read num_cores while it changes.

Use the component framework to defer the registration until all cores
are ready:

  current: probe(core0) -> drm_dev_register()
               -> probe(core1) -> probe(core2)
  new:     probe(core0) -> probe(core1) -> probe(core2)
               -> aggregate bind -> drm_dev_register()

This removes the window for the race altogether instead of managing it.
The DRM device is also unregistered as soon as any core goes away.

Reported-by: Sidong Yang <sidong.yang@furiosa.ai>
Closes: https://lore.kernel.org/dri-devel/20261206025407.560876-1-sidong.yang@furiosa.ai/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  14 ++-
 drivers/accel/rocket/rocket_core.h   |   1 +
 drivers/accel/rocket/rocket_device.c |  17 +--
 drivers/accel/rocket/rocket_device.h |   5 +-
 drivers/accel/rocket/rocket_drv.c    | 221 +++++++++++++++++++++++------------
 drivers/accel/rocket/rocket_job.c    |   6 +-
 6 files changed, 165 insertions(+), 99 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1b27a2c2f435..4d11e42c9c17 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -14,12 +14,11 @@
 #include "rocket_core.h"
 #include "rocket_job.h"
 
-int rocket_core_init(struct rocket_core *core)
+int rocket_core_probe(struct rocket_core *core)
 {
 	struct device *dev = core->dev;
 	struct platform_device *pdev = to_platform_device(dev);
-	u32 version;
-	int err = 0;
+	int err;
 
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
@@ -47,6 +46,15 @@ int rocket_core_init(struct rocket_core *core)
 		return dev_err_probe(dev, PTR_ERR(core->core_iomem),
 				     "couldn't find CORE registers\n");
 
+	return 0;
+}
+
+int rocket_core_init(struct rocket_core *core)
+{
+	struct device *dev = core->dev;
+	u32 version;
+	int err = 0;
+
 	dma_set_max_seg_size(dev, UINT_MAX);
 
 	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f6d7382854ca..fd260948f464 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -57,6 +57,7 @@ struct rocket_core {
 	u64 emit_seqno;
 };
 
+int rocket_core_probe(struct rocket_core *core);
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec15e..7c48b71ea184 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -10,10 +11,9 @@
 
 #include "rocket_device.h"
 
-struct rocket_device *rocket_device_init(struct platform_device *pdev,
+struct rocket_device *rocket_device_init(struct device *dev,
 					 const struct drm_driver *rocket_drm_driver)
 {
-	struct device *dev = &pdev->dev;
 	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
@@ -33,7 +33,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 
 	rdev->max_cores = num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = drmm_kcalloc(ddev, num_cores, sizeof(*rdev->cores), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
@@ -47,16 +47,5 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
-	err = drm_dev_register(ddev, 0);
-	if (err)
-		return ERR_PTR(err);
-
 	return rdev;
 }
-
-void rocket_device_fini(struct rocket_device *rdev)
-{
-	WARN_ON(rdev->num_cores > 0);
-
-	drm_dev_unregister(&rdev->ddev);
-}
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701069..5f456ba18a87 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,14 +17,13 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
-	struct rocket_core *cores;
+	struct rocket_core **cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
-struct rocket_device *rocket_device_init(struct platform_device *pdev,
+struct rocket_device *rocket_device_init(struct device *dev,
 					 const struct drm_driver *rocket_drm_driver);
-void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 5d7805c41dc3..9770b519b172 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -7,6 +7,7 @@
 #include <drm/drm_ioctl.h>
 #include <drm/rocket_accel.h>
 #include <linux/clk.h>
+#include <linux/component.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
@@ -23,7 +24,6 @@
  * schedules jobs to any RKNN cores in the system.
  */
 static struct platform_device *drm_dev;
-static struct rocket_device *rdev;
 
 static void
 rocket_iommu_domain_destroy(struct kref *kref)
@@ -86,7 +86,7 @@ rocket_open(struct drm_device *dev, struct drm_file *file)
 	}
 
 	rocket_priv->rdev = rdev;
-	rocket_priv->domain = rocket_iommu_domain_create(rdev->cores[0].dev);
+	rocket_priv->domain = rocket_iommu_domain_create(rdev->cores[0]->dev);
 	if (IS_ERR(rocket_priv->domain)) {
 		ret = PTR_ERR(rocket_priv->domain);
 		goto err_free;
@@ -157,63 +157,61 @@ static const struct drm_driver rocket_drm_driver = {
 	.desc			= "rocket DRM",
 };
 
-static int rocket_probe(struct platform_device *pdev)
+static int rocket_core_bind(struct device *dev, struct device *master, void *data)
 {
+	struct rocket_device *rdev = data;
+	struct rocket_core *core = dev_get_drvdata(dev);
 	int ret;
 
-	if (rdev == NULL) {
-		/* First core probing, initialize DRM device. */
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
-		if (IS_ERR(rdev)) {
-			int err = PTR_ERR(rdev);
-
-			dev_err(&pdev->dev, "failed to initialize rocket device\n");
-			rdev = NULL;
-			return err;
-		}
-	}
-
-	unsigned int core = rdev->num_cores;
-
-	dev_set_drvdata(&pdev->dev, rdev);
+	core->rdev = rdev;
+	core->index = rdev->num_cores;
 
-	rdev->cores[core].rdev = rdev;
-	rdev->cores[core].dev = &pdev->dev;
-	rdev->cores[core].index = core;
+	ret = rocket_core_init(core);
+	if (ret)
+		return ret;
 
-	rdev->num_cores++;
+	rdev->cores[rdev->num_cores++] = core;
 
-	ret = rocket_core_init(&rdev->cores[core]);
-	if (ret) {
-		rdev->num_cores--;
+	return 0;
+}
 
-		if (rdev->num_cores == 0) {
-			rocket_device_fini(rdev);
-			rdev = NULL;
-		}
-	}
+static void rocket_core_unbind(struct device *dev, struct device *master, void *data)
+{
+	struct rocket_device *rdev = data;
+	struct rocket_core *core = dev_get_drvdata(dev);
 
-	return ret;
+	rocket_core_fini(core);
+	rdev->cores[core->index] = NULL;
+	rdev->num_cores--;
 }
 
-static int find_core_for_dev(struct device *dev);
+static const struct component_ops rocket_core_ops = {
+	.bind = rocket_core_bind,
+	.unbind = rocket_core_unbind,
+};
 
-static void rocket_remove(struct platform_device *pdev)
+static int rocket_probe(struct platform_device *pdev)
 {
-	struct device *dev = &pdev->dev;
-	int core = find_core_for_dev(dev);
+	struct rocket_core *core;
+	int ret;
 
-	if (core < 0)
-		return;
+	core = devm_kzalloc(&pdev->dev, sizeof(*core), GFP_KERNEL);
+	if (!core)
+		return -ENOMEM;
 
-	rocket_core_fini(&rdev->cores[core]);
-	rdev->num_cores--;
+	core->dev = &pdev->dev;
+	platform_set_drvdata(pdev, core);
 
-	if (rdev->num_cores == 0) {
-		/* Last core removed, deinitialize DRM device. */
-		rocket_device_fini(rdev);
-		rdev = NULL;
-	}
+	ret = rocket_core_probe(core);
+	if (ret)
+		return ret;
+
+	return component_add(&pdev->dev, &rocket_core_ops);
+}
+
+static void rocket_remove(struct platform_device *pdev)
+{
+	component_del(&pdev->dev, &rocket_core_ops);
 }
 
 static const struct of_device_id dt_match[] = {
@@ -222,30 +220,14 @@ static const struct of_device_id dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, dt_match);
 
-static int find_core_for_dev(struct device *dev)
-{
-	struct rocket_device *rdev = dev_get_drvdata(dev);
-
-	for (unsigned int core = 0; core < rdev->max_cores; core++) {
-		if (dev == rdev->cores[core].dev)
-			return core;
-	}
-
-	return -1;
-}
-
 static int rocket_device_runtime_resume(struct device *dev)
 {
-	struct rocket_device *rdev = dev_get_drvdata(dev);
-	int core = find_core_for_dev(dev);
-	int err = 0;
-
-	if (core < 0)
-		return -ENODEV;
+	struct rocket_core *core = dev_get_drvdata(dev);
+	int err;
 
-	err = clk_bulk_prepare_enable(ARRAY_SIZE(rdev->cores[core].clks), rdev->cores[core].clks);
+	err = clk_bulk_prepare_enable(ARRAY_SIZE(core->clks), core->clks);
 	if (err) {
-		dev_err(dev, "failed to enable (%d) clocks for core %d\n", err, core);
+		dev_err(dev, "failed to enable (%d) clocks for core %d\n", err, core->index);
 		return err;
 	}
 
@@ -254,16 +236,12 @@ static int rocket_device_runtime_resume(struct device *dev)
 
 static int rocket_device_runtime_suspend(struct device *dev)
 {
-	struct rocket_device *rdev = dev_get_drvdata(dev);
-	int core = find_core_for_dev(dev);
-
-	if (core < 0)
-		return -ENODEV;
+	struct rocket_core *core = dev_get_drvdata(dev);
 
-	if (!rocket_job_is_idle(&rdev->cores[core]))
+	if (!rocket_job_is_idle(core))
 		return -EBUSY;
 
-	clk_bulk_disable_unprepare(ARRAY_SIZE(rdev->cores[core].clks), rdev->cores[core].clks);
+	clk_bulk_disable_unprepare(ARRAY_SIZE(core->clks), core->clks);
 
 	return 0;
 }
@@ -283,20 +261,111 @@ static struct platform_driver rocket_driver = {
 	},
 };
 
+static int rocket_bind(struct device *dev)
+{
+	struct rocket_device *rdev;
+	int ret;
+
+	rdev = rocket_device_init(dev, &rocket_drm_driver);
+	if (IS_ERR(rdev))
+		return dev_err_probe(dev, PTR_ERR(rdev),
+				     "failed to initialize rocket device\n");
+
+	ret = component_bind_all(dev, rdev);
+	if (ret)
+		return ret;
+
+	ret = drm_dev_register(&rdev->ddev, 0);
+	if (ret)
+		goto err_unbind;
+
+	return 0;
+
+err_unbind:
+	component_unbind_all(dev, rdev);
+	return ret;
+}
+
+static void rocket_unbind(struct device *dev)
+{
+	struct rocket_device *rdev = dev_get_drvdata(dev);
+
+	drm_dev_unplug(&rdev->ddev);
+	component_unbind_all(dev, rdev);
+}
+
+static const struct component_master_ops rocket_master_ops = {
+	.bind = rocket_bind,
+	.unbind = rocket_unbind,
+};
+
+static int rocket_facade_probe(struct platform_device *pdev)
+{
+	struct component_match *match = NULL;
+	struct device_node *np;
+
+	for_each_matching_node(np, dt_match) {
+		if (!of_device_is_available(np))
+			continue;
+
+		component_match_add_release(&pdev->dev, &match,
+					    component_release_of,
+					    component_compare_of,
+					    of_node_get(np));
+	}
+
+	if (!match)
+		return -ENODEV;
+
+	return component_master_add_with_match(&pdev->dev, &rocket_master_ops,
+					       match);
+}
+
+static void rocket_facade_remove(struct platform_device *pdev)
+{
+	component_master_del(&pdev->dev, &rocket_master_ops);
+}
+
+static struct platform_driver rocket_facade_driver = {
+	.probe = rocket_facade_probe,
+	.remove = rocket_facade_remove,
+	.driver	 = {
+		.name = "rknn",
+	},
+};
+
 static int __init rocket_register(void)
 {
+	int ret;
+
+	ret = platform_driver_register(&rocket_driver);
+	if (ret)
+		return ret;
+
+	ret = platform_driver_register(&rocket_facade_driver);
+	if (ret)
+		goto err_unregister_core;
+
 	drm_dev = platform_device_register_simple("rknn", -1, NULL, 0);
-	if (IS_ERR(drm_dev))
-		return PTR_ERR(drm_dev);
+	if (IS_ERR(drm_dev)) {
+		ret = PTR_ERR(drm_dev);
+		goto err_unregister_drm;
+	}
+
+	return 0;
 
-	return platform_driver_register(&rocket_driver);
+err_unregister_drm:
+	platform_driver_unregister(&rocket_facade_driver);
+err_unregister_core:
+	platform_driver_unregister(&rocket_driver);
+	return ret;
 }
 
 static void __exit rocket_unregister(void)
 {
-	platform_driver_unregister(&rocket_driver);
-
 	platform_device_unregister(drm_dev);
+	platform_driver_unregister(&rocket_facade_driver);
+	platform_driver_unregister(&rocket_driver);
 }
 
 module_init(rocket_register);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 9dc3c1814ceb..9925f6797f0a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -310,8 +310,8 @@ static struct rocket_core *sched_to_core(struct rocket_device *rdev,
 	unsigned int core;
 
 	for (core = 0; core < rdev->max_cores; core++) {
-		if (&rdev->cores[core].sched == sched)
-			return &rdev->cores[core];
+		if (&rdev->cores[core]->sched == sched)
+			return rdev->cores[core];
 	}
 
 	return NULL;
@@ -542,7 +542,7 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 		return -ENOMEM;
 
 	for (core = 0; core < rdev->num_cores; core++)
-		scheds[core] = &rdev->cores[core].sched;
+		scheds[core] = &rdev->cores[core]->sched;
 
 	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
 				    DRM_SCHED_PRIORITY_NORMAL,

---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261206-rocket-component-d99a4def74c1

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

