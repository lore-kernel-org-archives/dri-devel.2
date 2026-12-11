Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1FD606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYlxl8Ml
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B49DC10EE8D;
	Fri, 11 Dec 2026 19:06:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2660B10E908
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:06:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7097761F1D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:06:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155041F01562;
 Fri, 11 Dec 2026 19:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797015981;
 bh=O8qwuHejF0d8c2vhjDFTBhhuqeU5sn6QCYkE2HxjAAg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jYlxl8MltPm+ZM6Kb9CWNXLlDSnD9vZdeXGxLZA3aol/Lc+BKp/djOz5Ivi7rdw/x
 U50cbPIy0AiTpbG6uF0y51LatnyOjiLTfxE8gU8UJi0X6kbOrPynqY1LX7MWHRu29n
 96bXwAksR9L2C7zbpMGj+6ontC3fb1AAfHoS0IIVIkDYA5IDD2QOq1gqAeAM96H40O
 VFbJ07pdscJSfGej/Z4V2S6VEFLi0q8DdLpMzK6UMs2eWl/PVUDCIqxkmyMq8d0WXj
 iB9WbKsWsu0DJdlef8yG3GwS4B5u45rtbQ7rSI9XqCT0pqTA206ga7JQXUOcUE8CuK
 IFV7+NxCNklOA==
Message-ID: <sashiko-outbox-264366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 16/30] drm/bridge: display-connector: Implement
 readout support
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-16-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-16-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:06:20 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: display-connector readout ignores prev_bridge
  output format
- [Medium] drm/bridge: display-connector readout copies input flags from
  prev_bridge
--

commit 2f84f2b848e670f2f4ff43ef0e8ec32db0c5128e
Author: Maxime Ripard <mripard@kernel.org>

drm/bridge: display-connector: Implement readout support

This commit implements atomic state readout support for the
display-connector bridge by adding display_connector_readout_state() and
wiring up drm_atomic_helper_bridge_compare_state().

> diff --git a/drivers/gpu/drm/bridge/display-connector.c b/drivers/gpu/drm=
/bridge/display-connector.c
> index eb3412ec30a07..3bf2103f98d56 100644
> --- a/drivers/gpu/drm/bridge/display-connector.c
> +++ b/drivers/gpu/drm/bridge/display-connector.c

[ ... ]

> @@ -213,6 +216,76 @@ static u32 *display_connector_get_input_bus_fmts(str=
uct drm_bridge *bridge,

[ ... ]

> +static int
> +display_connector_readout_state(struct drm_bridge *bridge,
> +				struct drm_atomic_sro_state *state,
> +				struct drm_bridge_state *bridge_state,
> +				struct drm_crtc_state *crtc_state,
> +				struct drm_connector_state *conn_state)
> +{
> +	struct drm_display_info *di =3D &conn_state->connector->display_info;
> +	struct drm_bridge *prev_bridge __free(drm_bridge_put) =3D
> +		drm_bridge_get_prev_bridge(bridge);

[ ... ]

> +	if (prev_bridge && prev_bridge->funcs->atomic_sro_readout_state) {
> +		struct drm_private_state *prev_priv_state =3D
> +			drm_atomic_sro_get_private_obj_state(state,
> +							     &prev_bridge->base);
> +
> +		if (prev_priv_state) {
> +			struct drm_bridge_state *prev_bridge_state =3D
> +				drm_priv_to_bridge_state(prev_priv_state);
> +
> +			bridge_state->input_bus_cfg.format =3D
> +				prev_bridge_state->output_bus_cfg.format;
> +			bridge_state->input_bus_cfg.flags =3D
> +				prev_bridge_state->output_bus_cfg.flags;
> +			goto out_input;
> +		}
> +	}

[Severity: Medium]
Should bridge_state->input_bus_cfg.flags be set to di->bus_flags here
instead of copying prev_bridge_state->output_bus_cfg.flags?

During normal atomic check, drm_atomic_bridge_propagate_bus_flags() sets
both output_bus_cfg.flags and input_bus_cfg.flags of the last bridge to
conn->display_info.bus_flags, and display-connector has no atomic_check
or mode_fixup hook to alter them.

An upstream bridge whose hardware cannot report a flag as unset can
legitimately read out different polarity flags into output_bus_cfg.flags
and mask them in its own atomic_sro_compare_state() callback.

Copying prev_bridge_state->output_bus_cfg.flags leaks that difference
into display-connector, where drm_atomic_helper_bridge_compare_state()
strictly checks input_bus_cfg.flags against di->bus_flags and reports a
false mismatch after blocking atomic commits.

[ ... ]

> +out_input:
> +
> +	if (di->num_bus_formats && di->bus_formats)
> +		bridge_state->output_bus_cfg.format =3D di->bus_formats[0];
> +	else
> +		bridge_state->output_bus_cfg.format =3D MEDIA_BUS_FMT_FIXED;

[Severity: Medium]
Can output_bus_cfg.format mismatch the committed state when prev_bridge
implements atomic_get_output_bus_fmts?

During atomic check, display_connector_get_output_bus_fmts() delegates
to prev_bridge->funcs->atomic_get_output_bus_fmts() whenever prev_bridge
provides it, and select_bus_fmt_recursive() stores that negotiated
format in display-connector's output_bus_cfg.format.

On an HDMI or DP connector paired with a bridge such as dw-hdmi-qp,
di->bus_formats is unset while atomic_get_output_bus_fmts() negotiates a
wire format like MEDIA_BUS_FMT_RGB888_1X24.

Reading out MEDIA_BUS_FMT_FIXED here causes
drm_atomic_helper_bridge_compare_state() to report an
output_bus_cfg.format mismatch after every blocking atomic commit and
leaves boot-time readout with the wrong format.

Note that simply copying prev_bridge_state->output_bus_cfg.format would
still miss bridges that transcode formats or implement
atomic_get_output_bus_fmts without atomic_get_input_bus_fmts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D16
