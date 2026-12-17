Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5673606A321
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/xrOyUw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E75110E010;
	Thu, 17 Dec 2026 05:33:11 +0000 (UTC)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AFED10E053
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:33:05 +0000 (UTC)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b51284667cso12567a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797485585; x=1798090385; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Xxu3wYVo3gi/JdcsCevTmbKljgFhn75WSHrOdAZMyIs=;
 b=j/xrOyUwlmjBRxCrgDffj37BCu0adKQUtBxcEJPz5zWkX+EKADOXuu1HQ8FhzD+YxX
 ff5LrXtZxrHP3yfOhzNn8KQNFNWodi1+82zmfY2FgTnSp1SfJ8YKYPlzkjdb3MWMzn8h
 CJUrRGoXQEfF/ribFy7Prev28uwEAc6rGYna+pAPzaXdqax4CUsVXlx9ZwNdFVfWDlnu
 kWM0DgzysDNS05MVshdrRXRructDiVvaObUOipepFY2/ADfjBRzRAxYTqqI/yBsf9o7p
 zRWhHLUC29IvQc2sMizYCMH8SduNszg/crnjzwdyF9O4DcR2qVxgwR7zZSMxWKiuoVNP
 oCZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797485585; x=1798090385;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Xxu3wYVo3gi/JdcsCevTmbKljgFhn75WSHrOdAZMyIs=;
 b=1YznDUTWeBZfIcCq8Avs48L0GeaR9A3LH/H0t+GgGF5NaY/Ul5Yd94xyXJWwhrRMuW
 GBrfv1JqyFFdol/tzuePAIz5+kQ+cUcLn9Rck01NtgRDGt3wRmfCKm7pstrnJZrWrGfB
 moHSq3FmdGuaN0zC+36+lNW4LXdPFBrWrpKm85kJdzHAW8VY+AZ6/WnM8wAuyDlgBq1b
 ReDURr5zCgkCLCU+8jpQRx5ridp5LJwgnpeXGPL4DyGuOm/A6+diJJTNVSLROCjG2Nha
 YTh5AFN8ZsEhX9WgsodSrL3KpcVKAUVnQHdLpJfZVfc1mRZOyo03Ofvr+YNZsKCsuqtT
 G+jw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqQf4g+eudOLllUSytC/WW5avd1/1MP0ejvaZiPJfRY6laPP/j7uWdjAG2vo2fZVle4WRaLh1G7oU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEcUTDHmehjd1cr0nWxDZbvTbx0egnwsRCjLUSO83SwQQvXKnco
 F1mBuV1tbXHHZw+JYFnsiB3s8TRa7RtyI20EUmbhoblBihJY9NWIIpYVwkOEKRz2
X-Gm-Gg: AZFdTZdkt8CTKZ4h+rCdGdMZbLxWl6UsaOpQtj+14cLtKXj4jj2wZ14PMNrbUZiOVi6
 Ao4LKLgbc+lViJGv4f0l4YdbpduwkwCh09uf4JeOTuwOnGERX2o8KPL39ZouDI/1xMG5tUEQHN1
 FYJ6l+etXlzLD0eHkW2yDMioLySYGulGbo2Xh9OHPnJUPXu2rt6UOWu7rSlxbC/VnzpOcrKFT2B
 ovqXe3k4Dj0Ntb0pV2Uv6HZQ722edE6a5pbQG9372yzXnpIP2VrruQWSdz7clwVnkcwire+CVhi
 715IXw46dSy1YSe9K6VMsY0ECkrD+7mgorziQueGj0GoeztjwtJXvgkiExPmGoPjf3WqwF4UgQ5
 +HgG6u5vJRr/uySHO23sUUkkb/pOG4zhsxfj46z/RXkPzve9Xp95+a6ZZ/aydnsMA+jIsW+y08V
 2CsWvOURAkOvZNo3iGIqZm8GxzDYuKmouzTAdslgJ1z2K+oUGYaAOCXyr02HyTbCy8N3lubz22o
 F5YkxAMi9coZvXF91PB1ABwKOlvK/DjJe7OreRZBMbRJ3R8ag4icHSxTh83uKEy2t1kVd2jdRNr
 2DhqrOZG8QqrmurYtQZ/WhlwUnX0nGB648Fjw//+lQF36/Djh2iWUwS8FmQ3Cmk1Vl/iQm4=
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id
 98e67ed59e1d1-3b970165039mr825433a91.4.1797485584340; 
 Wed, 16 Dec 2026 21:33:04 -0800 (PST)
Received: from [169.254.0.1] ([159.226.94.124])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b96e788d9asm1236917a91.16.2026.12.16.21.33.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 21:33:03 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 Christian König <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu/userq: revalidate userptr BOs from individual VM
 list on restore
Date: Thu, 17 Dec 2026 13:33:00 +0800
Message-ID: <179748558063.92748.11984445384620247673@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Commit 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
switched the userptr revalidation and page-table fence wait loops in
amdgpu_userq_vm_validate_and_restore_queue() from vm->done to
vm->always_valid.idle.

Because userptr BOs are created with private reservation objects,
their bo_va entries live on vm->individual.*, never vm->always_valid.*.
As a result:

- amdgpu_userq_bo_validate() updates userptr BOs with clear=false,
  leaving stale PTEs valid instead of clearing them before re-faulting.
- amdgpu_userq_vm_validate_and_restore_queue() never sees any userptr
  BOs on vm->always_valid.idle, skipping amdgpu_ttm_tt_get_user_pages(),
  PTE updates, and dma_fence_wait(bo_va->last_pt_update, false).

Clear stale PTEs on userptr BOs in amdgpu_userq_bo_validate(), update
userptr PTEs after re-binding pages, and walk locked objects in &exec
for both userptr revalidation and individual last_pt_update waits while
skipping always_valid BOs and the root page directory.

Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Notes:
- Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_userq.o (x86_64, W=1)
  with CONFIG_DRM_AMDGPU_USERPTR=y; not hardware-tested on GFX11/GFX12.
- Found by static code inspection with AI-assisted review; all changes
  were reviewed and verified by the author.

 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 47 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f..073241c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1076,6 +1076,15 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
 		if (unlikely(ret))
 			return ret;
 
+		if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm)) {
+			ret = amdgpu_vm_bo_update(adev, bo_va, true);
+			if (ret)
+				return ret;
+
+			spin_lock(&vm->individual_lock);
+			continue;
+		}
+
 		amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
 		ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
 		if (ret)
@@ -1106,6 +1115,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 	unsigned long key, tmp_key;
 	struct amdgpu_bo_va *bo_va;
 	struct amdgpu_usermode_queue *queue;
+	struct drm_gem_object *obj;
 	struct amdgpu_bo *bo;
 	struct drm_exec exec;
 	struct xarray xa;
@@ -1178,6 +1188,13 @@ retry_lock:
 	if (invalidated) {
 		xa_for_each(&xa, tmp_key, range) {
 			bo = range->bo;
+			bo_va = amdgpu_vm_bo_find(vm, bo);
+			if (!bo_va) {
+				xa_erase(&xa, tmp_key);
+				amdgpu_hmm_range_free(range);
+				continue;
+			}
+
 			amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
 			ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
 			if (ret)
@@ -1189,6 +1206,10 @@ retry_lock:
 			ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
 			if (ret)
 				goto unlock_all;
+
+			ret = amdgpu_vm_bo_update(adev, bo_va, false);
+			if (ret)
+				goto unlock_all;
 		}
 		invalidated = false;
 	}
@@ -1209,11 +1230,8 @@ retry_lock:
 
 	key = 0;
 	/* Validate User Ptr BOs */
-	list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status) {
-		bo = bo_va->base.bo;
-		if (!bo)
-			continue;
-
+	drm_exec_for_each_locked_object(&exec, obj) {
+		bo = gem_to_amdgpu_bo(obj);
 		if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
 			continue;
 
@@ -1243,6 +1261,8 @@ retry_lock:
 			if (!range)
 				continue;
 			bo = range->bo;
+			kvfree(range->hmm_range.hmm_pfns);
+			range->hmm_range.hmm_pfns = NULL;
 			ret = amdgpu_ttm_tt_get_user_pages(bo, range);
 			if (ret)
 				goto free_ranges;
@@ -1258,12 +1278,19 @@ retry_lock:
 		goto unlock_all;
 
 	/*
-	 * We need to wait for all VM updates to finish before restarting the
-	 * queues. Using the idle list like that is now ok since everything is
-	 * locked in place.
+	 * Wait for locked individual/userptr BO page-table updates to finish
+	 * before restarting the queues (vm->last_update covers always_valid
+	 * BOs and page directories/tables).
 	 */
-	list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status)
-		dma_fence_wait(bo_va->last_pt_update, false);
+	drm_exec_for_each_locked_object(&exec, obj) {
+		bo = gem_to_amdgpu_bo(obj);
+		if (amdgpu_vm_is_bo_always_valid(vm, bo))
+			continue;
+
+		bo_va = amdgpu_vm_bo_find(vm, bo);
+		if (bo_va)
+			dma_fence_wait(bo_va->last_pt_update, false);
+	}
 	/*
 	 * The PRT bo_va is kept off the state lists, so its PTE update fence
 	 * lands in prt_va->last_pt_update rather than vm->last_update; wait on
