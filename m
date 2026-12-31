Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D351F606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozgVhg90
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DEBD10E3AF;
	Thu, 31 Dec 2026 20:29:44 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF75810E3AF
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:29:38 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so19528773eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798748978; x=1799353778; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
 b=ozgVhg90RbVnnre9RdeYn8V4aLmtGnZdNA1blSSfGYMXvvBeDiBye4+LIj6qC52ADc
 kUZ6/alrJrAioog8HLhpneWk2rrOhaTonzL8kYexBG+anAweyh5sW17E/UJ3Jivl0se+
 NeM8lL/3YqbZfsCG0BtmE/Ug+u4Uougs97ierRHdqji0umVAlAt0uUTLK0wDT7z0Oi0F
 Uc+MfdhUaflGFxS7dsE3KDYoM/vaA6kAM4pNmp75+0VDOeVUGpJMXV+I2lMd/Hh4CYyl
 5Z2e1Sx1eIUqDBzut+2fWCTyh6UhM1CaX8f4ml2m0S4WSzQrHbLsAcVlUhmWWvc3tgvV
 niOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798748978; x=1799353778;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
 b=T2Nq/1PG0r5h7FoNmD8WkY6m6Ax/J51fKxWGfowUMZrvToK4TBLpQi5VbOE+XHpPcW
 cCLgq7qD7Y+4sQl1pOrcgz0STqbiTbNIjOh6htzKjDiCB1LerfmK19i6pFP8RJDRkSdt
 r4HTVA8CtfMFGVvzYQMpFYtUR3LRi/q52vTfYuY11OMfZ6OkGM1r42rychRXcW8BgcY3
 XgRYtdHy2hUDl+T1rN7o16c7rQgPOPoTOk9dyMS1Sy0CA7E7kLwbck3vNSl0oaLLKPDj
 jJXsXrDq5fGGwLItg1N6vQnRxt+xj/RM/t1cgKjuArqgU50fUipP85kY2rRWDDM39P3i
 mUqA==
X-Forwarded-Encrypted: i=1;
 AL+hErGfrVu3nUx2fD6QJw//XqbxoFg219p/UYvnLv+nU0yFUe3cvPScq7p2wyvzRy6ErLAueIh6SNSImhc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFz+8T+/R5+4q17y5KS/IKIcZJVPRSDN0iYVLZRAaCcQElyD8S2
 B3yfP9xqE2zKbP9a4qmnB5jVi9vbFs/JRXIQJw9it5NjUTFff1U6aA7w
X-Gm-Gg: AZFdTZdmHVbLRoDRq3BPfoBO3mNFN+7g4PfSui+tQWdhOlzWS5s3Zeryci6k5d+NIZY
 26hb7eFGTGCffaxhJZo11HwvJ2OEn5ZFH3Am00iSrtj+IUG7sJn6FmInwMrFeP7edn2wRij3bwR
 /yPCvvFpqvynlRNWfmpue/UUupRD140kZJwmvU9nIO5s/huNXyQswQdmdjgSLw/4zUEqVvIkI3A
 RlCDlvSutmDFq/LYDRs9J/qHmt78TPC3I2fzOwFBfV518Dm6tgR7By4RImP7Ki/LKSGTl/o1pIZ
 320Bbv8/cngOnhmDuqgrjtQdIycrWoE9CaLptX8QBMkotzU8R0Tt7gK3HXKwRYOapsjoIyseARh
 idFMBu/Z40dXewkINZHGQu3oG/gcD1vucBHSzrM2Fq9Wa3ISHEjrYKNNUCS+VwSmOd+1W8a5RsT
 pD3Zd/mLwrfI0LBiSUKVsjyCxOXZua4t7oqgEqc0pTTP/pPWahCaDOu5vsGaeiAilood5S1YRpC
 TzQA7G3u+w4esw1yeNXb3N0pdtWeFALUjKkd2sTv1PlaSzjfEhO5xqfuVt5tDjHCHvMd+txejJe
 XHoowZqGRmgxSVi3ctDfswpJcGB31cByR5I=
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id
 5a478bee46e88-38b27896b1dmr47584861eec.8.1798748977806; 
 Thu, 31 Dec 2026 12:29:37 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18c351sm106315425c88.3.2026.12.31.12.29.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:29:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/exynos: fix G2D teardown after component master removal
Date: Fri,  1 Jan 2027 04:29:31 +0800
Message-ID: <20261231202931.3226161-1-0xbeac@gmail.com>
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

g2d_remove() frees the G2D cmdlist DMA allocation through
g2d->drm_dev, but the component master may already have been unbound and
freed the drm_device.  Free the cmdlist in g2d_unbind() while the DRM
device is still alive, and clear g2d->drm_dev afterwards.

The G2D IRQ is devm-managed and therefore stays active until after
g2d_remove() returns, while g2d_remove() destroys the workqueue that the
IRQ handler uses.  Free the IRQ before destroying the workqueue.

Also register the DMA device before allocating the cmdlist so the
allocation and free use the same device.

Fixes: d7f1642c90ab ("drm/exynos: add G2D driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dab63a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1407,17 +1407,17 @@ static int g2d_bind(struct device *dev, struct device *master, void *data)
 
 	g2d->drm_dev = drm_dev;
 
-	/* allocate dma-aware cmdlist buffer. */
-	ret = g2d_init_cmdlist(g2d);
+	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
 	if (ret < 0) {
-		dev_err(dev, "cmdlist init failed\n");
+		dev_err(dev, "failed to enable iommu.\n");
 		return ret;
 	}
 
-	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
+	/* allocate dma-aware cmdlist buffer. */
+	ret = g2d_init_cmdlist(g2d);
 	if (ret < 0) {
-		dev_err(dev, "failed to enable iommu.\n");
-		g2d_fini_cmdlist(g2d);
+		dev_err(dev, "cmdlist init failed\n");
+		exynos_drm_unregister_dma(drm_dev, dev, &g2d->dma_priv);
 		return ret;
 	}
 	priv->g2d_dev = dev;
@@ -1440,6 +1440,8 @@ static void g2d_unbind(struct device *dev, struct device *master, void *data)
 
 	cancel_work_sync(&g2d->runqueue_work);
 	exynos_drm_unregister_dma(g2d->drm_dev, dev, &g2d->dma_priv);
+	g2d_fini_cmdlist(g2d);
+	g2d->drm_dev = NULL;
 }
 
 static const struct component_ops g2d_component_ops = {
@@ -1543,7 +1545,7 @@ static void g2d_remove(struct platform_device *pdev)
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 
-	g2d_fini_cmdlist(g2d);
+	devm_free_irq(&pdev->dev, g2d->irq, g2d);
 	destroy_workqueue(g2d->g2d_workq);
 	kmem_cache_destroy(g2d->runqueue_slab);
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

