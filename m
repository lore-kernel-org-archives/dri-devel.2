Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8841606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=h2b2Brr2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2474D10E8F4;
	Fri, 11 Dec 2026 11:22:33 +0000 (UTC)
Received: from sender6-pp-f119.zoho.com (sender6-pp-f119.zoho.com
 [165.173.180.119])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D35F10E8F4
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:22:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796988122; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=eFeMIDgCk5Dx+QjTdJzEyFy3TcEIYx49b2notpx1fEMdP3caoJf6oHq5MmXkRs58vaSMLwIEyIgMZ/jWunetStZ5PTB6n2nzuqpzaFthKTbSF6te+fDFqYzF9Jp2ciWMUVJa/qEY1iw02lY7J7eqmBCxTYS1f1geM3e8tMQwM0o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796988122;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=4NJt808ALS2C36zMX6KiVq2E/MPXy/ji2zScjRXCxYk=; 
 b=n/PYs5Yz1h0t6yoYAuuJ/lQ9eBEp/wUgs054CYsaIoEdTmVfEbTArd51gejvvP4cIeGr/3E/Gp5V2k2j8zX48V20J61Bh+RK3GfRv79DKusVFpzva1dFUoPUKmffet5Tf1bBMiW7DpB8oGD5mV36vOoa/FcX5CMlkO5zs5Se2Hs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=icenowy.me;
 spf=pass  smtp.mailfrom=uwu@icenowy.me;
 dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256;
 b=h2b2Brr2WLfr4zAkzu1d9iPvAyeqrtqLDPC4H9UDwInzjXwDlh6omFXz78WJYsDJr2qnRfHgtQrEvm7St+88TBX7nKYdmluXFKFyRubGX5uSY4gO2vL7H4Tsuwjpcuyv8CV1QfDmOVU+BVIlmdM922Bcqm7lX4iLDwG918TX9xwIdE74kEiXOiIK6owND1Qd+cB4khGIxpNoQBfsC9VLNygnHvxFcygfFjxKjeknwmC+o1KkenJGSn6eVED629dcKVJLLpqssRTdXedomiPK7fZH0fO0NKbTUj9g7d4QceRmYD8h/NlZztrjynnLpsypuP5+RhpDU7/QFyfRlB58aA==;
 c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1;
 bh=4NJt808ALS2C36zMX6KiVq2E/MPXy/ji2zScjRXCxYk=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796988119805669.5449921322261;
 Fri, 11 Dec 2026 03:21:59 -0800 (PST)
Message-ID: <7f60677a680b6189e2256253feb0db5b6b904b28.camel@icenowy.me>
Subject: Re: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
From: Icenowy Zheng <uwu@icenowy.me>
To: Jared Kangas <jkangas@redhat.com>, Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, Christian Gmeiner
 <christian.gmeiner@gmail.com>, David Airlie	 <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Michael Walle	 <michael@walle.cc>
Cc: etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org
Date: Fri, 11 Dec 2026 19:21:52 +0800
In-Reply-To: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
References: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-12-10=E5=9B=9B=E7=9A=84 13:58 -0800=EF=BC=8CJared Kangas=E5=
=86=99=E9=81=93=EF=BC=9A
> From: Icenowy Zheng <uwu@icenowy.me>
>=20
> The etnaviv driver wants to use 40-bit DMA mask and 32-bit coherent
> allocation mask, to be able to access memory up to 40-bit, but still
> limit page tables to lower 32-bit.
>=20
> However, the call to of_dma_configure() next to setting the masks ruined
> everything -- of_dma_configure will use the coherent allocation mask to
> clip the DMA accessibility mask, leads to a setup with both masks as
> 32-bit.
>=20
> In this situation PRIME imports stop to work because of SWIOTLB getting
> activated.
>=20
> Set a 40-bit coherent mask before of_dma_configure() and then the real
> 32-bit mask after it, to prevent main DMA mask being clipped.
>=20
> Fixes: f5be833dc86f ("drm/etnaviv: use a 32 bit mask as coherent DMA mask=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Icenowy Zheng <uwu@icenowy.me>
> [jkangas: '&pdev->dev' -> 'dev' per 72dc70a062f9, add Fixes, Cc stable]
> Signed-off-by: Jared Kangas <jkangas@redhat.com>
> ---
> This was originally sent as an RFC patch by Icenowy Zheng in [1]. I
> encountered the same masking issue recently, which manifested as a
> compositor segfault caused by swiotlb bounce failures. I saw the failure
> in the following environment:
>=20
> - Toradex Verdin i.MX8MP board (freescale/imx8mp-verdin-nonwifi-ivy.dtb)
> - CentOS Stream 10 kernel (forked from v6.12) with v6.19 DRM drivers
> - LVDS panel bridged to MIPI-DSI via ti-sn65dsi83
> - GPU acceleration via etnaviv
> - Mesa v26.3.1 and Mutter v49.8 in userspace
>=20
> Note that although the v6.19 driver was used, the relevant logic in
> etnaviv_drv.c is unchanged in mainline. When running glmark2 with the
> above setup, a segfault occurs in Mutter with the following logs from
> etnaviv:
>=20
>         etnaviv-gpu 38000000.gpu: intr 0x00000001
>         etnaviv-gpu 38000000.gpu: event 0
>         etnaviv etnaviv: swiotlb buffer is full (sz: 4096000 bytes), tota=
l 32768 (slots), used 1542 (slots)
>         etnaviv etnaviv: swiotlb buffer is full (sz: 4096000 bytes), tota=
l 32768 (slots), used 1542 (slots)
>=20
> The overwritten 32-bit DMA mask causes a swiotlb bounce, which fails due
> to the allocation size. (Even if the swiotlb size were increased, the
> failure would still occur because 4096000 >> IO_TLB_SHIFT would still be
> greater than IO_TLB_SEGSIZE.)

In fact I think the problem is that PRIME is naturally against the design
of SWIOTLB: The former is for zero-copy buffer sharing, but the latter is
creating a staging buffer and explicitly handle the copy from/to it. Even
if the SWIOTLB is big enough, the data will just not reach the other device
because they stay at SWIOTLB bounce buffer.

DRM PRIME should have some facility to ban SWIOTLB usage to prevent such
kind of error.

BTW my previous case is more weird: I have etnaviv importing imagination's
GEM buffers for compositing then with the 2D accelerator (because 2D
performance of PowerVR Rogue is not good even with closed source drivers).

In your specific case, I think the memory is allocated by imx-lcdif, which
has a 36-bit DMA mask -- do you have >3GiB DDR memory?

Thanks,
Icenowy

>=20
> With this patch applied, I no longer see the failure, so I'm dropping
> the RFC from the original submission.
>=20
> [1] https://lore.kernel.org/20250719064624.690606-1-uwu@icenowy.me
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_drv.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etna=
viv/etnaviv_drv.c
> index ec1352c1b09fa..fea1db0bfde1f 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -656,9 +656,11 @@ static int etnaviv_pdev_probe(struct platform_device=
 *pdev)
>  	 * To make things easy, we set the dma_coherent_mask to 32
>  	 * bit to make sure we are allocating the command buffers and
>  	 * TLBs in the lower 4 GiB address space.
> +	 *
> +	 * As coherent_mask may mislead of_dma_configure(), set it to
> +	 * the same with main dma mask temporarily as a hack.
>  	 */
> -	if (dma_set_mask(dev, DMA_BIT_MASK(40)) ||
> -	    dma_set_coherent_mask(dev, DMA_BIT_MASK(32))) {
> +	if (dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40))) {
>  		dev_dbg(dev, "No suitable DMA available\n");
>  		return -ENODEV;
>  	}
> @@ -674,6 +676,13 @@ static int etnaviv_pdev_probe(struct platform_device=
 *pdev)
>  		of_node_put(first_node);
>  	}
> =20
> +	/*
> +	 * Now as of_dma_configure() is done, we're now safe to set
> +	 * coherent_dma_mask to the real value.
> +	 */
> +	if (dma_set_coherent_mask(dev, DMA_BIT_MASK(32)))
> +		return -ENODEV;
> +
>  	return component_master_add_with_match(dev, &etnaviv_master_ops, match)=
;
>  }
> =20
>=20
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261208-upstream-etnaviv-dma-mask-f24dc1483fd1
>=20
> Best regards,
