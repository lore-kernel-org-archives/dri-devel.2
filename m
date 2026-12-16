Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239EE606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPmcO9Aj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D643112C9D;
	Wed, 16 Dec 2026 22:48:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E03C0112C9D;
 Wed, 16 Dec 2026 22:48:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5F237618F7;
 Wed, 16 Dec 2026 22:48:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797461326;
 b=mJQJ8MBRtym4cjamzdhHxiWSiLX6b0kZ21b58YO0e/ig6zw98UZvgNqX6BO7gKgR+gs/
 2ACc1+u/y+7ZkaBxdXdeP35ME2Q3PPKEMUy+njg+YEMgJIBvbiwDWiocVkRg8g/YWT4iD
 +CnczdEjTJd14zrqdEzt+Ca4z8EPaoU3ODCu/E4qzr01sTQPl9z0W0uJllgGeNaUmeL1j
 MHKk+TUNLdGuhn6cLlmx1DBUzRngplRdIRk+M7OGwf3smlm8ep/UuRZqmfwE+jKBnAGw3
 hw2RPleyQf1ZEunB9+P9sYI7DEgWNGSxzS3eJier6QJ/hzWSMtEHDzgvRRGivtVY4WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797461326;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=3IwNM1eBlQgGHM0vDkLycoVNESL8ocpU/2nVCPIIVbo=;
 b=H/TLh+nYzrQyB0wbRF8EYQYJ6sfl1hHfKDd2Nstz14Ri1OSvIwYuEu8QGHmxhuTHH24q
 XaopofXVbZWuC91TR8mH3eB/mcAMBnzm8uyIWdJ5mPpTTkk8jcllLqT0v6ZZhtHFW6uJY
 imEPXskpqW7Mm2VXSkc6REkRwFoVKMLWyExK4ARTqABAFq5b3QSdphaOycW9NmUMzfTAd
 L5OFEnPN29D4Wvt3bV1zRvB807GLbldRKESVE3qXfq8VTZ0TkDEP9LvN3unmQ/3jimTmM
 g6w9wWc191Kisw9hUAgDA4LL6Bvlu+KEoO2S6g0cN5tCwnzeywm0O/TAtcQEZH2o6Gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C4D9C1F0156A;
 Wed, 16 Dec 2026 22:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461326;
 bh=3IwNM1eBlQgGHM0vDkLycoVNESL8ocpU/2nVCPIIVbo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=IPmcO9AjF/qPy9WpPbzzZIeITE6JXHj+Z6swGyhnwuQOjHcrvKtUBqpOn73R80JYC
 dDDqXX0eodIXiaIfxtWOvG7t4qMeiHkuXIY1V66fSj/8zG6x89+J01wHEaFxO2hq8S
 D8DJxuAplBFBq3ISP92RE6mvr7uPzUNUxBw8EA9q/lHpMLsCAIXeHbmnqcoEQQk2lW
 bZVEXbFJiUngdkauYusXV6JXyHf65I8PVHK4NoWPAakCMFhljPaaAdG93xtblSrw1A
 5bPSKdeF4I0rmmp1N+cgxtZ4wwkTdJkM/1hZ5Gi4tW5gz/FXwKPMd9+SBI7yRQgR42
 X8Wdpw/TH0jCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4D70F54961;
 Wed, 16 Dec 2026 22:48:44 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Thu, 17 Dec 2026 08:48:32 +1000
Subject: [PATCH v4 1/2] drm/nouveau: fix fence handling in the pre-Tesla
 tiling code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-nouveau-bo-wait-v4-1-7674d52330ab@redhat.com>
References: <20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com>
In-Reply-To: <20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4841; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=OT9lvirwjydn5YRb6zvgILeJT7NSQaBgftL+1m0cPLg=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrIxVKO+8hzEZ/eevyVFBtyP4AQB/KpdUCO5kgS
 hqLHheZrVyJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayMVSgAKCRAMdPNZecSG
 vvp9D/9E9Q3n8jtQvMASdxt3thwYZ6pNOBI4SWjmx5V/Hf1bw5PKqKunpzLiL0ygHeaXV2oVvoZ
 0E5nTEPiXaWHosSbaXH4Ov/qn95L+Dtn6wlD9USpWjmySaWWLiQ7MnJiaJstJhc2/IrN0WOrO86
 lTR4+6/0Os/UPTQBWOtmITUsco2T01Z2Vn3ezAFKtzoutb0RUiY1N5tUUKuAhgHZF0oxZ/HcprO
 ewOtntmG2+2ftXtwFEQSgaNTsyFgBuXFPhDrJ8ALLbrIHtp5Cdi9t6QmUOfKLdSzRWwSV9fp91L
 NJwv7xizjUpLpbxpbUR0SUJ2QOkLgu2Lb6v1nno44+g00JZCOwS0BlbRDEbAhvqpXn3lWJg9tmH
 8Zh/FjXDQMMUFi047TysqqmSjSuAVNlNwDNvjWBufKtyFJyddgZpjXTdIggtPPUnN+JwjQtH0zG
 uYOk2P9wfQ0sRcOSAxWVnvsZr5OWqbdnl6sokQ+1I9ljEY2GnXfW2/DPuKYhCwwAO+SYdX3CShd
 h8TeaNMhwbrlFpDpwC2pVboRpzNuDmkXRYGRiSIgnzBLHLS25cBRZ3RAMMAC4R7IncbZeuOh+5k
 RAsGSia4/k6deUk/m1V3t2hicFjG/C6yWPL+GcJsalmrfhbXryGES+U0NCv3J2O+jk8m7/iBNDj
 MpK4ql/U8S6h8eQ==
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/nouveau/nouveau_bo.c  | 58 ++++++++++++++++++++++-------------
 drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
 2 files changed, 38 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..401e6b2ed376 100644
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
@@ -95,13 +96,22 @@ nv10_bo_put_tile_region(struct drm_device *dev, struct nouveau_drm_tile *tile,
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
+	/* Tile allocation only polls the fence; arm it before publishing it. */
+	if (fence)
+		dma_fence_enable_signaling(fence);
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
@@ -1128,9 +1138,14 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object *bo,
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
@@ -1139,6 +1154,7 @@ nouveau_bo_vm_cleanup(struct ttm_buffer_object *bo,
 
 	nv10_bo_put_tile_region(dev, *old_tile, fence);
 	*old_tile = new_tile;
+	dma_fence_put(fence);
 }
 
 static int
@@ -1154,6 +1170,16 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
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
@@ -1194,20 +1220,10 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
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


