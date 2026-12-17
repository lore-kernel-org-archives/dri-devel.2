Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE7C606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f2ePRjbD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DC7510EDFB;
	Thu, 17 Dec 2026 04:43:14 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 379F210EDFB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482581;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ixvMu0HGnR5yyTrUxNNogotnp3cQv88s7K4eyz+vQf4=;
 b=f2ePRjbDRUL8TgsY4fjVvgeB6LQwziIbghrN/QbnxfDbv5Q0flOOBeN4puNVqYztNad1jh
 fU6pfUoWnmgCkJUV1vzq9J23+K35QeqxkWNOi+mAU8gr2MsHyG+yEp+XcbORUV0JLf+u/J
 nbnrQcdfdvoM42VRaZZrlGA8T5YcJrs=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-215-26Va2vAPM922jwqj01Q46g-1; Thu, 17 Dec 2026 04:42:59 +0000
X-MC-Unique: 26Va2vAPM922jwqj01Q46g-1
X-Mimecast-MFC-AGG-ID: 26Va2vAPM922jwqj01Q46g_1797482578
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-5c3a010b4c7so98514e87.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:42:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482578; x=1798087378;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ixvMu0HGnR5yyTrUxNNogotnp3cQv88s7K4eyz+vQf4=;
 b=Kjnu8qRK5rVJLSsgZMSe9smtfCEAmT8tn/KPpBIE73iYHxEtqUoz45CW9qBQC+QmoL
 eMqTBBpAWBpjoZsYwEaHabiQ2GqK6dXvkixzDnd5zBYmFMAbpWOD/9v0Y8sQ2YDc970t
 ttWkDrxaINEIZkjMwr1YaH/whQhEkoNV5rQYYlW3tNKGv3eZLr9hw4AMQf8WPNTa2HSo
 iCphonxuyJ4AbZxhit6hdOmg4NzsL/kkf6ZZPcCCaYc5L5Yr8zuaWxCqrCayUEZCEO6f
 Msg5VPJcWEVDrLbVv3vIhyOEpc3lb65xgB9ggej8uWQUm6Tm5a6R/fnrpqFGvkZv4iQU
 3Q+g==
X-Gm-Message-State: AB4q+uHz1nr7ybLUetiSLhzSD49u4jb16rX8xV7wJsL1ohHLXl3LV00s
 muqBez25nLVQ3dlmJASpB4zWCXsmHMGJ/hT/YYtcyvJvcGrvRFypIW/TCyO+wGGkFfW5v4NCLbH
 kbgJWCYTXF/ZUyo0gUusqOnSCrT+jvBl1aCvjKxVa7eGLLhRgUaVnvDY72LEn3LoRsaq3
X-Gm-Gg: AZFdTZeKZhk9X/UWVoJQdGc+f0SDOk+nnPpuNh3YZ4U0XvvGKgvzfKAbVp21WZGpgCp
 jINC9jiXuTqz27WyjxQ02Bk2OsEp6EDoH9Pn0Q5eTk48hw58wp7cKiB5l2PBwl99biG4TZoh87B
 RD9pSJY0IeH5BD+Pmllpfzk5AFQ5NsfuE/kXxf9zoiNnPtd2vYMbA831o+Z4mGfDUu3gwc1gJST
 EfcpNI0xDrIuFp6jIFQlxK3VP4J9yCHvRirgPExyDk5qkN9uHCs6uy/yqY/r3DUKP4TXMzo2yVz
 +FZXg9JsuNtbAFB/4tmdrCgeHpJR0vFliA0xxfOt1Wk8kOmZwaDYSq/JAUn/LQZbaRaUo5KRaPN
 1NQ2K0Uwxz0ptvn8Jm5tS+yOMxxWL7Bby7E+tRwoEa35nF3aFe3kQxz4EKon7P5RnwfyvaAegRA
 Inyq1T
X-Received: by 2002:a05:6512:6c6:b0:5c1:ac33:5a45 with SMTP id
 2adb3069b0e04-5c555500a15mr487728e87.4.1797482577857; 
 Wed, 16 Dec 2026 20:42:57 -0800 (PST)
X-Received: by 2002:a05:6512:6c6:b0:5c1:ac33:5a45 with SMTP id
 2adb3069b0e04-5c555500a15mr487719e87.4.1797482577323; 
 Wed, 16 Dec 2026 20:42:57 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:42:56 -0800 (PST)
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
Subject: [PATCH v19 07/19] mm/hmm: migrate collection in HMM pagewalk - pmd
 level
Date: Thu, 17 Dec 2026 06:41:56 +0200
Message-ID: <20261217044208.3464597-8-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -vNJ-06F5G-zP7MhRmtk_075N5fbQl-fXBJppAL4TBc_1797482578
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

Implement hmm_vma_handle_migrate_prepare_pmd(), mostly carried over from
migrate_vma_collect_huge_pmd(). The rules are those of the pte level: an
anonymous THP is collected whole behind a pmd migration entry with
MIGRATE_VMA_SELECT_COMPOUND, otherwise split and walked again as ptes;
the folio is only trylocked; a read-only pmd isn't collected for a write
migration; the huge zero pmd is collected as a hole (one made uffd
protected after that is kept by migrate_vma_insert_huge_pmd_page()); and
once a notifier's range is stale, a THP is split but not collected. On a
trylock or split failure the pfns stay as reported.

Only O(1) work and the page table changes are done under the pmd lock:
of a huge pmd's entries only the first one, which the collection
decision reads, is written there; the rest is rolled back and filled or
cleared once the lock is dropped, in hmm_vma_walk_pmd_unlock().

It also avoids problems of the split fallback in
migrate_vma_collect_huge_pmd(), which this supersedes:

      - extra refcount for fault_folio makes split_folio() fail
      - wrong folio unlocked after split_folio()
      - a device coherent THP is split, which neither split_folio() nor
        the unmapped split in migrate_vma_pages() can do; it is now not
        migrated

Migration is enabled, and migrate_vma_collect_huge_pmd() removed, later
in the series.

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
 mm/hmm.c            | 361 ++++++++++++++++++++++++++++++++++++++------
 mm/migrate_device.c |   8 +-
 2 files changed, 321 insertions(+), 48 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 3519c969abd8..1a2265d0a081 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -33,6 +33,12 @@
 
 #include "internal.h"
 
+/* What is left to do with a huge pmd's entries once its lock is dropped */
+enum hmm_pmd_fill {
+	HMM_PMD_FILL,		/* report the pmd's pfns */
+	HMM_PMD_CLEAR,		/* leave the entries empty */
+};
+
 /* Entries a migrating walk faults ahead of collecting, at most */
 #define HMM_FAULT_AHEAD		512
 
@@ -79,6 +85,16 @@ struct hmm_vma_walk {
 	 * address reused, the new folio is just left to a later call.
 	 */
 	struct folio			*skip_folio;
+	/*
+	 * Entries of a huge pmd left until its lock is dropped: rolled back,
+	 * then filled from fill_pfn on with fill_flags, or cleared (see
+	 * hmm_pfns_fill_pmd()).
+	 */
+	unsigned long			*fill_pfns;
+	unsigned long			fill_npages;
+	unsigned long			fill_pfn;
+	unsigned long			fill_flags;
+	enum hmm_pmd_fill		fill_op;
 	/* hmm_vma_walk_pmd() walks its range again (see the rollback) */
 	bool				revisit;
 };
@@ -99,11 +115,12 @@ struct hmm_vma_walk {
 #define HMM_FAULT_UNLOCKED	-ENOLCK
 
 /*
- * Internal results of hmm_vma_handle_migrate_prepare(), consumed by
- * hmm_vma_walk_pmd() and never propagated. Both mean the pte lock was
- * dropped: HMM_MIGRATE_REWALK after splitting a large folio, so the walk
- * looks at the entry again; HMM_MIGRATE_SKIP when a large folio can't be
- * split, so the walk goes on after it (best effort).
+ * Internal results of hmm_vma_handle_migrate_prepare() and (REWALK only)
+ * hmm_vma_handle_migrate_prepare_pmd(), consumed by hmm_vma_walk_pmd() and
+ * never propagated. Both mean the page table lock was dropped:
+ * HMM_MIGRATE_REWALK after splitting a large folio, so the walk looks again
+ * at what was split; HMM_MIGRATE_SKIP when a large folio can't be split, so
+ * the walk goes on after it (best effort).
  */
 #define HMM_MIGRATE_REWALK	1
 #define HMM_MIGRATE_SKIP	2
@@ -111,13 +128,19 @@ struct hmm_vma_walk {
 #define HMM_ASSERT_PTE_LOCKED(hmm_vma_walk, locked)		\
 	WARN_ON_ONCE((hmm_vma_walk)->ptelocked != (locked))
 
+#define HMM_ASSERT_PMD_LOCKED(hmm_vma_walk, locked)		\
+	WARN_ON_ONCE((hmm_vma_walk)->pmdlocked != (locked))
+
 #define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
 	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
 		     (hmm_vma_walk)->pmdlocked)
 
+static void hmm_vma_walk_pmd_fill(struct hmm_vma_walk *hmm_vma_walk);
+
 /*
- * Drop the pmd lock if the walk holds it. hmm_vma_walk_pmd() does on
- * every return; a callee drops it only before recording a fault, which
+ * Drop the pmd lock if the walk holds it, then do what was left for the
+ * entries until then (see hmm_pfns_fill_pmd()). hmm_vma_walk_pmd() does
+ * on every return; a callee drops it only before recording a fault, which
  * is handled with no page table lock held.
  */
 static inline void hmm_vma_walk_pmd_unlock(struct hmm_vma_walk *hmm_vma_walk)
@@ -126,6 +149,7 @@ static inline void hmm_vma_walk_pmd_unlock(struct hmm_vma_walk *hmm_vma_walk)
 		spin_unlock(hmm_vma_walk->ptl);
 		hmm_vma_walk->pmdlocked = false;
 	}
+	hmm_vma_walk_pmd_fill(hmm_vma_walk);
 }
 
 /*
@@ -156,6 +180,59 @@ enum {
 			      HMM_PFN_P2PDMA_BUS,
 };
 
+static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
+						    unsigned long start,
+						    unsigned long end,
+						    unsigned long *hmm_pfn);
+
+static void hmm_vma_walk_pmd_fill(struct hmm_vma_walk *hmm_vma_walk)
+{
+	unsigned long npages = hmm_vma_walk->fill_npages;
+	unsigned long *hmm_pfns = hmm_vma_walk->fill_pfns;
+	unsigned long i;
+
+	if (!npages)
+		return;
+	hmm_vma_walk->fill_npages = 0;
+
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, 0,
+						npages << PAGE_SHIFT, hmm_pfns);
+	for (i = 0; i < npages; i++) {
+		hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+		if (hmm_vma_walk->fill_op == HMM_PMD_FILL)
+			hmm_pfns[i] |= (hmm_vma_walk->fill_pfn + i) |
+				       hmm_vma_walk->fill_flags;
+	}
+}
+
+/*
+ * Write the entries of a huge pmd, rolling back what they collected.
+ * Under the pmd lock, when migrating, only the first entry, which
+ * hmm_vma_handle_migrate_prepare_pmd() reads: the rest is done once the
+ * lock is dropped (see hmm_vma_walk_pmd_unlock()), so that only O(1) work
+ * is done under it.
+ */
+static inline void hmm_pfns_fill_pmd(struct hmm_vma_walk *hmm_vma_walk,
+				     unsigned long *hmm_pfns,
+				     unsigned long npages, unsigned long pfn,
+				     unsigned long cpu_flags,
+				     enum hmm_pmd_fill op)
+{
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, 0, PAGE_SIZE,
+						hmm_pfns);
+	hmm_pfns[0] &= HMM_PFN_INOUT_FLAGS;
+	if (op == HMM_PMD_FILL)
+		hmm_pfns[0] |= pfn | cpu_flags;
+
+	hmm_vma_walk->fill_pfns = &hmm_pfns[1];
+	hmm_vma_walk->fill_npages = npages - 1;
+	hmm_vma_walk->fill_pfn = pfn + 1;
+	hmm_vma_walk->fill_flags = cpu_flags;
+	hmm_vma_walk->fill_op = op;
+	if (!hmm_vma_walk->pmdlocked)
+		hmm_vma_walk_pmd_fill(hmm_vma_walk);
+}
+
 /*
  * hmm_pfn_collected() - is this pfn entry prepared for migration ?
  * If collected the folio's refcount is increased and the folio
@@ -178,11 +255,6 @@ static inline unsigned long hmm_pfn_rollback_collected(unsigned long hmm_pfn)
 	return hmm_pfn & ~(HMM_PFN_VALID | HMM_PFN_MIGRATE | HMM_PFN_COMPOUND);
 }
 
-static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
-						    unsigned long start,
-						    unsigned long end,
-						    unsigned long *hmm_pfn);
-
 /*
  * When migrating, empty entries and the zero page of an anonymous vma are
  * collected as holes, to be filled with device memory, without being faulted
@@ -432,6 +504,21 @@ static inline unsigned long hmm_pfn_flags_order(unsigned long order)
 	return order << HMM_PFN_ORDER_SHIFT;
 }
 
+/*
+ * The huge zero page is collected as a hole, like the zero page at the pte
+ * level (see hmm_migrate_zero_hole()) and under the same conditions.
+ */
+static inline bool hmm_migrate_huge_zero_hole(const struct mm_walk *walk,
+					      pmd_t pmd)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+
+	return is_huge_zero_pmd(pmd) && hmm_migrate_hole(hmm_vma_walk) &&
+	       (hmm_select_migrate(hmm_vma_walk->range) &
+		MIGRATE_VMA_SELECT_SYSTEM) &&
+	       !(userfaultfd_protected(walk->vma) && pmd_uffd(pmd));
+}
+
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 static inline unsigned long pmd_to_hmm_pfn_flags(struct hmm_range *range,
 						 pmd_t pmd)
@@ -449,28 +536,27 @@ static int hmm_vma_handle_pmd(struct mm_walk *walk, unsigned long addr,
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	struct hmm_range *range = hmm_vma_walk->range;
-	unsigned long pfn, npages, i;
+	unsigned long pfn, npages;
 	unsigned int required_fault;
 	unsigned long cpu_flags;
 
 	npages = (end - addr) >> PAGE_SHIFT;
 	cpu_flags = pmd_to_hmm_pfn_flags(range, pmd);
-	required_fault =
+	/* A hole to collect is not faulted first, as at the pte level */
+	required_fault = hmm_migrate_huge_zero_hole(walk, pmd) ? 0 :
 		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, cpu_flags);
+	/*
+	 * Entries collected from a vanished page table are gone: rolled back
+	 * by hmm_pfns_fill_pmd(). A fault runs with nothing collected.
+	 */
 	if (required_fault) {
 		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
 		return hmm_record_fault(addr, end, required_fault, walk);
 	}
 
-	/* Entries collected from a vanished page table are gone */
-	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
-						end, hmm_pfns);
-
 	pfn = pmd_pfn(pmd) + ((addr & ~PMD_MASK) >> PAGE_SHIFT);
-	for (i = 0; addr < end; addr += PAGE_SIZE, i++, pfn++) {
-		hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
-		hmm_pfns[i] |= pfn | cpu_flags;
-	}
+	hmm_pfns_fill_pmd(hmm_vma_walk, hmm_pfns, npages, pfn, cpu_flags,
+			  HMM_PMD_FILL);
 	return 0;
 }
 #else /* CONFIG_TRANSPARENT_HUGEPAGE */
@@ -776,24 +862,17 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 			hmm_pfn_flags_order(PMD_SHIFT - PAGE_SHIFT);
 		unsigned long pfn = softleaf_to_pfn(entry) +
 			((start & ~PMD_MASK) >> PAGE_SHIFT);
-		unsigned long i;
 
 		if (softleaf_is_device_private_write(entry))
 			cpu_flags |= HMM_PFN_WRITE;
 
-		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk,
-							start, end,
-							hmm_pfns);
 		/*
 		 * Fully populate the PFN list though subsequent PFNs could be
 		 * inferred, because drivers which are not yet aware of large
 		 * folios probably do not support sparsely populated PFN lists.
 		 */
-		for (i = 0; addr < end; addr += PAGE_SIZE, i++, pfn++) {
-			hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
-			hmm_pfns[i] |= pfn | cpu_flags;
-		}
-
+		hmm_pfns_fill_pmd(hmm_vma_walk, hmm_pfns, npages, pfn,
+				  cpu_flags, HMM_PMD_FILL);
 		return 0;
 	}
 
@@ -817,12 +896,8 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 	 * which would mark migration holes.
 	 */
 	if (hmm_select_migrate(range)) {
-		unsigned long i;
-
-		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
-							hmm_pfns);
-		for (i = 0; addr < end; addr += PAGE_SIZE, i++)
-			hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+		hmm_pfns_fill_pmd(hmm_vma_walk, hmm_pfns, npages, 0, 0,
+				  HMM_PMD_CLEAR);
 		return 0;
 	}
 	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
@@ -834,17 +909,14 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	unsigned long npages = (end - start) >> PAGE_SHIFT;
-	unsigned long i;
 
 	/* As above: still an error once folios are collected */
 	if (__hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0))
 		return -EFAULT;
 	/* As above: when migrating, leave the entries empty */
 	if (hmm_select_migrate(hmm_vma_walk->range)) {
-		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
-							hmm_pfns);
-		for (i = 0; i < npages; i++)
-			hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+		hmm_pfns_fill_pmd(hmm_vma_walk, hmm_pfns, npages, 0, 0,
+				  HMM_PMD_CLEAR);
 		return 0;
 	}
 	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
@@ -935,9 +1007,9 @@ static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *h
 
 	/*
 	 * Only entries the walk visits again can hold a collected pfn: those of
-	 * a pmd range hmm_vma_walk_pmd() walks again (after goto again), by
-	 * hmm_pfns_fill() or the migration entry branch. The walk itself is
-	 * restarted only with nothing collected.
+	 * a pmd range hmm_vma_walk_pmd() walks again (after goto again), by the
+	 * pmd fill, hmm_pfns_fill() or the migration entry branch. The walk
+	 * itself is restarted only with nothing collected.
 	 */
 	if (!hmm_vma_walk->collected || !hmm_vma_walk->revisit)
 		return;
@@ -979,8 +1051,181 @@ static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      unsigned long end,
 					      unsigned long *hmm_pfn)
 {
-	/* Collection is implemented by later patches */
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct migrate_vma *migrate = range->migrate;
+	struct folio *fault_folio = NULL;
+	enum migrate_vma_info minfo;
+	struct folio *folio;
+	bool compound;
+	pmd_t pmd;
+	int r;
+
+	/* Do we want to migrate at all? */
+	minfo = hmm_select_migrate(range);
+	if (!minfo)
+		return 0;
+
+	HMM_ASSERT_PMD_LOCKED(hmm_vma_walk, true);
+
+	fault_folio = migrate->fault_page ?
+		page_folio(migrate->fault_page) : NULL;
+
+	/*
+	 * The caller holds the pmd lock and found a huge or device private
+	 * pmd; none and migration entries it handles itself.
+	 */
+	pmd = pmdp_get(pmdp);
+
+	/* Like at the pte level, NUMA hinting (protnone) pmds are migrated */
+	if (!(hmm_pfn[0] & HMM_PFN_VALID) &&
+	    !(pmd_trans_huge(pmd) && pmd_protnone(pmd) &&
+	      hmm_migrate_protnone(walk, pmd_uffd(pmd))))
+		goto out;
+
+	if (pmd_trans_huge(pmd)) {
+		folio = pmd_folio(pmd);
+		/*
+		 * A device coherent THP is not migrated: neither split_folio()
+		 * nor the split of an unmapped folio in migrate_vma_pages()
+		 * handles it (it isn't on the LRU; only device private pgmaps
+		 * are restored).
+		 */
+		if (folio_is_device_coherent(folio))
+			goto out;
+		if (!(minfo & MIGRATE_VMA_SELECT_SYSTEM))
+			goto out;
+		if (is_huge_zero_folio(folio)) {
+			/* Otherwise kept as reported, as at the pte level */
+			if (!hmm_migrate_huge_zero_hole(walk, pmd))
+				goto out;
+			/* Only hmm_pfns[] is written now, by hmm_pfns_fill() */
+			hmm_vma_walk->fill_npages = 0;
+			hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+			return hmm_pfns_fill(start, end, hmm_vma_walk, 0);
+		}
+		/* Only anonymous memory, as at the pte level */
+		if (!folio_test_anon(folio))
+			goto out;
+
+	} else if (!pmd_present(pmd)) {
+		const softleaf_t entry = softleaf_from_pmd(pmd);
+
+		if (!softleaf_is_device_private(entry))
+			goto out;
+
+		if (!(minfo & MIGRATE_VMA_SELECT_DEVICE_PRIVATE))
+			goto out;
+
+		folio = softleaf_to_folio(entry);
+		if (folio->pgmap->owner != migrate->pgmap_owner)
+			goto out;
+	} else {
+		VM_WARN_ON_ONCE(1);
+		goto out;
+	}
+
+	/* As at the pte level: a write that faults collects writable pages */
+	if (hmm_migrate_write_fault(range) &&
+	    !(pmd_trans_huge(pmd) ? pmd_write(pmd) :
+				    (hmm_pfn[0] & HMM_PFN_WRITE)))
+		goto out;
+
+	compound = thp_migration_supported() &&
+		   (minfo & MIGRATE_VMA_SELECT_COMPOUND) &&
+		   IS_ALIGNED(start, HPAGE_PMD_SIZE) &&
+		   IS_ALIGNED(end, HPAGE_PMD_SIZE);
+
+	/*
+	 * Not collected whole once the walk is bound to end with -EBUSY (see
+	 * hmm_migrate_stale()): the retry collects it.
+	 */
+	if (compound && hmm_migrate_stale(range))
+		goto out;
+
+	folio_get(folio);
+
+	/* Can't lock it: not migrated, the valid pfns stay as reported */
+	if (folio != fault_folio && unlikely(!folio_trylock(folio))) {
+		folio_put(folio);
+		return 0;
+	}
+
+	if (compound) {
+		struct page_vma_mapped_walk pvmw = {
+			.ptl = hmm_vma_walk->ptl,
+			.address = start,
+			.pmd = pmdp,
+			.vma = walk->vma,
+		};
+		bool writable = pmd_trans_huge(pmd) && pmd_write(pmd);
+
+		hmm_pfn[0] |= HMM_PFN_MIGRATE | HMM_PFN_COMPOUND;
+
+		r = set_pmd_migration_entry(&pvmw, folio_page(folio, 0));
+		if (r) {
+			hmm_pfn[0] &= ~(HMM_PFN_MIGRATE | HMM_PFN_COMPOUND);
+			goto split;	/* fall back to splitting the pmd */
+		}
+		/*
+		 * The migration entry is in place, and set_pmd_migration_entry()
+		 * flushed the TLB: only hmm_pfns[] is written now, the entries
+		 * after the first one cleared at the unlock.
+		 */
+		hmm_vma_walk->fill_op = HMM_PMD_CLEAR;
+		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+		/*
+		 * Collected; a protnone pmd was not reported valid before, nor
+		 * with its PMD map order
+		 */
+		hmm_pfn[0] |= HMM_PFN_VALID |
+			      hmm_pfn_flags_order(PMD_SHIFT - PAGE_SHIFT);
+		hmm_vma_walk->collected = true;
+		if (writable)
+			hmm_pfn[0] |= HMM_PFN_WRITE;
+	} else {
+		goto split;		/* fall back to splitting the pmd */
+	}
+
+out:
 	return 0;
+
+split:
+	/*
+	 * Unlocked for the split, which decides what is left for the
+	 * entries after the first one (see hmm_pfns_fill_pmd()).
+	 */
+	spin_unlock(hmm_vma_walk->ptl);
+	hmm_vma_walk->pmdlocked = false;
+
+	/*
+	 * folio_get() above took an extra reference. For the fault folio the
+	 * caller still holds a reference and the lock, which is the
+	 * precondition of __hmm_migrate_split_folio(), so drop the extra one.
+	 */
+	if (folio == fault_folio)
+		folio_put(folio);
+
+	/* Split failed: not migrated, the valid pfns stay as reported */
+	if (__hmm_migrate_split_folio(folio, migrate->fault_page)) {
+		hmm_vma_walk_pmd_fill(hmm_vma_walk);
+		return 0;
+	}
+
+	/* Re-walked as PTEs from start: drop the pmd-level output */
+	hmm_vma_walk->fill_op = HMM_PMD_CLEAR;
+	hmm_vma_walk_pmd_fill(hmm_vma_walk);
+	hmm_pfn[0] &= HMM_PFN_INOUT_FLAGS;
+
+	/*
+	 * With a notifier the split made the range stale: a re-walk would
+	 * collect nothing (see hmm_migrate_stale()), and nothing is left to
+	 * split in it. The walk ends with -EBUSY.
+	 */
+	if (hmm_migrate_stale(range))
+		return 0;
+
+	return HMM_MIGRATE_REWALK;
 }
 
 /*
@@ -1458,6 +1703,8 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 again:
 	hmm_vma_walk->revisit = revisit;
 	revisit = true;
+	/* Every pmd unlock completes what was left for it */
+	VM_WARN_ON_ONCE(hmm_vma_walk->fill_npages);
 	hmm_pfns = &range->hmm_pfns[(addr - range->start) >> PAGE_SHIFT];
 	hmm_vma_walk->ptelocked = false;
 	hmm_vma_walk->pmdlocked = false;
@@ -1543,6 +1790,10 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 					goto again;
 			}
 
+			/*
+			 * When migrating, only the first entry is filled under
+			 * the pmd lock (see hmm_pfns_fill_pmd()).
+			 */
 			r = hmm_vma_handle_pmd(walk, start, end, hmm_pfns_start, pmd);
 
 			/* If not migrating we are done */
@@ -1556,6 +1807,18 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 
 		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
 
+		/*
+		 * The huge pmd was split in place: walk the range again, now as
+		 * ptes, as after a pte-level split. With a notifier, the split's
+		 * invalidation is reported once at the end of the walk (see
+		 * hmm_range_fault_locked()). It may have been reached after a
+		 * pte-level split with addr past start, but it cleared
+		 * [start, end): walk all of it again.
+		 */
+		if (r == HMM_MIGRATE_REWALK) {
+			addr = start;
+			goto again;
+		}
 		return r;
 	}
 
@@ -1930,6 +2193,12 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 			ret =  -EBUSY;
 			break;
 		}
+		/*
+		 * The walk is (re)started only with nothing collected: faults
+		 * run only then (see hmm_pte_need_fault()). The rollback relies
+		 * on it, see hmm_vma_handle_migrate_prepare_rollback().
+		 */
+		VM_WARN_ON_ONCE(hmm_vma_walk.collected);
 		ret = walk_page_range(mm, hmm_vma_walk.last, range->end,
 				      &hmm_walk_ops, &hmm_vma_walk);
 		/*
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index be176412a2ac..d37648813380 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -888,10 +888,14 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 	if (userfaultfd_missing(vma))
 		goto unlock_abort;
 
-	if (is_huge_zero_pmd(*pmdp))
+	if (is_huge_zero_pmd(*pmdp)) {
+		/* A huge zero page may have become uffd protected meanwhile */
+		if (userfaultfd_protected(vma) && pmd_uffd(*pmdp))
+			goto unlock_abort;
 		flush = true;
-	else if (!pmd_none(*pmdp))
+	} else if (!pmd_none(*pmdp)) {
 		goto unlock_abort;
+	}
 
 	add_mm_counter(vma->vm_mm, MM_ANONPAGES, HPAGE_PMD_NR);
 	folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
-- 
2.55.0

