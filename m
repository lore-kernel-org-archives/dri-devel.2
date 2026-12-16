Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33EB606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK2zoj7Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D9C211297D;
	Wed, 16 Dec 2026 14:20:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 223CB11297D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:20:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1013F627C4;
 Wed, 16 Dec 2026 14:20:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F521F00936;
 Wed, 16 Dec 2026 14:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797430836;
 bh=fZw8Wy74YjK5rCcY9JBzP/F5Nb7Tg+bmRAII1WfDY04=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jK2zoj7ZDkHRUpL1j9MWk5kz9ff9YPeoOrcjnbMCyyCVUp9SqBVrs7iv19aHcSkEI
 usDQTwGn3hEonT2d6NrJqlOF27CpiCZj0VA1JDtBJKlbi96qjkez/T9zpVc23kWKU/
 kF2VLNrlqddn1PHXfQ5V26nOlrMH+4i1g1OwsDdoVWF53BRB4SVGfVH1gEaceQqp3W
 LtZJNXrdFcbnSWvy+8ruqXok1c1AglUn/NuXR9OttRWHyIeQ5FInBQmS8tzOU8+2UZ
 ZlyRF8shxaz8rWyARhicLpFEl2XFSaOy2dVIEERmsCp/Cqa5w0Xkh3q1xyMRLYysxU
 PmPH8HBNncd2Q==
Message-ID: <sashiko-outbox-273200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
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
In-Reply-To: <20261215142008.23424-1-dingf3ng@gmail.com>
References: <20261215142008.23424-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:20:34 +0000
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
- [Medium] mm/gup: memfd_pin_writable() omits IS_APPEND() check for
  append-only files
- [Medium] mm: memfd_pin_folios() calls memfd_pin_writable() before
  argument validation
--

commit 75b8a01c72990a8952a3481baa28b1dcf5f31d18
Author: Ding Feng <dingf3ng@gmail.com>

mm/gup: check write access in memfd_pin_folios()

This commit adds a MEMFD_PIN_WRITE flag to memfd_pin_folios() to enforce
write permission and write seal checks before pinning folios, and updates
udmabuf and iommufd to pass it when write access is needed.

> diff --git a/mm/gup.c b/mm/gup.c
> index ace9e6832a397..1b98aa939d409 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c

[ ... ]

> @@ -3753,6 +3727,72 @@ long memfd_pin_folios(struct file *memfd, loff_t s=
tart, loff_t end,
> =20
>  	return ret;
>  }
> +
> +/*
> + * Checks what a new shared writable mapping of @memfd would check. On s=
uccess,
> + * i_mmap_writable is raised, so F_SEAL_WRITE cannot be added until the =
caller
> + * lowers it with mapping_unmap_writable(). Once the folios are pinned,
> + * memfd_add_seals() waits for the pins instead.
> + */
> +static int memfd_pin_writable(struct file *memfd)
> +{
> +	int seals =3D memfd_get_seals(memfd);
> +
> +	if (!(memfd->f_mode & FMODE_WRITE))
> +		return -EACCES;
> +	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
> +		return -EPERM;
> +	return mapping_map_writable(memfd->f_mapping);
> +}

[Severity: Medium]
Should memfd_pin_writable() also check IS_APPEND(file_inode(memfd))?

shmem_fileattr_set() allows setting S_APPEND on tmpfs files and memfds,
and may_open() permits opening them with O_RDWR | O_APPEND (setting
FMODE_WRITE).  A caller can then pass that fd to IOMMU_IOAS_MAP_FILE and
overwrite existing data, bypassing the -EACCES check in do_mmap().

[ ... ]

> +long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
> +		      struct folio **folios, unsigned int max_folios,
> +		      pgoff_t *offset, memfd_pin_flags_t flags)
> +{
> +	long ret;
> +
> +	if (!(flags & MEMFD_PIN_WRITE))
> +		return __memfd_pin_folios(memfd, start, end, folios, max_folios,
> +					  offset);
> +
> +	ret =3D memfd_pin_writable(memfd);
> +	if (ret)
> +		return ret;
> +	ret =3D __memfd_pin_folios(memfd, start, end, folios, max_folios, offse=
t);
> +	mapping_unmap_writable(memfd->f_mapping);
> +	return ret;
> +}

[Severity: Medium]
Does calling memfd_pin_writable() before __memfd_pin_folios() bypass the
input validation?

memfd_pin_writable() dereferences memfd before __memfd_pin_folios()
checks !memfd, causing a NULL pointer dereference if a caller passes a
NULL memfd with MEMFD_PIN_WRITE.

For invalid ranges such as a zero-sized UDMABUF_CREATE_LIST entry, it
also changes -EINVAL to -EACCES/-EPERM and transiently raises
i_mmap_writable, which can fail a concurrent F_SEAL_WRITE with -EBUSY.
Moving the parameter checks before memfd_pin_writable() avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215142008.2342=
4-1-dingf3ng@gmail.com?part=3D1
