Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40F7606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 04:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoWxobcf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E921C10E038;
	Tue, 29 Dec 2026 04:49:20 +0000 (UTC)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA14110E038
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 04:49:14 +0000 (UTC)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so3149128b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 20:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798519754; x=1799124554; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
 b=ZoWxobcfhs+hHFvCOTBpfZb5Tw5CToUj1uukKG3OJudJ7SgMmgMMOdPOqKZuBNX/4z
 xtzWu8ZOaxbvVSv/0l8RZIojRfxVuxZM4f9a5ly5lhTfr6qjvVg/LEgNElpLEsciYWh9
 G5PPLRgANkDZpQaulBSNetVEZj2LqC+gv+ggDnifvVRIkpiiD5jWNsiyNU2hsRvc6UMO
 LO0B6CTCM3sehTpzjI9JIHKwVziEL8FU+puO9UYQ1d6rSrOUFBjB4B6IvVK8CG5/ewaE
 k//E9+6n2UFQ1/RkOJ+UMCkYgaRQmo77zG/P1S+isa0fnAekELUNXcVPPfOIeGRUJXaY
 hhqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798519754; x=1799124554;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
 b=OsYjjv58x9S/mycJPxa1k0soGT/LGVG2NaPNs/gx0BAe2Wkp/vwTw0BTv0m1IBcoix
 FpDXZxY+g7myGCrYnFa8wsYL/rlqMIm0556fX6hgBB5wlNx8KExJ3GjBwv5HkXrwoVUf
 rAvcMDuku9sQVusvWW4fB7KHZzLxWsWOpZsfQiTDwNYjx0ap6N/nG+s6zjz3+5zTb8E3
 AARYEsy3blFC38bjrxCi/3IWJN8kAaFLJYFEYFlbIj1youYK1NxADIBz5kxRI9rMaq36
 dmZwfM4ZubM5p9aTOZmj105XWX89PgBBluvcQTFfY0QohCR0x5vTHfnsYNaGI4oHoRlj
 yApg==
X-Forwarded-Encrypted: i=1;
 AL+hErHqiLufXG4ysiq8IU2xBokzj2qr7zFdVExHY1B3niWfMTpIGCSIKv7CWVcG3n2hRb1wbFPJLnHwSZE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGUgFDZX3sdX60tcZZ82TWIF7uBH74BAeFdC7xVUAyEJ9r7vJ27
 Sb/6t7TMp/Oqhw8uCgzRr1fTTUBeLZVkbCRl7fP3kWIfKUEpiq7/Q1vK7LiztkAcOZM=
X-Gm-Gg: AZFdTZdVv6cAFIgHfGQ+YBc2JZRgj+WQlVVtoxI4Bbal6Cuidag9h3dF7iEKvHeqZtO
 m4dBYKR4ufJUTDM9Zf09v0/O/kyiU5UL09diabFKARfobj91elFmqH4nFmkI7ybVeG6YVZ/4bSR
 aFsTVFFdUwpYCLBVBSrzOqXEkFfTd8/pM9iHPrRhNJoxhf/aGpjCGkzUZN+761JzO9vnVZ8prCJ
 BXvafGpo6Nnlq3+AD6BhTq7URfr3Zkd5bM9oyWHlgBMiHoF6NNF9hPydEkhssp3BPXwR8pF3YGL
 HXdlmnvEAenCaIpcq9zhbsgQXnOzEjQgbqcGbyQX4LuBvK8eZ/7XeEFFhnZS4RK7TCypo1I4dTP
 dKCpO0OERIFdFa6OCzWVbWEYPwud2ingS90ShvKHv1njFqgaUdq33hIX2NajKOlG+iqc4/UcacG
 TCRFMbDd18RKntolHslkSNf9SwQB3ZwyqyqouMtQwSX1O3Nb4oz9v7Zp2oFgjMdsyT9rvmA4n+i
 JSIpNeCdgNJMF95BFWZB5kkRSrj9VZpRdjSuTZRNCmUBuL/fcCBCPgH2NdqAi/MU9S3eGrclSTZ
 lRk0ZhB3pTEMwX2fJ7S9xgllWKLK9xyfoJIifqS2rQCUC7v9aFXlx+ZNi2xIXMAoEyENI9fAig=
 =
X-Received: by 2002:a05:6a00:2e15:b0:8c8:f3d0:f85e with SMTP id
 d2e1a72fcca58-8f274c04facmr12921485b3a.4.1798519754042; 
 Mon, 28 Dec 2026 20:49:14 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246253116sm21726600b3a.25.2026.12.28.20.49.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 20:49:13 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: disable IRQ before destroying workqueue in
 etnaviv_gpu_unbind()
Date: Tue, 29 Dec 2026 12:49:06 +0800
Message-ID: <20261229044906.2618216-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

etnaviv_gpu_platform_probe() registers irq_handler() via
devm_request_irq(), and irq_handler() queues gpu->sync_point_work on
gpu->wq. Because gpu->wq is only allocated in etnaviv_gpu_bind() and
destroyed in etnaviv_gpu_unbind() while the devm IRQ stays active until
platform remove returns, an interrupt arriving before bind or during
unbind can queue work on a NULL or already-destroyed workqueue.

In addition, etnaviv_gpu_unbind() destroys gpu->wq as its very first
step, before stopping the DRM scheduler (etnaviv_sched_fini()) and
disabling the IRQ:

  BUG: KASAN: slab-use-after-free in __queue_work
  queue_work_on
  irq_handler
  handle_irq_event

Request the IRQ with IRQF_NO_AUTOEN in etnaviv_gpu_platform_probe(),
enable it in etnaviv_gpu_bind() once gpu->wq is ready, and in
etnaviv_gpu_unbind() stop the scheduler, disable the IRQ, and destroy
gpu->wq before suspending the GPU hardware so any pending
sync_point_worker() finishes before unbind suspends the hardware and
cannot touch GPU registers or restart the FE afterwards.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/etnaviv_gpu.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module with mocked GPU registers, and
  verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Vivante GPU hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf52889..9182ffc89 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1834,6 +1834,7 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	init_waitqueue_head(&gpu->fence_event);
 
 	priv->gpu[priv->num_gpus++] = gpu;
+	enable_irq(gpu->irq);
 
 	return 0;
 
@@ -1857,10 +1858,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
-
 	etnaviv_sched_fini(gpu);
 
+	disable_irq(gpu->irq);
+	destroy_workqueue(gpu->wq);
+
 	if (IS_ENABLED(CONFIG_PM)) {
 		pm_runtime_get_sync(gpu->dev);
 		pm_runtime_put_sync_suspend(gpu->dev);
@@ -1931,7 +1933,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

