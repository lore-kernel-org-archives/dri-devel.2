Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66AA606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02itCdGH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D815210FC0B;
	Tue,  8 Dec 2026 15:44:01 +0000 (UTC)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE17E10F8D2
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:58:28 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b812ca755cso255449a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 01:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723908; x=1797328708; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OMSgtlFiIwhRsB8vOKX1hPnxxxCaOkOetA6hLKOJBJg=;
 b=02itCdGHvl2yhgAMwjITnChBuTVVpk3xhvbNvsjRpkxCt7RuEiYeviChKNAmDjjfi2
 N2I8aI7667GtXCbhmxMGb6mjKGIeb8Cu0WWFfl/0d1hPJnpNnSWZ1OT9L4Y3ydIKHN0E
 TUcBvj4N4tiPu+kLg+5tbBkvlLe24b4100ao53BCK5c0dUwK/ku/b5job8ATsacqWBsQ
 y/8pb3VO5VSUbIWYFqimZH44HDr0hmtbQlIqjh3oXYNafFoAheUJ3j09uR4E7bOLC7RZ
 K8Az1oQXat1KRXiE52iHJSP2aJF+6osNezQbaXULSWCbaMbWK55JSZ5VubPIu6JZPAO6
 cEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723908; x=1797328708;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OMSgtlFiIwhRsB8vOKX1hPnxxxCaOkOetA6hLKOJBJg=;
 b=sRzik9XEdoGoXJydHUOTLp3ug9NkLTCfsz7vayIe6DpM1/8g7/Aw68PY5O4NUuni44
 YRwRpFzdK/xlCgMjQjmbcejkkIzvHggmjo36D6a4SmwI92Iwv+PUGyrQhV8dZ0hmuXi+
 5pIvGn0GnXGwXUi3xycdhadcTyveQeghpyNXfkLM9GZET1hl3GUHOC8iRCX04zbj/8ZJ
 zA8YTnGI+5tTGOYD/DFN+LPQSMrXRXJiIbB9+IviYhvyeo4RjPN/Un4po3wYGbe8IrHX
 QN9A/zNQxj7+qqKbUL6sj+/S+et7IW4Y+qNcWZETKc2SMpUTC8xZFTHfKw1LzzAT3CIN
 k/Ug==
X-Forwarded-Encrypted: i=1;
 AL+hErGrkBte3xkJ2Q4nWHKpKGH64cleQ1Ui1Ivk7iXlCRxuLt5uB3MKTn+1hOQ8+wTMMBc45mw978+/KAQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGUmaARNrf0pQvTJyyM3q8HP9aeOjap7t7aQeH/ES2Z7n9FKAsa
 u1rxpwXqSi2RfOTgQW1O0FHpidcGx/E2f86/gOl8MY5fdNgb+5dKck8m
X-Gm-Gg: AZFdTZfI88YXl0for10lC+cPEBda7MxjZkWmP0U02tK3J32SKIMPYASAviAtfv6ZcWp
 Z7i+KTDs7vG/Gapw8EhZqm4fDEGY7VTMVWh9PVRKLyKGnZKp3U75m2JeSO3NvqgjJcdIvwbHstZ
 rWEmTZXPH71cTeyTcvYzdLdIjI1UoEqub02e+KmnGe+IxL9c5hlUP208suqYthoEVzEN9Nz1QUz
 j1mDztzrO6px0p2HVtzGjIU2hn7WkhvxeRwL+6iPhKSOcHIYJleFqh6ST9GJckBHgb7OOMt4W9b
 J5l40Gv8rqsZTStHl2OWhBPoe/P4t40miIEWuf/fF3C3txU2ODhw6kCN5STSJQ5P5APW8XjmQRP
 VlXNvGCFIKuglyG3FSuNPwCByrATrRXC1pg6xr0fQ73KRoJFdjnguZqaxuVQJviSCKaZMlIvMeO
 9BJp7cPWq2bIYX2BPOOpUe2XVF9CUoVVoDjAKBNJrEgNoAwZ7H5BTKPMD2p9VKfFxVqjwgN7dvz
 Tz55M2LgII3kI36iFDByfZRejTGQBqiIWwMN1tb9y3QhYiP8wKuh0D/cG2XgPCrU2sHMYXY6yCJ
 omiEz2em3/TCMRb0CebhkhvAnQ==
X-Received: by 2002:a17:90b:3c11:b0:3b5:dd3e:8fc8 with SMTP id
 98e67ed59e1d1-3b60df58a06mr14996188a91.0.1796723908210; 
 Tue, 08 Dec 2026 01:58:28 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de120fef66sm7470217b3a.10.2026.12.08.01.58.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:58:27 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/lima: serialize heap buffer expansion with bo->lock
Date: Tue,  8 Dec 2026 17:58:22 +0800
Message-ID: <20261208095822.2975972-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

lima_heap_alloc() drops dma_resv_lock and then unmaps, frees, and
replaces bo->base.sgt (or frees it and sets it to NULL on error) and
updates bo->heap_size without holding bo->lock. Concurrent
lima_vm_bo_add() or lima_vm_bo_del() on another VM sharing the heap BO
(e.g. via PRIME import) accesses bo->base.sgt and bo->heap_size under
bo->lock, which can result in a scatterlist use-after-free, a NULL
pointer dereference, or stale GPU MMU mappings.

Hold bo->lock across bo->base.sgt replacement, error cleanup, GPU VM
mapping via lima_vm_map_bo_locked() (preserving the bo->lock -> vm->lock
ordering), and the bo->heap_size update. Also guard against a NULL
bo->base.sgt in lima_vm_bo_add() if an earlier expansion failed.

Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---

Note: While looking at this code, I also noticed a separate issue: if a
shared heap BO grows across a block-table boundary in one VM,
lima_vm_bo_del() on another VM uses the updated bo->heap_size and can
dereference a NULL vm->bts[pbe].cpu in lima_vm_unmap_range(). I kept
that out of this patch; happy to follow up with a separate patch once
you let me know whether you prefer guarding vm->bts[pbe].cpu, tracking
per-VM mapped size, or disallowing heap BO sharing.

 drivers/gpu/drm/lima/lima_gem.c |  6 +++++-
 drivers/gpu/drm/lima/lima_vm.c  | 19 +++++++++----------
 drivers/gpu/drm/lima/lima_vm.h  |  2 +-
 3 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_gem.c
index 97e1dc541..bafeac786 100644
--- a/drivers/gpu/drm/lima/lima_gem.c
+++ b/drivers/gpu/drm/lima/lima_gem.c
@@ -69,6 +69,8 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	if (ret)
 		return ret;
 
+	mutex_lock(&bo->lock);
+
 	if (bo->base.sgt) {
 		dma_unmap_sgtable(dev, bo->base.sgt, DMA_BIDIRECTIONAL, 0);
 		sg_free_table(bo->base.sgt);
@@ -87,12 +89,13 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	*bo->base.sgt = sgt;
 
 	if (vm) {
-		ret = lima_vm_map_bo(vm, bo, old_size >> PAGE_SHIFT);
+		ret = lima_vm_map_bo_locked(vm, bo, old_size >> PAGE_SHIFT);
 		if (ret)
 			goto err_out2;
 	}
 
 	bo->heap_size = new_size;
+	mutex_unlock(&bo->lock);
 	return 0;
 
 err_out2:
@@ -101,6 +104,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	kfree(bo->base.sgt);
 	bo->base.sgt = NULL;
 err_out0:
+	mutex_unlock(&bo->lock);
 	sg_free_table(&sgt);
 	return ret;
 }
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..809fdf68c 100644
--- a/drivers/gpu/drm/lima/lima_vm.c
+++ b/drivers/gpu/drm/lima/lima_vm.c
@@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create)
 		return -ENOENT;
 	}
 
+	if (!bo->base.sgt) {
+		err = -ENOMEM;
+		goto err_out0;
+	}
+
 	bo_va = kzalloc_obj(*bo_va);
 	if (!bo_va) {
 		err = -ENOMEM;
@@ -280,20 +285,18 @@ void lima_vm_print(struct lima_vm *vm)
 	}
 }
 
-int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
+int lima_vm_map_bo_locked(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
 {
 	struct lima_bo_va *bo_va;
 	struct sg_dma_page_iter sg_iter;
 	int offset = 0, err;
 	u32 base;
 
-	mutex_lock(&bo->lock);
+	lockdep_assert_held(&bo->lock);
 
 	bo_va = lima_vm_bo_find(vm, bo);
-	if (!bo_va) {
-		err = -ENOENT;
-		goto err_out0;
-	}
+	if (!bo_va)
+		return -ENOENT;
 
 	mutex_lock(&vm->lock);
 
@@ -308,15 +311,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
 	}
 
 	mutex_unlock(&vm->lock);
-
-	mutex_unlock(&bo->lock);
 	return 0;
 
 err_out1:
 	if (offset)
 		lima_vm_unmap_range(vm, base, base + offset - 1);
 	mutex_unlock(&vm->lock);
-err_out0:
-	mutex_unlock(&bo->lock);
 	return err;
 }
diff --git a/drivers/gpu/drm/lima/lima_vm.h b/drivers/gpu/drm/lima/lima_vm.h
index 3a7c74822..729ab896d 100644
--- a/drivers/gpu/drm/lima/lima_vm.h
+++ b/drivers/gpu/drm/lima/lima_vm.h
@@ -59,6 +59,6 @@ static inline void lima_vm_put(struct lima_vm *vm)
 }
 
 void lima_vm_print(struct lima_vm *vm);
-int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff);
+int lima_vm_map_bo_locked(struct lima_vm *vm, struct lima_bo *bo, int pageoff);
 
 #endif
-- 
2.56.1

