Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED37A606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwg/MKRN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39C8310E381;
	Sun,  6 Dec 2026 08:56:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B793010E381
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:56:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7176A4346C;
 Sun,  6 Dec 2026 08:56:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461321F00A07;
 Sun,  6 Dec 2026 08:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796547403;
 bh=78aO82ce1ywXTCme2RhYAvp0G7SwRKk/I9Lp4FmfGIY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Bwg/MKRNWOKNa1cb2Hms+jcMH3soZ/yyqESuFz0SctsFkkTgN50viFYxpdaYhV2Ye
 TVJbBzpynM6KzlavC7PZEjna++hetj5HPv61MGkRi23ZNEkoBQU/wFAaxGl/YodGYs
 BhZvvCMlk1sb6CYonR2kEdkAFmWv7DcEX9JVkQm0c2w1fCXx9HSTsY0k/G6W5yA2/G
 Ys7n+MJJjrkPF9Z4KumR0bJuJbGxl2WSYzEHBJ991osY4M0LUi/ep+Ri7Y4CZVy91P
 NiRl0JB6cHrkQxyxu23IFjyEktVZc+FdvrV95wAMJXuR8DHpHy3g4A1cTFgVuH/7Xl
 75rQm/oipYQeA==
Message-ID: <sashiko-outbox-252303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206083134.6503-3-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:56:42 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/nouveau: nv50_head_read_hw_mode() omits mode_blob under
  DRIVER_ATOMIC
- [Medium] drm/nouveau: head state readback leaves ADJ1000DIV1001 bit 31
  unmasked
- [Medium] drm/nouveau: nv50_head_read_hw_mode() mishandles interlaced
  firmware modes
- [Medium] drm/nouveau: nv50_head_read_hw_mode() leaves private head
  state zeroed
- [Low] drm/nouveau: timing overflow and zero-clock gaps in
  nv50_head_read_hw_mode()
- [Low] drm/nouveau: vblank and head->arm race on cloned heads in probe
  readout
--

commit 9e66425866ce2a0c7cbe69b1111fce26dddf36da
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit adds nv50_head_read_hw_mode() to read firmware head timings
via nvif_head_state(), populate the inherited CRTC state's mode and
adjusted_mode, compute vblank timestamping constants, and enable vblank
handling during display probe.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..a35e65a1ba402 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
> @@ -2696,6 +2696,50 @@ nv50_display_fini(struct drm_device *dev, bool run=
time, bool suspend)
>  		cancel_work_sync(&drm->hpd_work);
>  }
> =20
> +static void
> +nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *arm=
h)
> +{
> +	struct drm_display_mode *mode =3D &armh->state.mode;
> +	struct nvif_head_state hw;
> +	u16 hsync_start, hsync_end, vsync_start, vsync_end;
> +	int ret;
> +
> +	ret =3D nvif_head_state(&nv50_head(crtc)->base.head, &hw);
> +	if (ret)
> +		return;
> +
> +	if (!hw.htotal || !hw.vtotal || !hw.hz ||
> +	    hw.hblanks <=3D hw.hblanke || hw.vblanks <=3D hw.vblanke ||
> +	    hw.hblanke + 1 >=3D hw.htotal || hw.vblanke + 1 >=3D hw.vtotal)
> +		return;
> +
> +	hsync_start =3D hw.htotal - hw.hblanke - 1;
> +	hsync_end =3D hsync_start + hw.hsynce + 1;
> +	vsync_start =3D hw.vtotal - hw.vblanke - 1;
> +	vsync_end =3D vsync_start + hw.vsynce + 1;
> +
> +	if (hsync_end > hw.htotal || vsync_end > hw.vtotal)
> +		return;

[Severity: Low]
Can hsync_end and vsync_end wrap in u16 before the bounds check against
hw.htotal and hw.vtotal?

Because hsync_end and vsync_end are u16, a sum >=3D 65536 truncates to a
small value that passes the > hw.htotal check while leaving
hsync_end < hsync_start; computing them in u32 avoids the wraparound.

The validation also omits hw.hblanks >=3D hw.htotal and
hw.vblanks >=3D hw.vtotal, which can leave hdisplay or vdisplay larger than
hsync_start or vsync_start.  Finally, checking only !hw.hz still lets
DIV_ROUND_CLOSEST(hw.hz, 1000) produce mode->clock =3D=3D 0 for hw.hz < 500
or u32 overflow (such as 0xffffffff from a faulted MMIO read), triggering
the dotclock =3D 0 error in drm_calc_timestamping_constants().

> +	mode->hdisplay =3D hw.hblanks - hw.hblanke;
> +	mode->hsync_start =3D hsync_start;
> +	mode->hsync_end =3D hsync_end;
> +	mode->htotal =3D hw.htotal;
> +
> +	mode->vdisplay =3D hw.vblanks - hw.vblanke;
> +	mode->vsync_start =3D vsync_start;
> +	mode->vsync_end =3D vsync_end;
> +	mode->vtotal =3D hw.vtotal;

[Severity: Medium]
Does this reconstruct invalid vertical timings when firmware boots in an
interlaced mode?

As nv50_head_atomic_check_mode() shows, dispnv50 programs hardware vtotal
to (field_vtotal * 2) + 1 while keeping vblanke and vblanks as
single-field values, and nvif_head_state() does not report the interlaced
state.  For an interlaced firmware mode such as 1920x1080i, this produces
a progressive mode (flags =3D=3D 0) with halved vdisplay, shifted vsync
positions, and twice the actual field duration in vblank->framedur_ns
until the first modeset.

> +	mode->clock =3D DIV_ROUND_CLOSEST(hw.hz, 1000);

[Severity: Medium]
Can bit 31 (ADJ1000DIV1001) in hw.hz corrupt mode->clock on GF119 through
Ada GPUs?

gf119_head_state() and gv100_head_state() read
HEAD_SET_PIXEL_CLOCK_FREQUENCY directly into state->hz without masking
bit 31 or applying the 1000/1001 factor.  When firmware boots a
fractional refresh mode such as 59.94 Hz, bit 31 inflates hw.hz by
0x80000000, corrupting mode->clock and vblank timestamping constants
until the first modeset.

On Blackwell, gb202_head_state() masks bit 31 but truncates 35-bit pixel
clocks modulo 2^31 under the assumption that state->hz is unused.

> +	mode->type =3D DRM_MODE_TYPE_DRIVER;
> +	drm_mode_set_name(mode);
> +	drm_mode_set_crtcinfo(mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE=
);
> +	drm_mode_copy(&armh->state.adjusted_mode, mode);

[Severity: High]
Does writing armh->state.mode directly leave armh->state.mode_blob NULL
while armh->state.enable is true?

NV50+ defaults to DRIVER_ATOMIC, so any non-modeset atomic commit on an
inherited CRTC (including drm_mode_gamma_set_ioctl()) hits
WARN_ON(new_crtc_state->enable && !new_crtc_state->mode_blob) in
drm_atomic_crtc_check() and fails with -EINVAL.

This also breaks drm_atomic_helper_disable_all() on suspend or unload,
because drm_atomic_set_mode_prop_for_crtc(crtc_state, NULL) returns early
when mode_blob is already NULL without clearing state->enable, leaking
the pm_runtime_get_noresume() reference.  Likewise, a subsequent
drm_atomic_set_mode_for_crtc() with a matching mode hits its memcmp()
early return without creating mode_blob, and early returns in
nv50_head_read_hw_mode() still leave active and enable set in the caller.
Constructing a local mode and installing it via
drm_atomic_set_mode_for_crtc(&armh->state, &mode) would keep mode_blob in
sync.

> +	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
> +	drm_crtc_vblank_on(crtc);
> +}

[Severity: Medium]
Does populating armh->state.mode while leaving driver-private armh->mode,
armh->view, and armh->or zeroed break later commits that reuse the
inherited mode?

When a client reads the active mode with drm_mode_getcrtc() and submits
it back on the same CRTC and connector, mode_changed and
connectors_changed stay false, so nv50_outp_atomic_check() never loads
asyh->or.bpc and nv50_head_atomic_check_mode() never runs.

On pre-Volta GPUs, attaching a primary framebuffer then runs
nv50_head_atomic_check_dither() with asyh->or.bpc =3D=3D 0, enabling 6-bpc
dynamic 2x2 dithering on 8-bpc/10-bpc displays.  A subsequent DPMS
off-to-on transition without a mode change sets asyh->set.mask =3D ~0 while
still skipping nv50_head_atomic_check_mode(), flushing zeroed raster
timings to hardware and hitting WARN_ON(waterMark > numSymbolsPerLine) in
nv50_sor_dp_watermark_sst() on DisplayPort.

[ ... ]

> @@ -2762,6 +2806,7 @@ nv50_display_read_hw_or_state(struct drm_device *de=
v, struct nv50_disp *disp,
>  	armh->state.connector_mask =3D drm_connector_mask(conn);
>  	armh->state.active =3D true;
>  	armh->state.enable =3D true;
> +	nv50_head_read_hw_mode(crtc, armh);
>  	pm_runtime_get_noresume(dev->dev);

[Severity: Low]
Can calling nv50_head_read_hw_mode() for every inherited encoder race
with vblank interrupts on a firmware-cloned head?

When two IORs share one head and drm.vblankoffdelay=3D0, the first
drm_crtc_vblank_on() enables vblank IRQs immediately.  The second
encoder's readout then updates head->arm and vblank timestamping
constants without locking while the vblank hardirq reads them:

CPU0                              <hardirq>
nv50_display_read_hw_or_state()
  nv50_head_read_hw_mode()
    drm_crtc_vblank_on()
      drm_vblank_enable()
nv50_display_read_hw_or_state()
  nv50_head_read_hw_mode()
    nvkm_uhead_mthd_state()       nv50_head_vblank_handler()
      writes head->arm              nvkm_uhead_mthd_scanoutpos()
                                      reads/writes head->arm <-- data race
    drm_calc_timestamping_constants()
      writes vblank->hwmode         reads vblank->hwmode     <-- data race

Skipping nv50_head_read_hw_mode() when armh->state.active is already true
would avoid re-running the readout on cloned heads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206083134.6503=
-1-muniquefeitoz4@gmail.com?part=3D2
