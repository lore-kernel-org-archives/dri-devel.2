Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF1A606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJQdSHCw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0700C1129D3;
	Wed, 16 Dec 2026 14:56:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C1B51129D3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:55:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0A0774425E;
 Wed, 16 Dec 2026 14:55:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D501F00936;
 Wed, 16 Dec 2026 14:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432958;
 bh=P7YEJgNLRbUAddJt5yQJIbTh7yBDq5EhelEgSzmr+q4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aJQdSHCwBq/wl8ZdZUxdpPt596epge152DtoH1MDNTx5sKn6ub5Q9tTlwevIklSnc
 n8Vr6J0CAjU8nwgmcbmzzoY592N+ZjoATQcGkFk1XNaUy5mZDbPMIO6VwEI5E2KJwK
 F9KXQJhIlOY76DPcQi22qURy3Yr7e90yuIXboJWKNjvAodIO4ZuP1WHTARNtLrm92F
 6B8WbckgQd4Eha+80GGy/bII4uYOsSTuuUT5j6VsKPczVeSJslChQFwWwOogUyVsa6
 9a5KTXZmkt5TDFqFyUbC8j//vqM4LDU+t/reKu9XHkhburYc5WAJgx/yUG+zlmXti5
 X2QBWscmp7PUw==
Message-ID: <sashiko-outbox-273254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/11] drm/logicvc: set the panel orientation on the
 connector
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-4-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-4-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:55:58 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/logicvc: missing drm_connector_cleanup() on panel
  orientation error
--

commit 38ffac3f72d69c94263da148e63ca62dc9712c7d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/logicvc: set the panel orientation on the connector

This commit calls drm_connector_set_orientation_from_panel() during
logicvc_interface_init() to set the panel orientation on the connector
before attaching it to the encoder.

> diff --git a/drivers/gpu/drm/logicvc/logicvc_interface.c b/drivers/gpu/dr=
m/logicvc/logicvc_interface.c
> index e3cd09155721c..1635daad36c08 100644
> --- a/drivers/gpu/drm/logicvc/logicvc_interface.c
> +++ b/drivers/gpu/drm/logicvc/logicvc_interface.c
> @@ -194,6 +194,13 @@ int logicvc_interface_init(struct logicvc_drm *logic=
vc)
>  		drm_connector_helper_add(&interface->drm_connector,
>  					 &logicvc_connector_helper_funcs);
> =20
> +		ret =3D drm_connector_set_orientation_from_panel(&interface->drm_conne=
ctor,
> +							       interface->drm_panel);
> +		if (ret) {
> +			drm_err(drm_dev, "Failed to set panel orientation\n");
> +			goto error_encoder;
> +		}

[Severity: Medium]
Does jumping to error_encoder here skip drm_connector_cleanup() on
interface->drm_connector?

error_encoder only calls drm_encoder_cleanup(), leaving
interface->drm_connector linked on drm_dev->mode_config.connector_list.

Because interface is allocated with devm_kzalloc_obj() after
devm_drm_dev_alloc(), devres teardown on probe failure frees interface
before drm_mode_config_cleanup() runs, causing a use-after-free when
drm_mode_config_cleanup() walks connector_list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D4
