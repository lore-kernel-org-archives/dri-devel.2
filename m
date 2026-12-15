Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03302606A326
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3nUOZGs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2089112041;
	Tue, 15 Dec 2026 15:21:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACA76112023;
 Tue, 15 Dec 2026 15:20:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 799C84080E;
 Tue, 15 Dec 2026 15:20:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360381F01564;
 Tue, 15 Dec 2026 15:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797348056;
 bh=aEEWmINf4Q92z7mc30g7fq52QBX8w4jP7Ai4wUMPLy8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=R3nUOZGs3PsZSN0a9Vr0WlzJwRJEeYgy9PcIPYTJu8ut+dmnKzZByA9cUn7HnVju8
 SQKNUu+XUVGANzqD7ciNvFZGlhEEUI4P3pjPgjBFgdgJiwQ5oJDEUT0kXwnBgY8qBR
 64Gkf+e92H8n2KkBZroZCKoARkZD977Qx++nMgSTu6/mCkm8HiRFsRc57Fs9mYZNOL
 6w2WSlmOtyxQk+yFDCQlFZRsYP288ZIHbWH+YCjKASmb4F6MWmLFC2ESZpVo6PbDtB
 du/3G0YKg+i2exMCnxe9ozDfbmminbzud0l8Og3bzJmPUomv/SRuDQ8XxABzZqinup
 PgUw8/b8Xl2TQ==
Message-ID: <sashiko-outbox-270937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 11/11] drm/i915/cursor: Expose the color pipeline
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-12-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-12-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:20:55 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/cursor: stale CUR_COLOR_CTL on legacy cursor
  fastpath re-enable
- [Medium] drm/i915/cursor: legacy cursor slowpath stalls for vblank
  under CRTC lock
--

commit 9a5cbafbac90b218430526b4067076a8b35729a8
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/cursor: Expose the color pipeline

This patch defines a cursor color pipeline with a 3x3 CSC and tone mapper
multiplier and initializes it on cursor planes for display version 12 and
newer.

> diff --git a/drivers/gpu/drm/i915/display/intel_cursor.c b/drivers/gpu/dr=
m/i915/display/intel_cursor.c
> index 4f7ca5f4febaf..fad4aa84db295 100644
> --- a/drivers/gpu/drm/i915/display/intel_cursor.c
> +++ b/drivers/gpu/drm/i915/display/intel_cursor.c

[ ... ]

> @@ -1257,6 +1258,9 @@ intel_cursor_plane_create(struct intel_display *dis=
play,
>  	drm_plane_create_blend_mode_property(&cursor->base,
>  					     BIT(DRM_MODE_BLEND_PREMULTI));
> =20
> +	if (DISPLAY_VER(display) >=3D 12)
> +		intel_color_pipeline_plane_init(&cursor->base, pipe);
> +
>  	zpos =3D DISPLAY_RUNTIME_INFO(display)->num_sprites[pipe] + 1;
>  	drm_plane_create_zpos_immutable_property(&cursor->base, zpos);

[Severity: Medium]
Can re-enabling the cursor via the legacy cursor fastpath leave stale tone
mapping enabled in CUR_COLOR_CTL?

i9xx_cursor_update_arm() only calls intel_color_cursor_program_pipeline()
when plane_state->uapi.visible is true and either need_color_update or
intel_crtc_needs_modeset() is set.  Updating or disabling the cursor while
offscreen therefore leaves CUR_TONE_MAP_ENABLE latched in hardware.

If userspace enables tone mapping, moves the cursor offscreen and clears
COLOR_PIPELINE to 0 via atomic commits, and then moves it back onscreen
with DRM_IOCTL_MODE_CURSOR, intel_legacy_cursor_update() takes the
fastpath because old_plane_state->uapi.color_pipeline is NULL.

Unlike intel_plane_atomic_calc_changes(), the fastpath duplicates the
state with need_color_update =3D false and never sets it on the
invisible-to-visible transition, leaving stale tone-map attenuation active
until a modeset or another atomic color update.

Setting need_color_update when !old_plane_state->uapi.visible transitions
to new_plane_state->uapi.visible in the legacy fastpath would keep
CUR_COLOR_CTL in sync.

[Severity: Medium]
Can the legacy cursor slowpath stall for a full frame period while holding
crtc->mutex and cursor->mutex once COLOR_PIPELINE is attached?

Commit "drm/i915/cursor: Use the slow path for legacy updates with a color
pipeline" assumes the slow path avoids waiting for vblank.  However,
drm_atomic_helper_update_plane() adds the CRTC to the atomic state via
drm_atomic_get_plane_state() and runs a synchronous drm_atomic_commit().

intel_atomic_swap_state() passes stall =3D true to
drm_atomic_helper_swap_state() to wait on old_crtc_state->commit->hw_done,
and intel_atomic_commit_tail() calls
drm_atomic_helper_wait_for_dependencies() to wait on hw_done and flip_done.

When a nonblocking page flip is in flight, neither completes until after
vblank.  Because drm_mode_cursor_common() holds both crtc->mutex and
crtc->cursor->mutex across that wait, every legacy cursor update caps the
cursor rate to the refresh rate and blocks concurrent CRTC commits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D11
