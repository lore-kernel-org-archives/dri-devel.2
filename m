Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25026606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcXbm9Rq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C03411266B;
	Fri, 18 Dec 2026 09:45:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8D8C11266B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:44:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5CE9A41247
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:44:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6011F000D9;
 Fri, 18 Dec 2026 09:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797587094;
 bh=5NBlc71aNTG0iWVS9uo2pRnF76Ye6aiWDHa/jDpIkNA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZcXbm9RqPDL5nS4FjON8Ew/GESMWbX3T3I9HOTb/CzVpcmoA5NahRXPpeUS8tyYJk
 b9VCvM13iY+6Hcez/oAcWAbWNknloaEbbWLiBWvmiI29+Ub6vTfjuEgqHSW3Sw0+ij
 y37JwHk/Qitauj4P1ZKkDKbEZ48lMPAKz6DqZK/u3mHpDgijZnJhNfDhr5hz8Wu8eO
 G/A2RDexh8NN26a/jxtuW6OrIrO5b39WFixIuE00svZ4xCbyPmodZUBBPiSe6hUQqI
 Oznwbc63LVtsy4O88B5VH+H2pRzXjEjXYVTiWhMvlx/ef5wtzKHqP77OM74e1xlHsB
 RA5C3qCiUGQug==
Message-ID: <sashiko-outbox-277224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 26/29] drm/bridge: sii902x: Implement hw state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-26-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-26-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:44:53 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/bridge: sii902x: unconditional sii902x_reset() wipes hw
  state before SRO
- [Medium] drm/bridge: sii902x: output_bus_cfg.format readout mismatches
  negotiation
- [Medium] drm/bridge: sii902x: SRO readout ignores
  SII902X_PWR_STATE_CTRL state
- [Medium] drm/bridge: sii902x: sii902x_bridge_readout_state() skips
  0x08/0x09 reads
--

commit 4ff791c5aa86b3b5c34e8926888bcae353099845
Author: Maxime Ripard <mripard@kernel.org>

drm/bridge: sii902x: Implement hw state readout

This commit implements hardware state readout callbacks for the sii902x
HDMI bridge and advertises DRM_BRIDGE_OP_CONNECTOR_HW_READOUT.

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index 6eaf70aeb0e37..ed3c5749f195e 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

> @@ -537,6 +539,133 @@ sii902x_bridge_mode_valid(struct drm_bridge *bridge,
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
Should this also verify that SII902X_PWR_STATE_CTRL is in
SII902X_AVI_POWER_STATE_D(0)?  sii902x_bridge_readout_state() has the
same check.

sii902x_bridge_atomic_enable() sets SII902X_PWR_STATE_CTRL to D0 in
addition to clearing SII902X_SYS_CTRL_PWR_DWN.  After power-on reset or
firmware standby, SII902X_SYS_CTRL_PWR_DWN can be clear while the chip is
still in D2/D3.

Reporting the bridge as active in that state fails
drm_atomic_helper_sro_check_state() with -EINVAL when the CRTC is
disabled, or leaves the display blank if fastboot skips
sii902x_bridge_atomic_enable().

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
Should this read SII902X_TPI_PIXEL_REPETITION and
SII902X_TPI_AVI_IN_FORMAT instead of filling input_bus_cfg statically?

sii902x_bridge_mode_set() programs those registers for the clock ratio,
pixel repetition, bus width, clock edge, and input colorspace.

Without reading them back, an unsupported firmware configuration (such as
rising-edge sampling or a non-RGB colorspace) is accepted instead of
returning a negative error to trigger a clean modeset, and post-commit
comparison cannot detect mismatches in those registers.

> +
> +	/* The sii902x is a passthrough transmitter, output format equals input=
. */
> +	bridge_state->output_bus_cfg.format =3D input_format;

[Severity: Medium]
Can output_bus_cfg.format differ from input_format when sii902x is the
last bridge in the chain?

sii902x_bridge_funcs does not implement atomic_get_output_bus_fmts, so
when port@1 is omitted, drm_atomic_bridge_chain_select_bus_fmts() selects
conn->display_info.bus_formats[0] or MEDIA_BUS_FMT_FIXED instead of
input_format.

On an HDMI connector with display_info.num_bus_formats =3D=3D 0, the
committed output_bus_cfg.format is MEDIA_BUS_FMT_FIXED while readout
reports input_format, causing drm_atomic_helper_bridge_compare_state() to
report a mismatch on every blocking commit.

[ ... ]

> @@ -1141,7 +1273,8 @@ static int sii902x_init(struct sii902x *sii902x)
> =20
>  	sii902x->bridge.of_node =3D dev->of_node;
>  	sii902x->bridge.timings =3D &default_sii902x_timings;
> -	sii902x->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID;
> +	sii902x->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID |
> +			      DRM_BRIDGE_OP_CONNECTOR_HW_READOUT;
>  	sii902x->bridge.type =3D DRM_MODE_CONNECTOR_HDMIA;

[Severity: Medium]
Does sii902x_reset() at the start of sii902x_init() wipe the hardware
state before readout can run?

On any board with reset-gpios in DT (such as stm32mp15xx-dkx.dtsi),
sii902x_reset() pulses reset_gpio for 150-200 us during I2C probe, before
the display controller attaches the bridge and runs
drm_mode_config_create_initial_state().

That blanks any firmware-initialized HDMI output and resets the
transmitter registers to power-on defaults, defeating flicker-free
takeover and causing drm_atomic_helper_sro_check_state() to fail with
-EINVAL if the upstream CRTC remained active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D26
