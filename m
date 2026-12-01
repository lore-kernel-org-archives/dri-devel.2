Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65553606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OS5zWwIM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B957810E56E;
	Tue,  1 Dec 2026 04:56:24 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C02610E56A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100978;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
 b=OS5zWwIMDVOf7J5jc4v+LTqux3xlCCT4V/kjEpLmN+g7jlBlFqKa5oJorAnuWXbI+QMQYV
 C1Tya/kP4dbDcLBD75wg+huItrGghk8qBmx5Ql74hToTxeLfVFWquZY3ohpO8Fd4UmN4ai
 Zg+NvIg0hoLBctkLp6DZbvpJaYt1Rng=
X-MC-Rep: binary re single
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-iB_vC9E0OKuAmtWLB0pCMg-1; Tue, 1 Dec 2026 04:56:15 +0000
X-MC-Unique: iB_vC9E0OKuAmtWLB0pCMg-1
X-Mimecast-MFC-AGG-ID: iB_vC9E0OKuAmtWLB0pCMg_1796100974
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-3acd4b46482so8577031fa.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:56:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100974; x=1796705774;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
 b=jg5to1FzZpgkKmMYyppCQlakCaxcki3CT4LN/EPpU0vbmBphAicTQGYapj0E5qeTSW
 Y+J0u9PbQnjzYOyUQ3bPuW7MN+uOtAn0dXSJBY9vY13BaTo0SWjiWKgNo9xBivWH+DDL
 KD44/XNLYT2BLCjz2ZM5VqdVjO5KPkuG2YMm3KhuVJsWhrOin/szPmFkXxyrSXiZU5UI
 R79kWsRUEZto/jjTnSBeA24UJk/mnM0R+RSii84Nu+cHLe3MXln+3v49k+DKOqVZX77q
 2dqPUJS7/LJ7d7ydYtD9kP+udsZ9SWtG1bNLvyGR6SROeIbGsnGntKj8nYcopPEytt21
 Iqlg==
X-Gm-Message-State: APuU4Z+jninmJz0SUi2EI6RoigNYr2mQAntur0Q9FPb3vCtsC9FI41CR
 R1Ufp66jixAobqaiswCG99mt2qUR87dYSAWLmACxMtFyr7kmxfNZ0rOsz8PBK39NrlfWJgfSuzt
 lWEwL8dszz2V3d5byFUaghR3BLGvA6LJl3SMQ1f6+T+GFVEoJKDVGFLcEL4B/d4Q0ID0T
X-Gm-Gg: AZFdTZcdlksfCfN0lpNmuYo+no9EGaRHX8fNZ6IqBeeQjVznHW5ezu/uPYPrsMCAu77
 5I9nzsNE4UO9z1ubffWzD25BufC2HdmTYg3vUl/MWcHS9K45uRYRXdmXjxMjRKyqUtCFf3e9OQl
 wkWocT4E/5mdE0Me/7JXLDS+EsNdYA7z9p5lwWxihSOvrALMZRlesIcNVhCdNMgHRjQ77y5WAsZ
 cpv+bBBhV4iSWdhE8i4l/NmeuwQFQ5ESEFIJG94bO8/4k4ZJ5tjcW52E9/KZiB/DBFsm/CqC5hR
 QmvsNDcQElUhGpSWljDirzBdZ7c3yGVNBAkkz/Ze/U2owNEr6ln6RSfxqHWxJyPVKDfrDBqSAMm
 ZL6U7WTdUUoPulWjExqfP+z1gaoYboG3CBDXSbV9Az5gDO6JeElPgx4LDShd7Y9lTzs9GFA==
X-Received: by 2002:a05:6512:6c6:b0:5c0:d102:837c with SMTP id
 2adb3069b0e04-5c1bc7ca42emr11281623e87.29.1796100974285; 
 Mon, 30 Nov 2026 20:56:14 -0800 (PST)
X-Received: by 2002:a05:6512:6c6:b0:5c0:d102:837c with SMTP id
 2adb3069b0e04-5c1bc7ca42emr11281615e87.29.1796100973807; 
 Mon, 30 Nov 2026 20:56:13 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:56:12 -0800 (PST)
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
Subject: [PATCH v18 08/14] mm/hmm: add lazy MMU mode support for migration in
 HMM pagewalk
Date: Tue,  1 Dec 2026 06:55:25 +0200
Message-ID: <20261201045531.3622535-9-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zJZBwipimqaRpOSSCrU8eY_TxcTpD-TvkcW6xCKorFw_1796100974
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

Add calls to lazy_mmu_mode_enable() and lazy_mmu_mode_disable()
while doing migration.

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
 mm/hmm.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 8a2197a4db5a..d2f5909940d3 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -431,6 +431,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 		/* Report error for everything else */
 
 		if (hmm_vma_walk->ptelocked) {
+			lazy_mmu_mode_disable();
 			pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 			hmm_vma_walk->ptelocked = false;
 		} else {
@@ -454,6 +455,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	    !is_zero_pfn(pte_pfn(pte))) {
 		if (hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0)) {
 			if (hmm_vma_walk->ptelocked) {
+				lazy_mmu_mode_disable();
 				pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 				hmm_vma_walk->ptelocked = false;
 			} else {
@@ -476,6 +478,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 
 fault:
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
@@ -629,6 +632,7 @@ static int hmm_migrate_split_folio(struct folio *folio,
 		locked = folio_trylock(folio);
 	}
 
+	lazy_mmu_mode_disable();
 	pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 	hmm_vma_walk->ptelocked = false;
 
@@ -1376,8 +1380,10 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 
 	if (minfo) {
 		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
-		if (ptep)
+		if (ptep) {
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
+		}
 	} else {
 		ptep = pte_offset_map(pmdp, addr);
 	}
@@ -1435,6 +1441,7 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 		flush_tlb_range(walk->vma, start, addr);
 
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep - 1, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
-- 
2.55.0

