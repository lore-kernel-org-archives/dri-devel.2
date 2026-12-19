Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEE5606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRZ9e4ZF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A83A10EBF6;
	Sat, 19 Dec 2026 16:56:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D352110EBF6
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 16:56:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C3044031A;
 Sat, 19 Dec 2026 16:56:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC571F000D9;
 Sat, 19 Dec 2026 16:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797699382;
 bh=lIcxBKUOiz2w4wt49lGuafEMvQi+8huwg/qq1IugCkQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XRZ9e4ZFoW6hS1LyvNnsYDm99hvHaMa+xeDcEgfX8zOrRXQFGXkJqtTfGStzQtceE
 XPdwD/ljQQ1ddOiZPCrW68SH1NFRFLBXZFRWnhbk33vvw4c1QwZO4m8f7YwyHhAsSM
 3BKt8LwCLV4VTcDQYPxi/VXg74SnTmYRhV0WY7VhNcNO4lml6uvDUPRTSWcpVmcn9T
 TNdwd/CG6wnu+h6HbC5e/PCg3lkjBH99rPMKxmfMXlFHPK3Pvg7/dLdhkG+oUG4ZsX
 cVUoxM3kVcWiwMDoX83fEWUcDra5p+lW2GDWut0rdQULEwUIegoU9OSINOGUngOIxh
 Sl0wo80HZaqTQ==
Message-ID: <sashiko-outbox-279694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/nouveau: start GR before reporting GRAPH_UNITS
To: "Jan van der Lugt" <janlugt@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218215027.21486-3-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-3-janlugt@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 16:56:21 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/nouveau: GETPARAM_GRAPH_UNITS starts and resets idle GR
  on every query
- [Medium] drm/nouveau: GETPARAM_GRAPH_UNITS bypasses nouveau.noaccel=3D1
  on non-GSP
- [Low] drm/nouveau: missing Fixes trailer for lazy GR oneinit bug fix
--

commit a4de57ef819953abfc515feb95f9f9d77f5b70d6
Author: Jan van der Lugt <janlugt@gmail.com>

> drm/nouveau: start GR before reporting GRAPH_UNITS
>
> On Tegra (seen on GP10B), nvkm_gr_units() returns 0 until the GR engine
> has been initialised, which only happens on first use. As a result,
> NOUVEAU_GETPARAM_GRAPH_UNITS reports 0 to the first process that asks
> after the driver is loaded; later processes get the correct value.
>
> NVK uses this value to size shader local memory. With 0 units, a shader
> that needs local memory traps with "SKED: 00001000 [TOTAL_TEMP_SIZE]"
> and does not run.
>
> Take a reference on the GR engine while reading the unit count, which
> initialises the engine if needed, and drop it afterwards. If there is no
> GR engine, keep reporting 0.
>
> Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: as the first process
> after loading nouveau, a compute shader using local memory now runs
> instead of trapping, and GRAPH_UNITS reads 0x200000201 instead of 0.
>
> The cause was found and this patch and commit message were written with
> the help of an AI coding assistant; the testing above was done on real
> hardware.
>
> Signed-off-by: Jan van der Lugt <janlugt@gmail.com>

[Severity: Low]
This looks like a bug fix for the lazy GR oneinit change that moved
unit-count setup out of probe time.  Should this include:

  Fixes: c85ee6ca7959 ("drm/nouveau/gr: convert to new-style nvkm_engine")

> diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/no=
uveau/nouveau_abi16.c
> index edf867c1fdcb0..0ce9494f2cece 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
> @@ -305,9 +305,21 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
>  	case NOUVEAU_GETPARAM_HAS_PAGEFLIP:
>  		getparam->value =3D 1;
>  		break;
> -	case NOUVEAU_GETPARAM_GRAPH_UNITS:
> -		getparam->value =3D gr ? nvkm_gr_units(gr) : 0;
> +	case NOUVEAU_GETPARAM_GRAPH_UNITS: {
> +		struct nvkm_engine *engine;
> +
> +		if (!gr) {
> +			getparam->value =3D 0;
> +			break;
> +		}
> +
> +		engine =3D nvkm_engine_ref(&gr->engine);

[Severity: Medium]
Does this bypass nouveau.noaccel=3D1 on non-GSP GPUs?

With nouveau.noaccel=3D1, nouveau_accel_init() returns early and leaves
drm->channel NULL while device->gr is still allocated.  Unlike
nouveau_abi16_ioctl_channel_alloc(), which rejects calls when
!drm->channel, NOUVEAU_GETPARAM is exposed with DRM_RENDER_ALLOW.

Any unprivileged render-node user can therefore trigger GR hardware
init, VRAM allocation, and MC reset despite noaccel.  Guarding this
path on drm->channel (even if switched to oneinit) would preserve the
noaccel policy.

> +		if (IS_ERR(engine))
> +			return PTR_ERR(engine);
> +		getparam->value =3D nvkm_gr_units(gr);
> +		nvkm_engine_unref(&engine);

[Severity: Medium]
Does taking and immediately dropping a GR engine reference bounce an
idle GR engine through full init, fini, and hardware reset on every
query?

When no GR channel is active, nvkm_engine_ref() runs full engine init
and nvkm_engine_unref() immediately calls nvkm_subdev_fini() and
nvkm_mc_reset().  Any runtime GR init failure also now fails the query.

On GP107/GP108 this hits an unconditional 50 ms msleep() in
gf100_gr_init_() and reloads falcons on every idle query, and on TU10x
GSP-RM r570 it creates and tears down the scrubber channel via RPCs.

Because gf100_gr_units() only reads fields populated in
gf100_gr_oneinit(), calling nvkm_subdev_oneinit(&gr->engine.subdev)
would initialize the unit counts once without cycling full engine
power-up and reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218215027.2148=
6-1-janlugt@gmail.com?part=3D2
