Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10891606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdcDwrbH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66E9910EA7D;
	Thu, 17 Dec 2026 09:07:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4287510E9A8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:06:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 403FF60F27;
 Thu, 17 Dec 2026 09:06:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90961F00936;
 Thu, 17 Dec 2026 09:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797498417;
 bh=/H8cF/ncbLhHze0VE3yxTvPgpGVuJrrOJwzhdHhGF2Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YdcDwrbHJF//VIAFZi1rCYghHQA8rKaNudcy3uj46KfbFeFOHWmuFusrLnLSMb5rS
 KSQ2m4pznQj/8meiHlL7hWXl9TxOfem+4uT4AhFRRaJ/+MkeQ/xtY75Cw1KGKzfzAs
 Y7O1uLbhmkAoq67wHi2xbjbE3VBP9kl6Z+eWe7BcTrsd6+BEVBAlalFBLTIjzVjGr6
 SZ/chhTmZDw2HHxpXwMgOb+c0FqBr1TvOoxiKTDD8d+Y9MMnNZVlI7Ov9GUVE/kGd5
 xbNMhq6E/fWER8yXV1aTeepUAvLT3s/hJ+Sw7Xg2sjjD2r6NKOBDdQ+m91BrnStoBm
 7doEqwiNSuYBA==
Message-ID: <sashiko-outbox-274855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/bridge: Create the private object state before
 calling attach
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261217085405.1680893-1-m.szyprowski@samsung.com>
References: <CGME20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af@eucas1p2.samsung.com>
 <20261217085405.1680893-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:06:56 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: unsynchronized drm_atomic_private_obj_fini() on
  attach failure
--

commit 459c3c840a443ad0bb91de8af2e7074f4d0bb504
Author: Marek Szyprowski <m.szyprowski@samsung.com>

drm/bridge: Create the private object state before calling attach

This commit moves drm_atomic_private_obj_init() before linking the bridge
into the encoder's bridge chain and calling the bridge attach hook, checks
its return value, and tears the private object down on attach failure.

Link: https://lore.kernel.org/all/axq-LARQE7pal48N@houat/

> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index b6cdbc172f689..c56b88663248f 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c
> @@ -664,6 +664,16 @@ int drm_bridge_attach(struct drm_encoder *encoder, s=
truct drm_bridge *bridge,
>  	bridge->dev =3D encoder->dev;
>  	bridge->encoder =3D encoder;
> =20
> +	/*
> +	 * The bridge must have a state before it becomes reachable through the
> +	 * encoder's bridge chain and before its attach hook runs.
> +	 */
> +	ret =3D drm_atomic_private_obj_init(bridge->dev, &bridge->base,
> +					  bridge->name,
> +					  &drm_bridge_priv_state_funcs);
> +	if (ret)
> +		goto err_reset_bridge;
> +
>  	mutex_lock(&encoder->bridge_chain_mutex);
>  	if (previous)
>  		list_add(&bridge->chain_node, &previous->chain_node);
> @@ -674,20 +684,20 @@ int drm_bridge_attach(struct drm_encoder *encoder, =
struct drm_bridge *bridge,
>  	if (bridge->funcs->attach) {
>  		ret =3D bridge->funcs->attach(bridge, encoder, flags);
>  		if (ret < 0)
> -			goto err_reset_bridge;
> +			goto err_unlink_bridge;
>  	}
> =20
> -	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
> -				    &drm_bridge_priv_state_funcs);
> -
>  	return 0;
> =20
> -err_reset_bridge:
> -	bridge->dev =3D NULL;
> -	bridge->encoder =3D NULL;
> +err_unlink_bridge:
> +	/* Unlink first so nobody can reach the state we are about to free. */
>  	mutex_lock(&encoder->bridge_chain_mutex);
>  	list_del(&bridge->chain_node);
>  	mutex_unlock(&encoder->bridge_chain_mutex);
> +	drm_atomic_private_obj_fini(&bridge->base);

[Severity: Medium]
Can drm_atomic_private_obj_fini() race with concurrent atomic commits when
bridge->funcs->attach() fails on an already-registered DRM device?

Callers like exynos_dsi_host_attach() invoke drm_bridge_attach() after
drm_dev_register() without modeset locks, and an attach hook registering a
connector can itself trigger an atomic commit while attach() is still
running.

CPU0                                   CPU1
drm_bridge_attach()
  drm_atomic_private_obj_init(...)
  list_add(&bridge->chain_node, ...)
  bridge->funcs->attach(...)
                                       drm_atomic_add_encoder_bridges()
                                         drm_atomic_get_bridge_state()
                                           drm_modeset_lock(&obj->lock)
                                           /* captures &bridge->base
                                              and obj->state */
    /* returns error */
  list_del(&bridge->chain_node)
  drm_atomic_private_obj_fini(...)
    atomic_destroy_state(obj->state)
    drm_modeset_lock_fini(&obj->lock)  <-- WARN_ON while still locked
                                       drm_atomic_helper_swap_state()
                                         old_obj_state->state =3D state
                                           <-- use-after-free

Unlinking bridge->chain_node does not stop a commit that already captured
&bridge->base and obj->state.  drm_atomic_private_obj_fini() frees
obj->state without holding obj->lock and tears down the held lock, causing
a use-after-free and double free in drm_atomic_commit_default_clear().

Separately, dev->mode_config.privobj_list is lockless and
drm_atomic_private_obj_fini() is only safe after drm_dev_unregister().
Its list_del_init(&obj->head) self-links the entry, sending a concurrent
drm_modeset_lock_all_ctx() or __drm_state_dump() into an infinite loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217085405.1680=
893-1-m.szyprowski@samsung.com?part=3D1
