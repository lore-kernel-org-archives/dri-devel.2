Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BC7606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrnpgwFA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CAB510E703;
	Tue,  8 Dec 2026 13:47:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30E8610E703
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:47:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0150B4193C;
 Tue,  8 Dec 2026 13:47:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72D11F0092B;
 Tue,  8 Dec 2026 13:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737654;
 bh=gR7nE9qPFhLNTwYJ+uitmhEHrAQJ/e+MDtzyiLAhEz8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UrnpgwFAqZwgNSiJWpNCEw4/BxaNBeLRSlCv6TNslvkqadNiV55T+qDb74eIEQCwT
 pYt9kwKLW2ZF2LD82anb6rKo9D3ulGdGYxgRItUb72+awslLgDm9MFhbgT7YAgkQ1y
 BRV3+hUcBLsTa+nR13QUTkKSh3n28/lpdQsda2pflZ/Fd13QiEBocsoPSM7M7gSAv7
 a/GQOD2tqSru125szeKrFna20EjQx++8TyjOoBOWp2y7RT3cGEBMd/eYIoj7ZDP9i+
 Ts5BeSSJ+MpQaIkwVPqJP1Mo6bw6CFJZqphSpckiXNu0/OJHVsuSL9VtcTpAQhXUPJ
 /vDiZS7SsQ74w==
Message-ID: <sashiko-outbox-256667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] misc: fastrpc: exclude mapped buffers from
 inline overlap calculation
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208132907.25686-4-hujt25@mail2.sysu.edu.cn>
References: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
 <20261208132907.25686-4-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:47:34 +0000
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
- [Medium] misc: fastrpc: fastrpc_put_args() reads DMA rpra fields
  without READ_ONCE()
- [Low] misc: fastrpc: fastrpc_put_args() allows reads from DMA metadata
  header
--

commit 6fee84e54efa22b8435ff8625c0ec34bfc8ae8ca
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

misc: fastrpc: exclude mapped buffers from inline overlap calculation

This commit skips mapped and zero-length buffers when computing inline
buffer overlaps in fastrpc_get_buff_overlaps(), and adds bounds checks
for inline buffer copies in fastrpc_get_args() and fastrpc_put_args().

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index d141235154b29..81880e73fab7b 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -1260,17 +1281,29 @@ static int fastrpc_put_args(struct fastrpc_invoke=
_ctx *ctx,
> =20
>  	for (i =3D inbufs; i < ctx->nbufs; ++i) {
>  		if (!ctx->maps[i]) {
> -			void *src =3D (void *)(uintptr_t)rpra[i].buf.pv;
> +			u64 src =3D rpra[i].buf.pv;
>  			void *dst =3D (void *)(uintptr_t)ctx->args[i].ptr;
>  			u64 len =3D rpra[i].buf.len;
> +			u64 buf_start =3D (uintptr_t)ctx->buf->virt;
> +			u64 buf_end =3D buf_start + ctx->buf->size;

[Severity: Low]
Should buf_start exclude the metadata header by adding
fastrpc_get_meta_size(ctx), matching the lower-bound check in
fastrpc_get_args()?

Setting buf_start to ctx->buf->virt allows a malfunctioning or compromised
DSP that modifies rpra[i].buf.pv in the shared DMA buffer to point into the
metadata header and leak kernel virtual pointers (rpra[].buf.pv) and DMA
addresses (pages[].addr) to userspace via copy_to_user().

> +
> +			if (!len)
> +				continue;
> +
> +			if (src < buf_start || src > buf_end ||
> +			    len > buf_end - src) {
> +				ret =3D -EINVAL;
> +				goto cleanup_fdlist;
> +			}
> =20
>  			if (!kernel) {
> -				if (copy_to_user((void __user *)dst, src, len)) {
> +				if (copy_to_user((void __user *)dst,
> +						 (void *)(uintptr_t)src, len)) {
>  					ret =3D -EFAULT;
>  					goto cleanup_fdlist;
>  				}
>  			} else {
> -				memcpy(dst, src, len);
> +				memcpy(dst, (void *)(uintptr_t)src, len);
>  			}

[Severity: Medium]
Can the compiler reload rpra[i].buf.pv or rpra[i].buf.len after the bounds
check here, bypassing it via a double-fetch?

ctx->rpra resides in ctx->buf->virt, which remains DMA-mapped to the DSP
until fastrpc_context_free().  Without READ_ONCE() on src and len, a
compiler reload racing with a DSP write can pass unchecked values to
copy_to_user() or memcpy(), causing an out-of-bounds kernel read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208132907.2568=
6-1-hujt25@mail2.sysu.edu.cn?part=3D3
