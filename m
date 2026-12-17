Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7811F606A321
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd2YnRHh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D53EB10EF77;
	Thu, 17 Dec 2026 00:18:40 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26F7310E42E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:50 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so107896f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466668; x=1798071468; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
 b=Qd2YnRHhbgaEY0Fj3rHuIPYbKVHSkbJ7lKLfoKv0jO3oPrnSPX7vM9rRxsGyX7COdT
 w91VQfSKNTFbfC3dgDkRKbnMPTD9eeG4He/0sb6GHFQ9I8LGwoKWCy3Yu7lOtZLzvZQG
 sD8gp1w4LxI/nEMVbx+DNKNC1bHZEFYpj/VHEwAN1gZLNHotrCsAd7aGlr1uKvN9OZxA
 bYhmgNQX82sJ+O46/YQIL14G4z01LvtDqFZeA6N4T1WAa8kcuai5HKtMnueu7Dt5sOoP
 /26UfOnfLAZN62kiEYVdY4T2QeGOiisFeTV5irjCy3V1BfglPk5dIjR6CalnYCCnUgzz
 3k/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466668; x=1798071468;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
 b=FUxJkY+cPPlQwOt9r4WqNcQPILNHHz0uqkr9IlFNz4/mT/4vc0IL+LPzAcFWHHwFPM
 BYpv8me7XAWMexYLTUvEcucE0weeVDqcZh3B8P9nsImP482ZntJnnum0Pejz1ZA74Xv8
 kAHMQCzZTiOOmmrzFGVbJkf1k75fHlH01JVD9cqeOBvIEbd7aXCRbmcIBA9rlVNMB4XS
 prpN/noOOVHqQU41AmhX4TgSOUagnTIQwfzSfyvu0I0AnM4TvY9xOYi7kkY9y3sg+Dwp
 uteUi/AUZ/x1FO+qRYkY0DRP7syU637mIvX/odCbYnCYNL8RIndtNRFHeW5NGLnOFpRR
 VhHA==
X-Forwarded-Encrypted: i=1;
 AL+hErEoTecokcXSqUSj5zdWPDYv52TM9vKgZGkim/vbQoYowWlTYo+xTHlpkjOaWMttevKWaq2kXwqvyuQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEqELU2qr5p7zBNsm8TmR8fLXsAWdHniW1ENvQkoSeZWDJbOoe+
 qQhvKXw6BN08kQ3My+qEU6zs+gHLrVHWUhWAnyTW5dloT/1yxuGiTS47
X-Gm-Gg: AZFdTZenoiExIvzNkSBdPFcTvUjoVAKQM7tfBNiXZdvwFcPzSeY86pgR6oYV3vdmXUn
 opy2cw29MMC5FABqLbNWo3p6QdnINwEKqhsUskZuVh4y8d0OPcEnrTdwdFCr4YW+o1+2BNGLC93
 135EwzfrqKUgz1dGzWTAwceFUpScA9kXke/ad7g1dlO07UuWt7MnXi7+/DMP/310js26GbwlcK4
 2e4Vqw3XokDwx/n39eJ4nTaVN/k1VJrpw3vc3BkpDK/C/2rT6QEMPtM2xLXjYGNsk4XCivdpXA2
 B3zAgv30I5GnVVkDEeKh48/iXD0XfMs5VFQtqDaRX33d5H1eUGbA4E27i7XlIHMaofEHytf2rlB
 tKQYMwFbjVV87bPzsUVK6hZbfMQvQhEerYQBvwiDxPB7scgXVGkPaRZfORnbaD1uCsBiDUknajt
 gs+u84kuWEENNKNrzuqjNWYWW5odgFTk1OdzI4+8bKzdogPZ53jw8QoZ9CdhwUsRMG1/iUTbLn/
 H7DDAKpapTslVlP6j/iZAQfceLoS+YVHTA8xf9XFkgXoVWy09Jt3Q+L74Bol7gPMQXzY+moRpg/
 xHzZ/nHx7oCnEOo5qzI91S35L7mvHp200ek7zpH5sS7EgsH3veULeVtn+BKRgBCo902K5NU0orx
 pu9sPOe87Ic728INU0n7W2tqi
X-Received: by 2002:a05:6000:2f8a:b0:4ea:2b86:78a with SMTP id
 ffacd0b85a97d-4ec209bcde1mr215950f8f.56.1797466668380; 
 Wed, 16 Dec 2026 16:17:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:47 -0800 (PST)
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
Subject: [PATCH v8 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on
 32-bit NPU SoCs
Date: Thu, 17 Dec 2026 01:17:33 +0100
Message-Id: <20261217001735.3242899-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
 drivers/accel/rocket/rocket_gem.c    | 32 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 82e796ea3..1c7beef43 100644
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
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores, sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 5443e4c16..edd3c83ba 100644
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
@@ -78,6 +80,36 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			drm_gem_shmem_object_free(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

