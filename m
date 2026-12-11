Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCAF606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ0Qnism
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 942BD10E35C;
	Fri, 11 Dec 2026 21:52:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5917310E35C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:52:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 82A3A60008
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:52:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25CAE1F01562;
 Fri, 11 Dec 2026 21:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797025928;
 bh=YlWHWKOV11qibOQj6UG0hUs3lhOH2c+cbZQkTTDGfkg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cQ0QnismAGr5tmTv5iMq5f9DXYQ3sZEPxhTcmOJrcI4fBwDReoIG8eEtJBDdZ6Zbe
 DGvBHN9l+2vgogUNNfFr7x7WxIBUvQQBsXaLB0VhXNROn00H8MeJTOff88LsXcsbS6
 pUF1en6Y1E4k83jjcpTQsxlvxdkgaLSbGwHdzDAOaWKDAqijHXw31/zrXenWEN3UgU
 FMINjxhuZjbM2CpSu3sk1FgMcWEb2fJMwTqTlcPC9BITO8XuJQrsYdEM9ww0Qoowk0
 /HgLpHIfONV87zvtXsPH5XkCSApYxrltphYlnmn0ueR2cDBTUvjqj8MzHv80pbQck1
 SeTJJDw7ThJEA==
Message-ID: <sashiko-outbox-264653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 27/30] drm/panel: Implement state readout support
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-27-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-27-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:52:07 +0000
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
- [High] drm/panel: missing atomic_sro_install_state leaves panel state
  desynchronized
- [Low] drm/panel: stale DRM_BRIDGE_OP_CONNECTOR_HW_READOUT persists in
  bridge->ops
--

commit 3a499327987ddeb54e8f2aa6c650d846de5ad42c
Author: Maxime Ripard <mripard@kernel.org>

drm/panel: Implement state readout support

This commit implements atomic state readout hooks for the panel bridge,
reconstructing the negotiated bus format and flags from connector
display_info and reporting the connector as bound to its encoder's active
CRTC when no upstream bridge provides connector readout.

> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index 26d9378563f5c..ba5b0b0a8fad2 100644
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
> +
>  	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)
>  		return 0;

[Severity: Low]
Can this leave a stale DRM_BRIDGE_OP_CONNECTOR_HW_READOUT flag in
bridge->ops?

panel->bridge persists across attach failures and detach/re-attach cycles,
and nothing clears the bit when upstream_readout is true, on error returns
in panel_bridge_attach(), or in panel_bridge_detach().

If the panel is later re-attached behind an upstream bridge that provides
connector readout, drm_bridge_connector_init() picks the last bridge with
that flag and overrides the upstream bridge's hardware readout.

[ ... ]

> @@ -232,6 +358,9 @@ static const struct drm_bridge_funcs panel_bridge_bri=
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
Does leaving atomic_sro_install_state NULL here leave panel->prepared and
panel->enabled out of sync with an active readout state?

When firmware leaves a panel pipeline active at boot on a driver such as
tidss, drm_bridge_atomic_install_priv_state() returns early without taking
over the panel.  Panel supplies and backlight are not acquired, and drivers
like panel-simple and panel-lvds also drive enable or reset pins at probe.

On the first subsequent disable, drm_panel_disable() and
drm_panel_unprepare() see !panel->enabled and !panel->prepared, emit
warnings, and return early without disabling the panel, backlight, or
panel followers.

Commit "drm/panel: Prepare and enable panels read out as active" later adds
an atomic_sro_install_state hook calling drm_panel_prepare() and
drm_panel_enable(), but it sits after non-mergeable patches and re-runs
full power-up sequences instead of taking over an already-running panel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D27
