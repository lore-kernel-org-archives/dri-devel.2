Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA88606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biVqOa46
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDAB410E28A;
	Wed, 23 Dec 2026 02:43:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8939710E28A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:42:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5211043A35;
 Wed, 23 Dec 2026 02:42:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF16D1F000D9;
 Wed, 23 Dec 2026 02:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797993779;
 bh=nFhbm+8WZ6POuUHx5D+lnNEBDucRzI4bBGbzqMDY+Uo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=biVqOa46d2REScSo5uOlI2YI4evw+riC2ZYm78Ghp8ruEhwX4Z7U1oG96e/e5I4Rx
 FUqwHSxZiyaUCYFpQbqlB1TEAMsYaRt47dRlaKUBuZhLNdQdQjPU2Mya7FL161WNGf
 U1Y30A/hJHwlfltrOAxiigvpWzF/KyQHPMr4ojhnRql34CuS2gTgyfOl49SCrgP8+y
 NcftD1It5edtbCQbeQBhWYWt/rrbztEBgxvraWX2fik7Y1o7kJKIYmZH+JULQ1YkaR
 xIraGVDH3z/6x7XG/z3sP6hMZnI2YWXcl1Wdf+8bG4Vaump3MeROAQJtvMShtuaKog
 1oJ3QLn0YjEFw==
Message-ID: <sashiko-outbox-285285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] drm/panel: Add Freenove EK79007 panel driver
To: "Zhentao Lin" <173039613@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_6159BC9DD00341DFF26D0AA3BB9CC832F205@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_6159BC9DD00341DFF26D0AA3BB9CC832F205@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:42:58 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/panel: MODULE_AUTHOR mismatches commit author and
  Signed-off-by metadata
- [Medium] drm/panel: post-registration orientation attach in
  freenove_panel_get_modes()
- [Low] drm/panel: open-coded fixed mode setup in
  freenove_panel_get_modes()
- [Low] drm/panel: manual registration and DSI attach instead of devm
  helpers
- [Low] drm/panel: raw msleep(120) ignores dsi_ctx error in
  freenove_panel_unprepare()
- [Low] drm/panel: missing GPIOLIB dependency for
  DRM_PANEL_FREENOVE_EK79007
--

commit c992d9c8a7e26a483ad4a5a9240ea812fb89c147
Author: Zhentao Lin <173039613@qq.com>

drm/panel: Add Freenove EK79007 panel driver

This commit adds a MIPI-DSI DRM panel driver for the Freenove FNK0118C
7-inch 1024x600 panel based on the EK79007 controller, along with its
Kconfig, Makefile, and MAINTAINERS entries.

> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 7a520b4d60fef..d8e7468de24b0 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -190,6 +190,16 @@ config DRM_PANEL_FOCALTECH_OTA7290B
>  	  to enable support for this panel. To compile this driver as a module,
>  	  choose M here.
> =20
> +config DRM_PANEL_FREENOVE_EK79007
> +	tristate "Freenove FNK0118C EK79007 MIPI-DSI panel"
> +	depends on OF
> +	depends on DRM_MIPI_DSI
> +	depends on BACKLIGHT_CLASS_DEVICE
> +	help
> +	  Say Y here if you want to enable support for the Freenove FNK0118C
> +	  7" 1024x600 MIPI-DSI touch panel, which is based on the EK79007
> +	  controller. To compile this driver as a module, choose M here.
> +

[Severity: Low]
Should DRM_PANEL_FREENOVE_EK79007 depend on GPIOLIB?

None of DRM, DRM_PANEL, DRM_MIPI_DSI, OF, or BACKLIGHT_CLASS_DEVICE select
or depend on GPIOLIB, while freenove_panel_probe() unconditionally requires
a reset GPIO via devm_gpiod_get().  With CONFIG_GPIOLIB=3Dn, the stub retur=
ns
ERR_PTR(-ENOSYS) and probe always fails.

> diff --git a/drivers/gpu/drm/panel/panel-freenove-ek79007.c b/drivers/gpu=
/drm/panel/panel-freenove-ek79007.c
> new file mode 100644
> index 0000000000000..e5d699b7e9f77
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-freenove-ek79007.c

[ ... ]

> +static int freenove_panel_unprepare(struct drm_panel *panel)
> +{
> +	struct freenove_panel *ctx =3D to_freenove_panel(panel);
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> +
> +	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
> +	msleep(120);

[Severity: Low]
Should this use mipi_dsi_msleep(&dsi_ctx, 120) instead of raw msleep(120)?

With raw msleep(), dsi_ctx.accum_err is ignored and a failed
MIPI_DCS_ENTER_SLEEP_MODE transfer still stalls for 120 ms before asserting
reset and disabling the regulators.

[ ... ]

> +static int freenove_panel_get_modes(struct drm_panel *panel,
> +				    struct drm_connector *connector)
> +{
> +	struct freenove_panel *ctx =3D to_freenove_panel(panel);
> +	struct drm_display_mode *mode;
> +
> +	mode =3D drm_mode_duplicate(connector->dev, &freenove_panel_mode);
> +	if (!mode)
> +		return -ENOMEM;
> +
> +	mode->type |=3D DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED;
> +	drm_mode_set_name(mode);
> +	drm_mode_probed_add(connector, mode);
> +
> +	connector->display_info.width_mm =3D 154;
> +	connector->display_info.height_mm =3D 86;

[Severity: Low]
Can this reuse drm_connector_helper_get_modes_fixed() instead of open-coding
the fixed-mode setup?

Setting .width_mm =3D 154, .height_mm =3D 86, and .type =3D DRM_MODE_TYPE_D=
RIVER
on freenove_panel_mode lets freenove_panel_get_modes() delegate directly to
drm_connector_helper_get_modes_fixed(connector, &freenove_panel_mode).

> +
> +	drm_connector_set_panel_orientation(connector, ctx->orientation);
> +
> +	return 1;
> +}

[Severity: Medium]
Does calling drm_connector_set_panel_orientation() here attach a property
to an already-registered connector?

freenove_panel_funcs already implements .get_orientation, and
drm_connector_set_panel_orientation() must not be called from a panel after
drm_dev_register().  With a rotation property in Device Tree and a DSI host
that does not set orientation before registration (such as
sun6i_mipi_dsi.c), the first mode probe calls drm_object_attach_property()
on a registered connector and hits WARN_ON() in
drm_object_attach_property().

drm_object_attach_property() also updates obj->properties with plain writes
under mode_config.mutex while concurrent ioctls read obj->properties without
it:

CPU0                                   CPU1
drm_mode_getconnector()
  lock(mode_config.mutex)
  freenove_panel_get_modes()
    drm_object_attach_property()
      properties[count] =3D prop
      count++
                                       drm_mode_obj_get_properties_ioctl()
                                         drm_mode_object_get_properties()
                                           prop =3D properties[i]
                                           prop->flags  <-- NULL deref

On weakly ordered architectures such as ARM64, observing the incremented
count before properties[count] is visible can cause a NULL pointer
dereference.  Removing this call and relying on .get_orientation avoids
both the warning and the race.

[ ... ]

> +	drm_panel_add(&ctx->base);
> +
> +	ret =3D mipi_dsi_attach(dsi);
> +	if (ret < 0) {
> +		drm_panel_remove(&ctx->base);
> +		return dev_err_probe(dev, ret, "failed to attach to DSI host\n");
> +	}
> +
> +	return 0;
> +}
> +
> +static void freenove_panel_remove(struct mipi_dsi_device *dsi)
> +{
> +	struct freenove_panel *ctx =3D mipi_dsi_get_drvdata(dsi);
> +	int ret;
> +
> +	ret =3D mipi_dsi_detach(dsi);
> +	if (ret < 0)
> +		dev_err(&dsi->dev, "failed to detach from DSI host: %d\n", ret);
> +
> +	drm_panel_remove(&ctx->base);
> +}

[Severity: Low]
Can this use devm_drm_panel_add() and devm_mipi_dsi_attach() instead of
manual registration and rollback?

Since ctx is already allocated with devm_drm_panel_alloc(), both helpers
unwind in reverse order on probe failure and unbind, removing the error
cleanup, mipi_dsi_set_drvdata(), and freenove_panel_remove().

[ ... ]

> +MODULE_AUTHOR("SuhaylZhao <895761900@qq.com>");

[Severity: Medium]
Why does MODULE_AUTHOR credit SuhaylZhao when the commit Author, sole
Signed-off-by, MAINTAINERS entry, and DT binding all list Zhentao Lin?

Commit "dt-bindings: Add freenove vendor prefix" earlier in this series
shows SuhaylZhao and Zhentao Lin are distinct contributors.  If SuhaylZhao
authored or co-authored this driver, their Signed-off-by (and From or
Co-developed-by) trailer is required; otherwise MODULE_AUTHOR should match
the actual author.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_3C94F3588A3=
C2BB563790CEA93BC85631C0A@qq.com?part=3D6
