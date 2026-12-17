Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7090E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dx4dIAFJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9B3810E288;
	Thu, 17 Dec 2026 07:55:28 +0000 (UTC)
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 756D910E288
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:55:22 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=2m+k4/KVNfqT92Wt8LqVmfjACsV+dFfoFZMdm3ZwI+M=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494120; v=1; x=1798098920;
 b=Dx4dIAFJGL+f8Yt1rS6WwneOV2tKJp7bonuaId3iUmqv57HLiGTeEXpk8MzA7Amnwu6aWaqG
 QWCWcoXuDpznpLCoBTS0bi6vN7UIGEeBa+kga9C4DWqv0hbL/8zXdEV/e3Gt2yS0z4SIseBNN0S
 DPe3ZtWjjReNso0lZ8EJs5p4=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 97a9cc899d2b8fd8;
 Thu, 17 Dec 2026 07:55:15 +0000
X-Mizu-Trace-ID: 97a9cc899d2b8fd8
X-Migadu-Flow: FLOW_OUT
Message-ID: <b3f96316-d571-4e17-a5ee-2365d222c135@linux.dev>
Date: Thu, 17 Dec 2026 15:55:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, Hongfu Li <lihongfu@kylinos.cn>,
 media-ci@linuxtv.org
Subject: Re: [PATCH 1/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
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
 <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
 <sashiko-outbox-272768@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-272768@kernel.org>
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
> - [High] iommufd: exited source_mm in pin_memfd_pages() breaks or
>    bypasses cgroups
> --
>
> commit 4b7f48a1559f9d97d9f8ce4e6ddae05c0bf28d0a
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> iommufd: charge memfd folios to the mapping owner's cgroups
>
> This commit threads an mm_struct pointer through memfd_pin_folios(),
> memfd_alloc_folio(), hugetlb_reserve_pages(), and
> alloc_hugetlb_folio_reserve() so iommufd can charge hugetlb memfd
> allocations to pages->source_mm rather than current->mm.
>
>> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
>> index fcdbde007a9ab..2ecf30917823e 100644
>> --- a/drivers/iommu/iommufd/pages.c
>> +++ b/drivers/iommu/iommufd/pages.c
> [ ... ]
>> @@ -838,8 +839,8 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
>>   	 * we can compute npages pinned, and avoid looping over folios here
>>   	 * if upages == NULL.
>>   	 */
>> -	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
>> -				   nfolios, &offset);
>> +	nfolios = memfd_pin_folios(user->file, pages->source_mm, start, end,
>> +				   user->ufolios, nfolios, &offset);
>>   	if (nfolios <= 0)
>>   		return nfolios;
> [Severity: High]
> Can pin_memfd_pages() pass an exited pages->source_mm here and either fail
> pinning with -ENOMEM or charge root_mem_cgroup instead of the confined
> cgroup?
>
> iopt_alloc_pages() only holds mmgrab() on pages->source_mm, and
> pfn_reader_user_pin() skips mmget_not_zero(pages->source_mm) when user->file
> is set.  If a confined child maps an unpopulated memfd and exits,
> mm_update_next_owner() clears pages->source_mm->owner to NULL.
>
> On later pinning, get_mem_cgroup_from_mm() sees a non-NULL mm with a NULL
> owner and charges root_mem_cgroup instead of falling back to current->mm,
> bypassing memory.max.  With CONFIG_CGROUP_HUGETLB and CONFIG_MEMCG enabled,
> hugetlb_cgroup_from_mm() returns NULL and fails pinning with -ENOMEM.
>
> The later commit "mm/hugetlb_cgroup: fall back to root when the mm has no
> owner" avoids the -ENOMEM by charging root_h_cgroup, which leaves the
> root_mem_cgroup bypass unfixed and extends the same bypass to
> hugetlb.<size>.max and hugetlb.<size>.rsvd.max.

The analysis is correct, and I will fix this in v2.

-- 
Best regards,
Hongfu

