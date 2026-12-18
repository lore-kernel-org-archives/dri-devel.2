Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26628606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWsb/Wja
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B53A1127EA;
	Fri, 18 Dec 2026 09:45:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 302421127EA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:45:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5A8D061885
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:45:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02A181F000D9;
 Fri, 18 Dec 2026 09:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797587153;
 bh=exM4eAVZBue4ZN3sEIO9QHIMR2pvyJ33ziPACZ6Skqg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AWsb/WjaUwbrPuxniXVuEWUQCS5rEKFei2WqJR3z+gr89PCNuUGUt24sfqghd2pIl
 Z73AEaPgzYQAgGImyfwM3OgVEehpo9yKQiN3DhqfCp4gypGd3Ri3ayL48s1vHmKI/q
 T1uM97rPSZbImfQD29XbxTiNN9ja6fc7Arb9h9AZVNioSFBYq5r/rI+7Uy1mHt2J2t
 M1ByrMQeJDQQSQNb928jNOoGAdM5O5AEM5aiUXZDp4BMRuRSqxuAIVNVLsvbTZS7m0
 4ose5/hUm1HE+3slzf/jo6P5Fa08g+ukpvYPLKYB8LsfXCPi9FA1aW56OnH0G4/sPi
 J4RvTJDIEfA9w==
Message-ID: <sashiko-outbox-277225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 27/29] drm/panel: Implement state readout support
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-27-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-27-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:45:52 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/panel: missing atomic_sro_install_state leaves panel state
  desynchronized
- [Medium] drm/panel: panel_bridge_attach() advertises readout without
  encoder support
- [Low] drm/panel: stale DRM_BRIDGE_OP_CONNECTOR_HW_READOUT persists in
  bridge->ops
--

commit e6b97bb7fa8b174e3bf15d622d46c16aaa863089
Author: Maxime Ripard <mripard@kernel.org>

drm/panel: Implement state readout support

This commit adds atomic state readout callbacks to panel_bridge_bridge_funcs
and sets DRM_BRIDGE_OP_CONNECTOR_HW_READOUT in panel_bridge_attach() when no
earlier bridge in the chain already provides connector readout.

> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index 26d9378563f5c..3d5e24e90aedf 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c

[ ... ]

> @@ -76,8 +79,31 @@ static int panel_bridge_attach(struct drm_bridge *brid=
ge,
>  {
>  	struct drm_panel *panel =3D drm_bridge_to_panel(bridge);
>  	struct drm_connector *connector =3D &panel->connector;
> +	bool upstream_readout =3D false;
>  	int ret;
> =20
> +	/*
> +	 * drm_bridge_connector_init() picks the connector readout
> +	 * provider from the last bridge of the chain carrying
> +	 * DRM_BRIDGE_OP_CONNECTOR_HW_READOUT. Only provide the
> +	 * fallback readout of a panel bridge when no bridge earlier
> +	 * in the chain provides one, as those know the actual link
> +	 * state while a panel bridge can only assume the panel is
> +	 * enabled.
> +	 */
> +	drm_for_each_bridge_in_chain(encoder, iter) {
> +		if (iter =3D=3D bridge)
> +			break;
> +
> +		if (iter->ops & DRM_BRIDGE_OP_CONNECTOR_HW_READOUT) {
> +			upstream_readout =3D true;
> +			break;
> +		}
> +	}
> +
> +	if (!upstream_readout)
> +		bridge->ops |=3D DRM_BRIDGE_OP_CONNECTOR_HW_READOUT;

[Severity: Medium]
Should panel_bridge_attach() also check encoder->funcs and
encoder->funcs->atomic_sro_get_current_crtc before setting
DRM_BRIDGE_OP_CONNECTOR_HW_READOUT?

Setting this flag makes drm_bridge_connector_init() install a non-NULL
atomic_sro_readout_state, bypassing both drm_atomic_sro_can_readout() and
the DRM_ATOMIC_SRO_SKIP_MISSING_READOUT fallback.  If the encoder lacks
atomic_sro_get_current_crtc, readout then aborts with -ENODEV.

[Severity: Low]
Can a stale DRM_BRIDGE_OP_CONNECTOR_HW_READOUT flag persist on
panel->bridge.ops across attach failures or detach/re-attach cycles?

Nothing clears the flag when upstream_readout is true, on error paths in
panel_bridge_attach(), or in panel_bridge_detach().  If the panel is later
re-attached behind an upstream readout bridge, drm_bridge_connector_init()
picks the last bridge and uses the panel fallback instead.

[ ... ]

> @@ -232,6 +361,9 @@ static const struct drm_bridge_funcs panel_bridge_bri=
dge_funcs =3D {
>  	.atomic_destroy_state =3D drm_atomic_helper_bridge_destroy_state,
>  	.atomic_get_input_bus_fmts =3D drm_atomic_helper_bridge_propagate_bus_f=
mt,
>  	.debugfs_init =3D panel_bridge_debugfs_init,
> +	.atomic_sro_readout_state =3D panel_bridge_readout_state,
> +	.atomic_sro_compare_state =3D drm_atomic_helper_bridge_compare_state,
> +	.atomic_sro_connector_readout =3D panel_bridge_connector_readout,
>  };

[Severity: High]
Does leaving atomic_sro_install_state unset leave drm_panel out of sync
with KMS after an active boot-time readout?

When firmware leaves a panel pipeline active at boot,
drm_bridge_atomic_install_priv_state() returns early without installing
panel state, so panel->prepared and panel->enabled stay false even though
KMS treats the pipeline as active.

On the first disable (such as DPMS off or a modeset), drm_panel_disable()
and drm_panel_unprepare() warn and return early, skipping
backlight_disable(), panel->funcs->disable()/unprepare(), and panel
follower notifications.

Panel drivers also never acquire their regulators, clocks, or runtime PM
references during takeover, so late_initcall cleanup can cut boot-on
supplies while the panel is active (and drivers like panel-simple and
panel-lvds already drive enable_gpio low during probe before readout).

Simply marking panel->prepared and panel->enabled true without a
panel-driver takeover hook would instead unbalance regulator or runtime PM
teardown on the next unprepare.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D27
