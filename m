Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB951606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gviqpAHM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B17410E660;
	Sun,  6 Dec 2026 16:28:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 377D910E660
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:28:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C260941B0A;
 Sun,  6 Dec 2026 16:28:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96DFD1F0092B;
 Sun,  6 Dec 2026 16:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796574522;
 bh=ss5W5+ffNhti3HuMBpeOOUBkU7LWonfyAvdcBIX8Q70=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gviqpAHM3/1QPmqNCcUEmwtevimxe+ye8hqu01JFxjcbobS/4Hn/6Oo0fe3wPXPz/
 KoAod07QpMzKmNfDykK1sWWpTfS1Yfi+iv55+zT6ZBUJCH+m+gOx5ej6G7M9Cqzj3m
 cZPASjFqP/8EPejpQvqa7x8AX+bLYga2F//x64AsrX3BpxtjtSVg1tcAD3Eger25a2
 iVKDZ4tyu96D1z2IjR/+qEnTtNyWKISXl/0+zMlduPQGz9cMb5azMeze60enQLDbXS
 iSvuGnDwriD3ZUHXMh6Wi8XbJOpBvzzQEwxmleAaK/J1AhUMLdRpZ54AzZx7p/JMHd
 eeYmxPIFtsjlg==
Message-ID: <sashiko-outbox-252536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206160245.108965-3-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:28:42 +0000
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
- [High] drm/nouveau: nv50_head_read_hw_mode() leaves private head atom
  state zeroed
- [Medium] drm/nouveau: nv50_head_read_hw_mode() misdecodes interlaced
  firmware modes
- [Medium] drm/nouveau: nv50_head_read_hw_mode() errors leave enabled
  CRTC without blob
- [Medium] drm/nouveau: gb202_head_state() drops upper clock bits and
  ADJ1000DIV1001
- [Medium] drm/nouveau: nv50_head_state() ignores clock MODE and
  ADJ1000DIV1001 bits
- [Medium] drm/nouveau: GB202 clock truncation and timestamp overflow on
  readout
--

commit 8b2fd6834bc2aecb4dd917bf62507d6100df9a93
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reads back hardware head timings via nvif_head_state() when
inheriting an active firmware display output in
nv50_display_read_hw_or_state(), installs the mode blob and adjusted mode
on the CRTC state, initializes timestamping constants, and enables vblank
handling.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..9256d8d67a521 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2696,6 +2697,62 @@ nv50_display_fini(struct drm_device *dev, bool run=
time, bool suspend)
>  		cancel_work_sync(&drm->hpd_work);
>  }
> =20
> +static void
> +nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *arm=
h)
> +{
> +	struct drm_display_mode mode =3D { };
> +	struct nvif_head_state hw;
> +	u32 hsync_start, hsync_end, vsync_start, vsync_end;
> +	u64 clock;
> +	int ret;
> +
> +	ret =3D nvif_head_state(&nv50_head(crtc)->base.head, &hw);
> +	if (ret)
> +		return;
> +
> +	if (!hw.htotal || !hw.vtotal || !hw.hz ||
> +	    hw.hblanks <=3D hw.hblanke || hw.vblanks <=3D hw.vblanke ||
> +	    hw.hblanks >=3D hw.htotal || hw.vblanks >=3D hw.vtotal ||
> +	    hw.hblanke + 1 >=3D hw.htotal || hw.vblanke + 1 >=3D hw.vtotal)
> +		return;

[Severity: Medium]
Can nvif_head_state() return a zero or unadjusted hw.hz on NV50 through
GF108 GPUs?

nv50_head_state() masks only bits 21:0 of NV507D_HEAD_SET_PIXEL_CLOCK and
ignores MODE (bits 23:22, CLK_25 and CLK_28) and ADJ1000DIV1001 (bit 24).
On firmware modes using a fixed VGA clock, bits 21:0 can be zero or stale,
causing readout to abort on !hw.hz or record the wrong clock; on 59.94 Hz
modes with ADJ1000DIV1001 set, mode.clock and vblank timestamping constants
are off until the first modeset.

> +
> +	hsync_start =3D hw.htotal - hw.hblanke - 1;
> +	hsync_end =3D hsync_start + hw.hsynce + 1;
> +	vsync_start =3D hw.vtotal - hw.vblanke - 1;
> +	vsync_end =3D vsync_start + hw.vsynce + 1;
> +
> +	if (hsync_end > hw.htotal || vsync_end > hw.vtotal)
> +		return;

[Severity: Medium]
Will an interlaced firmware mode be misdecoded as a half-height progressive
mode here?

In nv50_head_atomic_check_mode(), interlaced modes program hardware vtotal
to 2 * crtc_vtotal + 1 while keeping vblanke and vblanks at single-field
values, and nvif_head_state() does not expose the hardware interlace state.
For a mode such as 1920x1080i, all validation checks pass and this installs
a bogus 1920x540 progressive mode with shifted vertical sync timings and
DRM_MODE_FLAG_INTERLACE unset, so drm_calc_timestamping_constants() records
twice the true field duration in framedur_ns.

> +
> +	clock =3D DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
> +	if (!clock || clock > INT_MAX)
> +		return;

[Severity: Medium]
Is hw.hz truncated on Blackwell (GB20x) GPUs when inheriting high-bandwidth
or 1000/1001 modes?

gb202_head_state() only reads the low 31 bits of
NVCA7D_HEAD_SET_PIXEL_CLOCK_FREQUENCY (0x68200c + hoff) under the
assumption that state->hz is unused under GSP, omitting bits 34:31 from
NVCA7D_HEAD_SET_PIXEL_CLOCK_FREQUENCY_HI (0x6820c0 + hoff) and bit 31
(ADJ1000DIV1001).  With nv50_head_read_hw_mode() now consuming hw.hz,
clocks at or above 2^31 Hz wrap modulo 2^31 Hz and 59.94 Hz modes lose the
1000/1001 adjustment.

[Severity: Medium]
Can small wrapped clocks or large timing values here overflow signed 32-bit
integers in drm_calc_timestamping_constants()?

This accepts any clock down to 1 kHz and full 16-bit htotal/vtotal values.
In drm_calc_timestamping_constants(), frame_size, linedur_ns, and
framedur_ns are signed 32-bit ints, so a wrapped Blackwell clock just above
2^31 Hz (or extreme timing registers) can overflow linedur_ns to a negative
value.  On the immediately following drm_crtc_vblank_on() ->
drm_reset_vblank_timestamp() -> nouveau_display_scanoutpos_head() call,
passing a negative vblank->linedur_ns to ndelay() under IRQ-disabled
vbl_lock and vblank_time_lock sign-extends it to unsigned long, causing a
multi-minute spin on arm64 (or ~250 ms per retry on x86_64) when scanline
is 0.

Validating that htotal * vtotal, linedur_ns, and framedur_ns fit safely in
positive 32-bit signed integers before calling
drm_calc_timestamping_constants() and drm_crtc_vblank_on() would prevent
this.

[ ... ]

> +	ret =3D drm_atomic_set_mode_for_crtc(&armh->state, &mode);
> +	if (ret)
> +		return;
> +
> +	armh->state.mode_changed =3D false;
> +	drm_mode_copy(&armh->state.adjusted_mode, &mode);
> +	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
> +	drm_crtc_vblank_on(crtc);
> +}

[Severity: High]
Does installing armh->state.mode and mode_blob while leaving armh->mode,
armh->view, and armh->or zeroed break subsequent DPMS off/on cycles and
non-modeset commits?

When a DPMS off-to-on transition (ACTIVE 1 -> 0 -> 1) keeps the inherited
MODE_ID and connector routing, mode_changed and connectors_changed both
remain false.  nv50_outp_atomic_check() then leaves asyh->or.bpc at 0, and
nv50_head_atomic_check() sets asyh->set.mask =3D ~0 (because
armh->state.active is false) while skipping nv50_head_atomic_check_mode():

drivers/gpu/drm/nouveau/dispnv50/head.c:nv50_head_atomic_check() {
    ...
		} else {
			if (asyc)
				asyc->set.mask =3D ~0;
			asyh->set.mask =3D ~0;
			asyh->set.or =3D head->func->or !=3D NULL;
		}

		if (asyh->state.mode_changed || asyh->state.connectors_changed)
			nv50_head_atomic_check_mode(head, asyh);
    ...
}

nv50_disp_atomic_commit_tail() then flushes all-zero raster timings and a
0 Hz clock to head->func->mode() and zeroed OR state to head->func->or(),
and on DisplayPort nv50_sor_dp_watermark_sst() hits WARN_ON(waterMark > 39
|| waterMark > numSymbolsPerLine) and breaks scanout until a full modeset.

Even without DPMS, attaching a primary plane on the active CRTC runs
nv50_head_atomic_check_dither() with asyh->or.bpc =3D=3D 0 (forcing 6-bpc
dithering on 8/10-bpc displays), enabling CRC flushes zeroed OR state, and
mode.flags is left 0 without sync polarity flags.

> @@ -2760,9 +2817,12 @@ nv50_display_read_hw_or_state(struct drm_device *d=
ev, struct nv50_disp *disp,
> =20
>  	armh->state.encoder_mask =3D encoder_mask;
>  	armh->state.connector_mask =3D drm_connector_mask(conn);
> -	armh->state.active =3D true;
> -	armh->state.enable =3D true;
> -	pm_runtime_get_noresume(dev->dev);
> +	if (!armh->state.active) {
> +		nv50_head_read_hw_mode(crtc, armh);
> +		armh->state.active =3D true;
> +		armh->state.enable =3D true;
> +		pm_runtime_get_noresume(dev->dev);
> +	}

[Severity: Medium]
Should armh->state.active and armh->state.enable still be set if
nv50_head_read_hw_mode() fails?

nv50_head_read_hw_mode() returns void and silently aborts on errors such as
-ENOMEM from drm_atomic_set_mode_for_crtc() or invalid/zero hardware
timings.  Leaving armh->state.enable set without mode_blob violates
WARN_ON(new_crtc_state->enable && !new_crtc_state->mode_blob) in
drm_atomic_crtc_check(), causing later commits without a new MODE_ID to
warn and fail with -EINVAL.  Skipping drm_crtc_vblank_on() while setting
armh->state.active also leaves vblank->config.offdelay_ms at 0, so
drm_vblank_put() returns early and keeps vblank interrupts permanently
enabled until the CRTC is disabled and re-enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206160245.1089=
65-1-muniquefeitoz4@gmail.com?part=3D2
