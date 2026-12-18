Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53AE606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVWbf+mf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BAAE10E0D4;
	Fri, 18 Dec 2026 10:37:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC09D10E0D4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:37:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 909BA41A45
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:37:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601D91F000D9;
 Fri, 18 Dec 2026 10:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797590234;
 bh=joBi8usGt06E4usFnOvKOtOqya8q11aS864wpe46Ijw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fVWbf+mfP4dLgidekLraDsTetbJ5vg5CiiZkdyN+0p8GzgMRlsEpBuJkBb58yzQMj
 Y+EkfDZCGWdpS4ohZ12ktV9VNzYM7MlpHvotSVy/TZMJKwJISNrylJUcL23X0iRrZi
 YnKjeU8Tehto+CxJa0AH2HsxW5+TTl/4MeIJ5RZZryzUk71tm+Hd05i8Wtdh4jRD3+
 90oLCTqnl3QQNUNZS/RY0fqXCcB7czr8TvLmAOcioo9kd8zJm949rrntyU9CElv3FF
 4DAiN4IqRSRuICtmDMItWGJwvh1kF9aVSx6N9eZb9htqph/j5/a7ra0q92omBfwZ7l
 SPDNcUPLHdWVQ==
Message-ID: <sashiko-outbox-277337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 7/9] drm/msm/dpu1: Carry the mixers over to created
 CRTC states
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-reset-state-flag-v15-7-3e176d137240@kernel.org>
References: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
 <20261218-drm-reset-state-flag-v15-7-3e176d137240@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:37:13 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/msm/dpu1: NULL deref in dpu_crtc_atomic_check() for planes
  outside commit
- [High] drm/msm/dpu1: DSPP PCC/GC left enabled when created state
  clears color mgmt
- [Medium] drm/msm/dpu1: data race reading plane_fetch_bw and plane_clk
  in atomic check
- [Medium] drm/msm/dpu1: data race reading crc_frame_skip_count in
  atomic check
- [Low] drm/msm/dpu1: commit message omits CRC and plane perf carry-over
  changes
--

commit 5b3d9241c1159e717ae51f1205d7025ab392ccec
Author: Maxime Ripard <mripard@kernel.org>

> drm/msm/dpu1: Carry the mixers over to created CRTC states
>
> drm_atomic_commit_fill_with_defaults() builds its commits out of
> states created through atomic_create_state() instead of duplicating
> the current state. A created CRTC state comes with no mixers, while a
> duplicated state carries the ones currently assigned, since the
> duplication copies the whole state.
>
> dpu_crtc_atomic_check() only goes through dpu_crtc_assign_resources()
> when the mode, the connectors or the color management properties
> changed, so a CRTC that keeps its configuration with a created state
> runs with no mixers at all.
>
> Copy the mixers of the current state over when the new state has
> none, like a duplicated state would have carried them. This is a
> no-op for duplicated states, which already have them.
>
> Only do so for a CRTC that stays enabled. dpu_crtc_assign_resources()
> returns right after dpu_rm_release() for a disabled one, leaving the
> mixers it just released behind in the state it was given, and those
> must not be handed over to a new state where the consumers that don't
> check the CRTC enablement could reach hardware reassigned since.
>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>

[Severity: Low]
Should the commit message also describe the CRC state and plane performance
carry-over changes, or should those be split into separate patches?  The
subject and body only mention CRTC mixers, while the diff also copies
crc_source, crc_frame_skip_count, plane_fetch_bw, and plane_clk.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 77a2d1f6700d0..121581a19458a 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1526,20 +1526,60 @@ static int dpu_crtc_atomic_check(struct drm_crtc =
*crtc,

[ ... ]

> +	/*
> +	 * The CRC source is set on the current state by
> +	 * dpu_crtc_set_crc_source(), and a duplicated state carries it
> +	 * over, along with the vblank reference taken for it. A state
> +	 * created through atomic_create_state() comes with
> +	 * DPU_CRTC_CRC_SOURCE_NONE, which would stall an ongoing capture
> +	 * and leak that reference when the capture gets closed, so carry
> +	 * them over too.
> +	 */
> +	cstate->crc_source =3D old_cstate->crc_source;
> +	cstate->crc_frame_skip_count =3D old_cstate->crc_frame_skip_count;

[Severity: Medium]
Can this plain read of old_cstate->crc_frame_skip_count race with the
vblank interrupt handler?

dpu_crtc_atomic_check() runs in process context with IRQs enabled and only
holds crtc->mutex, while dpu_encoder_vblank_callback() runs in hardirq
context holding only dpu_enc->enc_spinlock and increments
crc_frame_skip_count on the live crtc->state whenever it is less than 2:

CPU0                              CPU1 (<hardirq>)
dpu_crtc_atomic_check()
  cstate->crc_frame_skip_count =3D
    old_cstate->crc_frame_skip_count
                                  dpu_encoder_vblank_callback()
                                    ... -> dpu_crtc_get_crc()
                                      crtc_state->crc_frame_skip_count++
                                      <-- data race / lost increment
drm_atomic_helper_swap_state()
  crtc->state =3D cstate

Besides the data race, snapshotting crc_frame_skip_count before
drm_atomic_helper_swap_state() overwrites any vblank increments that occur
in between, which can drop extra CRC frames or stall capture under
back-to-back commits.

>  	/* don't reallocate resources if only ACTIVE has beeen changed */
>  	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
>  	    crtc_state->color_mgmt_changed) {
>  		rc =3D dpu_crtc_assign_resources(crtc, crtc_state);
>  		if (rc < 0)
>  			return rc;
> +	} else if (crtc_state->enable && !cstate->num_mixers) {

[Severity: High]
Does this leave DSPP PCC and gamma LUT blocks enabled when a created state
resets color management?

When drm_atomic_commit_fill_with_defaults() clears ctm and gamma_lut, it
sets color_mgmt_changed =3D true, so execution takes the
dpu_crtc_assign_resources() branch instead of carrying hw_dspp over.
Because both ctm and gamma_lut are NULL, topology.num_dspp is 0 and
cstate->mixers[i].hw_dspp stays NULL on a zero-initialized created state
(unlike a duplicated state, which retained the old pointer).

During commit, _dpu_crtc_setup_cp_blocks() skips any mixer where hw_dspp is
NULL, so setup_pcc(dspp, NULL), setup_gc(dspp, NULL), and
update_pending_flush_dspp() are never called, leaving the previous CTM or
gamma LUT active in hardware.

[ ... ]

> @@ -1582,6 +1622,23 @@ static int dpu_crtc_atomic_check(struct drm_crtc *=
crtc,
>  			continue;
> =20
>  		dpu_pstate->needs_dirtyfb =3D needs_dirtyfb;
> +
> +		/*
> +		 * The bandwidth and clock of a plane are only computed
> +		 * when it is committed, so the performance check below
> +		 * relies on a duplicated state carrying the ones of the
> +		 * current state. A created plane state comes with none,
> +		 * which would make the check see a CRTC that needs no
> +		 * bandwidth and lower the interconnect vote at the end of
> +		 * the commit while the planes keep being scanned out.
> +		 */
> +		if (!dpu_pstate->plane_fetch_bw && !dpu_pstate->plane_clk) {
> +			struct dpu_plane_state *dpu_old_pstate =3D
> +				to_dpu_plane_state(drm_atomic_get_old_plane_state(state, plane));
> +
> +			dpu_pstate->plane_fetch_bw =3D dpu_old_pstate->plane_fetch_bw;
> +			dpu_pstate->plane_clk =3D dpu_old_pstate->plane_clk;
> +		}

[Severity: High]
Can drm_atomic_get_old_plane_state(state, plane) return NULL here and cause
a NULL pointer dereference?

drm_atomic_crtc_state_for_each_plane_state() iterates every plane in
crtc_state->plane_mask, falling back to the live const plane->state when a
plane is not part of state.  For a plane absent from state (such as during
a CRTC-only DRM_IOCTL_MODE_ATOMIC commit), drm_atomic_get_old_plane_state()
returns NULL, and to_dpu_plane_state(NULL) evaluates to NULL.

Because dpu_plane_sspp_atomic_update() only computes plane_fetch_bw and
plane_clk in commit_work after state swap (and zeroes them at the start of
each update), a visible plane from a preceding nonblocking commit can have
both fields zero while live.  A subsequent CRTC-only commit then enters
this branch, immediately dereferences NULL dpu_old_pstate, and also casts
away const to mutate live plane->state without holding plane->mutex.

Checking that the plane is actually present in state (for example checking
dpu_old_pstate for NULL, or doing the carry-over in
dpu_plane_atomic_check()) would avoid both issues.

[Severity: Medium]
Even when the plane is present in state, does reading
dpu_old_pstate->plane_fetch_bw and plane_clk here race with commit_work of
the previous nonblocking commit?

dpu_crtc_atomic_check() runs before drm_atomic_helper_swap_state() waits on
old_plane_state->commit->hw_done, while the prior commit's
msm_atomic_commit_tail() holds only kms->commit_lock (not crtc->mutex or
plane->mutex) when updating those fields:

CPU0 (commit N+1)                 kworker (commit N)
                                  msm_atomic_commit_tail()
                                    dpu_plane_sspp_atomic_update()
                                      pstate->plane_fetch_bw =3D 0;
                                      pstate->plane_clk =3D 0;
dpu_crtc_atomic_check()
  read dpu_old_pstate->plane_fetch_bw
  <-- data race (reads 0 or partial)
                                      for (...)
                                        pstate->plane_fetch_bw +=3D ...
drm_atomic_helper_swap_state()
  wait_for_completion(...hw_done)

This can copy zero or partial single-pipe values, under-voting interconnect
bandwidth and causing display underruns, or produce torn 64-bit reads on
32-bit ARM platforms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-reset-=
state-flag-v15-0-3e176d137240@kernel.org?part=3D7
