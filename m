Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AD9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=sANxg/9Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD27010ED0D;
	Thu, 10 Dec 2026 02:21:09 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4EB310ED0D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
 s=altu2504; t=1796868424;
 bh=pCbJTRlXP07iffTuJA/r48hl4u8lgquI5Mn5IQ7yZ1g=;
 h=From:To:Subject:Date:Message-Id;
 b=sANxg/9Z/1cmYg4PUHqCf5JabfefA8coskZcCm2NxvngA6TokQg6MbydJJgezKTMl
 L1Zh7nucuiHnVcOtuoAnByB1boMO93i9zcEAT9TXFsdvpka+Ztx1fidC99LU3siYor
 2VFuTJXjgYelkCAvQhIk5UExSssszBlDsVHC4B88=
X-QQ-mid: zesmtpgz7t1796868423t1f2ea14b
X-QQ-Originating-IP: tpeZy2l/UnXSOoTklstRup2hW0/Q5i5XUFQa4MPxdgU=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 10 Dec 2026 10:06:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18238989626259968105
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Simon Xue <xxm@rock-chips.com>, Tim Surber <me@timsurber.de>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Subject: [RFC PATCH 1/3] drm/rockchip: Use the IOMMU default domain and switch
 to GEM DMA helpers
Date: Thu, 10 Dec 2026 10:06:49 +0800
Message-Id: <20261210020651.167-2-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261210020651.167-1-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OASTJNHpK0Kvj+wWsA13M2eMz8y4WT8ecxPZgYk/2vnH96CWJKvJpsCO
 eNgI/RuTZ9/7Ayyz+dVZ+lpL6cYwNG6dZ6Ada7nniIerWH2dKGEagLkrRVO3zfkosQaPZ77
 EH8evrKUlaJ3t17n7PrB12nEhL1rLlFfoDfzAFVWEGcU9Ca3eVNyb5O6LHXE2vYtzONaJ3I
 YXwFcgyg0romR9VqHiFOE9BbxLZud76YbJ5p7hbSOYw36PqO0SQ+Edz/qfV4EPx+54zwXj7
 MSTSpBgzVxfd6FfOj82Lf1vWi+4sMwqrVg8Ivq9wjqKy9PEgvpcY/r+eA7rOGgqbN5uq9rX
 3UuCUCfXmvsOb6PTXxcGCsL0ZCBDk71/PP39xRz4oLj/azrx8fnYCeiKqO6boajwrfs9ZwU
 YgE0N5oZseCwhqmAP+QGi3cXuwAwnWqPDaxoEUqsllPVDuoPkATV3LZAilxhxtki34uR/9O
 VEAKMRj6w9Vko29HiOUeYYDfS6/VxhQZDx7ULnWF/Ps0WN7RGG95M46RBvGGfVJj2odAOZA
 KFUjuBGSpMsu5PgqIIQXyTHA+tXSo8Z9+jEuGBoZTPXZO+j8i6jRhEqvZ/6hvrmki2doHoe
 9w72mB6J+g6PBQzuyRxq00YmAit+0BZJIlXMqjtju97UYhuBgxa2Z1HunT2sob4YLY/O2ez
 Jhr2ghDFUVoDu6LBRB3UWsjpsy1ulviEPV93EHyxzX9SFdqaQYeC2Saev07zMar+zeIZQgw
 bSKLm0xBSG1cuH5YYchxU+duMuT9ldoa+ai9319o3mB4WBXC9oAhiXFMFkbmAme3Z4KlwQW
 qk6rffurKAFsy/j8wUwjIu3UNWYtzATljWvdnMqMDdgZhnWxs9ASI8hWJuj/z+onPUnTD71
 EG3f0JRswF4s2fthWkI4KsIksSznWJSHn3LBXkNMbXzAKgur1ASJtiD3Ixdn8SU3JMume4V
 VX0jWVWyxUfWGS/68BxZ3QiSZheBKfmPJEz6o4jDg9y0iihpRPy386Jc2Fa4YkfvCWMETf8
 Y561pw8g==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

The driver currently allocates a private UNMANAGED paging domain and
uses a private drm_mm to manage its IOVA space. GEM buffers and PRIME
imports are mapped into this domain by hand, duplicating the IOVA and
mapping management already provided by the IOMMU DMA core.

So it's time to use the IOMMU default domain and switch to GEM DMA
helper:

- The first IOMMU-backed VOP keeps its default domain, which becomes
  the domain shared by all VOPs, and the remaining VOPs are attached
  to it once all components have bound.
- GEM buffers are allocated through the DMA API on that first VOP,
  so the IOVA space is now managed by the IOMMU core and the drm_mm,
  the page/sg-table handling and the iommu_map_sgtable() path can go away.
- Prime imports can use the attached sg table as-is, since the DRM core
  attaches dmabufs to drm_dev_dma_dev() already.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c  | 104 ++++---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h  |   9 +-
 drivers/gpu/drm/rockchip/rockchip_drm_gem.c  | 305 ++-----------------
 drivers/gpu/drm/rockchip/rockchip_drm_gem.h  |   4 -
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c  |   7 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c |   7 +-
 6 files changed, 99 insertions(+), 337 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index 350fc18106ec..31a55f133965 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -7,7 +7,6 @@
  */
 
 #include <linux/aperture.h>
-#include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/module.h>
@@ -26,14 +25,6 @@
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
 
-#if defined(CONFIG_ARM_DMA_USE_IOMMU)
-#include <asm/dma-iommu.h>
-#else
-#define arm_iommu_detach_device(...)	({ })
-#define arm_iommu_release_mapping(...)	({ })
-#define to_dma_iommu_mapping(dev) NULL
-#endif
-
 #include "rockchip_drm_drv.h"
 #include "rockchip_drm_fb.h"
 #include "rockchip_drm_gem.h"
@@ -45,6 +36,12 @@
 
 static const struct drm_driver rockchip_drm_driver;
 
+struct rockchip_drm_dma_device {
+	struct device *dev;
+	struct list_head list;
+	bool attached;
+};
+
 /*
  * Attach a (component) device to the shared drm dma mapping from master drm
  * device.  This is used by the VOPs to map GEM buffers to a common DMA
@@ -59,15 +56,6 @@ int rockchip_drm_dma_attach_device(struct drm_device *drm_dev,
 	if (!private->domain)
 		return 0;
 
-	if (IS_ENABLED(CONFIG_ARM_DMA_USE_IOMMU)) {
-		struct dma_iommu_mapping *mapping = to_dma_iommu_mapping(dev);
-
-		if (mapping) {
-			arm_iommu_detach_device(dev);
-			arm_iommu_release_mapping(mapping);
-		}
-	}
-
 	ret = iommu_attach_device(private->domain, dev);
 	if (ret) {
 		DRM_DEV_ERROR(dev, "Failed to attach iommu device\n");
@@ -88,58 +76,91 @@ void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 	iommu_detach_device(private->domain, dev);
 }
 
-void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
-				  struct device *dev)
+int rockchip_drm_dma_init_device(struct drm_device *drm_dev,
+				 struct device *dev)
 {
 	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct rockchip_drm_dma_device *dma_dev;
 
-	if (!device_iommu_mapped(dev))
+	if (!device_iommu_mapped(dev)) {
 		private->iommu_dev = ERR_PTR(-ENODEV);
-	else if (!private->iommu_dev)
+		drm_dev_set_dma_dev(drm_dev, NULL);
+		return 0;
+	}
+
+	if (IS_ERR(private->iommu_dev))
+		return 0;
+
+	dma_dev = devm_kzalloc_obj(drm_dev->dev, *dma_dev);
+	if (!dma_dev)
+		return -ENOMEM;
+
+	dma_dev->dev = dev;
+	list_add_tail(&dma_dev->list, &private->iommu_devs);
+
+	if (!private->iommu_dev)
 		private->iommu_dev = dev;
 
-	if (!IS_ERR(private->iommu_dev))
-		drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+	drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+
+	return 0;
 }
 
 static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
 {
 	struct rockchip_drm_private *private = drm_dev->dev_private;
-	struct iommu_domain_geometry *geometry;
-	u64 start, end;
+	struct rockchip_drm_dma_device *dma_dev;
 	int ret;
 
 	if (IS_ERR_OR_NULL(private->iommu_dev))
 		return 0;
 
-	private->domain = iommu_paging_domain_alloc(private->iommu_dev);
-	if (IS_ERR(private->domain)) {
-		ret = PTR_ERR(private->domain);
-		private->domain = NULL;
-		return ret;
-	}
+	private->domain = iommu_get_domain_for_dev(private->iommu_dev);
+	if (!private->domain)
+		return 0;
 
-	geometry = &private->domain->geometry;
-	start = geometry->aperture_start;
-	end = geometry->aperture_end;
+	list_for_each_entry(dma_dev, &private->iommu_devs, list) {
+		if (iommu_get_domain_for_dev(dma_dev->dev) == private->domain)
+			continue;
 
-	DRM_DEBUG("IOMMU context initialized (aperture: %#llx-%#llx)\n",
-		  start, end);
-	drm_mm_init(&private->mm, start, end - start + 1);
-	mutex_init(&private->mm_lock);
+		ret = iommu_attach_device(private->domain, dma_dev->dev);
+		if (ret) {
+			DRM_DEV_ERROR(dma_dev->dev,
+				      "Failed to attach IOMMU device: %d\n", ret);
+			goto err_detach;
+		}
+		dma_dev->attached = true;
+	}
 
 	return 0;
+
+err_detach:
+	list_for_each_entry_reverse(dma_dev, &private->iommu_devs, list) {
+		if (dma_dev->attached &&
+		    iommu_get_domain_for_dev(dma_dev->dev) == private->domain)
+			iommu_detach_device(private->domain, dma_dev->dev);
+		dma_dev->attached = false;
+	}
+	private->domain = NULL;
+
+	return ret;
 }
 
 static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 {
 	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct rockchip_drm_dma_device *dma_dev;
 
 	if (!private->domain)
 		return;
 
-	drm_mm_takedown(&private->mm);
-	iommu_domain_free(private->domain);
+	list_for_each_entry_reverse(dma_dev, &private->iommu_devs, list) {
+		if (dma_dev->attached &&
+		    iommu_get_domain_for_dev(dma_dev->dev) == private->domain)
+			iommu_detach_device(private->domain, dma_dev->dev);
+		dma_dev->attached = false;
+	}
+	private->domain = NULL;
 }
 
 static int rockchip_drm_bind(struct device *dev)
@@ -170,6 +191,7 @@ static int rockchip_drm_bind(struct device *dev)
 	}
 
 	drm_dev->dev_private = private;
+	INIT_LIST_HEAD(&private->iommu_devs);
 
 	ret = drmm_mode_config_init(drm_dev);
 	if (ret)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7..d8bdc208ba77 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -15,6 +15,7 @@
 #include <linux/bits.h>
 #include <linux/component.h>
 #include <linux/i2c.h>
+#include <linux/list.h>
 #include <linux/module.h>
 
 #define ROCKCHIP_MAX_FB_BUFFER	3
@@ -66,13 +67,11 @@ struct rockchip_crtc_state {
  *
  * @crtc: array of enabled CRTCs, used to map from "pipe" to drm_crtc.
  * @num_pipe: number of pipes for this device.
- * @mm_lock: protect drm_mm on multi-threads.
  */
 struct rockchip_drm_private {
 	struct iommu_domain *domain;
 	struct device *iommu_dev;
-	struct mutex mm_lock;
-	struct drm_mm mm;
+	struct list_head iommu_devs;
 };
 
 struct rockchip_encoder {
@@ -84,8 +83,8 @@ int rockchip_drm_dma_attach_device(struct drm_device *drm_dev,
 				   struct device *dev);
 void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 				    struct device *dev);
-void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
-				  struct device *dev);
+int rockchip_drm_dma_init_device(struct drm_device *drm_dev,
+				 struct device *dev);
 int rockchip_drm_wait_vact_end(struct drm_crtc *crtc, unsigned int mstimeout);
 int rockchip_drm_encoder_set_crtc_endpoint_id(struct rockchip_encoder *rencoder,
 					      struct device_node *np, int port, int reg);
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_gem.c b/drivers/gpu/drm/rockchip/rockchip_drm_gem.c
index b55113a7a00b..e50d752d61e3 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_gem.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_gem.c
@@ -5,8 +5,6 @@
  */
 
 #include <linux/dma-buf.h>
-#include <linux/iommu.h>
-#include <linux/vmalloc.h>
 
 #include <drm/clients/drm_fbdev_helper.h>
 #include <drm/drm.h>
@@ -20,153 +18,19 @@
 #include "rockchip_drm_drv.h"
 #include "rockchip_drm_gem.h"
 
-static int rockchip_gem_iommu_map(struct rockchip_gem_object *rk_obj)
-{
-	struct drm_device *drm = rk_obj->base.dev;
-	struct rockchip_drm_private *private = drm->dev_private;
-	int prot = IOMMU_READ | IOMMU_WRITE;
-	ssize_t ret;
-
-	mutex_lock(&private->mm_lock);
-	ret = drm_mm_insert_node_generic(&private->mm, &rk_obj->mm,
-					 rk_obj->base.size, PAGE_SIZE,
-					 0, 0);
-	mutex_unlock(&private->mm_lock);
-
-	if (ret < 0) {
-		DRM_ERROR("out of I/O virtual memory: %zd\n", ret);
-		return ret;
-	}
-
-	rk_obj->dma_addr = rk_obj->mm.start;
-
-	ret = iommu_map_sgtable(private->domain, rk_obj->dma_addr, rk_obj->sgt,
-				prot);
-	if (ret < (ssize_t)rk_obj->base.size) {
-		DRM_ERROR("failed to map buffer: size=%zd request_size=%zd\n",
-			  ret, rk_obj->base.size);
-		ret = -ENOMEM;
-		goto err_remove_node;
-	}
-
-	rk_obj->size = ret;
-
-	return 0;
-
-err_remove_node:
-	mutex_lock(&private->mm_lock);
-	drm_mm_remove_node(&rk_obj->mm);
-	mutex_unlock(&private->mm_lock);
-
-	return ret;
-}
-
-static int rockchip_gem_iommu_unmap(struct rockchip_gem_object *rk_obj)
-{
-	struct drm_device *drm = rk_obj->base.dev;
-	struct rockchip_drm_private *private = drm->dev_private;
-
-	iommu_unmap(private->domain, rk_obj->dma_addr, rk_obj->size);
-
-	mutex_lock(&private->mm_lock);
-
-	drm_mm_remove_node(&rk_obj->mm);
-
-	mutex_unlock(&private->mm_lock);
-
-	return 0;
-}
-
-static int rockchip_gem_get_pages(struct rockchip_gem_object *rk_obj)
-{
-	struct drm_device *drm = rk_obj->base.dev;
-	int ret, i;
-	struct scatterlist *s;
-
-	rk_obj->pages = drm_gem_get_pages(&rk_obj->base);
-	if (IS_ERR(rk_obj->pages))
-		return PTR_ERR(rk_obj->pages);
-
-	rk_obj->num_pages = rk_obj->base.size >> PAGE_SHIFT;
-
-	rk_obj->sgt = drm_prime_pages_to_sg(rk_obj->base.dev,
-					    rk_obj->pages, rk_obj->num_pages);
-	if (IS_ERR(rk_obj->sgt)) {
-		ret = PTR_ERR(rk_obj->sgt);
-		goto err_put_pages;
-	}
-
-	/*
-	 * Fake up the SG table so that dma_sync_sg_for_device() can be used
-	 * to flush the pages associated with it.
-	 *
-	 * TODO: Replace this by drm_clflush_sg() once it can be implemented
-	 * without relying on symbols that are not exported.
-	 */
-	for_each_sgtable_sg(rk_obj->sgt, s, i)
-		sg_dma_address(s) = sg_phys(s);
-
-	dma_sync_sgtable_for_device(drm->dev, rk_obj->sgt, DMA_TO_DEVICE);
-
-	return 0;
-
-err_put_pages:
-	drm_gem_put_pages(&rk_obj->base, rk_obj->pages, false, false);
-	return ret;
-}
-
-static void rockchip_gem_put_pages(struct rockchip_gem_object *rk_obj)
-{
-	sg_free_table(rk_obj->sgt);
-	kfree(rk_obj->sgt);
-	drm_gem_put_pages(&rk_obj->base, rk_obj->pages, true, true);
-}
-
-static int rockchip_gem_alloc_iommu(struct rockchip_gem_object *rk_obj,
-				    bool alloc_kmap)
-{
-	int ret;
-
-	ret = rockchip_gem_get_pages(rk_obj);
-	if (ret < 0)
-		return ret;
-
-	ret = rockchip_gem_iommu_map(rk_obj);
-	if (ret < 0)
-		goto err_free;
-
-	if (alloc_kmap) {
-		rk_obj->kvaddr = vmap(rk_obj->pages, rk_obj->num_pages, VM_MAP,
-				      pgprot_writecombine(PAGE_KERNEL));
-		if (!rk_obj->kvaddr) {
-			DRM_ERROR("failed to vmap() buffer\n");
-			ret = -ENOMEM;
-			goto err_unmap;
-		}
-	}
-
-	return 0;
-
-err_unmap:
-	rockchip_gem_iommu_unmap(rk_obj);
-err_free:
-	rockchip_gem_put_pages(rk_obj);
-
-	return ret;
-}
-
-static int rockchip_gem_alloc_dma(struct rockchip_gem_object *rk_obj,
+static int rockchip_gem_alloc_buf(struct rockchip_gem_object *rk_obj,
 				  bool alloc_kmap)
 {
 	struct drm_gem_object *obj = &rk_obj->base;
 	struct drm_device *drm = obj->dev;
+	struct rockchip_drm_private *private = drm->dev_private;
 
 	rk_obj->dma_attrs = DMA_ATTR_WRITE_COMBINE;
 
-	if (!alloc_kmap)
+	if (!alloc_kmap && !private->domain)
 		rk_obj->dma_attrs |= DMA_ATTR_NO_KERNEL_MAPPING;
 
-	rk_obj->kvaddr = dma_alloc_attrs(drm->dev, obj->size,
+	rk_obj->kvaddr = dma_alloc_attrs(drm_dev_dma_dev(drm), obj->size,
 					 &rk_obj->dma_addr, GFP_KERNEL,
 					 rk_obj->dma_attrs);
 	if (!rk_obj->kvaddr) {
@@ -177,71 +41,20 @@ static int rockchip_gem_alloc_dma(struct rockchip_gem_object *rk_obj,
 	return 0;
 }
 
-static int rockchip_gem_alloc_buf(struct rockchip_gem_object *rk_obj,
-				  bool alloc_kmap)
-{
-	struct drm_gem_object *obj = &rk_obj->base;
-	struct drm_device *drm = obj->dev;
-	struct rockchip_drm_private *private = drm->dev_private;
-
-	if (private->domain)
-		return rockchip_gem_alloc_iommu(rk_obj, alloc_kmap);
-	else
-		return rockchip_gem_alloc_dma(rk_obj, alloc_kmap);
-}
-
-static void rockchip_gem_free_iommu(struct rockchip_gem_object *rk_obj)
-{
-	vunmap(rk_obj->kvaddr);
-	rockchip_gem_iommu_unmap(rk_obj);
-	rockchip_gem_put_pages(rk_obj);
-}
-
-static void rockchip_gem_free_dma(struct rockchip_gem_object *rk_obj)
-{
-	struct drm_gem_object *obj = &rk_obj->base;
-	struct drm_device *drm = obj->dev;
-
-	dma_free_attrs(drm->dev, obj->size, rk_obj->kvaddr, rk_obj->dma_addr,
-		       rk_obj->dma_attrs);
-}
-
 static void rockchip_gem_free_buf(struct rockchip_gem_object *rk_obj)
 {
-	if (rk_obj->pages)
-		rockchip_gem_free_iommu(rk_obj);
-	else
-		rockchip_gem_free_dma(rk_obj);
-}
-
-static int rockchip_drm_gem_object_mmap_iommu(struct drm_gem_object *obj,
-					      struct vm_area_struct *vma)
-{
-	struct rockchip_gem_object *rk_obj = to_rockchip_obj(obj);
-	unsigned int count = obj->size >> PAGE_SHIFT;
-	unsigned long user_count = vma_pages(vma);
-
-	if (user_count == 0)
-		return -ENXIO;
-
-	return vm_map_pages(vma, rk_obj->pages, count);
-}
-
-static int rockchip_drm_gem_object_mmap_dma(struct drm_gem_object *obj,
-					    struct vm_area_struct *vma)
-{
-	struct rockchip_gem_object *rk_obj = to_rockchip_obj(obj);
+	struct drm_gem_object *obj = &rk_obj->base;
 	struct drm_device *drm = obj->dev;
 
-	return dma_mmap_attrs(drm->dev, vma, rk_obj->kvaddr, rk_obj->dma_addr,
-			      obj->size, rk_obj->dma_attrs);
+	dma_free_attrs(drm_dev_dma_dev(drm), obj->size, rk_obj->kvaddr,
+		       rk_obj->dma_addr, rk_obj->dma_attrs);
 }
 
 static int rockchip_drm_gem_object_mmap(struct drm_gem_object *obj,
 					struct vm_area_struct *vma)
 {
-	int ret;
 	struct rockchip_gem_object *rk_obj = to_rockchip_obj(obj);
+	struct drm_device *drm = obj->dev;
 
 	/*
 	 * Set vm_pgoff (used as a fake buffer offset by DRM) to 0 and map the
@@ -258,12 +71,8 @@ static int rockchip_drm_gem_object_mmap(struct drm_gem_object *obj,
 	vma->vm_page_prot = pgprot_writecombine(vma_get_page_prot(vma));
 	vma->vm_page_prot = pgprot_decrypted(vma->vm_page_prot);
 
-	if (rk_obj->pages)
-		ret = rockchip_drm_gem_object_mmap_iommu(obj, vma);
-	else
-		ret = rockchip_drm_gem_object_mmap_dma(obj, vma);
-
-	return ret;
+	return dma_mmap_attrs(drm_dev_dma_dev(drm), vma, rk_obj->kvaddr,
+			      rk_obj->dma_addr, obj->size, rk_obj->dma_attrs);
 }
 
 static void rockchip_gem_release_object(struct rockchip_gem_object *rk_obj)
@@ -330,21 +139,12 @@ rockchip_gem_create_object(struct drm_device *drm, unsigned int size,
  */
 void rockchip_gem_free_object(struct drm_gem_object *obj)
 {
-	struct drm_device *drm = obj->dev;
-	struct rockchip_drm_private *private = drm->dev_private;
 	struct rockchip_gem_object *rk_obj = to_rockchip_obj(obj);
 
-	if (drm_gem_is_imported(obj)) {
-		if (private->domain) {
-			rockchip_gem_iommu_unmap(rk_obj);
-		} else {
-			dma_unmap_sgtable(drm->dev, rk_obj->sgt,
-					  DMA_BIDIRECTIONAL, 0);
-		}
+	if (drm_gem_is_imported(obj))
 		drm_prime_gem_destroy(obj, rk_obj->sgt);
-	} else {
+	else
 		rockchip_gem_free_buf(rk_obj);
-	}
 
 	rockchip_gem_release_object(rk_obj);
 }
@@ -431,14 +231,11 @@ struct sg_table *rockchip_gem_prime_get_sg_table(struct drm_gem_object *obj)
 	struct sg_table *sgt;
 	int ret;
 
-	if (rk_obj->pages)
-		return drm_prime_pages_to_sg(obj->dev, rk_obj->pages, rk_obj->num_pages);
-
 	sgt = kzalloc_obj(*sgt);
 	if (!sgt)
 		return ERR_PTR(-ENOMEM);
 
-	ret = dma_get_sgtable_attrs(drm->dev, sgt, rk_obj->kvaddr,
+	ret = dma_get_sgtable_attrs(drm_dev_dma_dev(drm), sgt, rk_obj->kvaddr,
 				    rk_obj->dma_addr, obj->size,
 				    rk_obj->dma_attrs);
 	if (ret) {
@@ -450,86 +247,32 @@ struct sg_table *rockchip_gem_prime_get_sg_table(struct drm_gem_object *obj)
 	return sgt;
 }
 
-static int
-rockchip_gem_iommu_map_sg(struct drm_device *drm,
-			  struct dma_buf_attachment *attach,
-			  struct sg_table *sg,
-			  struct rockchip_gem_object *rk_obj)
-{
-	rk_obj->sgt = sg;
-	return rockchip_gem_iommu_map(rk_obj);
-}
-
-static int
-rockchip_gem_dma_map_sg(struct drm_device *drm,
-			struct dma_buf_attachment *attach,
-			struct sg_table *sg,
-			struct rockchip_gem_object *rk_obj)
-{
-	int err = dma_map_sgtable(drm->dev, sg, DMA_BIDIRECTIONAL, 0);
-	if (err)
-		return err;
-
-	if (drm_prime_get_contiguous_size(sg) < attach->dmabuf->size) {
-		DRM_ERROR("failed to map sg_table to contiguous linear address.\n");
-		dma_unmap_sgtable(drm->dev, sg, DMA_BIDIRECTIONAL, 0);
-		return -EINVAL;
-	}
-
-	rk_obj->dma_addr = sg_dma_address(sg->sgl);
-	rk_obj->sgt = sg;
-	return 0;
-}
-
 struct drm_gem_object *
 rockchip_gem_prime_import_sg_table(struct drm_device *drm,
 				   struct dma_buf_attachment *attach,
 				   struct sg_table *sg)
 {
-	struct rockchip_drm_private *private = drm->dev_private;
 	struct rockchip_gem_object *rk_obj;
-	int ret;
+
+	if (drm_prime_get_contiguous_size(sg) < attach->dmabuf->size) {
+		DRM_ERROR("buffer chunks must be mapped contiguously\n");
+		return ERR_PTR(-EINVAL);
+	}
 
 	rk_obj = rockchip_gem_alloc_object(drm, attach->dmabuf->size);
 	if (IS_ERR(rk_obj))
 		return ERR_CAST(rk_obj);
 
-	if (private->domain)
-		ret = rockchip_gem_iommu_map_sg(drm, attach, sg, rk_obj);
-	else
-		ret = rockchip_gem_dma_map_sg(drm, attach, sg, rk_obj);
-
-	if (ret < 0) {
-		DRM_ERROR("failed to import sg table: %d\n", ret);
-		goto err_free_rk_obj;
-	}
+	rk_obj->dma_addr = sg_dma_address(sg->sgl);
+	rk_obj->sgt = sg;
 
 	return &rk_obj->base;
-
-err_free_rk_obj:
-	rockchip_gem_release_object(rk_obj);
-	return ERR_PTR(ret);
 }
 
 int rockchip_gem_prime_vmap(struct drm_gem_object *obj, struct iosys_map *map)
 {
 	struct rockchip_gem_object *rk_obj = to_rockchip_obj(obj);
 
-	if (rk_obj->pages) {
-		void *vaddr;
-
-		if (rk_obj->kvaddr)
-			vaddr = rk_obj->kvaddr;
-		else
-			vaddr = vmap(rk_obj->pages, rk_obj->num_pages, VM_MAP,
-				     pgprot_writecombine(PAGE_KERNEL));
-
-		if (!vaddr)
-			return -ENOMEM;
-		iosys_map_set_vaddr(map, vaddr);
-		return 0;
-	}
-
 	if (rk_obj->dma_attrs & DMA_ATTR_NO_KERNEL_MAPPING)
 		return -ENOMEM;
 	iosys_map_set_vaddr(map, rk_obj->kvaddr);
@@ -540,13 +283,5 @@ int rockchip_gem_prime_vmap(struct drm_gem_object *obj, struct iosys_map *map)
 void rockchip_gem_prime_vunmap(struct drm_gem_object *obj,
 			       struct iosys_map *map)
 {
-	struct rockchip_gem_object *rk_obj = to_rockchip_obj(obj);
-
-	if (rk_obj->pages) {
-		if (map->vaddr != rk_obj->kvaddr)
-			vunmap(map->vaddr);
-		return;
-	}
-
 	/* Nothing to do if allocated by DMA mapping API. */
 }
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_gem.h b/drivers/gpu/drm/rockchip/rockchip_drm_gem.h
index cdeae36b91a1..bd8013e38807 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_gem.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_gem.h
@@ -19,11 +19,7 @@ struct rockchip_gem_object {
 	unsigned long dma_attrs;
 
 	/* Used when IOMMU is enabled */
-	struct drm_mm_node mm;
-	unsigned long num_pages;
-	struct page **pages;
 	struct sg_table *sgt;
-	size_t size;
 };
 
 struct sg_table *rockchip_gem_prime_get_sg_table(struct drm_gem_object *obj);
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
index 69e72727da24..b418545adcf2 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
@@ -2263,10 +2263,15 @@ static int vop_bind(struct device *dev, struct device *master, void *data)
 		}
 	}
 
-	rockchip_drm_dma_init_device(drm_dev, dev);
+	ret = rockchip_drm_dma_init_device(drm_dev, dev);
+	if (ret)
+		goto err_rgb_fini;
 
 	return 0;
 
+err_rgb_fini:
+	if (vop->rgb)
+		rockchip_rgb_fini(vop->rgb);
 err_disable_pm_runtime:
 	pm_runtime_disable(&pdev->dev);
 	vop_destroy_crtc(vop);
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..429cb957aa58 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -3039,12 +3039,17 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 		}
 	}
 
-	rockchip_drm_dma_init_device(vop2->drm, vop2->dev);
+	ret = rockchip_drm_dma_init_device(vop2->drm, vop2->dev);
+	if (ret)
+		goto err_rgb;
 
 	pm_runtime_enable(&pdev->dev);
 
 	return 0;
 
+err_rgb:
+	if (vop2->rgb)
+		rockchip_rgb_fini(vop2->rgb);
 err_crtcs:
 	vop2_destroy_crtcs(vop2);
 
-- 
2.53.0

