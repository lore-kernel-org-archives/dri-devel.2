Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041A960A6F5F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwpztHuz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 680C2112C66;
	Thu, 10 Dec 2026 16:26:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7CF310E8F7
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:26:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9234645FF2;
 Thu, 10 Dec 2026 16:26:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E081F00A22;
 Thu, 10 Dec 2026 16:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796919978;
 bh=KbQ8KvRuKh360Hqc1KOQ6sKHU3uRlWLYV246hXzkSh0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NwpztHuz0I6TZ17jcXhxBxaDj9rdybxpZ7RKp5lKOqIMqpyuBgz+yugNv5Sh5xCO/
 kUf209i1vxAqV1mUAOFDkf7gGe5JNFg4zWwfQVD/B976sO9ZH1yqDmTVyPx+K+AZ+n
 dJr6a9cP0PbERCyThvrhDH1hecKidmY1SS3SApiUdpYoTxAKgnC3+p41fAhl6dMttv
 wB6sY0cyfW6lnG0VHKWe2ySVsR8BsjxHBoKvIXsDIeRHnUpZgr4G5Ykm//CAqHko+1
 uIAQC2WHZrWog773+YIDlfokarJUJtIuNjT9zWaGUNA0UzwlkBWvK25Rb/oeKR7aeO
 Ie+nTeaGs/XOA==
Message-ID: <sashiko-outbox-261601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: Create the private object state before
 calling attach
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261210160647.410525-1-m.szyprowski@samsung.com>
References: <CGME20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7@eucas1p2.samsung.com>
 <20261210160647.410525-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:26:18 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/bridge: bridge_chain publish/unlink races with private obj
  init/fini
- [Medium] drm/bridge: lockless privobj_list removal on
  drm_bridge_attach() error path
- [Low] drm/bridge: missing Fixes trailers for drm_bridge_attach() bug
  fix
--

commit 352e32dfb391e3e6cb692c19d1229ad46d11975a
Author: Marek Szyprowski <m.szyprowski@samsung.com>

> drm/bridge: Create the private object state before calling attach
>
> drm_bridge_attach() initialized the bridge's private object, and thus
> its state, only after the bridge's attach hook returned. An attach hook
> that triggers atomic operations, for example by sending a hotplug event
> or by attaching a downstream bridge that does, can therefore run while
> the bridge still has no state.
>
> Initialize the private object before calling the attach hook and tear it
> down if the hook fails. While at it, stop ignoring the return value of
> drm_atomic_private_obj_init(), so an allocation failure now fails the
> attach instead of leaving a bridge without a state.
>
> Suggested-by: Maxime Ripard <mripard@kernel.org>
> Link: https://lore.kernel.org/all/axq-LARQE7pal48N@houat/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

[Severity: Low]
This fixes both the late private object initialization and the ignored
error return from drm_atomic_private_obj_init().  Should it include:

  Fixes: 751465913f04 ("drm/bridge: Add a drm_bridge_state object")
  Fixes: ca8453ce037e ("drm/bridge: Switch private_obj initialization to at=
omic_create_state")

> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index b6cdbc172f689..32e1b4d28f894 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c
> @@ -671,17 +671,23 @@ int drm_bridge_attach(struct drm_encoder *encoder, =
struct drm_bridge *bridge,
>  		list_add(&bridge->chain_node, &encoder->bridge_chain);
>  	mutex_unlock(&encoder->bridge_chain_mutex);
> =20
> +	/* The bridge must have a state before its attach hook runs. */
> +	ret =3D drm_atomic_private_obj_init(bridge->dev, &bridge->base,
> +					  bridge->name,
> +					  &drm_bridge_priv_state_funcs);
> +	if (ret)
> +		goto err_reset_bridge;
> +
>  	if (bridge->funcs->attach) {
>  		ret =3D bridge->funcs->attach(bridge, encoder, flags);
>  		if (ret < 0)
> -			goto err_reset_bridge;
> +			goto err_fini_private_obj;
>  	}
> =20
> -	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
> -				    &drm_bridge_priv_state_funcs);
> -
>  	return 0;
> =20
> +err_fini_private_obj:
> +	drm_atomic_private_obj_fini(&bridge->base);

[Severity: Medium]
Can calling drm_atomic_private_obj_fini() here hang a concurrent
drm_modeset_lock_all_ctx() when bridge attachment happens on an already
registered DRM device?

exynos_dsi_host_attach() calls drm_bridge_attach() after
drm_dev_register().  Because dev->mode_config.privobj_list has no lock,
removing &bridge->base on an attach failure races with lockless
traversals:

CPU0                                CPU1
drm_bridge_attach()
  drm_atomic_private_obj_init()
    list_add_tail(&obj->head, ...)
  bridge->funcs->attach() -> error
                                    drm_modeset_lock_all_ctx()
                                      drm_for_each_privobj(obj, dev)
                                        drm_modeset_lock(&obj->lock)
  drm_atomic_private_obj_fini()
    list_del_init(&obj->head)
    drm_modeset_lock_fini(&obj->lock)
                                      next iter: obj->head.next =3D=3D &obj=
->head
                                        drm_modeset_lock(&obj->lock)
                                          <-- spins forever holding locks

list_del_init() sets obj->head.next to &obj->head, and modeset_lock()
maps -EALREADY to 0, so the loop never advances while holding all
modeset locks.  A concurrent debugfs __drm_state_dump() iterating
privobj_list can also hit a use-after-free on obj->state.

>  err_reset_bridge:
>  	bridge->dev =3D NULL;
>  	bridge->encoder =3D NULL;

[Severity: High]
Can a concurrent atomic commit hit a use-after-free on bridge->base.state
when bridge->funcs->attach() fails?

err_fini_private_obj calls drm_atomic_private_obj_fini() before unlinking
bridge->chain_node.  drm_atomic_private_obj_fini() frees obj->state
without clearing it or holding obj->lock, so a concurrent commit on a
registered device (via exynos_dsi_host_attach()) can still reach it:

CPU0                                CPU1
drm_bridge_attach()
  bridge->funcs->attach() -> error
  drm_atomic_private_obj_fini()
    atomic_destroy_state(obj->state)
                                    drm_atomic_add_encoder_bridges()
                                      drm_for_each_bridge_in_chain(...)
                                        drm_atomic_get_bridge_state()
                                          ...
                                          memcpy(state, obj->state, ...)
                                            <-- use-after-free
  bridge->dev =3D NULL
  bridge->encoder =3D NULL
  list_del(&bridge->chain_node)

err_reset_bridge also clears bridge->encoder before list_del(), which can
cause a NULL pointer dereference in drm_for_each_bridge_in_chain().

There is a matching window on the attach path: bridge->chain_node is added
to encoder->bridge_chain before drm_atomic_private_obj_init() initializes
bridge->base, allowing a concurrent drm_atomic_add_encoder_bridges() to
access an uninitialized lock, funcs, and state.

Initializing bridge->base before linking bridge->chain_node, and unlinking
bridge->chain_node under encoder->bridge_chain_mutex before calling
drm_atomic_private_obj_fini() (as drm_encoder_cleanup() does), would close
both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210160647.4105=
25-1-m.szyprowski@samsung.com?part=3D1
