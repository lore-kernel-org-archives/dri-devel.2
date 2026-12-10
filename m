Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1E1606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxaCB3D2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22753112D86;
	Thu, 10 Dec 2026 18:22:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBF85112D86
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:22:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7093F60EEB;
 Thu, 10 Dec 2026 18:22:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154F51F0092B;
 Thu, 10 Dec 2026 18:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926956;
 bh=FVlpHjeVG5E0GrqpD7dSzDbK0Yhm5hflj3iivOS6du4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oxaCB3D23q0L+BbOiab0jKbbkFiX3xjIHK0yW3ZOe9hwJaUn1Mc8fLvGmq07puqJy
 gAjhARyc0TY41zk+G9PPGQkD4f8T1Qo4t3qitCeqHXxew9bzeZ3en07aHXn/AuQCFq
 sUZTjCL2KCchG3PK3I5JhLIuXc2HnmCSwZkjoGZbu6rEAf37dwD97CCxgGZ2bkCkVk
 FjJLw4+6o7dNNAWJugYHJMEuBZAABH0twGlDyV+O2S4VIoQrmw3IPioKJgpDG0HHq9
 b94peSpHhpwamYZXtY7wgm8Mbq2xqIg1O4TJBRxoTS9dvd6yXtAFkWFIlugpRffOTE
 aOJxjiJIJ07MQ==
Message-ID: <sashiko-outbox-261838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000
To: "Gray David" <3059305632@qq.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com>
References: <tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:22:35 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] misc: fastrpc: 0xefffffff DMA mask fails probe under direct
  DMA/passthrough
- [Medium] misc: fastrpc: fastrpc_cb_init() does not reserve IOVAs below
  0x80000000
--

commit 1e74bb2ee3eb11fb5a519ee69d9ca0454f237520
Author: Gray David <3059305632@qq.com>

misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000

This commit adds a dma_limit_cdsp field to struct fastrpc_soc_data and
uses it to call dma_set_mask_and_coherent(dev, 0xefffffff) for SC8280XP
CDSP compute context banks in fastrpc_cb_init().

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..0b3c12bae4c0c 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2495,6 +2496,17 @@ static int fastrpc_cb_init(struct platform_device =
*pdev)
>  		dma_bits =3D cctx->soc_data->dma_addr_bits_cdsp;
> =20
>  	spin_unlock_irqrestore(&cctx->lock, flags);
> +	if (cctx->domain_id =3D=3D CDSP_DOMAIN_ID && cctx->soc_data->dma_limit_=
cdsp) {
> +		rc =3D dma_set_mask_and_coherent(dev,
> +					       cctx->soc_data->dma_limit_cdsp);
> +		if (rc) {
> +			dev_err(dev, "DMA limit %#llx setup failed\n",
> +				cctx->soc_data->dma_limit_cdsp);
> +			return rc;
> +		}
> +		return 0;
> +	}
> +
>  	rc =3D dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
>  	if (rc) {
>  		dev_err(dev, "%u-bit DMA enable failed\n", dma_bits);

[Severity: Medium]
Will passing 0xefffffff to dma_set_mask_and_coherent() fail probe when
the compute context bank uses an identity IOMMU domain?

When booting with iommu.passthrough=3D1 (or
CONFIG_IOMMU_DEFAULT_PASSTHROUGH=3Dy), qcom_smmu_def_domain_type() does
not force IOMMU_DOMAIN_DMA for qcom,fastrpc-compute-cb, so the device
attaches to IOMMU_DOMAIN_IDENTITY.  device_iommu_mapped() still returns
true because dev->iommu_group is set, but iommu_setup_dma_ops() leaves
use_dma_iommu(dev) false and dma_set_mask() falls back to
dma_direct_supported().

Because 0xefffffff is smaller than both DMA_BIT_MASK(32) and arm64's
zone_dma_limit (0xffffffff on SC8280XP), dma_direct_supported() rejects
it with -EIO.  fastrpc_cb_devices_create() then tears down all compute
context banks and aborts fastrpc_rpmsg_probe().

Keeping DMA_BIT_MASK(32) and capping dev->bus_dma_limit (or applying
the cap only when use_dma_iommu(dev) is true) would avoid breaking
direct/passthrough DMA.

[Severity: Medium]
Does capping the DMA mask at 0xefffffff prevent IOVAs from spilling
below 0x80000000?

iommu_dma_init_domain() initializes the IOVA domain lower bound at PFN
1 (0x1000), and iommu_dma_alloc_iova() aligns each allocation to a
power-of-two size boundary via alloc_iova_fast(..., true).  Large
buffers can therefore spill below 0x80000000 well before the 1.75 GiB
window is exhausted (for example, four 300 MiB buffers align to 512 MiB
boundaries and place the fourth at 0x60000000).

When that happens, Linux DMA allocation and mapping succeed instead of
returning -ENOMEM, and CDSP QuRT later rejects the IOVA with
AEE_EQURTMEMMAPCREATE on FASTRPC_IOCTL_MEM_MAP or FASTRPC_IOCTL_INVOKE
(or leaves FASTRPC_IOCTL_ALLOC_DMA_BUF returning an unusable dmabuf
fd).

Reserving [0, 0x80000000) with dma_iova_try_alloc(), similar to
iris_reserve_iova_region() in
drivers/media/platform/qcom/iris/iris_probe.c, would enforce the lower
bound without consuming physical memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9324A0BD5FE=
C4C8F34258EC75BB4F80E7105@qq.com?part=3D1
