Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E80606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RezhyPFT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4E6110FD73;
	Tue, 15 Dec 2026 10:44:30 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F96010FD64
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:45 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so376528f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
 b=RezhyPFT6LycC8JFG55w8JNK9ruXU1kJzXp9vOjKJfx0xUE6QVnVoT8UfMYxAzjDW9
 v+9cKBGsJ2ODXgoOj60scvJ9Lf8CPJIVoUfbJO2DUEhRVC6bveTLRgWMY+/+epNdXman
 QxUH2kZ2evil2Q45PUCpSfJmB9TliHeOL5DHI1H5roaaGwmtmuVUZjjRJvfvrZYG/Gc9
 BtA4epxyqDnNuaJStC1LHooGSSfefqND13X15wSIPO3stCriBn8N0B7KGSWtRaBiAfdp
 Vv5cxrTXEWWo008xuv4fGlkb/NoM7N6KK6HBD9F9FZiyyL2ODNFPSjgyhR0i9ZUMTO0Y
 t6GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331423; x=1797936223;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
 b=xrvdkgTbliOHjacW3a6wlOILtmVbxgUhqzXfLYAGJ0sQXfWZNA+nGCwsfz/0WieL92
 1K+zQfuFahWKQfc0DgBuvBUJWMqsuxm9ZEAP2TxMwYUqaxyFZv97qbcX5yWHnpNBB/9v
 UO0pmRzL2ZX6MqinnDlgD2Knbuq/OHoZJfuHdXOofzkC/DNTYhfAQaKeP8Sxd9FcR8Vx
 8K9iED9OqDbKQSP4DJTbqYba+m/JMwtqrt4OPA73RUe5oTTx6X0/3nWdeg+PueQAccDH
 jCBLIhTQnDLBso9xTKNHAx83D5N+nlvGK/iLx9JRPZsoT14TkouDc5lUY7GTHVyHr/nT
 bxiw==
X-Forwarded-Encrypted: i=1;
 AL+hErFBfheKqOgcHnFJia+9Kbh+CMypNb74Ur9vDw4mTjTvv+eUH98i7Z/j0RWSWlFsNJZCx35fxdkKAE8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEEObZzrODuIUVYTZ+buwMkCOTMUcRyf5q9Q1xQafvuVHHXaJw+
 a1Vit6VNfYC6s/N5dUvCtYqkaHs9w5cgHqCoC7ryfZ6rrqUSQnGI4nAO
X-Gm-Gg: AZFdTZdLo/SPyhogb+o0p1ed09Y9/ja+Xs4wn9+QFx4A+vmZ7sgiACYI3bAnK1UtQ0K
 Kyk8juj4zuCQyNQcpaM2uzw3IvNTMa8P//vDkdYhX4X8carRH4+M+iZ4xEpHD9D3Bh+LSDp0YT0
 6yk/Ti21UF/cLgZAqP4iocCX3gLEdbCidQmFq6ehrgLsAv9NZnCqrkex+ktKdqTOY/AZm0b+5e3
 lx5uMZXOh0FnnepnGxnyURH/1ejBudz/y2bVPM4Mb0yxrAB1nfyWSaS/lDO3Rn6CMUSH1RUAXTB
 CE+nv+uLAw2Rr7o9eBSFuj+ALevmmn45KH/3fs1JWY/fVAa9Zk9sQ8r/+goShirLAO3SVcde85D
 kviDxogAzBExprAKlt0CxQfS3AtqebhZIF9pzZ/4sYZ29S/yhmVXCAQJ07mBf/HfPFO7OoiTyGB
 isUSNuM8QXXwYlT7DTLzo3eDEc1YL2rwXTfNxR44SStsmIJ8WyoYwXJxHNIWxFcltzplt1AkUOy
 JD7A5k7eguA2Imi7+7av5ieic8P+W7C4ihQPNak6kfC4oZf0vd1U0CoiilkbamQIiMtupOO08/7
 XTrlPDXI3FYou5JargQJOkaSZW6/HahI58UKBKvDspR5WHLQUrizYhhDutbSE4fo+wHoL4Ce6WY
 =
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id
 ffacd0b85a97d-4e5587fc6cbmr16360826f8f.35.1797331423520; 
 Tue, 15 Dec 2026 02:43:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:43 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/15] accel: rocket: Keep GEM buffer pages below 4 GiB on
 32-bit NPU SoCs
Date: Tue, 15 Dec 2026 11:43:30 +0100
Message-Id: <20261215104332.1959585-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..3a81ebf09 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,6 +6,8 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
+#include <linux/pagemap.h>
 #include <linux/iommu.h>
 
 #include "rocket_drv.h"
@@ -72,6 +74,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.
+	 */
+	if (to_rocket_device(dev)->cores[0].soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		mapping_set_gfp_mask(mapping,
+			(mapping_gfp_mask(mapping) &
+			 ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

