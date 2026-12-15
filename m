Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D224E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9fCtjbn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B89D10E7C6;
	Tue, 15 Dec 2026 12:28:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B09910FE59
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:28:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4778B60EE9;
 Tue, 15 Dec 2026 12:28:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0AF11F00936;
 Tue, 15 Dec 2026 12:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797337715;
 bh=JlqutBkAiojS0JkLV6MjmiPTVqpNCCUIU+Td+JkzjVU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=h9fCtjbn/S00rH08yyzzBfaiM+f1Kb4ZkB7H8r/SQN5UIp368+GJMaMX06H0BlYnc
 xfNn4lSgjfFYPB1EdwuYniTBOPtMnNFtze8o979VOw5d50HUjblCWZFljGZO7pDeQL
 yLbEP3pJYIgagiNADWrKS5NqlTQNMJMjnQGL5RSYeQ40kfOxpPBfcVmOaGdpMaDGg/
 oE9DERr6/kNE3djDtyOM6HbiBe2sWsel/KNTbAF9+ADUXoa75OFsG4YR19eZcReoQm
 LcKEdlZ/hzpI0bm+RkJ8YcUk+cDoJkGxGxTejjJMNFizDTgTTS59kDHwSPpiKrbpyb
 dVttmSIwaCGxQ==
Message-ID: <sashiko-outbox-270589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/rockchip: rgb: switch to
 devm_drm_panel_bridge_add_typed()
To: "Samir Alam" <imlunex2011@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215121917.1097704-1-imlunex2011@gmail.com>
References: <20261215121917.1097704-1-imlunex2011@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:28:34 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/rockchip: rgb: devm_drm_panel_bridge_add_typed() is still
  deprecated
- [Medium] drm/rockchip: rgb: UAF on -ENOMEM from
  devm_drm_panel_bridge_add_typed()
--

commit d315924fe36e4606864f4ef6c6dd405b20602fbc
Author: Samir Alam <imlunex2011@gmail.com>

drm/rockchip: rgb: switch to devm_drm_panel_bridge_add_typed()

This commit replaces drm_panel_bridge_add_typed() with
devm_drm_panel_bridge_add_typed() in rockchip_rgb_init() and drops the
matching drm_panel_bridge_remove() call from rockchip_rgb_fini().

> diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/ro=
ckchip/rockchip_rgb.c
> index 319a24f46a91a..2c6ae702531ee 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
> @@ -143,8 +143,8 @@ struct rockchip_rgb *rockchip_rgb_init(struct device =
*dev,
>  	drm_encoder_helper_add(encoder, &rockchip_rgb_encoder_helper_funcs);
> =20
>  	if (panel) {
> -		bridge =3D drm_panel_bridge_add_typed(panel,
> -						    DRM_MODE_CONNECTOR_LVDS);
> +		bridge =3D devm_drm_panel_bridge_add_typed(dev, panel,
> +							 DRM_MODE_CONNECTOR_LVDS);

[Severity: Medium]
Is devm_drm_panel_bridge_add_typed() also deprecated?

In drivers/gpu/drm/drm_panel.c it is marked deprecated and wraps
drm_panel_bridge_add_typed() with devm_drm_panel_bridge_release(), both
of which Documentation/gpu/todo.rst lists for removal along with their
callers.

To migrate to the bridge embedded in drm_panel, rockchip_rgb_init()
should drop drm_of_find_panel_or_bridge() and the panel bridge wrapper
in favor of of_drm_get_bridge_by_endpoint() and drm_bridge_put().

>  		drm_panel_put(panel);
>  		if (IS_ERR(bridge))
>  			return ERR_CAST(bridge);

[Severity: Medium]
Can this error return cause a use-after-free of rgb->encoder.encoder?

Previously drm_panel_bridge_add_typed() could not fail when panel was
non-NULL, so this path was unreachable.  Now devres_alloc() inside
devm_drm_panel_bridge_add_typed() can fail with -ENOMEM, skipping
err_free_encoder and leaving encoder on drm_dev->mode_config.encoder_list.

When vop_bind() propagates -ENOMEM, component_bind() frees rgb via
devres_release_group(), and drm_mode_config_cleanup() later calls
encoder->funcs->destroy() on the freed encoder.  Setting
ret =3D PTR_ERR(bridge) and jumping to err_free_encoder avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121917.1097=
704-1-imlunex2011@gmail.com?part=3D1
