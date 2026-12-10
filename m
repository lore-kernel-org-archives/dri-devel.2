Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8457F606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVT9NjEu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAF4910ED9F;
	Thu, 10 Dec 2026 19:16:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 160EF10ED9F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:16:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1522460627;
 Thu, 10 Dec 2026 19:16:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB761F00936;
 Thu, 10 Dec 2026 19:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930179;
 bh=pxg1gvYF2K46Mpzm1M+vEnsoYd7jnj9u5aFJZbt+a1g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SVT9NjEuvcwh7DY0Ol8Mso+4CVgZWZd/vsQ++CdPxJXd2cjaS74wdrgOV+qv53YoB
 a6B4coG8PQX77MmLPG+YUEl/iAuW2Ow38ZUc7NfYoX49oegnERgyc5kmb42bmrmJfL
 iSELTIuJBZrAmPVb3kPgB7KXeNZbku7+r/zDidJ7SS8QLZTD9y8WtWJfJGfvFaEq0x
 OW1SP6l6z7vWNwRAugP7gwhyqCoIimUpZbXVbCgZoZ/EE7NTUJvGABIP7o7nceqYZE
 tboDu68ByzQSldmLpe91u5OWWY4J9/g4cqC0liJ4kSFhDLru5gI6+oaiYGhxika8Ou
 MtwEDC7zI4Kxw==
Message-ID: <sashiko-outbox-261904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000
To: "Gray David" <3059305632@qq.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_AF3BA45807F139A0B51FF24C89542F2EC105@qq.com>
References: <tencent_AF3BA45807F139A0B51FF24C89542F2EC105@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:16:19 +0000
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
- [Medium] misc: fastrpc: unsafe IOMMU domain check in fastrpc_cb_init()
--

commit 2bebf604c5196f4057e3f710562a7dde6759691a
Author: Gray David <3059305632@qq.com>

misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000

This commit adds a dma_limit_cdsp field to struct fastrpc_soc_data and caps
SC8280XP CDSP compute context bank DMA masks to 0xefffffff when backed by an
IOMMU DMA domain.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..c2b12d5e6bcc9 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2495,6 +2498,19 @@ static int fastrpc_cb_init(struct platform_device =
*pdev)
>  		dma_bits =3D cctx->soc_data->dma_addr_bits_cdsp;
> =20
>  	spin_unlock_irqrestore(&cctx->lock, flags);
> +	domain =3D iommu_get_domain_for_dev(dev);
> +	if (cctx->domain_id =3D=3D CDSP_DOMAIN_ID && cctx->soc_data->dma_limit_=
cdsp &&
> +	    domain && iommu_is_dma_domain(domain)) {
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
Can iommu_get_domain_for_dev() return a domain that is concurrently freed
here?

fastrpc_cb_devices_create() creates each compute-cb platform device without
binding a driver to it, so iommu_device_use_default_domain() never runs and
group->owner_cnt stays 0.  iommu_get_domain_for_dev() returns group->domain
without locking or taking a reference, relying on a bound driver to pin
group->owner_cnt.

CPU0                                  CPU1
fastrpc_cb_init()
  domain =3D iommu_get_domain_for_dev()
                                      iommu_group_store_type()
                                        /* group->owner_cnt =3D=3D 0 */
                                        iommu_setup_default_domain()
                                          iommu_domain_free(old_dom)
  iommu_is_dma_domain(domain)  <-- use-after-free

A concurrent write to /sys/kernel/iommu_groups/<id>/type can replace and fr=
ee
group->domain while fastrpc_cb_init() is reading domain->type, or flip the
domain type before dma_set_mask_and_coherent() runs.

Separately, iommu_is_dma_domain(domain) does not guarantee that IOMMU DMA o=
ps
are active on dev.  If iommu_dma_init_domain() fails in iommu_setup_dma_ops=
(),
dev_clear_dma_iommu(dev) falls back to direct DMA while group->domain remai=
ns
an IOMMU_DOMAIN_DMA domain, causing dma_set_mask_and_coherent() to fail with
-EIO and abort fastrpc_rpmsg_probe() instead of falling back to
DMA_BIT_MASK(32).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_AF3BA45807F=
139A0B51FF24C89542F2EC105@qq.com?part=3D1
