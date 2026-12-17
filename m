Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E7D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNy89ZRr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8310510E2BC;
	Thu, 17 Dec 2026 13:26:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A26A113066
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:26:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D29A361404;
 Thu, 17 Dec 2026 13:26:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799431F00936;
 Thu, 17 Dec 2026 13:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797514004;
 bh=hF8H1liYUSdwb7MYd9Eyhnk7ShHUUTv50fzP2263bCk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fNy89ZRrlUS8EGbXuSVqC6MWjMP4Uw214MbSKbPhxKVfa9nXByuT3Jc5zG1GuddIS
 NVMGrDl9l5TmcKsB91NquvML63YKLO0Ilr69MICblo56/7NPWrHE/KDotMN6LZc4NU
 Y/ZXEhwx6uUn9deFryZIaa6FG9DMKslUNx8tvczz9y0F3Ppz71iVXujIurQbE2gVD9
 yw98rfvNxrDuev/GTcIl2+vuoX5QKVCm3Mpkv/hLhIkvkY/i7m177c0gc9j3K04bSa
 xqOnOYOSqS/8/lJosSjra1Wn+9Xd/wplnmcPfHLqvEL6XpxkxJ34ACWvEm0so26Nln
 Kx3o+QA8GvTPQ==
Message-ID: <sashiko-outbox-275355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/exynos: dsi: Add the component from the DSI host
 attach hook
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261217131257.2270956-1-m.szyprowski@samsung.com>
References: <CGME20261217131303eucas1p19a84797d9a6af68252b8237f66d09be3@eucas1p1.samsung.com>
 <20261217131257.2270956-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:26:44 +0000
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
- [Medium] drm/exynos: dsi: unsynchronized TE hardirq across unbind
  causes UAF/NULL deref
- [Low] drm/exynos: dsi: direct access to private encoder->bridge_chain
  in bind
- [Low] drm/exynos: dsi: unused drm/drm_probe_helper.h include left
  behind
--

commit cbe7c0a72e1761301e68452a314908322f5c66fb
Author: Marek Szyprowski <m.szyprowski@samsung.com>

drm/exynos: dsi: Add the component from the DSI host attach hook

This commit moves MIPI-DSI host registration to probe and adds the
component from the DSI host attach hook, so the encoder and bridge chain
are attached during bind before the DRM device is registered.

Link: https://lore.kernel.org/all/ax_zOgxXKQbFDkx4@houat/

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_dsi.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_dsi.c
> index b4d06cac20cb5..55eb95c3c65a8 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_dsi.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_dsi.c
> @@ -37,44 +37,6 @@ static irqreturn_t exynos_dsi_te_irq_handler(struct sa=
msung_dsim *dsim)

[ ... ]

> -	if (drm->mode_config.poll_enabled)
> -		drm_kms_helper_hotplug_event(drm);
> -
> -	return 0;
> -}
> -
> -static void exynos_dsi_host_detach(struct samsung_dsim *dsim,
> -				   struct mipi_dsi_device *device)
> -{
> -	struct exynos_dsi *dsi =3D dsim->priv;
> -	struct drm_device *drm =3D dsi->encoder.dev;
> -
> -	if (drm->mode_config.poll_enabled)
> -		drm_kms_helper_hotplug_event(drm);
> -}

[Severity: Low]
Can the #include <drm/drm_probe_helper.h> at the top of this file be
dropped now that both drm_kms_helper_hotplug_event() calls are gone?

[ ... ]

> @@ -90,9 +52,29 @@ static int exynos_dsi_bind(struct device *dev, struct =
device *master, void *data

[ ... ]

> +	ret =3D drm_bridge_attach(encoder, &dsim->bridge,
> +				list_first_entry_or_null(&encoder->bridge_chain,
> +							 struct drm_bridge,
> +							 chain_node), 0);

[Severity: Low]
Can NULL be passed directly as the previous bridge here instead of
inspecting encoder->bridge_chain?

drm_encoder_init() runs earlier in exynos_dsi_bind() with an empty
bridge_chain, so list_first_entry_or_null() always evaluates to NULL, and
struct drm_encoder documents that drivers shall not access bridge_chain
directly.

[ ... ]

> @@ -100,8 +82,6 @@ static void exynos_dsi_unbind(struct device *dev, stru=
ct device *master, void *d
>  	struct samsung_dsim *dsim =3D dev_get_drvdata(dev);
> =20
>  	dsim->bridge.funcs->atomic_disable(&dsim->bridge, NULL);
> -
> -	mipi_dsi_host_unregister(&dsim->dsi_host);
>  }

[Severity: Medium]
Can removing mipi_dsi_host_unregister() from exynos_dsi_unbind() leave
the TE hardirq running while drm_mode_config_cleanup() zeroes
encoder->crtc and frees exynos_crtc?

Previously, exynos_dsi_unbind() ran mipi_dsi_host_unregister() ->
samsung_dsim_host_detach() -> samsung_dsim_unregister_te_irq() before
drm_mode_config_cleanup() destroyed the encoder and CRTC.

Now samsung_dsim_remove() calls pm_runtime_disable() first, so
drm_atomic_helper_shutdown() never runs samsung_dsim_suspend() to disable
the TE IRQ, and samsung_dsim_unregister_te_irq() only runs after
exynos_drm_unbind() returns:

CPU0                                    CPU1 (<hardirq>)
samsung_dsim_remove()
  pm_runtime_disable()
  ... -> samsung_dsim_host_detach()
    exynos_dsi_host_detach()
      component_del()
        exynos_drm_unbind()
                                        exynos_dsi_te_irq_handler()
                                          dsim->state & VIDOUT_AVAILABLE
          samsung_dsim_atomic_disable()
            dsim->state &=3D ~VIDOUT_...
          drm_mode_config_cleanup()
            drm_encoder_cleanup()
            exynos_drm_crtc_destroy()
              kfree(exynos_crtc)
                                          exynos_drm_crtc_te_handler()
                                            exynos_crtc->ops->te_handler
                                            <-- use-after-free
    samsung_dsim_unregister_te_irq()

If CPU1 passes the DSIM_STATE_VIDOUT_AVAILABLE check before
samsung_dsim_atomic_disable() clears it, CPU1 passes a NULL or freed
encoder->crtc to exynos_drm_crtc_te_handler(), which dereferences
exynos_crtc->ops->te_handler in hardirq context.

Disabling and synchronizing the TE IRQ before drm_mode_config_cleanup()
runs (for example, unregistering it before host_ops->detach()) would
avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217131257.2270=
956-1-m.szyprowski@samsung.com?part=3D1
