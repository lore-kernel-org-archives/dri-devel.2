Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B22606A333
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E+fjQFVG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC35310E71B;
	Tue,  1 Dec 2026 04:56:10 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F01810E6FE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100964;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RYnj4fg9rzSyGm+Exf6K+DcGYgqI0u1oUfHsn0OgwYs=;
 b=E+fjQFVGyrJT3I2wComE5Z4EomAxEiBkg68UzJnPVZKP5wVGvnNhyI/gSuTJ7037UuEokc
 Igr7N0hE6sFxIp4O72sdE8PYxbHYD92kYEbZSeTw77KFpflzwU61q1qz6QEQOwF8Io3HAI
 tzgaSRiBykrVQNu84iRz15IF1rVlza8=
X-MC-Rep: binary re single
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-250-pVFeoT2UMMGYKDkcFDMvaQ-1; Tue, 1 Dec 2026 04:56:01 +0000
X-MC-Unique: pVFeoT2UMMGYKDkcFDMvaQ-1
X-Mimecast-MFC-AGG-ID: pVFeoT2UMMGYKDkcFDMvaQ_1796100960
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-3ab442d8d13so8426531fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:56:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100959; x=1796705759;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RYnj4fg9rzSyGm+Exf6K+DcGYgqI0u1oUfHsn0OgwYs=;
 b=Kvtf13jvWkPvMuuHjgKCjnLXysjG8c0M/gk1VnTQ/zkd9yl8lYuroqvYrYrn6DRwsH
 VWpsBZ7qwmp1jYhf81k5XLgK6VfZMskL9il7wQxhBG+ny1Eywdn7SzVBflHORGO98OzN
 HeVvbbWyNm/DliyyGQEiCemOmp6PjRRcQIZTQp3JzFp9c9KJqaiBJE+veataS/CMO2rR
 ZbzE80QEgE8JBiPldDkEMhewAGi4V8RFzm1X+4Z7P37JQ3eawXrzPpBXQ81fUeJXR8QC
 8vtxQac9rEw2zBELnC2zcXwDTN9T2fDGCNbnxyzdLI+UKnrXfR62h6UDpiZyx15Bwd/f
 nDCA==
X-Gm-Message-State: APuU4Z8TYGhTFXbidXpe4xVRz8X6aoF2pk152jNMOY9E7aFeP5K/5d8n
 VTmFVLsVmV2dmsRtdlMoToLByl9iGi1pXUw+OlApe+FV8ClN3HjUhdqV4T4iZ8+gdRgxKzRFq5/
 yjA8YWfqGatNMi3eZWJ9I2t+ir9+y+o+PpA2OcTAS4A+nTOgK4nHA7e1C+q/c10h/6oaU
X-Gm-Gg: AZFdTZet8N+KMVPxs0cbQVK/pRSN3IzOIeSfcg/x/i550slBoipUEU9jphda0Sspfjm
 K5HQTod0QJpbfmFIMLUGQFkn27PSp8Xy4zQW90/RCTIcViswARPWdDcXGOCvcmoVBZ/m+HDOQQC
 0qdPTJ0VAjTXydtPe7YjPYqHWVRuIKwaWE0nqnlD2soYjWaYZEwJz4AbSP7Madxvr4I/2UvTvmX
 xmxVw9z5hClnuwP+kVHgPfKHOyEHGFatWfB6VCP2QbZhfLuNAPBwxilA3Tgztagq6lec14KIxYd
 bRICBP0XBnoXGy1CcNOD9U3wmMWUsVu3qpO86KjTu+/14GhvXV8S7TtwyX7PFgjmx8GaLJzgAFj
 1Z9X88jaCRBCPvzoe7LisgPdmhry9t4XX1K9riagKGG/LsnxTF3NIWI0QNuuPYk+dzQmuow==
X-Received: by 2002:a05:6512:2583:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c335fb5c97mr3006566e87.37.1796100959407; 
 Mon, 30 Nov 2026 20:55:59 -0800 (PST)
X-Received: by 2002:a05:6512:2583:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c335fb5c97mr3006553e87.37.1796100958837; 
 Mon, 30 Nov 2026 20:55:58 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:55:57 -0800 (PST)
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
Subject: [PATCH v18 03/14] mm/hmm: preparations for HMM to participate in
 migration
Date: Tue,  1 Dec 2026 06:55:20 +0200
Message-ID: <20261201045531.3622535-4-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eE7V1of9kYiLs4wdeyAxfTKIeIDU8bgpkUysRjIR6us_1796100960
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

For migration to happen after hmm_range_fault(), the vma has to be
retrieved. Luckily, pagewalk already resolves that for us, so
just have to save it for further use. For migration, mmap_lock
has to be held for the whole operation, so vma stays stable.
In case lock-drop behavior is requested, return an error while
migrating. Also, rename some struct hmm_vma_walk fields to solve
namespace collisions, and we are later introducing more
xxlocked fields so be unambiguous.

Take care also of firing the mmu_notifier when migrating, and don't wait
for another migration's entries while migrating. A migrating walk
re-walks while holding collected folios and may have no notifier to end
it (migrate_vma_setup()), so a fatal signal pending after a fault ends
it with -EINTR. The vma restrictions match migrate_vma_setup(), and
shadow stack vmas are refused as well, as in the pending
"mm/migrate_device: refuse to migrate shadow stacks".

When migrating, requests come only from range->default_flags
(pfn_flags_mask must be 0), so the input range->hmm_pfns carry
nothing and are cleared at the start of hmm_range_fault(). Collected
entries (HMM_PFN_VALID | HMM_PFN_MIGRATE) can then be told apart
reliably during the walk and on rollback. This also means that
HMM_PFN_INOUT_FLAGS such as HMM_PFN_DMA_MAPPED are not preserved
across a migrating call, which is intended since the pages are being
replaced.

Also, prepare for differences of how mm_struct * is retrieved
in fault and migrate_vma paths.

Migration is still stubbed off here: hmm_select_migrate() returns
MIGRATE_VMA_SELECT_NONE until a later patch enables it, so none of this
takes effect yet. The enum migrate_vma_direction becomes
migrate_vma_info, as it also carries the fault flags added later, and
gets MIGRATE_VMA_SELECT_NONE. The small helpers hmm_select_migrate(),
hmm_fill_migrate_vma() and hmm_range_fault_mm() live in migrate.h next
to struct migrate_vma, which they use, with stubs for !CONFIG_MIGRATION.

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
 include/linux/migrate.h |  66 ++++++++++++-
 lib/test_hmm.c          |   2 +-
 mm/hmm.c                | 208 +++++++++++++++++++++++++++++++++++-----
 4 files changed, 257 insertions(+), 26 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 4f56f3419cb4..e4cd255da1a2 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -40,11 +40,14 @@ struct migrate_vma;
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
index b778f8bba5a3..9513d1697232 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -5,6 +5,7 @@
 #include <linux/mm.h>
 #include <linux/hmm.h>
 #include <linux/mempolicy.h>
+#include <linux/mmu_notifier.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
 
@@ -108,6 +109,35 @@ static inline void softleaf_entry_wait_on_locked(softleaf_t entry, spinlock_t *p
 	spin_unlock(ptl);
 }
 
+enum migrate_vma_info {
+	MIGRATE_VMA_SELECT_NONE = 0,
+	/* No migration, so no compound migration either */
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
@@ -152,7 +182,8 @@ static inline unsigned long migrate_pfn(unsigned long pfn)
 	return (pfn << MIGRATE_PFN_SHIFT) | MIGRATE_PFN_VALID;
 }
 
-enum migrate_vma_direction {
+enum migrate_vma_info {
+	MIGRATE_VMA_SELECT_NONE = 0,
 	MIGRATE_VMA_SELECT_SYSTEM = 1 << 0,
 	MIGRATE_VMA_SELECT_DEVICE_PRIVATE = 1 << 1,
 	MIGRATE_VMA_SELECT_DEVICE_COHERENT = 1 << 2,
@@ -194,6 +225,39 @@ struct migrate_vma {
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
index 9871d3c3cd07..35bbae71e19c 100644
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
@@ -400,6 +415,79 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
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
+	 * The invalidation is closed before faulting, see
+	 * hmm_range_fault_locked(), so (re)open it for each walk. Only over
+	 * what is still to be walked: an earlier walk handled the range below
+	 * start, and its entries are not changed again.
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
+	 * path fill them in, also when the walk failed before capturing the
+	 * vma, so migrate_hmm_range_setup() always sees the range.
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
@@ -420,7 +508,9 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 		return hmm_vma_walk_hole(start, end, -1, walk);
 
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
-		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
+		/* Someone else's migration: when migrating, don't wait (see pte level) */
+		if (!hmm_select_migrate(range) &&
+		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
 			hmm_vma_walk->last = addr;
 			pmd_migration_entry_wait(walk->mm, pmdp);
 			return -EBUSY;
@@ -594,10 +684,13 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	struct hmm_range *range = hmm_vma_walk->range;
 	struct vm_area_struct *vma = walk->vma;
+	/* Migration without faulting moves pages regardless of VM_READ */
+	bool migrate_only = hmm_select_migrate(range) &&
+			    !(range->default_flags & HMM_PFN_REQ_FAULT);
 
 	if (!(vma->vm_flags & (VM_IO | VM_PFNMAP)) &&
-	    vma->vm_flags & VM_READ)
-		return 0;
+	    (vma->vm_flags & VM_READ || migrate_only))
+		return hmm_vma_capture_migrate_range(start, end, walk);
 
 	/*
 	 * vma ranges that don't have struct page backing them or map I/O
@@ -607,10 +700,11 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	 * allow write access either. HMM does not support architectures that
 	 * allow write without read.
 	 *
-	 * If a fault is requested for an unsupported range then it is a hard
-	 * failure.
+	 * If a fault or migration is requested for an unsupported range then
+	 * it is a hard failure.
 	 */
-	if (hmm_range_need_fault(hmm_vma_walk,
+	if (hmm_select_migrate(range) ||
+	    hmm_range_need_fault(hmm_vma_walk,
 				 range->hmm_pfns +
 					 ((start - range->start) >> PAGE_SHIFT),
 				 (end - start) >> PAGE_SHIFT, 0))
@@ -646,12 +740,12 @@ static int hmm_do_fault(struct mm_struct *mm,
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
@@ -670,8 +764,8 @@ static int hmm_do_fault(struct mm_struct *mm,
 		ret = handle_mm_fault(vma, addr, fault_flags, NULL);
 
 		if (ret & (VM_FAULT_COMPLETED | VM_FAULT_RETRY)) {
-			if (hmm_vma_walk->locked)    /* needed by sparse */
-				*hmm_vma_walk->locked = false;
+			if (hmm_vma_walk->mmlocked)    /* needed by sparse */
+				*hmm_vma_walk->mmlocked = false;
 			else
 				WARN_ON_ONCE(1);    /* broken fault handler */
 			return HMM_FAULT_UNLOCKED;
@@ -694,19 +788,54 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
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
+	struct mm_struct *mm;
 	int ret;
 
+	/* Checked once here, so the migration helpers can rely on it */
+	if ((range->default_flags & HMM_PFN_REQ_MIGRATE) &&
+	    WARN_ON_ONCE(!range->migrate))
+		return -EINVAL;
+	mm = hmm_range_fault_mm(range);
+
+	/* Migration is incompatible with mmap lock drop */
+	if (locked && hmm_select_migrate(range))
+		return -EINVAL;
+
+	/*
+	 * Migration takes its requests only from default_flags, so the input
+	 * pfns carry nothing. Clear them so that collected entries can be
+	 * told apart reliably during the walk and on rollback.
+	 * A migrating call doesn't resume a previous one: the caller must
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
 	mmap_assert_locked(mm);
 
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
@@ -718,12 +847,38 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * now-present entries.
 		 */
 		if (ret == HMM_FAULT_PENDING) {
+			/*
+			 * Don't hold the migrate invalidation across a
+			 * possibly sleeping fault. Already collected entries
+			 * stay locked and referenced, and the next walk
+			 * reopens the invalidation. Entries below last are not
+			 * revisited; if their migration ptes vanish meanwhile,
+			 * the caller's migrate_vma_finalize() still releases
+			 * them, as after migrate_vma_setup(). Whatever removed
+			 * them also invalidated the range, so the caller's
+			 * mmu_interval_read_retry() keeps it from mapping the
+			 * unused destination on the device.
+			 */
+			hmm_vma_migrate_disarm(&hmm_vma_walk);
 			ret = hmm_do_fault(mm, &hmm_vma_walk);
 			if (ret == HMM_FAULT_UNLOCKED) {
 				if (fatal_signal_pending(current))
 					return -EINTR;
 				return -EBUSY;
 			}
+			/*
+			 * A fault can return without making the entry present
+			 * (e.g. a migrate_to_ram() that didn't migrate), so the
+			 * next walk faults it again. A migrating walk keeps
+			 * collected folios locked across these re-walks, and
+			 * migrate_vma_setup() has no notifier to end them: let
+			 * a fatal signal end it.
+			 */
+			if (ret == -EBUSY && hmm_select_migrate(range) &&
+			    fatal_signal_pending(current)) {
+				ret = -EINTR;
+				break;
+			}
 		}
 		/*
 		 * When -EBUSY is returned the loop restarts with
@@ -732,6 +887,8 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * output, and all >= are still at their input values.
 		 */
 	} while (ret == -EBUSY);
+
+	hmm_vma_post_range_fault(&hmm_vma_walk);
 	return ret;
 }
 
@@ -750,6 +907,13 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
  *		the invalidation to finish.
  * -EFAULT:     A page was requested to be valid and could not be made valid
  *              ie it has no backing VMA or it is illegal to access
+ * -ERANGE:     When migrating, the range is not covered by a single VMA
+ *              (a range starting in a hole gets -EFAULT instead).
+ * -EINTR:      When migrating, a fatal signal is pending after a fault.
+ *
+ * When migrating (HMM_PFN_REQ_MIGRATE), collection and faulting are best
+ * effort: the call can succeed with entries left without HMM_PFN_VALID, even
+ * with HMM_PFN_REQ_FAULT, so callers check each entry.
  *
  * This is similar to get_user_pages(), except that it can read the page tables
  * without mutating them (ie causing faults).
-- 
2.55.0

