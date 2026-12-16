Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0C2606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mP+FTLz8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DDDE11272E;
	Wed, 16 Dec 2026 10:41:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30EDF10FB8B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:37:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A613562445;
 Wed, 16 Dec 2026 10:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5321F00936;
 Wed, 16 Dec 2026 10:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797417458;
 bh=7zznfqacyFYr6uGsnnjRNQLsPM4n4WLv7qvFIr/LZ7g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mP+FTLz8xg3GTPWGTpIMKV5N4/7Yrva//OmUWTyyvQxvQfhe74LN6IXUgjBjGJdCe
 Fu6GVuU/hZfis8ZrfPWZ1Nygme6p8BTEVbj/kLht2B5ZAzIygFIvfOXv3l6xkOK8Cp
 YhjNZKC2jt0SuZmcEcon02jwlXXhRoCxGeUyKqi47iUKn9xsdQuR5uzlnyKV7aYVZw
 N1x29oK7H6axOTVUFKTjfX875EG3oGd5jnVvugkuiLgw28K5Jgiq90oGbcN4aTBdJ5
 GQVaz6pwVgQEplRnejp5D7Oji/TGe6TLfdyCgujkgBVz5oWiG9NTN2WYISmPcnX1d/
 bGAi69XIbfLMA==
Message-ID: <sashiko-outbox-272770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm
 has no owner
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
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:37:35 +0000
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
- [High] mm: root_h_cgroup fallback in hugetlb_cgroup_from_mm() bypasses
  limits
--

commit 0e8b7876cefb8cc561d577cf657073e58370e6df
Author: Hongfu Li <lihongfu@kylinos.cn>

mm/hugetlb_cgroup: fall back to root when the mm has no owner

This commit changes hugetlb_cgroup_from_mm() to return root_h_cgroup instead
of NULL when mm->owner is NULL, and removes the resulting NULL check in
__hugetlb_cgroup_charge_cgroup().

> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
> index 67446ad417571..51a62f4c4f09b 100644
> --- a/mm/hugetlb_cgroup.c
> +++ b/mm/hugetlb_cgroup.c
> @@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(=
struct mm_struct *mm)
>  	if (mm)
>  		task =3D rcu_dereference(mm->owner);
>  #endif
> -	return task ? hugetlb_cgroup_from_task(task) : NULL;
> +	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
>  }
> =20
>  static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_page=
s,
> @@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, u=
nsigned long nr_pages,
>  again:
>  	rcu_read_lock();
>  	h_cg =3D hugetlb_cgroup_from_mm(mm);
> -	if (!h_cg) {
> -		rcu_read_unlock();
> -		ret =3D -ENOMEM;
> -		goto done;
> -	}
>  	if (!css_tryget(&h_cg->css)) {
>  		rcu_read_unlock();
>  		goto again;

[Severity: High]
Does falling back to root_h_cgroup allow an unprivileged process to bypass
hugetlb cgroup limits?

Commit 5e8c440eea2e ("mm/hugetlb_cgroup: charge faults to mm->owner")
deliberately failed the charge when mm->owner is NULL because root_h_cgroup
cannot have limits set (hugetlb_cgroup_write() rejects root with -EINVAL).

A confined process can create a hugetlb memfd, fork a child that maps it
with MAP_SHARED | MAP_NORESERVE, and hold the child's mm_users across
process_vm_writev() while the child exits.  mm_update_next_owner() then
clears mm->owner to NULL while the mm and VMA remain alive.

Subsequent remote faults (pin_user_pages_remote() -> hugetlb_no_page() ->
alloc_hugetlb_folio()) charge root_h_cgroup and populate the shared memfd
page cache, letting the parent use those hugepages with zero charge to its
cgroup and exhaust the global hugetlb pool.

For the iommufd case described in the commit message, userspace can already
transfer pages->source_mm across exec or fd handoff via
IOMMU_IOAS_CHANGE_PROCESS instead of falling back to root_h_cgroup globally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-for-mem=
fd-cgroup-v1-0-124d43ed4e63@kylinos.cn?part=3D3
