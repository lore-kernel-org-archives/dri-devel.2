Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACF0606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYCx/HYX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E794112A9D;
	Thu, 10 Dec 2026 13:05:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CA71112A98
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:05:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9103D627EE;
 Thu, 10 Dec 2026 13:05:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D501F00936;
 Thu, 10 Dec 2026 13:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796907901;
 bh=OTOfiN6R7BugiA5BedvWarVmrKBt91td+Q5uNuEoR9E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XYCx/HYXhaG3yk5xILEsW2S5wsmVww9w8xUzXiWaQmUSqYMyp16IXe4pQyOA/370v
 nWgouzXoS5ZtoLmPNvmaD9OxLcfiGWX66tJOgtR0AcEWSaio9x9ujM7A4bx1Y2UElQ
 Ld5cs2nXl/FTy7EaXVL4fyzHfJBFb/ABMaeezbjfiySINAfHHmQqm3hQlhE7G04LjY
 WXGRv+Y+vJh7basTK3eN8RXvLi46fgfN9fS3r4/r3l3MaY8VBC/bxVk1dij0e28Miy
 zx4fLCwRy7b0pjojkjW5fJMpKLz4rNnwVcRyk5Pm93Ew56WPyeFYudF/IAj3EvY2aD
 89bAJqnByL9SA==
Message-ID: <sashiko-outbox-261114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbdev: pxa3xx-gcu: set resource_mem before misc_register()
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210125541.1020579-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210125541.1020579-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:05:00 +0000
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
- [Medium] fbdev: pxa3xx-gcu: premature misc_register() in
  pxa3xx_gcu_probe()
--

commit e14984d444d2ff57ef527789ef269ed99801fe5f
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

fbdev: pxa3xx-gcu: set resource_mem before misc_register()

This commit moves the priv->resource_mem and priv->dev assignments in
pxa3xx_gcu_probe() ahead of misc_register() so pxa3xx_gcu_mmap() does not
dereference them while NULL.

> diff --git a/drivers/video/fbdev/pxa3xx-gcu.c b/drivers/video/fbdev/pxa3x=
x-gcu.c
> index 052a6535cdb22..540e9ad73d748 100644
> --- a/drivers/video/fbdev/pxa3xx-gcu.c
> +++ b/drivers/video/fbdev/pxa3xx-gcu.c
> @@ -626,6 +626,9 @@ static int pxa3xx_gcu_probe(struct platform_device *p=
dev)
>  		return -ENOMEM;
>  	}
> =20
> +	priv->resource_mem =3D r;
> +	priv->dev =3D dev;
> +
>  	/* register misc device */
>  	ret =3D misc_register(&priv->misc_dev);
>  	if (ret < 0) {
> @@ -650,8 +653,6 @@ static int pxa3xx_gcu_probe(struct platform_device *p=
dev)
>  	}
> =20
>  	platform_set_drvdata(pdev, priv);
> -	priv->resource_mem =3D r;
> -	priv->dev =3D dev;
>  	pxa3xx_gcu_reset(priv);
>  	pxa3xx_gcu_init_debug_timer(priv);

[Severity: Medium]
Should misc_register() be moved to the end of pxa3xx_gcu_probe() instead
of only moving priv->resource_mem and priv->dev ahead of it?

Publishing /dev/pxa3xx-gcu before clk_prepare_enable() and buffer
allocation lets pxa3xx_gcu_mmap() succeed during probe.  If probe then
fails, misc_deregister() does not wait for open fds or active VMAs,
causing a use-after-free on priv->shared and priv:

CPU0                              CPU1
pxa3xx_gcu_probe()
  misc_register(&priv->misc_dev)
                                  open("/dev/pxa3xx-gcu")
                                  pxa3xx_gcu_mmap()
                                    dma_mmap_coherent(..., priv->shared)
  clk_prepare_enable() fails
  misc_deregister(&priv->misc_dev)
  dma_free_coherent(...)
                                  accesses mapped VMA  <-- use-after-free

The same post-misc_register() window also leaves other races open:

- mmap(), write(), and ioctl() can touch GCU registers before
  clk_prepare_enable() enables the clock.
- pxa3xx_gcu_add_buffer() and pxa3xx_gcu_free_buffers() update priv->free
  without priv->spinlock, racing with pxa3xx_gcu_write() and
  pxa3xx_gcu_handle_irq().
- Before pxa3xx_gcu_reset() sets priv->shared->buffer_phys, a concurrent
  pxa3xx_gcu_write() can program the DMA ring to address 0 in run_ready(),
  and pxa3xx_gcu_reset() later clears priv->shared without priv->spinlock.

None of those steps depend on misc_register() having run, so moving it
after pxa3xx_gcu_init_debug_timer() would fix both the NULL pointer
dereference and these probe-window races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210125541.1020=
579-1-yuanfuxie@stu.pku.edu.cn?part=3D1
