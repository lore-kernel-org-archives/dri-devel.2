Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872AF606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIUX2AKD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1D5A10E70B;
	Tue,  8 Dec 2026 13:52:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDDC710E690
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:52:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A8C1B403B6;
 Tue,  8 Dec 2026 13:52:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79AA01F00A04;
 Tue,  8 Dec 2026 13:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737930;
 bh=Qg16ktd5qT6UV3mUc8bsTiUnf1lLuv2E3tS7Ik5T2Ok=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IIUX2AKDa9QY/BxTCdqFvyCrkfWvvRa+nqplAattzroh5pQEM/zQMIo/PFw3gTTpF
 dVfc12O6CZbazvG2lM1f7m7kY94JWLkuNKUmn+QdG87OEu6dstuLvSG6ccWesad3J4
 7f7+/IEtOZYQ9AnKQaPZU6bQmqMOTfBba7i9iMwVKDL4YwfTYgZuQZK8jyYtp4byXA
 A9O1HdqVU8BdmPnNGyoAuFr2UGYbjEULw9E/2jFx/FqKB2pgB6z9vf0Pklk/2IXos4
 tJxt6cxhwy0fByCdFoT+kKurtkzHdc5D+Mmm/00uellBOX6cmz+8wsXCRlWTHiND30
 Np2mj1ZKYIOrg==
Message-ID: <sashiko-outbox-256675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: validate VMA and bounds for
 mapped invoke args
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208132907.25686-5-hujt25@mail2.sysu.edu.cn>
References: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
 <20261208132907.25686-5-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:52:09 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] misc: fastrpc: fastrpc_get_args() needlessly rejects
  anonymous VMAs
--

commit d48e9514d1404342a25cb7947582233288d3376d
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

misc: fastrpc: validate VMA and bounds for mapped invoke args

This patch adds overflow, VMA, and map-size bounds checks in
fastrpc_get_args() when computing the DSP IOVA offset and size for
mapped invoke arguments.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 81880e73fab7b..f0ecbd34bed35 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -1172,20 +1172,41 @@ static int fastrpc_get_args(u32 kernel, struct fa=
strpc_invoke_ctx *ctx)
> =20
>  		if (ctx->maps[i]) {
>  			struct vm_area_struct *vma =3D NULL;
> +			u64 end, offset =3D 0, page_offset =3D 0;
> =20
> -			rpra[i].buf.pv =3D (u64) ctx->args[i].ptr;
> +			if (check_add_overflow(ctx->args[i].ptr, len - 1, &end)) {
> +				err =3D -EINVAL;
> +				goto bail;
> +			}
> +
> +			rpra[i].buf.pv =3D (u64)ctx->args[i].ptr;
>  			pages[i].addr =3D ctx->maps[i]->dma_addr;
> =20
> -			mmap_read_lock(current->mm);
> -			vma =3D vma_lookup(current->mm, ctx->args[i].ptr);
> -			if (vma)
> -				pages[i].addr +=3D (ctx->args[i].ptr & PAGE_MASK) -
> -						 vma->vm_start;
> -			mmap_read_unlock(current->mm);
> +			if (ctx->args[i].ptr) {
> +				mmap_read_lock(current->mm);
> +				vma =3D vma_lookup(current->mm, ctx->args[i].ptr);
> +				if (!vma || !vma->vm_file ||
> +				    end >=3D vma->vm_end) {
> +					mmap_read_unlock(current->mm);
> +					err =3D -EINVAL;
> +					goto bail;
> +				}

[Severity: Medium]
Can the !vma->vm_file check break userspace that passes a pointer in an
anonymous VMA alongside a dma-buf fd?

FastRPC supports dma-bufs without a CPU mapping (FASTRPC_MAP_FD_NOMAP),
and struct fastrpc_invoke_args has no offset field, so userspace can use
an anonymous VMA to pass sub-buffer offsets via ptr - vma->vm_start.
This check rejects those invocations with -EINVAL.

Because vma->vm_file is not matched against the dma-buf file, it still
allows unrelated file-backed VMAs, while the overflow, vma->vm_end, and
ctx->maps[i]->size checks already bound pages[i].addr and pages[i].size.
Dropping !vma->vm_file keeps that protection without this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208132907.2568=
6-1-hujt25@mail2.sysu.edu.cn?part=3D4
