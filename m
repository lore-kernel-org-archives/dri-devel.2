Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0498606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IdaFcYeZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C64F010ECC6;
	Thu, 17 Dec 2026 04:43:00 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9619B10EDFB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482569;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9HUi46R0gJwpkZfxrvzRaJoPedbOOjT/apnRuM3lXlc=;
 b=IdaFcYeZhT5r3+wt7P8VGqetDdJI+9iU5p5d56BDzf5f5dc9d+TJWroU2ouNTuYFFnFxSp
 51wyB4+96LxUtBwEQRuGvGFFSjoRlSD9w7TIjKIV4xUGmIBsC9GrH3odm/Oli6uhI8ZcXO
 yjBy+QPkCZDpUmy1FaFXI/XHGQijUs0=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-445-hINtxZPgPBGY29lbJvjiyg-1; Thu, 17 Dec 2026 04:42:47 +0000
X-MC-Unique: hINtxZPgPBGY29lbJvjiyg-1
X-Mimecast-MFC-AGG-ID: hINtxZPgPBGY29lbJvjiyg_1797482566
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c1af55abb2so119433e87.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:42:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482566; x=1798087366;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9HUi46R0gJwpkZfxrvzRaJoPedbOOjT/apnRuM3lXlc=;
 b=EoNL4ooXDoWt3TBH91UF1qtD1A5HM1HqF8K1E7M4Jc/RnRrY2aFpJz4aDwiX9CNLdQ
 JxtfRYarihVgLVgmKPumWU1s8q0w/g65m8wp5QKntmPestByuaAo6xPTM/fqAc0ryCeh
 kjfZ8dFPd41YmiImrl7o1K9hxRWZn3wHNZYyJcmiuJfpwudOL+BsFpBhZOeu9/hNMoTi
 W4OMbez2Xb6mQD/hFEToJn5n0t7Ym/WURu/sKWeBPQ7PllZcmsOS3wSV/eTGI4LJNhH3
 HvyywmgV98dMtQ35NFTFsLX4ZbsLLM1KJNKURZFMDWCj4WmY3TJoluWY9d+y0K5+Pov+
 Ea/w==
X-Gm-Message-State: AB4q+uG4VnbpS7dSK2QYrCkj6s6vX+1b78eq3OZrQK/CstQwevv3zTf8
 c8hN+yv8mXi0NmoMU3XD9RBQ8hrqH5T/fGMisb3OTaR7f/SK5hHZh+4Kt/mwqYClLC4rqIpIfNy
 8uyBXl9BaLRoTzE7A3KcP1R5aEaoO4dGgRi2STjkBJof45HAyVSspTXxBuDEL6H1xDCeT
X-Gm-Gg: AZFdTZfGDI8WUUOBKwRLXdXKwLW25geg46MdKr6ZYOYhWzUGgl/Dl5mvSVo0F6j0GGX
 lkFjko1X+oKPz+9dZZ7x5d5wKCtLM+Z0Kx7LP85JVh7FefV7d2k/w2uRId2o1+MhYiYTFRgsXwd
 +Q8V525N7e0vnucG01A+5qp/+iHV/7vPVEnHeFrlIOOjksN9JaSHuAGHXpkTki8XrxYCdA1Cney
 OpzoClewhptJL3paE8ncPHIPxReFqJIYOdvmxY3rGL2+l5gdRaSV4EK49c5Ly4BBVlfOlfLH0K7
 Yoqqs+rcw802tOPiUg/6gUs1yCQywpVvAPllwww0+Wl9woy9G8uf4mHXPmgZVn51OJunsf57iMB
 p1gD16h89FGsrn2A41ql0A7nNNV09FhHv1nRqmCZk5EQd72GdfhUGO8+Oy9YXhPeK0B9FRFZZJG
 COobK4
X-Received: by 2002:ac2:52a9:0:b0:5c5:164b:a6ca with SMTP id
 2adb3069b0e04-5c55af0bfe1mr108584e87.47.1797482566162; 
 Wed, 16 Dec 2026 20:42:46 -0800 (PST)
X-Received: by 2002:ac2:52a9:0:b0:5c5:164b:a6ca with SMTP id
 2adb3069b0e04-5c55af0bfe1mr108560e87.47.1797482565584; 
 Wed, 16 Dec 2026 20:42:45 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:42:44 -0800 (PST)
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
Subject: [PATCH v19 04/19] mm/hmm: do the plumbing for HMM to participate in
 migration
Date: Thu, 17 Dec 2026 06:41:53 +0200
Message-ID: <20261217044208.3464597-5-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: y5NNSFfhlZxoDYPfqQlouIyLIKynXg143aW-Hv7N-cs_1797482566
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

Prepare hmm_range_fault() and the pagewalk callbacks for the collecting
part of migration: page table locking when migrating, and calls to the
still empty hmm_vma_handle_migrate_prepare_pmd() and
hmm_vma_handle_migrate_prepare().

When migrating, the page table lock is held across hmm_vma_handle*()
and hmm_vma_handle_migrate_prepare*(), and dropped to fault: a fault is
recorded by the walk callback and handled outside the walk. The pmd
lock is taken only for a huge or non-present pmd, as it covers a whole
pmd table; a pte table has its own lock, taken by pte_offset_map_lock(),
which rechecks the pmd.

When migrating, hmm_pfns_fill() marks holes in anonymous vmas, not
registered for userfaultfd missing faults (where they can't be filled),
with HMM_PFN_MIGRATE, and with HMM_PFN_COMPOUND for each aligned whole
pmd of a hole when MIGRATE_VMA_SELECT_COMPOUND is set.

The HMM_FAULT_UNLOCKED path now leaves the loop instead of returning, so
every exit goes through hmm_vma_post_range_fault().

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
 mm/hmm.c | 310 ++++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 262 insertions(+), 48 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 0fd6c972e979..11bd6014b360 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -29,6 +29,7 @@
 #include <linux/pci-p2pdma.h>
 #include <linux/mmu_notifier.h>
 #include <linux/memory_hotplug.h>
+#include <asm/tlbflush.h>
 
 #include "internal.h"
 
@@ -41,6 +42,16 @@ struct hmm_vma_walk {
 	/* End of the range armed for migration, set when the vma is captured */
 	unsigned long			end;
 	unsigned long			last;
+	/*
+	 * For migration we need pte/pmd locked for the handle_* and
+	 * prepare_* regions. While faulting we have to drop the locks
+	 * and start again. ptelocked and pmdlocked hold the state
+	 * and tell  if need to drop locks before faulting.
+	 * ptl is the lock held for pte or pmd.
+	 */
+	bool				ptelocked;
+	bool				pmdlocked;
+	spinlock_t			*ptl;
 	/* fault and lock drop related fields */
 	bool				*mmlocked;
 	unsigned long			fault_end;
@@ -62,6 +73,39 @@ struct hmm_vma_walk {
  */
 #define HMM_FAULT_UNLOCKED	-ENOLCK
 
+#define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
+	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
+		     (hmm_vma_walk)->pmdlocked)
+
+/*
+ * Drop the pmd lock if the walk holds it. hmm_vma_walk_pmd() does on
+ * every return; a callee drops it only before recording a fault, which
+ * is handled with no page table lock held.
+ */
+static inline void hmm_vma_walk_pmd_unlock(struct hmm_vma_walk *hmm_vma_walk)
+{
+	if (hmm_vma_walk->pmdlocked) {
+		spin_unlock(hmm_vma_walk->ptl);
+		hmm_vma_walk->pmdlocked = false;
+	}
+}
+
+/*
+ * Unmap the pte table at @ptep, dropping its lock if the walk holds it.
+ * hmm_vma_handle_pte() does before any non-zero return, the split helper
+ * before splitting, and hmm_vma_walk_pmd() at the end of the table.
+ */
+static inline void hmm_vma_walk_pte_unmap(struct hmm_vma_walk *hmm_vma_walk,
+					  pte_t *ptep)
+{
+	if (hmm_vma_walk->ptelocked) {
+		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
+		hmm_vma_walk->ptelocked = false;
+	} else {
+		pte_unmap(ptep);
+	}
+}
+
 enum {
 	HMM_NEED_FAULT = 1 << 0,
 	HMM_NEED_WRITE_FAULT = 1 << 1,
@@ -75,14 +119,50 @@ enum {
 };
 
 static int hmm_pfns_fill(unsigned long addr, unsigned long end,
-			 struct hmm_range *range, unsigned long cpu_flags)
+			 struct hmm_vma_walk *hmm_vma_walk, unsigned long cpu_flags)
 {
+	struct hmm_range *range = hmm_vma_walk->range;
 	unsigned long i = (addr - range->start) >> PAGE_SHIFT;
+	enum migrate_vma_info minfo;
+	bool migrate = false;
+	bool compound;
+
+	minfo = hmm_select_migrate(range);
+	if (cpu_flags != HMM_PFN_ERROR) {
+		if (minfo && vma_is_anonymous(hmm_vma_walk->vma) &&
+		    !userfaultfd_missing(hmm_vma_walk->vma)) {
+			cpu_flags |= HMM_PFN_MIGRATE;
+			migrate = true;
+		}
+	}
 
-	for (; addr < end; addr += PAGE_SIZE, i++) {
-		range->hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
-		range->hmm_pfns[i] |= cpu_flags;
+	compound = migrate && thp_migration_supported() &&
+		   (minfo & MIGRATE_VMA_SELECT_COMPOUND);
+
+	/*
+	 * A hole can span several pmds (an empty pud, p4d or pgd is one hole):
+	 * with compound selected, each aligned whole pmd of it is one compound
+	 * entry, the rest of the hole is collected page by page.
+	 */
+	while (addr < end) {
+		unsigned long next = compound ? pmd_addr_end(addr, end) : end;
+		unsigned long flags = cpu_flags;
+
+		if (compound && IS_ALIGNED(addr, HPAGE_PMD_SIZE) &&
+		    next - addr == HPAGE_PMD_SIZE) {
+			range->hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+			range->hmm_pfns[i] |= cpu_flags | HMM_PFN_COMPOUND;
+			addr += PAGE_SIZE;
+			i++;
+			flags = 0;
+		}
+
+		for (; addr < next; addr += PAGE_SIZE, i++) {
+			range->hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+			range->hmm_pfns[i] |= flags;
+		}
 	}
+
 	return 0;
 }
 
@@ -102,6 +182,7 @@ static int hmm_record_fault(unsigned long addr, unsigned long end,
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 
 	WARN_ON_ONCE(!required_fault);
+	HMM_ASSERT_UNLOCKED(hmm_vma_walk);
 	hmm_vma_walk->last = addr;
 	hmm_vma_walk->fault_end = end;
 	hmm_vma_walk->required_fault = required_fault;
@@ -186,11 +267,11 @@ static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 	if (!walk->vma) {
 		if (required_fault || hmm_select_migrate(range))
 			return -EFAULT;
-		return hmm_pfns_fill(addr, end, range, HMM_PFN_ERROR);
+		return hmm_pfns_fill(addr, end, hmm_vma_walk, HMM_PFN_ERROR);
 	}
 	if (required_fault)
 		return hmm_record_fault(addr, end, required_fault, walk);
-	return hmm_pfns_fill(addr, end, range, 0);
+	return hmm_pfns_fill(addr, end, hmm_vma_walk, 0);
 }
 
 static inline unsigned long hmm_pfn_flags_order(unsigned long order)
@@ -223,8 +304,10 @@ static int hmm_vma_handle_pmd(struct mm_walk *walk, unsigned long addr,
 	cpu_flags = pmd_to_hmm_pfn_flags(range, pmd);
 	required_fault =
 		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, cpu_flags);
-	if (required_fault)
+	if (required_fault) {
+		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
 		return hmm_record_fault(addr, end, required_fault, walk);
+	}
 
 	pfn = pmd_pfn(pmd) + ((addr & ~PMD_MASK) >> PAGE_SHIFT);
 	for (i = 0; addr < end; addr += PAGE_SIZE, i++, pfn++) {
@@ -311,6 +394,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 			 */
 			if (hmm_select_migrate(range))
 				goto out;
+			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
 			pte_unmap(ptep);
 			hmm_vma_walk->last = addr;
 			migration_entry_wait(walk->mm, pmdp, addr);
@@ -318,7 +402,9 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 		}
 
 		/* Report error for everything else */
-		pte_unmap(ptep);
+
+		hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
+
 		return -EFAULT;
 	}
 
@@ -335,7 +421,8 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	if (!vm_normal_page(walk->vma, addr, pte) &&
 	    !is_zero_pfn(pte_pfn(pte))) {
 		if (hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0)) {
-			pte_unmap(ptep);
+			hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
+
 			return -EFAULT;
 		}
 		new_pfn_flags = HMM_PFN_ERROR;
@@ -348,7 +435,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	return 0;
 
 fault:
-	pte_unmap(ptep);
+	hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
 	/* Fault any virtual address we were asked to fault */
 	return hmm_record_fault(addr, end, required_fault, walk);
 }
@@ -393,13 +480,15 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 	required_fault = hmm_range_need_fault(hmm_vma_walk, hmm_pfns,
 					      npages, 0);
 	if (required_fault) {
-		if (softleaf_is_device_private(entry))
+		if (softleaf_is_device_private(entry)) {
+			hmm_vma_walk_pmd_unlock(hmm_vma_walk);
 			return hmm_record_fault(addr, end, required_fault, walk);
+		}
 		else
 			return -EFAULT;
 	}
 
-	return hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 }
 #else
 static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
@@ -407,15 +496,58 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 				     pmd_t pmd)
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
-	struct hmm_range *range = hmm_vma_walk->range;
 	unsigned long npages = (end - start) >> PAGE_SHIFT;
 
 	if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0))
 		return -EFAULT;
-	return hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 }
 #endif  /* CONFIG_ARCH_HAS_PMD_SOFTLEAVES */
 
+#ifdef CONFIG_DEVICE_MIGRATION
+static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
+					      pmd_t *pmdp,
+					      unsigned long start,
+					      unsigned long end,
+					      unsigned long *hmm_pfn)
+{
+	/* Collection is implemented by later patches */
+	return 0;
+}
+
+static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
+					  pmd_t *pmdp,
+					  pte_t *ptep,
+					  unsigned long addr,
+					  unsigned long *hmm_pfn,
+					  bool *unmapped)
+{
+	/* Collection is implemented by later patches */
+	return 0;
+}
+
+#else
+static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
+					      pmd_t *pmdp,
+					      unsigned long start,
+					      unsigned long end,
+					      unsigned long *hmm_pfn)
+{
+	return 0;
+}
+
+static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
+					  pmd_t *pmdp,
+					  pte_t *ptep,
+					  unsigned long addr,
+					  unsigned long *hmm_pfn,
+					  bool *unmapped)
+{
+	return 0;
+}
+
+#endif
+
 static int hmm_vma_capture_migrate_range(unsigned long start,
 					 unsigned long end,
 					 struct mm_walk *walk)
@@ -524,50 +656,117 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	struct hmm_range *range = hmm_vma_walk->range;
-	unsigned long *hmm_pfns =
-		&range->hmm_pfns[(start - range->start) >> PAGE_SHIFT];
 	unsigned long npages = (end - start) >> PAGE_SHIFT;
+	struct mm_struct *mm = walk->vma->vm_mm;
+	unsigned long *hmm_pfns, *hmm_pfns_start;
+	enum migrate_vma_info minfo;
 	unsigned long addr = start;
+	bool unmapped = false;
+	unsigned long i;
 	pte_t *ptep;
 	pmd_t pmd;
+	int r = 0;
 
+	minfo = hmm_select_migrate(range);
+	hmm_pfns_start = &range->hmm_pfns[(start - range->start) >> PAGE_SHIFT];
+	/*
+	 * After goto again the pmd is read again. A pte table is walked on
+	 * from addr. Anything else is handled for the whole range from start:
+	 * the pte table was freed (a pmd isn't collapsed over migration
+	 * entries), so whatever was collected in [start, addr) lost its
+	 * migration ptes with it. The collection added by later patches rolls
+	 * such entries back, unlocking and releasing their folios, before
+	 * their entries are written again; here nothing is collected yet.
+	 */
 again:
+	hmm_pfns = &range->hmm_pfns[(addr - range->start) >> PAGE_SHIFT];
+	hmm_vma_walk->ptelocked = false;
+	hmm_vma_walk->pmdlocked = false;
+
+	/*
+	 * When migrating, only a huge or non-present pmd is handled under the
+	 * pmd lock: that lock covers a whole pmd table (or is
+	 * mm->page_table_lock), so normal pte tables don't take it. A pte
+	 * table is locked by pte_offset_map_lock(), which
+	 * rechecks the pmd, and a hole is checked again when it is filled.
+	 * Re-read under the lock, the pmd may have changed into anything.
+	 */
 	pmd = pmdp_get_lockless(pmdp);
-	if (pmd_none(pmd))
+	if (minfo && !pmd_none(pmd) &&
+	    (pmd_trans_huge(pmd) || !pmd_present(pmd))) {
+		hmm_vma_walk->ptl = pmd_lock(mm, pmdp);
+		hmm_vma_walk->pmdlocked = true;
+		pmd = pmdp_get(pmdp);
+	}
+
+	if (pmd_none(pmd)) {
+		/* Emptied since the lockless read: a hole needs no pmd lock */
+		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
 		return hmm_vma_walk_hole(start, end, -1, walk);
+	}
 
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
+		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+
 		/* Someone else's migration: when migrating, don't wait (see pte level) */
-		if (!hmm_select_migrate(range) &&
-		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
-			hmm_vma_walk->last = addr;
+		if (!minfo &&
+		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0)) {
+			hmm_vma_walk->last = start;
 			pmd_migration_entry_wait(walk->mm, pmdp);
 			return -EBUSY;
 		}
-		return hmm_pfns_fill(start, end, range, 0);
+		for (i = 0; start < end; start += PAGE_SIZE, i++)
+			hmm_pfns_start[i] &= HMM_PFN_INOUT_FLAGS;
+
+		return 0;
 	}
 
-	if (!pmd_present(pmd))
-		return hmm_vma_handle_absent_pmd(walk, start, end, hmm_pfns,
-						 pmd);
+	if (pmd_trans_huge(pmd) || !pmd_present(pmd)) {
+		if (!pmd_present(pmd)) {
+			r = hmm_vma_handle_absent_pmd(walk, start, end, hmm_pfns_start,
+						      pmd);
+			/* If not migrating we are done */
+			if (r || !minfo) {
+				hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+				return r;
+			}
+		}
+
+		if (pmd_trans_huge(pmd)) {
+			/*
+			 * No need to take pmd_lock here if not migrating,
+			 * even if some other thread is splitting the huge
+			 * pmd we will get that event through mmu_notifier callback.
+			 *
+			 * So just read pmd value and check again it's a transparent
+			 * huge or device mapping one and compute corresponding pfn
+			 * values.
+			 */
 
-	if (pmd_trans_huge(pmd)) {
-		/*
-		 * No need to take pmd_lock here, even if some other thread
-		 * is splitting the huge pmd we will get that event through
-		 * mmu_notifier callback.
-		 *
-		 * So just read pmd value and check again it's a transparent
-		 * huge or device mapping one and compute corresponding pfn
-		 * values.
-		 */
-		pmd = pmdp_get_lockless(pmdp);
-		if (!pmd_trans_huge(pmd))
-			goto again;
+			if (!minfo) {
+				pmd = pmdp_get_lockless(pmdp);
+				if (!pmd_trans_huge(pmd))
+					goto again;
+			}
+
+			r = hmm_vma_handle_pmd(walk, start, end, hmm_pfns_start, pmd);
+
+			/* If not migrating we are done */
+			if (r || !minfo) {
+				hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+				return r;
+			}
+		}
 
-		return hmm_vma_handle_pmd(walk, addr, end, hmm_pfns, pmd);
+		r = hmm_vma_handle_migrate_prepare_pmd(walk, pmdp, start, end, hmm_pfns_start);
+
+		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+
+		return r;
 	}
 
+	hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+
 	/*
 	 * We have handled all the valid cases above ie either none, migration,
 	 * huge or transparent huge. At this point either it is a valid pmd
@@ -575,24 +774,39 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	 * recover.
 	 */
 	if (pmd_bad(pmd)) {
-		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0))
+		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0))
 			return -EFAULT;
-		return hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+		return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 	}
 
-	ptep = pte_offset_map(pmdp, addr);
+	if (minfo) {
+		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
+		if (ptep)
+			hmm_vma_walk->ptelocked = true;
+	} else {
+		ptep = pte_offset_map(pmdp, addr);
+	}
 	if (!ptep)
 		goto again;
+
 	for (; addr < end; addr += PAGE_SIZE, ptep++, hmm_pfns++) {
-		int r;
 
 		r = hmm_vma_handle_pte(walk, addr, end, pmdp, ptep, hmm_pfns);
 		if (r) {
-			/* hmm_vma_handle_pte() did pte_unmap() */
+			/* hmm_vma_handle_pte() did pte_unmap() / pte_unmap_unlock */
 			return r;
 		}
+
+		/*
+		 * Collection is added by later patches: a no-op until then,
+		 * which leaves unmapped false. The TLB flush that unmapping
+		 * needs, before each drop of the pte lock, comes with it.
+		 */
+		hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns, &unmapped);
 	}
-	pte_unmap(ptep - 1);
+
+	hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep - 1);
+
 	return 0;
 }
 
@@ -744,7 +958,7 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 				 (end - start) >> PAGE_SHIFT, 0))
 		return -EFAULT;
 
-	hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+	hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 
 	/* Skip this vma and continue processing the next vma. */
 	return 1;
@@ -910,9 +1124,9 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 			hmm_vma_migrate_disarm(&hmm_vma_walk);
 			ret = hmm_do_fault(mm, &hmm_vma_walk);
 			if (ret == HMM_FAULT_UNLOCKED) {
-				if (fatal_signal_pending(current))
-					return -EINTR;
-				return -EBUSY;
+				ret = fatal_signal_pending(current) ? -EINTR :
+					-EBUSY;
+				break;
 			}
 			/*
 			 * A migrating walk's fault that made no progress ends
-- 
2.55.0

