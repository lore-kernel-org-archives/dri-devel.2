Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56C0606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngVf46bH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E414B11269B;
	Wed, 16 Dec 2026 09:54:26 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 377A610E359
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:53 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso15457865e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
 b=ngVf46bH1UMuGkNRZnM1rra5v4yZPjlObnH+U7odFrjlDTqnP7vaCjya5i7Fh/HKXc
 yqyG8ji2jcH0LalysLgA3Id5K30rnZOB0FOhMYsw+UYGTNgzY48HNBD8QYMbxJrqI9HZ
 9q1wPjgpj82YHuTAtHGzu+EoP1c0PHMudxreUVJDjNVu/HUCD42b9V2fQ/6SZQ2vYgZG
 gan4l9h9gCr4gmXkZUXLLjuRwJAkocSxvcxl6A9xCY0a1q2BaLr1zzQxhLNNtFGlCnBU
 Lp2bIDje0VC4rohqYtYCAfT179gczadpLiJ1f/gWmT4E72rRXntZh7qvMu0nfXkZnRQF
 5Yzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414832; x=1798019632;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
 b=GiCuSACW7SJY8TQjeybQIC4jbo6F/mxIZdsdsB3qJq6bt24XaHKTTHZ0QpYlNdHudu
 7eieDxIpW2TP7dwv1EO873CABZEJEQ4ApVt0C/Ag0AoNSG0O7ndEHW6+lFYLId1dz/em
 OpGkTydRx1nwBnn/X4whw8dEIx1Ep/CrMlfBzZsP40OPKggJnnnlBIf+WVpQuiyZH2lC
 r1Z48lxOGPQZyXrvG9TCgNbDGHLYcEOeI1S++4oJatm0zo2drXjoXkNuxB2VGN+1EPp4
 NB3AnO13RbJjkLOmXIXqTGimG/XAa6b2A0rbMpkP5xEAnAp3Fhz+M9zwEBXLchkkL7cb
 IPtg==
X-Forwarded-Encrypted: i=1;
 AL+hErEgcdtp5KNionNaRh1NXlDOokFwnmeriYvmzTT/kH75ylDgw+C1eta8hPuHR6lMv8sW+kSsUBe5+5Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPS3x84j27DWCS2pSNWeDYYDnxD7Np0SarSdEc67BG29bm7LpS
 SkLzCWda00gnFMbtsYHdy1DHY+JWO/RqI63pE0uUd6lQpdFH9nJQgqYU
X-Gm-Gg: AZFdTZcydWlGrdPQ2VcnBgu8rxulzHAACcOvMYOZrz4tCwOzHgP9ZUEbZVFSb0cCkwb
 juAsqi9JwbBHsXWHAUZVKJzxHek7+Kt98JCiQImmTzqE818fLSIjGF/k8ZPAnx4r73MQBJQCszi
 /xNJItoVurM0tZLn6We7fRTJiKCIejbB8xSFpRxAp5XhXeCCOu7ia9QRQR4JLWUGvurcqiljuia
 TrCFm9Yv5NwhL+gOgOaEUZi7Lr+slnriy30KLfwqIJn+prctARaMVe329aQum5Nwp88tkICbT9z
 ZKcTRgnADC3o2u5fDpTZYn3tOj3GISu49xUAQtZIkEmrr2MJdwQeeI4iAc15lznFJEYUTcEWQ+t
 G1ZZv9dFGOJEshKOxDUszMPwNb0YvdZE/JWxw9qw/N1Wy7o9HvoI5WOWFcB6tqgATj6hdrV1FRE
 afHFXix9bgFpAA0dMyTQbGRJ5XTKeTlTTS3zPa4SVjVbbciplbgcZVrZr65UL+QkdKhu1kgz9Ji
 aJ6wU49po63O21d2EVn8/8a0csL/8K9IE2WZp8eHlx3GhbNLl0aOblhIYroiIpWULo26DSpmsM2
 qwhQdN3nu0l6L16+QwybdcPeb7vMQ9uTYSxiVhTOVErig0cI7TZWGO+jOyCSdtNHpiWg/XYkfxB
 s/RdiBXmGfEggmLu0OFgf
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id
 5b1f17b1804b1-4bd936c9588mr32112925e9.29.1797414831492; 
 Wed, 16 Dec 2026 01:53:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:51 -0800 (PST)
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
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on
 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 10:53:41 +0100
Message-Id: <20261216095343.2504526-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

GFP_DMA32 requires CONFIG_ZONE_DMA32; without it the page allocator
BUG_ONs, so fall back to GFP_DMA when only ZONE_DMA exists, and fail
the ioctl with -ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 7ce991771..09361f17d 100644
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
@@ -74,6 +76,35 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+	 * freed on unbind.  GFP_DMA32 requires CONFIG_ZONE_DMA32 (the
+	 * allocator BUG_ONs otherwise): fall back to GFP_DMA when only
+	 * ZONE_DMA exists, and fail with -ENOMEM when there is no
+	 * low-memory zone at all.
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

