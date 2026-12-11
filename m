Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C133D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovPifw31
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D7AE10E9C2;
	Fri, 11 Dec 2026 21:10:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D80010E9C2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:10:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C982145122
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:10:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B981F01562;
 Fri, 11 Dec 2026 21:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797023409;
 bh=9Xvlr/v95lFodjYscBZ/wlHYHV5BDIltN4QQz+KKRDw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ovPifw31vQoDkRq6KhLCmoQqyqXxYxu3S+OLb33Ab33Y1UJDBYfn5UWjcvvsGPoTM
 myZ/yhzlWdmZSNt4IgKvsbwbSXBon1s/1ZHy1sMUdV1O+T2bQKPEJsz7LNKUp4G7Fa
 eTFyTHDqSHTwvHvvHTSkbkD3Sm4ngFA0804dyXMySRvifjz+RxLpsvGfkqlZrcuooD
 c0fmztfF8jiTVVbBkH6ayQVFGv4Z8ij7dYkquKnh+cLx9tGo2LCVuh5OMqqf4+fKif
 A+s3jRw6bET9vhkluQWNU/vCAV1cejYDNzjhuO0hrPGH3G0MEy8AeU+d9PHNDEY0vR
 8cFEWS2HOU5Gw==
Message-ID: <sashiko-outbox-264596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 24/30] drm/tidss: plane: Implement hardware state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-24-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-24-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:10:09 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/tidss: tidss_plane_readout_fb() exposes unowned DMA fb in
  object_idr
- [Medium] drm/tidss: tidss_plane_readout_fb() ignores vertical
  decimation
- [Medium] drm/tidss: unvalidated DISPC_VID_ROW_INC overflow in
  tidss_plane_readout_fb()
- [Medium] drm/tidss: false alpha state mismatch in
  tidss_plane_atomic_readout_state()
- [Medium] drm/tidss: plane readout leaves src and dst rectangles
  unclipped
- [Medium] drm/tidss: conflated -ENODEV hides planes routed to unmanaged
  video ports
- [Medium] drm/tidss: plane readout fb->flags mismatches
  DRM_MODE_FB_MODIFIERS
- [Medium] drm/tidss: plane readout compare mismatches
  color_encoding/range for RGB
- [Medium] drm/tidss: -ENODEV in tidss_plane_atomic_readout_state() on
  partial commits
--

commit ff978115090eb08e36f8ad201578873c5b6b8b25
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: plane: Implement hardware state readout

This commit implements the atomic_sro_readout_state hook for tidss planes
to reconstruct active plane geometry, blending properties, and a readout
framebuffer from the hardware registers, and wires atomic_sro_compare_state
to drm_atomic_helper_plane_compare_state().

> diff --git a/drivers/gpu/drm/tidss/tidss_plane.c b/drivers/gpu/drm/tidss/=
tidss_plane.c
> index b0d5d6959b885..a9b4005d1d603 100644
> --- a/drivers/gpu/drm/tidss/tidss_plane.c
> +++ b/drivers/gpu/drm/tidss/tidss_plane.c
[ ... ]
> @@ -176,11 +180,252 @@ static const struct drm_plane_helper_funcs tidss_p=
rimary_plane_helper_funcs =3D {
[ ... ]
> +static struct drm_framebuffer *tidss_plane_readout_fb(struct drm_plane *=
plane)
> +{
[ ... ]
> +	fb =3D kzalloc_obj(*fb);
> +	if (!fb)
> +		return ERR_PTR(-ENOMEM);

[Severity: Medium]
Will leaving fb->flags as 0 cause state comparison mismatches on blocking
commits with modifier-flagged framebuffers?

tidss advertises framebuffer modifiers, so userspace typically creates
linear framebuffers via DRM_IOCTL_MODE_ADDFB2 with DRM_MODE_FB_MODIFIERS
set in fb->flags.  Because drm_atomic_helper_plane_compare_state() calls
drm_atomic_helper_fb_compare(), which strictly checks fb->flags, every
blocking commit with such a framebuffer logs a mismatch (expected 0x2, got
0x0).

[ ... ]

> +	/*
> +	 * A pixel increment of 1 means that the DMA engine fetches every
> +	 * pixel of the source buffer. Any other value means that
> +	 * horizontal decimation is enabled, and the buffer geometry
> +	 * cannot be reconstructed from the registers.
> +	 */
> +	if (dispc_plane_get_pixel_inc(dispc, tplane->hw_plane_id) !=3D 1) {
> +		ret =3D -EINVAL;
> +		goto err_free_fb;
> +	}

[Severity: Medium]
Can vertical decimation bypass this check and corrupt the reconstructed
framebuffer and plane state?

In dispc_vid_calc_scaling(), vertical decimation (sp->yinc > 1) is enabled
independently of horizontal decimation when vertical downscaling reaches
downscale_limit.  dispc_plane_setup() then leaves DISPC_VID_PIXEL_INC at 1,
writes the decimated height to DISPC_VID_PICTURE_SIZE, and folds scale.yinc
into DISPC_VID_ROW_INC.

As a result, tidss_plane_readout_fb() multiplies fb->pitches[0] by
scale.yinc, while fb->height, plane_state->src_h, and plane_state->src.y2
are divided by scale.yinc.  This causes state mismatch warnings on blocking
commits and installs wrong geometry if boot firmware enabled vertical
decimation.

> +	/*
> +	 * The row increment register holds the extra bytes between the
> +	 * end of a row of the picture and the beginning of the next one,
> +	 * which includes any padding the firmware might have programmed.
> +	 */
> +	fb->pitches[0] =3D fb->width * (drm_format_info_bpp(info, 0) / 8) +
> +			 dispc_plane_get_row_inc(dispc, tplane->hw_plane_id) - 1;
[ ... ]
> +	dma_addr =3D dispc_plane_get_dma_addr(dispc, tplane->hw_plane_id);
> +	size =3D (size_t)fb->pitches[0] * (fb->height - 1) +
> +	       drm_format_info_min_pitch(info, 0, fb->width);

[Severity: Medium]
Should DISPC_VID_ROW_INC and the buffer size calculation be checked for
negative values and overflow?

DISPC_VID_ROW_INC is a signed 32-bit byte increment in TI DSS hardware
(negative values are used for vertically flipped scanout).  If firmware
leaves row_inc <=3D 0, the unsigned arithmetic either shrinks fb->pitches[0]
below a scanline width (making a later dispc_plane_setup() hit WARN_ON(1)
in pixinc()) or wraps it near UINT_MAX.

The unchecked size calculation can also overflow 32-bit size_t on 32-bit
ARM platforms like K2G, or produce a value near SIZE_MAX that wraps
round_up(size, PAGE_SIZE) to 0 inside
drm_atomic_helper_sro_create_gem_dma_object().

> +	dma_obj =3D drm_atomic_helper_sro_create_gem_dma_object(ddev, dma_addr,
> +							      size);
> +	if (IS_ERR(dma_obj)) {
> +		ret =3D PTR_ERR(dma_obj);
> +		goto err_free_fb;
> +	}
> +
> +	fb->obj[0] =3D &dma_obj->base;
> +
> +	ret =3D drm_framebuffer_init(plane->dev, fb, &tidss_plane_readout_fb_fu=
ncs);

[Severity: High]
Does calling drm_framebuffer_init() here expose an unowned DMA address in
dev->mode_config.object_idr and allow a hardware DMA use-after-free?

During post-commit readout in commit_tail(), tidss_plane_readout_fb() wraps
the raw hardware DMA address of a live userspace GEM buffer without taking
a reference on the backing BO, then publishes the transient framebuffer
(fb_sro) in object_idr via drm_framebuffer_init().  A concurrent DRM master
thread can look up that predictable ID before modeset locks are acquired:

CPU0                                  CPU1
commit_tail()
  drm_atomic_sro_readout_and_compare()
    tidss_plane_readout_fb()
      drm_framebuffer_init(fb_sro)
        drm_mode_object_register()
                                      drm_mode_setplane(fb_sro_id)
                                        drm_framebuffer_lookup()
                                          kref 1 -> 2
    drm_atomic_sro_state_free()
      drm_framebuffer_put(fb_sro)
        kref 2 -> 1
  /* unlocks modeset locks */
                                      setplane_internal(fb_sro)
                                        dispc_plane_setup(dma_addr X)
                                      RMFB + GEM_CLOSE(user BO)
                                        dma_free_wc(X)  <-- DMA UAF

Once the original userspace framebuffer and GEM buffer are closed and freed
via dma_free_wc(), the display controller keeps scanning out DMA address X
through fb_sro, causing IOMMU faults or disclosing reallocated physical
memory onto the display.  The same lookup is also possible via
DRM_IOCTL_MODE_ATOMIC and for the boot-time readout fb whose ID is exposed
by DRM_IOCTL_MODE_GETPLANE.

[ ... ]

> +	drm_for_each_crtc(crtc, dev) {
> +		if (to_tidss_crtc(crtc)->hw_videoport =3D=3D hw_videoport)
> +			return crtc;
> +	}
> +
> +	return ERR_PTR(-ENODEV);
> +}
[ ... ]
> +	crtc =3D tidss_plane_readout_crtc(plane, &crtc_x, &crtc_y,
> +					&normalized_zpos);
> +	if (IS_ERR(crtc)) {
> +		ret =3D PTR_ERR(crtc);
> +
> +		/*
> +		 * tidss_crtc_atomic_disable() disables the overlay layers of
> +		 * the video port, but the planes on a CRTC being disabled
> +		 * aren't disabled in the VID pipeline. A plane that isn't
> +		 * routed to any layer is thus disabled.
> +		 */
> +		if (ret =3D=3D -ENODEV)
> +			goto out;
> +
> +		goto err_runtime_pm;
> +	}

[Severity: Medium]
Does returning -ENODEV when no CRTC matches hw_videoport conflate an
unmanaged video port with an unrouted plane?

If firmware routes a plane to a video port that has no panel or bridge in
Device Tree (so tidss_dispc_modeset_init() created no CRTC for it),
tidss_plane_readout_crtc() returns -ENODEV.  The check above then treats
the plane as disabled and skips tidss_hw_reset(), leaving the overlay layer
enabled on the unmanaged port while Linux considers the VID pipeline free.

Reusing that VID pipeline on another CRTC can trigger DSS sync-lost errors,
as noted in tidss_crtc_atomic_disable().  Returning a distinct error such
as -EINVAL when dispc_ovr_get_plane() succeeds but no CRTC matches would
fall back to a reset instead.

> +	crtc_state =3D drm_atomic_sro_get_crtc_state(state, crtc);
> +	if (!crtc_state) {
> +		ret =3D -ENODEV;
> +		goto err_runtime_pm;
> +	}
> +
> +	/*
> +	 * K2G has no overlay manager to tell us whether the plane is
> +	 * routed, and the planes of a disabled video port are left
> +	 * enabled: a plane on an inactive CRTC isn't scanned out.
> +	 */
> +	if (!crtc_state->active)
> +		goto out;

[Severity: Medium]
Can drm_atomic_sro_get_crtc_state() return NULL and fail post-commit
readout with -ENODEV on partial commits?

Because tidss_atomic_commit_tail() passes DRM_PLANE_COMMIT_ACTIVE_ONLY,
detaching a plane from an inactive CRTC leaves DISPC_VID_ATTRIBUTES.ENABLE
set in hardware.  On K2G, dispc_ovr_get_plane() still unconditionally maps
that plane to video port 0 even when the port is disabled.

When a later blocking commit updates a property on that unbound plane, no
CRTC is included in the commit, so drm_atomic_sro_get_crtc_state() returns
NULL and readout aborts with -ENODEV instead of checking
dispc_vp_is_enabled().  On K3 SoCs, dispc_ovr_get_plane() also scans video
ports without checking dispc_vp_is_enabled(), so a stale overlay layer on a
disabled lower-numbered port can hit the same failure.

[ ... ]

> +	plane_state->src.x1 =3D 0;
> +	plane_state->src.x2 =3D plane_state->src_w;
> +	plane_state->src.y1 =3D 0;
> +	plane_state->src.y2 =3D plane_state->src_h;
> +	plane_state->dst.x1 =3D crtc_x;
> +	plane_state->dst.x2 =3D crtc_x + plane_state->crtc_w;
> +	plane_state->dst.y1 =3D crtc_y;
> +	plane_state->dst.y2 =3D crtc_y + plane_state->crtc_h;

[Severity: Medium]
Should plane_state->src and plane_state->dst be clipped against
crtc_state->mode here?

tidss_plane_atomic_check() calls drm_atomic_helper_check_plane_state() with
can_position =3D true, which clips the committed src and dst rectangles and
updates plane_state->visible, while dispc_plane_setup() programs the
unclipped dimensions into hardware.  When a plane extends past the right or
bottom edge of the active mode, drm_atomic_helper_plane_compare_state()
compares the clipped expected rectangles against these unclipped values and
logs a mismatch.

> +	/*
> +	 * The global alpha register is 8 bits wide and is programmed
> +	 * from the high byte of the 16 bits alpha property.
> +	 * Replicating the byte is the only inverse that preserves the
> +	 * fraction of full opacity (0x00 -> 0x0000, 0xff -> 0xffff)
> +	 * and round-trips through a program-then-readout cycle.
> +	 */
> +	plane_state->alpha =3D
> +		dispc_plane_get_global_alpha(dispc, tplane->hw_plane_id) * 0x0101;

[Severity: Medium]
Does replicating the 8-bit global alpha register into both bytes cause
false state mismatches when comparing against committed 16-bit alpha
values?

dispc_plane_setup() writes state->alpha >> 8, while
drm_atomic_helper_plane_compare_state() checks exact 16-bit equality on
alpha.  Any blocking commit with an alpha whose upper and lower bytes
differ (such as 0x8000, which reads back as 0x8080) will fail comparison
and log a mismatch warning.

[ ... ]

>  static const struct drm_plane_funcs tidss_plane_funcs =3D {
>  	.update_plane =3D drm_atomic_helper_update_plane,
>  	.disable_plane =3D drm_atomic_helper_disable_plane,
>  	.destroy =3D drm_plane_destroy,
>  	.atomic_create_state =3D drm_atomic_helper_plane_create_state,
> +	.atomic_sro_readout_state =3D tidss_plane_atomic_readout_state,
> +	.atomic_sro_compare_state =3D drm_atomic_helper_plane_compare_state,

[Severity: Medium]
Will drm_atomic_helper_plane_compare_state() report spurious mismatches on
color_encoding and color_range for RGB framebuffers?

dispc_plane_setup() only programs the CSC registers for YUV formats, so
tidss_plane_atomic_readout_state() leaves color_encoding and color_range at
their defaults.  Because drm_atomic_helper_plane_compare_state() compares
both fields unconditionally, committing an RGB framebuffer on a plane whose
properties still hold non-default values (for example after scanning out a
YUV buffer) triggers a state mismatch warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D24
