Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB60E606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKv115jx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EB8B10E266;
	Mon, 14 Dec 2026 14:07:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 534E110F67D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:07:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 68F3560CD4;
 Mon, 14 Dec 2026 14:07:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D1C31F00936;
 Mon, 14 Dec 2026 14:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797257256;
 bh=qGon6J7Ks98ZItG5CyDVUVQeWY2sAqSCXv68S7c7teY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YKv115jxuLRL0nZITLhuildAqnLmwcadUmaDozEHqGEOQkGdANytuC0znKLKDa4Es
 q6c0Hgs1cwSrh3/0FFQmldxUi1pcgyDV7Kdbv35oAM6d2JY8UUUSqKbv9D4jTWxAr+
 Zuy6HBvIMQ3UDwH8zK14amnAzh/TgwhoFprTc3qIViSduCmE8XBJo1E6VYPBONQl+3
 eEUBmL9eSQLULBlmm9CCyzegbR+CSEmRRaf/J0REAIlO0L5W+EtjZ++mlAYSHI4ZiK
 DmHb2vLJkxXgpkLrB07hRxE39PobgkPBU0zRDyFz7X62krRlxG8gTGkHOXzwBT4fAw
 67ZS9P66WfIKQ==
Message-ID: <sashiko-outbox-268668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/mdp5: clear stale CTL staging on disable and
 flush before enable
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-b4-mdp5-ctl-clear-v2-1-315aafa80a13@proton.me>
References: <20261214-b4-mdp5-ctl-clear-v2-1-315aafa80a13@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:07:35 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/msm/mdp5: mdp5_crtc_atomic_flush() overwrites border-out on
  DPMS off
- [High] drm/msm/mdp5: mdp5_crtc_atomic_disable() clears new state CTL
  and mixers
- [Medium] drm/msm/mdp5: disable-time CTL flush cannot latch after
  encoder stops
- [Medium] drm/msm/mdp5: disable CTL blend/commit races with
  complete_flip() IRQ
- [Low] drm/msm/mdp5: commit message misstates commit_planes vs
  encoder_enable order
- [Low] drm/msm/mdp5: missing Fixes trailer for deferred CTL flush
  ordering fix
--

commit 2110f002ecc8f12c45160c5404f067615b1e74dc
Author: Devon Openheim <devopenm@proton.me>

> drm/msm/mdp5: clear stale CTL staging on disable and flush before enable
>
> When waking a video-mode CRTC from DPMS off, mdp5_vid_encoder_enable()
> starts the interface timing engine before drm_atomic_helper_commit_planes=
()
> updates the SSPP source address and flushes the new framebuffer. If the
> CTL layer staging registers still reference the previous SSPP whose
> framebuffer IOVA was unpinned while blanked, Frame 0 triggers a burst of
> SMMU context faults followed by an interface underrun (0x04000000).

[Severity: Low]
Is this ordering description accurate?  In msm_atomic_commit_tail(),
drm_atomic_helper_commit_planes() runs before
drm_atomic_helper_commit_modeset_enables() and mdp5_vid_encoder_enable().

Plane SSPP addresses and CTL staging are already written during
commit_planes(); what was deferred until after TIMING_ENGINE_EN is the
REG_MDP5_CTL_FLUSH write queued via mdp5_cstate->defer_start.

> Clear CTL layer staging to border-out in mdp5_crtc_atomic_disable()
> before pm_runtime_put_sync() so stale SSPP references are cleared when
> disabling the CRTC rather than overwriting freshly staged planes in
> mdp5_crtc_atomic_enable(). Also call mdp5_ctl_commit(..., true) before
> enabling REG_MDP5_INTF_TIMING_ENGINE_EN in mdp5_vid_encoder_enable() so
> the flushed pipeline state takes effect before Frame 0 scanout begins.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes the deferred CTL flush ordering introduced when defer_start
was added.  Should this include:

  Fixes: f9cb8d8d836e ("drm/msm/mdp5: rework CTL START signal handling")

> diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c b/drivers/gpu/drm/=
msm/disp/mdp5/mdp5_crtc.c
> index 1e1fff37380c7..a5c6b75470d1d 100644
> --- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
> @@ -505,6 +505,24 @@ static void mdp5_crtc_atomic_disable(struct drm_crtc=
 *crtc,
>  		mdp_irq_unregister(&mdp5_kms->base, &mdp5_crtc->pp_done);
> =20
>  	mdp_irq_unregister(&mdp5_kms->base, &mdp5_crtc->err);
> +
> +	/*
> +	 * Clear CTL layer staging to border-out while the CRTC is disabled
> +	 * so a subsequent DPMS wake cannot fetch from a previously unpinned
> +	 * framebuffer IOVA before new planes are staged.
> +	 */
> +	if (mdp5_cstate->ctl && mdp5_cstate->pipeline.mixer) {
> +		u32 flush_mask =3D mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.mixer->=
lm);
> +
> +		if (mdp5_cstate->pipeline.r_mixer)
> +			flush_mask |=3D mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.r_mixer->=
lm);

[Severity: High]
Does mdp5_cstate here point to the new CRTC state rather than the old
one being disabled?

By the time mdp5_crtc_atomic_disable() runs, crtc->state has already been
swapped.  On a single-commit encoder switch or dual-to-single mixer
transition, mdp5_cstate->ctl and pipeline.r_mixer reflect the incoming
state, so this clears and flushes the incoming CTL (or omits the outgoing
right mixer) while leaving stale SSPP staging on the outgoing CTL.  Using
drm_atomic_get_old_crtc_state(state, crtc) would target the pipeline
actually being torn down.

> +		mdp5_ctl_blend(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
> +			       NULL, NULL, 0, MDP5_CTL_BLEND_OP_FLAG_BORDER_OUT);
> +		mdp5_ctl_commit(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
> +				flush_mask, true);
> +	}

[Severity: High]
Won't mdp5_crtc_atomic_flush() immediately overwrite this border-out
staging on a standard DPMS-off commit?

In msm_atomic_commit_tail(), drm_atomic_helper_commit_modeset_disables()
is followed by drm_atomic_helper_commit_planes(dev, state, 0) without
DRM_PLANE_COMMIT_ACTIVE_ONLY.  When crtc_state->active goes false while
enable stays true and planes remain attached, plane_state->visible stays
true, so mdp5_crtc_atomic_flush() -> blend_setup() re-stages the old
SSPPs into REG_MDP5_CTL_LAYER_REG and crtc_flush_all() queues their flush
bits into ctl->flush_mask, defeating the mitigation.

[Severity: Medium]
Can this mdp5_ctl_commit() actually latch the border-out staging after
the encoder has already been disabled?

disable_outputs() disables the encoder before the CRTC.  In video mode,
mdp5_vid_encoder_disable() has already cleared TIMING_ENGINE_EN and
waited for the final vsync, and in command mode ctl->encoder_enabled is
already false so REG_MDP5_CTL_START is not triggered.  Without a latch
event, the border-out configuration stays pending in REG_MDP5_CTL_FLUSH
instead of taking effect in hardware.

[Severity: Medium]
Can this blend and commit sequence race with complete_flip() in hardirq
context on a full CRTC disable?

mdp5_crtc_atomic_disable() does not unregister or synchronize
mdp5_crtc->vblank, and crtc->state->enable is already false after state
swap.  If a pending vblank IRQ fires between mdp5_ctl_blend() and
mdp5_ctl_commit():

mdp5_crtc_atomic_disable()
  mdp5_ctl_blend(..., BORDER_OUT)
    writes REG_MDP5_CTL_LAYER_REG =3D BORDER_COLOR
    ctl->pending_ctl_trigger =3D lm_mask
  <hardirq>
    mdp5_crtc_vblank_irq() -> complete_flip()
      if (ctl && !crtc->state->enable)
        mdp5_ctl_blend(..., 0)          <-- overwrites LAYER_REG to 0
  mdp5_ctl_commit(..., flush_mask, true)

Because ctl->hw_lock is not held across the blend-to-commit sequence and
ctl->pending_ctl_trigger is updated outside ctl->hw_lock, complete_flip()
can clear BORDER_COLOR back to 0 or race on pending_ctl_trigger and drop
MDP5_CTL_FLUSH_CTL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-mdp5-ct=
l-clear-v2-1-315aafa80a13@proton.me?part=3D1
