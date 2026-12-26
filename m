Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAD0606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YACvb8Xm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 205F210E34B;
	Sat, 26 Dec 2026 12:01:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 364B610E34B
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 12:01:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC0424016E;
 Sat, 26 Dec 2026 12:01:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD041F000D9;
 Sat, 26 Dec 2026 12:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798286478;
 bh=sf9E02tr4bmHPgmh9CAa50MPu25+qdOYIZ2zYfL7joM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YACvb8Xm0DWTLF9mMBBAsHhCpmlepjCEf3Lb72CyU1Rf1Lvfm9NDaL22UZFMRH3sp
 2azGssThnO4EDRHeds7AOvJ8s64JwlYn/pv8pMicpKypCT6K6pq3d/JTlJJgr+OvAW
 JfJ0HoJrRXBKWHQNWsfvzpB09gxGqb60TU94lIU1l7GqQnlfbui82wwwaDnyHA9KnC
 3gU/WKymOt/iNAowAyf6p81/dGFMcYYRmCN44D+nhU877rCqTxNFutRmqWEf15TVEx
 kpl9K/t9GJcfzqqep7+fS1Hj0x4YfHod9X4EANqUCoYzEVZe1DHbPCOOXjHKlKhPhw
 Ws/4zM0iazV1w==
Message-ID: <sashiko-outbox-288896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/exynos: decon7: Fix teardown ordering in
 decon_remove()
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-1-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
 <20261226-drm-exynos-decon7-fixes-v1-1-96addf831c89@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 12:01:18 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/exynos: decon7: double decon_atomic_disable() in
  decon_remove()
- [Medium] drm/exynos: decon7: UAF in decon_irq_handler() during
  decon_remove()
- [Medium] drm/exynos: decon7: unclocked MMIO in decon_irq_handler() on
  remove
- [Low] drm/exynos: decon7: redundant devm_request_irq() with manual
  devm_free_irq()
- [Low] drm/exynos: decon7: missing Fixes trailer for teardown ordering
  fix
--

commit 326ada3ec6d9c5b84966f2033110a22a85dba77b
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> drm/exynos: decon7: Fix teardown ordering in decon_remove()
>
> decon_remove() currently disables runtime PM and calls iounmap() on
> ctx->regs before calling component_del(). component_del() invokes
> decon_unbind(), which calls decon_atomic_disable(ctx->crtc) and
> decon_ctx_remove(ctx) against an already-unmapped register region and
> disabled runtime PM.
>
> In addition, the IRQ registered with devm_request_irq() is not released
> until after decon_remove() (and the exynos_dpi_probe() failure path in
> decon_probe()) has already unmapped ctx->regs, allowing an interrupt to
> dereference unmapped MMIO memory.
>
> Save the IRQ number in struct decon_context, call component_del() first
> in decon_remove(), and explicitly release the IRQ with devm_free_irq()
> before disabling runtime PM and unmapping ctx->regs. On the
> decon_probe() error path after devm_request_irq() succeeds, release the
> IRQ with devm_free_irq() before unmapping ctx->regs as well (after
> pm_runtime_disable() if runtime PM was already enabled).
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes teardown ordering bugs present since the driver was added.
Should this include:

  Fixes: 96976c3d9aff ("drm/exynos: Add DECON driver")

> diff --git a/drivers/gpu/drm/exynos/exynos7_drm_decon.c b/drivers/gpu/drm=
/exynos/exynos7_drm_decon.c
> index 3ab5d35867923..fade2d6dc69cf 100644
> --- a/drivers/gpu/drm/exynos/exynos7_drm_decon.c
> +++ b/drivers/gpu/drm/exynos/exynos7_drm_decon.c

[ ... ]

> @@ -732,11 +733,13 @@ static int decon_probe(struct platform_device *pdev)
>  		goto err_iounmap;
>  	}
> =20
> -	ret =3D  platform_get_irq_byname(pdev, ctx->i80_if ? "lcd_sys" : "vsync=
");
> +	ret =3D platform_get_irq_byname(pdev, ctx->i80_if ? "lcd_sys" : "vsync"=
);
>  	if (ret < 0)
>  		goto err_iounmap;
> =20
> -	ret =3D devm_request_irq(dev, ret, decon_irq_handler, 0, "drm_decon", c=
tx);
> +	ctx->irq =3D ret;
> +	ret =3D devm_request_irq(dev, ctx->irq, decon_irq_handler, 0,
> +			       "drm_decon", ctx);
>  	if (ret) {
>  		dev_err(dev, "irq request failed.\n");
>  		goto err_iounmap;
> @@ -750,7 +753,7 @@ static int decon_probe(struct platform_device *pdev)
>  	ctx->encoder =3D exynos_dpi_probe(dev);
>  	if (IS_ERR(ctx->encoder)) {
>  		ret =3D PTR_ERR(ctx->encoder);
> -		goto err_iounmap;
> +		goto err_free_irq;
>  	}
> =20
>  	pm_runtime_enable(dev);
> @@ -764,6 +767,9 @@ static int decon_probe(struct platform_device *pdev)
>  err_disable_pm_runtime:
>  	pm_runtime_disable(dev);
> =20
> +err_free_irq:
> +	devm_free_irq(dev, ctx->irq, ctx);
> +
>  err_iounmap:
>  	iounmap(ctx->regs);

[Severity: Low]
Since every exit path after requesting the IRQ in decon_probe() and
decon_remove() now frees it manually with devm_free_irq(), is
devm_request_irq() still useful here?

Using plain request_irq() and free_irq() avoids the unused devres
allocation and linear lookup, and switching of_iomap()/iounmap() to
devm_platform_ioremap_resource() would remove the manual iounmap() path
as well.

> @@ -774,11 +780,13 @@ static void decon_remove(struct platform_device *pd=
ev)
>  {
>  	struct decon_context *ctx =3D dev_get_drvdata(&pdev->dev);
> =20
> +	component_del(&pdev->dev, &decon_component_ops);
> +
> +	devm_free_irq(&pdev->dev, ctx->irq, ctx);
> +
>  	pm_runtime_disable(&pdev->dev);
> =20
>  	iounmap(ctx->regs);
> -
> -	component_del(&pdev->dev, &decon_component_ops);
>  }

[Severity: High]
Does moving component_del() before pm_runtime_disable() cause
decon_atomic_disable() to run twice and access unclocked registers on
every bound device removal?

component_del() calls exynos_drm_unbind(), which first runs
drm_atomic_helper_shutdown(drm) and then component_unbind_all().  When
the CRTC is active, drm_atomic_helper_shutdown() calls
decon_atomic_disable(ctx->crtc) -> pm_runtime_put_sync(ctx->dev), which
synchronously invokes exynos7_decon_suspend() to disable vclk, eclk,
aclk, and pclk.  If the CRTC was already disabled, usage_count is
already zero and the clocks are already off.

component_unbind_all() then calls decon_unbind(), which unconditionally
calls decon_atomic_disable(ctx->crtc) a second time.  Because
decon_atomic_disable() has no active/suspended guard,
decon_disable_plane() reads and writes SHADOWCON, WINCON, and
DECON_UPDATE while all four DECON clocks are disabled (risking an
external abort or bus hang on Exynos SoCs), and the extra
pm_runtime_put_sync(ctx->dev) underflows the runtime PM usage count in
rpm_drop_usage_count().

[Severity: Medium]
Can decon_irq_handler() hit a use-after-free on ctx->drm_dev and
ctx->crtc between component_del() and devm_free_irq()?

When the aggregate DRM device is bound, component_del() synchronously
runs exynos_drm_unbind(), which frees ctx->crtc in
drm_mode_config_cleanup() -> exynos_drm_crtc_destroy() and frees
ctx->drm_dev in drm_dev_put().  decon_ctx_remove() never clears
ctx->drm_dev or synchronizes with ctx->irq, so an interrupt arriving
before devm_free_irq() completes passes the !ctx->drm_dev check:

CPU0                                CPU1
decon_remove()
  component_del()
    exynos_drm_unbind()
      decon_unbind()
        decon_ctx_remove()
      drm_mode_config_cleanup()
        kfree(ctx->crtc)
      drm_dev_put(drm)
                                    decon_irq_handler()
                                      if (!ctx->drm_dev) // non-NULL
                                      drm_dev_has_vblank(ctx->drm_dev)
                                        <-- use-after-free
                                      drm_crtc_handle_vblank(...)
                                        <-- use-after-free
  devm_free_irq()

Clearing ctx->drm_dev and disabling or synchronizing the IRQ before
tearing down the DRM objects avoids this race.

[Severity: Medium]
Can decon_irq_handler() also perform unclocked MMIO on VIDINTCON1
between component_del() and devm_free_irq()?

component_del() calls decon_atomic_disable() -> pm_runtime_put_sync(),
which synchronously runs exynos7_decon_suspend() and disables vclk,
eclk, aclk, and pclk without calling synchronize_irq(ctx->irq).  Because
DECON interrupts are level-high triggered SPIs and remain enabled at the
GIC until devm_free_irq() runs, a pending or in-flight interrupt can
still enter decon_irq_handler() with all clocks gated:

CPU0                                CPU1
decon_remove()
  component_del()
    ...
      decon_atomic_disable()
        pm_runtime_put_sync()
          exynos7_decon_suspend()   // disables vclk, eclk, aclk, pclk
                                    decon_irq_handler()
                                      readl(ctx->regs + VIDINTCON1)
                                        <-- unclocked MMIO
  devm_free_irq()

Reading or writing VIDINTCON1 while the DECON clocks and power domain
are off can cause a bus hang or external abort on Exynos SoCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-drm-exynos=
-decon7-fixes-v1-0-96addf831c89@gmail.com?part=3D1
