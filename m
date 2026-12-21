Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA76606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fh3u2457
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41D1C10F467;
	Tue, 22 Dec 2026 08:34:48 +0000 (UTC)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com
 [209.85.218.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF5F710E3E9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:14 +0000 (UTC)
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c598e3634b5so57474966b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897133; cv=none;
 d=google.com; s=arc-20260327;
 b=fMIngljdmk5zMlZ+poUuwZvBYGQTJSG/v6kNuw6yz2RAIj+N/A+QBXUT6mZMkDOAF7
 EKf+gNk/nhN0NVe8/lEHGRFyI6yh3CEgnHBcKRcEXSliU8KceZx9nxZErU1uSz1EFiLE
 p2Bk9toOa3+BMCGzP5enbCFFyvFO8OoTbLwCZWZPa3kcbLMZWeePWBuwvjuHzpUWgnLv
 UDzpTNsnltVllK930if4wvJkXV9CDfV8/Bivj7m9L9aVC87PFCG1elrbfaDMS0Cdn2sz
 Nvp7ouAauoQZsJk6RkRASDYpMP900m3vbjS/GF4B+03jmq8KR8Mj5uJodhffBSvu9x5N
 cGPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=DmRzCkMGlnXfBwD3FA2hz0y1ySFbIedWqa6xKX0LmII=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=IWaupz8bEFQKaZShED9oTygvFdoFv/H0EZTHawEweM0JgqD03pYXQQUlb/S6YgJCqU
 DrEP9mBh6Ru0KqJ8roIuH5p1UVJfG7ZLII9JxMupbSv4ryOA7wO/sv7NvBwx2TQaXkk9
 Qy27ZpRxRrAFeOV3XotdJIbD/HCt3U5t2Kz+lAl+UFdx34ARuNXka0jVW6p/A6pb5Sqd
 zMdchkbIS6zJmgs621B+K65bQQptpb/ex6kGRt4qLVC++ry8kNx5kaF90QBiBZJdlgKD
 kTl6ZL6j6i9Gt1RanQC1x8up3qThHQ4HIPeS9amkOj9gbkBmaNHW1/7T6bd1baVeR3D2
 ZmFQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897133; x=1798501933; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DmRzCkMGlnXfBwD3FA2hz0y1ySFbIedWqa6xKX0LmII=;
 b=Fh3u24570/yLQKlP6giM/u4KLvNuzURmZotw74qZp+k7kLdsxCzfcFPf0Gq6qn9aVR
 fsX541gcwgDrxeIJQvaPJS/o7ptI9KBkxUBL2yGba6OaOOjzAX05lPuKjjZTTSAqr24l
 PvDeRqCGawMaPruH8X7E00RNYTNU/Zf+bfHgQHxCgEYh7zsI9KukAU9Rp0+yERvsCz/h
 SKuqJQ5OOqifhZybuYfh0k1/nxrMB4AzwBLoPWLISzcMMqbllb2cH5e5WAWa7qW1V94h
 3iaHbuZdOE11vY41VW5AGzEVhBRCjiiiZSr16Qg0PpruMlqZU6EmE3NYKygsnbxYu+6m
 /n9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897133; x=1798501933;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DmRzCkMGlnXfBwD3FA2hz0y1ySFbIedWqa6xKX0LmII=;
 b=WL9VGNn+PKU9uSjDnfZxzpCqGUSFQ+INeBYz8rtEG5t4ub6B20DTMyAQYfpT9VTEnB
 y2eE6R4lWdwLm4fb4crafPxiq9PcErxMr1yMcX5oieiw1+FekQa3BoddyjxhItYAw0+k
 It6312a8zkF89TPF64yXKRP0VC7F+udKI3gUaM7/NOGjewEnEpaFSrPN51tIY15KdvdQ
 q7no7/m/WAHLNyDt8sxAF0cZLyzb4l+PefK9twLiE8LSeD5ySjXbL4AYB5cR3t/hPHKW
 jjfwWmUufKO2ECXRzW5orD/Quj1cHxHr2sEotM2vpjkL5ygAuKFgKDBVK9IBD8xl8SdO
 DjSg==
X-Gm-Message-State: AB4q+uHtvqZUU0WDnLUrhPgk5aBMuocr9XL6FiRW31KACNuXLKtkTLcT
 OuT0rLpAx1mphW343AqDgc8fFqNyOlqiv05FzcTfbjtTK5zxiWP1zsuRxUj3vDrl96TY+nm5xIV
 RxywW0mCPfbBrQTKcVrt+xNPS/rjL40I=
X-Gm-Gg: AZFdTZeFYUD1C0oZIxLITtctXw1WC71bYDw6UiBUiDuyRXQXn247cBdIZv6IeH/FOBB
 tve53JPBE8N/0WCvAWn7/tlOEFb9KcPQZxrtcs6jSpdQyRXY5Nv4AqAYQBWu0tOk74IR+jE0JgG
 ITt9IZ1MgF5wPPVuK6NzofdZP0oTdJwHSeJZueiJgAnHT/JveyWVAn3XtlS7yIwuqTJ2Vps+wYN
 pnPcskOq8YJw2TMaVxpBr5OV+E5M07OgXnDjAJP0Mu3R4Y0kpGi/OvLmxz8fnAUUCnlAlOxT5aM
 78lRnQHnEeSs4jzoU0pFOOkzo68fJP0aMwUI9e/W8FK3V63AK8pqNwiOTYUhCYcxz10wh8VoRGQ
 VBahIuOyKcBK7Zx0ryPcLFaJ7+86vuiDWjnap6znppXJ14ybk0Al9gfZ9BcXF5za7aJgpzr7wQo
 Pvl9KcFw==
X-Received: by 2002:a17:907:9309:b0:c55:930d:ff34 with SMTP id
 a640c23a62f3a-c59ea9363e6mr4989266b.44.1797897132957; Mon, 21 Dec 2026
 15:52:12 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:12 -0800
X-Gm-Features: Aa3M54qcaruT4WRDAVRBL2ceeDxoeGu7EnyR4-wCKYRk-mpib22ORyfmYQJPkfw
Message-ID: <CAG_2M5-5mjTdy3rSUg2SJtOYtK_bCif+azeC-X3wR=+BPieMKA@mail.gmail.com>
Subject: [RFC PATCH 03/13] drm/nouveau/bo: wait before remapping migrated
 buffers
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wait for outstanding buffer operations before updating GPU virtual
mappings following a move. Record remapping errors for the suspend
corruption investigation.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c   | 8 +++++---
 drivers/gpu/drm/nouveau/nouveau_uvmm.c | 5 ++++-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c
b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb925..ac700b0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1154,6 +1154,11 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	struct nouveau_drm_tile *new_tile = NULL;
 	int ret = 0;

+	/* GPU address mappings must remain valid until outstanding work completes. */
+	ret = ttm_bo_wait_ctx(bo, ctx);
+	if (ret)
+		return ret;
+
 	if (new_reg->mem_type == TTM_PL_TT) {
 		ret = nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
 		if (ret)
@@ -1162,9 +1167,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,

 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;

 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
index 2026fe6..cf11637 100644
--- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
@@ -1848,8 +1848,11 @@ nouveau_uvmm_bo_map_all(struct nouveau_bo
*nvbo, struct nouveau_mem *mem)
 	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
 		drm_gpuvm_bo_for_each_va(va, vm_bo) {
 			struct nouveau_uvma *uvma = uvma_from_va(va);
+			int ret = nouveau_uvma_map(uvma, mem);

-			nouveau_uvma_map(uvma, mem);
+			if (ret)
+				NV_ERROR(mem->drm, "GPU VA remap failed: addr=%llx size=%llu
kind=%u error=%d\n",
+					 va->va.addr, va->va.range, uvma->kind, ret);
 			drm_gpuva_invalidate(va, false);
 		}
 	}
-- 
2.55.0
