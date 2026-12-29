Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D18606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcsrEOG5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0639110F7E3;
	Tue, 29 Dec 2026 16:45:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C77EA10F7E3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:45:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EAA82609E1;
 Tue, 29 Dec 2026 16:45:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7829C1F000D9;
 Tue, 29 Dec 2026 16:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798562731;
 bh=8kXlvxq/1PfukAFlqq3eyjSI6NVbId3OUGEm/+AKfPs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DcsrEOG5MTN6EjGPtfB4cX8jIpq2Ga+q3v0VmDmCaGv1nKkehKFDGu/922kQGR+Pm
 lQH/8LkbYEGeTmgqrKX/eQULEelgyAQ3JHyYY4bdx3XDdhEuf3NaJfXdTbAcf2Jtx2
 jhdNhOwUBgMa4MF7eyfXFShDcE2tSNZ446RBwO4dx4LhjqGi81f+lgVeosDvuGaXAQ
 Yz71hAk6wjonR6Fw2qceg+t1RZ38UWgTOxaLGmfpo18MUpMY37HHUkr8ZyvG5T9aCd
 fr6r+lQbrBCX4oFs7zAAqdsqtkmBnKbAL3Engxg1r1HPSSRm3WgdxV+lmcILImsQbf
 9L+OIQdDnZBdA==
Message-ID: <sashiko-outbox-291847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/6] drm/lcdif: Stop the controller in hw_reset
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261229163429.400131-3-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
 <20261229163429.400131-3-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:45:31 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/lcdif: nonexistent hw_reset field and symbol in
  lcdif_mode_config_funcs
- [Medium] drm/lcdif: unchecked pm_runtime_get_sync() in
  lcdif_crtc_hw_reset()
- [Medium] drm/lcdif: lcdif_crtc_hw_reset() is never called during probe
--

commit 56efff4647387cef79e60a219264dac5d9d88076
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

drm/lcdif: Stop the controller in hw_reset

This commit wires up a hw_reset callback for the LCDIF CRTC to disable a
display controller left running by the bootloader, and assigns
drm_mode_config_helper_hw_reset to lcdif_mode_config_funcs.

> diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lc=
dif_drv.c
> index 8e263e6589e65..4849326eea61e 100644
> --- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
> +++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c

[ ... ]

> @@ -38,6 +39,7 @@ static const struct drm_mode_config_funcs lcdif_mode_co=
nfig_funcs =3D {
>  	.fb_create		=3D drm_gem_fb_create,
>  	.atomic_check		=3D drm_atomic_helper_check,
>  	.atomic_commit		=3D drm_atomic_helper_commit,
> +	.hw_reset		=3D drm_mode_config_helper_hw_reset,
>  };

[Severity: High]
Does this fail to build because struct drm_mode_config_funcs has no
hw_reset field and drm_mode_config_helper_hw_reset is undefined?

Neither the struct member in include/drm/drm_mode_config.h nor the helper
in include/drm/drm_modeset_helper.h exists in the tree, so compiling
lcdif_drv.c fails unconditionally whenever CONFIG_DRM_IMX_LCDIF is enabled.
Is a prerequisite DRM core patch missing?

> diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lc=
dif_kms.c
> index c67f58a408d0d..f9f72b9cbd8ac 100644
> --- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
> +++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
> @@ -589,6 +589,20 @@ static void lcdif_crtc_atomic_disable(struct drm_crt=
c *crtc,
>  	pm_runtime_put_sync(drm->dev);
>  }
> =20
> +static void lcdif_crtc_hw_reset(struct drm_crtc *crtc)
> +{
> +	struct lcdif_drm_private *lcdif =3D to_lcdif_drm_private(crtc->dev);
> +	struct drm_device *drm =3D lcdif->drm;
> +
> +	pm_runtime_get_sync(drm->dev);
> +
> +	/* The bootloader may have left the controller running */
> +	if (readl(lcdif->base + LCDC_V8_DISP_PARA) & DISP_PARA_DISP_ON)
> +		lcdif_disable_controller(lcdif);
> +
> +	pm_runtime_put_sync(drm->dev);
> +}

[Severity: Medium]
Should the return value of pm_runtime_get_sync() be checked before
accessing LCDIF registers?

If runtime PM resume fails (for instance, imx8m_blk_ctrl_power_on() fails
to power up the domain), the power domain and clocks stay off.  Reading
LCDC_V8_DISP_PARA or disabling the controller can then trigger a bus hang
or SError on i.MX8MP/i.MX93.

Using pm_runtime_resume_and_get() and returning early on error avoids
unpowered MMIO accesses and keeps the runtime PM usage count balanced.

[ ... ]

> @@ -655,6 +669,7 @@ static const struct drm_crtc_helper_funcs lcdif_crtc_=
helper_funcs =3D {
>  	.atomic_flush =3D lcdif_crtc_atomic_flush,
>  	.atomic_enable =3D lcdif_crtc_atomic_enable,
>  	.atomic_disable =3D lcdif_crtc_atomic_disable,
> +	.hw_reset =3D lcdif_crtc_hw_reset,
>  };

[Severity: Medium]
Is lcdif_crtc_hw_reset() ever called during probe?

drm_crtc_helper_funcs.hw_reset is only invoked by drm_mode_config_reset()
(via drm_mode_config_crtc_reset_with_create_state()), while lcdif_load()
calls drm_mode_config_create_initial_state(), which skips hw_reset.

As a result, lcdif_crtc_hw_reset() only runs on system resume
(lcdif_resume() -> drm_mode_config_helper_resume() ->
drm_atomic_helper_resume() -> drm_mode_config_reset()), leaving a
bootloader-enabled controller running until lcdif_crtc_atomic_enable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163429.4001=
31-1-dario.binacchi@amarulasolutions.com?part=3D2
