Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC87606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WN5cuaxd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 794B210F7A3;
	Tue, 29 Dec 2026 16:09:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFE6410F7A3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:09:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10EE3611D8;
 Tue, 29 Dec 2026 16:09:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06D41F000DB;
 Tue, 29 Dec 2026 16:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560577;
 bh=uMY45FbcPHTSLTWmigIXtvUtIqc51aCVTpH8LVf6fJ0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WN5cuaxdxrzylX7VeNQuNavBBJ2x0jDuSCFP5ua0C81+ky9Ueu187IxikwIqksOF2
 sO1SQUJkiO3YZ4vlHE/xYIoPJMmRNBXA3M1mdWtjdA9gdSuo8MXsLp0Nw4k5OuDqRI
 9IiapJ7TXJBCSsgEM+iLmaBhKjQHr4tcysardr4/Qc8qS5ZDMEiydMCCpKY/7uBKjf
 r5kiahl0+xViVJD0WkDpEw5TnJzN+kFepO9sWpEqS/o4uYt/KQKKVBJwdx9jfsgrVi
 4eZ2HGLvqeSCB/LbY/3c5+Vkc8/2tBVhZQCkNXkRHViVD44iqnLqljSx2M4ANSPS2f
 38a0UyecgaTMA==
Message-ID: <sashiko-outbox-291760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/6] drm/msm/dpu: check mode against PINGPONG or DSC
 max width
To: "Mahadevan P" <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-lm_fixes_final-v5-4-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
 <20261229-lm_fixes_final-v5-4-a8f2cdba78cd@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:09:37 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/msm/dpu: missing DSC encoder width validation in
  mode_valid path
- [Medium] drm/msm/dpu: CRTC width limit exceeds 2 * max_linewidth in
  dpu_plane_split()
- [Medium] drm/msm/dpu: dual-DSI CWB clone mode under-reserves LM and
  PINGPONG blocks
- [Low] drm/msm/dpu: commit message misstates PINGPONG/DSC width in
  topology helper
- [Low] drm/msm/dpu: unused DPU_8_x_MAX_PINGPONG_0_WIDTH macro in
  dpu_hw_catalog.h
- [Low] drm/msm/dpu: dpu_crtc_mode_valid() overlooks non-virtual-plane
  width cap
--

commit e2cf72cb886fe2bf64877e5922f5743d90215fd2
Author: Jessica Zhang <jesszhan0024@gmail.com>

drm/msm/dpu: check mode against PINGPONG or DSC max width

This patch replaces max_mixer_width and MAX_HDISPLAY_SPLIT checks in
dpu_crtc with PINGPONG and DSC encoder buffer width limits.

> The layer-mixer count for a merge-capable, non-DSC mode is chosen by
> dpu_crtc_num_lm_for_mode(); feed the PINGPONG/DSC derived width to it as
> the split threshold in place of the removed MAX_HDISPLAY_SPLIT, so the
> pixel-rate floor added earlier keeps high-refresh modes that now fit
> within a single PINGPONG buffer split across two mixers.

[ ... ]

> [MP: rebased on msm-next; fed PINGPONG/DSC width into
>  dpu_crtc_num_lm_for_mode() instead of open-coding the width test]

[Severity: Low]
Is the commit message accurate about feeding a PINGPONG/DSC derived
width into dpu_crtc_num_lm_for_mode()?

Both dpu_crtc_get_topology() and dpu_crtc_mode_valid() pass only
msm_display_get_max_pingpong_width(), and dpu_crtc_get_topology() only
calls dpu_crtc_num_lm_for_mode() when topology.num_dsc =3D=3D 0.  DSC width
is checked separately in dpu_crtc_check_dsc_width().

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index fd0905cb0a10a..d694fb2366d89 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c

[ ... ]

> @@ -1426,6 +1444,8 @@ static struct msm_display_topology dpu_crtc_get_top=
ology(
> =20
>  	topology.cwb_enabled =3D drm_crtc_in_clone_mode(crtc_state);
> =20
> +	single_lm_width =3D msm_display_get_max_pingpong_width(dpu_kms);
> +
>  	/*
>  	 * Datapath topology selection
>  	 *
> @@ -1454,7 +1474,8 @@ static struct msm_display_topology dpu_crtc_get_top=
ology(
>  		topology.num_lm =3D 2;
>  	else if (dpu_kms->catalog->caps->has_3d_merge &&
>  		 topology.num_dsc =3D=3D 0)
> -		topology.num_lm =3D dpu_crtc_num_lm_for_mode(dpu_kms, mode);
> +		topology.num_lm =3D dpu_crtc_num_lm_for_mode(dpu_kms, mode,
> +							   single_lm_width);
>  	else
>  		topology.num_lm =3D 1;

[Severity: Medium]
Can bonded dual-DSI with concurrent writeback now reserve only one LM
and one PINGPONG?

With dual-DSI cloned to writeback, topology.num_intf is 3 and
topology.cwb_enabled is true, so dpu_crtc_get_topology() bypasses the
(topology.num_intf =3D=3D 2 && !topology.cwb_enabled) branch and falls
through to dpu_crtc_num_lm_for_mode().

Previously MAX_HDISPLAY_SPLIT (1080) forced num_lm =3D 2, but raising
single_lm_width to 4096/5120 lets non-DSC dual-DSI modes that fit a
single LM clock get num_lm =3D 1.

With num_pp =3D=3D 1 and num_phys_encs =3D=3D 2,
dpu_encoder_virt_atomic_mode_set() computes num_pp_per_intf =3D 1 / 2 =3D 0
and assigns hw_pp[0] to both physical DSI encoders, aliasing the same
PINGPONG block across both interfaces.

> @@ -1464,6 +1485,26 @@ static struct msm_display_topology dpu_crtc_get_to=
pology(
>  	return topology;
>  }
> =20
> +static int dpu_crtc_check_dsc_width(struct dpu_kms *dpu_kms,
> +				    const struct drm_display_mode *mode,
> +				    u32 num_dsc)
> +{
> +	u32 max_dsc_encoder_width;
> +
> +	if (!num_dsc)
> +		return 0;
> +
> +	if (dpu_kms->catalog->mdss_ver->core_major_ver < 6)
> +		max_dsc_encoder_width =3D DPU_1_x_MAX_DSC_ENCODER_WIDTH;
> +	else
> +		max_dsc_encoder_width =3D DPU_6_x_MAX_DSC_ENCODER_WIDTH;
> +
> +	if (DIV_ROUND_UP(mode->hdisplay, num_dsc) > max_dsc_encoder_width)
> +		return -E2BIG;
> +
> +	return 0;
> +}

[Severity: Medium]
Should the DSC encoder width limit also be enforced in the mode_valid
path rather than only in dpu_crtc_assign_resources()?

Raising dpu_crtc_mode_valid() from max_mixer_width to max_pingpong_width
(and 2 * max_pingpong_width) lets modes wider than
num_dsc * max_dsc_encoder_width (for example, wider than 5120 on a 2-DSC
DPU 6.x+ platform) pass probing.

Neither dpu_encoder_helper_funcs nor msm_dsi_host_check_dsc() checks
this limit, so those modes are advertised to userspace only to fail
atomic modeset with -E2BIG.

[ ... ]

> @@ -1650,13 +1696,14 @@ static enum drm_mode_status dpu_crtc_mode_valid(s=
truct drm_crtc *crtc,
>  						const struct drm_display_mode *mode)
>  {
>  	struct dpu_kms *dpu_kms =3D _dpu_crtc_get_kms(crtc);
> +	int max_pingpong_width =3D msm_display_get_max_pingpong_width(dpu_kms);
>  	u64 adjusted_mode_clk;
> =20
>  	/* if there is no 3d_mux block we cannot merge LMs so we cannot
>  	 * split the large layer into 2 LMs, filter out such modes
>  	 */
>  	if (!dpu_kms->catalog->caps->has_3d_merge &&
> -	    mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
> +	    mode->hdisplay > max_pingpong_width)
>  		return MODE_BAD_HVALUE;
> =20
>  	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].featur=
es) &&

[Severity: Low]
Does this break mode filtering on platforms without 3D merge or SmartDMA
when booted with msm.dpu_use_virtual_planes=3D0?

On sc7180, sm6350, and msm8996, mixer[0] sets DPU_MIXER_SOURCESPLIT so
the max_linewidth check is skipped, while max_pingpong_width (4096/5120)
now allows modes wider than max_linewidth (2560) such as 3840x2160@30Hz.

With virtual planes disabled, dpu_plane_assign_resources() cannot
allocate a second SSPP and falls back to
dpu_plane_try_multirect_parallel(), which fails with -E2BIG because none
of their SSPPs support SmartDMA.

[ ... ]

> @@ -1677,10 +1725,10 @@ static enum drm_mode_status dpu_crtc_mode_valid(s=
truct drm_crtc *crtc,
>  		return MODE_CLOCK_HIGH;
> =20
>  	/*
> -	 * max crtc width is equal to the max mixer width * 2 and max height is=
 4K
> +	 * max crtc width is equal to the max pingpong width * 2 and max height=
 is 4K
>  	 */
>  	return drm_mode_validate_size(mode,
> -				      2 * dpu_kms->catalog->caps->max_mixer_width,
> +				      2 * max_pingpong_width,
>  				      4096);
>  }

[Severity: Medium]
Can this advertise modes wider than 2 * catalog->caps->max_linewidth
that dpu_plane_split() will reject with -E2BIG?

When DPU_MIXER_SOURCESPLIT is set, neither dpu_crtc_mode_valid() nor
_dpu_crtc_check_and_setup_lm_bounds() caps mode->hdisplay by
2 * max_linewidth.  Because dpu_crtc_get_topology() allocates at most
two mixers, dpu_plane_split() uses a single stage of at most two pipes
and rejects any plane wider than 2 * max_linewidth.

On DPU 3.x-7.x SoCs such as sc7280 (2 * max_linewidth =3D 4800), modes
like 5120x1440 now pass mode_valid and then fail atomic_check when a
fullscreen plane is attached.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu=
/drm/msm/disp/dpu1/dpu_hw_catalog.h
> index 7e0dfed99c712..7cd09f7438614 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> @@ -24,6 +24,13 @@
>  #define DPU_MAX_IMG_WIDTH 0x3fff
>  #define DPU_MAX_IMG_HEIGHT 0x3fff
> =20
> +#define DPU_1_x_MAX_PINGPONG_WIDTH	4096
> +#define DPU_6_x_MAX_PINGPONG_WIDTH	5120
> +#define DPU_8_x_MAX_PINGPONG_0_WIDTH	8960

[Severity: Low]
Is DPU_8_x_MAX_PINGPONG_0_WIDTH needed yet?  It has no users in the
tree, so it could wait until the resource manager support for
PINGPONG_0 is added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-lm_fixes_f=
inal-v5-0-a8f2cdba78cd@oss.qualcomm.com?part=3D4
