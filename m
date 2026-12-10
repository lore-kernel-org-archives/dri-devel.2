Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE790606A323
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdYgu0gZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 290DB10E685;
	Thu, 10 Dec 2026 10:55:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D82210E685
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:55:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 134BC626BC;
 Thu, 10 Dec 2026 10:55:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32D951F0092B;
 Thu, 10 Dec 2026 10:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796900122;
 bh=75orfEGDriQiR8cjlALgqTCII1MWkSelGtF09NtmFgU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=cdYgu0gZsgLZCNHR5CBmdgkIWC7o98UlbftRyNd0uOsM0wX1X3YT3NZH9UIj7+Or6
 Zexb0W6ON1oZ9evb4gnfGkuk3ZISe97ozdnDqj2LTKKF22rZ2j/EvjAERJ50xV5mAh
 pgHwlHvoJnPOrhCltZMjR7ZjhxhpFuz4l44dKnd7cxOvx7j7vZhT/dgp8rIMBK8nAt
 qKEu/DPdLrrC7m5scUlBo/KfbRUNDactpeK70V9s/oJZjO40FiBoErHeYZ9IMYNIWE
 piUELwzPdCVhReL6Po/HrzalEKNc1xpAzpJR7My8KFgqTFZX5GBY+1l4ai+QvwlYPZ
 zZg7P1YgR6E7g==
Date: Thu, 10 Dec 2026 11:55:19 +0100
From: Maxime Ripard <mripard@kernel.org>
To: =?utf-8?B?TcOgeGlt?= Pedraza Padilla <maximpedraza@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v3 1/2] drm/tilcdc: Implement state readout support
Message-ID: <axqCDfE2jGimTRKV@houat>
References: <20261201092651.240295-1-maximpedraza@gmail.com>
 <20261201092651.240295-2-maximpedraza@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="c2utnujvfyh5oovu"
Content-Disposition: inline
In-Reply-To: <20261201092651.240295-2-maximpedraza@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--c2utnujvfyh5oovu
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH v3 1/2] drm/tilcdc: Implement state readout support
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 10:26:50AM +0100, M=E0xim Pedraza Padilla wrote:
> Reconstruct the display mode from the LCDC raster registers and read out
> the primary plane, to build the initial KMS state from what the bootloader
> left scanning out instead of resetting the controller. A splash drawn
> before Linux takes over stays on screen, and the first commit replaces it,
> with no modeset if it keeps the mode.
>=20
> Some of the state needs interpreting:
> - The pixel clock is the functional clock rate divided by the LCDC
>   divider. Since the clock tree rarely gives the exact rate a mode asks
>   for, it is matched against the standard refresh rates with
>   drm_atomic_helper_sro_find_refresh_from_clk(), and the mode gets the
>   pixel clock of the matching one. If none matches, nothing is adopted.
> - The registers only encode the pixel size, not the channel order. The
>   order that displays correctly depends on the panel wiring, described by
>   blue-and-red-wiring, which already selects the formats the driver
>   exposes: the adopted framebuffer gets the one with that pixel size.
> - tilcdc_crtc_mode_fixup() flips the HSYNC polarity of the adjusted mode,
>   and the readout undoes it. A mode with DRM_MODE_FLAG_PHSYNC and one with
>   no HSYNC flag program the same registers, so the latter is reported.
>=20
> The adopted framebuffer is backed by a GEM object created with
> drm_atomic_helper_sro_create_gem_dma_object() from the DMA address the
> bootloader programmed, so that it can be scanned out again after the CRTC
> is disabled and re-enabled.
>=20
> If the raster isn't running there's nothing to adopt, and the CRTC and the
> plane are read out as disabled.
>=20
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: M=E0xim Pedraza Padilla <maximpedraza@gmail.com>
> ---
>  drivers/gpu/drm/tilcdc/tilcdc_crtc.c    | 182 ++++++++++++++++++++++++
>  drivers/gpu/drm/tilcdc/tilcdc_drv.c     |  12 ++
>  drivers/gpu/drm/tilcdc/tilcdc_encoder.c |  29 +++-
>  drivers/gpu/drm/tilcdc/tilcdc_plane.c   | 133 +++++++++++++++++
>  4 files changed, 353 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c b/drivers/gpu/drm/tilcd=
c/tilcdc_crtc.c
> index f619b7a6e70d..1647b8af7dbb 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
> @@ -4,6 +4,7 @@
>   * Author: Rob Clark <robdclark@gmail.com>
>   */
> =20
> +#include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/of_graph.h>
> @@ -11,6 +12,8 @@
> =20
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
> +#include <drm/drm_atomic_uapi.h>
>  #include <drm/drm_crtc.h>
>  #include <drm/drm_fb_dma_helper.h>
>  #include <drm/drm_fourcc.h>
> @@ -711,10 +714,189 @@ static void tilcdc_crtc_hw_reset(struct drm_crtc *=
crtc)
>  	pm_runtime_put_sync(dev->dev);
>  }
> =20
> +/*
> + * Reconstruct the adjusted mode from the LCDC raster registers. This is=
 the
> + * inverse of the register programming done in tilcdc_crtc_set_mode(): t=
he
> + * horizontal front/back porch and sync width are stored as (value - 1),=
 the
> + * pixels-per-line and lines-per-panel as (value - 1) as well, while the
> + * vertical front/back porch are stored verbatim. On the V2 controller a=
 few
> + * high order bits live in RASTER_TIMING_2.
> + *
> + * tilcdc_crtc_mode_fixup() always sets a HSYNC polarity and the skew, s=
o they
> + * can be told from the registers. A positive VSYNC can't be told from a=
 mode
> + * that doesn't specify it: the latter is assumed.
> + */
> +static int tilcdc_crtc_readout_mode(struct drm_crtc *crtc,
> +				    struct drm_display_mode *mode)
> +{
> +	struct drm_device *dev =3D crtc->dev;
> +	struct tilcdc_drm_private *priv =3D ddev_to_tilcdc_priv(dev);
> +	u32 t0, t1, t2, ctrl;
> +	u32 ppl, hsw, hfp, hbp;
> +	u32 lpp, vsw, vfp, vbp;
> +	unsigned long clk_rate;
> +	unsigned int clkdiv;
> +
> +	t0 =3D tilcdc_read(dev, LCDC_RASTER_TIMING_0_REG);
> +	t1 =3D tilcdc_read(dev, LCDC_RASTER_TIMING_1_REG);
> +	t2 =3D tilcdc_read(dev, LCDC_RASTER_TIMING_2_REG);
> +	ctrl =3D tilcdc_read(dev, LCDC_CTRL_REG);
> +
> +	/* Horizontal fields, low bits in TIMING_0, V2 high bits in TIMING_2. */
> +	ppl =3D (t0 >> 4) & 0x3f;
> +	hsw =3D (t0 >> 10) & 0x3f;
> +	hfp =3D (t0 >> 16) & 0xff;
> +	hbp =3D (t0 >> 24) & 0xff;
> +	if (priv->rev =3D=3D 2) {
> +		ppl |=3D ((t0 >> 3) & 0x1) << 6;
> +		hsw |=3D ((t2 >> 27) & 0xf) << 6;
> +		hfp |=3D (t2 & 0x3) << 8;
> +		hbp |=3D ((t2 >> 4) & 0x3) << 8;
> +	}
> +	mode->hdisplay =3D (ppl + 1) << 4;
> +	hsw +=3D 1;
> +	hfp +=3D 1;
> +	hbp +=3D 1;
> +
> +	/* Vertical fields, LPP high bit in TIMING_2 on V2. */
> +	lpp =3D t1 & 0x3ff;
> +	if (priv->rev =3D=3D 2 && (t2 & LCDC_LPP_B10))
> +		lpp |=3D 0x400;
> +	vsw =3D ((t1 >> 10) & 0x3f) + 1;
> +	vfp =3D (t1 >> 16) & 0xff;
> +	vbp =3D (t1 >> 24) & 0xff;
> +	mode->vdisplay =3D lpp + 1;
> +
> +	mode->hsync_start =3D mode->hdisplay + hfp;
> +	mode->hsync_end	  =3D mode->hsync_start + hsw;
> +	mode->htotal	  =3D mode->hsync_end + hbp;
> +
> +	mode->vsync_start =3D mode->vdisplay + vfp;
> +	mode->vsync_end	  =3D mode->vsync_start + vsw;
> +	mode->vtotal	  =3D mode->vsync_end + vbp;
> +
> +	/*
> +	 * The pixel clock is the functional clock divided by the CTRL divisor.
> +	 * Match the functional clock against the standard refresh rates for a
> +	 * line clkdiv times longer, which is the same as matching the pixel
> +	 * clock, and report the pixel clock of the matching standard mode.
> +	 */
> +	clkdiv =3D (ctrl & LCDC_CLK_DIVISOR_MASK) >> 8;
> +	if (!clkdiv)
> +		return -EINVAL;
> +	if (!drm_atomic_helper_sro_find_refresh_from_clk(dev, priv->clk,
> +							 mode->htotal * clkdiv,
> +							 mode->vtotal, &clk_rate))
> +		return -EINVAL;
> +	mode->clock =3D DIV_ROUND_CLOSEST(clk_rate / clkdiv, 1000);

I'm not sure why you need to round down the clock rate here

> +	mode->flags |=3D t2 & LCDC_INVERT_HSYNC ? DRM_MODE_FLAG_NHSYNC :
> +						DRM_MODE_FLAG_PHSYNC;
> +	if (t2 & LCDC_INVERT_VSYNC)
> +		mode->flags |=3D DRM_MODE_FLAG_NVSYNC;
> +
> +	mode->hskew =3D hsw;
> +	mode->flags |=3D DRM_MODE_FLAG_HSKEW;
> +
> +	mode->type |=3D DRM_MODE_TYPE_DRIVER;
> +	drm_mode_set_name(mode);
> +	drm_mode_set_crtcinfo(mode, 0);
> +
> +	return 0;
> +}
> +
> +static int tilcdc_crtc_readout_state(struct drm_crtc *crtc,
> +				     struct drm_atomic_sro_state *state,
> +				     struct drm_crtc_state *crtc_state)
> +{
> +	struct drm_device *dev =3D crtc->dev;
> +	struct drm_display_mode adjusted =3D {}, mode;
> +	int ret;
> +
> +	pm_runtime_get_sync(dev->dev);
> +
> +	/* Nothing to adopt unless the bootloader left the raster running. */
> +	if (!(tilcdc_read(dev, LCDC_RASTER_CTRL_REG) & LCDC_RASTER_ENABLE))
> +		goto out;
> +
> +	ret =3D tilcdc_crtc_readout_mode(crtc, &adjusted);
> +	if (ret)
> +		goto err;
> +
> +	/* Undo tilcdc_crtc_mode_fixup(). */
> +	drm_mode_init(&mode, &adjusted);
> +	mode.hskew =3D 0;
> +	mode.flags &=3D ~(DRM_MODE_FLAG_HSKEW | DRM_MODE_FLAG_NHSYNC |
> +			DRM_MODE_FLAG_PHSYNC);
> +	if (adjusted.flags & DRM_MODE_FLAG_PHSYNC)
> +		mode.flags |=3D DRM_MODE_FLAG_NHSYNC;
> +	drm_mode_set_crtcinfo(&mode, 0);
> +
> +	ret =3D drm_atomic_set_mode_for_crtc(crtc_state, &mode);
> +	if (WARN_ON(ret))
> +		goto err;
> +
> +	drm_mode_copy(&crtc_state->adjusted_mode, &adjusted);
> +
> +	crtc_state->active =3D true;
> +	crtc_state->enable =3D true;
> +
> +	/* The active plane is filled in by tilcdc_plane_readout_state(). */
> +
> +out:
> +	pm_runtime_put_sync(dev->dev);
> +	return 0;
> +
> +err:
> +	pm_runtime_put_sync(dev->dev);
> +	return ret;
> +}
> +
> +static void tilcdc_crtc_install_state(struct drm_crtc *crtc,
> +				      struct drm_crtc_state *crtc_state)
> +{
> +	struct tilcdc_crtc *tilcdc_crtc =3D to_tilcdc_crtc(crtc);
> +	struct drm_device *dev =3D crtc->dev;
> +	struct tilcdc_drm_private *priv =3D ddev_to_tilcdc_priv(dev);
> +
> +	if (!crtc_state->active)
> +		return;
> +
> +	/*
> +	 * The display is already scanning out the bootloader's image. Do what
> +	 * tilcdc_crtc_enable() and tilcdc_crtc_set_mode() would have done,
> +	 * without touching the raster: keep the controller powered, enable its
> +	 * interrupts and fill in the software state derived from the mode. A
> +	 * commit that doesn't change the mode relies on it, since no modeset
> +	 * will update it: set_scanout() uses crtc->mode for the DMA ceiling.
> +	 */
> +	pm_runtime_get_sync(dev->dev);

pm_runtime_get_sync will call runtime_resume. I think you want
pm_runtime_set_active?

> +
> +	mutex_lock(&tilcdc_crtc->enable_lock);

You should use scoped mutex guard here.

> +	drm_mode_copy(&crtc->mode, &crtc_state->mode);
> +	drm_mode_copy(&crtc->hwmode, &crtc_state->adjusted_mode);

This is only for legacy drivers, you shouldn't set them with atomic.

> +	crtc->enabled =3D true;

Ditto

> +	tilcdc_crtc->hvtotal_us =3D tilcdc_mode_hvtotal(&crtc->hwmode);
> +	tilcdc_crtc->lcd_fck_rate =3D clk_get_rate(priv->clk);
> +	tilcdc_crtc->last_vblank =3D ktime_get();
> +
> +	tilcdc_crtc_enable_irqs(dev);
> +
> +	drm_calc_timestamping_constants(crtc, &crtc->hwmode);
> +	drm_crtc_vblank_on(crtc);
> +
> +	tilcdc_crtc->enabled =3D true;

Why do you need to duplicate whether it's enabled or not? Should the
driver be simplified?

> +	mutex_unlock(&tilcdc_crtc->enable_lock);
> +}
> +
>  static const struct drm_crtc_funcs tilcdc_crtc_funcs =3D {
>  	.set_config     =3D drm_atomic_helper_set_config,
>  	.page_flip      =3D drm_atomic_helper_page_flip,
>  	.atomic_create_state =3D drm_atomic_helper_crtc_create_state,
> +	.atomic_sro_readout_state =3D tilcdc_crtc_readout_state,
> +	.atomic_sro_install_state =3D tilcdc_crtc_install_state,
> +	.atomic_sro_compare_state =3D drm_atomic_helper_crtc_compare_state,
>  	.atomic_duplicate_state =3D drm_atomic_helper_crtc_duplicate_state,
>  	.atomic_destroy_state =3D drm_atomic_helper_crtc_destroy_state,
>  	.enable_vblank	=3D tilcdc_crtc_enable_vblank,
> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_drv.c b/drivers/gpu/drm/tilcdc=
/tilcdc_drv.c
> index da718d9cb1d6..09623c33906c 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_drv.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
> @@ -12,6 +12,8 @@
> =20
>  #include <drm/clients/drm_client_setup.h>
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
>  #include <drm/drm_debugfs.h>
>  #include <drm/drm_drv.h>
>  #include <drm/drm_fbdev_dma.h>
> @@ -75,6 +77,13 @@ static const struct drm_mode_config_funcs mode_config_=
funcs =3D {
>  	.fb_create =3D drm_gem_fb_create,
>  	.atomic_check =3D tilcdc_atomic_check,
>  	.atomic_commit =3D drm_atomic_helper_commit,
> +	.atomic_sro_readout_state =3D drm_atomic_helper_sro_readout_state,
> +	.hw_reset =3D drm_mode_config_helper_hw_reset,
> +};
> +
> +static const struct drm_mode_config_helper_funcs mode_config_helper_func=
s =3D {
> +	.atomic_sro_build_state =3D drm_atomic_helper_sro_build_state,
> +	.atomic_sro_install_state =3D drm_atomic_helper_sro_install_state,
>  };
> =20
>  static void modeset_init(struct drm_device *dev)
> @@ -86,6 +95,7 @@ static void modeset_init(struct drm_device *dev)
>  	dev->mode_config.max_width =3D priv->max_width;
>  	dev->mode_config.max_height =3D 2048;
>  	dev->mode_config.funcs =3D &mode_config_funcs;
> +	dev->mode_config.helper_private =3D &mode_config_helper_funcs;
>  }
> =20
>  #ifdef CONFIG_CPU_FREQ
> @@ -438,6 +448,8 @@ static int tilcdc_pdev_probe(struct platform_device *=
pdev)
> =20
>  stop_poll:
>  	drm_kms_helper_poll_fini(ddev);
> +	/* A CRTC adopted from the bootloader holds a runtime PM reference */
> +	tilcdc_crtc_shutdown(priv->crtc);
>  	tilcdc_irq_uninstall(ddev);
>  unregister_cpufreq_notif:
>  #ifdef CONFIG_CPU_FREQ
> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_encoder.c b/drivers/gpu/drm/ti=
lcdc/tilcdc_encoder.c
> index ac4b5beb2dd5..b3fe18f69f17 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_encoder.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_encoder.c
> @@ -9,12 +9,34 @@
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_bridge.h>
>  #include <drm/drm_bridge_connector.h>
> +#	include <drm/drm_crtc.h>
> +#include <drm/drm_encoder.h>
>  #include <drm/drm_of.h>
> -#include <drm/drm_simple_kms_helper.h>
> =20
>  #include "tilcdc_drv.h"
>  #include "tilcdc_encoder.h"
> =20
> +/*
> + * State readout needs to know which CRTC drives this encoder so the con=
nector
> + * can be tied back to it. tilcdc has a single CRTC, so return the one t=
he
> + * encoder was made possible for.
> + */
> +static struct drm_crtc *
> +tilcdc_encoder_get_current_crtc(struct drm_encoder *encoder)
> +{
> +	struct drm_crtc *crtc;
> +
> +	drm_for_each_crtc(crtc, encoder->dev)
> +		if (encoder->possible_crtcs =3D=3D drm_crtc_mask(crtc))
> +			return crtc;
> +
> +	return NULL;
> +}

My understanding of the driver is that there's a single encoder and
single CRTC. So you can return tilcdc_drm_private.crtc here.

Looks good otherwise
Maxime

--c2utnujvfyh5oovu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxqFEwAKCRAnX84Zoj2+
dkhiAYC1h6UWu5UKvdxjbwwoR2kY3Y3VUqCneoY7/v9OmloCGLmChUWnD4OnwhiV
unzPFTgBegOvOT4t/7DC0g0D4KFhPcUU2gPqqYVhd9KyggepTmGWBGz8nsVLiiAN
X8KCdRbMoQ==
=wf0K
-----END PGP SIGNATURE-----

--c2utnujvfyh5oovu--
