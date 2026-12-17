Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D660D606A322
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3RklPLg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2060210F3B2;
	Thu, 17 Dec 2026 04:36:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17D4A10E97E;
 Thu, 17 Dec 2026 04:36:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F13360F94;
 Thu, 17 Dec 2026 04:36:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797482197;
 b=eplfod/HPVUkXP3L1r35pEXOmDSgi/19zwZEFpmvsk5CLJO7GiXSd7h/erG/SzgJXFhs
 UAOq7xBEj0544iZbIzzgBdwDIX4FwqJAK4fc8Z1lWx62myqBe6ZaRbhY1YXgdoOKYQaaE
 hfjy2X/Sp+H7GIC4nA0WpGEBip9sK1Y8JBi5cDmehJOcnWn09XTYPsyLRK6lhbIG8mtf+
 NTxVgOJUI1yZXX971ySnFhJRvQBX69dOzfDSDoAt0VIrJgd0bP++oP4ZTDlAwFdiluQxR
 uWWB2O5v12EUv/jYGyy5GvmDwzI623yW/jMN6jzSwB3C318QA7CM274MfMUzvnHCBiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797482197;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=3d5I2U/bBbshssgWdzsK01h3b/vSQM2KkWK6lJyTCCc=;
 b=xdOkofpcgdZti/Rj9iYnH1N02yfB8+g4Nui6duQznmzRca0MHgirUHHouQtUQD40jy7o
 40R8A+foO6yWABVqeVIajo8Vj1YE2NM8BBPClHKt48bqhn7U/onn4WcF/lkdE/NmMez1V
 uGjHfLCpmtsmK4cCsy5w2bAwFBrLoMVzBnR+EYl60bjnfVXGfqW9W458ch36paxcUx7O9
 3TNmCQ6XlOmTI+bSjnSf8c7qbzyu3xnmCyxIJK3INRNWbDErP/Eyc8vqurFYdWduRAhG4
 5Qu8WK0UkWc8xBARlFIlbZeevPBBO5AnDmCVpwUXfwRicDNSYVluHUJfPWElskwp/Dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 199BA1F01565;
 Thu, 17 Dec 2026 04:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797482197;
 bh=3d5I2U/bBbshssgWdzsK01h3b/vSQM2KkWK6lJyTCCc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=g3RklPLguDR1skMi6K7cdCcbVk3InuInfBtlCqRqpChUIv1dOZxtw3/HbdBC5lcKx
 Iqqf/tLekhEVkDoy4mM1nDIrfs4L5iZ5PSjHXFD4EGdFx5AitY4dejKvPY3iFzSUjf
 Ndotvo9kh2YHu92zLnCqUWTXFNMWNbexJGmRHdPVTMec46Tky07RWMtdpLyLGAK7qq
 UDn3OXLPRBKJ6eYgewDJAVm5YwZQDyJO0816oVNgfnAH2+8QzqnC9jPVEnn1+DVnj6
 pnM0JdO2KQPH3eMPWalTFZj58nWeMl1rWddSWnyfvN15o9qAR+q7Rlp7PUPyJvGePm
 wTNh+yWWvjhQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9C38154A50;
 Thu, 17 Dec 2026 04:36:36 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Thu, 17 Dec 2026 14:36:28 +1000
Subject: [PATCH v5 2/2] drm/nouveau: don't wait for buffer idle on every move
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-nouveau-bo-wait-v5-2-17adcaaedddc@redhat.com>
References: <20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com>
In-Reply-To: <20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 "Thomas H.P. Andersen" <phomes@gmail.com>, Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3433; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=XVSu0Q5XZWMXtO8sRoCiE86VEm5s8mOFYhKET42a5AQ=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrI2bTkg+eHdJ2vwZx1BcbyMkbKLPHoozR7tcSd
 USOt6PvmgqJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayNm0wAKCRAMdPNZecSG
 vpijD/4xQE1IUdxr9IjLoZvxaH5h/VURMDQtnLkT0WsNuQwkS1i/KdH2HDDZ5sZZa4b60Z6DMrz
 qUfKRkxHbxDOz2CjxLz6TYNjEVIGMK1cOAiSFiWDZpLtfFxSlvuPL64XZX3zqXk+NfZ18kkppWb
 xGmID3facxzRe1AXyO7DvxE7Tv0qUyiDgoGMSeMwTxAPwBi9Dy0ZZ9NwWJc/RD27PTaj6nn8LHy
 rzFnKPv+H4uYvPCaZocW3kcHr+aN9QuWv5zM8gzwysGAjxtFnpVgX1T/jcq5hZFx1KNEyXUNo1j
 bMxPCFAkibD7XS64FZF1sEWenvwtNNVhJPl2kJX0/nQP/D0lCdw8XnKzVybPsOhUAbKBMXN9XCT
 jxXnhdlIE0prlCxh0zVocj08NeBUwUNhT+GQkS+EDVjn5RU9Q9cKw9ycUq6qsPMt+WqIkOcWSpd
 bI2PY1zBHxHQ0V53TdudqRN9Ur4WzKW/65ntgT5D0pQMT2jURWOQvzqlmIC9psVGJZHL+I2toTz
 rXVg1uhSq6ezb+zzu75aq+Vr4bEEOxnebyq5UbWZ5SsSFXFL6BZm+2YkmKWKFmkjrY/4qPFkFJM
 HWtA4guY2MFUw1hiUgk3ww7cWg+1ZYpwxiB3goUz1E58/TILkrn7JYR8RgXxNMkl331rOj9T/39
 7KHHLekRV5EwGdw==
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

When bo waits were moved into drivers, nouveau took the big hammer
approach and waited on every move.

Null moves and moves from system placement need no wait: they don't
access the buffer contents, and can't race an async VM_BIND map job,
which validates the buffer out of system placement first.

This keeps waits in the software copy paths, and also other moves
still need them for bookkeeping reservations due to async VM_BIND.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/524
Reported-by: Thomas H.P. Andersen <phomes@gmail.com>
Tested-by: Thomas H.P. Andersen <phomes@gmail.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 42 +++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index d7ff4085d426..db104659befd 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1172,6 +1172,7 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	struct drm_gem_object *obj = &bo->base;
 	struct ttm_resource *old_reg = bo->resource;
 	struct nouveau_drm_tile *new_tile = NULL;
+	bool null_move;
 	int ret = 0;
 
 	/* Request the bounce before changing mappings or claiming a tile. */
@@ -1184,6 +1185,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 		return -EMULTIHOP;
 	}
 
+	/* These moves neither copy data nor replace a GPU-accessible source.
+	 * VM_BIND map jobs validate their BOs out of SYSTEM before queuing.
+	 */
+	null_move = !old_reg || (old_reg->mem_type == TTM_PL_SYSTEM &&
+				 (!bo->ttm || new_reg->mem_type == TTM_PL_TT));
+	if (!null_move) {
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			return ret;
+	}
+
 	if (new_reg->mem_type == TTM_PL_TT) {
 		ret = nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
 		if (ret)
@@ -1192,9 +1204,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
@@ -1202,15 +1211,7 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 			goto out_ntfy;
 	}
 
-	/* Fake bo copy. */
-	if (!old_reg || (old_reg->mem_type == TTM_PL_SYSTEM &&
-			 !bo->ttm)) {
-		ttm_bo_move_null(bo, new_reg);
-		goto out;
-	}
-
-	if (old_reg->mem_type == TTM_PL_SYSTEM &&
-	    new_reg->mem_type == TTM_PL_TT) {
+	if (null_move) {
 		ttm_bo_move_null(bo, new_reg);
 		goto out;
 	}
@@ -1224,16 +1225,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	}
 
 	/* Hardware assisted copy. */
-	if (drm->ttm.move)
-		ret = nouveau_bo_move_m2mf(bo, evict, ctx,
-					   new_reg);
-	else
-		ret = -ENODEV;
+	if (drm->ttm.move) {
+		ret = nouveau_bo_move_m2mf(bo, evict, ctx, new_reg);
+		if (!ret)
+			goto out;
 
-	if (ret) {
-		/* Fallback to software copy. */
-		ret = ttm_bo_move_memcpy(bo, ctx, new_reg);
+		/* The failed move may have added a fence. */
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			goto out;
 	}
+	ret = ttm_bo_move_memcpy(bo, ctx, new_reg);
 
 out:
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {

-- 
2.56.1


