Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E1C606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It1e/PwO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0EED10EFBB;
	Tue, 22 Dec 2026 12:34:17 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8772210E4EC
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:51 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso418504f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942830; x=1798547630; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LYBWkXwee2xHTQuarhTc2/SUjdBCrx6CVomlA+jn1/Y=;
 b=It1e/PwOIW9+XDTZiWI7RyZpNjHNy5yJmF9m0HIEhJCAvZna/2ztxnYE2+Yo0RMwW3
 H5ZNlhPlcZg7HcTLktAVSq1LQLsF6b1r/7mavIci+Yb3OK7vqyR+jubXSoYC1LZXlFG2
 kZ7hcXImYGI2sikMdmy0W2Wpiu+qfFGTrUaDG0aQoNvvoe4tneF6F2MqVu+rPQWNJBnB
 JmAw/Kgb4XGJM97E1/Ts4IqMYthqaO/ySXY2R/5Kaz1DDIAckEt3x1WPd+zIjkgycc4j
 57ndMlhcK48E17RQW7VkzTdzh+tDb/goMWznsZpmP6BdYzvdtIyNPLCGLzmUT1xO1NMu
 PqxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942830; x=1798547630;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LYBWkXwee2xHTQuarhTc2/SUjdBCrx6CVomlA+jn1/Y=;
 b=vgF3aqBjB0bSIAWwvu3qre3RweQrX2aouY+IJoboZt+4OYJSp1TVD7nXgElN9yyD5n
 /r+2cEQ3gqHpT6X4iEHOhXcZv5wisjHRBhVdZGIdKo5dvqRF+jASlLOa0A4GKmki9ggn
 /vZb9ovwWsvEHs7kgnYZtgNAFyt8ipLdHmajW5N26A/AyCjNsVRR6mL2flF6GvX3nh7B
 oj5EC1BBVaZ8NLZiHuPOGGxH0bA447UfMWfa/pA6waSAsVXIBev9CJgmhilBP96bfTOr
 giCe8c4XKbEPHwJSQonZtwopQDm6EVL5HCHP0iaEhTip9bOuwzQTBP94zqGqbA847P9K
 KXYg==
X-Forwarded-Encrypted: i=1;
 AL+hErFr0jg5BIfarZGRLcv/SEbzLCurJhiOC6z0lpCWQzu1CmxAtlt8fc0deaTdPIaAF3rw5a9ZzlJY89g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9uvk0Q3KY9Ess42bgbTLwQgTZrumteVXtxwGbwdUaE2fjK84H
 XljaR3RisdAKn5N0u+EOIS2IHBq3PlTKFDDn4THB6oD6/p/0XPdH31lk
X-Gm-Gg: AZFdTZfJ9NIdgFF4dA/m/1Gjrw/DtaQiW8MG/X/ywrgiQzKXuCATINpQ445QdncjYMB
 y3S6qBvl772j61xQeQ7tz610sl3M/blxG0uhLvzMT5k+FZC7dftKNx7Ul9bDBJQVNloboj6gf1s
 tTO1Ilel/hyE3Tp3iR4q9cESwZ1uMC2gWNnnvbr4bYRXRnDq4gsRhXUAToA09zKvazaFmaL0+QI
 LmmL8398ktylF8AjYPH/PpCcu4gWW6gJBJJF+tODVF05v5Fsm07njFlCbjDF27l7Xve2rqBLtpe
 ANz6Bk/BJFKJ5Fu1He8lWJ7JNgsLydGREBunwJHAFEzL3JFDSuBn7oPfHGOA61yjrH1TGiG0MiI
 gYoMZuzqomc8YmknfCsorw7hpKqqo2jogpms0jRS51utf0okOo/PSPphoGC5w2QNW4nrgb4aiK5
 uQNkqHfZFgjZBoF/z3eaLU0CPZQJLbMSKoTbwEvXLojIsUrQ9ie/1XxRS1BMJ4QPXhyMh/PxmEs
 UEIg/2zxbjP9kQKgFxENteKAwXw38Ya8UDBDjKYHcZ6coAsgGC1YZzwRETScjLBqiEeXzXRZUo6
 EL2lAckPH4SrkG2OuXrcKpHqxoaHJjL+DPjK60js+DQZ+epKwfjslTgpaaodzAFLh4nwSJP5wJt
 ddBXOEMvobjnaRJcjsX234BeFqNU9SsOIRl4ADFAKFw==
X-Received: by 2002:a05:6000:2585:b0:4ef:a5a0:bb97 with SMTP id
 ffacd0b85a97d-4effe7be0c5mr4056419f8f.49.1797942829846; 
 Tue, 22 Dec 2026 04:33:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:49 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB on
 32-bit NPU SoCs
Date: Tue, 22 Dec 2026 13:33:39 +0100
Message-Id: <20261222123341.89205-8-midgy971@gmail.com>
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
 drivers/accel/rocket/rocket_drv.c |  14 ++--
 drivers/accel/rocket/rocket_gem.c | 102 +++++++++++++++++++++---------
 2 files changed, 82 insertions(+), 34 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 02aafe3c4..acfb3eec7 100644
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
index 995807250..33142687c 100644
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
@@ -91,12 +109,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
@@ -107,7 +157,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	mutex_lock(&vm->lock);
 	ret = drm_mm_insert_node_generic(&vm->mm, &rkt_obj->mm,
-					 rkt_obj->size, PAGE_SIZE,
+					 args->size, PAGE_SIZE,
 					 0, 0);
 	mutex_unlock(&vm->lock);
 	if (ret)
@@ -124,7 +174,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		for (i = 0; i < rdev->max_cores; i++) {
 			if (atomic_read(&rdev->cores[i].reset.pending)) {
 				ret = -EAGAIN;
-				goto err_remove_node;
+				goto err;
 			}
 		}
 
@@ -137,7 +187,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
 		ret = -ENOMEM;
-		goto err_remove_node;
+		goto err;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
@@ -147,27 +197,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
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

