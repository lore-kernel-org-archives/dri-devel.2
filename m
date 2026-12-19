Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9E2606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqBwqyok
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB19810E150;
	Sat, 19 Dec 2026 07:49:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EA0410E150
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:49:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1E31A452A9;
 Sat, 19 Dec 2026 07:49:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F451F000D9;
 Sat, 19 Dec 2026 07:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797666545;
 bh=e7e33Q6/SPY4g4PTD/6I6UaxomLQPw0ENa1C/Q6HOg4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BqBwqyokqrgpW32/TOkPZ4n6EJgn/1+X4xeO6NqXumU7YXmgRqg+Gr42HclBzxoJD
 nXPGwz8IXDQEwL+xIGQIlZX6m2EfEGcBImZC1kMH1JiM9X/WCUFMOl2C/IKgmmQQSF
 DR7ersarZJF3luJdc+60tx0vxL5pNbgYqQQa9+/apMp1nf4Xv/PSHFDoq6el7Q9lNt
 ct6Vz3tgLHiTZuZmi9wIm6NKYZhx9hiPoJyGnYFMrX4jYTy5LGemE/cx2iuRyN/H6U
 e+Swm2Ax1Cq6P0O2rTO39T4tGFsQqtxI2TnTcK88SEdlnf+z43PJF/9kk7uvaclITc
 COZZe4A8Wna0A==
Message-ID: <sashiko-outbox-279204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:49:04 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/rockchip: vop2_crtc_atomic_check_dclk() breaks
  RK3566/RK3568 HDMI modesets
- [High] drm/rockchip: vop2_crtc_atomic_check_dclk() queries stale
  pll_hdmiphy parent
- [Medium] drm/rockchip: vop2_crtc_mode_valid() advertises modes
  rejected in atomic_check
- [Medium] drm/rockchip: signed long request_rate overflow in
  vop2_crtc_atomic_check_dclk()
- [Medium] drm/rockchip: uninitialized stack reads via
  rk3588_get_dclk_rate()
--

commit 1435746153097cd6301f7ebc48ab37c9fe90ad28
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()

This commit adds vop2_crtc_atomic_check_dclk() to verify that the rounded
video port pixel clock is within 0.5% of the requested rate for HDMI and
DisplayPort outputs when using the system CRU.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index c7e68981707dd..75389b190af57 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>  	return 0;
>  }
> =20
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +				       struct drm_crtc *crtc,
> +				       struct drm_atomic_commit *state,
> +				       struct drm_crtc_state *crtc_state)
> +{
> +	struct vop2 *vop2 =3D vp->vop2;
> +	struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(crtc_sta=
te);
> +	struct drm_encoder *encoder;
> +	long request_rate =3D 0, round_rate;

[ ... ]

> +	drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask)=
 {
> +		struct rockchip_encoder *rkencoder =3D to_rockchip_encoder(encoder);
> +
> +		request_rate =3D vop2->ops->get_dclk_rate(vp, rkencoder->crtc_endpoint=
_id,
> +							crtc_state);
> +	}

[Severity: Medium]
Can calling vop2->ops->get_dclk_rate() on RK3588 read uninitialized stack
variables inside rk3588_calc_cru_cfg()?

This introduces the first caller of rk3588_get_dclk_rate() (added in
commit "drm/rockchip: vop2: Add get_dclk_rate callback"), which passes
four uninitialized stack integers to rk3588_calc_cru_cfg().  The HDMI
branch never assigns *dclk_out_div and the DisplayPort branch never
assigns *if_pixclk_div or *if_dclk_div, yet rk3588_calc_cru_cfg()
unconditionally passes all four to ilog2() and logs *if_pixclk_div and
*if_dclk_div via drm_dbg().

Initializing those divider outputs to 1 at the start of
rk3588_calc_cru_cfg() (or in rk3588_get_dclk_rate()) would avoid the
undefined behavior on every RK3588 DisplayPort or CRU-clocked HDMI atomic
check.

> +
> +	if (crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_DBLCLK)
> +		request_rate *=3D 2;
> +
> +	if (!request_rate)
> +		return -EINVAL;
> +
> +	round_rate =3D clk_round_rate(vp->dclk, request_rate);

[Severity: High]
Does clk_round_rate(vp->dclk, request_rate) break HDMI modesets on RK3566
and RK3568?

RK3566 and RK3568 do not have pll_hdmiphy0 or pll_hdmiphy1, so HDMI
modesets fall through to this check.  Board devicetrees parent DCLK_VOP0
to PLL_HPLL, but DCLK_VOP0..2 in drivers/clk/rockchip/clk-rk3568.c have
CLK_SET_RATE_NO_REPARENT and lack CLK_SET_RATE_PARENT, so clk_round_rate()
can only integer-divide the current PLL_HPLL rate.

PLL_HPLL is only retuned later during atomic commit via
clk_set_rate(hdmi->ref_clk, ...) in
dw_hdmi_rockchip_encoder_atomic_mode_set().  As a result, valid HDMI mode
switches (such as 720p at 74.25 MHz to 1080p at 148.5 MHz) or initial
bringup from a lower boot PLL_HPLL rate will fail with -EINVAL whenever
request_rate is not within 0.5% of an integer divisor of the stale
PLL_HPLL frequency.

[Severity: High]
Can clk_round_rate(vp->dclk, request_rate) query a stale pll_hdmiphy
parent on RK3588 and RK3576?

On RK3588 (DCLK_VOP0..2) and RK3576 (DCLK_VP0..2), vp->dclk is registered
with CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT, so clk_round_rate()
delegates strictly to whichever parent is currently attached.  While a
video port drives HDMI TMDS, vop2_crtc_atomic_enable() reparents vp->dclk
to pll_hdmiphy0 or pll_hdmiphy1, and vop2_crtc_atomic_disable() only
restores vp->dclk_src during commit-time disable.

When an active HDMI TMDS CRTC switches to DisplayPort or HDMI 2.1 FRL,
vop2_crtc_atomic_check_dclk() runs before vop2_crtc_atomic_disable(), so
vp->dclk is still parented to pll_hdmiphy.  The same mismatch also races
during nonblocking commits because drm_atomic_helper_commit() drops
modeset locks while commit_work sleeps in vop2_crtc_atomic_disable():

CPU0 (commit_work)                CPU1
vop2_crtc_atomic_disable()
  vop2_lock(vop2)
  wait_for_completion_timeout(...)
                                  vop2_crtc_atomic_check_dclk()
                                    clk_round_rate(vp->dclk, ...)
                                      <-- still parented to pll_hdmiphy
  clk_set_parent(vp->dclk,
                 vp->dclk_src)
  vop2_unlock(vop2)

In both cases, rk_hdptx_phy_clk_determine_rate() ignores the requested
rate and returns the PHY's stale HDMI rate (or 0 when pll_config_dirty is
set), rejecting valid DisplayPort and HDMI FRL modesets with -EINVAL.
Querying vp->dclk_src on video ports that have one (while keeping
vp->dclk on ports without a separate dclk_src, such as RK3568 and RK3588
VP3) would avoid evaluating the HDMI PHY parent.

> +	if (round_rate < 0)
> +		return -EINVAL;
> +	if (abs(round_rate - request_rate) > request_rate / 200) {
> +		drm_dbg(vp->vop2->drm,
> +			"round rate %ld differs from request rate %ld by more than 0.5%%\n",
> +			round_rate, request_rate);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can signed long request_rate overflow or go negative and bypass the 0.5%
check?

vop2->ops->get_dclk_rate() returns unsigned long and clk_round_rate()
takes unsigned long, but request_rate is a signed long.  A crafted
DisplayPort mode with mode->clock >=3D 0x40000000 and
DRM_MODE_FLAG_3D_FRAME_PACKING can pass dw_dp_bandwidth_ok() (whose
32-bit mode->clock * bpp / 8 wraps) and overflow signed int crtc_clock to
negative in drm_mode_set_crtcinfo(), which rk3576_get_dclk_rate() and
rk3568_get_dclk_rate() propagate into request_rate.  On 32-bit builds,
high pixel clocks can also overflow signed long in request_rate *=3D 2 or
wrap modulo 2^32 in get_dclk_rate().

Because only !request_rate is rejected, a negative request_rate is passed
to clk_round_rate() as a huge unsigned long, triggers signed overflow
undefined behavior in abs(round_rate - request_rate), and can bypass the
tolerance check.  Validating adjusted_mode.crtc_clock > 0, using unsigned
long for request_rate with overflow checks before scaling or doubling,
rejecting round_rate <=3D 0, and using abs_diff() would avoid these issues.

[Severity: Medium]
Should vop2_crtc_mode_valid() also filter modes that fail this 0.5% dclk
check?

vop2_crtc_mode_valid() currently only checks mode->hdisplay against
vp->data->max_output.width, and dw_dp_bridge_mode_valid() only checks DP
link bandwidth.  On RK3576 and RK3588 DisplayPort or CRU-clocked HDMI
outputs fed by a fixed CRU PLL (such as the 1188 MHz GPLL), common EDID
modes like 2560x1440 at 241.5 MHz or 1920x1200 at 154 MHz remain
advertised as supported and then fail with -EINVAL at atomic commit time,
breaking automatic fallback in fbdev emulation and compositors when a
monitor's preferred mode is rejected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-vop2-check=
-dclk-v2-0-9b60655e3cd6@rock-chips.com?part=3D3
