Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C019606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwOfmnR2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C01810E115;
	Fri, 25 Dec 2026 09:42:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A75D810E115
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 09:42:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A27D660F97;
 Fri, 25 Dec 2026 09:42:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462741F000D9;
 Fri, 25 Dec 2026 09:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798191731;
 bh=0oobAX/Ps0nI8ChENhI4y53s9x6/ztyRQ+WmuWcM50M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FwOfmnR2NWYHph3lPaHJk3FlkiGFvNZqnlF47sgWL2BS/+4Kh1XjkCSwYe96jA7ow
 9l45iF1VL3o/tan75uGeDRoA6TYHLDjop4zNguy6IM8DKlOfXzqojM8Dx06oy1Sn4t
 7zU/AYU8Mwpj5Lstu68LMSW+bRCL/EFk+u85893v0Smm4VlcY9vAC8fXLJ/7zJCt6M
 fz0RtGdhj1QbJx3syL+6bcZDk6nVwvy4+BBMK99JT56QOgieQnHRl9qKhQtRiPC/CG
 ZN6VkO89O3UsiX0KBQO7LYzCZ5UD66f7m6O33Gc23OwuWmlrFreF0r6Bxg9B3cH1fQ
 9lrgbGFqVxqxg==
Message-ID: <sashiko-outbox-288118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbdev: sh_mobile_lcdcfb: request and release MMIO region
To: "Lorenz Barta" <lorenz.b.barta@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223121254.99896-1-lorenz.b.barta@gmail.com>
References: <20261223121254.99896-1-lorenz.b.barta@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:42:10 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fbdev: sh_mobile_lcdc_probe() leaks MMIO region when
  ioremap() fails
- [Low] fbdev: missing Fixes trailer for commit cfb4f5d1750e
--

commit 49d6a7ef9d9771ccbf524646d560447f2e294734
Author: Lorenz Barta <lorenz.b.barta@gmail.com>

> fbdev: sh_mobile_lcdcfb: request and release MMIO region
>
> sh_mobile_lcdc_probe() maps the controller's register region with
> ioremap() but never calls request_mem_region() beforehand, so nothing
> prevents another driver from mapping the same physical memory range
> at the same time. sh_mobile_lcdc_remove() correspondingly calls
> iounmap() without a matching release_mem_region().
>
> Add the missing request_mem_region()/release_mem_region() pair around
> the existing ioremap()/iounmap() calls, following the pattern used by
> other platform-device framebuffer drivers in this subsystem.
>
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>

[Severity: Low]
This looks like a bug fix for the missing MMIO region reservation.  Should
this include:

  Fixes: cfb4f5d1750e ("fbdev: SuperH Mobile LCDC Driver")

> diff --git a/drivers/video/fbdev/sh_mobile_lcdcfb.c b/drivers/video/fbdev=
/sh_mobile_lcdcfb.c
> index a8ef7c5993919..bca308a3a6be8 100644
> --- a/drivers/video/fbdev/sh_mobile_lcdcfb.c
> +++ b/drivers/video/fbdev/sh_mobile_lcdcfb.c
> @@ -2300,9 +2300,12 @@ static void sh_mobile_lcdc_remove(struct platform_=
device *pdev)
>  		clk_put(priv->dot_clk);
>  	}
> =20
> -	if (priv->base)
> +	if (priv->base) {
> +		struct resource *res =3D platform_get_resource(pdev, IORESOURCE_MEM, 0=
);
>  		iounmap(priv->base);
> -
> +		if (res)
> +			release_mem_region(res->start, resource_size(res));
> +	}
>  	if (priv->irq)
>  		free_irq(priv->irq, priv);
>  	kfree(priv);
> @@ -2586,7 +2589,11 @@ static int sh_mobile_lcdc_probe(struct platform_de=
vice *pdev)
>  	/* for dual channel LCDC (MAIN + SUB) force shared format setting */
>  	if (num_channels =3D=3D 2)
>  		priv->forced_fourcc =3D pdata->ch[0].fourcc;
> -
> +	if (!request_mem_region(res->start, resource_size(res), dev_name(&pdev-=
>dev))) {
> +		dev_err(&pdev->dev, "unable to request mem region\n");
> +		error =3D -EBUSY;
> +		goto err1;
> +	}
>  	priv->base =3D ioremap(res->start, resource_size(res));
>  	if (!priv->base) {
>  		error =3D -ENOMEM;

[Severity: Medium]
Does this leak the requested MMIO region when ioremap() fails?

If request_mem_region() succeeds and ioremap() returns NULL,
sh_mobile_lcdc_probe() jumps to err1 -> sh_mobile_lcdc_remove() with
priv->base NULL.  Since sh_mobile_lcdc_remove() gates release_mem_region()
on priv->base, the region stays reserved and future probes fail with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223121254.9989=
6-1-lorenz.b.barta@gmail.com?part=3D1
