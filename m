Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1703606A6A3
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBgZDUE4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6E701124EB;
	Wed, 16 Dec 2026 08:12:13 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69E4410F4FF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:56 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so11961005e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
 b=fBgZDUE4eStr18pa1ptc6nD9Uy4+SByJAnv6ZPn4H1KFjO5WQ7hZCy9n+u6nM/mhsY
 JXt1C3XcaWkE+RIE4KGZ9T+bKjtQmqJ/ZnSgAEIJQx9PcFaPDBIuMIkAg3RdMJys0vZb
 qT+rElUdKcx8g6pvv5Wwxtfmgcle+lZ9iEGJarXDrGtexwkSqqX0kIC+ZXgmohzVTB7D
 oG44uay4qnkwTxSHaCLsLijPDOAUPtSWHo6aXW5OE6IhnUZSubVY3zMR+U0Tf+X4AHJW
 P02swDFaR0HOMSipbMUNsFqbCwaN5hRop6Fu3AS1iJQIN37NJ6hu66b3h/yS8LB/z0KN
 gA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408715; x=1798013515;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
 b=0R9+iTTRQcQp6+reF4GpAagiUfzDuTY7Y+H6tWKMEKrWQWJrzVOlI1i/JHyQLU3Ct9
 Mw4ZKz4HbtLy3SOM4iKcoN+hFt5/uCreP3wfR/6nvHVmICPolI9S7WboxNPC9H+HbdzC
 tYfJIC9dHvoxeAqooBR/KOWYbl91YQYCt/u7Kt9y+S5quKhy4zkKpX2CLTdqoSkwiOSv
 NSACS2L321Lx3kzv7sGgsPXIkfULC4EK9VeBiJOvbyrLzGC9sVJtXJ+15L2A6x5rsBsx
 Cf+mn9tpU8PBQO5xTltaV7m5+J4IiW+GNztILy9e+KNRMbYGarecd5inki11prAAxHzA
 gMVA==
X-Forwarded-Encrypted: i=1;
 AL+hErGcImlyt7c40Zl4voGbWqpfxNEYzq3S/HZpe7zRVZIK1gkM555X4vzyg+KQ7lm4Ri2hHvo30feU/OI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhSiOVr07/rn96fC/Jco7wnMSfZCY4Iy0UlUQZpsTYnBM0104d
 Vbv859i8CRCPpKRclwM0yAgfEJ7mk6TZ9776HjpBVXdQF9K/35x+V3my
X-Gm-Gg: AZFdTZdEVUlQhrr1HkGACSob2opWKvtcm+3pOGHjwdzI4yCL+avSpXTy44IX6agtuum
 3L8TyRrX5qVx2AcsDxzw5yp4i/FdeQatOFZ89mnjjWEoS6ulGr8zeeEAZ1p07JToGovP1nGFcot
 AFNqkyGTjrSgYb9RWTPmv6OWNLCegN2KJBOr9xvcL0GTkrHn1fbNA+seCMAaYhThFJ0Rwu7Udnk
 N1Klj7sX0NE+jOjjGkxPPBTqBmrPvSkQFtjihZd0c3HQSgkbmK5Be3AcwUMxnST3K+iJrnLuTJ/
 9lrUa1nFrl0qEaoxyWRs9poYIfDijSLK9lmB+QODO6+A4t3mw8HwynDS3ezuzSj6bdYNxceA0RL
 XT4PoGTW8EBp8TMmE+PqdfvIzvT6T+U2kdA6rKRE0/HZQ5XK79aPgHoAeWFxBCL//k8Hy5iwxMB
 dNB8omVmjubIPoA50ya/v/UAhLG4glgfhFduiegC3Q16uXgDDjP10g9rUXEhxxlk+PZZSwXEkrp
 AMsReHuPdEvOhbdKRGzS1D4KGb9xN6FUfrHsgM7jnnrnZJXsRu2SXGabyQZuKOl19shMtVMzKbQ
 3RdSd1ISdCt5gC0f0MnncW9873pfXbJtPVyEDVgNC5KxciFQOCoFx0famiB9USxlOtF8GjStePU
 iXZz9wZl3YEFvM5//nPlL
X-Received: by 2002:a05:600c:524f:b0:4bd:95e5:da5b with SMTP id
 5b1f17b1804b1-4bd95e5dcd4mr7885065e9.18.1797408714550; 
 Wed, 16 Dec 2026 00:11:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:54 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on
 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 09:11:41 +0100
Message-Id: <20261216081143.2332759-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to GFP_DMA32 when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..5debe6755 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,9 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -72,6 +74,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open) rather than the devm-allocated cores array, which is
+	 * freed on unbind.  Note that on kernels without ZONE_DMA32 the
+	 * GFP_DMA32 flag is dropped by the page allocator; arm64 always
+	 * provides ZONE_DMA32, so this is safe there.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

