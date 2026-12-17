Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59478606A326
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HP8X/iRx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B210C10FDF5;
	Thu, 17 Dec 2026 04:43:34 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA82610FB76
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482603;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lxhZId24PFepW2rYHrNEhDWxV4gPS8IUwQxCrEqwwSQ=;
 b=HP8X/iRxn7EhxzD6vOyBCD/O4znj22MCl4n2OK9wCWuXIECUJGAmuOhSEwtA0wSA5FTX43
 6nW8eErBN2Qg7/iHbyibAwW9wTlf6FaSrqWkJ9TK73C1IuyFdRbRaqNKi8rpZpXfkZIfdX
 wD8Tf+wqryMWy+/y1mCZj7cC2L29F1c=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-402-kpu8o-8pPF-UEd7RDjDuzQ-1; Thu, 17 Dec 2026 04:43:19 +0000
X-MC-Unique: kpu8o-8pPF-UEd7RDjDuzQ-1
X-Mimecast-MFC-AGG-ID: kpu8o-8pPF-UEd7RDjDuzQ_1797482598
Received: by mail-lj1-f198.google.com with SMTP id
 38308e7fff4ca-3ad907ca4b3so1640181fa.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482598; x=1798087398;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lxhZId24PFepW2rYHrNEhDWxV4gPS8IUwQxCrEqwwSQ=;
 b=sT6U9nuLI4ub3zol8XPP458Uqnh8T2Czsg8oNTrvj4a5YGEGiStHumkY5pYHi37g6t
 LZf2zLJ60+YvKt68ZSXvyK6MPCe+e+K23w+wI40Ttfc9wh2Uu1J3mXBMvOnuwCFXcBp4
 znDpMYJeadPos2+/kHumbY/sT/VXP41hfOmYFvZivL3vanW+Q3cJTVQdWaLwq8Y8y0BY
 uORdtoFgZsR4NXpr9AC9ZKRDYgtYwswtVWgz+gJ0zlADSIReIT8OQXd5dPdk45RAyxCp
 80au+Xeuw1/QrrUU2Oa6h9TeNpycju++vrp2lXC5hgyk1CQMX+L7qABUorZq2ciZ/iKJ
 /INw==
X-Gm-Message-State: AB4q+uGRnf3QTJKNI0yaI0qU7hSPbe5lituI2c3u6Y5Uqi64p3Q6sg58
 WRQfCqnFTIeT3t3l9jBB/iNXq8LWz1SJXbnvAVsVsVqS7hEAgUeJ7UdRuVoJzOF+fXgQjF5zk/o
 /fdW6bnE5jxEb/4DpfEsLDv8Qga5QoZ1wvaFCZzBP7FkXylk9roz4nSZUd79k0VNokhXnTHOfFz
 zD+Gc=
X-Gm-Gg: AZFdTZdcvVqhZZsuTxJTR3WGQDODbavh2oo37lb2tQ+LtlA2DadL+BJc7SiY07BvJxX
 7z5+kwcy+np2In8jsgKwqkrUUrh9hB2A2KvcwWvgoXHj7jr5nEb7CQe58336mMLBxI0mR/y68Ci
 67barStn3yG6VyggmMDNUC6QvYHFfsRh0Ucsco0LNluWlEI2pDsLC76rGR78T6zMxalVAo46lRf
 Hfq4UFHWP5VQcRIRjrkCqw/dKZtIPvUTJINFhMAenEYIchY2/njtCjMsyzamojXSdcqk7nB/KG6
 ZqEjWpsKNnbNQyx2X7LZO7NzbMrctsRlDkq6oczovwYNvf/gptQPz6wcbv5YIPwH14uXVBKli+G
 4U1PfUJciGoDYia/0Ai9heuffDnKrhQI5DuouUQj3Gp7dkn1kaxlOWOMBk+gQIviB0revTZpCC2
 i9UQ1T
X-Received: by 2002:a05:6512:3a94:b0:5c5:1042:f2eb with SMTP id
 2adb3069b0e04-5c55aed0f12mr169217e87.38.1797482597956; 
 Wed, 16 Dec 2026 20:43:17 -0800 (PST)
X-Received: by 2002:a05:6512:3a94:b0:5c5:1042:f2eb with SMTP id
 2adb3069b0e04-5c55aed0f12mr169198e87.38.1797482597339; 
 Wed, 16 Dec 2026 20:43:17 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:16 -0800 (PST)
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
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Marco Pagani <marpagan@redhat.com>
Subject: [PATCH v19 13/19] lib/test_hmm: add a new testcase for the migrate on
 fault
Date: Thu, 17 Dec 2026 06:42:02 +0200
Message-ID: <20261217044208.3464597-14-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hiOVYvCTO6uQWAJFLI1N4UU-sf2PPe8HU-GcoAje0D8_1797482598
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

Enhance the hmm test driver (lib/test_hmm) with a migrate on fault
case: a single hmm_range_fault() walk with HMM_PFN_REQ_FAULT |
HMM_PFN_REQ_MIGRATE faults in and collects the range, which is then
migrated to device private memory and mapped into the dmirror page
table. The selftest leaves the first two pages unwritten: page 0 (none)
and page 1 (the zero page) are collected as holes, without faulting.

A second ioctl, HMM_DMIRROR_MIGRATE_ON_FAULT_WRITE_TO_DEV, asks for
write as well. With it a selftest migrates a buffer whose pages are all
shared copy-on-write with a child after fork(), so each needs a write
fault first: the faults run in one pass, and a single call migrates the
whole buffer, which the snapshot confirms. Another alternates private
pages with shared ones and, as a device would, faults again until it can
write every page: no page reaches the device read-only, and every call
makes progress.

If mmu_interval_read_retry() trips after migrate_vma_pages(), the
dmirror mapping is skipped and the -EBUSY retry re-walks. Normally the
trip comes from an unmap or zap: the migration ptes are gone,
migrate_vma_finalize() releases the destination pages and the retry
migrates again. Pages committed to device memory without a dmirror
mapping (e.g. after a huge zero pmd split in migrate_vma_insert_page())
are still consistent: the range is cleared from the dmirror page table
before the copy, as our own MIGRATE invalidation is skipped, so no entry
an earlier read stored can point at a freed source page, nor can a write
through one be lost to the copy, and a real device would map them on its
next fault. The selftest doesn't hit that case: the unwritten pages
share a pmd with written ones, so there is no huge zero pmd.

The verification read faults such pages in, as dmirror_read() does.
do_fault_and_migrate() records itself as running the migration, so its
own MIGRATE invalidation is skipped (see "lib/test_hmm: skip only a
dmirror's own MIGRATE invalidations"). A fault its walk runs may meet a
page another dmirror of the device moved to device memory meanwhile: its
migrate_to_ram() would then run in the same task, and its invalidation
be skipped as well. So the device keeps a list of its migrating
dmirrors, and dmirror_devmem_fault() doesn't migrate while the task runs
one of them: the walk then reports the page as the device's own.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Co-developed-by: Marco Pagani <marpagan@redhat.com>
Signed-off-by: Marco Pagani <marpagan@redhat.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c                         | 250 ++++++++++++++++++++++--
 lib/test_hmm_uapi.h                    |  22 ++-
 tools/testing/selftests/mm/hmm-tests.c | 259 +++++++++++++++++++++++++
 3 files changed, 509 insertions(+), 22 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 914dc212f53e..c25fc6ded0c0 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -36,6 +36,7 @@
 #define DMIRROR_RANGE_FAULT_TIMEOUT	1000
 #define DEVMEM_CHUNK_SIZE		(256 * 1024 * 1024U)
 #define DEVMEM_CHUNKS_RESERVE		16
+#define PFNS_ARRAY_SIZE			64
 
 /*
  * For device_private pages, dpage is just a dummy struct page
@@ -95,6 +96,8 @@ struct dmirror {
 	__u64			flags;
 	/* Task running a migration for this dmirror, see invalidate */
 	struct task_struct		*migrating;
+	/* On the device's migrating list while it is (see dmirror_devmem_fault()) */
+	struct list_head		migrating_node;
 	/* One ioctl at a time: none runs during a migration of this dmirror */
 	struct mutex			ioctl_mutex;
 };
@@ -125,6 +128,7 @@ struct dmirror_device {
 	unsigned long		cfree;
 	struct page		*free_pages;
 	struct folio		*free_folios;
+	struct list_head	migrating;	/* dmirrors migrating now */
 	spinlock_t		lock;		/* protects the above */
 };
 
@@ -338,6 +342,40 @@ static void dmirror_do_update(struct dmirror *dmirror, unsigned long start,
 		xa_erase(&dmirror->pt, pfn);
 }
 
+/* Whether this task runs a migration for a dmirror of the device */
+static bool dmirror_device_migrating(struct dmirror_device *mdevice)
+{
+	struct dmirror *dmirror;
+	bool ret = false;
+
+	spin_lock(&mdevice->lock);
+	list_for_each_entry(dmirror, &mdevice->migrating, migrating_node) {
+		if (READ_ONCE(dmirror->migrating) == current) {
+			ret = true;
+			break;
+		}
+	}
+	spin_unlock(&mdevice->lock);
+	return ret;
+}
+
+/* Mark the migration this task runs for the dmirror (see the invalidate) */
+static void dmirror_migrate_begin(struct dmirror *dmirror)
+{
+	WRITE_ONCE(dmirror->migrating, current);
+	spin_lock(&dmirror->mdevice->lock);
+	list_add(&dmirror->migrating_node, &dmirror->mdevice->migrating);
+	spin_unlock(&dmirror->mdevice->lock);
+}
+
+static void dmirror_migrate_end(struct dmirror *dmirror)
+{
+	spin_lock(&dmirror->mdevice->lock);
+	list_del(&dmirror->migrating_node);
+	spin_unlock(&dmirror->mdevice->lock);
+	WRITE_ONCE(dmirror->migrating, NULL);
+}
+
 static bool dmirror_interval_invalidate(struct mmu_interval_notifier *mni,
 				const struct mmu_notifier_range *range,
 				unsigned long cur_seq)
@@ -1017,8 +1055,12 @@ static int dmirror_atomic_map(unsigned long addr, struct page *page,
 	return 0;
 }
 
-static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
-					    struct dmirror *dmirror)
+/*
+ * Map the migrated pages into the device's page table. Caller must hold
+ * dmirror->mutex.
+ */
+static int __dmirror_migrate_map_locked(struct migrate_vma *args,
+					struct dmirror *dmirror)
 {
 	unsigned long start = args->start;
 	unsigned long end = args->end;
@@ -1028,9 +1070,6 @@ static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
 	const unsigned long start_pfn = start >> PAGE_SHIFT;
 	const unsigned long end_pfn = end >> PAGE_SHIFT;
 
-	/* Map the migrated pages into the device's page tables. */
-	mutex_lock(&dmirror->mutex);
-
 	for (pfn = start_pfn; pfn < end_pfn; pfn++, src++, dst++) {
 		struct page *dpage;
 		void *entry;
@@ -1059,17 +1098,27 @@ static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
 			if (*dst & MIGRATE_PFN_WRITE)
 				entry = xa_tag_pointer(entry, DPT_XA_TAG_WRITE);
 			entry = xa_store(&dmirror->pt, pfn + i, entry, GFP_ATOMIC);
-			if (xa_is_err(entry)) {
-				mutex_unlock(&dmirror->mutex);
+			if (xa_is_err(entry))
 				return xa_err(entry);
-			}
 		}
 	}
 
-	mutex_unlock(&dmirror->mutex);
 	return 0;
 }
 
+static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
+					    struct dmirror *dmirror)
+{
+	int ret;
+
+	/* Map the migrated pages into the device's page tables. */
+	mutex_lock(&dmirror->mutex);
+	ret = __dmirror_migrate_map_locked(args, dmirror);
+	mutex_unlock(&dmirror->mutex);
+
+	return ret;
+}
+
 static int dmirror_exclusive(struct dmirror *dmirror,
 			     struct hmm_dmirror_cmd *cmd)
 {
@@ -1342,7 +1391,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 
 	ret = 0;
 	mmap_read_lock(mm);
-	WRITE_ONCE(dmirror->migrating, current);
+	dmirror_migrate_begin(dmirror);
 	for (addr = start; addr < end; addr = next) {
 		vma = vma_lookup(mm, addr);
 		if (!vma || !(vma->vm_flags & VM_READ)) {
@@ -1371,7 +1420,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 		dmirror_migrate_finalize_and_map(&args, dmirror);
 		migrate_vma_finalize(&args);
 	}
-	WRITE_ONCE(dmirror->migrating, NULL);
+	dmirror_migrate_end(dmirror);
 	mmap_read_unlock(mm);
 	mmput(mm);
 
@@ -1395,7 +1444,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	goto free_mem;
 
 out:
-	WRITE_ONCE(dmirror->migrating, NULL);
+	dmirror_migrate_end(dmirror);
 	mmap_read_unlock(mm);
 	mmput(mm);
 free_mem:
@@ -1404,6 +1453,164 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	return ret;
 }
 
+static int do_fault_and_migrate(struct dmirror *dmirror, struct hmm_range *range)
+{
+	struct migrate_vma *migrate = range->migrate;
+	unsigned long timeout =
+		jiffies + msecs_to_jiffies(HMM_RANGE_DEFAULT_TIMEOUT);
+	int ret;
+
+	dmirror_migrate_begin(dmirror);
+	do {
+		range->notifier_seq = mmu_interval_read_begin(range->notifier);
+		/* Held for the whole migration, from the walk to finalize */
+		mmap_read_lock(dmirror->notifier.mm);
+
+		/* Fault-in pages for migration */
+		ret = hmm_range_fault(range);
+		if (ret)	/* nothing stays collected on error */
+			goto unlock;
+		migrate_hmm_range_setup(range);
+
+		/*
+		 * Our own MIGRATE invalidation is skipped: clear the range from
+		 * the page table before the copy, so that no write through it
+		 * is lost to the copy and no entry is left at a source page.
+		 */
+		mutex_lock(&dmirror->mutex);
+		dmirror_do_update(dmirror, range->start, range->end);
+		mutex_unlock(&dmirror->mutex);
+
+		pr_debug("Migrating from sys mem to device mem\n");
+
+		dmirror_migrate_alloc_and_copy(migrate, dmirror);
+		migrate_vma_pages(migrate);
+
+		mutex_lock(&dmirror->mutex);
+		if (mmu_interval_read_retry(&dmirror->notifier,
+					    range->notifier_seq))
+			ret = -EBUSY;
+		else
+			ret = __dmirror_migrate_map_locked(migrate, dmirror);
+		mutex_unlock(&dmirror->mutex);
+
+		migrate_vma_finalize(migrate);
+unlock:
+		mmap_read_unlock(dmirror->notifier.mm);
+	} while (ret == -EBUSY && !time_after(jiffies, timeout));
+	dmirror_migrate_end(dmirror);
+
+	return ret;
+}
+
+static int dmirror_fault_and_migrate_to_device(struct dmirror *dmirror,
+					       struct hmm_dmirror_cmd *cmd,
+					       bool write)
+{
+	unsigned long start, size, end, next;
+	unsigned long *src_pfns, *dst_pfns;
+	struct migrate_vma migrate = { 0 };
+	struct hmm_range range = { 0 };
+	struct dmirror_bounce bounce;
+	int ret = 0;
+
+	/* Whole range */
+	start = cmd->addr;
+	size = cmd->npages << PAGE_SHIFT;
+	end = start + size;
+	if (end < start)
+		return -EINVAL;
+
+	if (!mmget_not_zero(dmirror->notifier.mm)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	src_pfns = kvzalloc_objs(*src_pfns, PFNS_ARRAY_SIZE,
+				 GFP_KERNEL | __GFP_NOFAIL);
+	dst_pfns = kvzalloc_objs(*dst_pfns, PFNS_ARRAY_SIZE,
+				 GFP_KERNEL | __GFP_NOFAIL);
+
+	migrate.pgmap_owner = dmirror->mdevice;
+	migrate.src = src_pfns;
+	migrate.dst = dst_pfns;
+	migrate.flags = MIGRATE_VMA_SELECT_SYSTEM;
+
+	range.migrate = &migrate;
+	range.hmm_pfns = src_pfns;
+	range.pfn_flags_mask = 0;
+	range.default_flags = HMM_PFN_REQ_FAULT | HMM_PFN_REQ_MIGRATE;
+	if (write)
+		range.default_flags |= HMM_PFN_REQ_WRITE;
+	range.dev_private_owner = dmirror->mdevice;
+	range.notifier = &dmirror->notifier;
+
+	/*
+	 * A walk faults ahead within one pte table, before collecting in it
+	 * (hmm_migrate_fault_ahead()): keep each call within one pmd, so that
+	 * it migrates its whole range. A range must lie in one vma, else
+	 * -ERANGE.
+	 */
+	for (next = start; next < end; next = range.end) {
+		range.start = next;
+		range.end = next + min_t(unsigned long,
+					 pte_table_clamped_end(next, end) - next,
+					 PFNS_ARRAY_SIZE << PAGE_SHIFT);
+
+		pr_debug("Fault and migrate range start:%#lx end:%#lx\n",
+			 range.start, range.end);
+
+		ret = do_fault_and_migrate(dmirror, &range);
+		if (ret)
+			goto out_mmput;
+	}
+
+	/*
+	 * Return the migrated data for verification.
+	 * Only for pages in device zone
+	 */
+	ret = dmirror_bounce_init(&bounce, start, size);
+	if (ret)
+		goto out_mmput;
+
+	next = start;
+	while (1) {
+		mutex_lock(&dmirror->mutex);
+		ret = dmirror_do_read(dmirror, next, end, &bounce);
+		mutex_unlock(&dmirror->mutex);
+		if (ret != -ENOENT)
+			break;
+
+		/*
+		 * Committed to device memory but not mapped after a read_retry
+		 * trip in do_fault_and_migrate(): fault it in, as a device would.
+		 * Repeated invalidations could keep the range unmapped: a fatal
+		 * signal ends the read.
+		 */
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			break;
+		}
+		next = start + (bounce.cpages << PAGE_SHIFT);
+		ret = dmirror_fault(dmirror, next, end, false);
+		if (ret)
+			break;
+	}
+	if (ret == 0 &&
+	    copy_to_user(u64_to_user_ptr(cmd->ptr), bounce.ptr, bounce.size))
+		ret = -EFAULT;
+
+	cmd->cpages = bounce.cpages;
+	dmirror_bounce_fini(&bounce);
+
+out_mmput:
+	kvfree(src_pfns);
+	kvfree(dst_pfns);
+	mmput(dmirror->notifier.mm);
+out:
+	return ret;
+}
+
 static void dmirror_mkentry(struct dmirror *dmirror, struct hmm_range *range,
 			    unsigned char *perm, unsigned long entry)
 {
@@ -1673,6 +1880,14 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 		ret = dmirror_migrate_to_device(dmirror, &cmd);
 		break;
 
+	case HMM_DMIRROR_MIGRATE_ON_FAULT_TO_DEV:
+		ret = dmirror_fault_and_migrate_to_device(dmirror, &cmd, false);
+		break;
+
+	case HMM_DMIRROR_MIGRATE_ON_FAULT_WRITE_TO_DEV:
+		ret = dmirror_fault_and_migrate_to_device(dmirror, &cmd, true);
+		break;
+
 	case HMM_DMIRROR_MIGRATE_TO_SYS:
 		ret = dmirror_migrate_to_system(dmirror, &cmd);
 		break;
@@ -1795,6 +2010,16 @@ static vm_fault_t dmirror_devmem_fault(struct vm_fault *vmf)
 	rpage = folio_zone_device_data(page_folio(vmf->page));
 	dmirror = rpage->zone_device_data;
 
+	/*
+	 * A fault run by this task's own migrating walk (the page moved to
+	 * device memory meanwhile, e.g. by another dmirror of the device):
+	 * don't migrate it, its invalidation would be skipped as this task's
+	 * own (see dmirror_interval_invalidate()). The walk then reports the
+	 * page as the device's own.
+	 */
+	if (dmirror_device_migrating(dmirror->mdevice))
+		return 0;
+
 	/* FIXME demonstrate how we can adjust migrate range */
 	order = folio_order(page_folio(vmf->page));
 	nr = 1 << order;
@@ -1913,6 +2138,7 @@ static int dmirror_device_init(struct dmirror_device *mdevice, int id)
 	dev = MKDEV(MAJOR(dmirror_dev), id);
 	mutex_init(&mdevice->devmem_lock);
 	spin_lock_init(&mdevice->lock);
+	INIT_LIST_HEAD(&mdevice->migrating);
 
 	cdev_init(&mdevice->cdevice, &dmirror_fops);
 	mdevice->cdevice.owner = THIS_MODULE;
diff --git a/lib/test_hmm_uapi.h b/lib/test_hmm_uapi.h
index ea9b0ec404fb..bd9fe0361285 100644
--- a/lib/test_hmm_uapi.h
+++ b/lib/test_hmm_uapi.h
@@ -29,16 +29,18 @@ struct hmm_dmirror_cmd {
 };
 
 /* Expose the address space of the calling process through hmm device file */
-#define HMM_DMIRROR_READ		_IOWR('H', 0x00, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_WRITE		_IOWR('H', 0x01, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_MIGRATE_TO_DEV	_IOWR('H', 0x02, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_MIGRATE_TO_SYS	_IOWR('H', 0x03, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_SNAPSHOT		_IOWR('H', 0x04, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_EXCLUSIVE		_IOWR('H', 0x05, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_CHECK_EXCLUSIVE	_IOWR('H', 0x06, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_RELEASE		_IOWR('H', 0x07, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_FLAGS		_IOWR('H', 0x08, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_READ_UNLOCKED	_IOWR('H', 0x09, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_READ			_IOWR('H', 0x00, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_WRITE			_IOWR('H', 0x01, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_MIGRATE_TO_DEV		_IOWR('H', 0x02, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_MIGRATE_TO_SYS		_IOWR('H', 0x03, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_SNAPSHOT			_IOWR('H', 0x04, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_EXCLUSIVE			_IOWR('H', 0x05, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_CHECK_EXCLUSIVE		_IOWR('H', 0x06, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_RELEASE			_IOWR('H', 0x07, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_FLAGS			_IOWR('H', 0x08, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_READ_UNLOCKED		_IOWR('H', 0x09, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_MIGRATE_ON_FAULT_TO_DEV	_IOWR('H', 0x0a, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_MIGRATE_ON_FAULT_WRITE_TO_DEV _IOWR('H', 0x0b, struct hmm_dmirror_cmd)
 
 #define HMM_DMIRROR_FLAG_FAIL_ALLOC	(1ULL << 0)
 
diff --git a/tools/testing/selftests/mm/hmm-tests.c b/tools/testing/selftests/mm/hmm-tests.c
index 6f2b1950376e..4615557247be 100644
--- a/tools/testing/selftests/mm/hmm-tests.c
+++ b/tools/testing/selftests/mm/hmm-tests.c
@@ -333,6 +333,13 @@ static int hmm_migrate_sys_to_dev(int fd,
 	return hmm_dmirror_cmd(fd, HMM_DMIRROR_MIGRATE_TO_DEV, buffer, npages);
 }
 
+static int hmm_migrate_on_fault_sys_to_dev(int fd,
+					   struct hmm_buffer *buffer,
+					   unsigned long npages)
+{
+	return hmm_dmirror_cmd(fd, HMM_DMIRROR_MIGRATE_ON_FAULT_TO_DEV, buffer, npages);
+}
+
 static int hmm_migrate_dev_to_sys(int fd,
 				   struct hmm_buffer *buffer,
 				   unsigned long npages)
@@ -937,6 +944,258 @@ TEST_F(hmm, migrate)
 	hmm_buffer_free(buffer);
 }
 
+
+/*
+ * Fault and migrate anonymous memory to device private memory.
+ */
+TEST_F(hmm, migrate_on_fault)
+{
+	struct hmm_buffer *buffer;
+	unsigned long npages;
+	unsigned long size;
+	unsigned long i;
+	unsigned char *m;
+	unsigned char prot;
+	int *ptr;
+	int ret;
+	int val;
+
+	npages = ALIGN(HMM_BUFFER_SIZE, self->page_size) >> self->page_shift;
+	ASSERT_NE(npages, 0);
+	size = npages << self->page_shift;
+
+	buffer = hmm_buffer_alloc(size, size,
+				  PROT_READ | PROT_WRITE,
+				  MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	ASSERT_NE(buffer, NULL);
+
+	/* No THP, which would populate the first two pages too */
+	ret = madvise(buffer->ptr, size, MADV_NOHUGEPAGE);
+	ASSERT_EQ(ret, 0);
+
+	/*
+	 * Initialize buffer in system memory but leave the first two pages
+	 * zero: page 0 stays pte_none and page 1 is mapped to the zero page.
+	 * Both are collected as holes and filled with device memory, without
+	 * being faulted in first.
+	 */
+	i = 2 * self->page_size / sizeof(*ptr);
+	for (ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = i;
+
+	val = *(int *)(buffer->ptr + self->page_size);
+	ASSERT_EQ(val, 0);
+
+	/* Fault and migrate memory to device. */
+	ret = hmm_migrate_on_fault_sys_to_dev(self->fd, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+
+	/* Check what the device read. */
+	for (i = 0, ptr = buffer->mirror; i < 2 * self->page_size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], 0);
+	for (; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], i);
+
+	/* Check the pages were migrated to this device, not just read. */
+	ret = hmm_dmirror_cmd(self->fd, HMM_DMIRROR_SNAPSHOT, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	prot = hmm_is_coherent_type(variant->device_number) ?
+	       HMM_DMIRROR_PROT_DEV_COHERENT_LOCAL :
+	       HMM_DMIRROR_PROT_DEV_PRIVATE_LOCAL;
+	m = buffer->mirror;
+	for (i = 0; i < npages; ++i)
+		ASSERT_EQ(m[i] & 0xF0, prot);
+
+	hmm_buffer_free(buffer);
+}
+
+/*
+ * Fault for write and migrate anonymous memory that is shared copy-on-write
+ * with a child after fork(): every page needs a write fault first. The faults
+ * run in one pass, so a single call migrates the whole buffer.
+ */
+TEST_F(hmm, migrate_on_fault_cow)
+{
+	struct hmm_buffer *buffer;
+	unsigned long npages;
+	unsigned long size;
+	unsigned long i;
+	unsigned char *m;
+	unsigned char prot;
+	int pipefd[2];
+	char c = 0;
+	pid_t pid;
+	int *ptr;
+	int ret;
+
+	npages = ALIGN(HMM_BUFFER_SIZE, self->page_size) >> self->page_shift;
+	ASSERT_NE(npages, 0);
+	size = npages << self->page_shift;
+
+	buffer = hmm_buffer_alloc(size, size,
+				  PROT_READ | PROT_WRITE,
+				  MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	ASSERT_NE(buffer, NULL);
+
+	/* Keep the copy-on-write sharing per pte */
+	ret = madvise(buffer->ptr, size, MADV_NOHUGEPAGE);
+	ASSERT_EQ(ret, 0);
+
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = i;
+
+	ASSERT_EQ(pipe(pipefd), 0);
+	pid = fork();
+	ASSERT_NE(pid, -1);
+	if (pid == 0) {
+		/* EOF, not a hang, if the parent fails before writing */
+		close(pipefd[1]);
+		/* Nor keep the device open after the parent's teardown */
+		close(self->fd);
+		/* Keep the pages shared until the parent has migrated them */
+		if (read(pipefd[0], &c, 1) != 1)
+			_exit(1);
+		/* The child still has its own copy */
+		for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+			if (ptr[i] != i)
+				_exit(2);
+		_exit(0);
+	}
+
+	close(pipefd[0]);
+
+	/* One call breaks the sharing of every page and migrates it */
+	ret = hmm_dmirror_cmd(self->fd, HMM_DMIRROR_MIGRATE_ON_FAULT_WRITE_TO_DEV,
+			      buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+
+	/* Check what the device read. */
+	for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], i);
+
+	/* All of it was migrated to this device, none mapped in place. */
+	ret = hmm_dmirror_cmd(self->fd, HMM_DMIRROR_SNAPSHOT, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	prot = hmm_is_coherent_type(variant->device_number) ?
+	       HMM_DMIRROR_PROT_DEV_COHERENT_LOCAL :
+	       HMM_DMIRROR_PROT_DEV_PRIVATE_LOCAL;
+	m = buffer->mirror;
+	for (i = 0; i < npages; ++i)
+		ASSERT_EQ(m[i] & 0xF0, prot);
+
+	ASSERT_EQ(write(pipefd[1], &c, 1), 1);
+	ASSERT_EQ(waitpid(pid, &ret, 0), pid);
+	ASSERT_EQ(WIFEXITED(ret), 1);
+	ASSERT_EQ(WEXITSTATUS(ret), 0);
+
+	close(pipefd[1]);
+	hmm_buffer_free(buffer);
+}
+
+/*
+ * Fault for write and migrate pages alternating between private ones and ones
+ * shared copy-on-write with a child. As a device would, fault again until it
+ * can write every page: a write migration never moves a page to the device
+ * read-only, which would take the child's page along, and every call makes
+ * progress. A walk faults the shared pages of a pte table before collecting
+ * anything in it; one past collected entries, in an earlier pte table, takes
+ * another call.
+ */
+TEST_F(hmm, migrate_on_fault_cow_mixed)
+{
+	struct hmm_buffer *buffer;
+	unsigned long npages = 8;
+	unsigned long calls;
+	unsigned long nwrite;
+	unsigned long size;
+	unsigned long i;
+	unsigned char *m;
+	unsigned char prot;
+	int pipefd[2];
+	char c = 0;
+	pid_t pid;
+	int *ptr;
+	int ret;
+
+	size = npages << self->page_shift;
+
+	buffer = hmm_buffer_alloc(size, size,
+				  PROT_READ | PROT_WRITE,
+				  MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	ASSERT_NE(buffer, NULL);
+
+	/* Keep the copy-on-write sharing per pte */
+	ret = madvise(buffer->ptr, size, MADV_NOHUGEPAGE);
+	ASSERT_EQ(ret, 0);
+
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = i;
+
+	ASSERT_EQ(pipe(pipefd), 0);
+	pid = fork();
+	ASSERT_NE(pid, -1);
+	if (pid == 0) {
+		close(pipefd[1]);	/* see migrate_on_fault_cow */
+		close(self->fd);
+		if (read(pipefd[0], &c, 1) != 1)
+			_exit(1);
+		/* The child still has its own copy */
+		for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+			if (ptr[i] != i)
+				_exit(2);
+		_exit(0);
+	}
+
+	close(pipefd[0]);
+
+	/* The parent's even pages are private again, the odd ones stay shared */
+	for (i = 0; i < npages; i += 2) {
+		ptr = (int *)((char *)buffer->ptr + (i << self->page_shift));
+		*ptr = (i << self->page_shift) / sizeof(*ptr);
+	}
+
+	prot = hmm_is_coherent_type(variant->device_number) ?
+	       HMM_DMIRROR_PROT_DEV_COHERENT_LOCAL :
+	       HMM_DMIRROR_PROT_DEV_PRIVATE_LOCAL;
+
+	for (calls = 0, nwrite = 0; nwrite < npages && calls < npages; calls++) {
+		ret = hmm_dmirror_cmd(self->fd,
+				      HMM_DMIRROR_MIGRATE_ON_FAULT_WRITE_TO_DEV,
+				      buffer, npages);
+		ASSERT_EQ(ret, 0);
+		for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+			ASSERT_EQ(ptr[i], i);
+
+		ret = hmm_dmirror_cmd(self->fd, HMM_DMIRROR_SNAPSHOT, buffer,
+				      npages);
+		ASSERT_EQ(ret, 0);
+		for (i = 0, nwrite = 0, m = buffer->mirror; i < npages; ++i) {
+			if (m[i] & HMM_DMIRROR_PROT_WRITE)
+				nwrite++;
+			else
+				/* Not writable: then not on the device either */
+				ASSERT_NE(m[i] & 0xF0, prot);
+		}
+	}
+	ASSERT_EQ(nwrite, npages);
+
+	/* All of it ended up on this device */
+	for (i = 0, m = buffer->mirror; i < npages; ++i)
+		ASSERT_EQ(m[i] & 0xF0, prot);
+
+	ASSERT_EQ(write(pipefd[1], &c, 1), 1);
+	ASSERT_EQ(waitpid(pid, &ret, 0), pid);
+	ASSERT_EQ(WIFEXITED(ret), 1);
+	ASSERT_EQ(WEXITSTATUS(ret), 0);
+
+	close(pipefd[1]);
+	hmm_buffer_free(buffer);
+}
+
 /*
  * A second open of the device is a second mirror. After reading device
  * private pages migrated by the first one, it must not keep their backing
-- 
2.55.0

