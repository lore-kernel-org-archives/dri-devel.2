Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24255606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY6f+hjp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 850F010E619;
	Mon,  7 Dec 2026 18:28:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA2C310E619
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:28:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CA192620A9;
 Mon,  7 Dec 2026 18:28:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714FF1F00936;
 Mon,  7 Dec 2026 18:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796668127;
 bh=eqQ0gvtLgEIo6YgQJgkeKUt84Bv3N6KFo1ZDKtIk6K8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aY6f+hjpYBH/JeDZWyO9raOU0v6O0fldYMyudJ7G/XM8KCe65t0earrsMXYwgun+N
 hk9vcFDkorrtxoRMRv5vZ9Vr3cNk5ilxmdC4QLvDB4iZRCWHTgERiqGcrFWqEATx8c
 vapWzrvjFI+y+pMqv+EpTnjnYiP/aL1D2U+JyeSiO6D4T9QpzZSQbQiFv42Q7zSlr5
 La1q3eJIeWLQ4BdfpiiVSysm8UfVwAcdFppnU5vDabXeXrghA/FEwHn3FoxcBDzx92
 s//t4GfsollRnW79WRlcS0+6sCq/w+oh+W5zmSpNqEt8jzh5bDt+0/hnDi8j8rYByY
 TrJF2p0PWde2Q==
Message-ID: <sashiko-outbox-254730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207170313.11255-2-muniquefeitoz4@gmail.com>
References: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
 <20261207170313.11255-1-muniquefeitoz4@gmail.com>
 <20261207170313.11255-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:28:47 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau: nv50_disp_super_2_2() unconditionally sets
  tmds.high_speed
- [Medium] drm/nouveau: pre-GF119 OR state maps BPP_24_422 to 24 bpp
  like BPP_24_444
- [Low] drm/nouveau: commit message omits supervisor 2.2 DP and TMDS
  changes
- [Low] drm/nouveau: brittle GSP check and undocumented
  nvif_outp_inherit fields
--

commit 9a10d7a84e6f08861c82f151890b0cb7d0432adf
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

> drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback
>
> Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
> timings and pixel clock already read by nvkm_head_func.state() to the
> DRM client layer, together with the scanout structure (interlaced or
> progressive), the sync polarities and the output pixel depth.
>
> To make the readout usable without regressing runtime paths:
> - split out a lightweight nvkm_head_func.timing() callback for
>   nvkm_uhead_mthd_scanoutpos() so vblank hardirq only performs the
>   existing raster timing BAR0 reads without extra clock/OR reads or
>   64-bit divisions;
> - widen nvkm_head_state.hz to 64 bits for Blackwell's 35-bit pixel
>   clock, read the upper bits and ADJ1000DIV1001 in gb202_head_state(),
>   and use div_u64() on it in nv50.c so 32-bit builds still link;
> - apply ADJ1000DIV1001 only to custom pixel clocks in nv50, gf119 and
>   gv100 head state, computing the clock and depth_valid in local
>   variables before single stores so concurrent readers cannot race;
> - decode the pixel clock MODE field (CLK_25/CLK_28/CLK_CUSTOM) on nv50
>   and gf119, reporting 0 Hz for a head without a raster so that
>   nv50_disp_super_2_1() keeps skipping PLL programming for it;
> - read the interlaced state on all chips, and all valid PIXEL_DEPTH
>   encodings and sync polarities on gf119 and later;
> - expose sync polarities from pre-GF119 DAC/SOR/PIOR state and add a
>   peek mode to nvif_outp_inherit_*() so callers can validate head state
>   before acquiring the IOR;
> - drop the spurious WARN_ON(1) on valid PIXEL_DEPTH encodings that can
>   be seen when reading back firmware state.
>
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

[Severity: Low]
Should the commit message also describe the two supervisor 2.2 changes in
nv50.c?

nv50_disp_super_2_2_dp() adds an early return when !ior->dp.nr || !ior->dp.=
bw,
and nv50_disp_super_2_2() now updates ior->tmds.high_speed before calling
ior->func->clock(ior).  Neither behavioral change nor its rationale is
mentioned in the changelog.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/disp/nv50.c
> index 03a5f88a4b993..eb3e7162e3c30 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c

[ ... ]

> @@ -246,6 +250,10 @@ nv50_sor_state(struct nvkm_ior *sor, struct nvkm_ior=
_state *state)
>  	}
> =20
>  	state->head =3D ctrl & 0x00000003;
> +	state->sync_valid =3D true;
> +	state->nhsync =3D !!(ctrl & BIT(12));
> +	state->nvsync =3D !!(ctrl & BIT(13));
> +	state->depth =3D nvkm_disp_pixel_depth((ctrl & 0x000f0000) >> 16);
>  }

[Severity: Medium]
Can nv50_sor_state() (and likewise nv50_pior_state() and g94_sor_state())
misclassify BPP_24_422 as BPP_24_444 on pre-GF119 GPUs?

nvkm_disp_pixel_depth() returns 24 for both encoding 4 (BPP_24_422) and
encoding 5 (BPP_24_444), and returns 0 for both PIXEL_DEPTH_DEFAULT and
reserved encodings.  Unlike gf119_head_state(), gv100_head_state(), and
gb202_head_state(), pre-GF119 OR state does not clear depth for BPP_24_422
and struct nvif_outp_inherit_v0 has no depth_valid flag.

If firmware leaves a pre-GF119 TMDS SOR or PIOR active in BPP_24_422,
callers such as commit "drm/nouveau/dispnv50: read back hardware mode
timings on probe" will treat the reported depth of 24 as 8 bpc RGB 4:4:4
and program BPP_24_444 into the core channel until a full modeset.

[ ... ]

> @@ -1299,6 +1335,8 @@ nv50_disp_super_2_2(struct nvkm_disp *disp, struct =
nvkm_head *head)
>  		nv50_disp_super_2_2_dp(head, ior);
> =20
>  	/* OR-specific handling. */
> +	if (ior->type =3D=3D SOR && ior->asy.proto =3D=3D TMDS)
> +		ior->tmds.high_speed =3D khz > 340000;
>  	ior->func->clock(ior);
>  	if (ior->func->war_2)
>  		ior->func->war_2(ior);

[Severity: Medium]
Does setting ior->tmds.high_speed unconditionally here break Dual-Link DVI
and pre-GM200 TMDS modes above 340 MHz?

Previously ior->tmds.high_speed was only set in gm200_sor_hdmi_scdc() on
GM200+ HDMI outputs with SCDC.  Dual-Link DVI (ior->asy.link =3D=3D 3) spli=
ts
the pixel clock across two 1/10-ratio links and never uses HDMI 2.0 1/40
clocking, and GF119 through GM107 have no SCDC support.

With a custom or overclocked Dual-Link DVI mode above 340 MHz (or a
pre-GM200 GPU driven above 340 MHz via nouveau.hdmimhz), gf119_sor_clock()
and ga102_sor_clock() will program the HDMI 2.0 1/40 speed (0x14) and
div2 =3D 1, breaking display output.  Gating this on ior->asy.link !=3D 3 a=
nd
ior->func->hdmi && ior->func->hdmi->scdc would avoid misprogramming those
outputs.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/uoutp.c
> index 9887b3898505b..93514eb4544fa 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c

[ ... ]

> @@ -423,14 +423,23 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp, voi=
d *argv, u32 argc)

[ ... ]

>  	args->v0.or =3D ior->id;
>  	args->v0.link =3D ior->arm.link;
>  	args->v0.head =3D ffs(ior->arm.head) - 1;
>  	args->v0.proto =3D ior->arm.proto_evo;
> +	args->v0.sync_valid =3D ior->arm.sync_valid;
> +	args->v0.nhsync =3D ior->arm.nhsync;
> +	args->v0.nvsync =3D ior->arm.nvsync;
> +	args->v0.depth =3D ior->arm.depth;
> +	args->v0.gsp =3D outp->func->inherit !=3D nvkm_outp_inherit;
> =20
>  	return ret;
>  }

[Severity: Low]
Would checking !!outp->disp->rm.client.gsp be cleaner than comparing
outp->func->inherit !=3D nvkm_outp_inherit?

Other disp code (nvkm_outp_new_() and nvkm_uconn_uevent()) checks
disp->rm.client.gsp directly for GSP-RM mode, which will not break if a
future non-GSP backend overrides .inherit.

Also, the commit message does not mention the new depth and gsp fields
added to struct nvif_outp_inherit_v0 and struct nvif_outp_inherit_info.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207170313.1125=
5-1-muniquefeitoz4@gmail.com?part=3D1
