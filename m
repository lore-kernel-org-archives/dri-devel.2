Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164C3606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsF+F+j6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8546010E867;
	Sat, 19 Dec 2026 15:29:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 020D010E867
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:29:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DE018442D5;
 Sat, 19 Dec 2026 15:29:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB87D1F000D9;
 Sat, 19 Dec 2026 15:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797694179;
 bh=PwRqYxGR+xHjdZxLWTa6fejy1kJwSWYZPNGCZ8h23WM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZsF+F+j6lXBSx9NYRcBVLPTW+OATz0sluKvRXnB9gHI2G/pcvNVJWd9T4GQFK6nWw
 ly32K12u7+i5o81ubUFYJnXpsPq+jk9DU9Q/ryCd37Mdd/Qpr/lT4+Z8hVX9YmOV/O
 uowUWTO0tNTQXVG4eqXf9i7phB52Py9jp8TREPyaDX4bF1+w60fHbvsKgSK67IpwWc
 2x3Zs5P15U7WJNUj4VJHwh0xu+VZM5oZzmO8q9KCCZOzBJQXq6ezFpITPSFA0TwVKE
 Rc3yWpaJxTtmr+ektGBzHPK0pz6Yt1AZP1KMYcM0g0DX2sKwX+8httCxVhOEHZkNIj
 zSZPMfxjAzNFg==
Message-ID: <sashiko-outbox-279602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] drm/msm/dpu: don't reassign resources on color
 management changes
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-dpu-no-resource-swap-v3-v4-2-bc2ca86ca387@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
 <20261219-dpu-no-resource-swap-v3-v4-2-bc2ca86ca387@softbase.tech>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:29:39 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dpu: DSPP PCC and GC hardware remain enabled after
  modeset or disable
--

commit 55e16f385df764880790cb1c40791bfeac49bc54
Author: Beat M. Liechti <beat@softbase.tech>

drm/msm/dpu: don't reassign resources on color management changes

This commit stops reassigning CRTC hardware resources on bare
color_mgmt_changed commits and instead forces a modeset in
dpu_crtc_check_mode_changed() when CTM or GAMMA_LUT is enabled without
reserved DSPPs.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 0860f7bd8e91f..620cf2fb0da02 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c

[ ... ]

> @@ -1536,8 +1542,7 @@ static int dpu_crtc_atomic_check(struct drm_crtc *c=
rtc,
>  	bool needs_dirtyfb =3D dpu_crtc_needs_dirtyfb(crtc_state);
> =20
>  	/* don't reallocate resources if only ACTIVE has beeen changed */
> -	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
> -	    crtc_state->color_mgmt_changed) {
> +	if (crtc_state->mode_changed || crtc_state->connectors_changed) {
>  		rc =3D dpu_crtc_assign_resources(crtc, crtc_state);
>  		if (rc < 0)
>  			return rc;

[Severity: Medium]
Can clearing CTM or GAMMA_LUT during a modeset leave the DSPP PCC and GC
blocks enabled in hardware?

With commit "drm/msm/dpu: clear stale mixer state when reassigning CRTC
resources", dpu_crtc_assign_resources() clears hw_dspp to NULL when a modes=
et
drops the DSPP reservation.  _dpu_crtc_setup_cp_blocks() then skips the mix=
er
and dpu_encoder_helper_phys_cleanup() never disables PCC or GC.

On a multi-display setup where another active CRTC prevents DPU power
collapse, the inline DSPP behind the reused Layer Mixer keeps applying the
stale color matrix or gamma LUT to scanout.

Commit "drm/msm: drop the CTM modeset hack from msm_atomic_check()" avoids
forcing a modeset on a bare CTM clear, but a concurrent modeset still hits
this.  Disabling PCC and GC during pipeline teardown before releasing the
DSPP blocks would prevent stale color state from remaining enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-dpu-no-res=
ource-swap-v3-v4-0-bc2ca86ca387@softbase.tech?part=3D2
