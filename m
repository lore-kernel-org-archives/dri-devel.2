Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86702606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+KhDUZk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA6B310EB07;
	Mon,  7 Dec 2026 01:38:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7ED8710EB07
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:38:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4078A40C3D;
 Mon,  7 Dec 2026 01:38:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116901F0093B;
 Mon,  7 Dec 2026 01:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796607502;
 bh=cwhNj6H+9/EfqNEnfOjRqmZrWun0HOcwnefpU0sYfN0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=k+KhDUZkcF6Qly82tT1wgx0W4kcHnTSNsRt6hmSWOGyedE+elYG69TxlFg+7m96u/
 Y7rAFM4SVqk/BRjPQPm00jibBfhVxpUqgfnV7fyJbuE4L8Dv7VuasiWQFUaq9IUUD7
 fnUkyGlHEn43y6CIPmTnMcnZZGBG23I7sumuY0++0jjCgv/xyOTaCg4HZs+Mb8PEMQ
 20cXYZESeFs4of4uLs3nnsBTpGWJ7Xn9oJDUrAYZhrC0SQ7aCUycmja8bexKuaEB0F
 y8+qWnKBUYDaYgFFgHFd5OfnrpJISDc3TH678iwRK4TfkjZ8o97fA3XNu/Xlq0jiU4
 yznRKi6dCwRfg==
Message-ID: <sashiko-outbox-253089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207010725.4103-3-muniquefeitoz4@gmail.com>
References: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
 <20261207010725.4103-1-muniquefeitoz4@gmail.com>
 <20261207010725.4103-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:38:21 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/nouveau: inherited core seeding breaks HDMI 2.0 and DP on
  SV1/SV2
- [High] drm/nouveau: inherited LVDS panels get wrong IED flags and SOR
  divider on SV2
- [Medium] drm/nouveau: nv50_head_or_depth() maps 4:2:2 24bpp and
  18_444NP to 4:4:4
--

commit 539130f154cec4f2e43428edbee2f6af26455264
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reconstructs CRTC mode timings and private head state when
inheriting active firmware outputs on probe, seeds the core channel
assembly state, and programs HEAD_SET_HEAD_USAGE_BOUNDS at init on Volta
through Ada.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 188d929448785..2295ec8630af8 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2696,45 +2697,196 @@ nv50_display_fini(struct drm_device *dev, bool r=
untime, bool suspend)
>  		cancel_work_sync(&drm->hpd_work);
>  }
> =20
> -static inline void
> -nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *=
disp,
> -			      struct nouveau_encoder *outp)
> +static int
> +nv50_head_or_depth(u8 depth, u8 *bpc, u8 *or_depth)
>  {
> -	struct drm_crtc *crtc;
> -	struct drm_connector_list_iter conn_iter;
> -	struct drm_connector *conn;
> -	struct nv50_head_atom *armh;
> -	const u32 encoder_mask =3D drm_encoder_mask(&outp->base.base);
> -	bool found_conn =3D false, found_head =3D false;
> -	struct nvif_outp_inherit_info info;
> -	u8 proto;
> -	int head_idx;
> +	switch (depth) {
> +	case 30:
> +		*bpc =3D 10;
> +		*or_depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_=
30_444;
> +		return 0;
> +	case 24:
> +		*bpc =3D 8;
> +		*or_depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_=
24_444;
> +		return 0;
> +	case 18:
> +		*bpc =3D 6;
> +		*or_depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_=
18_444;
> +		return 0;

[Severity: Medium]
Can nv50_head_or_depth() reprogram a firmware YUV 4:2:2 24bpp head into
BPP_24_444?

nvkm_disp_pixel_depth() collapses both encoding 4 (BPP_24_422) and
encoding 5 (BPP_24_444) to scalar depth 24, and gb202_head_state()
similarly collapses BPP_18_444NP and BPP_18_444 to depth 18.  Because
nv50_head_or_depth() maps 24 and 18 unconditionally to 4:4:4 rather than
returning -EINVAL, the first non-modeset commit flushes BPP_24_444 onto a
4:2:2 pipeline (or BPP_18_444 onto BPP_18_444NP on GB202), corrupting
colors or losing sync until a full modeset.

[ ... ]

> +	/* Seed the core channel assembly state with the inherited head and OR
> +	 * configuration so the first non-modeset atomic commit (e.g. fbcon or
> +	 * plymouthd) does not flush reset/zeroed raster timings to hardware.
> +	 */
> +	mutex_lock(&disp->mutex);
> +	nv50_head_flush_set(nv50_head(crtc), armh);
> +	armh->set.mask =3D 0;
> +	switch (outp->outp.info.type) {
> +	case NVIF_OUTP_SOR:
> +		if (disp->core->func->sor)
> +			disp->core->func->sor->ctrl(disp->core, outp->outp.or.id,
> +						    outp->ctrl, armh);

[Severity: High]
Can seeding the core assembly state here break inherited HDMI 2.0 and
DisplayPort outputs on bare-metal GPUs?

Installing the read-back mode makes the first non-modeset commit (such as
fbcon) skip nv50_sor_atomic_enable(), leaving sor->tmds.high_speed false
on HDMI 2.0 (>340 MHz) and ior->dp.nr / ior->dp.bw zeroed on DisplayPort.
Meanwhile, nv50_head_flush_set() writes assembly values that routinely
differ from firmware armed state (for example, head907d_mode() forces
CLK_CUSTOM, clears ADJ1000DIV1001, and rounds the clock to kHz), so the
first core update triggers Supervisor 1/2/3.

On HDMI 2.0, gf119_sor_clock() (and ga102_sor_clock()) then reads
sor->tmds.high_speed =3D=3D false and reprograms the SOR TMDS clock speed a=
nd
divider for low-speed TMDS, breaking the display clock.  On DisplayPort,
SV1/SV2 run the OffInt1/OffInt2 VBIOS IED scripts while
nv50_disp_super_2_2_dp() returns early on zeroed ior->dp.nr/bw, leaving
the link untrained without DP watermark or audio setup.

[Severity: High]
Does this also corrupt dual-link or 8-bpc inherited LVDS panels when
Supervisor 1/2/3 fires?

Because the first non-modeset commit skips nv50_sor_atomic_enable() and
nvif_outp_lvds(), outp->lvds.valid remains false.  During Supervisor 1 on
bare-metal NV50 through GV100 GPUs, nv50_sor_state() (and the
g94/gf119/gv100 equivalents) hardcode state->link =3D 1 for LVDS and
*_head_state() leaves state->or.depth at 0 or 18.

nv50_disp_super_2_2() skips its LVDS override when outp->lvds.valid is
false, so nv50_disp_super_ied_on() runs the 18-bit single-link VBIOS IED
script and nv50_sor_clock() / gf119_sor_clock() overwrites the SOR clock
divider bits to single-link, blanking or corrupting the panel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207010725.4103=
-1-muniquefeitoz4@gmail.com?part=3D2
