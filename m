Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15F1606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjn94YXU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C33E10E63C;
	Mon, 14 Dec 2026 03:34:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C2A010E6D4;
 Mon, 14 Dec 2026 03:34:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B5E6601CC;
 Mon, 14 Dec 2026 03:34:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797219277;
 b=M5wLEpgi6xCjJbqBl4hoCjamuBfIjz2KS9aBfYyMqB21ZVP7H8vJjAp/4p2bkCL1hAbG
 DTmIuujGsU0ssCfeaRmNrpLI/sqHz0uRpWYGKjsu/leJui4grkYbERkxoJPSsiBsFBTFC
 OQa9fn1sroaFEg25ihkP9j5olSJYK7W3T2iG/qTSHh89p5uW+V9DGpNO94RHgc6WL/HnC
 1HneHo73IPtrMq/SuJt7Qwp+jNRmlxyh8cKDt96rvVLT1EknArwIEgYtVH2UDRV2BFYtI
 np0LUhheVqujLybnieH68PV9FuTQvNx8dNAgr2C+xzb5gnzaWgzon1vXuwDXjqUe1xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797219277;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=2BsBYhaO/tVQ5+el4lRV3YNSjqf7Vk0kTiJiTV+0i+g=;
 b=AdQQnxD83qPEX4htkhBStVow+QSHGvag+CMTN85VHqJWZA25u3+B9NLzoeD5M2zqIwhQ
 5OyCZmt5l++zloBEkX+XNmeqHvWJZ9jGH27DabwWndB5kDHIgWFVjBFLbb77Sm3pau5oY
 Ew9N5rAWhbsvkp1A3G982VXkpOVHK8WCt3j6gMQNXzlA7nEVtwqs4gfRP3TW0lfvc4BiN
 JvinVwjKjsmi62HK2VzOtyIDbGuC4cyiR/fRUrJfe45Z4ykz11zI7p3Zk9RxFQYFsCKuM
 h7S/yr41MoG2GHf/gTJJPvyI7kvd0oKHM2yrhIsG0bcfR7o3oN9E2zMCLyceF/izKsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BB45C1F01566;
 Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797219277;
 bh=2BsBYhaO/tVQ5+el4lRV3YNSjqf7Vk0kTiJiTV+0i+g=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Pjn94YXUrUXO+kvmGeIhZxejhpKH2o/J6jq+uA13AzsCWq24aiCpwIocUVXkPrfqg
 nT7ZMXYOChlHZ3A8MP2KKbm3cQlpmxEuV/0Vs34Wn+rS0WVoWmDEQByxbaSCV3QM6i
 HlmqBGrLAv7aBPyqaJ5Oyo0SC+B8at2DiI3JiLCq9GybOgKziVzrZ/CvYiBylaLg8O
 o5qxKBer4m8IZ2G+zM27WuOgkZKItNUsHxm5GiFe7eIVmpnDINrMtJ2T4oSUJgmiM5
 DtZgdZezKKWhzJf22NgiGcw9J4WMOXWY1Er//X+Prb7cBTFvHu3FjOAIrKx5winIFG
 LH7StbpsVQmkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 47F5D538EE;
 Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 14 Dec 2026 13:34:27 +1000
Subject: [PATCH v3 1/2] drm/nouveau: fix fence handling in the pre-Tesla
 tiling code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-nouveau-bo-wait-v3-1-39e8b98f0272@redhat.com>
References: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
In-Reply-To: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2981; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=VSwGnKz7UV5glhM6LYGmCJG33DCd+NYEVbQw9A3HFj8=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrH2PKP273TWO2aDfSJskdmIsZ8G/ljVtRK2F5B
 YBuAn5e9euJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCax9jygAKCRAMdPNZecSG
 vntTD/sGBxL9t+FXSF3hJXnOQyGVp04tzgzzdUTmyZR9+AG0Q6AndTNpDSYEuSGKg8KAxTzj2oi
 s8raA4sGJCaF63SS8L66jbpvP0j3iKIG53l4tKearh7SpQ3ZADb/TnXft5hun3EXPbqofaY2yro
 OMzrkdxR2K+sFFWTxt1QC5U/FVrlNtoL1WnciuLsIcibykY1YSbOx5LQSY/rHDTyJjm+zUNp0Q+
 dQBQjSO1XqM+oD4IKvBIMeVGvXyEfAh+q+ZR2JMW4OW7LSaaRI5ME0B8L9bDq3XZjlD20JNwlMg
 ElzjSEbmDPEIcI8GV7lTLDohCQcol3e8TA76aXN6AD8ZghyQ740wI/FEYm2I2Hi3hfCgSBN4QyU
 t5Dd1VfNe2nBTQD3PV/0uepknaxwITPz6l+V30z7RIFcWsphZAGsgX5IgEDjagoZHWzuqXZHkhK
 ZK/eiOMiKJatYenDCSInmXnIgyarxRvVkmTwwmvEdsaxx4C4Oxix7ImKgZsh3bHKc7NgJBpCI82
 mlRZ6u23qmV8sx8l0kKSszDQP5E9zqeE5xbiYn1z8m9nTJdHjaIhot5oLu2rCMK7mMresVc1KFo
 paa1vPcmSsGzy8QIzuH3rObwiU/MwJC+OJBIqcg1Vx5FFg8PJ6LkFNXM7sbpEnPYbcwW9Ii26EJ
 CgjJbgTOB1OtkZQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

The nv10-40 code that tracks fences uses struct nouveau_fence,
but
a) nothing stops non-nouveau fences from getting into the code
b) there is a reference leak in the fence code

Fix both by converting the legacy fence tracking code to use
dma_fences.

Fixes: 756cc94d15fa ("drm/nouveau: stop using dma_resv_excl_fence")
Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c  | 25 ++++++++++++++++---------
 drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
 2 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..e34c7ad1d629 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -61,7 +61,8 @@ nv10_bo_update_tile_region(struct drm_device *dev, struct nouveau_drm_tile *reg,
 	struct nvkm_fb *fb = nvxx_fb(drm);
 	struct nvkm_fb_tile *tile = &fb->tile.region[i];
 
-	nouveau_fence_unref(&reg->fence);
+	dma_fence_put(reg->fence);
+	reg->fence = NULL;
 
 	if (tile->pitch)
 		nvkm_fb_tile_fini(fb, i, tile);
@@ -81,7 +82,7 @@ nv10_bo_get_tile_region(struct drm_device *dev, int i)
 	spin_lock(&drm->tile.lock);
 
 	if (!tile->used &&
-	    (!tile->fence || nouveau_fence_done(tile->fence)))
+	    (!tile->fence || dma_fence_is_signaled(tile->fence)))
 		tile->used = true;
 	else
 		tile = NULL;
@@ -95,13 +96,18 @@ nv10_bo_put_tile_region(struct drm_device *dev, struct nouveau_drm_tile *tile,
 			struct dma_fence *fence)
 {
 	struct nouveau_drm *drm = nouveau_drm(dev);
+	struct dma_fence *old;
 
-	if (tile) {
-		spin_lock(&drm->tile.lock);
-		tile->fence = (struct nouveau_fence *)dma_fence_get(fence);
-		tile->used = false;
-		spin_unlock(&drm->tile.lock);
-	}
+	if (!tile)
+		return;
+
+	spin_lock(&drm->tile.lock);
+	old = tile->fence;
+	tile->fence = dma_fence_get(fence);
+	tile->used = false;
+	spin_unlock(&drm->tile.lock);
+
+	dma_fence_put(old);
 }
 
 static struct nouveau_drm_tile *
@@ -1128,7 +1134,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object *bo,
 {
 	struct nouveau_drm *drm = nouveau_bdev(bo->bdev);
 	struct drm_device *dev = drm->dev;
-	struct dma_fence *fence;
+	struct dma_fence *fence = NULL;
 	int ret;
 
 	ret = dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_WRITE,
@@ -1139,6 +1145,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object *bo,
 
 	nv10_bo_put_tile_region(dev, *old_tile, fence);
 	*old_tile = new_tile;
+	dma_fence_put(fence);
 }
 
 static int
diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h b/drivers/gpu/drm/nouveau/nouveau_drv.h
index 5fc75dc750ed..b9b2a583231a 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drv.h
+++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
@@ -74,7 +74,7 @@ struct platform_device;
 #include "nouveau_uvmm.h"
 
 struct nouveau_drm_tile {
-	struct nouveau_fence *fence;
+	struct dma_fence *fence;
 	bool used;
 };
 

-- 
2.56.1


