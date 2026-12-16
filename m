Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6421B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ji1naa+T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C747C112494;
	Wed, 16 Dec 2026 07:38:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71DE210E2B0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:38:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A4DAC60D6A;
 Wed, 16 Dec 2026 07:38:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49CE41F00936;
 Wed, 16 Dec 2026 07:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406717;
 bh=QPLbTcKdRlBclLTJv39mSg4wTO8XsZRQOZT3DYiiUHQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ji1naa+Ta6y8EoH5+E37NrtvEWrUvDoTmePyQCPAhmfTcuKo+5flEuDdp4XwX0VNe
 YFfac6faZSIFsI1VTMd9t91VaBnMPyxPP7uDIEAemhmgZzBgPRFDfQL2RTy2b7t+S5
 un6mdkZZuczs/5dL3xMlbNPb5aqwNbVAPljC0i0wB7VAI0LUMax/5PRCMw1zQ3BqQN
 v3+6ebHSb2Gik9Gt+b+3TizbtROF+i0HiuzcYzkfXzl84fNQaqaIXgoCGzoqbQ/oKS
 uEQr3yy6Ub07w9YV9U+GULd689cxc0xhcf8DzHFxEROzY1CQ3avRETp8sTIKx3MphR
 J5wBA98xhohlQ==
Message-ID: <sashiko-outbox-272393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/10] drm/bridge: sii902x: Convert to
 DRM_BRIDGE_OP_HDMI
To: "Sen Wang" <sen@ti.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071555.3538537-7-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-7-sen@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:38:36 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/bridge: sii902x: missing supported_hdmi_ver causes
  DRM_WARN on probe
- [Medium] drm/bridge: sii902x: audio infoframe not cleared in audio
  shutdown
- [Medium] drm/bridge: sii902x: race on audio.pdev unregister in attach
  and remove
- [Medium] drm/bridge: sii902x: ignored regmap errors in HDMI and audio
  callbacks
- [Medium] drm/bridge: sii902x: eager audio codec init and premature
  attach teardown
- [Low] drm/bridge: sii902x: wrong enum used for
  bridge.supported_formats
--

commit 854a88a306e854d665947edabca401ca0e057be0
Author: Sen Wang <sen@ti.com>

drm/bridge: sii902x: Convert to DRM_BRIDGE_OP_HDMI

This commit converts the sii902x bridge driver to use DRM_BRIDGE_OP_HDMI
and DRM_BRIDGE_OP_HDMI_AUDIO, adding the required HDMI infoframe, TMDS
rate validation, and HDMI audio callbacks.

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index 440539dfd0eaa..3e793274d0a73 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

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

[Severity: Medium]
Can unregistering sii902x->audio.pdev here race with sii902x_remove()?

Neither path synchronizes access to sii902x->audio.pdev, and
drm_bridge_remove() does not wait for an in-progress drm_bridge_attach().
Because sii902x->audio.pdev stays non-NULL while
platform_device_unregister() blocks, an I2C unbind racing with attach can
unregister the same platform device twice:

CPU0                              CPU1
sii902x_bridge_attach()           sii902x_remove()
  if (!IS_ERR_OR_NULL(pdev))        drm_bridge_remove(&sii902x->bridge)
  platform_device_unregister(pdev)  if (!PTR_ERR_OR_ZERO(pdev))
    ... (blocks)                    platform_device_unregister(pdev)
                                      <-- double del / double put
  sii902x->audio.pdev =3D NULL;

Calling platform_device_unregister() twice causes duplicate device_del()
and platform_device_put(), leading to refcount underflow or
use-after-free.  Exchanging sii902x->audio.pdev under a lock (or with
xchg()) before unregistering would prevent the double unregister.

> +
>  		return drm_bridge_attach(encoder, sii902x->bridge.next_bridge,
>  					 bridge, flags);
> +	}

[Severity: Medium]
Is it safe to unregister sii902x->audio.pdev here before downstream attach
and bridge connector creation succeed?

If attaching next_bridge fails (for example with -EPROBE_DEFER) or bridge
connector initialization fails, sii902x->audio.pdev has already been
destroyed and cleared to NULL with no rollback.  No replacement codec is
registered, so ASoC never rebinds the sound card.

In addition, because sii902x_audio_codec_init() registers audio.pdev
eagerly during probe, an ASoC card can bind to it before DRM attaches.
Unregistering it during attach triggers snd_soc_unbind_card() ->
snd_card_disconnect_sync(), which tears down the live ALSA card and blocks
attach uninterruptibly if userspace has an open ALSA file descriptor on it.

[ ... ]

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

[Severity: Medium]
Should the regmap return values be checked and propagated here instead of
unconditionally returning 0?

The same pattern appears in sii902x_bridge_hdmi_clear_avi_infoframe(),
sii902x_bridge_hdmi_write_audio_infoframe(),
sii902x_bridge_hdmi_clear_audio_infoframe(), sii902x_hdmi_audio_startup(),
sii902x_hdmi_audio_prepare(), and sii902x_hdmi_audio_mute_stream().
Ignoring these errors hides I2C transfer failures from the DRM HDMI helpers
and ASoC, and in sii902x_hdmi_audio_startup() it leaves sii902x->audio.mclk
enabled if regmap_write() or sii902x_audio_decode_l0() fails.

The unchecked writes in sii902x_hdmi_audio_prepare() are fixed later in
commit "drm/bridge: sii902x: Restore audio configuration on system resume",
but the other six callbacks remain unchecked.

[ ... ]

> +static void sii902x_hdmi_audio_shutdown(struct drm_bridge *bridge,
> +					struct drm_connector *connector)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +
> +	mutex_lock(&sii902x->mutex);
> +	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
> +		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
> +	mutex_unlock(&sii902x->mutex);
> +
> +	clk_disable_unprepare(sii902x->audio.mclk);
> +}

[Severity: Medium]
Should sii902x_hdmi_audio_shutdown() call
drm_atomic_helper_connector_hdmi_clear_audio_infoframe(connector)?

sii902x_hdmi_audio_prepare() sets connector->hdmi.infoframes.audio.set via
drm_atomic_helper_connector_hdmi_update_audio_infoframe().  Without
clearing it on shutdown, sii902x_bridge_hdmi_clear_audio_infoframe() is
never called, stale audio metadata remains in hardware, and every later
modeset re-writes the stale Audio InfoFrame in
drm_atomic_helper_connector_hdmi_update_infoframes().

[ ... ]

> @@ -1220,8 +1428,15 @@ static int sii902x_init(struct sii902x *sii902x)
> =20
>  	sii902x->bridge.of_node =3D dev->of_node;
>  	sii902x->bridge.timings =3D &default_sii902x_timings;
> -	sii902x->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID;
> +	sii902x->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID |
> +			      DRM_BRIDGE_OP_HDMI;
> +	if (sii902x->bridge.hdmi_audio_max_i2s_playback_channels)
> +		sii902x->bridge.ops |=3D DRM_BRIDGE_OP_HDMI_AUDIO;
>  	sii902x->bridge.type =3D DRM_MODE_CONNECTOR_HDMIA;
> +	sii902x->bridge.vendor =3D "SiI";
> +	sii902x->bridge.product =3D "SiI9022";
> +	sii902x->bridge.max_bpc =3D 8;

[Severity: Medium]
Should sii902x->bridge.supported_hdmi_ver be initialized before
drm_bridge_add()?

Because DRM_BRIDGE_OP_HDMI is set while supported_hdmi_ver remains
HDMI_VERSION_UNKNOWN (0), drm_bridge_add() unconditionally logs a DRM_WARN
("HDMI bridge misses supported HDMI version") on every probe, and
drmm_connector_hdmi_init() leaves connector->hdmi.max_tmds_char_rate at 0.

> +	sii902x->bridge.supported_formats =3D BIT(HDMI_COLORSPACE_RGB);

[Severity: Low]
Should bridge.supported_formats use BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444)
instead of BIT(HDMI_COLORSPACE_RGB)?

struct drm_bridge.supported_formats is a bitmask of enum
drm_output_color_format.  Both RGB constants currently evaluate to 0, but
other enumerators in the two enums do not share bit positions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071555.3538=
537-1-sen@ti.com?part=3D6
