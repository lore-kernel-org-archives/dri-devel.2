Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B500606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCkZBM8b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46B7A10F586;
	Mon, 21 Dec 2026 11:57:24 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A338010E936
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:11 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so30573565e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854230; x=1798459030; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=;
 b=UCkZBM8bkJs+aOEnFfEeRO8rItNimWMmlmP6mvluUPZeCBuyaTRk3hs0d2IeKFe/wO
 uC8jpyns36ZcAg6LlxPsaVXHzXLEVb+hFB4oTYjHiguQF0d5G0SAYlWDzYFZaxr4N6Tc
 H3JqOTlPodL02CraLFwGSR1X/nbcwopG7NMb/dQsquDb6dGnG1tYfjvNmfNIlG8gSN5K
 RP8aK6TNGEkFdlBGAS2qPFd0D2LoBDeJ2VQFONfvAoAUs1rpUHR8OrdAwsvzSAp2Sg8U
 sWfO0I5VcXlF3E782ES4RJD0nc6HY10MMZ80L/bB/xEhI4BCyYVBicdUhW0Clll1Rzmz
 qzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854230; x=1798459030;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=;
 b=uUvZJJSDH8jZ+nh3y+NqNA96YHGnh97+xeKxgEFUxQeWAqEDGziDsJrsHUfXh5xTPt
 6Uc1mpIhIdFJJYMgEzGirQEIz3bmnBGNrxxHifMZZtRBUyV84RhOSuoAZ8h14J7nzHIa
 3Y5lzNmipehAqkSJu9zaQ5e9YXrUCeTzxaBPQUNrgCyVLPR8k3gc7UMN2Ze/vsQRJjgB
 T+Q6OMHpulrBfvmkLBJZ6TunQ5nV3YFGsS5J2Us0tKsIhS4WgWmqLsChe3O/eFG9FPb6
 RYvpNTX+4vdb8b+kXW6q8i5FOy5Dv3YPlVFr6/knehzhryAAlRHU7G+8CCY47YmvuTfL
 iImQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGfRx4aCiSfsF4AnJNAUmipROJQmDxQWyWQKH1CjCG3APpR4+nWkWe7R79DOIz9ZLtJmIp0pvJ8r7Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHx9F4DL+7uMk2lH/oTi95o9ZPELh57W03KNg4T2auQqifx7g7G
 0JaKonc9B86shblIAZznMtR0xcWS2vFzkqVT8OIO65KICly3DOXoxDK1
X-Gm-Gg: AZFdTZczvB3eoTdD9YkG7NJ/mj8vNG66b2V9lu5Qu9MdphKL5+7mgsI9GtVyYtkVVKg
 axtoEswO9xtIx8GF/5moZlR5QnycVvet0jLZflQuXe5WP4gPVadr+qVn56bK/MwSUeYS/xp1gGe
 +WLsfKXM6n5flWQfLiE5lzdBXd3oe6z75QtF9TT19G9yhnf/vRV9zBU76/KP4mOEI5WeMtWzLsC
 BKn6zCGUBuyCQzQbhN+40zUgosgWfQuQILhQ+bilwA22VAVBzBuRkU89j4jKd9MB1jyB4ZI9fep
 1CPJbPc7lnSZQ8gYfhZ8QPAdxRfJfcp3VGz+O1FMsPLCuZcRD0KbK9ChYIDCIGX6hEINGARKldg
 ckZyXpQj8WDh/TAwIvEsn3dPNWQuMje3CxHu23nyuJ+iLcnYJZTu7CSObVG3tf+KdpOgCjQzxfK
 VkdI9Myo0830wKtdh5p8lNrNzEk3hkvmi5RJT4zxAGoRDIAX3RDe38lHwZE+vtYVEAVFZTgKus0
 ZaQ06tkqCvXowd2T++spbPBQAhmHkClx97sIyW0Gwm0wbotj0vNEAR8vtpb5Rosn8dZ5EpS3m0T
 TbGJ+IVFit/wawBWB728qbO6ozHKP5cmEvizGHxyppkvcLu+JNSY8U6K/LmrSqmyhpVZ8tafbhw
 F12PHnf/R5vbTfIGa6DVonyE1B908Sq6NYPmAJ/q6bA==
X-Received: by 2002:a05:600c:1d02:b0:4bc:67b9:d1ed with SMTP id
 5b1f17b1804b1-4bdb2569145mr110524695e9.35.1797854229877; 
 Mon, 21 Dec 2026 03:57:09 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:09 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB
Date: Mon, 21 Dec 2026 12:57:00 +0100
Message-Id: <20261221115702.99742-8-midgy971@gmail.com>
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

Fixes (v11, Sidong Yang review): the create_bo error path put the VM and
NULLed bo->vm before drm_gem_object_put(), whose release path
(rocket_gem_bo_free) then dereferenced the NULL vm (oops, and the task died
with reset_lock held).  All error labels now funnel to a single err path
that
only calls drm_gem_object_put(); rocket_gem_bo_free() skips the unmap when
the
map never happened (bo->size is set only after a successful map) and the
drm_mm removal when the node was never inserted.  Also fixes the hunk
header
off-by-one (wrapped drmm_kzalloc line) that made the patch corrupt for git
am.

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
@@ -28,7 +29,8 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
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
index 995807250..fc9ac021d 100644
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
@@ -20,18 +23,33 @@ static void rocket_gem_bo_free(struct drm_gem_object *obj)
 
 	drm_WARN_ON(obj->dev, refcount_read(&bo->base.pages_use_count) > 1);
 
-	/* Don't unmap while a core reset is asserting the AHB/AXI lines. */
-	scoped_guard(mutex, &rdev->reset_lock) {
-		unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
-	}
-	drm_WARN_ON(obj->dev, unmapped != bo->size);
+	/*
+	 * create_bo error paths free the object through here with only part
+	 * of the setup done: skip the unmap when the IOMMU map never
+	 * happened (bo->size is only set after a successful map) and the
+	 * drm_mm removal when the node was never inserted.
+	 */
+	if (vm) {
+		if (bo->size) {
+			/* Don't unmap while a core reset is asserting the
+			 * AHB/AXI lines.
+			 */
+			scoped_guard(mutex, &rdev->reset_lock) {
+				unmapped = iommu_unmap(vm->domain, bo->mm.start,
+						       bo->size);
+			}
+			drm_WARN_ON(obj->dev, unmapped != bo->size);
+		}
 
-	mutex_lock(&vm->lock);
-	drm_mm_remove_node(&bo->mm);
-	mutex_unlock(&vm->lock);
+		if (bo->mm.mm) {
+			mutex_lock(&vm->lock);
+			drm_mm_remove_node(&bo->mm);
+			mutex_unlock(&vm->lock);
+		}
 
-	rocket_vm_put(vm);
-	bo->vm = NULL;
+		rocket_vm_put(vm);
+		bo->vm = NULL;
+	}
 
 	drm_gem_shmem_free(&bo->base);
 }
@@ -91,12 +108,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
 
 	vm = rocket_vm_get(rocket_priv);
 	rkt_obj->vm = vm;
-	rkt_obj->size = args->size;
+	rkt_obj->size = 0; /* set only after a successful IOMMU map */
 	rkt_obj->offset = 0;
 
 	sgt = drm_gem_shmem_get_pages_sgt(shmem_obj);
@@ -107,7 +156,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	mutex_lock(&vm->lock);
 	ret = drm_mm_insert_node_generic(&vm->mm, &rkt_obj->mm,
-					 rkt_obj->size, PAGE_SIZE,
+					 args->size, PAGE_SIZE,
 					 0, 0);
 	mutex_unlock(&vm->lock);
 	if (ret)
@@ -124,7 +173,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		for (i = 0; i < rdev->max_cores; i++) {
 			if (atomic_read(&rdev->cores[i].reset.pending)) {
 				ret = -EAGAIN;
-				goto err_remove_node;
+				goto err;
 			}
 		}
 
@@ -137,7 +186,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
 		ret = -ENOMEM;
-		goto err_remove_node;
+		goto err;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
@@ -147,28 +196,22 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	ret = drm_gem_handle_create(file, gem_obj, &args->handle);
 	if (ret)
-		goto err_unmap;
+		goto err;
 
 	drm_gem_object_put(gem_obj);
 
 	return 0;
 
-err_unmap:
-	scoped_guard(mutex, &rdev->reset_lock) {
-		iommu_unmap(vm->domain,
-			    rkt_obj->mm.start, rkt_obj->size);
-	}
-
-err_remove_node:
-	mutex_lock(&vm->lock);
-	drm_mm_remove_node(&rkt_obj->mm);
-	mutex_unlock(&vm->lock);
-
 err:
-	rocket_vm_put(rkt_obj->vm);
-	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	/*
+	 * Free through the gem release path only: rocket_gem_bo_free()
+	 * undoes the IOMMU map, the drm_mm node and the VM reference, each
+	 * exactly once and only if it actually happened.  Doing any of that
+	 * here as well would double-put the VM and dereference bo->vm after
+	 * NULLing it (NULL pointer dereference in rocket_gem_bo_free).
+	 */
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }

-- 
2.39.5

