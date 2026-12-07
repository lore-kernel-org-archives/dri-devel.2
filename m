Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19610606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3Qz9yff
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E09410F625;
	Mon,  7 Dec 2026 20:54:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10DD410F625
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:54:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DB35F60CE2;
 Mon,  7 Dec 2026 20:54:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806101F00936;
 Mon,  7 Dec 2026 20:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796676874;
 bh=gt8bb37AWCDBcLQZDEKe7Xwp0qsbdgKGZ22UV6qeGvE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=P3Qz9yffp0OvZCbc1jFZEWQQR8vbTXvnllNbtdyOu8jDce/Vzdb2Nvn/rYOJYVYC9
 uLQeob5NbYejxIAylm/IuAoXNV3DKctnoBmsTfrz1RxekZEbT4yy7b9IkVgDZMOXi3
 1ULwUxNOAW8F0CB5oE9lQA4tciVbT68FciDVEj9GCk62KEq9jM856LgS46D+T6KtYE
 KTPQUDAarvArZiS2lsVuejptUU0YefeaEtgnnbwn9iTGffMDthnY3Z5BzQL8lGjpnI
 zq96STQYCHoUdfTZLPQB072q3idiZGOpAI7MyMfCqyEfxj2Bm95yRqEc+tinYz8hpa
 AOVZF8YL8Mayw==
Message-ID: <sashiko-outbox-255076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207195943.6803-2-muniquefeitoz4@gmail.com>
References: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:54:34 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: stale ior->tmds.high_speed on dual-link TMDS in
  nv50_disp_super_2_2()
--

commit 1283d403c58e72c4fc0c77bc4369821c6d47bebd
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds NVIF_HEAD_V0_STATE and nvif_head_state() to expose
hardware head timings, pixel clock, scanout mode, sync polarities, and
pixel depth to the DRM client layer.  It also adds a lightweight timing
readback callback, a peek mode for nvif_outp_inherit_*(), and Supervisor 2
handling for inherited modes.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/disp/nv50.c
> index 03a5f88a4b993..9ab707c9979c9 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c

[ ... ]

> @@ -1299,6 +1349,9 @@ nv50_disp_super_2_2(struct nvkm_disp *disp, struct =
nvkm_head *head)
>  		nv50_disp_super_2_2_dp(head, ior);
> =20
>  	/* OR-specific handling. */
> +	if (ior->type =3D=3D SOR && ior->asy.proto =3D=3D TMDS &&
> +	    ior->asy.link !=3D 3 && ior->func->hdmi && ior->func->hdmi->scdc)
> +		ior->tmds.high_speed =3D khz > 340000;
>  	ior->func->clock(ior);
>  	if (ior->func->war_2)
>  		ior->func->war_2(ior);

[Severity: Medium]
Can gating this on ior->asy.link !=3D 3 leave ior->tmds.high_speed stale
when an SOR switches to dual-link TMDS?

Disabling or releasing an SCDC-capable SOR after a >340 MHz HDMI 2.0 mode
never clears ior->tmds.high_speed (nvkm_uoutp_mthd_hdmi() returns early on
disable and nvkm_outp_release_or() leaves it untouched).  If that SOR is
later routed to dual-link DVI-D (link =3D=3D 3), the outer check skips it.

ior->func->clock(ior) then runs with high_speed still set, programming the
wrong TMDS speed in gf119_sor_clock() or div2 =3D 1 in ga102_sor_clock() and
breaking the dual-link output.  Moving the link check into the assignment
(ior->tmds.high_speed =3D ior->asy.link !=3D 3 && khz > 340000;) would fix =
it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195943.6803=
-1-muniquefeitoz4@gmail.com?part=3D1
