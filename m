Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E037606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OORdNwZ6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAF2F10E6EB;
	Mon, 14 Dec 2026 13:54:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 595A410E6EB
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:54:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 83E916216A;
 Mon, 14 Dec 2026 13:54:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36001F01565;
 Mon, 14 Dec 2026 13:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797256440;
 bh=wBCYEUFJAMrqlhlXyH0KDGgbIai5Wp908Ev9LnnTi+E=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=OORdNwZ6EkTFwzGwODul+5c0/VP+UuNUO93sMBVBNxuYWfr1ZL2TM/QKddmx4jvDR
 duoiSe2u8gSrJGUcczgk31srWuStlZJ5yAo4UA26JMlNnynFMmJv53Kzb0b0PSuxhG
 kwaMN8MmH4OJdEhhTCsAC+Zzj5VOGOpxufmCLQI5csbbmxnJMMLx+z5uF4tSfNKQnz
 61GSN+Kv1zbZNpGLEXwoOl0cbCOZoXcZlryNDBqEDIsjvbSBm9+QTWGVEEqUYN3Ml1
 g9u/poee1DL0yOXpVpj/DdtQpaELrZWi/88J8nf8TJCKChoqVm8tKCUAEdTA4IHLX7
 IrfGRA3MzDwEQ==
Date: Mon, 14 Dec 2026 14:53:56 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/panel: Create connector state in
 panel_bridge_attach() when missing
Message-ID: <ax_zOgxXKQbFDkx4@houat>
References: <CGME20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4@eucas1p1.samsung.com>
 <20261210142645.374219-1-m.szyprowski@samsung.com>
 <axq-LARQE7pal48N@houat>
 <e3260ebe-e469-4aab-b003-c4a858762d26@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="janld2ulb35se4iv"
Content-Disposition: inline
In-Reply-To: <e3260ebe-e469-4aab-b003-c4a858762d26@samsung.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--janld2ulb35se4iv
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/panel: Create connector state in
 panel_bridge_attach() when missing
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 04:55:32PM +0100, Marek Szyprowski wrote:
> On 10.12.2026 16:00, Maxime Ripard wrote:
> > On Thu, Dec 10, 2026 at 03:26:44PM +0100, Marek Szyprowski wrote:
> >> panel_bridge_attach() only initialized the connector state when the DRM
> >> device was already registered, relying on the driver's initial state
> >> setup (drm_mode_config_reset() or drm_mode_config_create_initial_state=
())
> >> to do it otherwise. That is not enough if the attach, which is called =
=66rom
> >> the panel driver's probe, runs after the initial state was created but
> >> before drm_dev_register() has set the registered flag. The connector t=
hen
> >> has no state at all.
> >>
> >> This race happens rarely on Exynos4412 based Trats2 board. The connect=
or
> >> state stays NULL, which triggers a WARN in
> >> drm_atomic_helper_connector_duplicate_state() from fbcon, and later
> >> makes userspace (i.e. modetest) crash the kernel with a NULL pointer
> >> dereference in drm_atomic_connector_get_property(). Adding a delay
> >> between the initial state creation and drm_dev_register() makes it
> >> reproducible on every boot.
> > That sounds like we should address the source of this instability then.
> > If the state was never created then we would have a 100% crash case but
> > the race you're describing suggests that there's another issue going
> > on.
> >
> > I also think, and this might or might not be related to your issue, that
> > we should call private_obj_init before running the attach so that
> > bridges are always attached with a state.
>
> The state isn't never created, only in one of three orderings. The attach
> comes from the panel driver's probe, which runs concurrently with
> exynos_drm_bind().

I assume both are compiled as drivers then? Which panel are we talking abou=
t?

> If it runs before=A0drm_mode_config_create_initial_state(), that call
> creates the state. If it runs after drm_dev_register(),
> panel_bridge_attach() creates it (registered is 1).

Why would a panel driver registration run after drm_dev_register() ?
Every LVDS/DSI controller I can think of waits for their panel to be
available before moving forward and component_bind_all() would wait for
each component to be there, panel included.

And the bridge should be attached in your bind hook, not when a DSI
device is attached.

See vc4_dsi for example, or
https://www.kernel.org/doc/html/latest/gpu/drm-kms-helpers.html#special-car=
e-with-mipi-dsi-bridges

Maxime

--janld2ulb35se4iv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCax/08AAKCRAnX84Zoj2+
dsioAX4xMGyIfEQwPuvGW/TPRPLf4nDpamX+PMHgkxLyCHdZUCwHzYxg57cT/Bs0
q0PTBuABf18b3mLNy0YrlnWKhlvbfNMfa4QjRrOxCZCWcKZafJy2knbpdgzHgEUS
9ktEmvirdQ==
=2NgX
-----END PGP SIGNATURE-----

--janld2ulb35se4iv--
