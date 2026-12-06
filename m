Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5406606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWYK/k3p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10F9010E3BF;
	Sun,  6 Dec 2026 17:05:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D76CB10E3BF
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 17:05:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 962A943E67;
 Sun,  6 Dec 2026 17:05:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E851F0092B;
 Sun,  6 Dec 2026 17:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796576714;
 bh=C90W4dI81jieRTV2yC+MRR+igcJh4uhF9Grpmlf0V6M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VWYK/k3p8qxxQpcD5/Nh87LR1ga1QpuBK4xiXcKTSbZd1SqSniUcf4QuiaVqMPo9j
 FTlTMDMJ737S98qeLbauyAq4+YpjivguS1DFYkQPCvEFq8rWQOJfNP1YkiPC7rEbPL
 RMyxIKXB2rutD58esGEyh/Ncm81cLLjZLD0eDnsJXcorFjIu4sO1UhbQk42GHyWM/L
 kU4aI2nvM3M/35iFVxY3mIGyIu2trc1lxAow7Rg9t/u9liewIJvD/0sYr3dAXzkU4r
 JOPlRJsy4rOKCZY2OjnEbmwaJYDqwWBk1UvkMLagn52spvKxFxWtvBni/fIxZCUbbv
 9tQtK07xIDWNg==
Message-ID: <sashiko-outbox-252603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206164116.172555-2-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:05:13 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau/disp: gf119_head_state() ignores pixel clock MODE
  presets
- [Medium] drm/nouveau: nv50_head_state() decodes zeroed clock reg as
  25.175 MHz
- [Medium] drm/nouveau: gf119_head_state() ignores
  PIXEL_CLOCK_CONFIGURATION_MODE
- [Low] drm/nouveau/nvif: commit message omits several head readout
  changes
--

commit 92b898d2dde7309089f113a746c0fe27e301abb6
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

> drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback
>
> Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
> timings and pixel clock already read by nvkm_head_func.state() to the
> DRM client layer.
>
> Widen nvkm_head_state.hz to 64 bits for Blackwell+ clocks, mask and
> apply the ADJ1000DIV1001 bit in gf119_head_state()/gv100_head_state(),
> and drop the spurious WARN_ON(1) on valid non-18/24/30-bit PIXEL_DEPTH
> encodings during firmware readout.
>
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

[Severity: Low]
This isn't a bug, but the commit message omits interlaced readout across
nv50, gf119, gv100, and gb202 (and struct nvif_head_state), CLK_25/CLK_28
and ADJ1000DIV1001 decoding in nv50_head_state(), and reading the upper 4
clock bits from 0x6820c0 plus ADJ1000DIV1001 in gb202_head_state().

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gf119.c
> index 83a1323600ae7..a0c6332e06d20 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> @@ -438,7 +438,15 @@ gf119_head_state(struct nvkm_head *head, struct nvkm=
_head_state *state)
>  	data =3D nvkm_rd32(device, 0x640420 + hoff);
>  	state->vblanks =3D (data & 0xffff0000) >> 16;
>  	state->hblanks =3D (data & 0x0000ffff);
> -	state->hz =3D nvkm_rd32(device, 0x640450 + hoff);
> +	state->interlaced =3D (nvkm_rd32(device, 0x640408 + hoff) & 0x1) =3D=3D=
 1;
> +	data =3D nvkm_rd32(device, 0x640450 + hoff);
> +	{
> +		u64 hz =3D data & 0x7fffffff;
> +
> +		if (data & BIT(31))
> +			hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +		state->hz =3D hz;
> +	}

[Severity: Medium]
Should gf119_head_state() also check
NV907D_HEAD_SET_PIXEL_CLOCK_CONFIGURATION (0x640454 + hoff) bits 21:20 for
the CLK_25 and CLK_28 presets, like nv50_head_state() does?

On GF119 through GP10x, hardware ignores HEAD_SET_PIXEL_CLOCK_FREQUENCY when
MODE is CLK_25 (0) or CLK_28 (1) rather than CLK_CUSTOM (2).  When VBIOS or
UEFI leaves a head in a VGA preset mode, reading only 0x640450 + hoff
returns 0 Hz or a stale clock, breaking firmware mode readback.

When adding MODE decoding here, it should also avoid returning 25175000 Hz
when !state->htotal || !state->vtotal so the if (khz) guard in
nv50_disp_super_2_1() stays intact.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/disp/nv50.c
> index 03a5f88a4b993..f7abf9e366d00 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> @@ -421,7 +424,21 @@ nv50_head_state(struct nvkm_head *head, struct nvkm_=
head_state *state)
>  	data =3D nvkm_rd32(device, 0x610b00 + hoff);
>  	state->vsynce =3D (data & 0xffff0000) >> 16;
>  	state->hsynce =3D (data & 0x0000ffff);
> -	state->hz =3D (nvkm_rd32(device, 0x610ad0 + hoff) & 0x003fffff) * 1000;
> +	data =3D nvkm_rd32(device, 0x610ad0 + hoff);
> +	switch ((data & 0x00c00000) >> 22) {
> +	case 0:
> +		hz =3D 25175000;
> +		break;
> +	case 1:
> +		hz =3D 28322000;
> +		break;
> +	default:
> +		hz =3D (u64)(data & 0x003fffff) * 1000;
> +		break;
> +	}
> +	if (data & BIT(24))
> +		hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +	state->hz =3D hz;
>  }

[Severity: Medium]
Can this decode a zeroed 0x610ad0 register on an unconfigured or reset head
as 25175000 Hz instead of 0?

When detaching an active firmware head against a zeroed assembly state
cache, NV50 raises supervisor 2.1 and nv50_disp_super_2_1() relies on
head->asy.hz being 0 (from commit b98e3f5c9e42 ("drm/nv50/disp: synchronise
display right after init")) to skip nvkm_devinit_pll_set().

Returning 25175000 Hz for case 0 defeats that if (khz) guard, spuriously
reprogramming PLL_VPLL0 + head->id during teardown, and makes
nvif_head_state() report 25.175 MHz on an inactive head.  Zeroing state->hz
when !state->htotal || !state->vtotal would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164116.1725=
55-1-muniquefeitoz4@gmail.com?part=3D1
