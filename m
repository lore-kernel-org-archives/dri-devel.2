Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2034606A324
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 23:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcFo0lKC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23D9D10E580;
	Sun,  6 Dec 2026 23:06:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E83CE10E580
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 23:06:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B774644464;
 Sun,  6 Dec 2026 23:06:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885841F00A1E;
 Sun,  6 Dec 2026 23:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796598377;
 bh=v5RFJKLPXMZ3KBrysQ5FobHmYGV74koVHjFFzyYgQnc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OcFo0lKCZSQkexS33cnSETYIC1AIIsH2kUsxU3AKLo0HHSe5pah8EjjmMpLhsOKfZ
 qHkNzsBk2963W4hKZnZqG9dWw9HS2i3pS1XCZ3Ze5+26JjJQguoJNeNBMBFBhx58Ar
 MHuHmAwGorbJRy7ajTCX+ttQmQlM48iqlgz9iM7jkwvVxyIlmSY4F0cDgC9VJXpl4q
 w7xhToYZC41eshdgFSXmf+hCJdeVeQnwzS+red3SLUYy+OSanqd2sAZHZzR5sHOigZ
 uSwDsNzsLt+PtiFg3nbcp43yywZlZIEyBrObhVLElMlBpCMK6JQ/ZynTQ03VDhbLKZ
 NUDe+akjw5pkA==
Message-ID: <sashiko-outbox-252998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261206223828.18686-3-muniquefeitoz4@gmail.com>
References: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
 <20261206223828.18686-1-muniquefeitoz4@gmail.com>
 <20261206223828.18686-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:06:17 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau: cloned pre-GF119 ORs reuse first OR depth and
  sync polarity
- [Medium] drm/nouveau: inherited PIOR mode_blob exposes doubled 2x
  pixel clock
- [Medium] drm/nouveau: nv50_head_read_hw_mode() downgrades unsupported
  pixel depths
- [Low] drm/nouveau: pixel clock rounding overflows 31-bit HERTZ field
  on GF119-AD102
--

commit a04b45a3e694c5fda0c34b97df194f7184fe4a67
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reconstructs CRTC mode timings and private head state from
hardware when inheriting active firmware display outputs during probe,
installs the mode blob, enables vblank, and seeds the core channel
assembly state.  It also programs HEAD_SET_HEAD_USAGE_BOUNDS at init on
Volta through Ada.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 188d929448785..0e6b09323ba83 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2696,45 +2697,179 @@ nv50_display_fini(struct drm_device *dev, bool r=
untime, bool suspend)
>  		cancel_work_sync(&drm->hpd_work);
>  }
> =20
> +static int
> +nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *arm=
h,
> +		       const struct nvif_outp_inherit_info *info)
> +{

[ ... ]

> +	clock =3D DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
> +	frame_size =3D (u64)hw.htotal * vtotal;
> +	blank_px =3D (u64)(vtotal - vdisplay - 2) * hw.htotal;
> +	if (!clock || clock > INT_MAX || frame_size > INT_MAX ||
> +	    div_u64(frame_size * 1000000ULL, clock) > INT_MAX ||
> +	    blank_px > U32_MAX / 1000 ||
> +	    div_u64(blank_px * 1000ULL, clock) > U16_MAX)
> +		return -EINVAL;

[Severity: Low]
Can rounding hw.hz up to kHz overflow the 31-bit HERTZ field when
re-programming the pixel clock?

On GF119 through Ada, hw.hz in [2147483500, 2147483647] rounds up to
2147484 kHz and passes the clock > INT_MAX check, but m->clock * 1000
(0x80000160) exceeds bits 30:0 in head907d_mode(), headc37d_mode(), and
headc57d_mode(), wrapping the seeded pixel clock to 352 Hz.

[ ... ]

> +	mode.clock =3D clock;
> +	mode.type =3D DRM_MODE_TYPE_DRIVER;
> +	drm_mode_set_name(&mode);
> +	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBL=
E);
> +
> +	ret =3D drm_atomic_set_mode_for_crtc(&armh->state, &mode);
> +	if (ret)
> +		return ret;
> +
> +	drm_mode_copy(&armh->state.adjusted_mode, &mode);

[Severity: Medium]
Should mode.clock be halved for PIOR outputs before installing
armh->state.mode?

PIOR uses a /2 RG clock divider (rgdiv =3D 1 in nv50_pior_state()), so the
hardware head clock read by nv50_head_state() is 2x the display pixel
clock.  Installing it directly exposes twice the actual dotclock in
mode_blob, and a later modeset reusing the inherited mode hits
nv50_pior_atomic_check(), which doubles adjusted_mode.clock again to 4x
the true pixel clock.

[ ... ]

> +	depth =3D hw.depth ?: info->depth;
> +	switch (depth) {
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
Does the default case silently downgrade valid firmware pixel depths
other than 18, 24, or 30 bpp?

gv100_head_state() (and gf119_head_state() / gb202_head_state()) can
report other valid depths such as 36 bpp in hw.depth.  Collapsing them
to armh->or.depth =3D 0 causes nv50_head_flush_set() to seed
HEAD_SET_CONTROL_OUTPUT_RESOURCE with BPP_24_444 on Volta through
Blackwell (or DEFAULT on Fermi through Pascal), switching pixel depth
underneath an active link on the first non-modeset commit.  Unrepresented
non-zero depths should either be preserved or rejected with -EINVAL.

[ ... ]

> @@ -2763,14 +2898,72 @@ nv50_display_read_hw_or_state(struct drm_device *=
dev, struct nv50_disp *disp,
>  	if (drm_WARN_ON(dev, !found_conn))
>  		return;
> =20
> +	if (!armh->state.active) {
> +		ret =3D nv50_head_read_hw_mode(crtc, armh, &info);
> +		if (ret) {
> +			drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
> +				 crtc->name, ret);
> +			return;
> +		}
> +		enable_head =3D true;
> +	}

[ ... ]

> +	switch (outp->outp.info.type) {
> +	case NVIF_OUTP_SOR:
> +		if (disp->core->func->sor)
> +			disp->core->func->sor->ctrl(disp->core, outp->outp.or.id,
> +						    outp->ctrl, armh);
> +		if (nv50_head(crtc)->func->display_id)
> +			nv50_head(crtc)->func->display_id(nv50_head(crtc),
> +							  BIT(outp->outp.id));
> +		break;
> +	case NVIF_OUTP_DAC:
> +		if (disp->core->func->dac)
> +			disp->core->func->dac->ctrl(disp->core, outp->outp.or.id,
> +						    outp->ctrl, armh);
> +		break;
> +	case NVIF_OUTP_PIOR:
> +		if (disp->core->func->pior)
> +			disp->core->func->pior->ctrl(disp->core, outp->outp.or.id,
> +						     outp->ctrl, armh);
> +		break;
> +	default:
> +		break;
> +	}

[Severity: Medium]
On pre-GF119 GPUs with two firmware outputs cloned onto the same head,
does passing armh to ctrl() overwrite the second OR's sync polarities and
pixel depth with the first OR's?

Because armh->state.active is already true for the second encoder,
nv50_head_read_hw_mode() is skipped and the second encoder's own
info.nhsync, info.nvsync, and info.depth are ignored.  sor507d_ctrl(),
dac507d_ctrl(), and pior507d_ctrl() then program HSYNC_POLARITY,
VSYNC_POLARITY, and PIXEL_DEPTH from armh->or (for example writing
PIXEL_DEPTH=3D0 from a DAC onto a 24-bit SOR), corrupting the second OR's
assembly state on the first non-modeset commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206223828.1868=
6-1-muniquefeitoz4@gmail.com?part=3D2
