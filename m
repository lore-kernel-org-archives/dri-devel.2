Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87C7606A33B
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L62WK+gx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09F4B10E90A;
	Tue,  1 Dec 2026 04:56:31 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54E4C10E56A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100984;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WIch0ldsW5VGLNMuS2KK8Mjf7IqjwsDeFrNavKl7+kk=;
 b=L62WK+gx4rq2UaBSzWfc++aGDd4QaokyE5eN26B3au1spLryWJ2I8vH0/U+VDUML/wpfft
 GLrBH2C878QoAi6ZZi4jET/dwNWJLLJzw+4Ykz2gGofIOXQzncR4PS8ri6ZYOixFwJAfNZ
 LRg7QlsMlsM/ufh9GLcbyI3ZD1ngO7g=
X-MC-Rep: binary re single
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-375-JED61KW6MPGViYGGfsjpPA-1; Tue, 1 Dec 2026 04:56:21 +0000
X-MC-Unique: JED61KW6MPGViYGGfsjpPA-1
X-Mimecast-MFC-AGG-ID: JED61KW6MPGViYGGfsjpPA_1796100979
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-3ab36a71c66so39927801fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:56:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100979; x=1796705779;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WIch0ldsW5VGLNMuS2KK8Mjf7IqjwsDeFrNavKl7+kk=;
 b=YNs4xAV+s+oBQxsmAmiPLVAyhrJ3aG0FF8BdNTNCVgLZy3GQAeUBYFvMg9GMiIoK/8
 ForV5gSf1qkbmEkzhibDAUpjbuPfYHjQO8o7djOnp/xmbtlpSJ8fFnmKEoQd5A8VV41j
 9pLEymI0+Mwj11Dg1VnOVGut3tyDq/CZ7WOm0Jbim2VaqfhLu3img1hL3GwLz/ZRKUmI
 QO+3APL1f+oXkBIEfKiFMnkTbiFgy4CQybwOsN+kzU/HuG7ln2Vl4p7ddWJuqWbkApx6
 WHifeGTm1Pfw/cdBo3joT+QeYQdynrTs5ApMEK7F/c0s7Ip+g38t2kp9unWPsYJDesKq
 ipAA==
X-Gm-Message-State: APuU4Z+Tb1CyzGXx/MR5Tum9zPZZ9RMP/hBaK2vwxcHu02za458X1pMl
 6ltwu3qPuG7EE2QGZ49C2xpILgh0vVnFmrGvBaEWGDKopZGxS00ErapjF9ns8OFj/2yDOfggazk
 tpYe/vhCSvHB49gbQZhQlO+Xn3p2vu+BSnUDTrynk/p3vyUbIoD+d7Ya55n+IHhLc9rNu
X-Gm-Gg: AZFdTZf3ulEWaUrSWRAA4rpD/GqXMetqYwONLnwL8gsC5i2MqL/x7tWgsDepCeexCCR
 YMhi9PfZAGpNzGLYdOlLtryS7azHHn6yMdkLQmYcsiEdg8h4cYUaaOPjNaHE39X1b+/wwiWLHKk
 DMkV8oudV8qh1qMjv0KoucPWXvU86quW5S/VCXwG34lBwUW0E/yN7OMd/07mehJllNg4Tq4A3J2
 VGBB9F3pZWlUmVMT3CaSEybZYeDMCNThBIR+/s4KpVS8gH2zbtey+QVSt3RWGDcWlA78ZkrRpEF
 a88A11t/mWuKmTk1Jnux28RU+a2i1S0WVV3UBHqFsXImhC46a2qkd3GnSuae6M7+U5cJkw1Odau
 50PNj6MPKFkuWKIYqbSLSh6/yiMG4wHFYU99CVUbnc1TTFLrk9vgDgIF0GS16ZNJJybwRIQ==
X-Received: by 2002:ac2:4bd2:0:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c1bc7bda01mr12413926e87.12.1796100979288; 
 Mon, 30 Nov 2026 20:56:19 -0800 (PST)
X-Received: by 2002:ac2:4bd2:0:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c1bc7bda01mr12413917e87.12.1796100978817; 
 Mon, 30 Nov 2026 20:56:18 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:56:17 -0800 (PST)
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
Subject: [PATCH v18 10/14] lib/test_hmm: add a new testcase for the migrate on
 fault
Date: Tue,  1 Dec 2026 06:55:27 +0200
Message-ID: <20261201045531.3622535-11-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: HNZztNSOORQfYfOXhWsUvDWhQ6KTckGpzfzmYlK8R40_1796100979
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

Enhance the hmm test driver (lib/test_hmm) with a migrate on fault
case: a single hmm_range_fault() walk with HMM_PFN_REQ_FAULT |
HMM_PFN_REQ_MIGRATE faults in and collects the range, which is then
migrated to device private memory and mapped into the dmirror page
table. The selftest leaves the first two pages unwritten, so page 0
has to be faulted in and page 1 maps the zero page.

If mmu_interval_read_retry() trips after migrate_vma_pages(), the
dmirror mapping is skipped and the -EBUSY retry re-walks. Normally the
trip comes from an unmap or zap: the migration ptes are gone,
migrate_vma_finalize() releases the destination pages and the retry
migrates again. Pages committed to device memory without a dmirror
mapping (e.g. after a huge zero pmd split in migrate_vma_insert_page())
are still consistent: that path drops the dmirror page table entries of
the range, which our own MIGRATE invalidation doesn't clear, so no entry
an earlier read stored can point at a freed source page, and a real
device would map them on its next fault. The selftest doesn't hit that
case: the unwritten pages share a pmd with written ones, so there is no
huge zero pmd.

The verification read faults such pages in, as dmirror_read() does. For
that, dmirror_do_fault() now maps the backing page of the device's own
device private pages, as __dmirror_migrate_map_locked() does. It used to
store the device private page itself, which has no memory behind it, so
dmirror_do_read() and dmirror_do_write() would access a pfn without RAM.
Like the rest of the dmirror page table handling this relies on the
dmirror's own invalidations, which skip this device's MIGRATE
invalidations, so a concurrent CPU fault migrating the page back, or a
second dmirror of the range, can leave a stale entry, as
HMM_DMIRROR_MIGRATE_TO_SYS already can; the selftests do neither.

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
 lib/test_hmm.c                         | 215 +++++++++++++++++++++++--
 lib/test_hmm_uapi.h                    |  21 +--
 tools/testing/selftests/mm/hmm-tests.c |  73 +++++++++
 3 files changed, 289 insertions(+), 20 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 63226caea5da..7b07f595273f 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -36,6 +36,7 @@
 #define DMIRROR_RANGE_FAULT_TIMEOUT	1000
 #define DEVMEM_CHUNK_SIZE		(256 * 1024 * 1024U)
 #define DEVMEM_CHUNKS_RESERVE		16
+#define PFNS_ARRAY_SIZE			64
 
 /*
  * For device_private pages, dpage is just a dummy struct page
@@ -290,6 +291,23 @@ static int dmirror_do_fault(struct dmirror *dmirror, struct hmm_range *range)
 		page = hmm_pfn_to_page(*pfns);
 		WARN_ON(!page);
 
+		/*
+		 * Device private pages are backed by system pages: map those.
+		 * Like the rest of the dmirror page table handling, this relies
+		 * on the dmirror's own invalidations, and MIGRATE invalidations
+		 * of this device are skipped. A CPU fault migrating the page
+		 * back concurrently, or a second dmirror of the same range, can
+		 * therefore leave a stale entry, as HMM_DMIRROR_MIGRATE_TO_SYS
+		 * already can. The selftests do neither.
+		 */
+		if (is_device_private_page(page)) {
+			struct folio *folio = page_folio(page);
+			struct page *rpage = BACKING_PAGE(folio_page(folio, 0));
+
+			page = folio_page(page_folio(rpage),
+					  folio_page_idx(folio, page));
+		}
+
 		entry = page;
 		if (*pfns & HMM_PFN_WRITE)
 			entry = xa_tag_pointer(entry, DPT_XA_TAG_WRITE);
@@ -355,15 +373,29 @@ static int dmirror_range_fault(struct dmirror *dmirror,
 	struct mm_struct *mm = dmirror->notifier.mm;
 	unsigned long timeout =
 		jiffies + msecs_to_jiffies(HMM_RANGE_DEFAULT_TIMEOUT);
+	bool migrate = range->default_flags & HMM_PFN_REQ_MIGRATE;
 	int ret;
 
 	while (true) {
-		if (time_after(jiffies, timeout)) {
+		/*
+		 * A migrating call returns below after one walk; its caller,
+		 * do_fault_and_migrate(), has its own retry loop and timeout.
+		 */
+		if (!migrate && time_after(jiffies, timeout)) {
 			ret = -EBUSY;
 			goto out;
 		}
 
 		range->notifier_seq = mmu_interval_read_begin(range->notifier);
+
+		/*
+		 * mmap lock held for whole migrate on fault operation. A
+		 * migrating call isn't retried here: the caller aborts the
+		 * partial migration first.
+		 */
+		if (migrate)
+			return hmm_range_fault(range);
+
 		mmap_read_lock(mm);
 		ret = hmm_range_fault(range);
 		mmap_read_unlock(mm);
@@ -994,8 +1026,12 @@ static int dmirror_atomic_map(unsigned long addr, struct page *page,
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
@@ -1005,9 +1041,6 @@ static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
 	const unsigned long start_pfn = start >> PAGE_SHIFT;
 	const unsigned long end_pfn = end >> PAGE_SHIFT;
 
-	/* Map the migrated pages into the device's page tables. */
-	mutex_lock(&dmirror->mutex);
-
 	for (pfn = start_pfn; pfn < end_pfn; pfn++, src++, dst++) {
 		struct page *dpage;
 		void *entry;
@@ -1036,17 +1069,27 @@ static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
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
@@ -1379,6 +1422,154 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	return ret;
 }
 
+static int do_fault_and_migrate(struct dmirror *dmirror, struct hmm_range *range)
+{
+	struct migrate_vma *migrate = range->migrate;
+	unsigned long timeout =
+		jiffies + msecs_to_jiffies(HMM_RANGE_DEFAULT_TIMEOUT);
+	int ret;
+
+	do {
+		mmap_read_lock(dmirror->notifier.mm);
+
+		/* Fault-in pages for migration */
+		ret = dmirror_range_fault(dmirror, range);
+		/*
+		 * Set this up even on error: hmm_range_fault() may have collected
+		 * part of the range before failing.
+		 */
+		migrate_hmm_range_setup(range);
+		if (ret) {
+			/*
+			 * dst[] entries are empty, so this marks every collected
+			 * migration as failed. finalize then restores the source
+			 * mappings and drops the associated locks/references.
+			 */
+			migrate_vma_pages(migrate);
+			migrate_vma_finalize(migrate);
+			goto unlock;
+		}
+
+		pr_debug("Migrating from sys mem to device mem\n");
+
+		dmirror_migrate_alloc_and_copy(migrate, dmirror);
+		migrate_vma_pages(migrate);
+
+		mutex_lock(&dmirror->mutex);
+		if (mmu_interval_read_retry(&dmirror->notifier,
+					    range->notifier_seq)) {
+			/*
+			 * The migration may already be committed, and our own
+			 * MIGRATE invalidation didn't clear the dmirror page
+			 * table: drop entries an earlier read left pointing at
+			 * the source pages that finalize may free.
+			 */
+			dmirror_do_update(dmirror, range->start, range->end);
+			ret = -EBUSY;
+		} else {
+			ret = __dmirror_migrate_map_locked(migrate, dmirror);
+		}
+		mutex_unlock(&dmirror->mutex);
+
+		migrate_vma_finalize(migrate);
+unlock:
+		mmap_read_unlock(dmirror->notifier.mm);
+	} while (ret == -EBUSY && !time_after(jiffies, timeout));
+
+	return ret;
+}
+
+static int dmirror_fault_and_migrate_to_device(struct dmirror *dmirror,
+					       struct hmm_dmirror_cmd *cmd)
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
+	range.dev_private_owner = dmirror->mdevice;
+	range.notifier = &dmirror->notifier;
+
+	for (next = start; next < end; next = range.end) {
+		range.start = next;
+		range.end = min(end, next + (PFNS_ARRAY_SIZE << PAGE_SHIFT));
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
+		 */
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
@@ -1647,6 +1838,10 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 		ret = dmirror_migrate_to_device(dmirror, &cmd);
 		break;
 
+	case HMM_DMIRROR_MIGRATE_ON_FAULT_TO_DEV:
+		ret = dmirror_fault_and_migrate_to_device(dmirror, &cmd);
+		break;
+
 	case HMM_DMIRROR_MIGRATE_TO_SYS:
 		ret = dmirror_migrate_to_system(dmirror, &cmd);
 		break;
diff --git a/lib/test_hmm_uapi.h b/lib/test_hmm_uapi.h
index ea9b0ec404fb..67d267a3b999 100644
--- a/lib/test_hmm_uapi.h
+++ b/lib/test_hmm_uapi.h
@@ -29,16 +29,17 @@ struct hmm_dmirror_cmd {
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
 
 #define HMM_DMIRROR_FLAG_FAIL_ALLOC	(1ULL << 0)
 
diff --git a/tools/testing/selftests/mm/hmm-tests.c b/tools/testing/selftests/mm/hmm-tests.c
index e5f273ca84c1..1d7a51bb55cd 100644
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
@@ -937,6 +944,72 @@ TEST_F(hmm, migrate)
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
+	 * zero: page 0 stays pte_none so that hmm_range_fault() has to fault
+	 * it in, page 1 is mapped to the zero page.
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
 /*
  * Migrate private file memory to device private memory.
  */
-- 
2.55.0

