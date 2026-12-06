Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76125606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdKQ4TeD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E569B10E142;
	Sun,  6 Dec 2026 17:11:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0282610E142
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 17:11:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B12A84013D;
 Sun,  6 Dec 2026 17:11:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823771F0092B;
 Sun,  6 Dec 2026 17:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796577113;
 bh=ZZfm8OUO2SaskPDu756Fi7Eg5YZ3Ogcucd3nmiEHAWQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fdKQ4TeDvFL42jEJHGJk5qVl3teVqdB6bNBnXxyhXW21GxBHlckx/prUXOIy+juTA
 mQ/gPs73Yw1ISRu5WyIaVfehB0BdY2XTDdzTkWXzFawoPs3+YkfzWbgA53WlF8S/Hu
 CPgoJXpjXDW3tLGUM/tyh8Y0Qw7VQCf5yftrOznqNVhOymryyU+l8+rznEyDz+te/N
 GyaoMMrGw/FZ48QF0DpiJvrC/ewZouA1YdaCIIwXFP0XzBARiFHB0inPoLG8AdJt9r
 lVMKCNX5ws8oF5oaUswV7rXW/GIvwXpsklLa92iFACpWZ0m6wSj9JR4z6sGB8U3Nb3
 WZJJvyZ1/KHRA==
Message-ID: <sashiko-outbox-252609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206164116.172555-3-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:11:53 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/nouveau: non-modeset commits skip
  HEAD_SET_HEAD_USAGE_BOUNDS on Volta-Ada
- [Medium] drm/nouveau: nv50_display_read_hw_or_state() leaks nvif_outp
  on mode error
- [Medium] drm/nouveau: nv50_head_read_hw_mode() clamps DP or.bpc to 6
  before DPCD probe
- [Medium] drm/nouveau: nv50_head_read_hw_mode() leaves sync polarity
  and or.depth zero
- [Medium] drm/nouveau: gf119_head_state() ignores CLK_25 and CLK_28
  pixel clock modes
- [Medium] drm/nouveau: nv50_head_read_hw_mode() clamps DP bpc to 6 on
  unprobed link
- [Low] drm/nouveau: nv50_head_read_hw_mode() drops odd line from
  interlaced vtotal
- [Low] drm/nouveau: nv50_head_read_hw_mode() allows vblank underflow in
  blankus
--

commit eb2e979d22a00f799cac0606f8d37a44e5101911
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reads back the active hardware head timings via
nvif_head_state() when inheriting firmware display outputs in
nv50_display_read_hw_or_state(), installs the reconstructed mode blob on
the CRTC state, and initializes vblank and timestamping constants.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..cd7cc3b8d3eb1 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2696,6 +2697,93 @@ nv50_display_fini(struct drm_device *dev, bool run=
time, bool suspend)
>  		cancel_work_sync(&drm->hpd_work);
>  }
> =20
> +static int
> +nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *arm=
h,
> +		       struct drm_connector *conn, struct drm_encoder *encoder)
> +{
> +	struct drm_display_mode mode =3D { };
> +	struct nvif_head_state hw;
> +	u32 vtotal, vdisplay;
> +	u32 hsync_start, hsync_end, vsync_start, vsync_end;
> +	u64 clock, frame_size;
> +	int ret;
> +
> +	ret =3D nvif_head_state(&nv50_head(crtc)->base.head, &hw);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can nvif_head_state() return a zero or stale hw.hz on GF119 through GP10x
GPUs when firmware boots in a fixed-clock mode?

gf119_head_state() reads only HEAD_SET_PIXEL_CLOCK_FREQUENCY (0x640450 +
hoff) and ignores HEAD_SET_PIXEL_CLOCK_CONFIGURATION (0x640454 + hoff)
MODE bits for CLK_25 and CLK_28.  When VBIOS uses CLK_25 or CLK_28, hw.hz
is either 0 (causing nv50_head_read_hw_mode() to fail with -EINVAL) or a
stale frequency that produces wrong vblank timestamping constants.

[ ... ]

> +	if (!hw.htotal || !vtotal || !hw.hz ||
> +	    hw.hblanks <=3D hw.hblanke || hw.vblanks <=3D hw.vblanke ||
> +	    hw.hblanks >=3D hw.htotal || hw.vblanks >=3D vtotal ||
> +	    hw.hblanke + 1 >=3D hw.htotal || hw.vblanke + 1 >=3D vtotal)
> +		return -EINVAL;

[Severity: Low]
Can a 1-line vertical blanking interval pass this check and underflow
m->v.blankus in nv50_head_atomic_check_mode()?

When hw.vblanke is 0 and hw.vblanks is vtotal - 1, vtotal - vdisplay is 1,
so (m->v.active - mode->crtc_vdisplay - 2) in nv50_head_atomic_check_mode()
underflows u32 and stores a corrupted m->v.blankus.  On NV50 through GF10x
GPUs, a later DPMS off/on cycle flushes that value into
HEAD_SET_RASTER_VERT_BLANK_DMI via head507d_mode().

Rejecting vtotal - vdisplay < 2 here, or clamping blankus to 0 in
nv50_head_atomic_check_mode(), would prevent the underflow.

[ ... ]

> +	if (hw.interlaced) {
> +		mode.vdisplay =3D vdisplay * 2;
> +		mode.vsync_start =3D vsync_start * 2;
> +		mode.vsync_end =3D vsync_end * 2;
> +		mode.vtotal =3D vtotal * 2;
> +		mode.flags |=3D DRM_MODE_FLAG_INTERLACE;

[Severity: Low]
Should mode.vtotal be hw.vtotal here instead of vtotal * 2?

nv50_head_atomic_check_mode() encodes interlaced raster height as
(crtc_vtotal * 2) + 1, so vtotal * 2 drops the odd scanline from standard
interlaced modes (for example 1124 instead of 1125 for 1080i), breaking
drm_mode_equal() against CEA/EDID modes.  Using hw.vtotal keeps the odd
height while drm_mode_set_crtcinfo() still halves crtc_vtotal to vtotal.

[ ... ]

> +	drm_mode_copy(&armh->state.adjusted_mode, &mode);
> +	nv50_head_atomic_check_mode(nv50_head(crtc), armh);

[Severity: Medium]
Does leaving sync polarity unread in mode.flags and armh->or.depth at 0
clobber hardware output settings on later commits?

Because nv50_head_atomic_check_mode() derives armh->or.nhsync and
armh->or.nvsync from mode.flags, both stay 0 along with armh->or.depth.
A DPMS off/on cycle reusing the inherited mode will program positive sync
polarities even on panels requiring negative sync, and enabling CRTC CRC
capture via debugfs sets asyh->set.or in nv50_crc_atomic_check_head() and
flushes the zeroed polarities and depth directly to
HEAD_SET_CONTROL_OUTPUT_RESOURCE in head907d_or().

[ ... ]

> +	armh->or.bpc =3D conn->display_info.bpc ?: 8;

[Severity: Medium]
Does reading conn->display_info.bpc and running
nv50_outp_atomic_fix_depth() during probe leave DisplayPort outputs at
6 bpc and race with HPD work?

Before nouveau_dp_probe_dpcd() has run, nv_encoder->dp.link_nr and
dp.link_bw are 0, so nv50_outp_atomic_fix_depth() drops armh->or.bpc from
8 to 6.  On a subsequent non-modeset 24-bpp plane attach,
nv50_outp_atomic_check() does not reload asyh->or.bpc, so
nv50_head_atomic_check_dither() enables 6-bpc dithering on 8/10-bpc
DisplayPort panels.

Also, nouveau_display_init() enables HPD and IRQ events via
nvif_event_allow() before nv50_display_read_hw_state(), while
nouveau_display_hpd_work() updates conn->display_info and
dp.{link_nr, link_bw} under dev->mode_config.mutex, which is not held
here.

> +	nv50_outp_atomic_fix_depth(encoder, &armh->state);

[Severity: Medium]
Will calling nv50_outp_atomic_fix_depth() before DPCD probing clamp
armh->or.bpc to 6 for every inherited DisplayPort output?

During nv50_display_init(), nv_encoder->dp.link_nr and dp.link_bw are both
0, so max_rate is 0 and the loop reduces armh->or.bpc to 6.  On a later
DPMS off/on cycle that keeps the inherited mode (mode_changed and
connectors_changed remain false), nv50_outp_atomic_check() skips reloading
asyh->or.bpc, causing nv50_sor_atomic_enable() to train the DP link at
6 bpc and program 18-bit depth (BPP_18_444).

> +	armh->set.mask =3D 0;
> +	armh->state.mode_changed =3D false;

[Severity: High]
Can non-modeset commits on an inherited CRTC now push OLUT or cursor
methods without HEAD_SET_HEAD_USAGE_BOUNDS ever being programmed on Volta
through Ada GPUs?

Unlike Blackwell's coreca7d_init(), corec37d_init() and corec57d_init() do
not program HEAD_SET_HEAD_USAGE_BOUNDS at init and leave
core->assign_windows =3D true; those bounds are only pushed in
headc37d_mode() and headc57d_mode().  With mode_blob installed and
mode_changed cleared, the first non-modeset commit assigns windows via
headc37d_static_wndw_map(), which changes asyh->wndw.owned from 0, sets
check_lut =3D true in nv50_head_atomic_check(), and on headc57d
unconditionally sets asyh->set.olut =3D true while asyh->set.mode stays
false.

nv50_head_flush_set_wndw() then pushes OLUT (or cursor) methods while
HEAD_SET_HEAD_USAGE_BOUNDS still holds whatever firmware left, which
causes NVDisplay core channel exceptions and notifier timeouts if firmware
left OLUT or cursor usage disabled.  Programming HEAD_SET_HEAD_USAGE_BOUNDS
in corec37d_init() and corec57d_init() as in coreca7d_init() would avoid
this.

[ ... ]

> @@ -2758,11 +2846,17 @@ nv50_display_read_hw_or_state(struct drm_device *=
dev, struct nv50_disp *disp,
>  	if (drm_WARN_ON(dev, !found_conn))
>  		return;
> =20
> +	if (!armh->state.active) {
> +		ret =3D nv50_head_read_hw_mode(crtc, armh, conn, &outp->base.base);
> +		if (ret)
> +			return;
> +		armh->state.active =3D true;
> +		armh->state.enable =3D true;
> +		pm_runtime_get_noresume(dev->dev);
> +	}

[Severity: Medium]
Does this early return leak the output path and IOR acquired earlier by
nvif_outp_inherit_*()?

Because conn->state->crtc remains NULL on failure,
nv50_disp_outp_atomic_check_clr() will never disable the encoder or call
nvif_outp_release(&outp->outp).  The IOR stays pinned in NVKM and marked
assigned in GSP-RM, which can exhaust SORs for other outputs or make later
unconditional acquires such as nv50_msto_atomic_enable() fail with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164116.1725=
55-1-muniquefeitoz4@gmail.com?part=3D2
