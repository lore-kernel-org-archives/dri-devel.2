Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B33606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaBTPMY/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F21A510E447;
	Sun,  6 Dec 2026 21:12:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C57110E447
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 21:12:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BBF4943E42;
 Sun,  6 Dec 2026 21:12:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5E61F0092B;
 Sun,  6 Dec 2026 21:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796591540;
 bh=EX4jNMRAyiH/9i6sD4MsNxZYB9DR/zHQrZ4wGzQsij0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gaBTPMY/XB1Ll5+w6RLUSfjB8Y5daVks3TSNzENCZOMgnvLMMGiFa1OoIn+sKopsE
 WwsfbgS61hjLIaH9bOdTVZu34zuV4cytHOVGsHRfEYuMc0YOCvIiHQt2GJ+fw2zhEK
 uNmqQkQYhX0+Ovz9AMpE/FSr4HK+WiJ6Cl2JXKythOibKGq7RtJJejOJhT2LgpdAwz
 DfKI/741HTC51I3IpfTWQBcLxLmY6RuP85tdYiRAAWX2LQa6Jq7CtA9sPJd9X89t0f
 J4FOu0sQuhP9L5w7pPIYJk49+TZ9mHOqv5IFeXHG9goFoDfFQB0bbei+389nnDBbDq
 VeGfYa4sPwj5w==
Message-ID: <sashiko-outbox-252861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206205322.6106-2-muniquefeitoz4@gmail.com>
References: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
 <20261206205322.6106-1-muniquefeitoz4@gmail.com>
 <20261206205322.6106-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:12:20 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: extra BAR0 reads in head->func->state() on vblank
  hardirq
--

commit 562dcc791223cf94d6b7df1d746ddc817f844c92
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds the NVIF_HEAD_V0_STATE method and nvif_head_state() to
expose armed head timings, pixel clock, interlaced state, sync polarities,
and output depth from nvkm_head_func.state(), and updates the NV50 through
GB202 head state readback callbacks to populate those fields.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gb202.c
> index d0360610f9fad..530d79d05f9b4 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c

[ ... ]

> @@ -106,21 +107,59 @@ gb202_head_state(struct nvkm_head *head, struct nvk=
m_head_state *state)
>  	data =3D nvkm_rd32(device, 0x682070 + hoff);
>  	state->vblanks =3D (data & 0xffff0000) >> 16;
>  	state->hblanks =3D (data & 0x0000ffff);
> -	/* Bit 31 is ADJ1000DIV1001, not a HERTZ bit. We don't have enough bits
> -	 * to add the full clock in hz on Blackwell (35 bits), but state->hz
> -	 * is unused and obsolete under GSP so this is fine.
> -	 */
> -	state->hz =3D nvkm_rd32(device, 0x68200c + hoff) & 0x7fffffff;
> +	state->interlaced =3D (nvkm_rd32(device, 0x682008 + hoff) & 0x3) =3D=3D=
 1;
> +	lo =3D nvkm_rd32(device, 0x68200c + hoff);
> +	hi =3D nvkm_rd32(device, 0x6820c0 + hoff);
> +	hz =3D (u64)(hi & 0xf) << 31 | (lo & 0x7fffffff);
> +	if (lo & BIT(31))
> +		hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +	state->hz =3D hz;

[Severity: Low]
Should the extra BAR0 reads and 64-bit division in head->func->state() be
kept out of the vblank scanoutpos path?

nvkm_uhead_mthd_scanoutpos() calls head->func->state(head, &head->arm) on
every vblank interrupt (nvkm_intr() -> ... -> drm_handle_vblank() ->
nouveau_display_scanoutpos_head()) and only uses the six raster timing
fields, discarding interlaced, hz, sync polarities, and depth.

Across nv50_head_state(), gf119_head_state(), gv100_head_state(), and
gb202_head_state(), this adds 1 to 2 uncached BAR0 reads plus a 64-bit
division on fractional refresh-rate modes while device->intr.lock is held
and GPU interrupts are unarmed, increasing hardirq latency on every vblank.

Splitting out a lightweight raster-timing helper for
nvkm_uhead_mthd_scanoutpos() would avoid this overhead in hardirq context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206205322.6106=
-1-muniquefeitoz4@gmail.com?part=3D1
