Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DE0606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EFbhXQW9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C1CA10FE31;
	Thu, 17 Dec 2026 04:43:57 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93EB010F8E2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482616;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=g6DsabmFyHwGGteMbXSI7vdeT9jWju8gmGL0wF/90bw=;
 b=EFbhXQW9DltWk9c7yIP7y5kjuyeKh+QCcx7lXYFwtcHoo2I9OKKFzqCiSvdqIUndZPn485
 VZmDzW2NNzt8BEyVJC04LHKZkoTiHePad5HjuNMxffaX6CASROa/fHSn9aeosksit6Gz50
 LXLDqWsbItdAjFevLMb8FIqYx/NBYkM=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-97-qonoruFjOei-GnxdBwZI4A-1; Thu, 17 Dec 2026 04:43:35 +0000
X-MC-Unique: qonoruFjOei-GnxdBwZI4A-1
X-Mimecast-MFC-AGG-ID: qonoruFjOei-GnxdBwZI4A_1797482613
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-5c335feae45so101267e87.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482613; x=1798087413;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g6DsabmFyHwGGteMbXSI7vdeT9jWju8gmGL0wF/90bw=;
 b=p+9sEQfEjf/CtXQc8z2r8N7LErkMZyoadcNXOA+dMbQyLwBJU9/tVM/JKhYFwJ+MGf
 QIk3+73x2mQ29yG87O/YcIeFq1tilK59tzKhdWYRRwhM6yPJquR0+ONcEcEIkIonDcP7
 9OIcpiet/7BOsceaVofJ0i7OgDM2AkIGscHwWj19ETNjr/aXO17zlWEGD907bPs4kGtT
 q8Wc4gKJGgSanfVuPO2+yv25DfuwYX32L2yweh5tRthtdn+2k8e1Oqa/SLIkS+v6243V
 bB/ZqRM21gGkmto9uY/hz71eDyZz6oK6fQScZm4ULrxkylEccAHhZhLG7XPhGU9xOGcd
 UaWw==
X-Gm-Message-State: AB4q+uHRfDM5P9dVWK4z0QcnD7q8Hdkn0G6Jrpcl3a9tTgwi6miIkidt
 Q7wSdq/MMWo7M4BatqOLkLEPTjxrrj0krqb78+8xbx3O59PdVMcw2rGm8jgFBIUxfgt6ih2s26l
 9YGbRgn8/Z3a0MtQUIVNFbsqFHIH5cK9lBO24pAsJBKHqGnit083JSly4AfJb7/6P9Amg
X-Gm-Gg: AZFdTZf2lUZovhOlOfaCzy5G/KEMZAlRTfFN2ormV03pdC568FBYaBR43sB8JPSjvbu
 RqXZfMXu7CV8f8T4hBkGQ/EpJ4o28qBiP6UqSXzpjU7ISzopUSBX0kPdCdm4JCIT/F34X0eOCZ4
 iVmPIfUlYSiVsbac1aq4gkk4B4ABMrS4xSQVxj5hsyKzLZ8MrhUfEQrEFsW/OcjY+Regy2DyE/J
 NJ17CvzWeNMyxhnakPvsFLdCpIT0yBsy0+C6xym7QT8qiP+JmlA3yPYw0B/0LNaEYCPlrauZXP9
 td6gcitqetUVqhhE/GCdbT8dSXsG32UDZTQ9CGN1k3NgEisxw8K1aUFrX6DB0nkufjlHB2Tjnr2
 qqf+9Kq0sp49NpPRzI+FJkPDXWQkLd8QdM/PCv4+eu1aSpO4leF3Nu1+G0UuSda6yRK1Ph6l57+
 Mcxp0j
X-Received: by 2002:a05:6512:b97:b0:5c3:a441:2ebc with SMTP id
 2adb3069b0e04-5c55ac8495dmr169155e87.25.1797482613296; 
 Wed, 16 Dec 2026 20:43:33 -0800 (PST)
X-Received: by 2002:a05:6512:b97:b0:5c3:a441:2ebc with SMTP id
 2adb3069b0e04-5c55ac8495dmr169150e87.25.1797482612788; 
 Wed, 16 Dec 2026 20:43:32 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:31 -0800 (PST)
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
Subject: [PATCH v19 18/19] drm/nouveau/svm: skip only the migrating svmm's own
 MIGRATE invalidations
Date: Thu, 17 Dec 2026 06:42:07 +0200
Message-ID: <20261217044208.3464597-19-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: leydGEfshGnbzn9jTcahx52cDl1kdnztRrgMtGa1VZA_1797482613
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

Every svmm of a device skips MMU_NOTIFY_MIGRATE invalidations owned by
the device, since the migrating svmm updates its GPU page table itself.
But a process that opens the device twice has two svmms on one mm, and
the one not running the migration keeps its GPU mapping of the source
page, which is freed once the page is migrated. The same goes for every
svmm when a CPU fault migrates a device private page back.

Record the task running a migration (bind, per chunk) in the svmm, and
skip only the invalidations of that migration. Every other svmm, and
every svmm for a CPU fault back, now invalidates, so migrate_to_ram() no
longer invalidates the owning svmm itself, and the svmm stored in a VRAM
page's zone_device_data for it, which went stale once the svmm was
freed, is no longer stored, nor copied to the tails on a split. No
migration holds svmm->mutex across its invalidation, so invalidating
more can't deadlock, and a concurrent migration of the same svmm
overwriting the record only costs extra invalidations; each task clears
only its own record.

Fixes: f8477ce6b592 ("nouveau/svm: use the new migration invalidation")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 21 ++++++++++-----------
 drivers/gpu/drm/nouveau/nouveau_svm.c  | 12 ++++++++----
 drivers/gpu/drm/nouveau/nouveau_svm.h  |  7 ++++++-
 3 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index 218e016475f0..2b92f9f89663 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -283,7 +283,6 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
 	struct nouveau_dmem *dmem = drm->dmem;
 	struct nouveau_fence *fence = NULL;
-	struct nouveau_svmm *svmm;
 	struct page *dpage;
 	vm_fault_t ret = 0;
 	int err, fret = 0;
@@ -367,9 +366,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		args.dst[0] |= MIGRATE_PFN_COMPOUND;
 	dfolio = page_folio(dpage);
 
-	svmm = folio_zone_device_data(sfolio);
-	mutex_lock(&svmm->mutex);
-	nouveau_svmm_invalidate(svmm, args.start, args.end);
+	/* migrate_vma_setup()'s MIGRATE invalidation unmapped it from the GPU */
 	err = nouveau_dmem_map_folio(drm, dfolio, &dma_info);
 	if (!err) {
 		/* Held across copy and fence: nothing is pushed in between */
@@ -383,7 +380,6 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 				       dma_info.size, DMA_BIDIRECTIONAL);
 		}
 	}
-	mutex_unlock(&svmm->mutex);
 	if (err) {
 		kfree(fence);	/* not emitted */
 		/*
@@ -433,7 +429,6 @@ static void nouveau_dmem_folio_split(struct folio *head, struct folio *tail)
 		return;
 	tail->pgmap = head->pgmap;
 	tail->mapping = head->mapping;
-	folio_set_zone_device_data(tail, folio_zone_device_data(head));
 
 	/*
 	 * The split hands out a new independently-freeable folio that will
@@ -891,7 +886,7 @@ nouveau_dmem_init(struct nouveau_drm *drm)
 }
 
 static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
-		struct nouveau_svmm *svmm, unsigned long src,
+		unsigned long src,
 		struct nouveau_dmem_dma_info *dma_info, u64 *pfn)
 {
 	struct device *dev = drm->dev->dev;
@@ -927,7 +922,6 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 			goto out_free_page;
 	}
 
-	dpage->zone_device_data = svmm;
 	*pfn = NVIF_VMM_PFNMAP_V0_V | NVIF_VMM_PFNMAP_V0_VRAM |
 		((paddr >> PAGE_SHIFT) << NVIF_VMM_PFNMAP_V0_ADDR_SHIFT);
 	if (src & MIGRATE_PFN_WRITE)
@@ -957,8 +951,8 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
 	for (i = 0; addr < args->end; ) {
 		struct folio *folio;
 
-		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, svmm,
-				args->src[i], dma_info + nr_dma, pfns + i);
+		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, args->src[i],
+				dma_info + nr_dma, pfns + i);
 		if (!args->dst[i]) {
 			i++;
 			addr += PAGE_SIZE;
@@ -1035,15 +1029,20 @@ nouveau_dmem_migrate_vma(struct nouveau_drm *drm,
 		else
 			args.end = args.start + (max << PAGE_SHIFT);
 
+		/* Again per chunk: a concurrent bind may have cleared it */
+		WRITE_ONCE(svmm->migrating, current);
 		ret = migrate_vma_setup(&args);
-		if (ret)
+		if (ret) {
+			cmpxchg(&svmm->migrating, current, NULL);
 			goto out_free_pfns;
+		}
 
 		if (args.cpages)
 			nouveau_dmem_migrate_chunk(drm, svmm, &args, dma_info,
 						   pfns);
 		args.start = args.end;
 	}
+	cmpxchg(&svmm->migrating, current, NULL);
 
 	ret = 0;
 out_free_pfns:
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.c b/drivers/gpu/drm/nouveau/nouveau_svm.c
index c519c28164fa..870574847ecc 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.c
@@ -236,7 +236,7 @@ nouveau_svmm_join(struct nouveau_svmm *svmm, u64 inst)
 }
 
 /* Invalidate SVMM address-range on GPU. */
-void
+static void
 nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit)
 {
 	if (limit > start) {
@@ -267,11 +267,15 @@ nouveau_svmm_invalidate_range_start(struct mmu_notifier *mn,
 		goto out;
 
 	/*
-	 * Ignore invalidation callbacks for device private pages since
-	 * the invalidation is handled as part of the migration process.
+	 * Ignore the invalidation of a migration this svmm is running itself:
+	 * its GPU page table is updated as part of that migration. Every other
+	 * svmm of the device, and every migration this svmm isn't running
+	 * (another svmm's, a CPU fault back), still invalidates, so no GPU
+	 * page table keeps a page that is migrated away and freed.
 	 */
 	if (update->event == MMU_NOTIFY_MIGRATE &&
-	    update->owner == svmm->vmm->cli->drm->dev)
+	    update->owner == svmm->vmm->cli->drm->dev &&
+	    READ_ONCE(svmm->migrating) == current)
 		goto out;
 
 	if (limit > svmm->unmanaged.start && start < svmm->unmanaged.limit) {
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.h b/drivers/gpu/drm/nouveau/nouveau_svm.h
index 3fd78662f17e..b44ab068be36 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.h
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.h
@@ -15,6 +15,12 @@ struct nouveau_svmm {
 	} unmanaged;
 
 	struct mutex mutex;
+	/*
+	 * Task running a migration for this svmm, see invalidate_range_start.
+	 * Cleared with cmpxchg(): only by the task that set it. Overwritten
+	 * by a concurrent migration, it only costs extra invalidations.
+	 */
+	struct task_struct *migrating;
 };
 
 #if IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM)
@@ -29,7 +35,6 @@ int nouveau_svmm_join(struct nouveau_svmm *, u64 inst);
 void nouveau_svmm_part(struct nouveau_svmm *, u64 inst);
 int nouveau_svmm_bind(struct drm_device *, void *, struct drm_file *);
 
-void nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit);
 u64 *nouveau_pfns_alloc(unsigned long npages);
 void nouveau_pfns_free(u64 *pfns);
 void nouveau_pfns_map(struct nouveau_svmm *svmm, struct mm_struct *mm,
-- 
2.55.0

