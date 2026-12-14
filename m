Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892CF606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyY2sE8o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBCA210E5D1;
	Mon, 14 Dec 2026 22:35:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EFEF10E7EA
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:35:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 49CBD60F91;
 Mon, 14 Dec 2026 22:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19311F00936;
 Mon, 14 Dec 2026 22:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797287709;
 bh=AqGlxGZKoFQQgBdnFXc14IpikK6gubnD+VosV1YLfb4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NyY2sE8o4OS5ouXgK/Ju1//ekKUT5vEYjMQ77KSpuTwwt8vtBYd17J/mbAyzYQbTL
 AfODgftL59FA8T5brtBvdC6b/ip26jrzTM02nruNCKExCWIW3zOb/SZundYvshC7tm
 l0pbL7xsnqeYIrQp06mhrJj6UIhUvPIxekMAnZe1d4V9d85d7LMNIqn+HOeruSZQPt
 BJIgr5oVgC3j3jovJpwRXJ6NCGaUj4OEDLsGM4zICrIspqRrwxmThGfcpsksCn6NKP
 e9frJXZ8rJqSpZRw6fmss0dKb/YrdvVf9dEtZspHZtEcdX6ZX+j+VJNmpuU+YkjqxS
 Fsc/ZzNT8yMzQ==
Message-ID: <sashiko-outbox-269548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
To: "Mohamed Ahmed" <mohamedahmedegypt2001@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214222318.17420-2-mohamedahmedegypt2001@gmail.com>
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
 <20261214222318.17420-2-mohamedahmedegypt2001@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 22:35:08 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/nouveau/mmu: nvkm_vmm_boot() sets bootstrapped after
  boot_ptes
- [Low] drm/nouveau/mmu: Fixes trailer uses 11-char SHA instead of
  12-char
--

commit b9e7f7d4b9209137ddb27b0d906b8d1b79b9a540
Author: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

> drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
>
> Commit 4ffab70118f removed the overlapping UC- ioremap() on BAR2 page 0
> so the BAR2 io_mapping is now write-combining.
>
> WC memory allows speculative CPU reads such as hardware prefetching
> across page boundaries, which can now happen during runtime suspend.
> Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
> restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
> fatal BAR2 PRI MMU faults on GSP-RM.
>
> Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
> as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
> unmapped BAR2 PTEs to sparse instead of invalid.
>
> Fixes: 4ffab70118f ("drm/nouveau/bar: take the GSP-RM flush pointer from =
the BAR2 io_mapping")
> Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
> Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLR=
TTcyuvnLZZT4LjT=3DSw@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

[Severity: Low]
The Fixes: trailer uses an 11-character SHA instead of at least 12
characters.  Should this be updated to:

  Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from=
 the BAR2 io_mapping")

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/=
drm/nouveau/nvkm/subdev/mmu/vmm.c
> index 190c082b12c8c..ac4625936ec71 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c

[ ... ]

> @@ -765,6 +768,9 @@ __nvkm_vmm_ptes_unmap_put(struct nvkm_vmm *vmm, const=
 struct nvkm_vmm_page *page
>  {
>  	const struct nvkm_vmm_desc_func *func =3D page->desc->func;
> =20
> +	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
> +		sparse =3D true;
> +
>  	nvkm_vmm_iter(vmm, page, addr, size, "unmap + unref",
>  		      false, pfn, nvkm_vmm_unref_ptes, NULL, NULL,
>  		      sparse ? func->sparse : func->invalid ? func->invalid :
> @@ -1948,7 +1954,13 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
>  	while (page[1].shift)
>  		page++;
> =20
> -	ret =3D nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
> +	if (page->type & NVKM_VMM_PAGE_SPARSE) {
> +		mutex_lock(&vmm->mutex.ref);
> +		ret =3D nvkm_vmm_ptes_sparse_get(vmm, page, vmm->start, limit);
> +		mutex_unlock(&vmm->mutex.ref);
> +	} else {
> +		ret =3D nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
> +	}
>  	if (ret)
>  		return ret;
> =20

[Severity: Medium]
Can BAR2 page tables be left with invalid PTEs if a mapping rollback happens
during nvkm_vmm_boot_ptes()?

nvkm_vmm_boot() sets vmm->bootstrapped =3D true only after nvkm_vmm_boot_pt=
es()
completes.  During nvkm_vmm_boot_ptes() -> nv50_instobj_boot() ->
nv50_instobj_kmap(), each page table is mapped into BAR2 and then mapped for
CPU access via io_mapping_map_wc().

If io_mapping_map_wc() returns NULL (for example when ioremap_wc() fails
under CONFIG_HAVE_ATOMIC_IOMAP), nv50_instobj_kmap() rolls back via
nvkm_vmm_put() -> __nvkm_vmm_ptes_unmap_put().  Since vmm->bootstrapped is
still false, invalid PTEs are written instead of sparse ones.

Because nv50_instobj_boot() does not fail nvkm_vmm_boot(), bootstrap still
succeeds with invalid PTEs in BAR2, re-exposing the GPU to fatal PRI MMU
faults on speculative WC reads.  Setting vmm->bootstrapped =3D true right
after nvkm_vmm_ptes_sparse_get() or nvkm_vmm_ptes_get() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214222318.1742=
0-1-mohamedahmedegypt2001@gmail.com?part=3D1
