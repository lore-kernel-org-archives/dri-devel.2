Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2513F606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOLymo5f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AA2210E5BE;
	Tue,  8 Dec 2026 10:40:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFD6E10E5BE
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:40:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E89E86231E;
 Tue,  8 Dec 2026 10:40:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9F11F0092B;
 Tue,  8 Dec 2026 10:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796726438;
 bh=FHhI2hBpRQE5VU2wPtVsTRmxnsjTdq6CyEDtgwUA/jc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gOLymo5f73nMQIGjfqX03L88Wf26MWoERwaytKPDLL8TKqC8jexPxvQhX3MoDG5qW
 jSnic5mmzYLLSPGVZKjAGHRJfZwNHtpA7b1hF/NqV2CxG11mqT6qumwzbIpYHVBGYw
 Lv472IAib70UN834B/uKxEnF6h/gvENsh9QKEnPIrh1urRs3bq6BErq1iOJvthgB6T
 wEVzhHMkg67btP43l3ArfZE29O+u3cFbFNfSiprQg/5BWeDcht/HbhBPZpgp2YQLQ/
 vfxeT0G1Ouxxe3x0ds/8s4n3DyAKXhSqTdxNTrzRHYBhWRCtCHihWz4iFnHrFNl8dY
 o5xrg4WmptgTg==
Message-ID: <sashiko-outbox-256215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] misc: fastrpc: validate VMA backing and bounds for
 mapped invoke args
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208101641.11732-5-hujt25@mail2.sysu.edu.cn>
References: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
 <20261208101641.11732-5-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:40:38 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] misc: fastrpc: vm_pgoff/vm_file checks break DRM PRIME in
  fastrpc_get_args()
- [Medium] misc: fastrpc: fastrpc_get_args() trusts vm_pgoff on
  MAP_PRIVATE CoW VMAs
--

commit cee8bc768a35cfe808b3e3e2089bde5201abca87
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

misc: fastrpc: validate VMA backing and bounds for mapped invoke args

This commit validates mapped invoke arguments in fastrpc_get_args() by
checking for pointer-plus-length overflow, verifying the VMA backing file
and bounds, and adding vma->vm_pgoff to the derived DMA address offset.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index de1bb019138ab..79f7012d7a911 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -1172,20 +1172,58 @@ static int fastrpc_get_args(u32 kernel, struct fa=
strpc_invoke_ctx *ctx)

[ ... ]

> +			if (ctx->args[i].ptr) {
> +				u64 pgoff_bytes, offset, page_offset;
> +
> +				mmap_read_lock(current->mm);
> +				vma =3D vma_lookup(current->mm, ctx->args[i].ptr);
> +				if (!vma ||
> +				    vma->vm_file !=3D ctx->maps[i]->buf->file ||
> +				    end >=3D vma->vm_end ||
> +				    vma->vm_pgoff >
> +				    (ctx->maps[i]->size >> PAGE_SHIFT)) {
> +					mmap_read_unlock(current->mm);
> +					err =3D -EINVAL;
> +					goto bail;
> +				}
> +				pgoff_bytes =3D (u64)vma->vm_pgoff << PAGE_SHIFT;

[Severity: High]
Does checking vma->vm_file and treating vma->vm_pgoff as a zero-based
buffer offset regress DRM PRIME dma-buf sharing?

The dma_buf_ops.mmap contract lets exporters replace vma->vm_file and
adjust vma->vm_pgoff.  In drm/msm, drm_gem_dmabuf_mmap() ->
drm_gem_prime_mmap() adds the fake DRM VMA offset (starting at
DRM_FILE_PAGE_OFFSET_START, 4 GiB on 64-bit) to vma->vm_pgoff.

This rejects GPU-to-DSP PRIME buffers smaller than 4 GiB on 64-bit (or
256 MiB on 32-bit) with -EINVAL, and shifts pages[i].addr by the fake
offset for larger buffers.  Exporters that replace vma->vm_file in
dma_buf_ops.mmap are also rejected.

> +				if (check_add_overflow(pgoff_bytes,
> +						       ctx->args[i].ptr -
> +						       vma->vm_start,
> +						       &offset) ||
> +				    check_add_overflow(pgoff_bytes,
> +						       (ctx->args[i].ptr & PAGE_MASK) -
> +						       vma->vm_start,
> +						       &page_offset)) {
> +					mmap_read_unlock(current->mm);
> +					err =3D -EINVAL;
> +					goto bail;
> +				}
> +				mmap_read_unlock(current->mm);
> +
> +				if (offset > ctx->maps[i]->size ||
> +				    len > ctx->maps[i]->size - offset) {
> +					err =3D -EINVAL;
> +					goto bail;
> +				}
> +				pages[i].addr +=3D page_offset;

[Severity: Medium]
Can a MAP_PRIVATE mapping cause vma->vm_pgoff to hold a physical PFN
here?

When userspace maps a dma-buf with MAP_PRIVATE via fastrpc_mmap() ->
dma_mmap_coherent() -> iommu_dma_mmap() -> remap_pfn_range(),
get_remap_pgoff() overwrites vma->vm_pgoff with the physical PFN on
copy-on-write mappings.

Because vma_is_cow_mapping(vma) is not rejected, MAP_PRIVATE mappings
either fail with -EINVAL when the PFN exceeds the buffer page count, or
shift pages[i].addr by pfn << PAGE_SHIFT when it fits.  In the latter
case, varying len against the size bound also leaks the physical PFN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208101641.1173=
2-1-hujt25@mail2.sysu.edu.cn?part=3D4
