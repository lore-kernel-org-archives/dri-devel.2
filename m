Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D9F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X3M75AJf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E70C610FD67;
	Tue, 15 Dec 2026 10:36:36 +0000 (UTC)
X-Greylist: delayed 395 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 10:36:30 UTC
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A05A210FD67
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:36:30 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=7a5qtq/t5fT9Okx+5DvnMyjjcX1ztOA+Zni/ZjSWVzg=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330988; v=1; x=1797935788;
 b=X3M75AJfUrt3JD/WpBvG+6/+iT7ZG5A+d8YCxwZJIAbt44n4D9Ss/ueiUykOShiJ5l425XYP
 VgkZfi+ZDtMfPdbr50aAtCxagU5w6mm6r14X0EXsnPK7sqdy13x14C63cvTxIlRfzPA3g6qNPe3
 A9yjoWXNro+Xi7Qw05cVNLcc=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 085cfa0aa7be9232;
 Tue, 15 Dec 2026 10:30:20 +0000
X-Mizu-Trace-ID: 085cfa0aa7be9232
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:38 +0800
Subject: [PATCH 2/3] mm/memfd: charge shmem memfd folios to the mapping owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-2-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2049;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=giifb1TriHn5EI2s/tVS3MopBAp4CQalA/HkgipsoaU=;
 b=MT5KzHwpaVvbA2mE1IseTFw7EQOj3fAplAvj1jcyOyvrXv1AszvLNqPvF3U2b37WkwleKgG4u
 sdPXGJCeEMxBKBD9EZ87AUexSNrH6bggSS/1lmwwoIModm2ro9+z81e
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

When a shmem-backed memfd is mapped with IOMMU_IOAS_MAP_FILE and
populated on first access, memfd_alloc_folio() calls shmem_read_folio().
That path has no vma and no faulting task, so shmem_get_folio_gfp()
derives fault_mm as NULL and the newly allocated folio is charged with
mem_cgroup_charge(folio, NULL, gfp), which falls back to current->mm.
For a kernel thread, current->mm is NULL, so the charge lands in
root_mem_cgroup and the owner's memory.max is bypassed.

memfd_alloc_folio() already receives the mm that owns the mapping from
memfd_pin_folios(). Derive its memcg and run shmem_read_folio() inside a
set_active_memcg() scope, so the charge no longer depends on current->mm.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/memfd.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/memfd.c b/mm/memfd.c
index 5247001cd301..a151699cbdc5 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -18,6 +18,8 @@
 #include <linux/shmem_fs.h>
 #include <linux/memfd.h>
 #include <linux/pid_namespace.h>
+#include <linux/memcontrol.h>
+#include <linux/sched/mm.h>
 #include <uapi/linux/memfd.h>
 #include "internal.h"
 #include "swap.h"
@@ -75,8 +77,9 @@ static void memfd_tag_pins(struct xa_state *xas)
 struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 				struct mm_struct *mm)
 {
-#ifdef CONFIG_HUGETLB_PAGE
+	struct mem_cgroup *memcg, *old_memcg;
 	struct folio *folio;
+#ifdef CONFIG_HUGETLB_PAGE
 	gfp_t gfp_mask;
 
 	if (is_file_hugepages(memfd)) {
@@ -170,7 +173,13 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 		return ERR_PTR(err);
 	}
 #endif
-	return shmem_read_folio(memfd->f_mapping, idx);
+
+	memcg = get_mem_cgroup_from_mm(mm);
+	old_memcg = set_active_memcg(memcg);
+	folio = shmem_read_folio(memfd->f_mapping, idx);
+	set_active_memcg(old_memcg);
+	mem_cgroup_put(memcg);
+	return folio;
 }
 
 /*

-- 
2.54.0

