Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3A7606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpxxLxWO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE61810E313;
	Wed, 16 Dec 2026 08:38:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88227112583
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:38:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7006140210;
 Wed, 16 Dec 2026 08:38:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26DD1F00936;
 Wed, 16 Dec 2026 08:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410316;
 bh=gnTs+T1ud6RVmI2bKuJ96edBWCxJXSNYpEv4dQenW2E=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=kpxxLxWOVUkoJQ+elQft0oVnxUUMX9sXY0V1LgQgewR4FyS+f8QEuaUvCzS2pAPFA
 L8HJe6Z9cWm4DENM4oRPbthYgYoXOVqrhsz05C11s7/SN/wh5CPRdH5HozZv9BbUyU
 BMNurzOBvPh6FLQwoGU+v3ZbasuQ0h/LA31WgTsdsqOPLEEgeRQd0GsQAvMIokXoQ5
 LQGbFzjfo47OWC/T0gTdV+c4yZYSrjleqE62ga7801h8FvLybebmHdmHppu5pJS2cR
 wwkV1tQRexTEkIeI9iPWvQYbYZKFQhh9Co9KLMfBTx7BwDYD8ELUVgOJzD3K0rwUXY
 ITrdAyAwRyIng==
Date: Wed, 16 Dec 2026 09:38:33 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Sen Wang <sen@ti.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Wadim Egorov <w.egorov@phytec.de>, Devarsh Thakkar <devarsht@ti.com>
Subject: Re: [PATCH v3 06/10] drm/bridge: sii902x: Convert to
 DRM_BRIDGE_OP_HDMI
Message-ID: <ayJM3gI5zYTayyiA@houat>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-7-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="5hu3i6ahjeg5vyfu"
Content-Disposition: inline
In-Reply-To: <20261216071555.3538537-7-sen@ti.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--5hu3i6ahjeg5vyfu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 06/10] drm/bridge: sii902x: Convert to
 DRM_BRIDGE_OP_HDMI
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 01:15:50AM -0600, Sen Wang wrote:
> When the display driver attaches the bridge with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR, the bridge still builds the AVI
> InfoFrame reports the ELD from its own struct, which is currently empty.
> The AVI InfoFrame ignores the sink's EDID, and ALSA gets an empty ELD.
>=20
> Therefore use DRM_BRIDGE_OP_HDMI, and DRM_BRIDGE_OP_HDMI_AUDIO when audio
> is described in dt, so that the bridge connector builds the InfoFrams from
> its own state and registers the audio codec with the sink's ELD.
>=20
> This patch adds the required callbacks for DRM_BRIDGE_OP_HDMI/AUDIO,
> namely:
>=20
> - hdmi_tmds_char_rate_valid
> - AVI, HDMI and Audio InfoFrame write and clear
> - hdmi_audio startup, prepare, shutdown and mute_stream
>=20
> As well as the bridge vendor/product strings, and the Kconfig selects for
> the helper.
>=20
> Signed-off-by: Sen Wang <sen@ti.com>
> ---
>  drivers/gpu/drm/bridge/Kconfig   |   2 +
>  drivers/gpu/drm/bridge/sii902x.c | 247 +++++++++++++++++++++++++++++--
>  2 files changed, 233 insertions(+), 16 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kcon=
fig
> index c7da6b02d7b6..76dbabccbcd1 100644
> --- a/drivers/gpu/drm/bridge/Kconfig
> +++ b/drivers/gpu/drm/bridge/Kconfig
> @@ -321,6 +321,8 @@ config DRM_SIL_SII8620
>  config DRM_SII902X
>  	tristate "Silicon Image sii902x RGB/HDMI bridge"
>  	depends on OF
> +	select DRM_DISPLAY_HDMI_STATE_HELPER
> +	select DRM_DISPLAY_HELPER
>  	select DRM_KMS_HELPER
>  	select REGMAP_I2C
>  	select I2C_MUX
> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index 440539dfd0ea..3e793274d0a7 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c
> @@ -21,6 +21,7 @@
>  #include <linux/regulator/consumer.h>
>  #include <linux/clk.h>
> =20
> +#include <drm/display/drm_hdmi_state_helper.h>
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_bridge.h>
>  #include <drm/drm_drv.h>
> @@ -396,6 +397,10 @@ static void sii902x_set_video_mode(struct sii902x *s=
ii902x,
>  	if (ret)
>  		goto out;
> =20
> +	/* The HDMI connector helpers write the infoframes for the bridge conne=
ctor */
> +	if (!sii902x->connector.dev)
> +		goto out;
> +

Why would this condition be false?

>  	ret =3D drm_hdmi_avi_infoframe_from_display_mode(&frame,
>  						       &sii902x->connector, adj);
>  	if (ret < 0) {
> @@ -444,6 +449,9 @@ static void sii902x_bridge_atomic_enable(struct drm_b=
ridge *bridge,
> =20
>  	sii902x_set_video_mode(sii902x, &crtc_state->adjusted_mode);
> =20
> +	if (connector->hdmi.funcs)
> +		drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
> +

Ditto

>  	mutex_lock(&sii902x->mutex);
> =20
>  	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
> @@ -464,9 +472,16 @@ static int sii902x_bridge_attach(struct drm_bridge *=
bridge,
>  	struct drm_device *drm =3D bridge->dev;
>  	int ret;
> =20
> -	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)
> +	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR) {
> +		/* The bridge connector registers its own HDMI codec */
> +		if (!IS_ERR_OR_NULL(sii902x->audio.pdev)) {
> +			platform_device_unregister(sii902x->audio.pdev);
> +			sii902x->audio.pdev =3D NULL;
> +		}
> +
>  		return drm_bridge_attach(encoder, sii902x->bridge.next_bridge,
>  					 bridge, flags);
> +	}
> =20
>  	drm_connector_helper_add(&sii902x->connector,
>  				 &sii902x_connector_helper_funcs);
> @@ -583,20 +598,6 @@ sii902x_bridge_mode_valid(struct drm_bridge *bridge,
>  	return MODE_OK;
>  }
> =20
> -static const struct drm_bridge_funcs sii902x_bridge_funcs =3D {
> -	.attach =3D sii902x_bridge_attach,
> -	.atomic_disable =3D sii902x_bridge_atomic_disable,
> -	.atomic_enable =3D sii902x_bridge_atomic_enable,
> -	.detect =3D sii902x_bridge_detect,
> -	.edid_read =3D sii902x_bridge_edid_read,
> -	.atomic_create_state =3D drm_atomic_helper_bridge_create_state,
> -	.atomic_duplicate_state =3D drm_atomic_helper_bridge_duplicate_state,
> -	.atomic_destroy_state =3D drm_atomic_helper_bridge_destroy_state,
> -	.atomic_get_input_bus_fmts =3D sii902x_bridge_atomic_get_input_bus_fmts,
> -	.atomic_check =3D sii902x_bridge_atomic_check,
> -	.mode_valid =3D sii902x_bridge_mode_valid,
> -};
> -
>  static int sii902x_mute(struct sii902x *sii902x, bool mute)
>  {
>  	struct device *dev =3D &sii902x->i2c->dev;
> @@ -966,6 +967,10 @@ static int sii902x_audio_codec_init(struct sii902x *=
sii902x,
>  		return PTR_ERR(sii902x->audio.mclk);
>  	}
> =20
> +	sii902x->bridge.hdmi_audio_dev =3D dev;
> +	sii902x->bridge.hdmi_audio_max_i2s_playback_channels =3D 2 * num_lanes;
> +	sii902x->bridge.hdmi_audio_dai_port =3D SII902X_AUDIO_PORT_INDEX;
> +
>  	sii902x->audio.pdev =3D platform_device_register_data(
>  		dev, HDMI_CODEC_DRV_NAME, PLATFORM_DEVID_AUTO,
>  		&codec_data, sizeof(codec_data));
> @@ -973,6 +978,209 @@ static int sii902x_audio_codec_init(struct sii902x =
*sii902x,
>  	return PTR_ERR_OR_ZERO(sii902x->audio.pdev);
>  }
> =20
> +static enum drm_mode_status
> +sii902x_bridge_hdmi_tmds_char_rate_valid(const struct drm_bridge *bridge,
> +					 const struct drm_display_mode *mode,
> +					 unsigned long long tmds_rate)
> +{
> +	if (tmds_rate < SII902X_MIN_PIXEL_CLOCK_KHZ * 1000ULL)
> +		return MODE_CLOCK_LOW;
> +
> +	if (tmds_rate > SII902X_MAX_PIXEL_CLOCK_KHZ * 1000ULL)
> +		return MODE_CLOCK_HIGH;
> +
> +	return MODE_OK;
> +}

These will be filtered out already. You can drop it.

> +
> +static int sii902x_bridge_hdmi_write_avi_infoframe(struct drm_bridge *br=
idge,
> +						   const u8 *buffer, size_t len)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +
> +	/* Do not send the infoframe header, but keep the CRC field. */
> +	mutex_lock(&sii902x->mutex);
> +	regmap_bulk_write(sii902x->regmap, SII902X_TPI_AVI_INFOFRAME,
> +			  buffer + HDMI_INFOFRAME_HEADER_SIZE - 1,
> +			  min_t(size_t, len - HDMI_INFOFRAME_HEADER_SIZE + 1,
> +				HDMI_AVI_INFOFRAME_SIZE + 1));
> +	mutex_unlock(&sii902x->mutex);
> +
> +	return 0;
> +}
> +
> +static int sii902x_bridge_hdmi_clear_avi_infoframe(struct drm_bridge *br=
idge)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +	u8 buf[HDMI_AVI_INFOFRAME_SIZE + 1] =3D { 0 };
> +
> +	mutex_lock(&sii902x->mutex);
> +	regmap_bulk_write(sii902x->regmap, SII902X_TPI_AVI_INFOFRAME,
> +			  buf, sizeof(buf));
> +	mutex_unlock(&sii902x->mutex);
> +
> +	return 0;
> +}
> +
> +static int sii902x_bridge_hdmi_write_audio_infoframe(struct drm_bridge *=
bridge,
> +						     const u8 *buffer,
> +						     size_t len)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +
> +	mutex_lock(&sii902x->mutex);
> +	regmap_bulk_write(sii902x->regmap, SII902X_TPI_MISC_INFOFRAME_BASE,
> +			  buffer, min_t(size_t, len,
> +					SII902X_TPI_MISC_INFOFRAME_SIZE));
> +	mutex_unlock(&sii902x->mutex);
> +
> +	return 0;
> +}
> +
> +static int sii902x_bridge_hdmi_clear_audio_infoframe(struct drm_bridge *=
bridge)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +	u8 buf[SII902X_TPI_MISC_INFOFRAME_SIZE] =3D { 0 };
> +
> +	mutex_lock(&sii902x->mutex);
> +	regmap_bulk_write(sii902x->regmap, SII902X_TPI_MISC_INFOFRAME_BASE,
> +			  buf, sizeof(buf));
> +	mutex_unlock(&sii902x->mutex);
> +
> +	return 0;
> +}
> +
> +/* The audio infoframe uses the only misc infoframe buffer, so no HDMI V=
SIF */
> +static int sii902x_bridge_hdmi_write_hdmi_infoframe(struct drm_bridge *b=
ridge,
> +						    const u8 *buffer,
> +						    size_t len)
> +{
> +	return 0;
> +}

I don't think that's true? My understanding is that you can write up to
7 infoframes in the misc infoframe register, including audio and VSIF

Maxime

--5hu3i6ahjeg5vyfu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJOBAAKCRAnX84Zoj2+
djWqAYCiDOirXUVou84rDuZPTCNtmQ3yWGHD4LRz4rkHdDf4sCEx3ODT+61+1Etd
owMVmCoBfRcJn1+BKQo0fZHDB2BmlzwbHAnSsiMIit1ObRhY/7niVJXLbV2ibjOw
/LroZBsYmw==
=WhP3
-----END PGP SIGNATURE-----

--5hu3i6ahjeg5vyfu--
