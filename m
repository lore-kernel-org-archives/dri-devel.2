Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF02F606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxGrBqsf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18C4810E173;
	Mon, 14 Dec 2026 09:52:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1F2B10E173
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:52:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D737E609DB;
 Mon, 14 Dec 2026 09:52:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F481F00936;
 Mon, 14 Dec 2026 09:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797241946;
 bh=cDxDEmDwLiIJ4HP5Lht0PGQiIiw1tlgbKtfHHx6xPpw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dxGrBqsf5eHFRlwcvYh0iyPl4pJROvLl6+nUxUR8bBZbg3cMmhtSi8ckrB7ppRAHF
 YPDwlpSUvqj5K4CZ/g1/JMuFzhjeYFQjyM+EkrDGjTpz4Kz6/Joq2wYL3B12LR6HTx
 5D47DAPMCmZJmE6Uq4Y3GKL1RD8CCkZbjru1j4CQKK+lIMzEwFFPGPA+PIflGVnC0D
 gGzUYXCFbBpfKHqiRqx5qX+Mk72yP9S0vAVRnizTKNZqEGXtfU4Jw7uuZbvMps12aN
 n+qPMNl8lB/c4HhFHCbbw/mTGq5GOTdxQhN9c90Yv6Lssx2+4tDkoDQgT+myAnK7Jj
 ShFwA2EuClQjw==
Message-ID: <sashiko-outbox-268226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/mdp5: clear stale CTL layer staging on CRTC enable
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-b4-mdp5-ctl-clear-v1-1-d1732790854b@proton.me>
References: <20261214-b4-mdp5-ctl-clear-v1-1-d1732790854b@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 09:52:26 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/mdp5: mdp5_crtc_atomic_enable() wipes active staged
  planes
- [Medium] drm/msm/mdp5: deferred CTL flush runs after timing engine
  enable
--

commit 3ee1a093026e8ca04d961fe708838855ec3d9801
Author: Devon Openheim <devopenm@proton.me>

drm/msm/mdp5: clear stale CTL layer staging on CRTC enable

This commit resets CTL layer staging to border-out and queues the LM/CTL
flush bits in mdp5_crtc_atomic_enable() before the encoder enables
timing.

> diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c b/drivers/gpu/drm/=
msm/disp/mdp5/mdp5_crtc.c
> index 1e1fff37380c7..4d081167fcb3a 100644
> --- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
> @@ -570,6 +570,23 @@ static void mdp5_crtc_atomic_enable(struct drm_crtc =
*crtc,
> =20
>  	mdp5_crtc_mode_set_nofb(crtc);
> =20
> +	/*
> +	 * Clear stale CTL layer staging before the encoder enables video
> +	 * timing so Frame 0 on DPMS wake scans out border color instead of
> +	 * fetching from a previously unpinned framebuffer IOVA.
> +	 */
> +	if (mdp5_cstate->ctl && mdp5_cstate->pipeline.mixer) {
> +		u32 flush_mask =3D mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.mixer->=
lm);
> +
> +		if (mdp5_cstate->pipeline.r_mixer)
> +			flush_mask |=3D mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.r_mixer->=
lm);
> +
> +		mdp5_ctl_blend(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
> +			       NULL, NULL, 0, MDP5_CTL_BLEND_OP_FLAG_BORDER_OUT);

[Severity: High]
Does this mdp5_ctl_blend() call wipe out the active planes that
mdp5_crtc_atomic_flush() just staged for this commit?

msm_atomic_commit_tail() commits planes before running the modeset
enable hooks:

drivers/gpu/drm/msm/msm_atomic.c:msm_atomic_commit_tail() {
	...
	drm_atomic_helper_commit_modeset_disables(dev, state);
	drm_atomic_helper_commit_planes(dev, state, 0);
	drm_atomic_helper_commit_modeset_enables(dev, state);
	...
}

Because flags is 0, mdp5_crtc_atomic_flush() -> blend_setup() has
already staged the active planes, and no second flush runs afterward.
Overwriting the CTL layer registers here leaves the display blank
(showing border color) until a later atomic commit updates the CRTC.

> +		mdp5_ctl_commit(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
> +				flush_mask, false);
> +	}

[Severity: Medium]
Can passing start=3Dfalse here still let the video timing engine start
before REG_MDP5_CTL_FLUSH latches the new staging?

With start=3Dfalse, mdp5_ctl_commit() only ORs flush_mask into
ctl->flush_mask without writing REG_MDP5_CTL_FLUSH.  The register write
is deferred until mdp5_vid_encoder_enable(), which enables the timing
engine first:

drivers/gpu/drm/msm/disp/mdp5/mdp5_encoder.c:mdp5_vid_encoder_enable() {
	...
	spin_lock_irqsave(&mdp5_encoder->intf_lock, flags);
	mdp5_write(mdp5_kms, REG_MDP5_INTF_TIMING_ENGINE_EN(intfn), 1);
	spin_unlock_irqrestore(&mdp5_encoder->intf_lock, flags);
	mdp5_ctl_commit(ctl, pipeline, mdp_ctl_flush_mask_encoder(intf), true);
	...
}

Because REG_MDP5_CTL_LAYER_REG is double-buffered behind CTL_FLUSH,
enabling the timing engine before flushing leaves a window where
Frame 0 can still fetch from the stale CTL staging and trigger SMMU
faults and underruns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-mdp5-ct=
l-clear-v1-1-d1732790854b@proton.me?part=3D1
