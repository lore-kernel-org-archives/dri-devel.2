Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9005F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWQmgy/9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB95110FEC0;
	Tue, 15 Dec 2026 13:24:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 162C210E369
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:23:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D96D64101D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:23:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4561F00936;
 Tue, 15 Dec 2026 13:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340998;
 bh=I+1fiiXRanjbJsxMoyG+YoWin6mjfwKkpbY7hUdQmKQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bWQmgy/96mQoiqAvYJC59wNXIJD0nfja5q0jaFNz+k+r9XAcZjRbt539MxOHoziOJ
 8PzguBVFj0ICxPRtWiKd1UW2yYzigqKzqAGFSfZBglYz/LQO1tsRdU9h4cYFwAFXKd
 vLlqmkeTD2adGg/YdFg1Rv3zvghkgvlDQeqXfDfen+gW2EIytmf8SIiFFfrfmgCIaz
 cuYeoA2NWZZZBZ9YZxHigaF7VG4XwNxViVOHGOPy39rtYnKOhje9sIZ7A0AqTFwwsM
 aeWUskGxBV3yG6scTKuLPXr9+Tav+EtfM7NjNuigWm+Vlx1rVvf7b5UkLIbFc78hZb
 g6D72KEQWZR1g==
Message-ID: <sashiko-outbox-270659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 08/10] drm/msm/dpu1: Carry the mixers over to
 created CRTC states
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-drm-reset-state-flag-v14-8-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
 <20261215-drm-reset-state-flag-v14-8-40835a6ec943@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:23:18 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/msm/dpu1: NULL deref in dpu_crtc_atomic_check() for planes
  outside commit
- [High] drm/msm/dpu1: DSPP PCC/GC left enabled when created state
  clears color mgmt
- [Medium] drm/msm/dpu1: data race reading plane_fetch_bw/plane_clk in
  atomic check
- [Medium] drm/msm/dpu1: data race reading crc_frame_skip_count in
  atomic check
- [Medium] drm/msm/dpu1: _dpu_plane_atomic_disable() skips teardown on
  created states
- [Low] drm/msm/dpu1: commit message omits CRC and plane perf carry-over
  changes
--

commit 01647b5ef718f400e73e118614273fecc4231bca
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
The commit message only describes carrying the mixers over, while the diff
also carries over CRTC CRC state (crc_source and crc_frame_skip_count) and
plane bandwidth/clock values (plane_fetch_bw and plane_clk).  Should the
commit message mention all three changes, or should the CRC and plane
performance changes be split into separate patches?

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 77a2d1f6700d0..121581a19458a 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1526,20 +1526,60 @@ static int dpu_crtc_atomic_check(struct drm_crtc =
*crtc,
>  									  crtc);
>  	struct dpu_crtc *dpu_crtc =3D to_dpu_crtc(crtc);
>  	struct dpu_crtc_state *cstate =3D to_dpu_crtc_state(crtc_state);
> +	struct dpu_crtc_state *old_cstate =3D
> +		to_dpu_crtc_state(drm_atomic_get_old_crtc_state(state, crtc));

[ ... ]

> +	cstate->crc_source =3D old_cstate->crc_source;
> +	cstate->crc_frame_skip_count =3D old_cstate->crc_frame_skip_count;

[Severity: Medium]
Can copying old_cstate->crc_frame_skip_count here race with
dpu_crtc_get_crc() in hardirq context and lose skip-count increments?

dpu_crtc_atomic_check() runs with IRQs enabled holding only crtc->mutex,
while dpu_encoder_vblank_callback() -> dpu_crtc_vblank_callback() ->
dpu_crtc_get_crc() increments crc_frame_skip_count on live crtc->state
holding only dpu_enc->enc_spinlock:

CPU0 (atomic commit)              <hardirq>
dpu_crtc_atomic_check()
  cstate->crc_frame_skip_count =3D
    old_cstate->crc_frame_skip_count  <-- data race
                                  dpu_encoder_vblank_callback()
                                    dpu_crtc_vblank_callback()
                                      dpu_crtc_get_crc()
                                        crtc_state->crc_frame_skip_count++
drm_atomic_helper_swap_state()
  crtc->state =3D cstate                <-- overwrites increment

Any vblank interrupt incrementing crc_frame_skip_count while it is below 2
in the window between atomic_check() and swap_state() gets rolled back,
which can drop CRC frames or stall capture during back-to-back commits.

>  	/* don't reallocate resources if only ACTIVE has beeen changed */
>  	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
>  	    crtc_state->color_mgmt_changed) {
>  		rc =3D dpu_crtc_assign_resources(crtc, crtc_state);
>  		if (rc < 0)
>  			return rc;
> +	} else if (crtc_state->enable && !cstate->num_mixers) {

[Severity: High]
Does taking dpu_crtc_assign_resources() on color_mgmt_changed leave DSPP
PCC and GC enabled in hardware when a created state clears color
management?

When drm_atomic_commit_fill_with_defaults() resets a CRTC that had ctm or
gamma_lut enabled, the zero-allocated state has both set to NULL and
color_mgmt_changed set to true.  dpu_crtc_assign_resources() then requests
num_dspp =3D 0, leaving cstate->mixers[i].hw_dspp as NULL.

During commit, _dpu_crtc_setup_cp_blocks() skips any mixer where hw_dspp is
NULL, so setup_pcc(dspp, NULL), setup_gc(dspp, NULL), and the DSPP flush
never run.  Because LMs are hardwired in-line to their paired DSPPs, the
old color matrix or gamma LUT stays active and corrupts displayed colors.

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
>  	}

[Severity: High]
Will drm_atomic_get_old_plane_state(state, plane) return NULL here and
trigger a NULL pointer dereference when a plane attached to the CRTC is not
part of the atomic commit?

drm_atomic_crtc_state_for_each_plane_state() falls back to the live const
plane->state for planes absent from state.  After a nonblocking commit
enables a visible plane, plane->state is swapped in with plane_fetch_bw and
plane_clk still zero until commit_work runs dpu_plane_sspp_atomic_update().
A subsequent CRTC-only commit (such as updating GAMMA_LUT or OUT_FENCE_PTR)
hits this branch with a NULL dpu_old_pstate and oopses.

Even if dpu_old_pstate were non-NULL, writing to dpu_pstate here mutates
live plane->state without holding plane->mutex.  Carrying plane_fetch_bw
and plane_clk over in dpu_plane_atomic_check() instead would only touch
planes actually present in the commit.

[Severity: Medium]
Even for planes that are part of the commit, can reading
dpu_old_pstate->plane_fetch_bw and plane_clk here race with
dpu_plane_sspp_atomic_update() in the previous nonblocking commit's
commit_work?

dpu_crtc_atomic_check() runs before drm_atomic_helper_swap_state() waits on
the previous commit's hw_done, while commit_work zeroes and accumulates
both u64 fields without holding modeset locks:

CPU0 (commit_work)                CPU1 (next atomic commit)
dpu_plane_sspp_atomic_update()
  pstate->plane_fetch_bw =3D 0
  pstate->plane_clk =3D 0
                                  dpu_crtc_atomic_check()
                                    dpu_old_pstate->plane_fetch_bw
                                      <-- data race (0 or torn u64)
  pstate->plane_fetch_bw +=3D ...

Reading zero or a partial single-pipe sum lowers the interconnect vote and
can cause display underruns, and on 32-bit ARM platforms a torn 64-bit read
can cause spurious -E2BIG failures in dpu_core_perf_crtc_check().

[Severity: Medium]
Does _dpu_plane_atomic_disable() in drivers/gpu/drm/msm/disp/dpu1/dpu_plane=
.c
also need to handle created plane states when disabling an active plane?

When drm_atomic_commit_fill_with_defaults() disables a wide multirect plane
using dpu_plane_create_state(), the zero-allocated new state has NULL
pipe[i].sspp pointers.  After swap_state(), _dpu_plane_atomic_disable()
inspects plane->state instead of old_plane_state, skips every pipe, and
never calls pipe->sspp->ops.setup_multirect(pipe) to reset the right pipe
back to solo mode (or trace_dpu_plane_disable()).

Hardware multirect state then stays stale while disabled and if the SSPP is
reused on the color-fill path, which returns before setup_multirect().
Reading the old plane state in _dpu_plane_atomic_disable() would preserve
the teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-reset-=
state-flag-v14-0-40835a6ec943@kernel.org?part=3D8
