Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAEB60A260A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rew+D+b2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68C5510F3E6;
	Mon, 21 Dec 2026 09:15:53 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5992A10F431
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:46 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so1879199f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
 b=rew+D+b2Sov3Ow2oiHWeZVigubDipBhasNkQSSyia5vEzQgwt/T+BigdB5qjprl4fw
 mM4nETmK04CPMuz7ClI54Qv25FHB8i8Zw5LO8oNuaieHLZgMR7efPr8H3F92ByNbzY0U
 VGbJwmB39epvI15soCxcmXfG9VlgHt1ji0/dbiIqKRCDqP7O2gSeF6r63fbc94R14Ctb
 t2Eme08/DKhP3UbY9yhX9pKJzacERlD2mZ8/hRfY+U4zCk0fn9/ZzAJX/d6VJULMjVD5
 8Y6e51saPGAwv3u4hlhpG92C2zha2DedT7t19N9CvAgYbKn33XK+z6Z+1rmIuesC3srU
 bj2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844545; x=1798449345;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
 b=yFXxUlFe6eRwPT93Pm+1CdRTMct6ADMrh+Gub2EAZiMLnqsCFyCvB+uRd+AoybXUf8
 TSo3WeF7lS/KkX6BnciynNbcwZ86h+jvVG+oEpC3eMdQnz6C0HYMIawF03W+//dsN9g9
 jhoq/wwPCKo/mP6oEYuNzRBmIJaeLqvEOFIcRQmMLhOIQYd30n0EBNCZ85rkQoJY9Mfw
 09rekGemU7vu69gzSDuzB3kQzlkOLaY5QdIYMK3I8sWRKwuHYk8fSJB0F/ywRS1++/M4
 TBIQxiJLeG08TwHbd8L2fhloXZAHYN6U0qAuMo39ZJtIHme48m7E+R1ZvMg/vdf/jnQR
 ayNA==
X-Forwarded-Encrypted: i=1;
 AL+hErG6Jca0qp8e/jrkZOr5VPevHdiit3+468XvFHtpZTMore7BdpqdGzHOzxpEtO2gjwUQkhP9Oh81QcE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHEzvxiLFBP5cIqstoFDGXyB+axuwNxgDbeSyAVyx4AVm2mIz4c
 FhqTk0hNSRD2+XsekkBwo+8GL3pCMzVgko7XY2GdenvsKiExbupTCD21
X-Gm-Gg: AZFdTZcQfpiMoX7X6bENcrPItIvcjfJzH3tb+FB0IsWLicpHj49ywNGJaFsKIMt7ng7
 m5DEt+9d2WAgFXlCSXFCwALbRI6K0TLq4c8Lobgf54NSGsxRwXffr6fRxDMXNA7FnEMA+Raki/z
 RbZ9WbhGP50cx52R3+OxvT6iqQ0qX+2DmtozvzqjwhUHLrD8WDw8/bJ+D9sRlzv4h60RUitneoD
 8OPYyVvZPJy5QyXPqI/K04CAXUysCkKTuwNmhrQpD0zm825TlUec7s6ApdLroPFhh3Wzws6BG7V
 528m03a7M6P9vn4CNQCPiofJl0wGqaajOdVSwbqG5BF3HNxIlPAu3ki940qUmCQY4QnA91jCQkY
 MBR4zy4Nw3/9ATJ+sfIti/wy+SmegJrbRfCMjcC2f7c0C+yPstwB3wuLlVmbmFmvGJ7sHtijmcH
 NmkxQ/0O7iIgmsVtON40iQc9P3RT0yBq5/bttkQhHcrzqs9yPD0cpnYuL6yf9nQMF5mgpPSGzbn
 jYv1mdXVMe+HjV/3kHjxcybomsh9gNKKW1HL0jWSycrAxtAulYqcGhMy2/Z79Np0jTKp+QcXzLT
 oI1P8wtu4SmSjFLhP+Ec1tm/32hPLxHeuF5CDcJaadoD4TUBfva2yv6/6LyHg9dFdCIi9Kpudcc
 tBMlYkME1YMgQHtneL5rR
X-Received: by 2002:a05:6000:290a:b0:4ef:e672:a1b8 with SMTP id
 ffacd0b85a97d-4efe681e553mr2272546f8f.23.1797844544550; 
 Mon, 21 Dec 2026 01:15:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:15:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB on
 32-bit NPU SoCs
Date: Mon, 21 Dec 2026 10:15:36 +0100
Message-Id: <20261221091538.17135-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to low memory when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the cores array.  The cores array is now drmm-allocated, so it
stays valid for as long as the DRM device (i.e. while any fd is open),
which also makes the reset-pending check in create_bo and the
postclose detach loop safe against unbind.

Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages can
land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when faulting
them in; fall back to GFP_DMA when only ZONE_DMA exists, and fail with
-ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++----
 drivers/accel/rocket/rocket_gem.c    | 37 +++++++++++++++++++++++++++-
 3 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index a678f77da..c7d7389b1 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores,
+					sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 64efd74a5..538ccc228 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -247,20 +247,24 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].index = index;
 	rdev->cores[core].soc_data = soc_data;
 
-	rdev->num_cores++;
-
+	/*
+	 * Publish num_cores only once the core (and its locks) is fully
+	 * initialized, so the create_bo/postclose loops never see a
+	 * half-initialized core.
+	 */
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 			devres_release_group(&drm_dev->dev, rdev_group);
 		}
+		return ret;
 	}
 
-	return ret;
+	rdev->num_cores++;
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 995807250..947f092fa 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,10 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/mm.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -91,6 +94,38 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open).  The cores array is drmm-allocated for the same reason,
+	 * so the reset-pending check below is also safe against unbind.
+	 * Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages
+	 * can land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when
+	 * faulting them in; fall back to GFP_DMA when only ZONE_DMA exists,
+	 * and fail with -ENOMEM when there is no low-memory zone at all.
+	 */
+	if (rdev->soc_data->dma_bits <= 32 &&
+	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			/* No low-memory zone, but RAM can exceed 4 GiB. */
+			drm_gem_object_put(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
@@ -167,7 +202,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 err:
 	rocket_vm_put(rkt_obj->vm);
 	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }
-- 
2.39.5

