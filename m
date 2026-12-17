Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A64B606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8tW1eIQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E06E810E477;
	Thu, 17 Dec 2026 18:12:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10B0A10E477
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:12:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 56D13605FD;
 Thu, 17 Dec 2026 18:12:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189731F000D9;
 Thu, 17 Dec 2026 18:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797531130;
 bh=j6td+v4oHCKiHd3zfnVJrk0PbpRGGHNbqQJX9XWB0pw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c8tW1eIQUYBgMD56lFDBZ5ZTDgcVz0bUERb+uJ/7CRFma3PZEr1qUMJ/gib2zicXm
 FA5xlIVNoGyXIH0tItM/2LtO/XWBme5KvF6QF28YoM+kqa3k5cLqunmvcdcw2sUuFg
 5D/7TF31CgcU8uUt/pWGo1pLm4K/MVqvseMFcxjl72+ANS34kKIverogfUfmAaNPLc
 p1WznUkhHTTA5LAp6dh8sW6BSoogBfiD99Evuff+uuDJN4Wn9ccvFz2l1fYzf0ZSa0
 va1cQRMY3eYDlyKQIoHGgqSqHQ9v1z/Ta0YU8PppFlHA8x84h+rkelxbQdfaUknIbm
 HTuXoRUe+M7NQ==
Message-ID: <sashiko-outbox-275876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
To: "Ding Feng" <dingf3ng@gmail.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>
Cc: "Yiming Qian" <yimingqian591@gmail.com>,
 "Keenan Dong" <keenanat2000@gmail.com>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Liam R .
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>,
 "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>, "Kevin Tian" <kevin.tian@intel.com>, "Joerg
 Roedel" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>,
 "Robin Murphy" <robin.murphy@arm.com>, linux-mm@kvack.org,
 dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261216181137.9736-1-dingf3ng@gmail.com>
References: <20261216181137.9736-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:12:08 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/gup: memfd_pin_folios() unconditionally checks write access
--

commit 14e55b189e728d5b5a164740a311d34baba548b1
Author: Ding Feng <dingf3ng@gmail.com>

mm/gup: check write access in memfd_pin_folios()

This commit adds shared writable-mapping access and seal checks to
memfd_pin_folios(), keeping i_mmap_writable elevated while pinning so
F_SEAL_WRITE cannot be added concurrently.

> diff --git a/mm/gup.c b/mm/gup.c
> index ace9e6832a397..6b920da7870f1 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -3598,6 +3598,24 @@ bool file_is_memfd_compatible(struct file *file)
>  }
>  EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
> =20
> +/*
> + * Applies the access and seal checks of a new shared writable mapping of
> + * @memfd. On success, i_mmap_writable is raised, so F_SEAL_WRITE cannot=
 be
> + * added until the caller lowers it with mapping_unmap_writable(). After=
 that,
> + * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
> + */
> +static int memfd_pin_writable(struct file *memfd)
> +{
> +	int seals =3D memfd_get_seals(memfd);
> +
> +	if (!(memfd->f_mode & FMODE_READ) || !(memfd->f_mode & FMODE_WRITE) ||
> +	    IS_APPEND(file_inode(memfd)))
> +		return -EACCES;
> +	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
> +		return -EPERM;
> +	return mapping_map_writable(memfd->f_mapping);
> +}

[ ... ]

> @@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t s=
tart, loff_t end,
>  	if (end >=3D i_size_read(file_inode(memfd)))
>  		return -EINVAL;
> =20
> +	ret =3D memfd_pin_writable(memfd);
> +	if (ret)
> +		return ret;

[Severity: High]
Does unconditionally requiring write access here regress read-only
IOMMU_IOAS_MAP_FILE mappings?

iommufd supports read-only file mappings (IOMMU_IOAS_MAP_READABLE without
IOMMU_IOAS_MAP_WRITEABLE) by clearing pages->writable in
iopt_map_file_pages() and rejecting writes, yet pin_memfd_pages() still
pins them through memfd_pin_folios().

As a result, read-only mappings of read-only, append-only, or write-sealed
files now fail with -EACCES or -EPERM (lazily on domain attach if the IOAS
has no domain yet).  This breaks QEMU guests using read-only shared
file-backed memory with iommufd and would regress stable kernels.

Passing a write-intent flag to memfd_pin_folios() would let udmabuf and
writable IOMMU_IOAS_MAP_FILE enforce write checks without breaking
read-only mappings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216181137.9736=
-1-dingf3ng@gmail.com?part=3D1
