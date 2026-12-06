Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42317606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glL6lYfm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7C7210E36A;
	Sun,  6 Dec 2026 18:22:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7BE910E36A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 18:22:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B828F60600;
 Sun,  6 Dec 2026 18:22:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EACF1F0092B;
 Sun,  6 Dec 2026 18:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796581322;
 bh=sYjXSstcVvPfjSfUSlsJLtiVlR1N+CT0Tf2KHun3+/M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=glL6lYfmRLaBpzkS0Qwn/Zf6VGhGGoFn9ZnAlCXEDc2a4bjPKGjmbKgJyP6n2Q1+Z
 LYRJY9GZSrkPD93XVO3dLw2Ukw+aA5WOfKDsFcFz+mdtC6guyuUezawaA3iDs78L6N
 iZgOfIQHPvoA1MJwhZop8iLOAWUxxZ6t8pQUitUayHTUkXEn2/vqHV3RZJTYFo7GzT
 C8Z5DjVTYP59upf2SHmgJcFrwoROrtbdK9qvpSgeJcLpqlCcQZK8ozEnwvCdAFzilr
 AOng6h4HoFPXHmqORxy8miHAj/LLTTOEslPo5k7G0Q6A2dNYHMgqd/RfVLsEd6EEX5
 xcequEcGXuYxg==
Message-ID: <sashiko-outbox-252698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206180008.3847-2-muniquefeitoz4@gmail.com>
References: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
 <20261206180008.3847-1-muniquefeitoz4@gmail.com>
 <20261206180008.3847-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:22:01 +0000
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
- [Medium] drm/nouveau: valid PIXEL_DEPTH encodings misreported as 18
  bpp
- [Low] drm/nouveau: ADJ1000DIV1001 applied to VGA presets in
  head_state()
--

commit e908b965cb0dff285d3e206108a2358b44e30917
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds NVIF_HEAD_V0_STATE and nvif_head_state() to expose hardware
head timings, pixel clock, interlaced mode, sync polarities, and pixel depth
to the DRM client layer, and updates the per-chip head_state() callbacks to
decode those fields.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gb202.c
> index d0360610f9fad..6ec3a5fb40a9b 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c

[ ... ]

> @@ -106,20 +107,23 @@ gb202_head_state(struct nvkm_head *head, struct nvk=
m_head_state *state)

[ ... ]

>  	data =3D nvkm_rd32(device, 0x682004 + hoff);
> +	state->or.nhsync =3D !!(data & 0x00000004);
> +	state->or.nvsync =3D !!(data & 0x00000008);
>  	switch ((data & 0x000000f0) >> 4) {
>  	case 5: state->or.depth =3D 30; break;
>  	case 4: state->or.depth =3D 24; break;
>  	case 1: state->or.depth =3D 18; break;
>  	default:
>  		state->or.depth =3D 18;
> -		WARN_ON(1);
>  		break;
>  	}
>  }

[Severity: Medium]
Should the default branch here decode the remaining valid PIXEL_DEPTH
encodings instead of reporting them as 18 bpp?

Removing the WARN_ON(1) acknowledges that firmware can leave other valid
encodings in hardware, such as 36 bpp (12 bpc), 48 bpp (16 bpc), YUV 4:2:2
modes, or reset value 0 (BPP_16_422 on GV100+ and GB202+).  Falling through
to state->or.depth =3D 18 silently reports all of those as 6 bpc through
nvif_head_state(), making them indistinguishable from a real 18 bpp mode.

gf119_head_state() and gv100_head_state() have the same fallback to 18 bpp.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gf119.c
> index 83a1323600ae7..7f8b204da51d3 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c

[ ... ]

> @@ -438,9 +439,18 @@ gf119_head_state(struct nvkm_head *head, struct nvkm=
_head_state *state)
>  	data =3D nvkm_rd32(device, 0x640420 + hoff);
>  	state->vblanks =3D (data & 0xffff0000) >> 16;
>  	state->hblanks =3D (data & 0x0000ffff);
> -	state->hz =3D nvkm_rd32(device, 0x640450 + hoff);
> +	state->interlaced =3D (nvkm_rd32(device, 0x640408 + hoff) & 0x1) =3D=3D=
 1;
> +	data =3D nvkm_rd32(device, 0x640454 + hoff);
> +	mode =3D (data & 0x00300000) >> 20;
> +	data =3D nvkm_rd32(device, 0x640450 + hoff);
> +	hz =3D nvkm_head_clk_hz(state, mode, data & 0x7fffffff);
> +	if (data & BIT(31))
> +		hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +	state->hz =3D hz;

[Severity: Low]
Can this apply ADJ1000DIV1001 to the fixed VGA presets returned by
nvkm_head_clk_hz()?

When mode selects CLK_25 (25.175 MHz) or CLK_28 (28.322 MHz), the frequency
register is meaningless and CLK_25 is already 25.2 MHz * 1000/1001.  If
firmware or a prior mode left BIT(31) set in 0x640450, scaling hz after
nvkm_head_clk_hz() reports a low clock to nvif_head_state() and the PLL cod=
e.

Applying the 1000/1001 adjustment only to the custom frequency before calli=
ng
nvkm_head_clk_hz() would avoid this.  nv50_head_state() has the same issue
with BIT(24) on 0x610ad0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206180008.3847=
-1-muniquefeitoz4@gmail.com?part=3D1
