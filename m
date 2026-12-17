Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E02606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VqRHBwOw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68FD6112D50;
	Thu, 17 Dec 2026 08:02:22 +0000 (UTC)
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DAA910E990
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:02:15 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=24QhpWvum6DPOHsxi4P0+VkkeSCAmIJOtX6an49BR0U=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494534; v=1; x=1798099334;
 b=VqRHBwOw/0YS9gpWkLUKJLhr6RXW/jWCUiOdtree7JWbYDHvt13DSJb2PcxDdu9HE+EBq5PX
 GU2vgc2F2A48xVqiVGhorcS4TYi2423wBOIZLLcz2e/ZZuyK7/u072KoqLcy5P45L3EI+8jZ4Wg
 5yr1TNGoA5N12qsJEOJVtPa4=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id b5b61dad513a4685;
 Thu, 17 Dec 2026 08:02:12 +0000
X-Mizu-Trace-ID: b5b61dad513a4685
X-Migadu-Flow: FLOW_OUT
Message-ID: <ced5c32e-2d5f-4bf9-b97c-0e063fea38ad@linux.dev>
Date: Thu, 17 Dec 2026 16:02:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, Hongfu Li <lihongfu@kylinos.cn>,
 media-ci@linuxtv.org
Subject: Re: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
To: sashiko-reviews@lists.linux.dev, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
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
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
 <sashiko-outbox-272770@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-272770@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/16/26 18:37, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: root_h_cgroup fallback in hugetlb_cgroup_from_mm() bypasses
>    limits
> --
>
> commit 0e8b7876cefb8cc561d577cf657073e58370e6df
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> mm/hugetlb_cgroup: fall back to root when the mm has no owner
>
> This commit changes hugetlb_cgroup_from_mm() to return root_h_cgroup instead
> of NULL when mm->owner is NULL, and removes the resulting NULL check in
> __hugetlb_cgroup_charge_cgroup().
>
>> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
>> index 67446ad417571..51a62f4c4f09b 100644
>> --- a/mm/hugetlb_cgroup.c
>> +++ b/mm/hugetlb_cgroup.c
>> @@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
>>   	if (mm)
>>   		task = rcu_dereference(mm->owner);
>>   #endif
>> -	return task ? hugetlb_cgroup_from_task(task) : NULL;
>> +	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
>>   }
>>   
>>   static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>> @@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>>   again:
>>   	rcu_read_lock();
>>   	h_cg = hugetlb_cgroup_from_mm(mm);
>> -	if (!h_cg) {
>> -		rcu_read_unlock();
>> -		ret = -ENOMEM;
>> -		goto done;
>> -	}
>>   	if (!css_tryget(&h_cg->css)) {
>>   		rcu_read_unlock();
>>   		goto again;
> [Severity: High]
> Does falling back to root_h_cgroup allow an unprivileged process to bypass
> hugetlb cgroup limits?
>
> Commit 5e8c440eea2e ("mm/hugetlb_cgroup: charge faults to mm->owner")
> deliberately failed the charge when mm->owner is NULL because root_h_cgroup
> cannot have limits set (hugetlb_cgroup_write() rejects root with -EINVAL).
>
> A confined process can create a hugetlb memfd, fork a child that maps it
> with MAP_SHARED | MAP_NORESERVE, and hold the child's mm_users across
> process_vm_writev() while the child exits.  mm_update_next_owner() then
> clears mm->owner to NULL while the mm and VMA remain alive.
>
> Subsequent remote faults (pin_user_pages_remote() -> hugetlb_no_page() ->
> alloc_hugetlb_folio()) charge root_h_cgroup and populate the shared memfd
> page cache, letting the parent use those hugepages with zero charge to its
> cgroup and exhaust the global hugetlb pool.
>
> For the iommufd case described in the commit message, userspace can already
> transfer pages->source_mm across exec or fd handoff via
> IOMMU_IOAS_CHANGE_PROCESS instead of falling back to root_h_cgroup globally.

Patch 3/3 does not match the behavior introduced by commit 5e8c440eea2e
("mm/hugetlb_cgroup: charge faults to mm->owner"), which deliberately
fails the charge when mm->owner is NULL. I will drop patch 3/3 in v2.

-- 
Best regards,
Hongfu

