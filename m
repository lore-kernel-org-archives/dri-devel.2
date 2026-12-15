Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906F1606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv3LUjVU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE32F10E1BB;
	Tue, 15 Dec 2026 11:56:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0A9D10E169
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:56:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1DD5C601EC;
 Tue, 15 Dec 2026 11:56:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67FC1F01564;
 Tue, 15 Dec 2026 11:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797335762;
 bh=t/NnWUZgp0G98UT6j01HKe+Y/XHluJ7gcpLN3ZgK8U4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mv3LUjVU6nO9El+elyJBNss/pxop4xNt+XjZ262u/ogO0hSUMbuZMQs59cMR8MoHN
 I+E2eon+4sg0UyVG+SUS6TcZOfZgXNkrhCE2Qt8D4icU5PFFJpSRV56x0BSh7rS4O6
 FZgrAFw7NilYtXPwxNO6kWmZUBcAboHSt6qKl62RITZ3hQFzt3iSBqp/2x6PS35SPv
 no90Hvs+TBstDjFhfmlUxCN0NbogfDtQqbeT7SvgNUiKfkfFL12fC5hPZUxFy50rUW
 DmsdL7ZWLvzdHJr5Aa2Mywj27a883eQP0kPSrktr+AbL6ZbMOn7mi3Hq9fPo2j8Rym
 zL/NVtJ1E843w==
Message-ID: <sashiko-outbox-270527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:56:02 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/rockchip: vop2_crtc_atomic_check_dclk() breaks
  RK3566/RK3568 HDMI modesets
- [High] drm/rockchip: vop2_crtc_atomic_check_dclk() queries stale
  parent and dirty PHY
- [High] drm/rockchip: vop2_crtc_atomic_check_dclk() checks raw
  mode.clock not dclk
- [High] drm/rockchip: vop2_crtc_atomic_check_dclk() enforces
  zero-tolerance kHz match
- [High] drm/rockchip: vop2 dclk check rejects valid HDMI/DP modes via
  zero tolerance
- [High] drm/rockchip: vop2_crtc_atomic_check_dclk() races with
  commit_work reparenting
- [Medium] drm/rockchip: vop2_crtc_atomic_check_dclk() gates rejection
  on active
- [Medium] drm/rockchip: vop2 dclk check masks clk errors and overflows
  32-bit rate
- [Medium] drm/rockchip: unratelimited drm_err() in
  vop2_crtc_atomic_check_dclk()
- [Medium] drm/rockchip: vop2_crtc_mode_valid() advertises modes
  rejected in atomic_check
--

commit 744b13e0f790325048a28d6bdeaaeccb2965b8f5
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()

This commit adds vop2_crtc_atomic_check_dclk() to verify that vp->dclk can
match the requested mode clock during vop2_crtc_atomic_check() for active
HDMI and DisplayPort modesets.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52b..16c0e4ae24d14 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>  	return 0;
>  }
> =20
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +					struct drm_crtc *crtc,
> +					struct drm_atomic_commit *state,
> +					struct drm_crtc_state *crtc_state)
> +{
> +	struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(crtc_sta=
te);
> +	unsigned long request_rate, round_rate;
> +
> +	if (crtc_state->active &&
> +	    drm_atomic_crtc_needs_modeset(crtc_state) &&
> +	    (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> +	     vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_DisplayPort)) {

[Severity: Medium]
Should this check gate on crtc_state->enable rather than crtc_state->active?

As documented on struct drm_crtc_state.active in include/drm/drm_crtc.h,
drivers must not consult active to reject an atomic commit because userspace
expects DPMS ON to always succeed.  Gating on active allows an unsupported
mode to commit with enable=3Dtrue and active=3Dfalse, then rejects the later
DPMS ON transition with -EINVAL.

> +		request_rate =3D crtc_state->mode.clock;

[Severity: High]
Does checking raw crtc_state->mode.clock reject valid YUV420 and >600 MHz
modes on RK3588 and RK3576, and validate the wrong frequency for
DRM_MODE_FLAG_DBLCLK?

vop2_crtc_atomic_enable() does not program vp->dclk to mode.clock * 1000.
It starts from adjusted_mode->crtc_clock, applies multi-pixel dividers in
vop2->ops->setup_intf_mux() (halving dclk for YUV420 or >600 MHz modes on
RK3576 in rk3576_set_intf_mux(), and dividing by 2 or 4 up to 600 MHz for
HDMI YUV420 and DP on RK3588 in rk3588_calc_cru_cfg()), and doubles clock
for DRM_MODE_FLAG_DBLCLK.  Querying raw mode.clock * 1000 therefore checks
2x or 4x the actual dclk on YUV420 and >600 MHz modes and fails them with
-EINVAL.

> +		round_rate =3D clk_round_rate(vp->dclk, request_rate * 1000) / 1000;

[Severity: High]
Will this break HDMI modesetting on RK3566 and RK3568 boards?

On RK3566/RK3568, board DTs assign DCLK_VOP0 to parent PLL_HPLL, while
DCLK_VOP0..2 in drivers/clk/rockchip/clk-rk3568.c lack CLK_SET_RATE_PARENT.
PLL_HPLL is only retuned via clk_set_rate(hdmi->ref_clk, ...) inside
dw_hdmi_rockchip_encoder_atomic_mode_set() during atomic_commit, after
atomic_check() has already run.  Because DCLK_VOP0 cannot propagate rate
requests to PLL_HPLL, clk_round_rate() only divides the stale PLL_HPLL rate
and rejects valid HDMI mode switches with -EINVAL.

[Severity: High]
Can clk_round_rate(vp->dclk, ...) evaluate the wrong clock parent or a dirty
HDMI PHY on RK3588 and RK3576?

DCLK_VOP0..2 and DCLK_VP0..2 are registered with CLK_SET_RATE_NO_REPARENT,
and vp->dclk is only reparented to pll_hdmiphy0/1 in
vop2_crtc_atomic_enable() and restored to vp->dclk_src in
vop2_crtc_atomic_disable().  Checking vp->dclk during atomic_check() queries
the CRU instead of pll_hdmiphy when enabling HDMI TMDS from a disabled CRTC,
and queries pll_hdmiphy when switching from HDMI TMDS to DisplayPort or HDMI
FRL.

In addition, when changing output_bpc or bus_format at the same pixel clock
on HDMI TMDS, dw_hdmi_qp_rockchip_encoder_atomic_check() calls
phy_configure() and sets hdptx->pll_config_dirty =3D true, which makes
rk_hdptx_phy_clk_determine_rate() return 0 Hz and causes this check to
reject the modeset with -EINVAL.

[Severity: High]
Can vop2_crtc_atomic_check_dclk() race with nonblocking commit_work that is
still reparenting vp->dclk?

drm_atomic_helper_commit() queues commit_work and releases modeset locks
before commit_tail() runs, so a later atomic_check can run concurrently with
vop2_crtc_atomic_disable() waiting up to 50 ms on dsp_hold_completion before
restoring vp->dclk to vp->dclk_src:

kworker                           CPU0
commit_tail()
  vop2_crtc_atomic_disable()
    vop2_lock(vop2)
    wait_for_completion_timeout(...)
                                  drm_mode_atomic_ioctl()
                                    ...
                                      vop2_crtc_atomic_check_dclk()
                                        clk_round_rate(vp->dclk, ...)
                                          <-- still parented to pll_hdmiphy
    clk_set_parent(vp->dclk, vp->dclk_src)
    vop2_unlock(vop2)

Because clk_round_rate() is called without synchronizing against pending
commits or vop2_lock, an incoming DisplayPort or HDMI FRL modeset can query
pll_hdmiphy instead of vp->dclk_src and fail spuriously with -EINVAL.

[Severity: Medium]
Can this line mask clk_round_rate() errors and overflow unsigned long on
32-bit builds?

clk_round_rate() returns a signed long carrying negative errno on failure,
so dividing by 1000 into unsigned long turns errnos in [-999, -1] into 0
and masks the real error.  Also, on 32-bit ARM builds, userspace mode.clock
values above 4294967 kHz (allowed up to INT_MAX by drm_mode_convert_umode())
overflow unsigned long in request_rate * 1000 before calling
clk_round_rate().

> +		if (round_rate !=3D request_rate) {

[Severity: High]
Does enforcing exact kHz equality reject standard fractional 1000/1001 HDMI
modes and valid modes within standard clock tolerances?

For example, 1080p@59.94Hz (148351648 Hz, mode.clock =3D 148352 kHz) trunca=
tes
to 148351 kHz and fails with -EINVAL despite being within 2.4 ppm of the
requested clock.  Sibling dw_hdmi_rockchip_mode_valid() allows a 0.1%
tolerance (abs(rpclk - pclk) <=3D pclk / 1000), consistent with HDMI and
DisplayPort clock tolerances.

[Severity: High]
Does integer division by 1000 create an asymmetric check that rejects clocks
even 1 Hz below request_rate * 1000?

Truncating toward zero accepts clocks up to +999 Hz above target while
rejecting 148499999 Hz for a 148500 kHz mode.  Rockchip clock drivers round
down to a rate equal to or lower than requested (as handled in
vop_crtc_mode_fixup() in drivers/gpu/drm/rockchip/rockchip_drm_vop.c), so
sub-kHz rounding routinely causes valid modes to fail by 1 kHz.

[Severity: Medium]
Should vop2_crtc_mode_valid() also filter out modes that this check rejects?

vop2_crtc_mode_valid() currently only checks mode->hdisplay against
vp->data->max_output.width, and neither dw_hdmi_qp-rockchip.c nor
dw_dp-rockchip.c filters against vp->dclk.  Without matching pruning in
mode_valid(), modes rejected here remain advertised to userspace and fbdev
and fail unexpectedly at atomic commit time.

> +			drm_err(vp->vop2->drm,
> +				"round rate %lu is not equal to request rate %lu\n",
> +				round_rate, request_rate);
> +			return -EINVAL;
> +		}

[Severity: Medium]
Should this use drm_dbg() or drm_dbg_atomic() instead of unratelimited
drm_err()?

Rejecting an unsupported mode in atomic_check() is normal control flow, and
any DRM_MASTER user can repeatedly trigger it via DRM_IOCTL_MODE_ATOMIC with
DRM_MODE_ATOMIC_TEST_ONLY to flood the kernel log.  Sibling
vop2_crtc_atomic_check_gamma() right above uses drm_dbg().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vop2-check=
-dclk-v1-1-cf6c97d13d92@rock-chips.com?part=3D1
