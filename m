Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D11606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1zEQlI+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D2C310E88B;
	Mon, 14 Dec 2026 15:51:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB74710E88B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:51:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8120540E20;
 Mon, 14 Dec 2026 15:51:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527F21F00936;
 Mon, 14 Dec 2026 15:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797263461;
 bh=/EirJ8sex14kDUNaXSq7nyScKPH9aMrfjcJMhfxmJ0A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=K1zEQlI+H1O5OrsW7+untiHlI/Wvjs3uuRp3LXsa6HnFaR7hwjcstu318zRe9GYnH
 huoWUeDUBC/nDqDU2ybXSyoH0c5ifVjHqEdanFDtydhNcTtketYAGoY5TF0uE4UWf3
 E8o+v5W1GVULpEUkFzJrGK534GX+Ml//O7J2ICULe3x4iohBviOtSGw9+QVGL2Qnyn
 eEqQbOVBFg2GjfM6KUNyqe7TuHkzBqYkRiCKbpelloKf2UqCONaIV1goekxmikSifI
 OPEkcY/k4UOCrQTSbUGmHm3bpa9tayLWLX/ObH8/HZDzVt4lmLA0CEG0xb8h9Lwfp/
 YHVV/4GsvbfsQ==
Message-ID: <sashiko-outbox-268932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] misc: fastrpc: hold a user reference for exported DMA
 buffers
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com>
References: <20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:51:00 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] misc: fastrpc: refcount cycle between exported dma-buf and
  fastrpc_user
- [High] misc: fastrpc: session SMMU context bank reused while user
  mappings remain
- [Medium] misc: fastrpc: exported dma-buf pins dead user DMA
  allocations and list entry
--

commit 84265d4512bc85debba4a660da4293ae36a94b65
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

misc: fastrpc: hold a user reference for exported DMA buffers

This commit takes a reference on struct fastrpc_user in
fastrpc_dmabuf_alloc() for every exported dma-buf and drops it in
fastrpc_release() to prevent a use-after-free when the device file is
closed before the dma-buf is released.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..7ac72ed57c729 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -871,8 +871,10 @@ static void fastrpc_unmap_dma_buf(struct dma_buf_att=
achment *attach,
>  static void fastrpc_release(struct dma_buf *dmabuf)
>  {
>  	struct fastrpc_buf *buffer =3D dmabuf->priv;
> +	struct fastrpc_user *fl =3D buffer->fl;
> =20
>  	fastrpc_buf_free(buffer);
> +	fastrpc_user_put(fl);
>  }
> =20
>  static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
> @@ -1937,6 +1939,8 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user=
 *fl, char __user *argp)
>  		return err;
>  	}
> =20
> +	fastrpc_user_get(fl);
> +
>  	bp.fd =3D get_unused_fd_flags(O_ACCMODE);
>  	if (bp.fd < 0) {
>  		dma_buf_put(buf->dmabuf);

[Severity: High]
Can taking a fastrpc_user reference here create an unbreakable refcount
cycle between fl and the exported dma-buf?

fastrpc_map_attach() holds a dma_buf_get() reference on fl->maps, and
fl->maps is only drained in fastrpc_user_free(), not in
fastrpc_device_release().

If a process maps its own exported dma-buf onto fl->maps (for example in
fastrpc_init_create_process()) and closes the device fd, fl->refcount
cannot reach zero until fastrpc_release() runs, which in turn waits on
fastrpc_user_free().

This permanently leaks struct fastrpc_user, fl->init_mem, and the
exported dma-buf's coherent DMA memory.  Since the dma-buf callbacks
only use buf->fl->cctx to read cctx->soc_data->sid_pos, storing the raw
dma_addr or soc_data pointer on struct fastrpc_buf would avoid the cycle.

[Severity: Medium]
Does pinning fl for the lifetime of an exported dma-buf retain unrelated
DMA allocations after the device fd is closed?

Even when the dma-buf is never mapped on fl->maps, deferring
fastrpc_user_free() keeps fl on cctx->users and holds fl->init_mem (2 MiB
to 8 MiB of coherent DMA memory) and fl->mmaps allocated for as long as
any consumer keeps the exported dma-buf open.

[Severity: High]
Could deferring fastrpc_user_free() allow a reused session to inherit the
previous user's SMMU mappings?

fastrpc_device_release() immediately returns fl->sctx to the free pool
via fastrpc_session_free(), while fastrpc_user_free() is what unmaps
fl->init_mem, fl->mmaps, and fl->maps from fl->sctx->dev and revokes
FASTRPC_ATTR_SECUREMAP Stage-2 VMID permissions via qcom_scm_assign_mem().

If a process closes the device fd while keeping an exported dma-buf open,
the next fastrpc_device_open() caller gets the same session context bank
and stream ID from fastrpc_session_alloc() with the closed user's
private mappings still active in that SMMU domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-fastrpc-ua=
f-v1-1-336423ccd663@oss.qualcomm.com?part=3D1
