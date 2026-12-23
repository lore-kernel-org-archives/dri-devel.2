Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6044606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2IJNKRf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EC8810F115;
	Wed, 23 Dec 2026 00:09:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE9FC10F115
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 00:09:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 71FD860576;
 Wed, 23 Dec 2026 00:09:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086681F000D9;
 Wed, 23 Dec 2026 00:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797984567;
 bh=nfBaa+zoQk0c6kRrBAXGep1cDuGxUiLPaE4uAmdKXlc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=k2IJNKRfjPgp6oG831Vc4Bh7oi/Z9yBKNYFbjN98CPIiZlNvhmCIAXObHSs1vNTPA
 LDRrJDP/M26yQC7GBcBh+qZ9wlEpLl+DYw2pVKqXR2AdJ+n3UQveQ7g9g/1a+XY+St
 RUY48/OIKKPubio/8flutiTIio/KX6R86aBZBaVDwIgGbnnznyuKVCqYBCkRq065Qg
 uNagzM6f0SHsH8QiKAZUzPCdvDF6dh5w2k/lgXd7QlnTgYIfsMlH/ZlZmUvuWLLdn2
 qhYl3sIi35KXmcIhEb6ufXTt4iSLCCSFYls/oz37NGzlsKIrei/uYN9o6nkdHCQOCq
 C2n/ZXS3OUG4A==
Message-ID: <sashiko-outbox-285164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] misc: fastrpc: release unused remote heap on
 shutdown
To: "Jialin Yang" <zeshimengxin71453@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-fastrpc-reusable-cma-v4-2-061ab02e6c56@gmail.com>
References: <20261222-fastrpc-reusable-cma-v4-0-061ab02e6c56@gmail.com>
 <20261222-fastrpc-reusable-cma-v4-2-061ab02e6c56@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 00:09:26 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] misc: fastrpc: CMA alignment failure in
  fastrpc_init_reserved_mem() when CONFIG_CMA_ALIGNMENT exceeds DT
  alignment
--

commit 4608a4a77b75ecf3b59e8094d37284720b5e7ddd
Author: Jialin Yang <zeshimengxin71453@gmail.com>

misc: fastrpc: release unused remote heap on shutdown

This commit adds a driver shutdown callback to release the unused Audio
PD reserved-memory region back to the HLOS and free its coherent CMA
allocation on reboot or power-off, guarded by a monotonic
remote_heap_sent flag.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index fa63c68cc3e58..3858cd7dea393 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2926,13 +2932,13 @@ static int fastrpc_rpmsg_probe(struct rpmsg_devic=
e *rpdev)
>  	spin_unlock_irqrestore(&data->lock, flags);
> =20
>  	of_platform_depopulate(rdev);
> -	fastrpc_release_reserved_mem(data, rdev);
> +	fastrpc_release_reserved_mem(data, rdev, false);
>  	rdev->dma_mask =3D NULL;
>  	fastrpc_channel_ctx_put(data);
>  	return err;
> =20
>  err_free_data:
> -	fastrpc_release_reserved_mem(data, rdev);
> +	fastrpc_release_reserved_mem(data, rdev, false);
>  	rdev->dma_mask =3D NULL;
>  	dev_set_drvdata(&rpdev->dev, NULL);
>  	kfree(data);

[Severity: Low]
Can the full-region dma_alloc_coherent() in fastrpc_init_reserved_mem()
(from commit "misc: fastrpc: allocate reusable CMA heap before SCM
assign") fail with -ENOMEM when CONFIG_CMA_ALIGNMENT exceeds the DT
reserved-memory alignment?

In arch/arm64/boot/dts/qcom/sdm630.dtsi, adsp_mem is a reusable 8 MiB
pool with 4 MiB alignment, so memblock can place it on a 4 MiB boundary
that is not 8 MiB aligned.  dma_alloc_coherent() reaches
cma_alloc_aligned(), which aligns to min(get_order(size),
CONFIG_CMA_ALIGNMENT); with CONFIG_CMA_ALIGNMENT set to 11 or 12, an
8 MiB request requires 8 MiB alignment and cma_range_alloc() returns
NULL.

__dma_direct_alloc_pages() then falls back to alloc_pages_exact_nid(),
which either fails or returns memory outside res.start, tripping the
dma_addr !=3D res.start check and failing ADSP fastrpc_rpmsg_probe() with
-ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-fastrpc-re=
usable-cma-v4-0-061ab02e6c56@gmail.com?part=3D2
