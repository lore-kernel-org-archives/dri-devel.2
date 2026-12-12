Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93312606A329
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgshXmvm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0617610E274;
	Sat, 12 Dec 2026 13:19:18 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8913C10E3A0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 13:19:11 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-386ab9ab619so2892928eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797081551; x=1797686351; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
 b=mgshXmvmrlYoChtti1a68RX54gZUFNDvwYp6Av2UTB3UVE47ZZB06ZTMPMGUFPx2Ty
 gGUpTZE9eVCrGuHpOcpjs1pWU5xATy4UyfRR21g82/AgXooJblyUNrIrrpl9G4FSKarm
 0yjd8rkjFiRexlz8/o7u0yjlT8SjfwAmbYuJ/Z7KyftmuZC9kv52Su+yxpRUS29mftE8
 J61z+fl/eD/H/dy4Z3X+CaoK4yHrCJC3rS2sC+qhpadN1RUuYreq5y7oU1EaDNejigzE
 QghtDdWHaYfDkiSGGCk+S2g4wPPTadXIwUTiROnBrB65gr4a/6vtK4EmGfTIORH23089
 y77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797081551; x=1797686351;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
 b=dCfpi/xkd42tQVi8VBphKJWEKY4HkkxQ7GxBLTLVICi/gJDHwRoVv0bcss83eon5zE
 /WWlLlw4xc9cEzedrur/pFywCWbrOS4txntvpe7bB4gVEQdd0SNBLIT/uUW1Sn5ZBXQ1
 xEngNrDcB9KozcS0JisgVZsil1HIoFBZN/QVcz76ofOfOlHfw/dr3n0B0PsvH0NcXHJ1
 5vIKfgtlZxb7RRF/na9iC3Sh2lb/135+tgKbhkv7NOqG+u9SlP9cwMxWG/Iz83VlwP+8
 PWDH8qzJsQtijm+HYYWr7FAL6QgYdcqcuNa8Vj1uUjzIE/Iot4AvRzdwcMkzq/U9iSPu
 pogw==
X-Forwarded-Encrypted: i=1;
 AL+hErFQSmC6vRNPd4+B7MB+vqwJuuvTFHyYYQ4RzhesrXp1R+itBMfKT7yI2pifb8CdaVN6Q6Uf8CaHhbc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEyGXEgMOxfiRJC58JpKpOcpAjpeI0VtWktUAILEK4llczeSbvl
 iaBwKgdz1eag5jl5Yu/wSJ+PF+I4PfoUakeQEkPGu5ckD2OuaWpsU5t/
X-Gm-Gg: AZFdTZdKqK+55AHHYCYMp1VBW4KXL+CvCVz17PBZMMm2D/sRQ5j2Nmxz7qk9X//nUdh
 Q9wL9dbqwTSa1+ka9za3xsCSSGbPp5t5xOOI8wyMNZPAxv06Y9DKjkryIqt6AM9fZbn/17h5byU
 iKYUq8Yto1XLwmdfSsP/hPiLpSzDb/f5MPa5f59Y0vOCM+LJXPFQSt8fhBUrgJVuSH0x65hAHe6
 VE5nN78tClWROOfOZSXXObd4MBFkGi+6SH7CCggrR/seBW0Y2pT3doe/PkqGDg4couFk9UiEcuR
 1rbD8bQTMsQe6KVF6D1QIQFu8rs8CYlWLxmSFY9HhzpRdpMRzYEx6l/HCGSe9B1A+KRltdFB0YN
 YEjfClp5fW2xL2x2FNB1Z6dW9noQEkT2cZxlqHEymRjt/NNAk+eWqxrNfxhfSHzIsaD2B/ZCTri
 n36lpGaBpdtpJFy3MUwEjkaPBQeG7Kmme73fjWtpSrQPyvTwmizb3GL0P+BjdPbGjSUgDnntX6w
 rft1aiKcAD3fYe7R4jUc/lVTVCWUTYdxbmoMlhzsrlZVizp86W3aMuOs1Hh/UcAhte4EksTXM2u
 l3vA8pnbYSiF+E/0Xs7ibgW+IA==
X-Received: by 2002:a05:7300:fb8a:b0:387:4e5c:397d with SMTP id
 5a478bee46e88-389f6315e6bmr2167857eec.11.1797081550562; 
 Sat, 12 Dec 2026 05:19:10 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f7aesm12177929eec.6.2026.12.12.05.19.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 05:19:10 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 12 Dec 2026 22:18:34 +0900
Subject: [PATCH v2] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKlJHWsC/23OSw6CMBCA4auYrh2lFUpw5T2MizK0UNNXWiAmh
 LtLJcaNu/mTmS+zkCSjlolcDwuJctZJe7cFOx4IDsL1EnS3NWEF45RRCmGOMDkrAghjwHgfoOB
 4qVTdYI2KbIchSqVfH/T+2DtN7VPimKW8oaK3MA5Rih9e0OofPlOgUJXIa96VlPHm1luhzQm9z
 VIrkoQ2CodDlrpoweqE5+8A+yfr+gbEAtZ16gAAAA==
X-Change-ID: 20261211-pvr-unmap-all-loop-06c35f79c7cf
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pvr_vm_unmap_all() repeatedly looks up the first VA and unmaps it. If
the unmap fails before drm_gpuva_unmap() removes the VA from the tree,
the same VA is found again. If the failure persists (e.g. memory
allocation failure under memory pressure), the loop never terminates
and the task hangs.

Advance to the next VA whether or not the unmap succeeded. On failure,
warn and drop the VA in software so that the VA and its GEM reference
are not leaked.

The device mapping (PTEs and page tables) is left in place in that
case. Cleaning it up needs an unmap path that cannot fail, which is out
of scope here and left for a follow-up.

Fixes: a5c4c3ba95a5 ("drm/imagination: Hold drm_gem_gpuva lock for unmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-167146@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Changes in v2:
- Drop the VA in software when the unmap fails, as suggested by Alessio,
  so that it and its GEM reference are not leaked. The device mapping is
  left in place; fixing that is left for a follow-up.
- Kept Alexandru's R-b as the change is limited to the error path.
- Link to v1: https://lore.kernel.org/r/20261015-pvr-unmap-all-loop-v1-1-54c676d41269@gmail.com
---
 drivers/gpu/drm/imagination/pvr_vm.c | 41 ++++++++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index cbdd15ed74f..b90926bfcb6 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -887,22 +887,49 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
 void
 pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 {
+	u64 addr = vm_ctx->gpuvm_mgr.mm_start;
+	u64 end = vm_ctx->gpuvm_mgr.mm_start + vm_ctx->gpuvm_mgr.mm_range;
+	u64 va_addr, va_range;
+
 	mutex_lock(&vm_ctx->lock);
 
-	for (;;) {
+	for (; addr < end; addr = va_addr + va_range) {
 		struct pvr_gem_object *pvr_obj;
 		struct drm_gpuva *va;
 
-		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr,
-					  vm_ctx->gpuvm_mgr.mm_start,
-					  vm_ctx->gpuvm_mgr.mm_range);
+		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr, addr, end - addr);
 		if (!va)
 			break;
 
 		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-
-		WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-						va->va.addr, va->va.range));
+		va_addr = va->va.addr;
+		va_range = va->va.range;
+
+		if (WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, va_addr,
+						    va_range))) {
+			struct drm_gem_object *obj = va->gem.obj;
+
+			/*
+			 * Unmap failed, so only do the SW cleanup for now.
+			 * TODO: PTE/page table cleanup needs an unmap path
+			 * that cannot fail (e.g. allocation failure or an
+			 * interrupted lock wait).
+			 */
+			drm_gpuva_remove(va);
+
+			/*
+			 * drm_gpuva_unlink() may drop the last reference to obj
+			 * through the vm_bo. Since obj->resv lives inside obj,
+			 * keep obj alive until obj->resv is unlocked.
+			 */
+			drm_gem_object_get(obj);
+			dma_resv_lock(obj->resv, NULL);
+			drm_gpuva_unlink(va);
+			dma_resv_unlock(obj->resv);
+			drm_gem_object_put(obj);
+
+			kfree(to_pvr_vm_gpuva(va));
+		}
 	}
 
 	mutex_unlock(&vm_ctx->lock);

---
base-commit: 255ee011cba95e035e7184d4d1c212913f490788
change-id: 20261211-pvr-unmap-all-loop-06c35f79c7cf

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

