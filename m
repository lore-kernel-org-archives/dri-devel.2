Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75EC606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Xay9xKoZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 156FF8952F;
	Thu,  3 Dec 2026 14:01:47 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B85211128BE;
 Thu,  3 Dec 2026 14:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=1dHkKlw1YwEiNoxlJ/maAbBt9iR11F7p4xZZVm5a1Bs=;
 t=1796306495; x=2111666495; b=Xay9xKoZ18CIQOaUdQhcuMSQ1isKV6HeMpFcTeZFIXrh0OI
 RbQjPWvoc+ubwcxV6ejAttEJrP3n8tWDz9eVFKVKpmLqhOXgzUtd1v+SbnH2byvSCZEictgS9VKlS
 QlpDoXLee2g473IGPoapG02rfenqGaSXrAESePMvllbnB145n/JUM1sxoGJ01ntUIuUUAxy0nyaIu
 7s/hHenfSAVfgA8mKAQO6mljLbxJN2PkRDWL7RHo4/uv16lehchh+hDKsjhBqlyI+NcS5tpjmkvwg
 V2oCn7+eqrH1xnLqekf7UQxQV2/TCvWSBR2GfSYLSThmwTXgSPcRU8RSQGZ6UezQ==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7NO-00000001fWj-0SY9; Thu, 03 Dec 2026 15:01:34 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org
Subject: [PATCH v2 03/10] drm/etnaviv: Check drm_sched_entity_init() return
 value
Date: Thu,  3 Dec 2026 14:01:21 +0000
Message-ID: <20261203140128.6813-4-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Start checking drm_sched_entity_init() return value in preparation of
making that API a bit stricter.

No functional change intended as the failure path should never trigger in
this driver.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: etnaviv@lists.freedesktop.org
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

