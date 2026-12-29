Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B827A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia+PPhtf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33FB410E82D;
	Tue, 29 Dec 2026 16:03:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76DB410E82D
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:03:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B39BD609F7;
 Tue, 29 Dec 2026 16:03:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E68F1F000D9;
 Tue, 29 Dec 2026 16:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560213;
 bh=bzPD7RrbC2JV6LnGu8uJTKFZ6LjhBlV8znRfXTqlaYM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ia+PPhtfEAcveWIImh7MbX/uP2LGKA/+cu3PXALKiCXlH4l+K5Q+WQhvUlDvm4Zuh
 PY53YIk7ekl7FW+FVD3pwEV7Qc6lmmG/CJ+s6rXUrMyybo+EnmetLD33xebl7n98Pe
 60gaJoCIVKYRBbTB3J2FP8VzgWRajcm02qAxnuykzh1GNFeNfpc6A7/ay7pMv0fdCX
 B8Z8gXLAbiiwwwnsikfLRTm2XOVu4B/GjOPRFh6dkTlXWRK/TXhRIKDhH1pIbmvo9Y
 I7yTT8fxcMoVz0wxLn8Y06JbERCZl4BHVBrAq09VQJ4k9hyTfpT0e59PqJVoZ+hlih
 e+XGNxY8ug8RA==
Message-ID: <sashiko-outbox-291755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/6] drm/msm/dpu: limit the mode width to a pipe if
 the LM has no source split
To: "Mahadevan P" <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-lm_fixes_final-v5-3-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
 <20261229-lm_fixes_final-v5-3-a8f2cdba78cd@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:03:32 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dpu: capping hdisplay at max_linewidth breaks modes
  on sm6150/sm6125
- [Low] drm/msm/dpu: commit message contradicts tree and hides
  sm6150/sm6125 narrowing
--

commit ff2888f633f1a9068f3fd170c57cf0c13ffa0230
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm/dpu: limit the mode width to a pipe if the LM has no source split

This commit adds a check in _dpu_crtc_check_and_setup_lm_bounds() and
dpu_crtc_mode_valid() to reject modes whose hdisplay exceeds max_linewidth
when DPU_MIXER_SOURCESPLIT is not set.

> max_mixer_width used to reject wider modes. Now that the mode is checked
> against the PINGPONG width (4096/5120), keep max_linewidth as an extra
> bound when source split isn't available.

[Severity: Low]
Is this description accurate for the tree at this commit?

Neither _dpu_crtc_check_and_setup_lm_bounds() nor dpu_crtc_mode_valid()
checks PINGPONG width here; both still validate against max_mixer_width
until the later commit "drm/msm/dpu: check mode against PINGPONG or DSC
max width".

Also, on sm6150 and sm6125, max_mixer_width is 2560 while max_linewidth is
2160 without DPU_MIXER_SOURCESPLIT, so this patch narrows the accepted mode
width from 2560 to 2160 rather than keeping an existing bound.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 361d296da8b02..fd0905cb0a10a 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -775,6 +775,10 @@ static int _dpu_crtc_check_and_setup_lm_bounds(struc=
t drm_crtc *crtc,
>  	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
>  		return -E2BIG;
> =20
> +	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].featur=
es) &&
> +	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
> +		return -E2BIG;
> +
>  	for (i =3D 0; i < cstate->num_mixers; i++) {
>  		struct drm_rect *r =3D &cstate->lm_bounds[i];
>  		r->x1 =3D crtc_split_width * i;
> @@ -1655,6 +1659,10 @@ static enum drm_mode_status dpu_crtc_mode_valid(st=
ruct drm_crtc *crtc,
>  	    mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
>  		return MODE_BAD_HVALUE;
> =20
> +	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].featur=
es) &&
> +	    mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
> +		return MODE_BAD_HVALUE;
> +
>  	adjusted_mode_clk =3D dpu_core_perf_adjusted_mode_clk(mode->clock,
>  							    dpu_kms->perf.perf_cfg);

[Severity: Medium]
Does capping mode->hdisplay at max_linewidth regress valid modes on sm6150
and sm6125?

Both SoCs lack DPU_MIXER_SOURCESPLIT and set max_mixer_width to 2560 with
max_linewidth at 2160.  Missing DPU_MIXER_SOURCESPLIT limits each blend
stage to one SSPP pipe, not the CRTC output width to one pipe's fetch
width.

Modes between 2161 and 2560 pixels wide (such as 2560x1440 over DP) can
still be driven by compositing two <=3D 2160-wide planes on separate blend
stages.  Rejecting them in dpu_crtc_mode_valid() and
_dpu_crtc_check_and_setup_lm_bounds() makes those modes unreachable
instead of enforcing the single-pipe limit per plane in dpu_plane_split().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-lm_fixes_f=
inal-v5-0-a8f2cdba78cd@oss.qualcomm.com?part=3D3
