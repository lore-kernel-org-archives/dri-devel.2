Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C01606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgbQz/UG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EE7310E59F;
	Wed,  2 Dec 2026 04:57:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4346910E39F;
 Wed,  2 Dec 2026 04:57:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6EC3B605E9;
 Wed,  2 Dec 2026 04:57:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415631F000C1;
 Wed,  2 Dec 2026 04:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796187443;
 bh=ENXLsh0KQ1tFo72v2z3PofJqx+Oo7s+SfkErmYp/Acc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AgbQz/UGlC4jMt3IEpTHQiA/OJ/0K4pWDt3j2WisbB+9KLwmIcGPZXqVzCkz1j6HO
 ldaxK5bu1ZpRRMDrIgD/Yurvwpr0ESN5TIltf0KgqtI6ffasMoLtBBPelQQVGfqQar
 PIlYcJ808kXVBIN5kidfqgoGQQmgStsKfFHCvMgJIqMhz52nNbNoXImm1kLfXsIyvx
 JQAqE+vtsvbZBenCr4d3ri3CbZPpF1kMyEINK/3Bg8OomGCnl8dsGXQMZgpYd/j6P3
 1Zpe8jCIiE8ioVJNPktqWRQCRbjGCuw5rz696zaxRnD+0jxIxIYXeErenWJ+fUREJl
 NHZmM/lrEckog==
Message-ID: <sashiko-outbox-244874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 09/14] mm: enable device page migration from HMM
 pagewalk
To: mpenttil@redhat.com, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "Leon
 Romanovsky" <leonro@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>,
 "Balbir Singh" <balbirs@nvidia.com>, "Zi Yan" <ziy@nvidia.com>,
 "Matthew Brost" <matthew.brost@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>,
 "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <shuah@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
In-Reply-To: <20261201045531.3622535-10-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
 <20261201045531.3622535-10-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 04:57:21 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/migrate_device: unused MIGRATE_VMA_FAULT and
  MIGRATE_VMA_WRITE flags
--

commit da0d8ad178a3383d997413e58f16ad90292f9a57
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

mm: enable device page migration from HMM pagewalk

This commit enables device page migration collection in hmm_range_fault(),
switches migrate_vma_setup() to use the HMM pagewalk path with new
MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE flags, and removes the old
migrate_vma_collect*() code.

> diff --git a/include/linux/migrate.h b/include/linux/migrate.h
> index 9513d1697232e..b13600876083d 100644
> --- a/include/linux/migrate.h
> +++ b/include/linux/migrate.h
> @@ -188,6 +188,8 @@ enum migrate_vma_info {
>  	MIGRATE_VMA_SELECT_DEVICE_PRIVATE =3D 1 << 1,
>  	MIGRATE_VMA_SELECT_DEVICE_COHERENT =3D 1 << 2,
>  	MIGRATE_VMA_SELECT_COMPOUND =3D 1 << 3,
> +	MIGRATE_VMA_FAULT =3D 1 << 4,
> +	MIGRATE_VMA_WRITE =3D 1 << 5,
>  };
> =20
>  struct migrate_vma {

[ ... ]

> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 5db01a728fce2..81fa96e92b94a 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c

[ ... ]

> @@ -771,15 +310,37 @@ int migrate_vma_setup(struct migrate_vma *args)
>  		return -EINVAL;
>  	if (args->fault_page && !PageLocked(args->fault_page))
>  		return -EINVAL;
> +	/*
> +	 * From migrate_to_ram() the fault page is locked by do_swap_page():
> +	 * don't start nested faults under it.
> +	 */
> +	if (args->fault_page &&
> +	    (args->flags & (MIGRATE_VMA_FAULT | MIGRATE_VMA_WRITE)))
> +		return -EINVAL;
> =20
>  	memset(args->src, 0, sizeof(*args->src) * nr_pages);
>  	args->cpages =3D 0;
>  	args->npages =3D 0;
> =20
> -	migrate_vma_collect(args);
> +	if (args->flags & MIGRATE_VMA_FAULT)
> +		range.default_flags |=3D HMM_PFN_REQ_FAULT;
> =20
> -	if (args->cpages)
> -		migrate_vma_unmap(args);
> +	if (args->flags & MIGRATE_VMA_WRITE)
> +		range.default_flags |=3D HMM_PFN_REQ_FAULT | HMM_PFN_REQ_WRITE;

[Severity: Low]
As reported by Christoph Hellwig on v15 [1], are MIGRATE_VMA_FAULT and
MIGRATE_VMA_WRITE needed when they have no in-tree users?

The migrate-on-fault callers added later in this series (commit
"lib/test_hmm: add a new testcase for the migrate on fault" and commit
"drm/nouveau/svm: add support for migrate on fault") call
hmm_range_fault() directly with HMM_PFN_REQ_MIGRATE and
migrate_hmm_range_setup(), leaving MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE
in migrate_vma_setup() unused and untested.

[1] https://lore.kernel.org/r/arY5zKsLuf7f_EYw@infradead.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201045531.3622=
535-1-mpenttil@redhat.com?part=3D9
