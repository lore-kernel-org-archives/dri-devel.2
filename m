Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B099606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 22:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/wvM7mq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72E3C10E204;
	Sun,  6 Dec 2026 22:22:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05C4810E204
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 22:22:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8723843BB1;
 Sun,  6 Dec 2026 22:22:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57DA91F00A07;
 Sun,  6 Dec 2026 22:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796595740;
 bh=2qPJ4Yil4FiDdF1kq2674A6bTTZvjyCeJxLHv4mWAI4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d/wvM7mqNJI7qEyspFZCTrVO5xfDQ4dtNA0b2SCTtOyREntc4a6CaDmjrWsf27hDs
 EJT7GnvNON+nKqvZqLvEJ0ES+oqEQEveSLM/oUWxm9oH6/cKmYtW9MQkmnx5qCD74M
 an8ppXzTGWphdZZxHQQN5IytekyNZWbaaWn0ChE9QxANsKQZAxVghVIQpRU4zp3Egl
 3a8xYJFtxxC8dB+9BiXrfnTdUpdm/ooaj8yQssW28dkKSY6dRZucqs9cLmbQ+oBlCX
 72E8tozdRGQZAPc6+Hq3s2dpxi74dZFWseFv1ntD7ikSF90Z2zQKGsS6d6eMZpkpaU
 kfqUUol1UKYKQ==
Message-ID: <sashiko-outbox-252954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206215645.7569-3-muniquefeitoz4@gmail.com>
References: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
 <20261206215645.7569-1-muniquefeitoz4@gmail.com>
 <20261206215645.7569-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:22:19 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/nouveau: nv50_display_read_hw_or_state() omits
  head->func->display_id()
- [High] drm/nouveau: nv50_display_read_hw_or_state() routes PIOR to
  sor->ctrl()
- [Medium] drm/nouveau: peek inherit in nv50_display_read_hw_or_state()
  leaks GSP SOR
- [Medium] drm/nouveau: pre-GF119 DP inherit seeds SOR PIXEL_DEPTH as 0
- [Low] drm/nouveau: nv50_head_read_hw_mode() allows blankus u32
  overflow/truncation
--

commit ef11dc5ceb1c1743bf5afb42d0d6c5f779a910a5
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reads back hardware head timings during probe in
nv50_display_read_hw_or_state() to populate the inherited CRTC mode,
atomic head state, and core channel assembly state, and programs
HEAD_SET_HEAD_USAGE_BOUNDS during core init on Volta through Ada.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..4cb7dea2ae7bb 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2696,40 +2697,173 @@ nv50_display_fini(struct drm_device *dev, bool r=
untime, bool suspend)

[ ... ]

> +	/* nv50_head_atomic_check_mode() needs at least two lines of vertical
> +	 * blanking to compute a non-negative blanking duration.
> +	 */
> +	if (vtotal < vdisplay + 2)
> +		return -EINVAL;
> +
> +	hsync_start =3D hw.htotal - hw.hblanke - 1;
> +	hsync_end =3D hsync_start + hw.hsynce + 1;
> +	vsync_start =3D vtotal - hw.vblanke - 1;
> +	vsync_end =3D vsync_start + hw.vsynce + 1;
> +
> +	if (hsync_end > hw.htotal || vsync_end > vtotal)
> +		return -EINVAL;
> +
> +	/* drm_calc_timestamping_constants() uses signed 32-bit arithmetic. */
> +	clock =3D DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
> +	frame_size =3D (u64)hw.htotal * vtotal;
> +	if (!clock || clock > INT_MAX || frame_size > INT_MAX ||
> +	    div_u64(frame_size * 1000000ULL, clock) > INT_MAX)
> +		return -EINVAL;

[Severity: Low]
Does this validation prevent the vertical blanking duration calculation in
nv50_head_atomic_check_mode() from overflowing?

drivers/gpu/drm/nouveau/dispnv50/head.c:nv50_head_atomic_check_mode() {
	...
	blankus =3D (m->v.active - mode->crtc_vdisplay - 2) * m->h.active;
	blankus *=3D 1000;
	blankus /=3D mode->crtc_clock;
	m->v.blankus =3D blankus;
	...
}

The checks here allow (vtotal - vdisplay - 2) * hw.htotal to exceed
U32_MAX / 1000, overflowing the 32-bit unsigned multiplication blankus *=3D=
 1000,
and also allow blankus to exceed U16_MAX before narrowing into u16
m->v.blankus (and 12 bits in head507d_mode()).  This contradicts the commit
message claim that the readout validation prevents vertical blanking durati=
on
overflow.

[ ... ]

> +	/* Take the output depth from what the head is actually scanning out
> +	 * rather than from the connector, whose display_info and DP link
> +	 * parameters are not yet valid this early in probe.  Heads before
> +	 * GF119 don't report a depth: assume 8bpc and leave the OR depth to
> +	 * be set by the encoder.
> +	 */
> +	switch (hw.depth) {
> +	case 30:
> +		armh->or.bpc =3D 10;
> +		armh->or.depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH=
_BPP_30_444;
> +		break;
> +	case 24:
> +		armh->or.bpc =3D 8;
> +		armh->or.depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH=
_BPP_24_444;
> +		break;
> +	case 18:
> +		armh->or.bpc =3D 6;
> +		armh->or.depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH=
_BPP_18_444;
> +		break;
> +	default:
> +		armh->or.bpc =3D 8;
> +		armh->or.depth =3D 0;
> +		break;
> +	}

[Severity: Medium]
On pre-GF119 GPUs with DisplayPort (G94 through MCP89), does setting
armh->or.depth to 0 misprogram SOR_SET_CONTROL.PIXEL_DEPTH on the first
non-modeset commit?

On those chips, nv50_head_state() always reports hw.depth as 0 because pixel
depth lives in SOR_SET_CONTROL rather than per-head registers.
nv50_display_read_hw_or_state() then passes armh directly to sor507d_ctrl(),
which writes NV837D_SOR_SET_CONTROL_PIXEL_DEPTH_DEFAULT (0) into the core
assembly state instead of the firmware-armed 24bpp or 30bpp depth.

When the first non-modeset commit updates the core channel, it commits
PIXEL_DEPTH =3D 0 (which nv50_pior_depth() maps to 18bpp) while the DP link=
 and
sink remain at the firmware depth.  If the armed-vs-assembly SOR_SET_CONTROL
mismatch triggers EVO supervisor 2.2, nv50_disp_super_2_2_dp() also divides
by ior->dp.nr and ior->dp.bw, both still 0 before nvkm_dp_train() runs.

[ ... ]

> +	ret =3D nv50_outp_inherit(dev, outp, true, &info);
>  	if (ret < 0)
>  		return;

[ ... ]

> @@ -2758,14 +2892,66 @@ nv50_display_read_hw_or_state(struct drm_device *=
dev, struct nv50_disp *disp,

[ ... ]

> +	if (!armh->state.active) {
> +		ret =3D nv50_head_read_hw_mode(crtc, armh, &info);
> +		if (ret) {
> +			drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
> +				 crtc->name, ret);
> +			return;
> +		}
> +		enable_head =3D true;
> +	}

[Severity: Medium]
Can returning early after the peek-mode nv50_outp_inherit() call leak an SOR
in disp->rm.assigned_sors on GSP-RM GPUs?

nvkm_uoutp_mthd_inherit() calls outp->func->inherit(outp) before checking
args->v0.peek, and r535_outp_inherit() unconditionally sets BIT(ior->id) in
disp->rm.assigned_sors.  If nv50_head_read_hw_mode() fails and this function
returns without acquiring outp, r535_outp_release() never runs to clear that
bit, so r535_outp_acquire() permanently excludes that SOR via
ctrl->sorExcludeMask for the lifetime of the driver.

[ ... ]

> +	mutex_lock(&disp->mutex);
> +	if (enable_head) {
> +		nv50_head_flush_set(nv50_head(crtc), armh);
> +		armh->set.mask =3D 0;
> +	}
> +	switch (outp->dcb->type) {
> +	case DCB_OUTPUT_TMDS:
> +	case DCB_OUTPUT_DP:
> +	case DCB_OUTPUT_LVDS:
> +		if (disp->core->func->sor)
> +			disp->core->func->sor->ctrl(disp->core, outp->outp.or.id,
> +						    outp->ctrl, armh);
> +		break;
> +	case DCB_OUTPUT_ANALOG:
> +		if (disp->core->func->dac)
> +			disp->core->func->dac->ctrl(disp->core, outp->outp.or.id,
> +						    outp->ctrl, armh);
> +		break;
> +	default:
> +		break;
> +	}

[Severity: High]
Should this switch on outp->outp.info.type instead of outp->dcb->type?

On NV50-family GPUs, off-chip TMDS and DP outputs use NVIF_OUTP_PIOR while
still carrying DCB_OUTPUT_TMDS or DCB_OUTPUT_DP in outp->dcb->type.  Routing
them to disp->core->func->sor->ctrl() leaves PIOR_SET_CONTROL unseeded (so
the first non-modeset commit detaches and blanks the active display) and
writes SOR_SET_CONTROL for an unrelated SOR, or an out-of-range SOR index
when the PIOR id is 2 since NV50 has 3 PIORs and only 2 SORs.

> +	PUSH_KICK(&disp->core->chan.push);
> +	mutex_unlock(&disp->mutex);

[Severity: High]
Does this also need to call head->func->display_id(nv50_head(crtc),
BIT(outp->outp.id)) before kicking the core channel on Turing and later GPU=
s?

In nv50_sor_atomic_enable(), head->func->display_id() is pushed into the co=
re
channel assembly state alongside SOR_SET_CONTROL on headc57d and headca7d.
Because core->assign_windows is true after init, the first non-modeset atom=
ic
commit flushes the core channel with an active head attached to an SOR while
HEAD_SET_DISPLAY_ID remains at 0, breaking display-ID association with GSP-=
RM
and hardware display state validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206215645.7569=
-1-muniquefeitoz4@gmail.com?part=3D2
