Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186E5606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyuVqo2c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5774510E47E;
	Mon,  7 Dec 2026 00:45:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E6C610E47E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 00:44:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4582041B5B;
 Mon,  7 Dec 2026 00:44:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 165C61F0093B;
 Mon,  7 Dec 2026 00:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796604296;
 bh=pQUpcpFKHT4HnBm0J6CN/hcMIbQvIYXoYlQLVL802AY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SyuVqo2cSzIRh7Dp3Osyd0/r4XhrN0I1HG0IhxHfKd9901nGWCyyiM1gvnDBf2lPb
 DoVltL9ayI8a//P+mMRuaxPsCjyyOdQ94ogrbWWeUQg9iM3JhBV0QsXbpyIKn88c/+
 bE2uxMIv7APBd9Qm478n7DRg9xj5UVz9abJwxiFuk1IxOnPFuIxaI2Hak2hXGt4quz
 oreuEmPjpWfFCUmU1qEOp46XCsWMkjl5/TP2pR3EHP3esbb9hrvyFV3yTPk6CEhl04
 sCedhm70cAr+4V4u700cIQq6EAjiRSdSXCOqsTlDh99vJBfy7T8gIghfyT/rI6ZRNv
 cWR+ORvZdXSjA==
Message-ID: <sashiko-outbox-253072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207001617.7384-3-muniquefeitoz4@gmail.com>
References: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
 <20261207001617.7384-1-muniquefeitoz4@gmail.com>
 <20261207001617.7384-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 00:44:55 +0000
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
- [High] drm/nouveau: uninitialized DP/LVDS link state on inherited core
  UPDATE
- [Medium] drm/nouveau: cloned firmware heads fail DRM possible_clones
  validation
- [Medium] drm/nouveau: nv50_head_read_hw_mode() rejects Blackwell
  >2.147 GHz clocks
- [Medium] drm/nouveau: cloned SOR inheritance overwrites
  HEAD_SET_DISPLAY_ID slot 0
- [Medium] drm/nouveau: cloned pre-GF119 ORs reuse first OR depth for
  DEFAULT/invalid
--

commit 38fac63142c9305f5d62013eade2504962220aea
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reconstructs the DRM mode, private head state, timestamping
constants, and core channel assembly state when inheriting active firmware
display outputs on probe, and initializes head usage bounds on Volta
through Ada.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 188d929448785..bebf8744fd6a2 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2696,45 +2697,196 @@ nv50_display_fini(struct drm_device *dev, bool r=
untime, bool suspend)

[ ... ]

> +	/* drm_calc_timestamping_constants() uses signed 32-bit arithmetic,
> +	 * nv50_head_atomic_check_mode() computes u32 blankus before narrowing
> +	 * to u16 m->v.blankus, and GF119+ HERTZ is a 31-bit field.
> +	 * PIOR runs the head at 2x the display pixel clock.
> +	 */
> +	clock =3D DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
> +	mode_clock =3D is_pior ? DIV_ROUND_CLOSEST_ULL(hw.hz, 2000) : clock;
> +	frame_size =3D (u64)hw.htotal * vtotal;
> +	blank_px =3D (u64)(vtotal - vdisplay - 2) * hw.htotal;
> +	if (!clock || !mode_clock || clock > INT_MAX / 1000 ||
> +	    frame_size > INT_MAX ||
> +	    div_u64(frame_size * 1000000ULL, mode_clock) > INT_MAX ||
> +	    blank_px > U32_MAX / 1000 ||
> +	    div_u64(blank_px * 1000ULL, clock) > U16_MAX)
> +		return -EINVAL;

[Severity: Medium]
Does the clock > INT_MAX / 1000 check reject valid pixel clocks on
Blackwell?

gb202_head_state() reads a 35-bit pixel clock and headca7d_mode() programs
frequencies above 2.147 GHz using HEAD_SET_PIXEL_CLOCK_FREQUENCY_HI.  On a
Blackwell system booted in a high-bandwidth mode such as 8K@60Hz, this
check returns -EINVAL and leaves the CRTC inactive instead of inheriting
the mode.

[ ... ]

> @@ -2763,14 +2915,90 @@ nv50_display_read_hw_or_state(struct drm_device *=
dev, struct nv50_disp *disp,

[ ... ]

> +	armh->state.encoder_mask |=3D encoder_mask;
> +	armh->state.connector_mask |=3D drm_connector_mask(conn);

[Severity: Medium]
Will accumulating multiple encoders onto armh->state.encoder_mask break
subsequent modesets on cloned firmware heads?

nv50_display_create() sets possible_clones =3D 0 on every encoder, which
fixup_encoder_possible_clones() turns into a self-only mask at
registration.  When firmware boots with two outputs cloned onto one head,
any later modeset check while both connectors remain attached (such as
DPMS off or suspend/resume via drm_atomic_helper_resume()) fails
drm_atomic_check_valid_clones() with -EINVAL.

[ ... ]

> +	if (!enable_head) {
> +		u8 bpc, or_depth;
> +
> +		or_atom.or =3D armh->or;
> +		if (info.sync_valid) {
> +			or_atom.or.nhsync =3D info.nhsync;
> +			or_atom.or.nvsync =3D info.nvsync;
> +		}
> +		if (info.depth &&
> +		    !nv50_head_or_depth(info.depth, &bpc, &or_depth))
> +			or_atom.or.depth =3D or_depth;
> +		or_asyh =3D &or_atom;
> +	}

[Severity: Medium]
Can a cloned pre-GF119 output inherit the wrong pixel depth here when its
own depth is PIXEL_DEPTH_DEFAULT or unsupported?

nv50_ior_depth() returns 0 for PIXEL_DEPTH_DEFAULT, so the info.depth
guard skips resetting or_atom.or.depth to 0 and leaves it set to the first
output's depth.  An unsupported non-zero depth from nv50_ior_depth() (such
as 16 or 32 bpp) is also silently ignored after acquisition instead of
being rejected beforehand, causing sor507d_ctrl() or pior507d_ctrl() to
seed a mismatched PIXEL_DEPTH into the core channel assembly state.

> +	/* Seed the core channel assembly state with the inherited head and OR
> +	 * configuration so the first non-modeset atomic commit (e.g. fbcon or
> +	 * plymouthd) does not flush reset/zeroed raster timings to hardware.
> +	 */
> +	mutex_lock(&disp->mutex);
> +	if (enable_head) {
> +		nv50_head_flush_set(nv50_head(crtc), armh);
> +		armh->set.mask =3D 0;
> +	}
> +	switch (outp->outp.info.type) {
> +	case NVIF_OUTP_SOR:
> +		if (disp->core->func->sor)
> +			disp->core->func->sor->ctrl(disp->core, outp->outp.or.id,
> +						    outp->ctrl, or_asyh);

[Severity: High]
Can seeding the core channel assembly state for an inherited DP or LVDS
SOR trigger a divide-by-zero in nv50_disp_super_2_2_dp() on bare-metal
NVKM GPUs?

nvkm_uoutp_mthd_inherit() acquires the IOR without populating
ior->dp.{nr,bw,ef} or outp->lvds.{dual,bpc8}, which are normally only set
during a modeset in nvkm_dp_train() and nvkm_uoutp_mthd_lvds().  Because
this patch installs the read-back mode and seeds assembly state that can
differ from the firmware armed state (such as rounding hw.hz to kHz or
clearing ADJ1000DIV1001), the first non-modeset core update can trigger
Supervisor 2 without having run a modeset.

On G94 through GV100 (and non-GSP Turing/Ampere), nv50_disp_super_2_2_dp()
then divides by zero on ior->dp.nr and ior->dp.bw * 27000 on
disp->super.wq, crashing the kernel and leaving the display stuck in
Supervisor 2.  On inherited 8bpc or dual-link LVDS panels,
nv50_disp_super_2_2() instead overrides the output to 18-bit single-link.

> +		if (nv50_head(crtc)->func->display_id)
> +			nv50_head(crtc)->func->display_id(nv50_head(crtc),
> +							  BIT(outp->outp.id));

[Severity: Medium]
Does calling display_id() for a second cloned SOR overwrite the first
SOR's display ID?

On Turing through Blackwell, headc57d_display_id() and
headca7d_display_id() always write to HEAD_SET_DISPLAY_ID slot 0.  When
two SOR outputs are cloned onto one head, the second call clobbers slot 0
so the next non-modeset commit flushes assembly state missing the first
SOR's display ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207001617.7384=
-1-muniquefeitoz4@gmail.com?part=3D2
