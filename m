Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAFE606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zh9v/xDs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 734EC10F0E8;
	Fri, 18 Dec 2026 04:44:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E67510F0AE;
 Fri, 18 Dec 2026 04:44:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1ECD3612AB;
 Fri, 18 Dec 2026 04:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBC971F000DB;
 Fri, 18 Dec 2026 04:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797569091;
 bh=xU8lBSXPGQWUDjaAvxxa/cg4ABP5/EYZ8FbK5fXtyJc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Zh9v/xDsI00ZSVnAW83SmllsoaM5upgkceNvMoXicbH+nWD5aeYQYwaEIPrdXUZBk
 JeEoTlUQ7oJN7MzgDm1pcAr/pooMuOs1AKkB4ZGzX06WYIqL6veW/Zx+jDAZN3uyuN
 zit0EhMziTG7jCp/4WOzY2jLQwjvt02UqDgwh12vYq7ECFdkpypbNLEIPc0TsXaymi
 AFU8Vm3FrKS8znLmMALv86GaqjTbbh1CMlnTQmfdL7pGDPdjCNW73zuVuuU8hXYE9C
 FDXejnKS/TBcFvaOCdJQmMwejf3co06gwUqGeqVCAeJXztV183rt0YmMx9RI2GQQ3W
 xmMuy7Yh96kCw==
Message-ID: <sashiko-outbox-276729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram()
 only after the copy is confirmed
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
In-Reply-To: <20261217044208.3464597-18-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-18-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:44:50 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: unbounded folio and DMA leak in
  nouveau_dmem_migrate_abort()
--

commit 9c1168da5ddeb287b6e798d13b249b09bef4cd2e
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed

This commit pre-allocates the migration fence, holds the copy channel lock
across queuing the copy and emitting the fence, and waits for the fence to
confirm the copy before committing the migration in
nouveau_dmem_migrate_to_ram().  If the copy cannot be confirmed, it aborts
the migration so the device-private PTE is restored.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nou=
veau/nouveau_dmem.c
> index ec6332d7d5b3c..218e016475f07 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c

[ ... ]

> +static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
> +				       struct migrate_vma *args)
> +{
> +	unsigned long i;
> +
> +	for (i =3D 0; i < args->npages; i++) {
> +		struct page *dpage =3D migrate_pfn_to_page(args->dst[i]);
> +
> +		if (dpage) {
> +			folio_unlock(page_folio(dpage));
> +			args->dst[i] =3D 0;
> +		}
> +	}
> +	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
> +}

[ ... ]

> +	/*
> +	 * Commit the migration only once the copy is confirmed. Without a
> +	 * fence the copy can't be confirmed: treat it as failed.
> +	 */
> +	fret =3D nouveau_fence_emit(fence);
> +	mutex_unlock(&drm->ttm.chan_lock);
> +	if (fret)
> +		nouveau_fence_unref(&fence);
> +	if (!fret)
> +		fret =3D nouveau_dmem_fence_confirm(&fence);
> +	if (fret) {
> +		/* finalize restores the device private pte, data intact */
> +		nouveau_dmem_migrate_abort(drm, &args);
> +		ret =3D VM_FAULT_SIGBUS;
> +	} else {
> +		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
> +			       DMA_BIDIRECTIONAL);
> +	}

[Severity: Medium]
Can this leak destination folios and active DMA mappings without bound?

When nouveau_fence_emit() fails or nouveau_dmem_fence_confirm() times out,
nouveau_dmem_migrate_abort() clears args->dst[] without freeing the folio
or recording it for teardown, and dma_unmap_page() is skipped.

Because neither failure sets dmem->migrate.chan->killed, a process catching
SIGBUS and re-faulting the restored device-private PTE can repeat this
indefinitely, leaking up to 2 MiB of host memory and an active DMA mapping
per fault and leaving dangling mappings on device unbind.

Could the abort path latch a failure state so later faults bail out before
allocating new destinations, and track aborted entries for cleanup on
device teardown?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044208.3464=
597-1-mpenttil@redhat.com?part=3D17
