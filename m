Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF933606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvifWMTP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 161F910F846;
	Tue, 22 Dec 2026 21:36:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEF7410F846
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:35:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 824D7436B5;
 Tue, 22 Dec 2026 21:35:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51FB81F000D9;
 Tue, 22 Dec 2026 21:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797975354;
 bh=kjOtgyZ+SfvePGoFvjLmebyg86xGjx9a42MqkcYaUUc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JvifWMTPBgCcU7ok5xrPrUSLnbQDIPh+U56GLqPM/5peoIFnWiCOKva2GWGr+cNpE
 AlqA8CTbiWosJqzdYMYSayTOtQ87fmW/3Y/1Kif0Y0FUW36W1YFs8DVe9U+ZbUcdYY
 /Ws3+V+kRuIR1X6+6FbHW0P0/mT+kMZOJYjoa4YNab06pgEmd3FT9nbmYvQCmTebj7
 FmvMOZmghFjYrW9xWKBgdkl/G6fUBeuQDXO/gqPAFOeVRjEmGPtJB2j9duWNHnr3pw
 i4atg8Bl9aCnmLc1k2RqkqTN2TWfRMtOVuaceTt+vn3PkdcMX+bS8CbtEu7NTuL8/+
 Tp9NSW368tGXw==
Message-ID: <sashiko-outbox-285057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] drm/gma500: destroy the Poulsbo LVDS backlight I2C
 bus on unload
To: "Alexander Kamanin" <alex@kmn.io>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222212018.3011767-7-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
 <20261222212018.3011767-7-alex@kmn.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:35:53 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/gma500: LVDSBLC_B I2C bus destroyed after vdc_reg MMIO
  unmap
--

commit da7043004a6701fb8aee54b0caee7c9b05c7844c
Author: Alexander Kamanin <alex@kmn.io>

drm/gma500: destroy the Poulsbo LVDS backlight I2C bus on unload

This commit destroys dev_priv->lvds_i2c_bus in psb_intel_lvds_destroy()
and clears the pointer there and on the psb_intel_lvds_init() error path.

> diff --git a/drivers/gpu/drm/gma500/psb_intel_lvds.c b/drivers/gpu/drm/gm=
a500/psb_intel_lvds.c
> index cd882786d9461..5822aabcce8d3 100644
> --- a/drivers/gpu/drm/gma500/psb_intel_lvds.c
> +++ b/drivers/gpu/drm/gma500/psb_intel_lvds.c
> @@ -517,9 +517,13 @@ static int psb_intel_lvds_get_modes(struct drm_conne=
ctor *connector)
> =20
>  void psb_intel_lvds_destroy(struct drm_connector *connector)
>  {
> +	struct drm_psb_private *dev_priv =3D to_drm_psb_private(connector->dev);
>  	struct gma_connector *gma_connector =3D to_gma_connector(connector);
>  	struct gma_i2c_chan *ddc_bus =3D to_gma_i2c_chan(connector->ddc);
> =20
> +	/* Oak Trail shares this callback and has no backlight I2C bus */
> +	gma_i2c_destroy(dev_priv->lvds_i2c_bus);
> +	dev_priv->lvds_i2c_bus =3D NULL;
>  	gma_i2c_destroy(ddc_bus);
>  	drm_connector_cleanup(connector);
>  	kfree(gma_connector);

[Severity: Medium]
Can LVDSBLC_B still receive I2C transfers after dev_priv->vdc_reg has been
unmapped?

psb_driver_load() registers psb_device_release() after
devm_drm_dev_alloc(), and psb_modeset_init() defers connector cleanup via
drmm_mode_config_init().

On PCI unbind or module unload, devm runs in reverse order:
psb_device_release() -> psb_driver_unload() unmaps and NULLs
dev_priv->vdc_reg before devm_drm_dev_init_release() -> drm_dev_put() ->
drm_mode_config_cleanup() calls psb_intel_lvds_destroy().

If /dev/dri/card0 stays open across PCI unbind, drm_dev_put() does not
release the device and LVDSBLC_B remains registered with a NULL vdc_reg.
Any i2c-dev transfer then hits get_clock() and REG_READ(chan->reg) on
NULL, causing a NULL pointer dereference.

Destroying dev_priv->lvds_i2c_bus in psb_driver_unload() before
iounmap(dev_priv->vdc_reg) would tear down the adapter while MMIO is still
mapped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222212018.3011=
767-1-alex@kmn.io?part=3D6
