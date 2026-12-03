Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3151606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=pXsQhJ9o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03230112965;
	Thu,  3 Dec 2026 14:36:19 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B25E611295C;
 Thu,  3 Dec 2026 14:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=bEwbixSx1kJz/HVAhsnFjNXMuTsxzqOZmX+KQ4o1pbY=;
 t=1796308572; x=2111668572; b=pXsQhJ9odv90/CpZYcsx45R4gcjicKXk6p7Xwun0EEzCXYT
 eIJpCkQx7wltNl+7JTkcZyh+6ynTm12F3SWD6o2Ab174dOCKBns5LuhOXYEsJdUc8HrrM1tSJNcbF
 e+tvOaLaN7w/zVcJMOeVcM1/DRdJkRfJhU3TwdH2vRsA3pMOZklqcoHp0Q8igwgjRGWdQQmB1K0jC
 Prmnq9FAZd7ADYb7Vb19G5B2C0cf2Hod+6FiCT68gvkbk3sg/xEgY/5mPZQ31PEJYx8Cg15ahrg14
 8aHvFTn280PD3cNlouDkNNnMcROjycyr2pbSb/zQJiiKCs4cAvjPRwYQsZSx88JA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7ut-00000001gUY-0BCu; Thu, 03 Dec 2026 15:36:11 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH 2/2] drm/etnaviv: Check drm_sched_entity_init() return value
Date: Thu,  3 Dec 2026 14:36:07 +0000
Message-ID: <20261203143607.7351-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check drm_sched_entity_init() return value since ever since commit
fd177135f0e6 ("drm/sched: Account entity GPU time")
drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
the input parameters.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: etnaviv@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v7.2+
---
Compile tested only.
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
index 7bd7aef723c3..53003c31d7f9 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -83,21 +83,29 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
 	}
 
 	for (i = 0; i < ETNA_MAX_PIPES; i++) {
-		struct etnaviv_gpu *gpu = priv->gpu[i];
 		struct drm_gpu_scheduler *sched;
 
-		if (gpu) {
-			sched = &gpu->sched;
-			drm_sched_entity_init(&ctx->sched_entity[i],
-					      DRM_SCHED_PRIORITY_NORMAL, &sched,
-					      1, NULL);
-		}
+		if (!priv->gpu[i])
+			continue;
+
+		sched = &priv->gpu[i]->sched;
+		ret = drm_sched_entity_init(&ctx->sched_entity[i],
+					    DRM_SCHED_PRIORITY_NORMAL,
+					    &sched, 1, NULL);
+		if (ret)
+			goto out_entity;
 	}
 
 	file->driver_priv = ctx;
 
 	return 0;
 
+out_entity:
+	while (i--) {
+		if (priv->gpu[i])
+			drm_sched_entity_destroy(&ctx->sched_entity[i]);
+	}
+	etnaviv_iommu_context_put(ctx->mmu);
 out_id:
 	xa_erase(&priv->active_contexts, ctx->id);
 out_free:
-- 
2.56.0

