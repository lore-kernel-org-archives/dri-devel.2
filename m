Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6799E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mAy9Tnv7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9EFC11312A;
	Thu, 17 Dec 2026 16:12:10 +0000 (UTC)
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com
 [209.85.219.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D235C10E7AF
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:12:04 +0000 (UTC)
Received: by mail-qv1-f54.google.com with SMTP id
 6a1803df08f44-92446832f5cso7353536d6.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:12:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523924; cv=none;
 d=google.com; s=arc-20260327;
 b=ZjpN5GWyOlEHzIDPgYDd32liKG/8qRToiOymJJ76L6N+aW3xk97ZdWXuJn1jaYLd3G
 mXmNQ/TPmk5ON9f+yHKsIvXUr+fCUjlgPD7rc8LPdDuUIoXH/1woXm5ASfgOToPT1wp9
 Cwfrd0u6Vl4ONWVT+zL9pPpTjcPN2tqrkoGrwIvEdwN20yoqakvjA7Uw0CpeC3sZyvyr
 So38TNhWTWEK3v1lQzAINFSHmnVvhzodM4Y+ytFv2fsjrlQdfN69KTNG4374lGTz2p7e
 zJPoLq5+tYtYTyK4wy0YyFCet4KuWsL7f9mwSb/WtobSi75MDTwVjo/MJU0nF+ucFws+
 Zo/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date
 :mime-version:references:in-reply-to:from:dkim-signature;
 bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
 fh=qdS0kLQeo8hE5uxS1m4Ers2GQ+W0zG2BqZH1B9k6Wmw=;
 b=mPllV5ybtG4Z2wwvIqNGoJX6LJ3MS7JvYxUSp7hIcezwBfLS72dZlDR24jFZp49tch
 mpGr9tFFe+yMSPrfx0DxZuZMYWc2jLhChSrsKKVXyqM8tlzV5vjDoBzpQbST8ix0DoPQ
 GQx2wsbQLIbYyRcWLKUr/q5m1U2eQz/aX5qmxUsPlqJgRJzutfXfoDqxW+nOrtB9S4zv
 TxBRbmRgzoBN2A4bKzmxdtvg64Z8HgpZ2rt1zMChJH9CeEf40cUstL/6U5boTGz47Aq7
 N7Zsx8o+oOVgadjeO86r3NPh+372+6iBwrjwQCNP5TiYOTYtRtLOJOzUNSdH/P6Mv1yY
 rnwQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797523924; x=1798128724;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:mime-version:references:in-reply-to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
 b=mAy9Tnv7lirkyy4xSxCZtKP0R5pZ2R1sN6Pc+KOayFsdlyF2UVcK77j6ONeJA4BlrB
 rveHFjSHIWdtNM0kCKuippygQlqXmsU9F56gdEszWe+VjAAbvLY+BtJZOEFK1xaNzeeV
 mtz1X1zTcVqN9kAKjBhXhBCulA5k3TxTZifoAGWF0tmW67pzCtB269YyA7UA58Z2tV24
 BsODu/TzxitrsO9rggkhqEJdZ+BiQvTNaJcwbcRhpLfsW+GTCc/YaGy5ykw9ogdlkJbX
 EcbAlnlSJ5DxVapKb7RmXpBew/g8eqWF60TYgoUpxVjSHg/Q3/U4XIg6ES4pmSIVhaNj
 WkrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797523924; x=1798128724;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:mime-version:references:in-reply-to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
 b=fx7LfLhBBccYYI/Ns2j4W7nMaWfAT1pMqf5dZiGMaHOkHmk9ZiejIxk+bRFCm+x/oO
 dUXSyQlO6NdBF0PQq902lNXlNxVL7XkaW0OFAgHnxjsqq5EaPKnX5gtdEPbFL4NuCZ3M
 C6fbVRnNolCnO+KyAYU1dxnSHfb1xgbPJpWoia02ehDm6y0NBsQuezKC60bXPxDJHdSt
 e8y6wMGY05GsOANWERs9DYDlcj2cvszksIkGtnGHnYPD6DPxtirXShrEw1vVQcmcl3Ml
 WFi7jyd7GKti+gtcjsmHtLvhCWHbwASMlrShrlcvVbLM0h3gOEB64oLQ3b2C7aGalBmQ
 l0Xg==
X-Forwarded-Encrypted: i=1;
 AL+hErFbwxqBjQQ5d3bnPTz1rla54eFEsHcJdyabDgkbuIA7WUYo9zvNh+Bz0cg/qAB3gVlrvSRAxPMQSak=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF1p4ysqivsKGkbpOSi4aW8PtapQMVN4OyBwMD6ubJjV7yLfJhR
 nv3wLjCkmuk9t5PDg0tnNV6oc9A/Z1XKYAvKJF0GkbD/AnrUciZUzT8U3PU7y/rDmGiKYRdYbYb
 sq0jxhAFq3sOhZmENGTxa1W8mOOZ+7Sx01eXXbEkB
X-Gm-Gg: AZFdTZf+BQXQ+8TdpWX1xS5x63zgTjik/hHgxGu6oG0FmU0pwrGDd1Ls2v7hrKBljKy
 trxDU7f6JSzQTZ6dZJTRwLmyw9m0LGOguMywubxxqaDNs38AbURF3fMJB6edRDyiz8rDDjoAARL
 nWvf2cRK5UwzWzpn80gELResOKW8tBInsVRLyyVz4PX4/KD3ItBtQEI3hq3Rb8XIxKvXZCuPHC1
 EsE1D7ouIRnTLDYV1ryafB99UxTRqAtP4wE0XM0ZEldpwcZAoOrsZZpxsQEFNTPxY4bbELXE0e0
 yQAn67mW03OHFAsoEc/F3SYvES8/6/iewCocLxhGKjIr0zgp2+AcCQgCpVWYdX75rFXu9bBG25t
 qbTwcS3Zj2aX3jkE35p2zGpo9n85W3vOl3/bBpLM4wEx+g7yathcVLsbXQgXvR0rI59W4PqDqTM
 VuSr8EeuGkxDs=
X-Received: by 2002:a05:6214:428f:b0:923:eb8e:ac27 with SMTP id
 6a1803df08f44-92453389733mr41643716d6.39.1797523922802; Thu, 17 Dec 2026
 08:12:02 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:12:01 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <ayPy3eSzEWcAfZCw@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
 <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org>
 <ayPy3eSzEWcAfZCw@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:12:01 -0800
X-Gm-Features: Aa3M54opDRC95X4m46Y5cQ1Nuqcy0vYuIrCiwbZRyFAjv-6gCADK-FxxbpGg9cU
Message-ID: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: Mike Rapoport <rppt@kernel.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>, 
 Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mike Rapoport <rppt@kernel.org> writes:

> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/17/26 09:36, Hongfu Li wrote:
>> >
>> > =E5=9C=A8 12/17/26 16:05, David Hildenbrand (Arm) =E5=86=99=E9=81=93:
>> >> On 12/15/26 11:29, Hongfu Li wrote:
>> >>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> >>> IOAS has no iommu_domain attached. An IOAS that only serves emulated=
-IOMMU
>> >>> devices, such as an mdev, has no such domain, so the first access ca=
n come
>> >>> from a kernel thread instead, for example vfio_dma_rw() in the i915 =
GVT-g
>> >>> worker.
>> >>>
>> >>> memfd_alloc_folio() then allocates the missing folios, and the huget=
lb
>> >>> reservation and folio charges resolve their target cgroups from
>> >>> current->mm. For a kernel thread current->mm is NULL, so the memcg c=
harge
>> >>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker=
's own
>> >>> hugetlb cgroup (usually root), instead of the mapping owner's cgroup=
s. A
>> >>> process confined to a hugetlb or memory cgroup can then bypass
>> >>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>> >>>
>> >>> The series makes the folio charges use the mm that owns the mapping:
>> >> Is that only a hugetlb problem or also an ordinary memfd->shmem probl=
em?
>> >
>> > It is also an ordinary shmem memfd problem. Patch 1 handles the hugetl=
b
>> > case, and patch 2 handles the shmem memfd case.
>>
>> Ah, I missed that piece, thanks.
>>
>> >
>> >> Charging to the owner is just like what we do during ordinary GUP, ri=
ght?
>> >
>> > Yes, charging to the owner is what ordinary GUP/faults do: when a
>> > fault or GUP faults in a page for an mm, the charge is resolved from t=
hat
>> > mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>> >
>> > The memfd folios are populated without going through a VMA fault, so t=
he
>> > series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>> > patch 1 passes it down for the hugetlb charge, and patch 2 sets the ac=
tive
>> > memcg to the memcg of its owner for the shmem charge.
>>
>> Ok, so the general idea of not charging the caller makes sense to me.
>>
>> ... but passing in an MM to memfd_pin_folios for charging purposes? That=
 looks a
>> bit odd to me. Why not pass in a memcg?
>>
>> But I also wonder: shouldn't we have a different mechanism to set/rememb=
er who
>> the memcg of a memfd is?
>
> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
> charge remains behind which is an issue for systemd's fdstore AFAIU.
> Adding Luca as well.
>

+1 Google does have this issue too, in the context of guest_memfd (or
guest memory in general).

>> I have the faint recollection that this was raised before by Ackerley re=
garding
>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>

Yes, thanks for reaching out! Jacky and I raised a subset of this
issue.

=3D=3D How we had this issue with guest_memfd

* guest_memfd is used for guest (VM) memory
* We want allocations to be charged to the guest's memcg instead of the
  VMM's memcg
* We initially did the allocations in thread configured with the guest
  memcg, only to find that it still gets charged to the thread group
  leader's memcg (in our case the VMM's memcg)
* Why: all threads share the same mm, filemap_get_folio() charges
  current->mm's memcg, which is the VMM's memcg

=3D=3D Why I think this issue exists

I agree with David, I think memfd_pin_folios()'s oddness begins with
mem_cgroup_charge(), which accepts mm instead of the memcg directly.

This nudges callers to make allocations in the entire thread group to go
to the thread leader's memcg. filemap_get_folio() also got nudged to do
charge to the thread leader's memcg. guest_memfd uses
filemap_get_folio() so gmem also charges the thread leader's memcg.

set_active_memcg() could be a workaround but that seems awkward.
(Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
active memcg should be refactored out of get_mem_cgroup_from_mm().)

For shmem, is charging the thread leader and ignoring the configured
memcg a bug or feature? Now that shmem has already been charging the
thread leader, is changing that okay or is it a userspace breaking
change?

=3D=3D Sending fds is a problem for us too

We have exactly the issue wrt sent fds that Mike raised. Continuing the
scenario from above, we always want the guest to be charged for the
allocations even if the other process (a little like virtio-vsock),
touches the memory first.

I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
mapper. When the fd is sent, it isn't that clear to the kernel who the
owner is.

=3D=3D Fixing this...

I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
have the same way to handle this charging.

Jacky (IIRC) had the idea of storing the memcg at fd creation time.

When this was discussed at the guest_memfd biweekly, David raised the
issue that if we were to track the memcg, there will be extra complexity
since coming from memcg offlining.

>> --
>> Cheers,
>>
>> David
>
> --
> Sincerely yours,
> Mike.
