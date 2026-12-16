Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2046606A339
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIQwGIcq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D091112729;
	Wed, 16 Dec 2026 10:37:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCB5510E5E7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:37:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C80116129F;
 Wed, 16 Dec 2026 10:37:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C691F00936;
 Wed, 16 Dec 2026 10:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797417453;
 bh=neffzqWotsZXzIxdgaR2NTohEQZNrNjjS2vmu2i4rWo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GIQwGIcq3KexW/SoZRHkH8z/ZGOOsSovcJ/JdTgoP73QTKoyOqlkmTCIUdYsejZQK
 fuC26AwtdIfMASS/H8yU4fKOWn8sO09VcQ80qxLyyzhwV0akVTiNxjoGNi0CU9KQOc
 vUkGg4C4jpZLQghP9BqF047Edh+CWJahvBp4jbG078SjLbD3D5aJpVYgHu+KbEmFha
 CnmvaSiXJ9o3UvVLSNkLXrgcdpJ9/98Yc14E8DzLiuOjTqWr+s1tq0Q1/JaCXmQVje
 tXAB7GpqPxDVxiIUp7PbXH4AK2m8JiNV14g9o5+ll1ITEMcfBnKK2mGJiZUhjcq1Ic
 3e4l8YHC/YzUA==
Message-ID: <sashiko-outbox-272768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: "Hongfu Li" <hongfu.li@linux.dev>, "Gerd Hoffmann" <kraxel@redhat.com>,
 "Vivek Kasireddy" <vivek.kasireddy@intel.com>,
 "Sumit Semwal" <sumit.semwal@linaro.org>, 
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Kevin Tian" <kevin.tian@intel.com>, 
 =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>,
 "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "David Hildenbrand" <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>,
 "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>,
 "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>,
 =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Dave
 Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kexec@lists.infradead.org, "Hongfu
 Li" <lihongfu@kylinos.cn>, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:37:31 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iommufd: exited source_mm in pin_memfd_pages() breaks or
  bypasses cgroups
--

commit 4b7f48a1559f9d97d9f8ce4e6ddae05c0bf28d0a
Author: Hongfu Li <lihongfu@kylinos.cn>

iommufd: charge memfd folios to the mapping owner's cgroups

This commit threads an mm_struct pointer through memfd_pin_folios(),
memfd_alloc_folio(), hugetlb_reserve_pages(), and
alloc_hugetlb_folio_reserve() so iommufd can charge hugetlb memfd
allocations to pages->source_mm rather than current->mm.

> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
> index fcdbde007a9ab..2ecf30917823e 100644
> --- a/drivers/iommu/iommufd/pages.c
> +++ b/drivers/iommu/iommufd/pages.c
[ ... ]
> @@ -838,8 +839,8 @@ static long pin_memfd_pages(struct pfn_reader_user *u=
ser, unsigned long start,
>  	 * we can compute npages pinned, and avoid looping over folios here
>  	 * if upages =3D=3D NULL.
>  	 */
> -	nfolios =3D memfd_pin_folios(user->file, start, end, user->ufolios,
> -				   nfolios, &offset);
> +	nfolios =3D memfd_pin_folios(user->file, pages->source_mm, start, end,
> +				   user->ufolios, nfolios, &offset);
>  	if (nfolios <=3D 0)
>  		return nfolios;

[Severity: High]
Can pin_memfd_pages() pass an exited pages->source_mm here and either fail
pinning with -ENOMEM or charge root_mem_cgroup instead of the confined
cgroup?

iopt_alloc_pages() only holds mmgrab() on pages->source_mm, and
pfn_reader_user_pin() skips mmget_not_zero(pages->source_mm) when user->file
is set.  If a confined child maps an unpopulated memfd and exits,
mm_update_next_owner() clears pages->source_mm->owner to NULL.

On later pinning, get_mem_cgroup_from_mm() sees a non-NULL mm with a NULL
owner and charges root_mem_cgroup instead of falling back to current->mm,
bypassing memory.max.  With CONFIG_CGROUP_HUGETLB and CONFIG_MEMCG enabled,
hugetlb_cgroup_from_mm() returns NULL and fails pinning with -ENOMEM.

The later commit "mm/hugetlb_cgroup: fall back to root when the mm has no
owner" avoids the -ENOMEM by charging root_h_cgroup, which leaves the
root_mem_cgroup bypass unfixed and extends the same bypass to
hugetlb.<size>.max and hugetlb.<size>.rsvd.max.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-for-mem=
fd-cgroup-v1-0-124d43ed4e63@kylinos.cn?part=3D1
