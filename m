Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3AD606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XD3fm0uf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4FB210E88C;
	Tue,  1 Dec 2026 04:56:41 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30AA810E899
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100995;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0ebKXXhUSYDbaVOf7o+b7IN1o6tK35/PnJeR1VDU1AI=;
 b=XD3fm0uf0CuVrJUEx8UyIQxmOaumlUU6NF6GVBH1owfxaA7IXb2/FgUqxtbakqmDe0cjA0
 j8BGLvojj/yv+4CsmQ5fdjAnmi8zmdO8wJ/aopGH/VT6ZUfWcUHVKX43kLbCw37y+yKRyI
 UGJEsbp02QCYGiGxEWLQWHwV6ULRPcE=
X-MC-Rep: binary re single
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-164-KEL0pnzCMRScbxH5T52_wA-1; Tue, 1 Dec 2026 04:56:32 +0000
X-MC-Unique: KEL0pnzCMRScbxH5T52_wA-1
X-Mimecast-MFC-AGG-ID: KEL0pnzCMRScbxH5T52_wA_1796100990
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5c161d05adfso3777380e87.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:56:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100990; x=1796705790;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0ebKXXhUSYDbaVOf7o+b7IN1o6tK35/PnJeR1VDU1AI=;
 b=CSbgBZKETz1Jgfb10Ygvg8hCvu0SG5g3Fd47SPoiZb8ccvJf51aHxVkwFPjrwMPT2W
 L5KoLpkQV9HizyaTcPRjZlF5r9b7SkekTnHb8mPbtuz6JvpIyCSBVnNMF7/uyUWHRrpN
 2ZCxX8JzRcrKF/nDHxgm3cPFUFRASEGUmeDYPnkdJcywPO4Hi45LgBtVEDDpUVHZFN43
 ifZsa/Lu21UQOzy+m+Fc5+AZ5tjiLygV+uCUMQ+oZQv82jAd77KdFvi085Kbg40MwUz+
 BjaRVx7/6bW15f2E5tO1Zv8PeV1zuya0OUCio8e03EDnCHaq+PpllTDIVpRcDzhYcqL4
 I80w==
X-Gm-Message-State: APuU4Z+rPgtHhJS/GD+KQmLkRWd8vyuU/zUNg5wFJnmcbNti5e8DJWD1
 hQEqRbLd/zB8UXbCy6NeXPcbj2yGLHoy9OP0yiYDpB9V8qpX5di99dMQvX6kfK9yM1hGSz98HMb
 wUm+/8meacZ645vjKgF6hwOYCl9D6njzdEqD4fhutH1bFCy+rpvfHuOwRqohl2+q8675o
X-Gm-Gg: AZFdTZcdP77nQiIBSqTvit7K01NtbrbC+NbvViF8Y1iU5y0a2ugDh1UhK/nw1QE3Dhh
 u7UQihgePFzlz1txloA6dTfhUZxtRj5GYGb/CXGLDfmeNV7uOv6BL9nU2g9aQ7f6MYAzVXDzboZ
 ClZr8BfYSeRTs0iqhaz+1tzYZzB+aPqbuqHYBd0MpbzKDHDCFK7k46rj2i0eekSknaHN5o49An2
 L+EKAtZP9rxlvCcqRwzYGOKpKDKjXj+JXhG7y6UhrDPmvia8d5NZkHT0rDfjjZVJ3FsXEBKPu17
 mG3E4siR9wZLRrrbbgf0h7LPEwgB/sOdpHIho6fbO+cJ3nXHrc4o6pOdAqbIAJ6QhTsH7ocqz+W
 q/xqPKWU3/Wm/74uJJl+C1hMzKpLLyDd/zZRxEys1OLrAUwQAZ/ITwxY6z3SSUQhcE4bBZw==
X-Received: by 2002:a05:6512:239f:b0:5c1:5e33:6994 with SMTP id
 2adb3069b0e04-5c1bc7ad610mr11134470e87.12.1796100990130; 
 Mon, 30 Nov 2026 20:56:30 -0800 (PST)
X-Received: by 2002:a05:6512:239f:b0:5c1:5e33:6994 with SMTP id
 2adb3069b0e04-5c1bc7ad610mr11134461e87.12.1796100989579; 
 Mon, 30 Nov 2026 20:56:29 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:56:27 -0800 (PST)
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
Subject: [PATCH v18 13/14] drm/nouveau/dmem: commit migrate_to_ram() only
 after the copy is confirmed
Date: Tue,  1 Dec 2026 06:55:30 +0200
Message-ID: <20261201045531.3622535-14-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: l24gO2zbzJUmZ6wjp1_WNU4GI3j7fcMXyt53uuVWouc_1796100990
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

nouveau_dmem_migrate_to_ram() ignores the nouveau_fence_new() result,
commits the migration with migrate_vma_pages() before the copy has
completed, and then uses the lazy, interrupt driven fence wait, whose
completion interrupt can be missed. A failed fence allocation leaves the
fence uninitialized, and a copy that doesn't complete in time leaves the
process with a page that wasn't fully copied.

Check the fence, poll it a jiffy at a time with a deadline (a tighter
interval was found to regress to the timeout on hardware), and commit
the migration only once the copy is confirmed: a fence signaled with an
error, as a channel kill does, doesn't count. Otherwise abort it:
finalize restores the device private pte with the data intact, and the
fault returns SIGBUS (VM_FAULT_OOM if the fence couldn't be allocated).
Letting the CPU fault again instead would, with a wedged copy engine,
queue another copy and leak another page on every retry. The destination
page and its DMA mapping may still be in use by the copy engine, so they
are leaked rather than freed. That is rare, as the copy didn't complete
within the deadline. The early returns after allocating the src/dst
arrays now free them too.

A GPU access to the page while the copy runs faults, and the GPU fault
worker waits for this migration before it can replay that fault. A copy
was seen on hardware not to progress until the faulting channel was
replayed, so this can hold up the copy. The deadline covers that case as
well.

Fixes: c32287471077 ("gpu/drm/nouveau: enable THP support for GPU memory migration")
Fixes: bfe69ef94aee ("nouveau: simplify nouveau_dmem_migrate_to_ram")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 109 +++++++++++++++++++++++--
 1 file changed, 100 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index 6824f5401d00..36c44d3a3c8f 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -40,6 +40,7 @@
 #include <linux/hmm.h>
 #include <linux/memremap.h>
 #include <linux/migrate.h>
+#include <linux/jiffies.h>
 
 /*
  * FIXME: this is ugly right now we are using TTM to allocate vram and we pin
@@ -213,6 +214,70 @@ static void nouveau_dmem_fence_done(struct nouveau_fence **fence)
 	}
 }
 
+/*
+ * Poll the copy fence instead of the lazy (interrupt-driven) wait since
+ * completion IRQ is randomly missed, hitting the timeout. Poll gently, a
+ * jiffy at a time: a tighter interval (usleep_range()) polls the fence far
+ * more often and was found on hardware to regress to the timeout. A CPU
+ * fault on device memory thus takes at least a jiffy. The deadline is
+ * well beyond any copy time and only catches a copy that won't complete.
+ *
+ * A fence signaled with an error, as a channel kill does to its pending
+ * fences, doesn't confirm the copy.
+ *
+ * Returns 0 on completion, -EBUSY on timeout, -EIO if the fence signaled
+ * with an error. Consumes the fence reference.
+ */
+static int nouveau_dmem_fence_poll(struct nouveau_fence **fence)
+{
+	unsigned long deadline = jiffies + 30 * HZ;
+	int ret = 0;
+
+	while (!nouveau_fence_done(*fence)) {
+		if (time_after(jiffies, deadline)) {
+			ret = -EBUSY;
+			break;
+		}
+		schedule_timeout_uninterruptible(msecs_to_jiffies(1));
+	}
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
+ * This is rare: the copy didn't complete within the deadline, because the
+ * engine is wedged or held up. Leaking is the safe choice then. The leaked
+ * destination stays allocated with its DMA mapping; a VRAM destination keeps
+ * its chunk in use, so device teardown can't complete afterwards.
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
+	NV_ERROR(drm, "svm: copy not confirmed, migration aborted, pages leaked\n");
+}
+
 static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 				   struct folio *sfolio, struct folio *dfolio,
 				   struct nouveau_dmem_dma_info *dma_info)
@@ -244,11 +309,11 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 {
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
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
@@ -293,10 +358,12 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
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
 
 	if (order)
 		dpage = folio_page(vma_alloc_folio(GFP_HIGHUSER | __GFP_ZERO,
@@ -324,11 +391,35 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		goto done;
 	}
 
-	nouveau_dmem_fence_new(drm, &fence);
+	/*
+	 * Commit the migration only once the copy is confirmed. Without a
+	 * fence the copy can't be confirmed: treat it as failed.
+	 */
+	fret = nouveau_dmem_fence_new(drm, &fence);
+	/*
+	 * A GPU access to this page while the copy runs faults, and the GPU
+	 * fault worker waits for this migration before it can replay that
+	 * fault. A copy was seen on hardware not to progress until the
+	 * faulting channel was replayed, so this can hold up the copy. The
+	 * deadline then aborts the migration instead of committing an
+	 * unconfirmed copy.
+	 */
+	if (!fret)
+		fret = nouveau_dmem_fence_poll(&fence);
+	if (fret) {
+		nouveau_dmem_migrate_abort(drm, &args);
+		/*
+		 * finalize restores the device private pte and the data is
+		 * intact, but don't let the CPU fault again: with the copy
+		 * engine wedged, every refault would queue another copy and
+		 * leak another destination page.
+		 */
+		ret = fret == -ENOMEM ? VM_FAULT_OOM : VM_FAULT_SIGBUS;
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
-- 
2.55.0

