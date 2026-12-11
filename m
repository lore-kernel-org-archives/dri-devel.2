Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F16606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWwo4tS6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EA3D11356D;
	Fri, 11 Dec 2026 17:48:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54D3C10E9D7
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:47:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8F10D62258
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:47:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337DD1F01569;
 Fri, 11 Dec 2026 17:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797011276;
 bh=5bA32Iop7Dmb87OOV1jf+vZm0gBaPamV2pWsEhzqBF0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CWwo4tS6MLGO93Ze0hz1I2gw7jlhYJKZfuGvUAWtb9Gfa19gpowdUDBvzm7MlNn1R
 xMbwD5jMWyV0XtHIEs2cPmUFteR/ey83NEFwMPqeuz3AbxRPMxJgVmJ8wQUuQ+nk+N
 I1ZCk2k42i3XKKF4YQtBBA2tPVxVpE6oG8cSPK1XKEOrZSMf2QMiVjmHRCMbrooABS
 3hjCD+qVqa8H2+sgIDN6CsGfY8BjRTk+yIh0HFLB68fnUcvFxbv1cGwiiX6OA13RbA
 5CePSKitHNq7HR8anPQngT9EwFfD7xoK9pwylM3lDh/tIEZXTuLniN/DE5aSibG53s
 RbAsgWBCH59FA==
Message-ID: <sashiko-outbox-264172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 10/30] drm/atomic_helper: Compare actual and readout
 states once the commit is done
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-10-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-10-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:47:55 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/atomic: unconditional post-commit SRO readout and scans
  in commit_tail()
- [Medium] drm/atomic_helper: commit_tail() runs SRO compare on unsynced
  cursor updates
- [Low] drm: unguarded drm_atomic_sro_state_print() on every blocking
  commit
--

commit e35102dca108d5c8df164682335ae4f4afccfca4
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_helper: Compare actual and readout states once the commit is done

This commit adds the atomic_sro_compare_state hook to KMS object vtables
and calls drm_atomic_sro_readout_and_compare() at the end of blocking
commits to verify the hardware state against the committed state.

> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_at=
omic_helper.c
> index ccfe3840d5052..1ef87b753f8cf 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c

[ ... ]

> @@ -2087,6 +2088,50 @@ static void commit_tail(struct drm_atomic_commit *=
state, bool nonblock)
> =20
>  	drm_atomic_helper_commit_cleanup_done(state);
> =20
> +	/*
[ ... ]
> +	 * We later wait for flip_done in
> +	 * drm_atomic_helper_wait_for_flip_done(), which is typically part of
> +	 * drm_mode_config_helper_funcs.atomic_commit_tail, or the equivalent
> +	 * drm_atomic_helper_wait_for_vblank() which is part of
> +	 * drm_atomic_helper_commit_tail().
> +	 *
> +	 * Either way, we're past that point here, so we wouldn't delay the
> +	 * fence signalling.
> +	 */
> +	if (!nonblock)
> +		drm_atomic_sro_readout_and_compare(state);

[Severity: Medium]
Can this run hardware readout before vblank has latched registers on legacy
cursor updates?

When a cursor plane disable or update falls back from async update (for
example, when disabling the cursor or when atomic_async_update is not
implemented), drm_atomic_helper_disable_plane() and
drm_atomic_helper_update_plane() issue a blocking commit with
state->legacy_cursor_update set.  In that case
drm_atomic_helper_setup_commit() completes flip_done immediately without
assigning state->crtcs[i].commit, and drm_atomic_helper_wait_for_vblanks()
returns early without waiting.

Reading hardware state here before the next vblank on double-buffered
planes can read stale registers and emit spurious state mismatch warnings.
Guarding the call with !state->legacy_cursor_update would avoid comparing
unsynced cursor commits.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> index fd08dbd2d73ea..fe05effa6f60b 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c

[ ... ]

> @@ -596,3 +660,243 @@ void drm_atomic_sro_set_private_obj_state(struct dr=
m_atomic_sro_state *state,
[ ... ]
> +bool drm_atomic_sro_readout_and_compare(struct drm_atomic_commit *commit)
> +{
[ ... ]
> +	if (!drm_atomic_sro_device_can_readout(dev))
> +		return true;

[Severity: Medium]
Should post-commit state readout and comparison run unconditionally on
every blocking commit by default?

drm_atomic_sro_status defaults to DRM_ATOMIC_SRO_ENABLED with no Kconfig
or independent toggle to disable post-commit comparison without also
disabling boot-time readout.  Blocking commits are not limited to rare
modesets; runtime paths such as drm_atomic_helper_dirtyfb() and
synchronous drm_mode_atomic_ioctl() also enter commit_tail().

On every blocking commit for an SRO-capable driver, while holding all
commit modeset locks, drm_atomic_sro_device_can_readout() walks every
private object, plane, CRTC, and connector twice, acquiring
connector_list_lock with IRQs disabled per connector.  Then
atomic_sro_build_state() -> drm_atomic_sro_state_alloc() walks connectors
and private objects a third time, performs five device-wide GFP_KERNEL
allocations, reads hardware registers and bridges, and tears down the
state before releasing the locks.

Gating post-commit comparison behind a debug Kconfig or a separate opt-in
toggle, and caching device SRO capability instead of re-scanning all
objects on every commit, would avoid this runtime regression.

> +
> +	readout_state =3D funcs->atomic_sro_build_state(dev, commit);

[Severity: Low]
Does calling atomic_sro_build_state() on every blocking commit run
drm_atomic_sro_state_print() unconditionally even when DRM_UT_ATOMIC is
disabled?

Now that drm_atomic_helper_sro_build_state() runs on the commit path
rather than only once at boot, its unguarded drm_atomic_sro_state_print()
call walks all plane, CRTC, connector, and private-object slots and
invokes their print helpers and driver callbacks on every blocking commit,
only for __drm_printfn_dbg() to discard each drm_printf() call.

Gating the drm_dbg_printer setup and drm_atomic_sro_state_print() call in
drm_atomic_helper_sro_build_state() with drm_debug_enabled(DRM_UT_ATOMIC)
would avoid this wasted work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D10
