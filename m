Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF88606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/8InNbz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17CBB112B71;
	Thu, 10 Dec 2026 14:34:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3AD3112B5D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:34:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8EC58406E7;
 Thu, 10 Dec 2026 14:34:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612291F00A06;
 Thu, 10 Dec 2026 14:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796913256;
 bh=MpDdIRXSlA/uxjf1I/YwgmCAWdkZ4HqRuZYkAN5EmNk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=n/8InNbz+uC1RJ+RMk2KRUCU/Vr8eAIV6YAfrD69RvvFA652twxYRb3t/2K3gPRaP
 osEDcNvTNDykXdKpepbJonXt/LoMw4EKsoxoSTNMUbwhzzntbGNFrWNqzokpi1a0nk
 QpAvC7uIxHmPcrRKp6qX8whbmhaLUuBPIRYKtjojK+jLRHt7ZrelyHL3zKWNvGZTie
 gndRdGnjk7O43wJR7c9jFaXv5ArIRAbVabtvx4qX5HWKT5Xh7Qqai/xr4f1ohQmXhN
 5uUgnNwOTXWMO5mwB1bU0yVls9Ggz6PX/kHF7udUQtPbUX5iD7AVWQd0z1M2ibCJ/p
 o1w64wcESxX0Q==
Message-ID: <sashiko-outbox-261302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: (no subject)
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261210142040.374057-1-m.szyprowski@samsung.com>
References: <CGME20261210142049eucas1p2351baaf4a698b663268f40e0c3d40a26@eucas1p2.samsung.com>
 <20261210142040.374057-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:34:16 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: unlocked connector->state race in
  panel_bridge_attach()
--

commit 0b3ed36f7635af936e39d045cd0444a6b2e3d9fe
Author: Marek Szyprowski <m.szyprowski@samsung.com>

drm/panel: Create connector state in panel_bridge_attach() when missing

This commit moves connector state creation in panel_bridge_attach()
outside the bridge->dev->registered check so a state is allocated whenever
connector->state is NULL, while keeping drm_connector_register() gated on
device registration.

> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index 26d9378563f5c..219cb75bb4818 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c
> @@ -96,22 +96,26 @@ static int panel_bridge_attach(struct drm_bridge *bri=
dge,
> =20
>  	drm_connector_attach_encoder(connector, encoder);
> =20
> -	if (bridge->dev->registered) {
> -		if (connector->funcs->atomic_create_state) {
> -			struct drm_connector_state *conn_state;
> -
> -			conn_state =3D connector->funcs->atomic_create_state(connector);
> -			if (IS_ERR(conn_state)) {
> -				drm_connector_cleanup(connector);
> -				return PTR_ERR(conn_state);
> -			}
> +	/*
> +	 * The attach can happen after drm_mode_config_create_initial_state()
> +	 * ran but before the device is registered, so always make sure the
> +	 * connector has a state, not only when the device is registered.
> +	 */
> +	if (!connector->state && connector->funcs->atomic_create_state) {
> +		struct drm_connector_state *conn_state;
> =20
> -			connector->state =3D conn_state;
> +		conn_state =3D connector->funcs->atomic_create_state(connector);
> +		if (IS_ERR(conn_state)) {
> +			drm_connector_cleanup(connector);
> +			return PTR_ERR(conn_state);
>  		}
> =20
> -		drm_connector_register(connector);
> +		connector->state =3D conn_state;
>  	}

[Severity: Medium]
Can this unlocked check-and-set on connector->state race with
drm_mode_config_create_initial_state() and leak or clobber the state?

Earlier in panel_bridge_attach(), drm_connector_init() adds the connector
to mode_config.connector_list while connector->state is still NULL.
Because neither path holds mode_config.connection_mutex around
connector->state, a concurrent exynos_drm_bind() can interleave:

CPU0 (panel probe)                  CPU1 (exynos_drm_bind)
panel_bridge_attach()
  drm_connector_init()
    drm_connector_add()
  if (!connector->state)
                                    drm_mode_config_create_initial_state()
                                      if (!connector->state)
                                        connector->state =3D state1
  connector->state =3D state0  <-- overwrites and leaks state1

If CPU0 is preempted across drm_dev_register() and an atomic commit, the
late store clobbers the active state or hits WARN_ON() in
drm_atomic_helper_swap_state().  A concurrent drm_mode_config_reset() can
similarly race on atomic_destroy_state().

Using drm_connector_dynamic_init() and drm_connector_dynamic_register() to
keep the connector off connector_list until connector->state is set would
avoid exposing a half-initialized connector.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210142040.3740=
57-1-m.szyprowski@samsung.com?part=3D1
