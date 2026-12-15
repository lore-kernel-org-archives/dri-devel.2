Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01E9606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeuADr1c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FF8210FFFD;
	Tue, 15 Dec 2026 15:15:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 609FD10FFF8;
 Tue, 15 Dec 2026 15:15:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C07D43678;
 Tue, 15 Dec 2026 15:15:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85281F00936;
 Tue, 15 Dec 2026 15:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347704;
 bh=KFZPlYw4JQ/rnYXcjWa8UBfW706kc50+p59ivizO0Q8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZeuADr1cWRsAB4oynD0hdVIaAV4Jf3i4P/FAF8FIZBHn9XjKCXpyQzpzH7ez7I4Vm
 MkoLy3DsfTDHEtHx7DxR8K+yo8yNyOcZv4kBBHYT6yWnPZl6rKhqmqB2m9ME+anNpb
 DK50iccQqtJnj4Q4hKUDYMYMRQVi9+ocOnnWgFH4dwb49p3pRTc7Uos1/jm9Bi9VQD
 1kSQjiNl4udQmxjrELM1IcFTzimYUWfMeBM8mOfjZ0u2fLGOBMhmh6VxeabC/VEcK3
 ox9V53At8Z3hi4OZQiv9eelYQZOuCPIIjMcMzIsmS52xDiFPC8fkD/KVRcF7iYeOVU
 QSYq4Q36a+Q/g==
Message-ID: <sashiko-outbox-270921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 10/11] drm/i915/cursor: Use the slow path for legacy
 updates with a color pipeline
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-11-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-11-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:15:03 +0000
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
- [Medium] drm/i915/cursor: slowpath fallback stalls cursor on CRTC
  vblank
- [Medium] drm/i915/cursor: fastpath leaves stale CUR_COLOR_CTL tone
  mapping active
--

commit 04e6f3e69851236981499119401db298126a9621
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/cursor: Use the slow path for legacy updates with a color pipeline

This commit makes intel_legacy_cursor_update() fall back to the atomic
slow path whenever old_plane_state->uapi.color_pipeline is set.

> The slow path of a legacy cursor update still programs the registers
> without waiting for the vblank, so the cost is limited to the atomic
> commit overhead.

[Severity: Medium]
Does the slow path actually avoid waiting for vblank when a page flip is
in flight on the CRTC?

drm_atomic_helper_update_plane() attaches the CRTC via
drm_atomic_get_plane_state() and runs a blocking drm_atomic_commit().
Although legacy_cursor_update pre-completes flip_done for the cursor
commit itself, intel_atomic_commit_tail() still calls
drm_atomic_helper_wait_for_dependencies() ->
drm_crtc_commit_wait(old_crtc_state->commit), which blocks on flip_done
of any preceding CRTC page flip until the next vblank.

Rapid cursor updates also hit stall_checks(crtc, false) in
drm_atomic_helper_setup_commit(), blocking on cleanup_done of earlier
commits while holding crtc->mutex.

Since legacy cursor updates cannot modify colorop properties, preserving
the already-duplicated hw color state in
intel_cursor_fastpath_update_plane_state() instead of wiping it in
intel_plane_copy_uapi_to_hw_state(NULL, ...) would avoid falling back to
the slow path altogether.

> diff --git a/drivers/gpu/drm/i915/display/intel_cursor.c b/drivers/gpu/dr=
m/i915/display/intel_cursor.c
> index 155aec0d753ec..4f7ca5f4febaf 100644
> --- a/drivers/gpu/drm/i915/display/intel_cursor.c
> +++ b/drivers/gpu/drm/i915/display/intel_cursor.c
> @@ -929,6 +929,14 @@ intel_legacy_cursor_update(struct drm_plane *_plane,
>  	    intel_crtc_needs_fastset(crtc_state))
>  		goto slow;
> =20
> +	/*
> +	 * The fastpath rebuilds the hw state without the colorops, which
> +	 * would drop the color pipeline. Take the slowpath, the color
> +	 * state is then preserved by the atomic helpers.
> +	 */
> +	if (old_plane_state->uapi.color_pipeline)
> +		goto slow;

[Severity: Medium]
Can this guard still leave stale tone mapping active in CUR_COLOR_CTL
after the color pipeline is cleared while the cursor is invisible?

If a cursor with tone mapping enabled and a non-NULL fb moves off-screen
(or onto the other pipe of a joiner CRTC), i9xx_cursor_disable_arm()
disables the cursor without clearing CUR_COLOR_CTL.  When userspace then
clears COLOR_PIPELINE to NULL via an atomic commit,
intel_plane_atomic_calc_changes() returns early because
!was_visible && !visible, leaving CUR_COLOR_CTL untouched in hardware.

Atomic commits rely on intel_plane_atomic_calc_changes() setting
need_color_update =3D true when the plane later becomes visible.  If
userspace instead moves the cursor back on-screen via
DRM_IOCTL_MODE_CURSOR, old_plane_state->uapi.color_pipeline is NULL so
the fastpath runs, intel_plane_duplicate_state() resets need_color_update
to false, and i9xx_cursor_update_arm() skips
intel_color_cursor_program_pipeline(), re-enabling the cursor with stale
tone mapping until a modeset or another atomic color update.

Setting need_color_update =3D true in the fastpath on a
!old_plane_state->uapi.visible to new_plane_state->uapi.visible
transition (or taking the slow path on that transition) would ensure
CUR_COLOR_CTL is reprogrammed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D10
