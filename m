Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6B4606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5Lgvmsk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C4AA10F6AB;
	Tue, 29 Dec 2026 16:04:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FCBE10F73F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:04:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 636AB42379;
 Tue, 29 Dec 2026 16:04:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4D01F000D9;
 Tue, 29 Dec 2026 16:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560250;
 bh=qLAtGlHASET3QHhmxkD36KInpFAPfxb7ZdvMutGo8Gc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=M5LgvmskO7uGsswku28wlHwvgb0DS9Y/kER4r8IjHYojtDE1kENqVrIp+PP76Paao
 oRquvQJYTxiFBug54K7OmBMVYYu5wKgFlJaxGeRZ0Kj+3lTkSUwHT1BcveKq9+PlfD
 7W7x/sk/Ffi3u52Ltq6Ta1fLVHWCVMgoWMOUy626RsKfGWIv88UFJyRNnghsdhx/wO
 wI9IDz3uaOCeH363RY/H+66I9haAammYGFoRWflxBK9gInsXkWqf+HW/Kwdrk+my8X
 dJufSqHDnLjYNs4bL5qHhouyPmgaWwDREwmyqXKUpq5F/8shX9wOXdY7joQcfPr8Bk
 UmBOx/EAsZ8qg==
Message-ID: <sashiko-outbox-291757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/6] drm/msm/dpu: split modes a single layer mixer
 cannot clock
To: "Mahadevan P" <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-lm_fixes_final-v5-1-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
 <20261229-lm_fixes_final-v5-1-a8f2cdba78cd@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:04:09 +0000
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
- [Medium] drm/msm/dpu: dpu_crtc_num_lm_for_mode() over-splits using
  htotal mode clock
- [Medium] drm/msm/dpu: splitting hdisplay =3D=3D 1 or odd width truncates
  crtc_split_width
--

commit 84d09d387ef5c7372474fa7699c579a9ec7cb7bd
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm/dpu: split modes a single layer mixer cannot clock

This commit factors layer mixer count selection into
dpu_crtc_num_lm_for_mode() and requests two mixers when the adjusted mode
clock exceeds max_core_clk_rate, in addition to the existing
MAX_HDISPLAY_SPLIT width check.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index b6ef9746c2fbf..241e0e5f10435 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1387,6 +1387,25 @@ static int dpu_crtc_reassign_planes(struct drm_crt=
c *crtc, struct drm_crtc_state
>  #define MAX_CHANNELS_PER_CRTC PIPES_PER_PLANE
>  #define MAX_HDISPLAY_SPLIT 1080
> =20
> +static u32 dpu_crtc_num_lm_for_mode(struct dpu_kms *dpu_kms,
> +				    const struct drm_display_mode *mode)
> +{
> +	u64 mode_clk;
> +
> +	if (!dpu_kms->catalog->caps->has_3d_merge)
> +		return 1;
> +
> +	if (mode->hdisplay > MAX_HDISPLAY_SPLIT)
> +		return 2;
> +
> +	mode_clk =3D dpu_core_perf_adjusted_mode_clk(mode->clock,
> +						   dpu_kms->perf.perf_cfg);
> +	if (mode_clk * 1000 > dpu_kms->perf.max_core_clk_rate)
> +		return 2;

[Severity: Medium]
Can comparing mode->clock against max_core_clk_rate force two layer mixers
for modes that actually fit in one?

mode->clock includes horizontal blanking (htotal), whereas
_dpu_core_perf_calc_clk() computes the core clock from active pixels
(vtotal * hdisplay * drm_mode_vrefresh(mode)).  A mode with large horizontal
blanking can fit within max_core_clk_rate on one mixer while exceeding it
here.

Doubling topology.num_lm also sets topology.num_dspp to 2 in
dpu_crtc_get_topology() when ctm or gamma_lut is enabled.  On 1-DSPP SoCs
like sc7280 and milos, where only unpaired LM_0 has a DSPP, dpu_rm_reserve()
then fails with -ENAVAIL for modes that previously worked on a single mixer.

[Severity: Medium]
Can this return 2 mixers when mode->hdisplay is 1 or odd?

drm_mode_validate_basic() allows custom modes with hdisplay =3D=3D 1 or odd
widths.  If such a mode has a high enough clock to trigger the split here,
_dpu_crtc_check_and_setup_lm_bounds() computes
crtc_split_width =3D adj_mode->hdisplay / cstate->num_mixers.

For hdisplay =3D=3D 1, crtc_split_width truncates to 0, passes the
max_mixer_width check, and causes _dpu_crtc_program_lm_output_roi() to skip
setup_mixer_out() on both mixers because !drm_rect_visible(lm_roi), leaving
LM_OUT_SIZE unprogrammed while 3D merge and INTF/WB are enabled.  For odd
widths, the combined mixer output is 1 pixel narrower than hdisplay, risking
underruns or frame-done timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-lm_fixes_f=
inal-v5-0-a8f2cdba78cd@oss.qualcomm.com?part=3D1
