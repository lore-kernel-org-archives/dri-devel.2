Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C73606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeeRUHve
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41E5310E543;
	Fri, 18 Dec 2026 08:57:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C991510E47D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:57:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9A61C45363
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:57:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696821F000DE;
 Fri, 18 Dec 2026 08:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797584242;
 bh=0N/64dTktgCjUmy9FVAyDDQzssrR/W71+Eug90Rgr20=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GeeRUHvenFpMTAGtE1DfkWcYK1mBeraE/4C6MvA3liogmy35tU6PZVdZed0qK4uQR
 yX+hGlGUEhvRtFJ4WjcBhwtKf7G6GJzRh7k1n++if9pBeJaZbUzgkE7kjdamUhwNLi
 +mKq5eZkQNtGg5/VBY4cGTIiywp6LSZVCP8igoI/RSEF606nyoo/dWiO1BNTWGkh9W
 9nGv857WlDtY7nkM67+5iiHnJ63DzZSRBAKkggTTtzHt1UGujWEgIC3y7NYdUC8cpv
 FQ/OMhVxZZY3L6nhK31PkLi7Twkd5IzJyS3CN+GNnIWsYc86iyP0R6cV0TdZVbn6gN
 i0IZ1X4v7FnCw==
Message-ID: <sashiko-outbox-277076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/29] drm/bridge: Handle bridges with hardware
 state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-5-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-5-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:57:22 +0000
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
- [Medium] drm/bridge: incomplete downstream bridge rollback in
  drm_bridge_attach()
- [Low] drm/bridge: commit message contradicts atomic_sro_install_state
  timing
- [Low] drm/bridge: undocumented SRO connector/CRTC before privobj
  ordering
--

commit fc1ec3114271276115b3958cf7794be6e705de7a
Author: Maxime Ripard <mripard@kernel.org>

drm/bridge: Handle bridges with hardware state readout

This patch adds state readout and installation wrappers for bridges via
drm_private_state_funcs, introduces drm_bridge_funcs.atomic_sro_install_sta=
te,
and selects the SRO-capable vtable in drm_bridge_attach().

> The same applies when installing the state. Add an
> atomic_sro_install_state hook to drm_bridge_funcs, and a
> drm_bridge_atomic_install_priv_state() wrapper in that vtable that
> calls it before the state of the bridge is replaced.

[Severity: Low]
Does the commit message describe the wrong call order here?

Both the new kernel-doc for drm_bridge_funcs.atomic_sro_install_state and
drm_mode_config_helper_funcs.atomic_sro_install_state state that the hook
is called right after the object's state is replaced, not before.

> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index b6cdbc172f689..2afd28d29f19e 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c

[ ... ]

> @@ -677,11 +800,23 @@ int drm_bridge_attach(struct drm_encoder *encoder, =
struct drm_bridge *bridge,
>  			goto err_reset_bridge;
>  	}
> =20
> -	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
> -				    &drm_bridge_priv_state_funcs);
> +	if ((bridge->funcs->atomic_sro_readout_state ||
> +	     (drm_atomic_sro_status >=3D DRM_ATOMIC_SRO_SKIP_MISSING_READOUT)))
> +		ret =3D drm_atomic_private_obj_init(bridge->dev, &bridge->base,
> +						  bridge->name,
> +						  &drm_bridge_priv_state_funcs_with_sro);
> +	else
> +		ret =3D drm_atomic_private_obj_init(bridge->dev, &bridge->base,
> +						  bridge->name,
> +						  &drm_bridge_priv_state_funcs);
> +	if (ret)
> +		goto err_detach_bridge;
> =20
>  	return 0;
> =20
> +err_detach_bridge:
> +	if (bridge->funcs->detach)
> +		bridge->funcs->detach(bridge);
>  err_reset_bridge:
>  	bridge->dev =3D NULL;
>  	bridge->encoder =3D NULL;

[Severity: Medium]
Can err_detach_bridge leave downstream bridges orphaned on the encoder
when drm_atomic_private_obj_init() fails?

Intermediate bridge .attach callbacks (such as ps8640_bridge_attach() or
tfp410_attach()) recursively attach downstream bridges, while .detach
callbacks never detach them.

If drm_atomic_private_obj_init() fails with -ENOMEM afterwards,
err_detach_bridge unlinks only the current bridge.  Downstream bridges
remain on encoder->bridge_chain and dev->mode_config.privobj_list with
leaked references and non-NULL dev/encoder pointers.

Calling drm_atomic_private_obj_init() before bridge->funcs->attach() and
calling drm_atomic_private_obj_fini(&bridge->base) on .attach failure
would avoid this incomplete rollback.

[ ... ]

> diff --git a/include/drm/drm_modeset_helper_vtables.h b/include/drm/drm_m=
odeset_helper_vtables.h
> index a2d97afb76599..f08c47e215f59 100644
> --- a/include/drm/drm_modeset_helper_vtables.h
> +++ b/include/drm/drm_modeset_helper_vtables.h
> @@ -1649,7 +1649,8 @@ struct drm_mode_config_helper_funcs {
>  	 * atomic_sro_install_state hook, so that drivers can acquire
>  	 * the resources needed to keep the hardware state active.
>  	 *
> -	 * This hook cannot fail.
> +	 * This hook is called with all the modeset locks held, and
> +	 * cannot fail.
>  	 *
>  	 * This hook is mandatory for drivers implementing SRO, since
>  	 * the read out states are dropped without it.

[Severity: Low]
Should the documentation for atomic_sro_install_state (and
atomic_sro_build_state) also require CRTC and connector states to be
handled before private objects?

Both drm_bridge_atomic_install_priv_state() and
drm_bridge_atomic_readout_priv_state() look up the connector and CRTC
states and silently skip the bridge callbacks if they are not populated
yet.

Because drm_mode_config_create_initial_state() iterates private objects
first, a custom SRO implementation could easily use the wrong order
unless the vtable contract states it explicitly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D5
