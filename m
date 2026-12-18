Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE8F606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7LxAOlU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A535210F1B0;
	Fri, 18 Dec 2026 04:45:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEFC410F0E8;
 Fri, 18 Dec 2026 04:44:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 73E1161244;
 Fri, 18 Dec 2026 04:44:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E021F000D9;
 Fri, 18 Dec 2026 04:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797569093;
 bh=SS75camxT3zwM5glwvr2zGv2C/cOREOf7omD6pzZ/cs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b7LxAOlUNd08VBUHPqJjl7jJ5IC53WlfejUBuAhofG4C6W9RDb6zHOQLlhlaJmouI
 +iF/mMJeiSL5sJ9l6u45HZIRd1diuz/1CCHxWPb7qQNvxNHOTV2C2CyHzit1V37ztF
 ICopUCcmsDksn9DISN7rR3W76cOLSzsCqEPYDUMTaZSy9qNvK+oAZiSwQq3h/+l+pt
 WVvO31oYhbtfYg+xSoR5J/JRc7MpwfPcG/aB2L0MhkZulUNvwm5Yo78Nwmg/6eV+Fi
 QMHuDYHwY7l35QnQLFzJqLieDIRqxC0uAER2PuQgz74zxUJ6QY0iKBqJc7rKmRR8sa
 wpCbI4LLqSc7w==
Message-ID: <sashiko-outbox-276731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 19/19] drm/nouveau/svm: add support for migrate on
 fault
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
In-Reply-To: <20261217044208.3464597-20-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-20-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:44:51 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau/dmem: aborted fault migration hangs teardown and
  frees chunk BO
--

commit 3e588e5bd892baebe9cb8daef626fee46a787809
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

drm/nouveau/svm: add support for migrate on fault

This commit adds opt-in lazy migration on GPU page faults for Nouveau
SVM, gated by the svm_migrate_on_fault module parameter.  It uses
HMM_PFN_REQ_MIGRATE in nouveau_dmem_migrate_fault() to fault and migrate
system memory pages to VRAM in a single walk.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nou=
veau/nouveau_dmem.c
> index 2b92f9f896634..9f5c7f0ff06c9 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c

[ ... ]

> @@ -973,11 +1145,367 @@ static void nouveau_dmem_migrate_chunk(struct nou=
veau_drm *drm,

[ ... ]

> +int
> +nouveau_dmem_migrate_fault(struct nouveau_drm *drm, struct nouveau_svmm =
*svmm,

[ ... ]

> +		/*
> +		 * Commit the migration only once the copy is confirmed. On abort
> +		 * the DMA mappings stay, and here they map the sources: keep a
> +		 * reference on each copied source folio, so a source restored by
> +		 * finalize can't be freed while the engine may still read it.
> +		 * The destination VRAM folios stay referenced as well, as the
> +		 * engine may still write them: their chunk can't be torn down
> +		 * then, so unbinding the device warns and waits. Migrate on fault
> +		 * is turned off after this.
> +		 */
> +		if (fret) {
> +			for (i =3D 0; i < npages; i++) {
> +				struct page *spage =3D migrate_pfn_to_page(migrate.src[i]);
> +
> +				if (migrate.dst[i] && spage)
> +					folio_get(page_folio(spage));
> +			}
> +			nouveau_dmem_migrate_abort(drm, &migrate);
> +		}
> +		migrate_vma_pages(&migrate);

[Severity: Medium]
Can aborting a fault migration here free chunk->bo while the copy engine
may still write to it, and permanently hang driver teardown?

When a fault migration copy cannot be confirmed (for example, a fence
timeout), nouveau_dmem_migrate_abort() unlocks the destination VRAM folio
and zeroes migrate.dst[i] without dropping its allocation reference.
Because the folio is never mapped into a process page table,
chunk->callocated and chunk->pagemap.ref stay permanently elevated.

On driver teardown or PCI unbind, nouveau_dmem_fini() calls
nouveau_dmem_evict_chunk(), which cannot evict the unmapped folio
(migrate_device_range() -> folio_migrate_mapping() fails with -EAGAIN due
to the leaked reference).  nouveau_dmem_fini() then unconditionally calls
nouveau_bo_unpin_del(&chunk->bo), releasing the backing VRAM BO despite
the leaked destination folio, fires WARN_ON(chunk->callocated), and
blocks forever in memunmap_pages(&chunk->pagemap) ->
wait_for_completion(&pgmap->done).

The comment above notes that unbinding warns and waits, but
memunmap_pages() never completes once the device-private reference is
leaked, and chunk->bo is still unpinned and freed beforehand.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044208.3464=
597-1-mpenttil@redhat.com?part=3D19
