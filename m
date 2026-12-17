Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CC4606A322
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GTmXTE2O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9070310FE07;
	Thu, 17 Dec 2026 04:43:35 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EB8E10F5B7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482584;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
 b=GTmXTE2O1ULVNAgXpzF3k0OXgoxAyd6kwU3lEF87P3A7WM+L0Nat8zFjCLRTCy6kSzLXXp
 +Rdxr797yo8W2N7vo4CSr3ZgN61myeYnpAtoJAbX6YmazueqNibQWAInlBCNxyRwFxfmat
 FVO2Hu2GEJkbmr7K8QkV1aegnppG3/w=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-32-lcggd9XdP1yW72BUJ9csyw-1; Thu, 17 Dec 2026 04:43:02 +0000
X-MC-Unique: lcggd9XdP1yW72BUJ9csyw-1
X-Mimecast-MFC-AGG-ID: lcggd9XdP1yW72BUJ9csyw_1797482581
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-5be48f8ead6so97820e87.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482580; x=1798087380;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
 b=uw4hzzui0mzL6avmMkKguWXOJCdFCTxba8pSmFxzrduRtVZAtHRETneW7YHyot651a
 vT8C3HQury8q4JQKeTRR8QugfUvbmOcAKWvE4oq6TB3d6esGekn0XaHm333M/IUPcjF6
 zwcJzcVWITZGGagcz22NZYAV9oOlYOTbmT3ErM2X1UPqOD6LrBxP5Y+hzhdFbs7tzqtg
 NLXbtjLfVbc+/0tPGA7eG3gMOK1N04IYGF+j3bArfZ/aT+p+FDYAKdqwfLRDgX9qZLqp
 TbPNSPB9cvuAgcHQ3i9DHosGAAkPC5h9F1xjbkB8Zu9rMKD11CtyHxefpzujUvZ0HLsw
 pbhA==
X-Gm-Message-State: AB4q+uFJec2QKCrhEh0NtoP1J+V5YC0Kgi8ssIXuZ+OSCnKeiaSznUWS
 p4tUgRXTPSLJahyFrkLcjrfluSwnuhypij6UeKhqVxTG2XDn8WggyVQx90TomT7pG/F9iUZJu2Z
 7YYyZv5oHBc8J3d5EgW2bYsheasAs2/54zYfGx0Dgzc9mjWW5o2Mjgqo8I3DOUwG8rtwC
X-Gm-Gg: AZFdTZdc5mAkYHOk2cL/0ATveO2GKbn2MbUNkZG45Hau6rM1VoFXWVDKdiBfCiSMSC3
 I4WqQ51lrpa7TzBlt6MgDKjF5ka2CPoqBLBmf3ujr1I0Bea+3UADzIArIbuMBM6ob8l0P+izqdo
 6/sBpU7j2FzjlOl2/G5xa3Ef9noSWdLblZYCmUly6RKUdVfKZwK6jL/diH/FfBynJBwni6SHh55
 zUh+J8mdRFtLTYfsmoYAGVLHKjKxCD17W06j13aTCdRxqn+2B6KTBbc9qVTaTH5IFZ7ufIGVwfb
 rbz8tm9HZVRlISF8RRPjUMucRIDSRlBMzOyILqIYDq6uZ/rbHdaXCPrSy4cf6NZg7Lqi1FfegoT
 la9OGqUQBWizM/XY4CBw9fxnlzKqqMXrG1mKD2UYfHNwf3zFcBVk4FcrtzvFMyBR5Ke5VhQTNHG
 KADagT
X-Received: by 2002:a05:6512:3e04:b0:5c3:bbf6:48ad with SMTP id
 2adb3069b0e04-5c55af1a5e0mr188241e87.59.1797482580640; 
 Wed, 16 Dec 2026 20:43:00 -0800 (PST)
X-Received: by 2002:a05:6512:3e04:b0:5c3:bbf6:48ad with SMTP id
 2adb3069b0e04-5c55af1a5e0mr188216e87.59.1797482580153; 
 Wed, 16 Dec 2026 20:43:00 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:42:59 -0800 (PST)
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
Subject: [PATCH v19 08/19] mm/hmm: add lazy MMU mode support for migration in
 HMM pagewalk
Date: Thu, 17 Dec 2026 06:41:57 +0200
Message-ID: <20261217044208.3464597-9-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5KZoLwgM2ueUZl8rOlQp1nAQKTN3Bzoo_ZcpA7xfT3U_1797482581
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
 mm/hmm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/hmm.c b/mm/hmm.c
index 1a2265d0a081..6600aac21ecd 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -161,6 +161,7 @@ static inline void hmm_vma_walk_pte_unmap(struct hmm_vma_walk *hmm_vma_walk,
 					  pte_t *ptep)
 {
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
@@ -1840,6 +1841,7 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 	if (minfo) {
 		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
 		if (ptep) {
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
 			r = hmm_migrate_fault_ahead(walk, addr, end, ptep,
 						    hmm_pfns);
@@ -1882,6 +1884,7 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 						   &hmm_vma_walk->ptl);
 			if (!ptep)
 				goto again;
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
 			if (r == HMM_MIGRATE_REWALK)
 				goto retry;
-- 
2.55.0

