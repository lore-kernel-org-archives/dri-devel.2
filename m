Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D1B606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izIrJAB0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C15010E5B9;
	Fri, 18 Dec 2026 10:14:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3085A10E5B9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:14:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A54354118F;
 Fri, 18 Dec 2026 10:14:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7655D1F000D9;
 Fri, 18 Dec 2026 10:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797588855;
 bh=ww9WLZU4Wl5CpLFD3iV3fjE9ZYdOmvkrP6Urh/GLH7Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=izIrJAB0sDag/XZe3V60/gLSkiLzSeDiwVfmYzlynLIDkp0phBLu+hBF7o+TprMda
 Ot8jPl9dV9e8TSQxYvdjIFJja+5eJfR3RhrqqJrd5Fy/t+qOTYNsrYnBXhckTtJpTL
 GKN4Y10159UE1xZDtTqVQjC8Vd4nlZUcSyy3rxlH1KeTur+cJQQmvhI1Uq7Z7Y6wIi
 7q+sRsrO6KR23xc6nqliz88zuGjXOS0F5KVm3M3mHes6Uze69yTScioTw5GxOw74vI
 TYC61OPJA4lN8N/9BydNjVzZbbCJ7sToGnAcviZJO4CtPv+oyKC9jSc5D8cslcuDsZ
 Au4hIOGyw3f/Q==
Message-ID: <sashiko-outbox-277276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] misc: fastrpc: don't dereference the user from
 dma-buf callbacks
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-fastrpc-uaf-v3-1-9715b602b5fd@oss.qualcomm.com>
References: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
 <20261218-fastrpc-uaf-v3-1-9715b602b5fd@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:14:15 +0000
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
- [Low] misc: fastrpc: unused fl parameter left in __fastrpc_buf_alloc()
--

commit 2b2103f0b47aadf2ae941961d228d22e405daafb
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

misc: fastrpc: don't dereference the user from dma-buf callbacks

This commit stores the raw DMA API handle in struct fastrpc_buf and uses
it in dma-buf callbacks and buffer free paths instead of dereferencing
buf->fl->cctx to strip the SID from the DSP address.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 283521a70ecfa..8b3529ca7b023 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -504,14 +496,13 @@ static int __fastrpc_buf_alloc(struct fastrpc_user =
*fl, struct device *dev,
>  	INIT_LIST_HEAD(&buf->node);
>  	mutex_init(&buf->lock);
> =20
> -	buf->fl =3D fl;

[Severity: Low]
Can the fl parameter be dropped from __fastrpc_buf_alloc() now that
buf->fl =3D fl is gone?  It is no longer referenced in the function body,
which triggers -Wunused-parameter warnings under W=3D2 builds, and
__fastrpc_buf_alloc() is only called from fastrpc_buf_alloc() and
fastrpc_remote_heap_alloc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-fastrpc-ua=
f-v3-0-9715b602b5fd@oss.qualcomm.com?part=3D1
