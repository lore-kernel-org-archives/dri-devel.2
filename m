Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A01E606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pt4oj4i/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6143E10FE16;
	Thu, 17 Dec 2026 04:43:48 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 026E510F8E2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482607;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=quUn8MkbRE4TPv/A0g6+bWfnQU4CdQSes8aXd98/6to=;
 b=Pt4oj4i/fr4bhuSDLdyUmI2oi59HaubJqApaQcGHY5d0z9Abrmvl5ndoPOr0C424+uSMqA
 3q//ownv+Zr8fu1x891s3EIC95rS5qQKT3I8arGLbAdKGdcciMYbCeCf2l9FiCbUjpQfHX
 Rwi2pIgOFOM0fjUisUSVEhWeJdOKEC4=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-343-EsFL3UxqO9mWRD2KF9hy8Q-1; Thu, 17 Dec 2026 04:43:25 +0000
X-MC-Unique: EsFL3UxqO9mWRD2KF9hy8Q-1
X-Mimecast-MFC-AGG-ID: EsFL3UxqO9mWRD2KF9hy8Q_1797482604
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c556389dbaso30832e87.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482604; x=1798087404;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=quUn8MkbRE4TPv/A0g6+bWfnQU4CdQSes8aXd98/6to=;
 b=XBZrIT5Ao+ZIs7a+Ixw+F74bwI7SxoCAXdKbpGtpkTJ9/vAlEDEuNP3b3SP/Mz9l0M
 SgtblyIbdbpCcjfKwyRT6jeYDbsqgkbGjeRdmNv84zafyUWNQFhpC5zo4zwfwq2OEAIN
 gowMg9v1OAZarbfR1Qg/BfxJ5KuCu8THf3gTwq57eVlvwKE1+GQB9o1jd1yrujir8Spv
 BimOF22NQJUHIQwt6xlco4lfdCNqazQbcG7py4dM2chBoGQ4t8vloFMPddmcjNP4MxP3
 YtXfJfTGMH68HM96MdftOO5Mm2nNcDtslGShOSfKwFD+Pb4VpzYrT+8Hw3APSc9izw52
 ZwUA==
X-Gm-Message-State: AB4q+uH+Mukmj7pZd4hPAm8MAeHtCgKtRCdxIo4CKpz2EOlL1lP4bYNN
 +7htENuq/xOp2dI2wL9d2fiWT/UFmqZWx3eW3iaS50RKT4jt3JZ1Oo9KISreO7a0jLynFn9pF13
 8ZXTkllHq2mLBCBRv6FwelehC64ADZKWvJOrcdZ76ur1TSzjWoBebS4jtFFARQolCazSZ
X-Gm-Gg: AZFdTZe9AoFVMRdu2g0/mJPmL8LekPKKNdGmzxZ6+YXDZ1iJ5w1R+9q20M6ejatnV54
 5Bejy5ezx8DsdLJu17I9v6MTplcfI6jt3QcV0nld6N5R7mKVwQAiHZvm6XyWVLdQWo8Giqudeci
 D5qvNEuqNdB7ALFNm7IzRKkftk724stOdOsTEagCyyCQbJ2fs4J4Emta2/d1cHBRsGWZXtJg+pr
 D0HHdd+DKIdN24Zqnnx6GubKeFlP9Rn1hhsXxcDThxWPhR7rpDOXsmmUwdyYePT6O+EzFLVUj7g
 eJSrbaTn8hkfQGyPRfHLUplySMNIXreGA+TkInqah9Yf7YIQpXDw3tQ0Tw99z40vodQ/RfyS0Gq
 awkDzUfG3m1d4C2r/xAxcLFXCpbfrKpGcG58tm5Q4V7SFS4GpQhFgh5XUOOQwawi28n9qYdLos4
 28RKnl
X-Received: by 2002:a05:6512:3c94:b0:5c3:5491:b73d with SMTP id
 2adb3069b0e04-5c55af2b72amr124848e87.41.1797482604185; 
 Wed, 16 Dec 2026 20:43:24 -0800 (PST)
X-Received: by 2002:a05:6512:3c94:b0:5c3:5491:b73d with SMTP id
 2adb3069b0e04-5c55af2b72amr124845e87.41.1797482603660; 
 Wed, 16 Dec 2026 20:43:23 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:23 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 15/19] drm/nouveau: serialize the copy channel users
Date: Thu, 17 Dec 2026 06:42:04 +0200
Message-ID: <20261217044208.3464597-16-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: go5nPIoSrSBByCT9Jy9uyGpJ3p6yh-2KREpVyFqR07s_1797482604
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The migration copy channel is shared by TTM buffer moves and the dmem
users (CPU faults in migrate_to_ram(), bulk migration and chunk
eviction). TTM serializes its own moves with cli->mutex, but the dmem
users take no lock, so they can interleave the copy and clear commands
they write to the push buffer, and the fences they emit, with each other
and with TTM moves.

Add drm->ttm.chan_lock for all users of the channel. The dmem wrappers
nouveau_dmem_copy() and nouveau_dmem_clear() take it around their
pushes, nouveau_fence_new() around the fence emit on the channel (also
when suspend idles it), and nouveau_bo_move_m2mf() around the fence
sync, the copy and the fence emit. It is never held across memory
allocation: migrate_to_ram() copies under svmm->mutex, and reclaim can
take svmm->mutex through the mmu notifier. So the fences are allocated
before taking it. Under it, nouveau_fence_sync() neither waits nor
allocates: nouveau_bo_move() has waited for the fences of the bo, and
TTM reserved the fence slot. dmem can't use cli->mutex instead, since
TTM allocates memory under it.

Fixes: 5be73b690875 ("drm/nouveau/dmem: device memory helpers for SVM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c    | 36 ++++++++++++++++------
 drivers/gpu/drm/nouveau/nouveau_dmem.c  | 41 +++++++++++++++++++++----
 drivers/gpu/drm/nouveau/nouveau_drv.h   |  9 ++++++
 drivers/gpu/drm/nouveau/nouveau_fence.c |  7 +++++
 drivers/gpu/drm/nouveau/nouveau_ttm.c   |  1 +
 5 files changed, 79 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..7ffbc2645502 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -954,22 +954,36 @@ nouveau_bo_move_m2mf(struct ttm_buffer_object *bo, int evict,
 			return ret;
 	}
 
+	/* Allocated here: no allocation under ttm.chan_lock. */
+	ret = nouveau_fence_create(&fence, chan);
+	if (ret)
+		return ret;
+
 	if (drm_drv_uses_atomic_modeset(drm->dev))
 		mutex_lock(&cli->mutex);
 	else
 		mutex_lock_nested(&cli->mutex, SINGLE_DEPTH_NESTING);
 
+	/*
+	 * chan is shared with the dmem migration copies. Under the lock
+	 * nouveau_fence_sync() neither waits nor allocates: nouveau_bo_move()
+	 * waited for the fences of the bo (ttm_bo_wait_ctx()), and
+	 * ttm_bo_handle_move_mem() reserved the fence slot.
+	 */
+	mutex_lock(&drm->ttm.chan_lock);
 	ret = nouveau_fence_sync(nouveau_bo(bo), chan, true, ctx->interruptible);
-	if (ret)
-		goto out_unlock;
-
-	ret = drm->ttm.move(chan, bo, bo->resource, new_reg);
-	if (ret)
-		goto out_unlock;
-
-	ret = nouveau_fence_new(&fence, chan);
-	if (ret)
+	if (!ret)
+		ret = drm->ttm.move(chan, bo, bo->resource, new_reg);
+	if (ret) {
+		mutex_unlock(&drm->ttm.chan_lock);
+		goto out_free;
+	}
+	ret = nouveau_fence_emit(fence);
+	mutex_unlock(&drm->ttm.chan_lock);
+	if (ret) {
+		nouveau_fence_unref(&fence);
 		goto out_unlock;
+	}
 
 	/* TODO: figure out a better solution here
 	 *
@@ -983,7 +997,11 @@ nouveau_bo_move_m2mf(struct ttm_buffer_object *bo, int evict,
 	ret = ttm_bo_move_accel_cleanup(bo, &fence->base, evict, false,
 					new_reg);
 	nouveau_fence_unref(&fence);
+	goto out_unlock;
 
+out_free:
+	/* Not emitted, so not yet a dma_fence to put. */
+	kfree(fence);
 out_unlock:
 	mutex_unlock(&cli->mutex);
 	return ret;
diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index eacac8055834..ec6332d7d5b3 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -75,6 +75,7 @@ struct nouveau_dmem_chunk {
 struct nouveau_dmem_migrate {
 	nouveau_migrate_copy_t copy_func;
 	nouveau_clear_page_t clear_func;
+	/* drm->ttm.chan; serialized with TTM by drm->ttm.chan_lock */
 	struct nouveau_channel *chan;
 };
 
@@ -93,6 +94,34 @@ struct nouveau_dmem_dma_info {
 	size_t size;
 };
 
+/*
+ * The fence for the copy is emitted after the lock is dropped, by
+ * nouveau_fence_new(): a TTM move queued in between only delays it.
+ */
+static int nouveau_dmem_copy(struct nouveau_drm *drm, u64 npages,
+			     enum nouveau_aper dst_aper, u64 dst_addr,
+			     enum nouveau_aper src_aper, u64 src_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->ttm.chan_lock);
+	ret = drm->dmem->migrate.copy_func(drm, npages, dst_aper, dst_addr,
+					   src_aper, src_addr);
+	mutex_unlock(&drm->ttm.chan_lock);
+	return ret;
+}
+
+static int nouveau_dmem_clear(struct nouveau_drm *drm, u32 length,
+			      enum nouveau_aper dst_aper, u64 dst_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->ttm.chan_lock);
+	ret = drm->dmem->migrate.clear_func(drm, length, dst_aper, dst_addr);
+	mutex_unlock(&drm->ttm.chan_lock);
+	return ret;
+}
+
 static struct nouveau_dmem_chunk *nouveau_page_to_chunk(struct page *page)
 {
 	return container_of(page_pgmap(page), struct nouveau_dmem_chunk,
@@ -168,10 +197,10 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 	if (dma_mapping_error(dev, dma_info->dma_addr))
 		return -EIO;
 
-	if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(sfolio),
-					 NOUVEAU_APER_HOST, dma_info->dma_addr,
-					 NOUVEAU_APER_VRAM,
-					 nouveau_dmem_page_addr(spage))) {
+	if (nouveau_dmem_copy(drm, folio_nr_pages(sfolio),
+			      NOUVEAU_APER_HOST, dma_info->dma_addr,
+			      NOUVEAU_APER_VRAM,
+			      nouveau_dmem_page_addr(spage))) {
 		dma_unmap_page(dev, dma_info->dma_addr, page_size(dpage),
 					DMA_BIDIRECTIONAL);
 		return -EIO;
@@ -764,13 +793,13 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 		dma_info->size = page_size(spage);
 		if (dma_mapping_error(dev, dma_info->dma_addr))
 			goto out_free_page;
-		if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(page_folio(spage)),
+		if (nouveau_dmem_copy(drm, folio_nr_pages(page_folio(spage)),
 			NOUVEAU_APER_VRAM, paddr, NOUVEAU_APER_HOST,
 			dma_info->dma_addr))
 			goto out_dma_unmap;
 	} else {
 		dma_info->dma_addr = DMA_MAPPING_ERROR;
-		if (drm->dmem->migrate.clear_func(drm, page_size(dpage),
+		if (nouveau_dmem_clear(drm, page_size(dpage),
 			NOUVEAU_APER_VRAM, paddr))
 			goto out_free_page;
 	}
diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h b/drivers/gpu/drm/nouveau/nouveau_drv.h
index 5fc75dc750ed..25225a2bc026 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drv.h
+++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
@@ -241,6 +241,15 @@ struct nouveau_drm {
 			    struct ttm_buffer_object *,
 			    struct ttm_resource *, struct ttm_resource *);
 		struct nouveau_channel *chan;
+		/*
+		 * Serializes the users of chan, TTM buffer moves and the dmem
+		 * (SVM) migration copies: the commands they write to its push
+		 * buffer and the fences they emit (nouveau_fence_new() takes
+		 * it for chan). Taken under cli->mutex and svmm->mutex. Never
+		 * allocate memory while holding it: reclaim can take
+		 * svmm->mutex through the mmu notifier.
+		 */
+		struct mutex chan_lock;
 		struct nvif_object copy;
 		int mtrr;
 		int type_vram;
diff --git a/drivers/gpu/drm/nouveau/nouveau_fence.c b/drivers/gpu/drm/nouveau/nouveau_fence.c
index ddc4fdaecf61..3a1c11b2967f 100644
--- a/drivers/gpu/drm/nouveau/nouveau_fence.c
+++ b/drivers/gpu/drm/nouveau/nouveau_fence.c
@@ -423,13 +423,20 @@ int
 nouveau_fence_new(struct nouveau_fence **pfence,
 		  struct nouveau_channel *chan)
 {
+	struct nouveau_drm *drm = chan->cli->drm;
+	/* The TTM copy channel is shared with dmem, see ttm.chan_lock */
+	bool shared = chan == drm->ttm.chan;
 	int ret = 0;
 
 	ret = nouveau_fence_create(pfence, chan);
 	if (ret)
 		return ret;
 
+	if (shared)
+		mutex_lock(&drm->ttm.chan_lock);
 	ret = nouveau_fence_emit(*pfence);
+	if (shared)
+		mutex_unlock(&drm->ttm.chan_lock);
 	if (ret)
 		nouveau_fence_unref(pfence);
 
diff --git a/drivers/gpu/drm/nouveau/nouveau_ttm.c b/drivers/gpu/drm/nouveau/nouveau_ttm.c
index cfc0868e2dd3..556907892a4a 100644
--- a/drivers/gpu/drm/nouveau/nouveau_ttm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_ttm.c
@@ -348,6 +348,7 @@ nouveau_ttm_init(struct nouveau_drm *drm)
 	}
 
 	mutex_init(&drm->ttm.io_reserve_mutex);
+	mutex_init(&drm->ttm.chan_lock);
 	INIT_LIST_HEAD(&drm->ttm.io_reserve_lru);
 
 	NV_INFO(drm, "VRAM: %d MiB\n", (u32)(drm->gem.vram_available >> 20));
-- 
2.55.0

