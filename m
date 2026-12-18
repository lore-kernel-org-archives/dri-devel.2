Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1785606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQnY67mf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E883113504;
	Fri, 18 Dec 2026 09:46:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65FE6113515
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:46:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9A4A448B2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A4B1F000DA;
 Fri, 18 Dec 2026 09:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797587174;
 bh=2MccFvRq93f/18DunUW3kRmd+jmx0BTeW6AkWF50joA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OQnY67mfpu7Yt4eQNBK8Yc8yAGQ5IuPzlLis0NO3Pc+gOF2xH1LYeExE6kxmuP52O
 n2jMHX1mUE8hjIi9sqV+ih3VyORzcZUrRIOLUmBPjqWvD6Goihju3F3CfpVUdXEIp0
 Ryjlsgp/97NVC+TDxW3yJUx6rFr+H4HlnvIvtk+6+Ci0N2NIwWYpWAXjM6ZZLKTfNi
 j3vTM2sQYuSQHL+0cTw4BHBUsdkZPhXA/tIOLCrvitFQ1gpdIZSEP2k4U5D0CPD8Yd
 5hpL4ylI0yr1MiPL9SZ6/jqYMhDzhbzkGYZnvxmZ7Kovg5WgbekOj6+KQQSHL69jBF
 JgPd4jCwDsRuw==
Message-ID: <sashiko-outbox-277227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 24/29] drm/tidss: plane: Implement hardware state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-24-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-24-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:46:14 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/tidss: tidss_plane_readout_fb() exposes unowned DMA fb in
  object_idr
- [Medium] drm/tidss: 8-bit alpha replication fails 16-bit SRO plane
  comparison
- [Medium] drm/tidss: tidss_plane_readout_fb() ignores vertical
  decimation
- [Medium] drm/tidss: missing VP enable check breaks partial-commit
  plane readout
- [Medium] drm/tidss: tidss_plane_atomic_readout_state() leaves src and
  dst unclipped
- [Medium] drm/tidss: unvalidated DISPC_VID_ROW_INC and size_t overflow
  in plane readout
- [Medium] drm/tidss: fractional src_w/src_h truncation mismatches SRO
  plane comparison
- [Medium] drm/tidss: conflated -ENODEV hides planes routed to unmanaged
  video ports
--

commit a1ff1e60ba7a73e00d429334571a0fc5f7d205ed
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: plane: Implement hardware state readout

This commit implements atomic_sro_readout_state for tidss planes, reading
back plane geometry, routing, blending, and an SRO DMA framebuffer from
the DISPC registers, and hooks up drm_atomic_helper_plane_compare_state().

> diff --git a/drivers/gpu/drm/tidss/tidss_plane.c b/drivers/gpu/drm/tidss/=
tidss_plane.c
> index b0d5d6959b885..a9b4005d1d603 100644
> --- a/drivers/gpu/drm/tidss/tidss_plane.c
> +++ b/drivers/gpu/drm/tidss/tidss_plane.c

[ ... ]

> @@ -176,11 +180,252 @@ static const struct drm_plane_helper_funcs tidss_p=
rimary_plane_helper_funcs =3D {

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
> +
> +	/*
> +	 * The row increment register holds the extra bytes between the
> +	 * end of a row of the picture and the beginning of the next one,
> +	 * which includes any padding the firmware might have programmed.
> +	 */
> +	fb->pitches[0] =3D fb->width * (drm_format_info_bpp(info, 0) / 8) +
> +			 dispc_plane_get_row_inc(dispc, tplane->hw_plane_id) - 1;

[Severity: Medium]
Can vertical decimation slip past this pixel_inc check and corrupt the
readout pitch and height?

In dispc_vid_calc_scaling(), vertical decimation (yinc > 1) is enabled
independently of horizontal decimation (xinc =3D=3D 1) when vertically
downscaling past downscale_limit.  dispc_plane_setup() then writes the
decimated height to DISPC_VID_PICTURE_SIZE, leaves DISPC_VID_PIXEL_INC at
1, and folds yinc into DISPC_VID_ROW_INC.

tidss_plane_readout_fb() will therefore accept the plane, inflate
fb->pitches[0] by yinc, and leave fb->height and plane_state->src_h shrunk
by yinc.  That triggers post-commit state mismatch warnings on pitches[0],
src_h, and src, and on boot handover causes a later commit reusing the
readout fb to misprogram DISPC_VID_ROW_INC.

> +	dma_addr =3D dispc_plane_get_dma_addr(dispc, tplane->hw_plane_id);
> +	size =3D (size_t)fb->pitches[0] * (fb->height - 1) +
> +	       drm_format_info_min_pitch(info, 0, fb->width);
> +	dma_obj =3D drm_atomic_helper_sro_create_gem_dma_object(ddev, dma_addr,
> +							      size);

[Severity: Medium]
Can an unchecked DISPC_VID_ROW_INC value underflow fb->pitches[0] or
overflow size here?

dispc_plane_get_row_inc() returns a signed s32, which hardware can hold as
a negative increment (for vertical flip) or a large value.  Adding it to
the unsigned pitch without requiring row_inc >=3D 1 or checking for overflow
can produce a pitch smaller than one scanline (hitting WARN_ON(1) in
pixinc() if reused) or wrap fb->pitches[0] near U32_MAX.

On 32-bit platforms like K2G, the size calculation can also overflow
size_t, and a size in [SIZE_MAX - PAGE_SIZE + 1, SIZE_MAX] passes the
!size check in drm_atomic_helper_sro_create_gem_dma_object() before
round_up(size, PAGE_SIZE) wraps it to 0.  Validating row_inc >=3D 1 and
using checked arithmetic for pitch and size avoids this.

> +	fb->obj[0] =3D &dma_obj->base;
> +
> +	ret =3D drm_framebuffer_init(plane->dev, fb, &tidss_plane_readout_fb_fu=
ncs);

[Severity: High]
Does calling drm_framebuffer_init() during post-commit readout expose an
unowned DMA framebuffer in object_idr to concurrent userspace ioctls?

After every blocking non-cursor atomic commit, commit_tail() runs
drm_atomic_sro_readout_and_compare(), which wraps the live DMA address of
a userspace GEM object in an unowned drm_gem_dma_object and publishes the
transient fb_sro via drm_mode_object_register().  A concurrent thread or
DRM lessee can look up and pin fb_sro under idr_mutex before
drm_atomic_sro_state_free() releases it, because __drm_mode_object_find()
does not restrict DRM_MODE_OBJECT_FB by file_priv or lease:

CPU0                                    CPU1
commit_tail()
  drm_atomic_sro_readout_and_compare()
    tidss_plane_readout_fb()
      drm_framebuffer_init()
        drm_mode_object_register()
                                        drm_mode_setplane()
                                          drm_framebuffer_lookup()
                                            kref_get_unless_zero()
    drm_atomic_sro_state_free()
      drm_framebuffer_put()
                                        commit fb_sro, close gem_user
                                          dma_free_wc() <-- HW scans out

Once fb_sro is committed onto a plane, closing the original userspace fb
and GEM object frees the backing pages via dma_free_wc() while TI DSS
hardware continues scanning out that stale DMA address, causing a hardware
DMA use-after-free and bypassing cross-client/DRM-lessee framebuffer
isolation.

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
Does returning -ENODEV from tidss_plane_readout_crtc() when no CRTC
matches hw_videoport hide planes routed to unmanaged video ports?

tidss_dispc_modeset_init() skips creating a drm_crtc for hardware video
ports omitted from Device Tree.  If firmware left a plane enabled on such
a video port, tidss_plane_readout_crtc() returns -ENODEV, which
tidss_plane_atomic_readout_state() treats as a disabled plane (leaving
goto err_runtime_pm unreachable) instead of failing readout to trigger
tidss_hw_reset().

That leaves the overlay layer enabled on the unmanaged video port while
Linux considers the VID pipeline free for another CRTC, which can trigger
DSS sync-lost errors as noted in tidss_crtc_atomic_disable().  Returning a
distinct error such as -EINVAL when no CRTC matches hw_videoport would
preserve the error path.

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
Will this abort with -ENODEV on partial commits that touch a detached
plane without including its former CRTC?

tidss_atomic_commit_tail() commits planes with
DRM_PLANE_COMMIT_ACTIVE_ONLY, so detaching a plane from an inactive CRTC
leaves DISPC_VID_ATTRIBUTES_ENABLE_MASK set.  On K2G,
dispc_ovr_get_plane() always reports hw_videoport =3D 0 even when VP0 is
disabled; on a later blocking commit updating a property on that detached
plane without including CRTC 0, drm_atomic_sro_get_crtc_state() returns
NULL and readout fails with -ENODEV instead of checking hardware VP
enablement and treating the plane as disabled.

On multi-VP SoCs (AM625, AM62L, AM65X, J721E), dispc_ovr_get_plane() also
scans video ports without checking dispc_vp_is_enabled(), so a stale
enabled overlay layer on an inactive VP0 can trigger the same -ENODEV or
mask an active plane on VP1.

[ ... ]

> +	dispc_plane_get_picture_size(dispc, tplane->hw_plane_id, &in_w, &in_h);
> +	plane_state->src_w =3D in_w << 16;
> +	plane_state->src_h =3D in_h << 16;

[Severity: Medium]
Will commits with fractional 16.16 src_w or src_h trigger false readout
mismatch warnings?

tidss_plane_atomic_check() accepts non-zero fractional bits in src_w and
src_h, which dispc_vid_calc_scaling() truncates via >> 16 before writing
DISPC_VID_PICTURE_SIZE.  Since readout always sets zero fractional bits
and drm_atomic_helper_plane_compare_state() checks exact 16.16 equality,
any commit with fractional source dimensions will log a state mismatch.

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
Should plane_state->src, plane_state->dst, and plane_state->visible be
clipped against crtc_state->mode here?

tidss_plane_atomic_check() calls drm_atomic_helper_check_plane_state()
with can_position =3D true, which clips src and dst to the CRTC active
dimensions and updates visible, while hardware registers keep the
unclipped sizes and position.  Leaving src and dst unclipped and visible
unconditionally true causes drm_atomic_helper_plane_compare_state() to
report mismatches whenever a plane extends past the right or bottom edge
of the CRTC, and violates the DRM clipped-rectangle invariant on boot
readout.

> +	/*
> +	 * The global alpha register is 8 bits wide and is programmed
> +	 * from the high byte of the 16 bits alpha property.
> +	 * Replicating the byte is the only inverse that preserves the
> +	 * fraction of full opacity (0x00 -> 0x0000, 0xff -> 0xffff)
> +	 * and round-trips through a program-then-readout cycle.
> +	 */
> +	plane_state->alpha =3D
> +		dispc_plane_get_global_alpha(dispc, tplane->hw_plane_id) * 0x0101;

[ ... ]

>  static const struct drm_plane_funcs tidss_plane_funcs =3D {
>  	.update_plane =3D drm_atomic_helper_update_plane,
>  	.disable_plane =3D drm_atomic_helper_disable_plane,
>  	.destroy =3D drm_plane_destroy,
>  	.atomic_create_state =3D drm_atomic_helper_plane_create_state,
> +	.atomic_sro_readout_state =3D tidss_plane_atomic_readout_state,
> +	.atomic_sro_compare_state =3D drm_atomic_helper_plane_compare_state,

[Severity: Medium]
Does replicating the 8-bit hardware alpha break
drm_atomic_helper_plane_compare_state() for general 16-bit alpha values?

dispc_plane_setup() programs only state->alpha >> 8 into
DISPC_VID_GLOBAL_ALPHA, while the committed plane_state->alpha retains all
16 bits.  Replicating the byte turns values such as 0x8000 into 0x8080, so
the exact STATE_CHECK_U16 comparison in
drm_atomic_helper_plane_compare_state() logs false mismatch warnings
whenever the committed upper and lower alpha bytes differ (making the
round-trip claim in the comment inaccurate).  A driver-specific
atomic_sro_compare_state callback comparing alpha at 8-bit precision would
avoid these mismatches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D24
