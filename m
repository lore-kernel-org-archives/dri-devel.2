Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE3360A380E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FakabKAZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDB5A10EF19;
	Fri, 11 Dec 2026 21:37:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B83610EA61
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 32A366021F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBB861F01562;
 Fri, 11 Dec 2026 21:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797025022;
 bh=vNcnOjTEX0/76gKAZVtZAx7qRYC8FXGuel/0fn+dzgE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FakabKAZfZuTFdA3vw8RHQxvm3SfqWT6u/dtcvuVKoISy6vyjS0Di+l7Lw48Ff5s4
 4+BSZEFK285kF7jbhyTJhSSi+dn2dy3mTofKC2YA1bk+Z7iN2MFwlPbol57nw0cwiG
 yfQ2wn1Q23Jsth4V2gUo0Idr2T6aqbfu3b6AiZow/f2KRTQ9uqPm3g8TMea8JJj4+F
 MyGaumHTv3/Wj2b31nrdoSAwNqBiG08Qafn24B1SI6DKtlTBZxWgSGARgt4bdaaBaa
 qpaETxKqZsBXTmDasxkLGO1onS2gpUhMI5d+oiQIDQD56DwvvEnUxekbhY2ZuQ08B2
 actdYLjEGEV1g==
Message-ID: <sashiko-outbox-264648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 26/30] drm/bridge: sii902x: Implement hw state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-26-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-26-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:37:02 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/bridge: sii902x: unconditional reset in sii902x_init()
  wipes hw state
- [Medium] drm/bridge: sii902x: bind connector to inactive CRTC in
  connector readout
- [Medium] drm/bridge: sii902x: readout ignores SII902X_PWR_STATE_CTRL
  power state
- [Medium] drm/bridge: sii902x: sii902x_bridge_readout_state() skips
  0x08/0x09 reads
--

commit 5519da03987b8736ea3e3b8a4fadac363427ff14
Author: Maxime Ripard <mripard@kernel.org>

drm/bridge: sii902x: Implement hw state readout

This commit implements atomic hardware state readout for the sii902x bridge
driver by adding bridge and connector readout callbacks and setting
DRM_BRIDGE_OP_CONNECTOR_HW_READOUT.

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index 0f7cdf0ea1484..4d68af20d90f9 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

> @@ -537,6 +539,128 @@ sii902x_bridge_mode_valid(struct drm_bridge *bridge,
>  	return MODE_OK;
>  }
> =20
> +static int
> +sii902x_bridge_connector_readout(struct drm_bridge *bridge,
> +				 struct drm_atomic_sro_state *state,
> +				 struct drm_connector_state *conn_state)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +	struct drm_connector *connector =3D conn_state->connector;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_encoder *encoder;
> +	struct drm_crtc *crtc;
> +	int ret;
> +
> +	mutex_lock(&sii902x->mutex);
> +
> +	ret =3D regmap_test_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA, SII902=
X_SYS_CTRL_PWR_DWN);
> +	/* I2C error */
> +	if (ret < 0)
> +		goto err_mutex_unlock;
> +	/* Device is powered down, nothing to read out */
> +	if (ret)
> +		goto out;

[Severity: Medium]
Should this also check SII902X_PWR_STATE_CTRL in both
sii902x_bridge_connector_readout() and sii902x_bridge_readout_state()?

sii902x_bridge_atomic_enable() sets SII902X_PWR_STATE_CTRL to
SII902X_AVI_POWER_STATE_D(0) alongside clearing SII902X_SYS_CTRL_PWR_DWN.

If firmware leaves the transmitter in D2/D3 standby with
SII902X_SYS_CTRL_PWR_DWN clear, readout treats the bridge as active.  A
matching fastboot commit then skips sii902x_bridge_atomic_enable() and
leaves the HDMI output powered down.

[ ... ]

> +	crtc_state =3D drm_atomic_sro_get_crtc_state(state, crtc);
> +	if (!crtc_state) {
> +		ret =3D -ENODEV;
> +		goto err_mutex_unlock;
> +	}
> +
> +	crtc_state->encoder_mask |=3D drm_encoder_mask(encoder);
> +	crtc_state->connector_mask |=3D drm_connector_mask(connector);
> +
> +	/*
> +	 * drm_atomic_set_crtc_for_connector() takes a connector reference
> +	 * when setting the crtc pointer, which is later released by
> +	 * __drm_atomic_helper_connector_destroy_state(). SRO readout
> +	 * bypasses that path, so take the reference explicitly.
> +	 */
> +	drm_connector_get(connector);
> +	conn_state->crtc =3D crtc;
> +	conn_state->best_encoder =3D encoder;

[Severity: Medium]
Can this bind the connector to an inactive CRTC?

Encoders such as tidss_encoder_get_current_crtc() return the statically
wired CRTC even when it is disabled in hardware.

If SII902X_SYS_CTRL_PWR_DWN is clear while crtc_state->active is false,
setting connector_mask and conn_state->crtc installs a disabled CRTC with
an attached connector.  drm_atomic_helper_check_modeset() then rejects
subsequent commits touching that CRTC with -EINVAL.

[ ... ]

> +static int sii902x_bridge_readout_state(struct drm_bridge *bridge,
> +					struct drm_atomic_sro_state *state,
> +					struct drm_bridge_state *bridge_state,
> +					struct drm_crtc_state *crtc_state,
> +					struct drm_connector_state *conn_state)
> +{

[ ... ]

> +	bridge_state->input_bus_cfg.format =3D input_format;
> +	bridge_state->input_bus_cfg.flags =3D bridge->timings->input_bus_flags;

[Severity: Medium]
Should sii902x_bridge_readout_state() read SII902X_TPI_PIXEL_REPETITION
and SII902X_TPI_AVI_IN_FORMAT instead of assuming RGB and falling-edge
sampling?

sii902x_bridge_mode_set() programs pixel clock edge, bus width mode, clock
ratio, pixel repetition, and input colorspace into those registers.

If firmware left the bridge active with an unsupported setup such as
rising-edge sampling or YUV input, readout silently reports RGB and
DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE instead of returning a negative error
to fall back to regular initialization.

[ ... ]

> @@ -1147,7 +1274,8 @@ static int sii902x_init(struct sii902x *sii902x)
> =20
>  	sii902x->bridge.of_node =3D dev->of_node;
>  	sii902x->bridge.timings =3D &default_sii902x_timings;
> -	sii902x->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID;
> +	sii902x->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID |
> +			      DRM_BRIDGE_OP_CONNECTOR_HW_READOUT;

[Severity: Medium]
Does the unconditional sii902x_reset() at the start of sii902x_init() wipe
hardware state before readout runs?

On boards defining reset-gpios in Device Tree (such as
stm32mp15xx-dkx.dtsi), sii902x_reset() pulses the reset line during probe,
blanking any firmware display and restoring power-down defaults with
SII902X_SYS_CTRL_PWR_DWN set.

sii902x_bridge_connector_readout() then exits early without linking the
connector, leaving an enabled upstream CRTC with zero connectors that
drm_atomic_helper_check_modeset() rejects with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D26
