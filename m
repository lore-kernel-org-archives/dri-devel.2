Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E9E606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+vlOhbY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B89810ED71;
	Sun, 20 Dec 2026 23:14:15 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EAAB10ED52
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:21 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so3091168f8f.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808400; x=1798413200; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
 b=Z+vlOhbYKThCHZQt1z4MV/LRTVWFNXZMf02tcRHPrUpJk4v55TKChyjUD4YWvykZ4g
 LyxOt7kdElfn+xFMT19nwtPowTiFTVuyNKCOG5U7pOIIoc8CiqGv+kwRvHgBc4wHN5jB
 YVle3wdNdrQJ4gNWWJG0A5sYPaZbtWX+oag1YA92BmBvmY4j9RncpGLyrnFPv7ZoXDxN
 KD/fU2aZb+2FkxexE4RDfIwr3oaYB6+5VqXlrGzW923EwyO0HNfKsB3Y0UhFxvBzyouD
 acvKSO+jWUHWDm4rUC0ZC3DcK+2GCP+cC1xZ4Rvqx8UepoVp1dBhKFHwaa5eTdRrCQkN
 bxMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808400; x=1798413200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
 b=2FCINAeOPYKkkqhJjV2zj3UnQ7qeKLj/8WSwe1sY6AymWLifi2iIvxJzc1R84QBphY
 UWGeIFbUJ4WFfbb5mKxCTzita/vQ6NXztjHEo2Q0BUTw6QzvjUPy4RcUh+5rfY2diIEQ
 UYa0glsIQgpbdsYFSCcCOY185qdw1/nx1X/TkE1ZlR2szkLeIoXXzLUq9FhU1WkXHxGQ
 o8ltL3HJQtt4YnFC+jDXuJCooLMEqqyWsLeSYAlw1cP1d+0UxxgmBPgLzAHQMQQ3Rn+8
 bckpYlzWV1aNEysc43Pn+8C24ViRmcVdiCtyluWm+jKJkJuubgyGw4mARTQ7G9iMh5ht
 u1IA==
X-Forwarded-Encrypted: i=1;
 AL+hErEY3ubSi6yXREzDGHJzVmmLOpcpRKK/bZt41NPcWkRaF1XDar7IRPHt/AdceO9ACb1DHQvCl0btMFw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8yFeGJaQuE8CA70I69PeY61vSf3Fcar3YKrIcs1aIkx0rCiWX
 7AHVRlOjK6cvWvDitBQda8MSE8Cj16ziTREn9mihibTY/1lotpZNU+km
X-Gm-Gg: AZFdTZdMEVcdA/i6FX5SCuw1Mki29JNLZBStIcJpsJJNAMDgYg7WkB88uh77a9AdYWf
 yQtcesu73nxl7yO6f8Dy9ZgWWg8zN/YufYvqPbIXG7L5oDUCzSEhbMjIvzqgaC7i3RTnqXaNOCS
 hPDMNG4Ge9Tw5r0kySx5IEDcn5YPtOeHISWKxEiMmN3PVEuMecU2Eqqt+2yUO9hkRAWdjwRNOE7
 cPnpU9ufYjLPVLaMgkeElS62YW4fzbsxzG+UrRYVzPL0NHe4Xrrk12HdyREM3C5OAmX6B1HLju4
 zjAwQWykj7+F6rmrLEW+W/gci4/PL94wqh8iq+cM+Uj+5hNf+gGSWWYW5J7BPaRgNZP8guxV/M+
 XBxvOhffRTE4Unkzaypg40h6/fTSq5HCNL+A7K+Hpdq7cvEiaD5c3f3VPXmmxQ06WLh+EKUg7Qx
 xc70an/WrE5mePNPBvKqfb5MyVvHgHaLJXPggJhx9xHsFxNQ4P4bVQ+EudlDatCJDbuE83IlG4q
 sC2Tt4IuMBrM/XHB7UPqTMPFOGoffiPnpzOwcCzHks58jm0wYtfWhR6qrPCG6InzkQqmfKGnvSq
 77qL+T/u9q5gNLeUXSaW53YYOtCduixkLvRd5UVPisklBySU+sz8wBv9XBoaRfhS7YzYsym/ISL
 X/TYxqT2YpQsCrNiAEsXjuT/9v2OemZnh8u0zHLX7UW7pCA==
X-Received: by 2002:a05:6000:988:b0:4ef:ecf4:f6c1 with SMTP id
 ffacd0b85a97d-4efecf50034mr147322f8f.43.1797808399746; 
 Sun, 20 Dec 2026 15:13:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:19 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on
 32-bit NPU SoCs
Date: Mon, 21 Dec 2026 00:13:06 +0100
Message-Id: <20261220231308.40951-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

