Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B600606A324
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GXhluc6a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E35310EF5D;
	Thu, 17 Dec 2026 04:42:59 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C554110ECBF
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482567;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NWEVMNlgjtb1VeJxZO+HejsfddsjN6N7OETSxHIJVt8=;
 b=GXhluc6aB8xdyZn+yHGXYTTY4al0+1h0cSndmwYbTnvYmtBwnw2O4QhadnpU57mtrE7+3/
 b6wtqQv8YIUFty2gUlOWnxS76pSTDEw6DEtoTsIJ5djgjSd3PxaLtdFGnPGNPHCJQfTLkp
 UYZY1fqhS6b93Qazdu8/CsZBJH4W/mI=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-47-jCwy6vdhN_uIE7U4ZEFA4Q-1; Thu, 17 Dec 2026 04:42:45 +0000
X-MC-Unique: jCwy6vdhN_uIE7U4ZEFA4Q-1
X-Mimecast-MFC-AGG-ID: jCwy6vdhN_uIE7U4ZEFA4Q_1797482563
Received: by mail-lj1-f198.google.com with SMTP id
 38308e7fff4ca-3b026ac45b5so1082911fa.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:42:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482563; x=1798087363;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NWEVMNlgjtb1VeJxZO+HejsfddsjN6N7OETSxHIJVt8=;
 b=YUL19gMbI5Gt5IAf3yjZUYaJezFDPl4YGZH+t3vaYp3aYGvzA14Dquy3+2j5wrVzqU
 mfpSw8eruIRqCOO8ROPn/qlIFtd00TuGE2TlVTbmyoowzMmtzuGPdPo/Bb8ocmL32KO1
 9cTOvxmwqYN8LCZNmq5spAXKEcAd2tLGsIXfqzLpR5fMdlfDqej4q8gc3PitRgJ+9pal
 suDQQ/zdz8IiECVTAL/kzVSwMXSdJ3VTskIR4sQGgkbzZw4/IO9QybuVvq/pf70ghSfo
 FhHZrE8lfsDG/VW8rSLHM+DnTKHG7RolKa1VOBmNQKG3VKh2IopYKyVFGvsxnldIMUed
 1DGQ==
X-Gm-Message-State: AB4q+uGeX2EyV02kTt4vUXQ1607t96FyvXd/1dLrRcbuzuZ0QQ7fuQly
 LW/KdGirZfWMieyMSjIrwuV/WQBFPQUIifsS55NquupM2GQuecXbiSthEXXLfYYmmWG3wflBcy1
 SXDZxKeqKEmiXCdOHDnzo9PkpkUzhX7scKLSxGIu5LWdm5jOooiJ14RLqUUChksF5Pdo+
X-Gm-Gg: AZFdTZfU9OOlJIUoJz6pxAqUL9ErcdR3iZVAzRWk4HfsjoK7Q2nmeaApg48TNvjlwk6
 K7LQ5rrFGqQNNtcj68SbGPfyzOgIqKxGyX5NhsKDc8ZUzLNtHnogLx++q7ZBvKkhCJSWR7ML+Lg
 eVByzl4VxkAduEpurBDpLsVlyYiS/cBPn6dh87Zi0VOuSZe3th2QrxQ39KaQi9Ji8m6GIcE4hF8
 QWxHzty8VV30zYEoqtxc6vZBG0+JGSZeY3tmYLbsovvl4n5FtHjkuhf0fzjJos592RzbbrpPA7w
 RIEFcHP3RLG6k0n9oIKSng5bQ6OCPtI0RcjSG6dmTC75Gd3/4l9+FnnsxfbV7lGs6wnpUVYUFq4
 JAhiejEcfKwnq50fW9jcx5uBCnvgZSkoWbzz7p6AchAq5vXr3Y3U6ZA+p179hSZ02HTFBcwtRwJ
 MZVrol
X-Received: by 2002:a05:6512:3f28:b0:5c0:165:16c3 with SMTP id
 2adb3069b0e04-5c55af2c135mr151511e87.64.1797482563295; 
 Wed, 16 Dec 2026 20:42:43 -0800 (PST)
X-Received: by 2002:a05:6512:3f28:b0:5c0:165:16c3 with SMTP id
 2adb3069b0e04-5c55af2c135mr151496e87.64.1797482562759; 
 Wed, 16 Dec 2026 20:42:42 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:42:41 -0800 (PST)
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
Subject: [PATCH v19 03/19] mm/hmm: preparations for HMM to participate in
 migration
Date: Thu, 17 Dec 2026 06:41:52 +0200
Message-ID: <20261217044208.3464597-4-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: O28vZrPKy_kTRszz3sVpdup8DO5DI03OmgTOeNRs2LY_1797482563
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

For migration after hmm_range_fault(), the vma the pagewalk already
resolves is saved for later use. The mmap lock has to be held for the
whole migration so that the vma stays stable, so lock drop is refused
while migrating. Some struct hmm_vma_walk fields are renamed, as more
*locked fields are added later.

When migrating, the walk fires the mmu notifier at each walk start, as
migrate_vma_collect() does before its walk. A walk that faults starts
again, and arms again over what is left; the patch adding collection
faults what a pte table needs in one pass, so that is once per pte
table. Arming only at the first collectable entry would need an unwind
and a second walk, as collection runs under the page table lock. The
walk doesn't wait for another migration's entries, and ends with -EINTR
on a fatal signal pending after a fault. It can't drop the mmap lock for
a retry, so a fault that made no progress (e.g. a declined
migrate_to_ram()) ends the call with -EBUSY, and the caller retries.
Only migrate_vma_setup() walks vmas without VM_READ, as it always did.
Faulting is refused together with a fault page, which do_swap_page()
holds locked. The vma restrictions match migrate_vma_setup(); shadow
stack vmas are refused too, so no device gets a writable copy of one,
and a migration that faults for write fails with -EPERM on a read-only
vma before anything is collected.

When migrating, requests come only from range->default_flags
(pfn_flags_mask must be 0), so range->hmm_pfns carry nothing on input
and are cleared at the start of hmm_range_fault(): collected entries
(HMM_PFN_VALID | HMM_PFN_MIGRATE) can then be told apart reliably. Flags
such as HMM_PFN_DMA_MAPPED are therefore not preserved across a
migrating call, which is intended, as the pages are being replaced.

Migration stays stubbed off until a later patch: hmm_select_migrate()
returns MIGRATE_VMA_SELECT_NONE. enum migrate_vma_direction becomes
migrate_vma_info and gets MIGRATE_VMA_SELECT_NONE. The helpers
hmm_select_migrate(), hmm_migrate_fault_page(), hmm_fill_migrate_vma()
and hmm_range_fault_mm() live in migrate.h next to struct migrate_vma,
with stubs for !CONFIG_MIGRATION.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 include/linux/hmm.h     |   7 +-
 include/linux/migrate.h |  77 +++++++++++-
 lib/test_hmm.c          |   2 +-
 mm/hmm.c                | 268 ++++++++++++++++++++++++++++++++++++----
 4 files changed, 327 insertions(+), 27 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 0ff4b4a69282..add273be64b7 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -43,11 +43,14 @@ struct migrate_vma;
  * On input:
  * 0                   - Return the current state of the page, do not fault it.
  * HMM_PFN_REQ_FAULT   - The output must have HMM_PFN_VALID or hmm_range_fault()
- *                       will fail
+ *                       will fail, except when migrating, which is best
+ *                       effort (see HMM_PFN_REQ_MIGRATE)
  * HMM_PFN_REQ_WRITE   - The output must have HMM_PFN_WRITE or hmm_range_fault()
  *                       will fail. Must be combined with HMM_PFN_REQ_FAULT.
  * HMM_PFN_REQ_MIGRATE - For default_flags only, request to migrate the range,
- *                       according to hmm_range.migrate.flags
+ *                       according to hmm_range.migrate.flags. Collection,
+ *                       and faulting with it, is best effort, see
+ *                       hmm_range_fault().
  */
 enum hmm_pfn_flags {
 	/* Output fields and flags */
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index b778f8bba5a3..3bc7315f9eb8 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -5,6 +5,7 @@
 #include <linux/mm.h>
 #include <linux/hmm.h>
 #include <linux/mempolicy.h>
+#include <linux/mmu_notifier.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
 
@@ -108,6 +109,41 @@ static inline void softleaf_entry_wait_on_locked(softleaf_t entry, spinlock_t *p
 	spin_unlock(ptl);
 }
 
+enum migrate_vma_info {
+	MIGRATE_VMA_SELECT_NONE = 0,
+	/* No migration, so nothing is selected */
+	MIGRATE_VMA_SELECT_SYSTEM = MIGRATE_VMA_SELECT_NONE,
+	MIGRATE_VMA_SELECT_COMPOUND = MIGRATE_VMA_SELECT_NONE,
+};
+
+static inline enum migrate_vma_info hmm_select_migrate(struct hmm_range *range)
+{
+	return MIGRATE_VMA_SELECT_NONE;
+}
+
+static inline void *hmm_migrate_pgmap_owner(struct hmm_range *range)
+{
+	return NULL;
+}
+
+static inline struct page *hmm_migrate_fault_page(struct hmm_range *range)
+{
+	return NULL;
+}
+
+static inline void hmm_fill_migrate_vma(struct hmm_range *range,
+					struct vm_area_struct *vma,
+					unsigned long start,
+					unsigned long end)
+{
+}
+
+#ifdef CONFIG_MMU_NOTIFIER
+static inline struct mm_struct *hmm_range_fault_mm(struct hmm_range *range)
+{
+	return range->notifier->mm;
+}
+#endif
 #endif /* CONFIG_MIGRATION */
 
 #ifdef CONFIG_NUMA_BALANCING
@@ -152,7 +188,8 @@ static inline unsigned long migrate_pfn(unsigned long pfn)
 	return (pfn << MIGRATE_PFN_SHIFT) | MIGRATE_PFN_VALID;
 }
 
-enum migrate_vma_direction {
+enum migrate_vma_info {
+	MIGRATE_VMA_SELECT_NONE = 0,
 	MIGRATE_VMA_SELECT_SYSTEM = 1 << 0,
 	MIGRATE_VMA_SELECT_DEVICE_PRIVATE = 1 << 1,
 	MIGRATE_VMA_SELECT_DEVICE_COHERENT = 1 << 2,
@@ -194,6 +231,44 @@ struct migrate_vma {
 	struct page		*fault_page;
 };
 
+/*
+ * Helpers for the migration path of hmm_range_fault() in mm/hmm.c. They live
+ * here next to struct migrate_vma, which they use, and the !CONFIG_MIGRATION
+ * stubs above let mm/hmm.c build without #ifdefs.
+ */
+/* Migration collection in hmm_range_fault() is enabled later in the series */
+static inline enum migrate_vma_info hmm_select_migrate(struct hmm_range *range)
+{
+	return MIGRATE_VMA_SELECT_NONE;
+}
+
+static inline void *hmm_migrate_pgmap_owner(struct hmm_range *range)
+{
+	return range->migrate->pgmap_owner;
+}
+
+static inline struct page *hmm_migrate_fault_page(struct hmm_range *range)
+{
+	return range->migrate->fault_page;
+}
+
+#ifdef CONFIG_MMU_NOTIFIER
+static inline struct mm_struct *hmm_range_fault_mm(struct hmm_range *range)
+{
+	return range->notifier ? range->notifier->mm : range->migrate->vma->vm_mm;
+}
+#endif
+
+static inline void hmm_fill_migrate_vma(struct hmm_range *range,
+					struct vm_area_struct *vma,
+					unsigned long start,
+					unsigned long end)
+{
+	range->migrate->vma   = vma;
+	range->migrate->start = start;
+	range->migrate->end   = end;
+}
+
 int migrate_vma_setup(struct migrate_vma *args);
 void migrate_vma_pages(struct migrate_vma *migrate);
 void migrate_vma_finalize(struct migrate_vma *migrate);
diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index a09a766b15b0..63226caea5da 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -145,7 +145,7 @@ static bool dmirror_is_private_zone(struct dmirror_device *mdevice)
 		HMM_DMIRROR_MEMORY_DEVICE_PRIVATE);
 }
 
-static enum migrate_vma_direction
+static enum migrate_vma_info
 dmirror_select_device(struct dmirror *dmirror)
 {
 	return (dmirror->mdevice->zone_device_type ==
diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c..0fd6c972e979 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -21,6 +21,7 @@
 #include <linux/pagemap.h>
 #include <linux/leafops.h>
 #include <linux/hugetlb.h>
+#include <linux/migrate.h>
 #include <linux/memremap.h>
 #include <linux/sched/mm.h>
 #include <linux/jump_label.h>
@@ -32,11 +33,18 @@
 #include "internal.h"
 
 struct hmm_vma_walk {
-	struct hmm_range	*range;
-	bool			*locked;
-	unsigned long		last;
-	unsigned long		end;
-	unsigned int		required_fault;
+	struct mmu_notifier_range	mmu_range;
+	/* Set once mmu_range is armed with mmu_notifier_invalidate_range_start() */
+	bool				mmu_armed;
+	struct vm_area_struct		*vma;
+	struct hmm_range		*range;
+	/* End of the range armed for migration, set when the vma is captured */
+	unsigned long			end;
+	unsigned long			last;
+	/* fault and lock drop related fields */
+	bool				*mmlocked;
+	unsigned long			fault_end;
+	unsigned int			required_fault;
 };
 
 /*
@@ -95,7 +103,7 @@ static int hmm_record_fault(unsigned long addr, unsigned long end,
 
 	WARN_ON_ONCE(!required_fault);
 	hmm_vma_walk->last = addr;
-	hmm_vma_walk->end = end;
+	hmm_vma_walk->fault_end = end;
 	hmm_vma_walk->required_fault = required_fault;
 	return HMM_FAULT_PENDING;
 }
@@ -176,7 +184,7 @@ static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 	required_fault =
 		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0);
 	if (!walk->vma) {
-		if (required_fault)
+		if (required_fault || hmm_select_migrate(range))
 			return -EFAULT;
 		return hmm_pfns_fill(addr, end, range, HMM_PFN_ERROR);
 	}
@@ -296,6 +304,13 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 			goto fault;
 
 		if (softleaf_is_migration(entry)) {
+			/*
+			 * Someone else's migration. When migrating, don't wait
+			 * for it: we may hold collected folios it waits for.
+			 * Leave the entry uncollected (best effort).
+			 */
+			if (hmm_select_migrate(range))
+				goto out;
 			pte_unmap(ptep);
 			hmm_vma_walk->last = addr;
 			migration_entry_wait(walk->mm, pmdp, addr);
@@ -401,6 +416,107 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 }
 #endif  /* CONFIG_ARCH_HAS_PMD_SOFTLEAVES */
 
+static int hmm_vma_capture_migrate_range(unsigned long start,
+					 unsigned long end,
+					 struct mm_walk *walk)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct vm_area_struct *vma = walk->vma;
+
+	if (!hmm_select_migrate(range))
+		return 0;
+
+	if (!hmm_vma_walk->vma) {
+		/*
+		 * Only vmas migrate_vma_setup() handles: mm backed, not
+		 * hugetlb or DAX. Shadow stacks are refused too, so that no
+		 * device gets a writable copy of one.
+		 */
+		if (!vma_is_mm_backed(vma) || vma_is_hugetlb(vma) ||
+		    vma_is_dax(vma) ||
+		    vma_test_single_mask(vma, VMA_SHADOW_STACK))
+			return -EINVAL;
+		/*
+		 * A write that faults fails on a read-only vma. Decide it here,
+		 * before anything is collected, rather than per fault.
+		 */
+		if ((range->default_flags & HMM_PFN_REQ_FAULT) &&
+		    (range->default_flags & HMM_PFN_REQ_WRITE) &&
+		    !(vma->vm_flags & VM_WRITE))
+			return -EPERM;
+		/*
+		 * migrate_vma covers the whole range and indexes src[] from
+		 * range->start, so a single vma must cover the whole range.
+		 */
+		if (vma->vm_start > range->start ||
+		    vma->vm_end < range->end)
+			return -ERANGE;
+		hmm_vma_walk->vma = vma;
+		hmm_vma_walk->end = end;
+	}
+
+	/*
+	 * Nothing is collected in a shared vma (no anonymous folio, no hole):
+	 * no invalidation is needed. Its page tables are still walked as for
+	 * a migration.
+	 */
+	if (vma->vm_flags & VM_SHARED)
+		return 0;
+
+	/*
+	 * The invalidation is closed before faulting, see
+	 * hmm_range_fault_locked(), so (re)open it for each walk. Only over
+	 * what is still to be walked: an earlier walk handled the range below
+	 * start, and its entries are not changed again. A walk that ends in a
+	 * fault has collected nothing; the invalidation can't be opened at the
+	 * first collection instead, which runs under the page table lock.
+	 * Each reopening costs other secondary MMUs a callback over what is
+	 * left. Only faults restart a walk: migrate_vma_setup() doesn't fault
+	 * and opens it once over any range. A faulting call reopens it at most
+	 * once per pte table that needs faults (faulted ahead), so drivers keep
+	 * such calls within one pmd (see Documentation/mm/hmm.rst). A walk that
+	 * then faults opened it in vain: it can't tell before locking its first
+	 * pte table. Opening it per pmd would cost a call per pmd instead.
+	 * The caller's own notifier skips it without mmu_interval_set_seq()
+	 * (see hmm_range_fault()).
+	 */
+	if (!hmm_vma_walk->mmu_armed) {
+		mmu_notifier_range_init_owner(&hmm_vma_walk->mmu_range, MMU_NOTIFY_MIGRATE, 0,
+					      walk->vma->vm_mm, start,
+					      hmm_vma_walk->end, range->dev_private_owner);
+		mmu_notifier_invalidate_range_start(&hmm_vma_walk->mmu_range);
+		hmm_vma_walk->mmu_armed = true;
+	}
+
+	return 0;
+}
+
+static void hmm_vma_migrate_disarm(struct hmm_vma_walk *hmm_vma_walk)
+{
+	if (hmm_vma_walk->mmu_armed) {
+		mmu_notifier_invalidate_range_end(&hmm_vma_walk->mmu_range);
+		hmm_vma_walk->mmu_armed = false;
+	}
+}
+
+static void hmm_vma_post_range_fault(struct hmm_vma_walk *hmm_vma_walk)
+{
+	struct hmm_range *range = hmm_vma_walk->range;
+
+	/*
+	 * The migrate_vma path has the following initialized. For the fault
+	 * path fill them in for migrate_hmm_range_setup(). After an error
+	 * nothing is collected, and the caller doesn't set up (see
+	 * hmm_range_fault()).
+	 */
+	if (hmm_select_migrate(range) && range->notifier)
+		hmm_fill_migrate_vma(range,
+				     hmm_vma_walk->vma,
+				     range->start, range->end);
+	hmm_vma_migrate_disarm(hmm_vma_walk);
+}
+
 static int hmm_vma_walk_pmd(pmd_t *pmdp,
 			    unsigned long start,
 			    unsigned long end,
@@ -421,7 +537,9 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 		return hmm_vma_walk_hole(start, end, -1, walk);
 
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
-		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
+		/* Someone else's migration: when migrating, don't wait (see pte level) */
+		if (!hmm_select_migrate(range) &&
+		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
 			hmm_vma_walk->last = addr;
 			pmd_migration_entry_wait(walk->mm, pmdp);
 			return -EBUSY;
@@ -595,10 +713,16 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	struct hmm_range *range = hmm_vma_walk->range;
 	struct vm_area_struct *vma = walk->vma;
+	/*
+	 * migrate_vma_setup() (no notifier) moves pages regardless of VM_READ,
+	 * as it always did; hmm_range_fault() callers get readable vmas only.
+	 */
+	bool migrate_only = hmm_select_migrate(range) && !range->notifier &&
+			    !(range->default_flags & HMM_PFN_REQ_FAULT);
 
 	if (!(vma->vm_flags & (VM_IO | VM_PFNMAP)) &&
-	    vma->vm_flags & VM_READ)
-		return 0;
+	    (vma->vm_flags & VM_READ || migrate_only))
+		return hmm_vma_capture_migrate_range(start, end, walk);
 
 	/*
 	 * vma ranges that don't have struct page backing them or map I/O
@@ -608,10 +732,13 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	 * allow write access either. HMM does not support architectures that
 	 * allow write without read.
 	 *
-	 * If a fault is requested for an unsupported range then it is a hard
-	 * failure.
+	 * If a fault or migration is requested for an unsupported range then
+	 * it is a hard failure: -EFAULT, as without migration. Other vmas
+	 * migration can't handle get -EINVAL, and migrate_vma_setup() refuses
+	 * these ones up front with -EINVAL too.
 	 */
-	if (hmm_range_need_fault(hmm_vma_walk,
+	if (hmm_select_migrate(range) ||
+	    hmm_range_need_fault(hmm_vma_walk,
 				 range->hmm_pfns +
 					 ((start - range->start) >> PAGE_SHIFT),
 				 (end - start) >> PAGE_SHIFT, 0))
@@ -647,12 +774,12 @@ static int hmm_do_fault(struct mm_struct *mm,
 			struct hmm_vma_walk *hmm_vma_walk)
 {
 	unsigned long addr = hmm_vma_walk->last;
-	unsigned long end = hmm_vma_walk->end;
+	unsigned long end = hmm_vma_walk->fault_end;
 	unsigned int required_fault = hmm_vma_walk->required_fault;
 	unsigned int fault_flags = FAULT_FLAG_REMOTE;
 	struct vm_area_struct *vma;
 
-	if (hmm_vma_walk->locked)
+	if (hmm_vma_walk->mmlocked)
 		fault_flags |= FAULT_FLAG_ALLOW_RETRY | FAULT_FLAG_KILLABLE;
 
 	vma = vma_lookup(mm, addr);
@@ -671,8 +798,8 @@ static int hmm_do_fault(struct mm_struct *mm,
 		ret = handle_mm_fault(vma, addr, fault_flags, NULL);
 
 		if (ret & (VM_FAULT_COMPLETED | VM_FAULT_RETRY)) {
-			if (hmm_vma_walk->locked)    /* needed by sparse */
-				*hmm_vma_walk->locked = false;
+			if (hmm_vma_walk->mmlocked)    /* needed by sparse */
+				*hmm_vma_walk->mmlocked = false;
 			else
 				WARN_ON_ONCE(1);    /* broken fault handler */
 			return HMM_FAULT_UNLOCKED;
@@ -695,19 +822,63 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 {
 	struct hmm_vma_walk hmm_vma_walk = {
 		.range = range,
-		.locked = locked,
+		.mmlocked = locked,
 		.last = range->start,
 	};
-	struct mm_struct *mm = range->notifier->mm;
+	/*
+	 *  Could be serving a device fault or come from migrate
+	 *  entry point. For the former we have not resolved the vma
+	 *  yet, and the latter we don't have a notifier (but have a vma).
+	 *
+	 */
+	unsigned long prev_fault = ULONG_MAX;
+	struct mm_struct *mm;
 	int ret;
 
+	/* Checked once here, so the migration helpers can rely on it */
+	if ((range->default_flags & HMM_PFN_REQ_MIGRATE) &&
+	    WARN_ON_ONCE(!range->migrate))
+		return -EINVAL;
+	/*
+	 * From migrate_to_ram() the fault page is locked by do_swap_page():
+	 * don't start faults under it.
+	 */
+	if ((range->default_flags & HMM_PFN_REQ_MIGRATE) &&
+	    (range->default_flags & HMM_PFN_REQ_FAULT) &&
+	    hmm_migrate_fault_page(range))
+		return -EINVAL;
+	mm = hmm_range_fault_mm(range);
+
+	/* Migration is incompatible with mmap lock drop */
+	if (locked && hmm_select_migrate(range))
+		return -EINVAL;
+
 	mmap_assert_locked(mm);
 
+	/*
+	 * Migration takes its requests only from default_flags, so the input
+	 * pfns carry nothing. Clear them before the walk, so that collected
+	 * entries can be told apart reliably during it and on rollback. A
+	 * migrating call doesn't resume a previous one: the caller must
+	 * finish the previous attempt with migrate_vma_pages() and
+	 * migrate_vma_finalize() before calling again.
+	 */
+	if (hmm_select_migrate(range)) {
+		WARN_ON_ONCE(range->pfn_flags_mask);
+		WARN_ON_ONCE(range->dev_private_owner !=
+			     hmm_migrate_pgmap_owner(range));
+		memset(range->hmm_pfns, 0,
+		       ((range->end - range->start) >> PAGE_SHIFT) *
+		       sizeof(*range->hmm_pfns));
+	}
+
 	do {
 		/* If range is no longer valid force retry. */
-		if (mmu_interval_check_retry(range->notifier,
-					     range->notifier_seq))
-			return -EBUSY;
+		if (range->notifier && mmu_interval_check_retry(range->notifier,
+								range->notifier_seq)) {
+			ret =  -EBUSY;
+			break;
+		}
 		ret = walk_page_range(mm, hmm_vma_walk.last, range->end,
 				      &hmm_walk_ops, &hmm_vma_walk);
 		/*
@@ -719,12 +890,40 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * now-present entries.
 		 */
 		if (ret == HMM_FAULT_PENDING) {
+			/*
+			 * Don't hold the migrate invalidation across a
+			 * possibly sleeping fault; the next walk reopens it.
+			 * A migrating walk faults only while it holds no
+			 * collected folios. It can't drop the mmap lock, so a
+			 * fault that doesn't start past the previous one, which
+			 * made no progress, ends the call with -EBUSY: the
+			 * caller retries, after dropping the lock.
+			 */
+			if (hmm_select_migrate(range)) {
+				if (prev_fault != ULONG_MAX &&
+				    hmm_vma_walk.last <= prev_fault) {
+					ret = -EBUSY;
+					break;
+				}
+				prev_fault = hmm_vma_walk.last;
+			}
+			hmm_vma_migrate_disarm(&hmm_vma_walk);
 			ret = hmm_do_fault(mm, &hmm_vma_walk);
 			if (ret == HMM_FAULT_UNLOCKED) {
 				if (fatal_signal_pending(current))
 					return -EINTR;
 				return -EBUSY;
 			}
+			/*
+			 * A migrating walk's fault that made no progress ends
+			 * the call above; a fatal signal also ends a long run
+			 * of faults that do.
+			 */
+			if (ret == -EBUSY && hmm_select_migrate(range) &&
+			    fatal_signal_pending(current)) {
+				ret = -EINTR;
+				break;
+			}
 		}
 		/*
 		 * When -EBUSY is returned the loop restarts with
@@ -733,6 +932,8 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * output, and all >= are still at their input values.
 		 */
 	} while (ret == -EBUSY);
+
+	hmm_vma_post_range_fault(&hmm_vma_walk);
 	return ret;
 }
 
@@ -748,9 +949,30 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
  * -EPERM:	Invalid permission (e.g., asking for write and range is read
  *		only).
  * -EBUSY:	The range has been invalidated and the caller needs to wait for
- *		the invalidation to finish.
+ *		the invalidation to finish. When migrating, also when a fault
+ *		made no progress: the caller retries.
  * -EFAULT:     A page was requested to be valid and could not be made valid
  *              ie it has no backing VMA or it is illegal to access
+ * -ERANGE:     When migrating, the range is not covered by a single VMA
+ *              (a range starting in a hole gets -EFAULT instead).
+ * -EINTR:      When migrating, a fatal signal is pending after a fault.
+ *
+ * When migrating (HMM_PFN_REQ_MIGRATE), collection and faulting are best
+ * effort: the call can succeed with entries left without HMM_PFN_VALID, even
+ * with HMM_PFN_REQ_FAULT, so callers check each entry.
+ *
+ * With @range->notifier, the caller's invalidate callback must skip the
+ * MMU_NOTIFY_MIGRATE invalidation of a migration that this notifier itself
+ * drives (not just one with the same owner) without calling
+ * mmu_interval_set_seq(), or the call fails with -EBUSY; any other
+ * invalidation is handled as usual. The sequence then doesn't advance for
+ * this migration until migrate_vma_pages() returns, so no other user of
+ * the notifier may run meanwhile, or the migration uses a notifier of its
+ * own (see Documentation/mm/hmm.rst).
+ *
+ * On any error, including -EBUSY, nothing stays collected, so the caller
+ * doesn't call migrate_hmm_range_setup(). A migrating call clears
+ * range->hmm_pfns before the walk and does not resume a previous attempt.
  *
  * This is similar to get_user_pages(), except that it can read the page tables
  * without mutating them (ie causing faults).
-- 
2.55.0

