Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A262606A321
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMv3lgu9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A03B10FE1D;
	Thu, 17 Dec 2026 04:43:49 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4149610FD79
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482613;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
 b=BMv3lgu9aLB3s582pFSgOKRldxClGaN5O9+mExYrDr7i4G2C9hqKsPgsN0vQofi+1mom7U
 RWpxPPEGFtMfPRhU1FtEmMJ+cFLS5763HZjBF7K3CLgNZTGdSpp0XH8HHIAqlIKRrUmOfO
 Cwrc/YNow3Aw46izeUquJN7LWbM8RP4=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-s9cWODUsNHOXRJIqvKGCOA-1; Thu, 17 Dec 2026 04:43:31 +0000
X-MC-Unique: s9cWODUsNHOXRJIqvKGCOA-1
X-Mimecast-MFC-AGG-ID: s9cWODUsNHOXRJIqvKGCOA_1797482610
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-3b8deeda3a6so1101961fa.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482610; x=1798087410;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
 b=lvY92LE8M/0Lh1kooWnMrWp97vcgBeSIs3iffZs/F1UBISQVt9UXQ1hariozLkyy+9
 pYL6OZ5q63KFPpz3V7QXFWSSDD9L2dsuVYB3zxncZ8fsT/gmPwwa+NslLJfGt9OkDYow
 CajaUf2J8eFvaDh/7u5f+BZJTd+CUxnatW24y3TgKKxb/K+xXUdYlEh137Zcsev0uc4q
 iMkVNEbXNZO4NzrmYJiOhSHaGJTewu9OTGF6/00cBV+NeqGVeoudIuQhlrq2Y/XGLnj+
 tuhzH81DProZ6fppOd0cVjyMrlO90ojtLBQp0or2LTlFMM3dUSPOi01UWA7RvzqSe/hM
 ADIA==
X-Gm-Message-State: AB4q+uGL5UiVpLqv8HuIjJYVbQXIL/QNIX/aUrUlPz0N5yIlOObwJpPM
 /4xco+nFyefjTi+iLFWWs9L+2kEmEOdk2YVB0zFXTTUsNl1kh4tyhunrQKCpfQ3CYD81sai3Q2Y
 2WACwdr+qaWJ0VcNCsfj9Jtp6ALxBSn6YPocbKKZ+MTc/Xce4Nvq+E0rW4C0Ho3vk3C25
X-Gm-Gg: AZFdTZeW+hAkDgEGiFZaFtmgSuP0shX/BWIbxdLw6TwQF445m+wAhJuFsCxjd02Adit
 nJWW0fRKYzmTyGXxABlkvg4uJveq+uXhB1k6SOUU9pVY8/o57fwKBbLUYvKlTQlSKNKliNg/Hu+
 GOdEmOVgtKTDz+b7liL3IiY6/9dFlxc0Kd0XVDm/BvYnluX1lt2T7hSiNEy1ryB0IGHiqzbr54d
 VnMcdglUxZsIA50llyHqXzIPPpeCtsMV8pW3xayllTr4yyLyhz2HTHlYsDH4R8PDdoctJ5F4kDF
 w5dyD6Ubh+hVGz2eNthDmadY0LN1jafIeLEXdINZT8xH1TJdnPLTgbbopEGsLY1mJJ2e4Lt2WiJ
 UTp1wxiWjM6AxHUOsj71YjK8Ae4Wo+hQ7/DFJK3BVBroDHV2iZZUc/Anfto0QSYzsC5PN0u8Zo9
 UsiiZK
X-Received: by 2002:a05:6512:2513:b0:5c5:4dd7:9433 with SMTP id
 2adb3069b0e04-5c55af2da6emr149258e87.59.1797482609954; 
 Wed, 16 Dec 2026 20:43:29 -0800 (PST)
X-Received: by 2002:a05:6512:2513:b0:5c5:4dd7:9433 with SMTP id
 2adb3069b0e04-5c55af2da6emr149236e87.59.1797482609414; 
 Wed, 16 Dec 2026 20:43:29 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:28 -0800 (PST)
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
Subject: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram() only
 after the copy is confirmed
Date: Thu, 17 Dec 2026 06:42:06 +0200
Message-ID: <20261217044208.3464597-18-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: o0fyzn4hJPq1jXXTQdxK3DaX4NsklqfCYLuGU3y1tns_1797482610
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

nouveau_dmem_migrate_to_ram() ignores the nouveau_fence_new() result,
commits the migration with migrate_vma_pages() before the copy has
completed, and then waits for the fence, ignoring a timeout. A failed
fence allocation leaves the fence uninitialized, and a copy that doesn't
complete in time leaves the process with a page that wasn't fully
copied. And when the copy can't be queued, finalize maps the unwritten
destination in place of the device private page, losing its data.

Allocate the fence before queuing the copy, so that no allocation can
fail once it runs, and don't queue a copy on a dead channel. If the copy
can't be queued, free the destination, so that finalize restores the
device private pte. Wait for the fence, up to its own timeout, and
commit the migration only once the copy is confirmed: a fence signaled
with an error, as a channel kill does, doesn't count. Otherwise abort
it: finalize restores the device private pte with the data intact, and
the fault returns SIGBUS. The destination page and its DMA mapping may
still be in use by the copy engine, so they are leaked rather than
freed: no completion signal can be relied on to free them, as a channel
teardown signals pending fences without an error. The copy and its fence
are queued under one hold of the channel lock, as TTM does, so nothing
is pushed in between, and a killed channel is checked again under it;
the destination is locked and DMA-mapped before. A fence that can't be
emitted (a killed channel, or no ring space for a second) leaves the
copy unconfirmed too. A copy that times out can be aborted again on a
later fault, each time leaking its page; a GPU in that state needs a
reset anyway. The early returns after allocating the src/dst arrays now
free them too.

In testing on a GTX 1080 Ti (over 50 OpenCL runs with migrate on fault,
and runs without), every copy completed within the wait; the abort path
was never taken.

The leak is just a safety net in experimental code not meant for
production. Even as such, with lots of testing, it has never been hit.
If it ever becomes a problem, a later fix will be made, if feasible on
this hardware.

Fixes: c32287471077 ("gpu/drm/nouveau: enable THP support for GPU memory migration")
Fixes: bfe69ef94aee ("nouveau: simplify nouveau_dmem_migrate_to_ram")
Fixes: d9b719394a11 ("nouveau/dmem: refactor nouveau_dmem_fault_copy_one()")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 175 +++++++++++++++++++++----
 1 file changed, 149 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index ec6332d7d5b3..218e016475f0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -95,8 +95,8 @@ struct nouveau_dmem_dma_info {
 };
 
 /*
- * The fence for the copy is emitted after the lock is dropped, by
- * nouveau_fence_new(): a TTM move queued in between only delays it.
+ * Queues a copy under the lock. migrate_to_ram() holds the lock across its
+ * copy and the fence emit instead, as TTM does (nouveau_dmem_copy_folio()).
  */
 static int nouveau_dmem_copy(struct nouveau_drm *drm, u64 npages,
 			     enum nouveau_aper dst_aper, u64 dst_addr,
@@ -181,13 +181,73 @@ static void nouveau_dmem_fence_done(struct nouveau_fence **fence)
 	}
 }
 
-static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
-				   struct folio *sfolio, struct folio *dfolio,
-				   struct nouveau_dmem_dma_info *dma_info)
+/*
+ * Wait for the copy fence, interrupt driven, up to the fence's own timeout,
+ * and confirm the copy: a fence signaled with an error, as a channel kill
+ * does to its pending fences, doesn't confirm it.
+ *
+ * Returns 0 on completion, -EBUSY on timeout, -EIO if the fence signaled
+ * with an error. Consumes the fence reference.
+ */
+static int nouveau_dmem_fence_confirm(struct nouveau_fence **fence)
+{
+	int ret = nouveau_fence_wait(*fence, true, false);
+
+	if (!ret && dma_fence_get_status(&(*fence)->base) < 0)
+		ret = -EIO;
+	nouveau_fence_unref(fence);
+
+	return ret;
+}
+
+/*
+ * The copy could not be confirmed (no fence, timeout, or a fence signaled with
+ * an error): don't migrate, so finalize restores the original ptes and the
+ * source stays valid. The copy engine may still be writing the destination,
+ * and there is no telling when it stops, so keep the destination folios: take
+ * them out of dst[], so that migrate_vma_pages() doesn't migrate those entries
+ * and finalize doesn't free them, and keep their allocation reference. The
+ * caller skips the DMA unmap. Only the destination is written by the copy;
+ * the source is restored and stays in use.
+ *
+ * This is rare: the copy didn't complete within the deadline. Leaking is the
+ * safe choice then: the engine may still write the destination, and no
+ * completion signal can be relied on to free it (a channel teardown signals
+ * pending fences without an error, so a fence callback can't tell a completed
+ * copy). The leaked destination stays allocated with its DMA mapping. A fence
+ * that can't be emitted (a killed channel, or no ring space for a second)
+ * leaves the copy unconfirmed too. A copy that times out, or whose fence
+ * can't be emitted, can be aborted again on a later fault, each time leaking
+ * its destination; a GPU in that state needs a reset anyway.
+ *
+ * The leak is just a safety net in experimental code not meant for
+ * production. Even as such, with lots of testing, it has never been hit. If
+ * it ever becomes a problem, a later fix will be made, if feasible on this
+ * hardware.
+ */
+static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
+				       struct migrate_vma *args)
+{
+	unsigned long i;
+
+	for (i = 0; i < args->npages; i++) {
+		struct page *dpage = migrate_pfn_to_page(args->dst[i]);
+
+		if (dpage) {
+			folio_unlock(page_folio(dpage));
+			args->dst[i] = 0;
+		}
+	}
+	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
+}
+
+
+/* Locks the destination and maps it for the copy, before the copy lock */
+static int nouveau_dmem_map_folio(struct nouveau_drm *drm, struct folio *dfolio,
+				  struct nouveau_dmem_dma_info *dma_info)
 {
 	struct device *dev = drm->dev->dev;
 	struct page *dpage = folio_page(dfolio, 0);
-	struct page *spage = folio_page(sfolio, 0);
 
 	folio_lock(dfolio);
 
@@ -196,28 +256,37 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 	dma_info->size = page_size(dpage);
 	if (dma_mapping_error(dev, dma_info->dma_addr))
 		return -EIO;
+	return 0;
+}
 
-	if (nouveau_dmem_copy(drm, folio_nr_pages(sfolio),
-			      NOUVEAU_APER_HOST, dma_info->dma_addr,
-			      NOUVEAU_APER_VRAM,
-			      nouveau_dmem_page_addr(spage))) {
-		dma_unmap_page(dev, dma_info->dma_addr, page_size(dpage),
-					DMA_BIDIRECTIONAL);
-		return -EIO;
-	}
+/*
+ * Queues the copy into a destination mapped by nouveau_dmem_map_folio(), with
+ * drm->ttm.chan_lock held. migrate_to_ram() keeps the lock across the copy and
+ * its fence, and unmaps the destination if this fails; teardown eviction
+ * emits its fence later, as before.
+ */
+static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
+				   struct folio *sfolio,
+				   struct nouveau_dmem_dma_info *dma_info)
+{
+	struct page *spage = folio_page(sfolio, 0);
 
-	return 0;
+	return drm->dmem->migrate.copy_func(drm, folio_nr_pages(sfolio),
+					    NOUVEAU_APER_HOST,
+					    dma_info->dma_addr,
+					    NOUVEAU_APER_VRAM,
+					    nouveau_dmem_page_addr(spage));
 }
 
 static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 {
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
 	struct nouveau_dmem *dmem = drm->dmem;
-	struct nouveau_fence *fence;
+	struct nouveau_fence *fence = NULL;
 	struct nouveau_svmm *svmm;
 	struct page *dpage;
 	vm_fault_t ret = 0;
-	int err;
+	int err, fret = 0;
 	struct migrate_vma args = {
 		.vma		= vmf->vma,
 		.pgmap_owner	= drm->dev,
@@ -262,10 +331,24 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	 * than just one page on CPU fault. When such fault happens it is very
 	 * likely that more surrounding page will CPU fault too.
 	 */
-	if (migrate_vma_setup(&args) < 0)
-		return VM_FAULT_SIGBUS;
+	if (migrate_vma_setup(&args) < 0) {
+		ret = VM_FAULT_SIGBUS;
+		goto err;
+	}
 	if (!args.cpages)
-		return 0;
+		goto done;
+
+	/* Don't queue a copy on a dead channel: it could only be aborted */
+	if (atomic_read(&dmem->migrate.chan->killed)) {
+		ret = VM_FAULT_SIGBUS;
+		goto done;
+	}
+
+	/* Allocated before the copy is queued: no allocation can fail after */
+	if (nouveau_fence_create(&fence, dmem->migrate.chan)) {
+		ret = VM_FAULT_OOM;
+		goto done;
+	}
 
 	if (order)
 		dpage = folio_page(vma_alloc_folio(GFP_HIGHUSER | __GFP_ZERO,
@@ -274,6 +357,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		dpage = alloc_page_vma(GFP_HIGHUSER | __GFP_ZERO, vmf->vma,
 					vmf->address);
 	if (!dpage) {
+		kfree(fence);	/* not emitted: not yet a dma_fence */
 		ret = VM_FAULT_OOM;
 		goto done;
 	}
@@ -286,18 +370,52 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	svmm = folio_zone_device_data(sfolio);
 	mutex_lock(&svmm->mutex);
 	nouveau_svmm_invalidate(svmm, args.start, args.end);
-	err = nouveau_dmem_copy_folio(drm, sfolio, dfolio, &dma_info);
+	err = nouveau_dmem_map_folio(drm, dfolio, &dma_info);
+	if (!err) {
+		/* Held across copy and fence: nothing is pushed in between */
+		mutex_lock(&drm->ttm.chan_lock);
+		/* Killed meanwhile: checked again under the lock */
+		err = atomic_read(&dmem->migrate.chan->killed) ? -EIO :
+		      nouveau_dmem_copy_folio(drm, sfolio, &dma_info);
+		if (err) {
+			mutex_unlock(&drm->ttm.chan_lock);
+			dma_unmap_page(drm->dev->dev, dma_info.dma_addr,
+				       dma_info.size, DMA_BIDIRECTIONAL);
+		}
+	}
 	mutex_unlock(&svmm->mutex);
 	if (err) {
+		kfree(fence);	/* not emitted */
+		/*
+		 * Nothing was copied: free the destination, so that finalize
+		 * restores the device private pte instead of mapping it.
+		 */
+		folio_unlock(dfolio);
+		args.dst[0] = 0;
+		folio_put(dfolio);
 		ret = VM_FAULT_SIGBUS;
 		goto done;
 	}
 
-	nouveau_fence_new(&fence, dmem->migrate.chan);
+	/*
+	 * Commit the migration only once the copy is confirmed. Without a
+	 * fence the copy can't be confirmed: treat it as failed.
+	 */
+	fret = nouveau_fence_emit(fence);
+	mutex_unlock(&drm->ttm.chan_lock);
+	if (fret)
+		nouveau_fence_unref(&fence);
+	if (!fret)
+		fret = nouveau_dmem_fence_confirm(&fence);
+	if (fret) {
+		/* finalize restores the device private pte, data intact */
+		nouveau_dmem_migrate_abort(drm, &args);
+		ret = VM_FAULT_SIGBUS;
+	} else {
+		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
+			       DMA_BIDIRECTIONAL);
+	}
 	migrate_vma_pages(&args);
-	nouveau_dmem_fence_done(&fence);
-	dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
-				DMA_BIDIRECTIONAL);
 done:
 	migrate_vma_finalize(&args);
 err:
@@ -550,10 +668,15 @@ nouveau_dmem_evict_chunk(struct nouveau_dmem_chunk *chunk)
 			}
 
 			dst_pfns[i] = migrate_pfn(page_to_pfn(dpage));
+			if (nouveau_dmem_map_folio(chunk->drm,
+						   page_folio(dpage),
+						   &dma_info[i]))
+				continue;
+			mutex_lock(&chunk->drm->ttm.chan_lock);
 			nouveau_dmem_copy_folio(chunk->drm,
 				page_folio(migrate_pfn_to_page(src_pfns[i])),
-				page_folio(dpage),
 				&dma_info[i]);
+			mutex_unlock(&chunk->drm->ttm.chan_lock);
 		}
 	}
 
-- 
2.55.0

