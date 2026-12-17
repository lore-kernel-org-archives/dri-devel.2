Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C519C606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0CI2OPf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3847E1131B8;
	Thu, 17 Dec 2026 15:45:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E22F1131B8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:45:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD96A42A09;
 Thu, 17 Dec 2026 15:45:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9D51F000D9;
 Thu, 17 Dec 2026 15:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797522316;
 bh=MqmurabYesMJUf9qI/u59Al6nxlOdmStXjRie+2KX8k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=V0CI2OPf674o8EDqbTjaBb3nSZuNfoiCMfSz+vFCcWiD1EgzKndHZgXvIjg1RcubU
 lecTmQUNJWvtuHdsBAabSnD6ncRuxiYa+tiKbPr7AoGoSUYTfok88BDShXwQvmb6tb
 /tF6VTT6oTbwaOvj+zm4j1/TQgZjRKbrEXnPWZ1YalCXS80WHKSMC61vCAu49cNdHB
 ziDsDKUjrdSyfykmxjPOPOvTwzSAep8icDPGJG2VRoj1syASSBj+EFYA49x7P+vWgy
 IZJp13Bw3zL+4Ptjp3l0LHYZ2dfBLPlagR0XHUZAvWA1JDfewx9AqK5fXQ1wbDi9En
 QOFO69e/CEHog==
Message-ID: <sashiko-outbox-275588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: don't dereference the user from
 dma-buf callbacks
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-fastrpc-uaf-v2-1-e2a0130694cb@oss.qualcomm.com>
References: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
 <20261217-fastrpc-uaf-v2-1-e2a0130694cb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:45:16 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] misc: fastrpc: unused dangling fl pointer left in struct
  fastrpc_buf
--

commit ff0e117a407c5ee8f73d192185cc49c4b4304898
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

misc: fastrpc: don't dereference the user from dma-buf callbacks

This commit stores the raw DMA handle in struct fastrpc_buf and uses it in
fastrpc_buf_free(), fastrpc_dma_buf_attach(), and fastrpc_mmap(), instead
of stripping the SID via buf->fl->cctx.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 283521a70ecfa..b93d441ff033a 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -232,6 +232,8 @@ struct fastrpc_buf {
>  	struct dma_buf *dmabuf;
>  	struct device *dev;
>  	void *virt;
> +	/* Raw DMA API handle, without the SID offset */
> +	dma_addr_t dma_handle;
>  	dma_addr_t dma_addr;
>  	u64 size;
>  	/* Lock for dma buf attachments */

[Severity: Low]
Can the fl field be removed from struct fastrpc_buf now?  With the
buf->fl->cctx dereferences gone, buf->fl is only assigned in
__fastrpc_buf_alloc() and never read.

Keeping a write-only pointer that dangles once struct fastrpc_user is
freed makes it easy to reintroduce the same use-after-free.  Dropping it
also lets __fastrpc_buf_alloc() drop its unused fl parameter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-fastrpc-ua=
f-v2-0-e2a0130694cb@oss.qualcomm.com?part=3D1
