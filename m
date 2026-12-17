Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD393606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CN3szm8P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A75AD10E2DF;
	Thu, 17 Dec 2026 04:36:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B462A10E789;
 Thu, 17 Dec 2026 04:36:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9496545DD3;
 Thu, 17 Dec 2026 04:36:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797482197;
 b=3ZkkQjtsD7NZMw3KNucURH0Dudg4pzuzmtzi5ERdYApX/JMaHCnmKlAI3Tg39fOjkuLx
 8ngIKHVSAull8Th3xFXlyNLXy0V58lwmnUChh1TepwnFkviHxZxwXbVoTKR5ltjvZbjyC
 G06+X7Hn/WSdBS6d6WQ3aEw/fL47wcXlftHs88MkGrufvg89WTwRXNHrxOPcbSQbi+r3k
 NqdaXcr1hXQWRHLGFYSZtAOsk7OTSGzX9vDeind11+PXSUV4v3hiu/5zmC/qvvlI7Rlss
 ugqfsB3shRlcga+5Sf7dznFykf37BajE8ToDpAMjh8O7/b3XGezIDHb3xSAqa4ykLag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797482197;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=u3JRD0JeMESj5fUNyjtfLY3xc63t65pGySlSrQlY3do=;
 b=TVol45XEyVHxd1UKN4yN8fGbr8lraSR06VHepnw2t3WLN4buS9edT7+DXUxhbDkR2f/7
 838Evg01dCwe0Aitc7+BE4EdSqes5Hw8GWQj67OOOLdDtte/afMOwh7AtUIHxW/IZCBgS
 qjAJ3FRaIXOrX5bSYiSeZnr+8MwswXiUcB0/ysqoeevkrR5jODkuhBbDJ3wDCrDLVh+vW
 1fiSZkgMDkZcUSMOO9FpKGJHtsksah97Gxn7KELk+E5cNGKs0+h6Fd/19k6pk9SBzK3RP
 6Bq3GQ3OoFNEzdDjnVSugR0Nn10IjrlbBvEkfcF1w5fE+MQ21yA5kwx1F3ALm/x7beQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D83751F01564;
 Thu, 17 Dec 2026 04:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797482197;
 bh=u3JRD0JeMESj5fUNyjtfLY3xc63t65pGySlSrQlY3do=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=CN3szm8P/RNhYCIrjPVcT2Ey09D6BUF1dHCbw2iHNcT2aH4hLeV5brMhbSOSnTP/g
 J5eLqu4mvri8981EteD6e8I+fEtskFUCpE2Bgro8+Law2lGNMD+PiUyWp2rZmy+OGO
 M8LzBBH73/ZiVqQlFUNniKj39PtbyA9ZM2rQxp1I6OXkjre/hMnYVxX8Q0S8WenL81
 3D/N1noiaEXnLlxKyZvSGdlX+V2WO+/AjPciaRN7r2aBoUDpWwPA7/74tIQWPI4J/0
 TRe5QAsRS4g4GiRM6UD4a2vp68R6qKUHtIyD52OrbY5ffVFJH+a3ieYR8j8CdLN75O
 WVV1Kbr0ZUNMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 67F0254A4A;
 Thu, 17 Dec 2026 04:36:36 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Thu, 17 Dec 2026 14:36:27 +1000
Subject: [PATCH v5 1/2] drm/nouveau: fix fence handling in the pre-Tesla
 tiling code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-nouveau-bo-wait-v5-1-17adcaaedddc@redhat.com>
References: <20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com>
In-Reply-To: <20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5134; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=xLL3ALYmtHn6w6RifbTRqImwF+W4smDMDZDC+nibUpo=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrI2bSelbsm6VrL+/Zsgup8YlLphE+8xGfbYDBM
 hBl6n7KL8SJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayNm0gAKCRAMdPNZecSG
 vmn0D/0UmP4fj7SoUbdCPCo3Y+bcC1G9Eq5vETf+51Z5yuL32zri1btGzV8mp1OSqzlO/bgifRG
 rADm7NxdSLcBhZEKEXCHE4tNHCCvahNk+ErIQSf8JecKBo9tW+uvdmdsXo0DLpgJbiVLNegnKxK
 3gUBRAZZd4v4Z7pd1EBoztnXSYA0bqgsYlLi8h2X7RoO/tN3LADEkris3znZRb4F5WepfA/Rb0A
 oixPkgRb3BypqxgczBEm4vrTq/VrTnRgchfsnX8HMGjVczTwQG5LYXyw3eXpB1zpDZgWj4OTnkV
 OYBkptJLPCiS0NMe/7py2b30c9ILFKGw7qaPKPGk2spEosDOq9fQmVTgn0aG5mf8Aw4/8Vh3feS
 lV4QabzebERTlhJM3m0WsaumFLYmvnKywOIvKHYLNNq0WM6RtnY4QYaEPe7v6/mujI2j2VSarrQ
 xX1DGiptBG3eYelqXbT1vMo8qxCQf+1xbxf2y0U0XJ0rz4D1W9vcSBK1Ak8iUjIDJYoycGOpIeQ
 ojBZGWsOZpW3l87wWcnx0x2QMFIlHyeHOhM8Cm85ceBUx90m/V8LS+2NVMKLRJvG8igyRv0VGMN
 4r+GCRH2uQNMjipUpF7KpBke3rD4ar5C3s6FB4m3ALQLKBiv/JXjjEPBcOdXZlUBmtGB6kLh6Z3
 DgKXYz73dCdo4Ig==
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

Moving the bo waits uncovered some pre-existing issues in the tile
handling code for nv10->40.

The nv10-40 code that tracks fences uses struct nouveau_fence,
a) nothing stops non-nouveau fences from getting into the code
b) there is a reference leak in the fence code
c) MULTIHOP handling can leak a fence

This fixes it by converting the legacy fence tracking code to
use dma_fence. It ports to using dma-fence so it can handle
non-nouveau fences, calls the enable signaling so the polling
works, handles the multihop sequencing better, and fixes the cleanup
path not to wait in cases where it's not needed.

Fixes: 756cc94d15fa ("drm/nouveau: stop using dma_resv_excl_fence")
Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c  | 62 +++++++++++++++++++++++------------
 drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
 2 files changed, 42 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..d7ff4085d426 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -27,6 +27,7 @@
  *	    Jeremy Kolb  <jkolb@brandeis.edu>
  */
 
+#include <linux/dma-fence-array.h>
 #include <linux/dma-mapping.h>
 #include <drm/ttm/ttm_tt.h>
 
@@ -61,7 +62,8 @@ nv10_bo_update_tile_region(struct drm_device *dev, struct nouveau_drm_tile *reg,
 	struct nvkm_fb *fb = nvxx_fb(drm);
 	struct nvkm_fb_tile *tile = &fb->tile.region[i];
 
-	nouveau_fence_unref(&reg->fence);
+	dma_fence_put(reg->fence);
+	reg->fence = NULL;
 
 	if (tile->pitch)
 		nvkm_fb_tile_fini(fb, i, tile);
@@ -81,7 +83,7 @@ nv10_bo_get_tile_region(struct drm_device *dev, int i)
 	spin_lock(&drm->tile.lock);
 
 	if (!tile->used &&
-	    (!tile->fence || nouveau_fence_done(tile->fence)))
+	    (!tile->fence || dma_fence_is_signaled(tile->fence)))
 		tile->used = true;
 	else
 		tile = NULL;
@@ -95,13 +97,25 @@ nv10_bo_put_tile_region(struct drm_device *dev, struct nouveau_drm_tile *tile,
 			struct dma_fence *fence)
 {
 	struct nouveau_drm *drm = nouveau_drm(dev);
+	struct dma_fence *old, *f;
+	unsigned int i;
 
-	if (tile) {
-		spin_lock(&drm->tile.lock);
-		tile->fence = (struct nouveau_fence *)dma_fence_get(fence);
-		tile->used = false;
-		spin_unlock(&drm->tile.lock);
-	}
+	if (!tile)
+		return;
+
+	/* Foreign fences may need signaling enabled. Leave the singleton's
+	 * private array unarmed so its poll still checks legacy HW fences.
+	 */
+	dma_fence_array_for_each(f, i, fence)
+		dma_fence_enable_signaling(f);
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
@@ -1128,9 +1142,14 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object *bo,
 {
 	struct nouveau_drm *drm = nouveau_bdev(bo->bdev);
 	struct drm_device *dev = drm->dev;
-	struct dma_fence *fence;
+	struct dma_fence *fence = NULL;
 	int ret;
 
+	if (!*old_tile) {
+		*old_tile = new_tile;
+		return;
+	}
+
 	ret = dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_WRITE,
 				     &fence);
 	if (ret)
@@ -1139,6 +1158,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object *bo,
 
 	nv10_bo_put_tile_region(dev, *old_tile, fence);
 	*old_tile = new_tile;
+	dma_fence_put(fence);
 }
 
 static int
@@ -1154,6 +1174,16 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	struct nouveau_drm_tile *new_tile = NULL;
 	int ret = 0;
 
+	/* Request the bounce before changing mappings or claiming a tile. */
+	if (drm->ttm.move && old_reg &&
+	    ((old_reg->mem_type == TTM_PL_SYSTEM && bo->ttm &&
+	      new_reg->mem_type == TTM_PL_VRAM) ||
+	     (old_reg->mem_type == TTM_PL_VRAM &&
+	      new_reg->mem_type == TTM_PL_SYSTEM))) {
+		*hop = (struct ttm_place) { .mem_type = TTM_PL_TT };
+		return -EMULTIHOP;
+	}
+
 	if (new_reg->mem_type == TTM_PL_TT) {
 		ret = nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
 		if (ret)
@@ -1194,20 +1224,10 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	}
 
 	/* Hardware assisted copy. */
-	if (drm->ttm.move) {
-		if ((old_reg->mem_type == TTM_PL_SYSTEM &&
-		     new_reg->mem_type == TTM_PL_VRAM) ||
-		    (old_reg->mem_type == TTM_PL_VRAM &&
-		     new_reg->mem_type == TTM_PL_SYSTEM)) {
-			hop->fpfn = 0;
-			hop->lpfn = 0;
-			hop->mem_type = TTM_PL_TT;
-			hop->flags = 0;
-			return -EMULTIHOP;
-		}
+	if (drm->ttm.move)
 		ret = nouveau_bo_move_m2mf(bo, evict, ctx,
 					   new_reg);
-	} else
+	else
 		ret = -ENODEV;
 
 	if (ret) {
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


