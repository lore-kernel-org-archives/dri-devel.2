Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742D5606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+2QY8Ui
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB2E310E042;
	Fri, 11 Dec 2026 22:23:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E75010E042
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:23:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 16ABE4243F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7901F01564;
 Fri, 11 Dec 2026 22:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797027782;
 bh=AIemOQ3NvLCKXuy2hg7ao+M9gEvIKVd4kjNK/r8nrzg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c+2QY8UigNHLKeuUX8nzV9aUQ9IRol00gO+1AgX8lPfbMRTLGvFCloetQqAfIsZE3
 TjE03aU/TR/18FetuwPpacVdtcFZb4qUkgD0f+4CnZ3nPTXN7h2mMd5pZTiBpfarXG
 VEi/tI1jvbByrtxv+FMVqlhjcxeUhYW4QlL4pqumfLmCUVFwIedNHyJN5zLs9Tpxl/
 GIuSAY0zAMEIPd4Cjp+0cGO+vsjqzRK+Le6YUDh8q+g44sVC00zCPFEZ5VqNsEGsm6
 Opx6jxebaVUGg6rOOAYSfYY6BRFDK/vD2trXCtR4WT2SNKl7xoh1u7TrSw5kpQsyAY
 SAgZ3GW5OnBAg==
Message-ID: <sashiko-outbox-264669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH HACK v11 30/30] drm/panel: Prepare and enable panels
 read out as active
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-30-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-30-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 22:23:01 +0000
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
- [Medium] drm/panel: panel_bridge_install_state() ignores
  drm_panel_prepare() failure
- [Medium] drm/panel: panel_bridge_install_state() leaks panel state on
  probe failure
--

commit 628b828badda03c0f8bc53f2bf2667ecef09d47b
Author: Maxime Ripard <mripard@kernel.org>

drm/panel: Prepare and enable panels read out as active

This commit implements the atomic_sro_install_state bridge hook for panel
bridges to call drm_panel_prepare() and drm_panel_enable() when a pipeline
is read out as active.

> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index ba5b0b0a8fad2..ad521b6894ca2 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c
> @@ -345,6 +345,28 @@ panel_bridge_connector_readout(struct drm_bridge *br=
idge,
>  	return 0;
>  }
> =20
> +/*
> + * The pipeline was read out as active, so the firmware left the panel
> + * powered up and enabled. Prepare and enable it so that the panel
> + * driver acquires its resources and its state matches the hardware,
> + * since the next commit won't do it if it doesn't need a modeset, and
> + * the next disable of the pipeline will release them.
> + */
> +static void
> +panel_bridge_install_state(struct drm_bridge *bridge,
> +			   struct drm_bridge_state *bridge_state,
> +			   struct drm_crtc_state *crtc_state,
> +			   struct drm_connector_state *conn_state)
> +{
> +	struct drm_panel *panel =3D drm_bridge_to_panel(bridge);
> +
> +	if (!panel->prepared)
> +		drm_panel_prepare(panel);
> +
> +	if (!panel->enabled)
> +		drm_panel_enable(panel);
> +}

[Severity: Medium]
Can drm_panel_enable() be called here on a panel that failed to prepare?

drm_panel_prepare() leaves panel->prepared false when panel->funcs->prepare=
()
fails, such as a regulator_enable() failure in panel_lvds_prepare().
drm_panel_enable() does not check panel->prepared, so it still enables the
backlight and sets panel->enabled on an unprepared panel.

Guarding the enable call with if (panel->prepared && !panel->enabled) would
avoid enabling an unprepared panel.

[Severity: Medium]
Does this leak panel resources if display controller probe fails after
drm_mode_config_create_initial_state() succeeds?

In tidss_probe(), a failure in drm_dev_register() after initial state
creation unwinds without calling drm_atomic_helper_shutdown().  The managed
cleanup runs drm_mode_config_cleanup() -> panel_bridge_detach(), which does
not disable or unprepare the panel.

Because the drm_panel device outlives the failed display controller probe,
it is left permanently prepared and enabled with leaked regulator, runtime
PM, and backlight resources.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D30
