Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6CC606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VPTr571P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B9E810E7ED;
	Tue,  1 Dec 2026 04:56:22 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4808810E56E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100975;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kaDNJrRATxOTgfRuN0SnyrIe4qwAfJ6nbcYHiUlef6c=;
 b=VPTr571Pb/EYZKy9mgsTnJLz1nV52hf4QDTSq7/5//0OLSMicEy2hH1hEpto0Z9uGNnLl9
 Wu2p8CT1RihX79Z6Os7138TnTMRs0IEm93uYP9gtY5I/olmgzyedlzS5dtLHlZlgYsdlCf
 GgmTxDKHtgP084epyT7Ru0qOF6NjHU0=
X-MC-Rep: binary re single
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-466-VnZ4vvioOoKG1u1N_zzjMA-1; Tue, 1 Dec 2026 04:56:12 +0000
X-MC-Unique: VnZ4vvioOoKG1u1N_zzjMA-1
X-Mimecast-MFC-AGG-ID: VnZ4vvioOoKG1u1N_zzjMA_1796100971
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-5bff4099b52so4761498e87.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:56:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100971; x=1796705771;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kaDNJrRATxOTgfRuN0SnyrIe4qwAfJ6nbcYHiUlef6c=;
 b=aWnA4WLuhGUZ4kMxo+/OVibQMxjsUoFNZgcvaVWmhwyWNG/S2OBDDXENG79lYZnvw8
 PSp3nigXcnhV9X4eZcMMNnY9mMyQA/+ltb7zyrbbkTHADXV6bIslGXOVRNryKG1vr5CC
 iBzGfjFmMfJA0GQtFDhqvdQ06Hb9QsdsDSR6ryT7JtxZIjBqeNZRwlpoZRQX7xmTsLhN
 PnmtsQofOB/Q1vibOXEPxK0gac7/gi1hN3GVaRcQW3ljYou8QD2acBGbOTVyFJPgw0XQ
 bWp1d+qayIvySz+6HsjRjZ7vbQ86asiew7Z8nAWjlWn9I5nP0JiyncEx7YLxowElDbXY
 uzAg==
X-Gm-Message-State: APuU4Z+kYbNjS4U/j7HsuF2TtaecZHe2w3hXDYH/dT4wQNmwb08XjH4l
 /7MNOjYXIF8nd9Y5UeDMTeqp3Y+TjnET3vSw4+ygkv8KLc2m/PWh55AqjQcLmkBf3+yNwEpgHNI
 k8SlOT3h9cDE2zBzPJRF+I3jH6t17PkJsQ6iklwlHrmezPs9c85Cx6hvKp9qNtJ2r3qIG
X-Gm-Gg: AZFdTZfmeQQ2Eb9uC1jOf8VEODZ5j4HcsJzM8cNhGUiNJjmxJ159ipO0leTJtUvyVF8
 hVdFta6Y7qCpbg7cMk97gcP6QVnzWpnkwHugPXMOSctVkhT056h7ppwxrU+av7TXirHaw8y2T/l
 KyLpqzyXPXyrUSm3XDCrGRpZSuAeERvyo+5qmLRMJ32ZnagM7r4Zkd0d6tt18EiCT8/Qneo4Jun
 GzNKKj4TzsnmLoaXLwfm/iOUN+0XOaxRGSIQr1lH1qNQK7GNDGZJkAEixSgg3jJVJdBSqpqS9kE
 uEdN6jXyOfgjvnG1Sq9K1D/ow+fvCgbhZ8HWIRQF1PbD7ZwOu7XgTDcSbROaKou4RRF5uXxB2od
 L+Fdo9ypwiYqxUfZEjjuOjbrVyW0zfER3UKhVnBqJuuoEoRI10YV9OlpFWWq97n7Gjy8Z1Q==
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr10865432e87.4.1796100971000; 
 Mon, 30 Nov 2026 20:56:11 -0800 (PST)
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr10865421e87.4.1796100970556; 
 Mon, 30 Nov 2026 20:56:10 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:56:10 -0800 (PST)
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
Subject: [PATCH v18 07/14] mm/hmm: migrate collection in HMM pagewalk - pmd
 level
Date: Tue,  1 Dec 2026 06:55:24 +0200
Message-ID: <20261201045531.3622535-8-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VeoZPs-3ubz3xDmbTe8xRHR3aR-oYq9ry4GlA8e1xUs_1796100971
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

Implement the needed hmm_vma_handle_migrate_prepare_pmd() function
which is mostly carried over from migrate_device.c's
migrate_vma_collect_huge_pmd() function.

With HMM pagewalk based migration, the idea is that
hmm_vma_handle_*() are responsible for faulting, and the pfn
collecting part. hmm_vma_handle_migrate_prepare*() do the
migration decisions (with HMM_PFN_MIGRATE), possibly split
folios, and insert migration ptes/pmds.

Locking follows the same rules as at the pte level (see the previous
commit): only anonymous THPs are collected, and when faulting only ones
mapped by this process alone; the folio is only trylocked, a PMD-mapped
THP is collected whole behind its pmd migration entry, and when faulting
a swapcache folio still referenced by other swap entries is not
collected. On a trylock or split failure the valid pfns are kept and
nothing is migrated.

HMM pagewalk based migration is enabled in later commit, for now
hmm_select_migrate() returns MIGRATE_VMA_SELECT_NONE. The old
migrate_vma_collect_huge_pmd() is removed then. A uffd-protected huge
zero pmd is not collected, as at the pte level.

Also avoid the problems present in the migrate_vma_collect_huge_pmd()
split fallback path this HMM path supersedes:

      - extra refcount for fault_folio makes split_folio() fail
      - wrong folio unlocked after split_folio()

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
 mm/hmm.c | 162 ++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 161 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 359ed7c16f29..8a2197a4db5a 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -86,6 +86,9 @@ struct hmm_vma_walk {
 #define HMM_ASSERT_PTE_LOCKED(hmm_vma_walk, locked)		\
 	WARN_ON_ONCE((hmm_vma_walk)->ptelocked != (locked))
 
+#define HMM_ASSERT_PMD_LOCKED(hmm_vma_walk, locked)		\
+	WARN_ON_ONCE((hmm_vma_walk)->pmdlocked != (locked))
+
 #define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
 	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
 		     (hmm_vma_walk)->pmdlocked)
@@ -714,8 +717,154 @@ static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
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
+	unsigned long i;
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
+	    !(pmd_trans_huge(pmd) && pmd_protnone(pmd)))
+		goto out;
+
+	if (pmd_trans_huge(pmd)) {
+		folio = pmd_folio(pmd);
+		/* Like at the pte level */
+		if (folio_is_device_coherent(folio)) {
+			if (!(minfo & MIGRATE_VMA_SELECT_DEVICE_COHERENT) ||
+			    folio->pgmap->owner != migrate->pgmap_owner)
+				goto out;
+		} else {
+			if (!(minfo & MIGRATE_VMA_SELECT_SYSTEM))
+				goto out;
+			if (is_huge_zero_folio(folio)) {
+				/* See the pte level: keep a uffd-protected zero page */
+				if (userfaultfd_protected(walk->vma) &&
+				    pmd_uffd(pmd))
+					goto out;
+				return hmm_pfns_fill(start, end, hmm_vma_walk, 0);
+			}
+		}
+		/* Only anonymous memory, as at the pte level */
+		if (!folio_test_anon(folio))
+			goto out;
+		if (!hmm_migrate_collectable(range, folio_page(folio, 0),
+					     fault_folio))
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
+		if (!hmm_migrate_collectable(range, folio_page(folio, 0),
+					     fault_folio))
+			goto out;
+	} else {
+		VM_WARN_ON_ONCE(1);
+		goto out;
+	}
+
+	folio_get(folio);
+
+	/* Can't lock it: not migrated, the valid pfns stay as reported */
+	if (folio != fault_folio && unlikely(!folio_trylock(folio))) {
+		folio_put(folio);
+		return 0;
+	}
+
+	/* Swapcache folio still referenced elsewhere: see the pte level */
+	if ((range->default_flags & HMM_PFN_REQ_FAULT) &&
+	    folio_test_swapcache(folio) && !folio_free_swap(folio)) {
+		if (folio != fault_folio)
+			folio_unlock(folio);
+		folio_put(folio);
+		return 0;
+	}
+
+	if (thp_migration_supported() &&
+	    (minfo & MIGRATE_VMA_SELECT_COMPOUND) &&
+	    (IS_ALIGNED(start, HPAGE_PMD_SIZE) &&
+	     IS_ALIGNED(end, HPAGE_PMD_SIZE))) {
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
+		/* Collected; a protnone pmd was not reported valid before */
+		hmm_pfn[0] |= HMM_PFN_VALID;
+		if (writable)
+			hmm_pfn[0] |= HMM_PFN_WRITE;
+		for (i = 1, start += PAGE_SIZE; start < end; start += PAGE_SIZE, i++)
+			hmm_pfn[i] &= HMM_PFN_INOUT_FLAGS;
+
+	} else {
+		goto split;		/* fall back to splitting the pmd */
+	}
+
+out:
 	return 0;
+
+split:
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
+	if (__hmm_migrate_split_folio(folio, migrate->fault_page))
+		return 0;
+
+	/* Re-walked as PTEs from start: drop the pmd-level output */
+	for (i = 0; i < (end - start) >> PAGE_SHIFT; i++)
+		hmm_pfn[i] &= HMM_PFN_INOUT_FLAGS;
+
+	hmm_vma_walk->last = start;
+	return -EBUSY;
 }
 
 /*
@@ -1194,6 +1343,17 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 			hmm_vma_walk->pmdlocked = false;
 		}
 
+		/*
+		 * hmm_vma_handle_migrate_prepare_pmd() splits the huge pmd in
+		 * place when needed and returns -EBUSY to walk the range again
+		 * as PTEs. Without a notifier that happens in the retry loop of
+		 * hmm_range_fault_locked(). With a notifier, the split's
+		 * MMU_NOTIFY_CLEAR invalidation ends the walk with -EBUSY: the
+		 * caller aborts and retries the range under its own retry policy
+		 * (timeout), at the cost of one extra pass per huge pmd split.
+		 * That is every collected THP not migrated whole with
+		 * MIGRATE_VMA_SELECT_COMPOUND.
+		 */
 		return r;
 	}
 
-- 
2.55.0

