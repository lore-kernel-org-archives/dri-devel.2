Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4722F606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASuZIp3o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0C3911272A;
	Wed, 16 Dec 2026 10:37:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AE6810E77A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:37:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A1AFF623B6;
 Wed, 16 Dec 2026 10:37:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0126F1F00936;
 Wed, 16 Dec 2026 10:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797417455;
 bh=MEKJIzFaNjIosZ3exNRx8kX5YqrXi9lFQeSbYwE5HKI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ASuZIp3oxPmNOEIylgVJ2zW9rinKPyLzAO7eRvW6EzvUN3NRexRzB3TAqlhoko6cN
 jLXoY/L6ayykDDK7RReJlDLKSjoAioCqZxatYet7O+U1RDcoa+ykIuB7mcF8CcoUcX
 O2n+o7DCAtBI9OFxms+snaPWYR9gl6Yjiar2lTEPvb7bRbAg36VpGmWF7t7ChP+1Gp
 NCNeE8QuuiXv7ouIsoWeJ7yy0b3ao2uq6kmdmtZlY26VlOZu44R5VmlOINXLSramn0
 RRnzhqQ7KLo0WQkjXcfHPxeq3A8RnSZJsGfQhFwwXgrVmFVjDAc5kZItuVleK3oQnV
 YQ8E47aAq1HHg==
Message-ID: <sashiko-outbox-272769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] mm/memfd: charge shmem memfd folios to the mapping
 owner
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
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-2-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-2-124d43ed4e63@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:37:33 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: memfd_alloc_folio() charges root_mem_cgroup on exited mm
  with NULL owner
- [Medium] mm: hugetlb memfd_alloc_folio() charges root_mem_cgroup on
  exited mm
--

commit e8983dac6aae45e48fb0466b8fb09d6405c011f0
Author: Hongfu Li <lihongfu@kylinos.cn>

mm/memfd: charge shmem memfd folios to the mapping owner

This commit derives the memcg from the mapping owner's mm in
memfd_alloc_folio() and wraps shmem_read_folio() in set_active_memcg() so
shmem memfd allocations do not depend on current->mm.

> diff --git a/mm/memfd.c b/mm/memfd.c
> index 5247001cd301a..a151699cbdc5d 100644
> --- a/mm/memfd.c
> +++ b/mm/memfd.c

[ ... ]

> @@ -75,8 +77,9 @@ static void memfd_tag_pins(struct xa_state *xas)
>  struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
>  				struct mm_struct *mm)
>  {
> -#ifdef CONFIG_HUGETLB_PAGE
> +	struct mem_cgroup *memcg, *old_memcg;
>  	struct folio *folio;
> +#ifdef CONFIG_HUGETLB_PAGE
>  	gfp_t gfp_mask;
> =20
>  	if (is_file_hugepages(memfd)) {

[Severity: Medium]
Can the hugetlb branch in memfd_alloc_folio() charge folios to
root_mem_cgroup when mm->owner is NULL?

Commit "iommufd: charge memfd folios to the mapping owner's cgroups" passes
iommufd's pages->source_mm to alloc_hugetlb_folio_reserve().  If the creator
of an IOMMU_IOAS_MAP_FILE mapping forks and exits, or execs with the fd ope=
n,
mm_update_next_owner() clears source_mm->owner while mmgrab() keeps it aliv=
e.

Because pfn_reader_user_pin() skips mmget_not_zero() for file-backed
mappings, this exited mm reaches mem_cgroup_charge_hugetlb().  When
hugetlb_cgroup is disabled with cgroup v2 memory_hugetlb_accounting enabled,
get_mem_cgroup_from_mm(mm) returns root_mem_cgroup instead of current->mm.

A confined process with a delegated passthrough device can bypass memory.max
and drain the shared hugetlb pool, regressing userspace pinning paths that
previously charged current->mm.

The follow-up commit "mm/hugetlb_cgroup: fall back to root when the mm has =
no
owner" widens this bypass to default CONFIG_CGROUP_HUGETLB=3Dy configuratio=
ns
for both hugetlb_cgroup and memcg.

[ ... ]

> @@ -170,7 +173,13 @@ struct folio *memfd_alloc_folio(struct file *memfd, =
pgoff_t idx,
>  		return ERR_PTR(err);
>  	}
>  #endif
> -	return shmem_read_folio(memfd->f_mapping, idx);
> +
> +	memcg =3D get_mem_cgroup_from_mm(mm);
> +	old_memcg =3D set_active_memcg(memcg);
> +	folio =3D shmem_read_folio(memfd->f_mapping, idx);
> +	set_active_memcg(old_memcg);
> +	mem_cgroup_put(memcg);
> +	return folio;
>  }

[Severity: High]
Does this charge shmem memfd folios to root_mem_cgroup when mm->owner is
NULL?

Through the same exited pages->source_mm path from pfn_reader_user_pin(),
get_mem_cgroup_from_mm(mm) sees a non-NULL mm with a NULL owner, skips the
current->mm fallback, and returns root_mem_cgroup.  Passing that to
set_active_memcg() overrides current->mm inside shmem_read_folio().

A confined process with a delegated passthrough device can populate a sparse
shmem memfd billed to root_mem_cgroup and exhaust host memory, bypassing
memory.max.  On userspace pinning paths this is a regression, since
shmem_read_folio() previously charged current->mm.

RLIMIT_MEMLOCK does not stop this because iopt_pages_rw_slow() does not che=
ck
it, and domain attach allocates the folios into page cache before
pfn_reader_update_pinned() checks the limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-for-mem=
fd-cgroup-v1-0-124d43ed4e63@kylinos.cn?part=3D2
