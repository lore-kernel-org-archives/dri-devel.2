Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2303606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KaTqxKEJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BAC410E38F;
	Fri, 18 Dec 2026 07:47:51 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE0A910E38F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:47:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9CF054E41A1A;
 Fri, 18 Dec 2026 07:47:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 52BF76054E;
 Fri, 18 Dec 2026 07:47:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DFA56103C0FA5; Fri, 18 Dec 2026 08:47:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797580061; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=uqFk/ii6R+BlWyiUuR2di0dGYC9nmJNxD5WIae1bacc=;
 b=KaTqxKEJZC/3UHkSE9JQn/d0lDhnCe/7ZKu4o3TKVbY/I4BcUCp+ed1EVrDQVLbRfhonoG
 h6LvvjmufI3Z03tgiSIMIFGh2KESGWGfrnFEtoezG4LWhYQuxzDvNE9KstE6RjHxA3TtTr
 yCDnhVP9XukTE4EftBY/fw3i27m1tJQiCDS+AZMOexxoxuAGPEmqIdb19RuUvGu4dy0ZEy
 5V8gmu7+mMX14eI7shs4fjJF+P6FMwBHZNPcTlLq3wQzalaEgN0zJtatKcKODJ3A54lKxl
 Doi9kvrJ0Hdrc+hJ6eg2Eoiqrnpjp+hsX8ZPi4pIcGZ/LFDwIXptXJDsX4jHxg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:47:36 +0100
Message-Id: <DNNOY5HUZNPU.2G6NVYE1I3P3F@bootlin.com>
Subject: Re: [PATCH v2] drm/bridge: Create the private object state before
 calling attach
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 <dri-devel@lists.freedesktop.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <CGME20261217085412eucas1p205eed8b3e1197b099ee7bf5d1f1983af@eucas1p2.samsung.com>
 <20261217085405.1680893-1-m.szyprowski@samsung.com>
In-Reply-To: <20261217085405.1680893-1-m.szyprowski@samsung.com>
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 17, 2026 at 9:54 AM CET, Marek Szyprowski wrote:
> drm_bridge_attach() initialized the bridge's private object, and thus
> its state, only after the bridge's attach hook returned. An attach hook
> might trigger atomic operations, for example by registering a connector
> on an already registered DRM device (which sends a hotplug uevent) or by
> attaching a downstream bridge, which can therefore run while the bridge
> still has no state.
>
> Initialize the private object before linking the bridge into the
> encoder's bridge chain and calling the attach hook, so the bridge is
> never reachable without a state. If the hook fails, unlink the bridge
> from the chain first and only then tear the private object down. While
> at it, stop ignoring the return value of drm_atomic_private_obj_init(),
> so an allocation failure now fails the attach instead of leaving a
> bridge without a state.
>
> Fixes: 751465913f04 ("drm/bridge: Add a drm_bridge_state object")
> Fixes: ca8453ce037e ("drm/bridge: Switch private_obj initialization to at=
omic_create_state")
> Suggested-by: Maxime Ripard <mripard@kernel.org>
> Link: https://lore.kernel.org/all/axq-LARQE7pal48N@houat/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
> Changelog:
>
> v2:
> - Initialize the private object before linking the bridge into the
>   encoder's bridge chain, and on attach failure unlink the bridge first
>   and only then finalize the private object (as drm_encoder_cleanup()
>   does), as pointed out by the Sashiko review
> - Added Fixes tags
> - Clarified in the commit description that the hotplug event comes from
>   connector registration, not from the bridge's HPD
> ---
>  drivers/gpu/drm/drm_bridge.c | 24 +++++++++++++++++-------
>  1 file changed, 17 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index b6cdbc172f68..c56b88663248 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c
> @@ -664,6 +664,16 @@ int drm_bridge_attach(struct drm_encoder *encoder, s=
truct drm_bridge *bridge,
>  	bridge->dev =3D encoder->dev;
>  	bridge->encoder =3D encoder;
>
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
>
> -	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
> -				    &drm_bridge_priv_state_funcs);
> -
>  	return 0;
>
> -err_reset_bridge:
> -	bridge->dev =3D NULL;
> -	bridge->encoder =3D NULL;
> +err_unlink_bridge:
> +	/* Unlink first so nobody can reach the state we are about to free. */

This is the reverse order compared to the initialization anyway, so the
comment is not aprticularly necessary here.

But that's a small nit, so with or without the comment:

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
[tested with the drm bridge hotplug series]
Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
