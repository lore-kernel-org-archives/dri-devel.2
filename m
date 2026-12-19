Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9B2606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laZBjcFD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1E3D10E1B6;
	Sat, 19 Dec 2026 15:28:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C39B810E1B6
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:28:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E6B840644;
 Sat, 19 Dec 2026 15:28:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DB8E1F000D9;
 Sat, 19 Dec 2026 15:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797694121;
 bh=mejJXa+7vpnZOxhlKLlKAlRvjkrnL5rXhZfQAQt748Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=laZBjcFDGCYTWPLAdadqnnCqTrV5yKubIgFRuoJsOeUfxP2mbUpb1RSWj5e3ZjWuH
 MjfCziUIAXiFtVT5KeGNiEQWHHxJWj70al3p4eBIMFXh3Zmpc2DvgSrj60X0imonVi
 GjiuSmRWuQoJH4A812stF7KANNvUmfI5Sicb/0JVgWQn1vwYpy+MIHaAB0DqTUG91t
 yGuJMG9WjsJU6mzgWyjWabYCpxFuo9rqBQevnptMXE58l8tBzFKMuwHN5pFYv33Bt9
 1oUkd75ju8hxriP6bz3juhrKbKQi8HuudqPyy25RBA5BslESQqWjv6s9DoM5amLbWv
 TSeDgii9klaTg==
Message-ID: <sashiko-outbox-279601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] drm/msm: drop the CTM modeset hack from
 msm_atomic_check()
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-dpu-no-resource-swap-v3-v4-3-bc2ca86ca387@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
 <20261219-dpu-no-resource-swap-v3-v4-3-bc2ca86ca387@softbase.tech>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:28:40 +0000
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
- [Medium] drm/msm/dpu: DSPP PCC and GC left enabled in hardware when
  DSPPs are released
--

commit 6db3292e9306ae662b420fc381bc57bc919ab47f
Author: Beat M. Liechti <beat@softbase.tech>

drm/msm: drop the CTM modeset hack from msm_atomic_check()

This commit removes the CTM modeset check and allow_modeset override from
msm_atomic_check(), leaving DSPP modeset decisions to
dpu_crtc_check_mode_changed().

> diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_a=
tomic.c
> index a8babf1dbe0d3..7b480981becc5 100644
> --- a/drivers/gpu/drm/msm/msm_atomic.c
> +++ b/drivers/gpu/drm/msm/msm_atomic.c
> @@ -185,22 +185,7 @@ int msm_atomic_check(struct drm_device *dev, struct =
drm_atomic_commit *state)
>  {
>  	struct msm_drm_private *priv =3D dev->dev_private;
>  	struct msm_kms *kms =3D priv->kms;
> -	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
> -	struct drm_crtc *crtc;
> -	int i, ret =3D 0;
> -
> -	/*
> -	 * FIXME: stop setting allow_modeset and move this check to the DPU
> -	 * driver.
> -	 */
> -	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state,
> -				      new_crtc_state, i) {
> -		if ((old_crtc_state->ctm && !new_crtc_state->ctm) ||
> -		    (!old_crtc_state->ctm && new_crtc_state->ctm)) {
> -			new_crtc_state->mode_changed =3D true;
> -			state->allow_modeset =3D true;
> -		}
> -	}
> +	int ret =3D 0;
> =20
>  	if (kms && kms->funcs && kms->funcs->check_mode_changed)
>  		ret =3D kms->funcs->check_mode_changed(kms, state);

[Severity: Medium]
Can releasing a CRTC's DSPP blocks during a modeset leave PCC and GC
enabled in hardware?

When an active CRTC with CTM or GAMMA_LUT enabled performs a modeset that
clears both properties, dpu_crtc_assign_resources() releases the DSPP and,
after commit "drm/msm/dpu: clear stale mixer state when reassigning CRTC
resources", zeroes cstate->mixers so hw_dspp becomes NULL.

_dpu_crtc_setup_cp_blocks() is the only caller of setup_pcc() and
setup_gc(), and it skips the mixer when hw_dspp is NULL. Neither
dpu_crtc_disable() nor dpu_encoder_helper_phys_cleanup() disables PCC/GC
or stages a DSPP flush on teardown.

Because each DSPP sits directly downstream of its paired Layer Mixer, the
stale color matrix or gamma LUT stays active and corrupts displayed colors
until DPU power-collapses or another commit reserves and reprograms that
DSPP.

Disabling PCC and GC and staging a DSPP flush during CRTC teardown while
the old hw_dspp is still known would avoid leaving them active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-dpu-no-res=
ource-swap-v3-v4-0-bc2ca86ca387@softbase.tech?part=3D3
