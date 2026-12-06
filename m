Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FFE606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 20:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bANgy0fM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B02E210EA52;
	Sun,  6 Dec 2026 20:35:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48B8410EA52
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 20:35:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E93004398B;
 Sun,  6 Dec 2026 20:35:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5931F0093B;
 Sun,  6 Dec 2026 20:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796589342;
 bh=5OdyZPbMltr6635/pB8dNJOeGPqiT5s1VkV3+Ogf4fY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bANgy0fML+hPvBCAKrawxF/aYLF1uTTomijOMK6jj2ei2qqrjmcKvY6bGezLDrPXv
 8Z3CGCLkbx3RmKCzvl5hYLbeYNxSOK+4bq2vRJtUPZnlkkUBJUlMbaRKMYmeZLM7Sq
 Ro42FAzLwldgdfTqsjQY4SyYAu5FreNIVgtNI3kedHYJ3IvI3zBlRFPcptsRfYztnb
 ZxnqJpzsUuELFOW1Us7rTijgdumxLNrbu00hb//nbBuiytZ884HB+VuPjtPVvta0Xt
 9C6+YIm044Ag6A1P3U+ah6RzaZ1pHtpCdBGpNLcLCZGNY8KvhcFAhF9mq21LNAPbcp
 eLuIxy6y3CJ6w==
Message-ID: <sashiko-outbox-252839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206201457.19052-2-muniquefeitoz4@gmail.com>
References: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
 <20261206201457.19052-1-muniquefeitoz4@gmail.com>
 <20261206201457.19052-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:35:42 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/nouveau: gv100_head_state()/gb202_head_state() omit
  PIXEL_DEPTH cases
- [Low] drm/nouveau: transient depth_valid=3Dtrue write races on shared
  head->arm
--

commit 88f569234d8c722df4ddbdfc2c9d27a17d2e0aa0
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds the NVIF_HEAD_V0_STATE method and nvif_head_state() to
expose hardware head timings, pixel clock, scanout structure, sync
polarities, and output pixel depth from nvkm_head_func.state() to the
DRM layer.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gb202.c
> index d0360610f9fad..75a1f97ca990f 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c

[ ... ]

> @@ -106,20 +107,39 @@ gb202_head_state(struct nvkm_head *head, struct nvk=
m_head_state *state)

[ ... ]

>  	data =3D nvkm_rd32(device, 0x682004 + hoff);
> +	state->or.sync_valid =3D true;
> +	state->or.nhsync =3D !!(data & 0x00000004);
> +	state->or.nvsync =3D !!(data & 0x00000008);
> +	state->or.depth_valid =3D true;
>  	switch ((data & 0x000000f0) >> 4) {
> -	case 5: state->or.depth =3D 30; break;
> -	case 4: state->or.depth =3D 24; break;
> -	case 1: state->or.depth =3D 18; break;
> +	case 5:
> +		state->or.depth =3D 30;
> +		break;
> +	case 4:
> +	case 3:
> +		state->or.depth =3D 24;
> +		break;
> +	case 2:
> +		state->or.depth =3D 20;
> +		break;
> +	case 1:
> +		state->or.depth =3D 18;
> +		break;
> +	case 0:
> +		state->or.depth =3D 16;
> +		break;
>  	default:
>  		state->or.depth =3D 18;
> -		WARN_ON(1);
> +		state->or.depth_valid =3D false;
>  		break;
>  	}
>  }

[Severity: Medium]
Should gb202_head_state() and gv100_head_state() also decode the pixel
depth encodings above 5?

While gf119_head_state() decodes all encodings through 48 bpp, both
gv100_head_state() and gb202_head_state() stop at case 5 (30 bpp).
The class headers clc37d.h and clc57d.h define 6 (32 bpp), 7 (36 bpp),
and 8 (48 bpp), and clca7d.h adds 9 (16 bpp) and 10 (18 bpp).

When firmware scans out a mode using one of those encodings, such as
12 bpc (36 bpp), the switch falls into default and leaves depth_valid
false and depth at 18.  nvif_head_state() then reports depth 0 (unknown)
instead of the active depth, and non-GSP supervisor code in
nv50_disp_super_2_2_dp() computes DP link parameters with 18 bpp.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gf119.c
> index 83a1323600ae7..ab83901495e3b 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c

[ ... ]

> @@ -438,17 +439,50 @@ gf119_head_state(struct nvkm_head *head, struct nvk=
m_head_state *state)

[ ... ]

>  	data =3D nvkm_rd32(device, 0x640404 + hoff);
> +	state->or.sync_valid =3D true;
> +	state->or.nhsync =3D !!(data & 0x00000008);
> +	state->or.nvsync =3D !!(data & 0x00000010);
> +	state->or.depth_valid =3D true;
>  	switch ((data & 0x000003c0) >> 6) {

[ ... ]

> +	case 0: /* PIXEL_DEPTH_DEFAULT */
>  	default:
>  		state->or.depth =3D 18;
> -		WARN_ON(1);
> +		state->or.depth_valid =3D false;
>  		break;
>  	}
>  }

[Severity: Low]
Can writing state->or.depth_valid twice here cause a KCSAN data race on
head->arm?

On non-GSP GF119..GP10x and GV100 GPUs, nvkm_uhead_mthd_scanoutpos()
(under dev->vblank_time_lock) and nv50_disp_super_1() (on disp->super.wq
under disp->super.mutex) can call head->func->state(head, &head->arm)
concurrently.  On a head using pixel depth 0 (for example, an LVDS
panel), both CPUs toggle head->arm.or.depth_valid between true and
false:

CPU0                                  CPU1
nvkm_uhead_mthd_scanoutpos()          nv50_disp_super_1()
  gf119_head_state(head, &head->arm)    gf119_head_state(head, &head->arm)
    state->or.depth_valid =3D true;
    state->or.depth_valid =3D false;
                                          state->or.depth_valid =3D true;
                                          <-- data race
                                          state->or.depth_valid =3D false;

No runtime path currently reads head->arm.or.depth_valid, so this only
produces a KCSAN splat, not functional corruption.  Computing
depth_valid in a local variable and writing it once, as done for
state->hz, avoids the race here as well as in gv100_head_state() and
gb202_head_state().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206201457.1905=
2-1-muniquefeitoz4@gmail.com?part=3D1
