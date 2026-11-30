Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE37606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Fc7H/KwA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37C1B10F367;
	Mon, 30 Nov 2026 18:34:49 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3195A10F38C
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=BMMumpx9PR9VvwJwEQommQ8ggxm1x8BM3xUIYNi2C0Y=; t=1796063683; x=2111423683; 
 b=Fc7H/KwAn4AZL8Hj2JgU09EySQCP7ex+0es7MeVo53BY7OYH+wjsHYbFmT06Zejdmuui7fYcUTW
 j0KwBHAM6mjO2Kb/lwz/j8EZLMMSq0a0Ykeco3qLBSz+5zGbhK4/uplOFPL5F1GZXzU7vD+fJDLKB
 DNhjImdhhwNOWhBCXyQmz/rAqgH7M85SeqBuubadKEil8+GJE3VAiMJU4De5n3NBcISVaAxkc9+E+
 OQhTTndZXWXBL+KGoSnadooMpVB8M7j7wvLQCskJ0N3WrtEQDoJXYSkmeKan1EeFbtJmOPyxRcBNG
 uyHrU8iTapwc9rD8mMe4iJlOKfXeRuu1OS+g==;
Received: from [179.105.94.163] (helo=prince)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xY6D2-00000000HMo-0Tvb; Mon, 30 Nov 2026 19:34:40 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Iago Toral <itoral@igalia.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH] drm/vc4: Use delayed_work for the BO cache timeout
Date: Mon, 30 Nov 2026 15:25:26 -0300
Message-ID: <20261130183424.185283-1-mcanal@igalia.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BO cache pairs a timer with a work item whose only job is to schedule
the work on expiry. The common kernel structure `delayed_work` provides
this directly, so use it and drop the timer callback.

No functional change.

Signed-off-by: Maíra Canal <mcanal@igalia.com>
---
 drivers/gpu/drm/vc4/vc4_bo.c  | 24 +++++++-----------------
 drivers/gpu/drm/vc4/vc4_drv.h |  3 +--
 2 files changed, 8 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_bo.c b/drivers/gpu/drm/vc4/vc4_bo.c
index da4b11b7ce9f..360518b46381 100644
--- a/drivers/gpu/drm/vc4/vc4_bo.c
+++ b/drivers/gpu/drm/vc4/vc4_bo.c
@@ -526,9 +526,9 @@ static void vc4_bo_cache_free_old(struct drm_device *dev)
 		struct vc4_bo *bo = list_last_entry(&vc4->bo_cache.time_list,
 						    struct vc4_bo, unref_head);
 		if (time_before(expire_time, bo->free_time)) {
-			mod_timer(&vc4->bo_cache.time_timer,
-				  round_jiffies_up(jiffies +
-						   msecs_to_jiffies(1000)));
+			mod_delayed_work(system_percpu_wq,
+					 &vc4->bo_cache.time_work,
+					 round_jiffies_up_relative(HZ));
 			return;
 		}
 
@@ -608,8 +608,8 @@ static void vc4_free_object(struct drm_gem_object *gem_bo)
 
 static void vc4_bo_cache_time_work(struct work_struct *work)
 {
-	struct vc4_dev *vc4 =
-		container_of(work, struct vc4_dev, bo_cache.time_work);
+	struct vc4_dev *vc4 = container_of(to_delayed_work(work),
+					   struct vc4_dev, bo_cache.time_work);
 	struct drm_device *dev = &vc4->base;
 
 	mutex_lock(&vc4->bo_lock);
@@ -677,13 +677,6 @@ void vc4_bo_dec_usecnt(struct vc4_bo *bo)
 	mutex_unlock(&bo->madv_lock);
 }
 
-static void vc4_bo_cache_time_timer(struct timer_list *t)
-{
-	struct vc4_dev *vc4 = timer_container_of(vc4, t, bo_cache.time_timer);
-
-	schedule_work(&vc4->bo_cache.time_work);
-}
-
 static struct dma_buf *vc4_prime_export(struct drm_gem_object *obj, int flags)
 {
 	struct vc4_bo *bo = to_vc4_bo(obj);
@@ -1037,9 +1030,7 @@ int vc4_bo_cache_init(struct drm_device *dev)
 	}
 
 	INIT_LIST_HEAD(&vc4->bo_cache.time_list);
-
-	INIT_WORK(&vc4->bo_cache.time_work, vc4_bo_cache_time_work);
-	timer_setup(&vc4->bo_cache.time_timer, vc4_bo_cache_time_timer, 0);
+	INIT_DELAYED_WORK(&vc4->bo_cache.time_work, vc4_bo_cache_time_work);
 
 	return drmm_add_action_or_reset(dev, vc4_bo_cache_destroy, NULL);
 }
@@ -1049,8 +1040,7 @@ static void vc4_bo_cache_destroy(struct drm_device *dev, void *unused)
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
 	int i;
 
-	timer_shutdown_sync(&vc4->bo_cache.time_timer);
-	cancel_work_sync(&vc4->bo_cache.time_work);
+	disable_delayed_work_sync(&vc4->bo_cache.time_work);
 
 	vc4_bo_cache_purge(dev);
 	kvfree(vc4->bo_cache.size_list);
diff --git a/drivers/gpu/drm/vc4/vc4_drv.h b/drivers/gpu/drm/vc4/vc4_drv.h
index d428c10a7ae4..f122f2987853 100644
--- a/drivers/gpu/drm/vc4/vc4_drv.h
+++ b/drivers/gpu/drm/vc4/vc4_drv.h
@@ -120,8 +120,7 @@ struct vc4_dev {
 		 * buffers.
 		 */
 		struct list_head time_list;
-		struct work_struct time_work;
-		struct timer_list time_timer;
+		struct delayed_work time_work;
 	} bo_cache;
 
 	u32 num_labels;
-- 
2.56.1

