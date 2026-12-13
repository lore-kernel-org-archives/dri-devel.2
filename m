Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6754B606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvbFhmmk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFA0810E656;
	Sun, 13 Dec 2026 14:55:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4244510E656
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:54:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4F20A60CD9;
 Sun, 13 Dec 2026 14:54:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76DF1F00936;
 Sun, 13 Dec 2026 14:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797173694;
 bh=K0f5QtGT0g9de3GpVpKXt7FvJ0z1UjD8w2pC2tsHd90=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bvbFhmmk7V4JPGBEs5ZOeMzezjRkKaDK/buU6UtPdfbT88ZWiYkWZFc8Nhypev+Bg
 hBFN1fO/VZBviaDwxA8ttJ8LMDHALRKnC++FJN3X9/8qQGayi5EffMsENbVuuWrGAb
 4rSBDmxmrQtWtVYciCB2p53EPHRB+9D5pVNY5BYUwgbqXRw7PeDjereza8sotxIL+x
 BpTBDtByYP668eoNh6yshm+l4yZNxk24j5HHGA1D6t2SjJrCoI5jVDRCrOhBeeuQ6B
 8LGIiqTH4KicNimnJ6Q2ektO4SdBqoFSmeBFPANbwGfFB2xD9nTAI1puR0CA54xinx
 43v9uGQrqUAQw==
Message-ID: <sashiko-outbox-266873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of
 fastrpc_user in dma-buf ops
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 14:54:53 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] misc: fastrpc: unused dangling fl pointer retained in struct
  fastrpc_buf
--

commit d2cff6e39e1f0154e607dcf6d6cb9443e0ca3df4
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops

This commit saves the handle returned by dma_alloc_coherent() in struct
fastrpc_buf and uses it in the DMA API calls so that dma-buf ops no longer
dereference buf->fl->cctx.  It also removes the now unused
fastrpc_ipa_to_dma_addr() helper.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..0833dec767993 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -231,7 +231,10 @@ struct fastrpc_buf {
>  	struct dma_buf *dmabuf;
>  	struct device *dev;
>  	void *virt;
> +	/* DSP-visible IOVA, may include SID bits */
>  	dma_addr_t dma_addr;
> +	/* Handle from dma_alloc_coherent(), without the SID bits */
> +	dma_addr_t dma_handle;
>  	u64 size;
>  	/* Lock for dma buf attachments */
>  	struct mutex lock;

[Severity: Low]
Can struct fastrpc_buf's fl field and the fl parameter of
__fastrpc_buf_alloc() be removed now as well?

After removing the buf->fl->cctx dereferences in fastrpc_buf_free(),
fastrpc_dma_buf_attach(), and fastrpc_mmap(), buf->fl is only assigned in
__fastrpc_buf_alloc() and never read.  Dropping it avoids leaving a
dangling fastrpc_user pointer in exported dma-bufs for future callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213144138.9952=
2-1-shengchao.guo@oss.qualcomm.com?part=3D1
