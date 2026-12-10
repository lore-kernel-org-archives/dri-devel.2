Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B1B606A335
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXa8IAXM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13471112B87;
	Thu, 10 Dec 2026 14:39:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0623112B2B
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:39:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 34D83411F2;
 Thu, 10 Dec 2026 14:39:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055451F0092B;
 Thu, 10 Dec 2026 14:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796913566;
 bh=BvNWJBgjhTbqQ62RNv0CiergDVeJPYlLXRZiBrj75OU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GXa8IAXMuGdgBTYkYKQ7t+kCcHChxlNtl8jUXOs3X2BeRlEt+5jCQoBryBTr5h+Ng
 Qe7Z/zpZ5SG4SkK9g86OQ1CUMz/ZU3XyvmYv+fmkecnb5AoiprFsu1ZJEml6bcBZTb
 c1W2eSCgPqGkLmVIhIpf2z/HBYuATS/QAPbgJweSodcGtdmNdl9Vs7tnxSnAD5yZx6
 WmAc1SRnl0QFDfo29afOlQEXr9EKx5nHLQLa+I5+T9DNjQ4Q2QuvWmaPm4lHqvVYM9
 ZTyvkByIXC/+G8W4mUPyKF76hEX2sk8hdHwiu4vmmuPdwLdr7UeYd0RL3lHtUaBMfG
 AQHf//NolFN4A==
Message-ID: <sashiko-outbox-261324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panel: Create connector state in
 panel_bridge_attach() when missing
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261210142645.374219-1-m.szyprowski@samsung.com>
References: <CGME20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4@eucas1p1.samsung.com>
 <20261210142645.374219-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:39:24 +0000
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
- [Medium] drm/panel: unlocked race on connector->state in
  panel_bridge_attach()
--

commit 70e32b696232296e216fc982c268d97135050077
Author: Marek Szyprowski <m.szyprowski@samsung.com>

drm/panel: Create connector state in panel_bridge_attach() when missing

This commit moves the connector state creation in panel_bridge_attach()
outside the bridge->dev->registered check so that connector->state is
allocated whenever it is NULL, while keeping drm_connector_register()
conditional on bridge->dev->registered.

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
Can this unlocked check and assignment on connector->state race with
drm_mode_config_create_initial_state()?

drm_connector_init() already adds the connector to connector_list while
connector->state is NULL.  Now that atomic_create_state() runs before
bridge->dev->registered is set, it can race with the DRM bind path
(such as exynos_drm_bind()):

CPU0                                  CPU1
exynos_drm_bind()                     panel probe -> panel_bridge_attach()
                                        drm_connector_init()
                                          drm_connector_add()
  drm_mode_config_create_initial_state()
    drm_for_each_connector_iter()
      if (connector->state) // NULL
                                        if (!connector->state) // NULL
      atomic_create_state()
      connector->state =3D state0
                                        atomic_create_state()
                                        connector->state =3D state1
                                          <-- data race / leaks state0

Neither path holds a lock protecting connector->state, so both can
allocate a struct drm_connector_state and leak one of them.  If CPU0
registers the device and starts an atomic commit before CPU1 stores
state1, CPU1 also overwrites an active connector state.

A concurrent drm_mode_config_reset() hits a similar unlocked race in
drm_mode_config_connector_reset_with_create_state(), risking a state
leak or double free.

Using drm_connector_dynamic_init() to initialize the connector and its
state privately before publishing it with
drm_connector_dynamic_register() would avoid exposing the connector on
connector_list while connector->state is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210142645.3742=
19-1-m.szyprowski@samsung.com?part=3D1
