Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF35606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvrffxOC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32E6810E7AF;
	Thu, 17 Dec 2026 16:25:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B030A10E7AF
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:25:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 49856410FF;
 Thu, 17 Dec 2026 16:25:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC491F000D9;
 Thu, 17 Dec 2026 16:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797524706;
 bh=JyG1H0CR0ySikAgFHrHPVzXTKH9pTC5BeRb2ZX/fo6g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YvrffxOCWdOMX8BrU/r3JVWw7xzow3HM0Ta+6zRmgU27zoYp7r7AJ83yIkti4Fq/k
 SlUrJXe0t+5ra3Pl0utZFsADSN41DJP6bDWiHfbfSi1N/sevyDMSW/LD+s5H1htBuA
 m7DJu89pnj2vVtrkp1y9WTNRy5nO7l+qcYLLXlFo0h7rKfxd8DfT9+kvQCMV4dzfIE
 wBDHuvRVR7ROuVF4XFA8CjQZANE4zxEVlVAQh1YK7mIrDyq0icx/YbyrYvw9UrKT7g
 CX5Cv8qauzfBno5Dj58Xm8tmo+ikKnPvbE1Yjs9WLc7Lwma9GWezhYcY90rb5YpscQ
 qOSvbaeMs1uMA==
Message-ID: <sashiko-outbox-275648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/exynos: dsi: Add the component from the DSI
 host attach hook
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261217160917.2405309-3-m.szyprowski@samsung.com>
References: <20261217160917.2405309-1-m.szyprowski@samsung.com>
 <CGME20261217160927eucas1p13a3777687c697a23298c21dfb3e6bfc4@eucas1p1.samsung.com>
 <20261217160917.2405309-3-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:25:05 +0000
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
- [Medium] drm/exynos: dsi: use of released te_gpio and freed TE IRQ on
  detach
- [Medium] drm/exynos: dsi: unsynchronized TE hardirq across
  master/sibling unbind
- [Low] drm/exynos: dsi: duplicated DSI param setup and post-attach
  write race
--

commit 52480d5f1ada4a9c733f33bef756615ce363551d
Author: Marek Szyprowski <m.szyprowski@samsung.com>

drm/exynos: dsi: Add the component from the DSI host attach hook

This commit moves MIPI-DSI host registration to probe time and adds the
Exynos DSI component from the host attach hook, binding the encoder and
bridge chain once the downstream device has attached.

Link: https://lore.kernel.org/all/ax_zOgxXKQbFDkx4@houat/

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_dsi.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_dsi.c
> index b4d06cac20cb5..067643a20895f 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_dsi.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_dsi.c

[ ... ]

> @@ -100,8 +73,6 @@ static void exynos_dsi_unbind(struct device *dev, stru=
ct device *master, void *d
>  	struct samsung_dsim *dsim =3D dev_get_drvdata(dev);
> =20
>  	dsim->bridge.funcs->atomic_disable(&dsim->bridge, NULL);
> -
> -	mipi_dsi_host_unregister(&dsim->dsi_host);
>  }

[Severity: Medium]
Can exynos_dsi_te_irq_handler() still run while drm_mode_config_cleanup()
tears down the encoder and CRTC?

When teardown starts from the Exynos DRM master (such as rmmod exynosdrm,
which unregisters exynos_drm_platform_driver before dsi_driver),
samsung_dsim_host_detach() has not run yet and the TE IRQ stays active.

If runtime PM does not suspend the DSI device during
drm_atomic_helper_shutdown() (for example with power/control=3Don or
CONFIG_PM disabled), samsung_dsim_disable_irq() never runs and
exynos_dsi_unbind() no longer synchronizes the TE IRQ:

CPU0                                CPU1 (<hardirq>)
exynos_drm_unbind()
  drm_atomic_helper_shutdown()
                                    exynos_dsi_te_irq_handler()
                                      check DSIM_STATE_VIDOUT_AVAILABLE
    samsung_dsim_atomic_disable()
      clear DSIM_STATE_VIDOUT_AVAILABLE
    samsung_dsim_atomic_post_disable()
      /* no runtime suspend */
  component_unbind_all()
    exynos_dsi_unbind()
  drm_mode_config_cleanup()
    drm_encoder_cleanup()
    kfree(exynos_crtc)
                                      exynos_drm_crtc_te_handler(...)
                                        exynos_crtc->ops->te_handler()
                                          <-- use-after-free / NULL deref

Because exynos_drm_crtc_te_handler() dereferences exynos_crtc->ops
unconditionally, an in-flight TE interrupt can trigger a use-after-free or
NULL pointer dereference in hardirq context.

> @@ -109,6 +80,23 @@ static const struct component_ops exynos_dsi_componen=
t_ops =3D {
>  	.unbind	=3D exynos_dsi_unbind,
>  };
> =20
> +static int exynos_dsi_host_attach(struct samsung_dsim *dsim,
> +				  struct mipi_dsi_device *device)
> +{
> +	/* The DSI parameters have to be known when the component gets bound. */
> +	dsim->lanes =3D device->lanes;
> +	dsim->format =3D device->format;
> +	dsim->mode_flags =3D device->mode_flags;
> +
> +	return component_add(dsim->dev, &exynos_dsi_component_ops);
> +}

[Severity: Low]
Does assigning dsim->{lanes,format,mode_flags} here duplicate
samsung_dsim_host_attach() and leave a data race on those fields?

In drivers/gpu/drm/bridge/samsung-dsim.c, samsung_dsim_host_attach()
writes those same three fields after pdata->host_ops->attach() returns.
Once component_add() publishes the component, another CPU can run
exynos_dsi_bind() or modeset paths reading those fields concurrently with
those unlocked writes.

Moving the three assignments in samsung_dsim_host_attach() ahead of
pdata->host_ops->attach() and dropping them here would avoid both the
duplication and the data race.

> +static void exynos_dsi_host_detach(struct samsung_dsim *dsim,
> +				   struct mipi_dsi_device *device)
> +{
> +	component_del(dsim->dev, &exynos_dsi_component_ops);
> +}

[Severity: Medium]
Can component_del() here cause samsung_dsim_disable_irq() to use a
released dsi->te_gpio and disable an already-freed TE IRQ?

Commit "drm/bridge: samsung-dsim: Unregister the TE interrupt before
detaching" calls samsung_dsim_unregister_te_irq() before
pdata->host_ops->detach(), freeing the TE IRQ and calling
gpiod_put(dsi->te_gpio) without clearing dsi->te_gpio to NULL.

On an active command-mode panel with a te-gpios property, component_del()
then runs exynos_drm_unbind() -> drm_atomic_helper_shutdown() ->
samsung_dsim_suspend() -> samsung_dsim_disable_irq(), passing the stale
dsi->te_gpio to gpiod_to_irq() and calling disable_irq() on the freed IRQ.

In addition, because exynos_dsi_host_attach() now propagates errors from
component_add(), a failed attach leaves dsi->te_gpio non-NULL after
samsung_dsim_unregister_te_irq(), risking a double free on a later detach.
Setting dsi->te_gpio =3D NULL in samsung_dsim_unregister_te_irq() avoids bo=
th.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217160917.2405=
309-1-m.szyprowski@samsung.com?part=3D2
