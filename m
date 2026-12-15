Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613A1606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHpRGbjN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C525010E1AE;
	Tue, 15 Dec 2026 10:37:17 +0000 (UTC)
Received: from mta0.migadu.com (out-163.mta0.migadu.com [91.218.175.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00BD710E282
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:37:11 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=/IDlpU36lyJT95bX+RgLqcebJW+dRX0oMu+R6gpXmhQ=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797331029; v=1; x=1797935829;
 b=cHpRGbjNQ4/yOwHI+2tB/jdrymlx5CIfBDeZzvUjmvMb+G0IW3L+bIn87NDzY3SjFeYhqQ+t
 EQyPxMd/ibiWa9iNPS54pgrsCYqQaELSz3YDA12dv0TCtMFXQ0Y1o78ZrOU7nAKLP/+NPQknocz
 CWRx7LKvp5jrTUsPh9SwuDH8=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 45e68bae0576a9c0;
 Tue, 15 Dec 2026 10:30:38 +0000
X-Mizu-Trace-ID: 45e68bae0576a9c0
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:39 +0800
Subject: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=1977;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=gPRe4z7KAudLuvh51LycXjlNsi7gOuuJ/gWFo2tEZ54=;
 b=IBYo14jhzIH+LjuWmRoqRDEKoPZTDIEMvUygNKn/f/zNtYs6hJFtFOg0xaSdABEt4M747/Cmg
 qbROWmtC0lxDdEkFDKS+Kz4Md21/PlxPKpnqYdeTUjuAorve7YiFTdh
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

When the mm has no owner, hugetlb_cgroup_from_mm() returns NULL and
__hugetlb_cgroup_charge_cgroup() fails with -ENOMEM.
mm_update_next_owner() clears mm->owner when the owner exits or execs
and no other task can take over the mm. The mm_struct can still outlive
its owner because other references keep it alive: iommufd records the mm
that set up an IOMMU_IOAS_MAP_FILE mapping in iopt_pages->source_mm,
held with mmgrab(), and passes it to the allocation when a kernel thread
populates the mapping. The mapping can outlive the process that created
it, for example when that process exits after the iommufd and mdev fds
were inherited or passed to another process, or when it execs with those
fds still open, leaving source_mm without an owner.

For such a mapping, the charge would fail with -ENOMEM even though the
mapping can still be used. Fall back to root_h_cgroup for the hugetlb
cgroup charge, and drop the now unreachable NULL check in
__hugetlb_cgroup_charge_cgroup().

Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/hugetlb_cgroup.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad41757..51a62f4c4f09 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
 	if (mm)
 		task = rcu_dereference(mm->owner);
 #endif
-	return task ? hugetlb_cgroup_from_task(task) : NULL;
+	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
 }
 
 static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
@@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 again:
 	rcu_read_lock();
 	h_cg = hugetlb_cgroup_from_mm(mm);
-	if (!h_cg) {
-		rcu_read_unlock();
-		ret = -ENOMEM;
-		goto done;
-	}
 	if (!css_tryget(&h_cg->css)) {
 		rcu_read_unlock();
 		goto again;

-- 
2.54.0

