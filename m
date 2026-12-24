Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B122606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+2XExGL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCC5510E5CC;
	Thu, 24 Dec 2026 23:57:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54F9310E5CC
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:57:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0EB9641B63;
 Thu, 24 Dec 2026 23:57:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F961F000D9;
 Thu, 24 Dec 2026 23:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798156650;
 bh=JKLgtNwpDjMiPCsrkC4XK0l8OgKHnS9bxV/bLpbIK6M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E+2XExGLGyBWTCPqvfbc65Li8YDUW1lVQaA3QdFmR7uo0drwlGkg8kbuPcual/Fg5
 vpjmD8Ab2XGgPkok0HkiOTbdgiSwhhd4HwpY9HKBHL5s+RfluBaxn79Fbl0dGbWhQY
 4ERqGkPnndiPDuWp2Td3Ay4JqQr6rs0mIpukMdEcG+iHVdq4LUTiCPlJYm4VH/Sgsm
 nr/5mG7CVB8ikB1oBNAlmbMFHRCdbSQKofzC+PT3boR6IV/uZunCmgJKywEQjAY0aq
 GLrdkMwhHQN6LbhP6oyrtMD9AhtxmyKfjYLBEcL2N4vqDGE4XMFr5MmHx30RbZ69Lh
 pc9Wm4Mwu2OQQ==
Message-ID: <sashiko-outbox-287762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/dp: Skip zero-sized AUX transfers on all
 GSP-RM boards
To: "Danila Dergachev" <dderg@protonmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-nouveau-edid-segment-v1-1-9101fb741293@protonmail.com>
References: <20261225-nouveau-edid-segment-v1-1-9101fb741293@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:57:30 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: nouveau_connector_create() uses nvxx_device()
  instead of NVIF
--

commit 3d380f84dd5d7a2e99eb5bb37ac474d540e0e916
Author: Danila Dergachev <dderg@protonmail.com>

drm/nouveau/dp: Skip zero-sized AUX transfers on all GSP-RM boards

This commit enables aux.no_zero_sized on all GSP-RM boards in
nouveau_connector_create(), replacing the previous GB202_DISP class check.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/dr=
m/nouveau/nouveau_connector.c
> index ebaa29fcdc9d1..0bf7627468c92 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -49,6 +49,8 @@
>  #include <nvif/class.h>
>  #include <nvif/if0011.h>
> =20
> +#include <subdev/gsp.h>
> +
>  struct drm_display_mode *
>  nouveau_conn_native_mode(struct drm_connector *connector)
>  {
> @@ -1534,7 +1536,11 @@ nouveau_connector_create(struct drm_device *dev, i=
nt index)
>  		nv_connector->aux.drm_dev =3D dev;
>  		nv_connector->aux.transfer =3D nouveau_connector_aux_xfer;
>  		nv_connector->aux.name =3D connector->name;
> -		if (disp->disp.object.oclass >=3D GB202_DISP)
> +		/* r535_dp_aux_xfer() turns every address-only transaction into
> +		 * an I2C stop, which resets the E-DDC segment pointer before
> +		 * EDID blocks 2 and up are read.
> +		 */
> +		if (nvkm_gsp_rm(nvxx_device(drm)->gsp))
>  			nv_connector->aux.no_zero_sized =3D true;
>  		drm_dp_aux_init(&nv_connector->aux);
>  		break;

[Severity: Low]
Should nouveau_connector_create() avoid calling nvxx_device() and including
subdev/gsp.h directly?

nouveau_drv.h marks the nvxx_* accessors as not to be used in new code,
directing callers to go through NVIF instead of reaching into internal NVKM
structures.  nouveau_connector.c currently interacts with display and output
state through NVIF objects; exposing this capability via NVIF (for example
through nvif_disp or nvif_outp) would keep that layering intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-nouveau-ed=
id-segment-v1-1-9101fb741293@protonmail.com?part=3D1
