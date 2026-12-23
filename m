Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E927606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP8nBLtz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA78310FAA0;
	Wed, 23 Dec 2026 12:58:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C70C10FAA0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:58:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8599E61EED;
 Wed, 23 Dec 2026 12:58:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214B21F000D9;
 Wed, 23 Dec 2026 12:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030710;
 bh=kqYUam5gJ63q86zjSFa8CxZ0qa8AN3ygEjFuxg5Tmd8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HP8nBLtzhmnIzD+nzjoWKjf01daxk8eSPN2yI+YCYwzWedY4wBatHeLdQPMO2qbIv
 +zSqR9UAgsKXfM2QdRsyzSO/Xch1bTJdavXOA/mptUmfTLwtq7FwmsWarbRmUbw8aB
 z+FdP/HdzTjMLb4C5AhZo2/EDrGKk/YDEF1jlWCDwopg0ylvp2FgUqL5wUDNZhPN/t
 VPAFzyMfuYXKjTsIE5wjEZKUyyUodXnbNbYlRhKFvozHvNhUWkgkKAqgQMCntE3qTu
 WVShV2AhqNuiyjtxLvrEX98nZm7iBMXrSv57vuGuC1tXegRlmIcKKvf3mrNPXV3oph
 vK3gUjGnyooqQ==
Message-ID: <sashiko-outbox-286179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/27] drm/bridge: dw-hdmi-qp: Advertise HDMI 2.1 support
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-17-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-17-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:58:29 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/rockchip: dw_hdmi_qp: unset FRL limits default RK3588 to 12
  Gbps
- [High] drm/bridge: dw-hdmi-qp: unlocked PHY power-off races with HDMI
  audio
- [High] drm/rockchip: dw_hdmi_qp atomic_check() skips FRL reconfig and
  mode restore
- [High] drm/rockchip: vop2_hdmi_phy_pll_usable() reparents DCLK to PHY
  PLL in FRL
- [Medium] drm/bridge: dw-hdmi-qp: HDMI 2.1 advertised without
  frl-enable-gpios
- [Medium] drm/bridge: dw-hdmi-qp: incomplete TMDS fallback in
  frl_fallback_tmds()
- [Medium] drm/bridge: dw-hdmi-qp: PHY power_count underflow on init()
  failure
- [Medium] drm/bridge: dw-hdmi-qp: TX disabled before cancelling FRL
  link training
- [Medium] drm/bridge: dw-hdmi-qp: stale audio ACR N/CTS after FRL rate
  fallback
- [Medium] drm/display: drm_connector_hdmi_sync_scdc() skips FRL
  recovery without scrambling
- [Medium] drm/rockchip: dw_hdmi_qp atomic_check() races with FRL work
  on PHY mode/rate
- [Medium] drm/rockchip: vop2_crtc_duplicate_state() leaks frl_enabled
  across encoders
--

commit 222c746b3dc1b29013d0df9a1418b0f3b18907e6
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/bridge: dw-hdmi-qp: Advertise HDMI 2.1 support

This commit advertises HDMI 2.1 and propagates platform FRL limits on
the DW HDMI QP bridge when the platform PHY provides .set_frl_rate().

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/d=
rm/bridge/synopsys/dw-hdmi-qp.c
> index b5fadb2b36790..a45f8f067ab6c 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> @@ -1347,8 +1347,15 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform=
_device *pdev,
>  	if (hdmi->no_hpd) {
>  		hdmi->bridge.supported_hdmi_ver =3D HDMI_VERSION_1_4;
>  	} else {
> -		hdmi->bridge.supported_hdmi_ver =3D HDMI_VERSION_2_0;
>  		hdmi->bridge.ops |=3D DRM_BRIDGE_OP_HPD;
> +
> +		if (!plat_data->phy_ops->set_frl_rate) {
> +			hdmi->bridge.supported_hdmi_ver =3D HDMI_VERSION_2_0;
> +		} else {
> +			hdmi->bridge.supported_hdmi_ver =3D HDMI_VERSION_2_1;

[Severity: Medium]
Should HDMI 2.1 be advertised when frl-enable-gpios is absent in DT?

The rockchip,rk3588-dw-hdmi-qp.yaml binding states that the encoder must
operate in TMDS mode only when frl-enable-gpios is not present, and
in-tree boards such as rk3588s-lubancat-4.dts omit it.

Because dw_hdmi_qp_rockchip_bind() unconditionally passes cfg->phy_ops
with .set_frl_rate populated even when hdmi->frl_enable_gpio is NULL,
these boards now advertise HDMI 2.1 and attempt FRL modeset without the
required external voltage bias control.

[Severity: High]
Can dw_hdmi_qp_bridge_frl_configure() race with HDMI audio callbacks and
trigger an Asynchronous SError panic on RK3588?

Advertising HDMI 2.1 activates drm_connector_hdmi_scdc_work, which calls
dw_hdmi_qp_bridge_frl_configure() during LTS:4 rate fallback or link
re-training.  That function reads hdmi->frl_rate_per_lane and
hdmi->frl_lanes, powers off the PHY, reconfigures it, and powers it back
on without holding hdmi->mutex while hdmi->tmds_char_rate stays non-zero:

CPU0 (scdc_work)                  CPU1 (ALSA audio)
dw_hdmi_qp_bridge_frl_configure()
  hdmi->phy.ops->disable()
                                  dw_hdmi_qp_audio_prepare()
                                    lock(&hdmi->mutex)
                                    hdmi->tmds_char_rate !=3D 0
                                    dw_hdmi_qp_set_audio_interface()
                                      <-- MMIO access while PHY is off

As established by 5da8721da339 ("drm/bridge: dw-hdmi-qp: serialize HDMI
audio callbacks with PHY enable/disable"), accessing DW HDMI QP registers
while the PHY is powered down causes an Asynchronous SError panic on
RK3588.  If hdmi->phy.ops->init() fails in
dw_hdmi_qp_bridge_frl_configure(), the PHY also remains powered off while
hdmi->tmds_char_rate stays non-zero, leaving every subsequent audio
callback exposed to the same panic.

[Severity: Medium]
Can active FRL link-training work re-enable TX after
dw_hdmi_qp_bridge_atomic_disable() calls dw_hdmi_qp_tx_disable()?

dw_hdmi_qp_bridge_atomic_disable() disables TX and clears hdmi->curr_conn
before calling drm_connector_hdmi_disable_frl() to stop scdc_work:

CPU0 (atomic_disable)             CPU1 (scdc_work)
dw_hdmi_qp_tx_disable()
                                  drm_connector_hdmi_frl_ltsp()
                                    frl_tx_start()
                                      dw_hdmi_qp_tx_enable()
                                        <-- re-enables TX datapath
drm_connector_hdmi_disable_frl()
hdmi->phy.ops->disable()

A similar TOCTOU race exists in dw_hdmi_qp_setup_tmds(), which checks
hdmi->curr_conn under hdmi->mutex and drops the lock before writing
LINK_CONFIG0 and calling dw_hdmi_qp_tx_enable().  Calling
drm_connector_hdmi_disable_frl() before dw_hdmi_qp_tx_disable() and
before clearing hdmi->curr_conn would match its kernel-doc contract and
avoid corrupting disabled controller state.

[Severity: Medium]
Can an hdmi->phy.ops->init() failure in dw_hdmi_qp_bridge_frl_configure()
underflow phy->power_count?

dw_hdmi_qp_bridge_frl_configure() powers off the PHY and then calls
hdmi->phy.ops->init() (either to apply the new rate or to recover if
set_frl_rate() fails).  When phy_power_on() fails, phy-core leaves
phy->power_count at 0, but dw_hdmi_qp does not track PHY power state, so
dw_hdmi_qp_bridge_atomic_disable() later calls phy_power_off()
unconditionally.

That decrements phy->power_count to -1 and drops extra runtime PM and
regulator references, causing the next phy_power_on() to skip
phy->ops->power_on() and leave the PHY unpowered.  The same underflow
occurs when hdmi->phy.ops->init() fails in
dw_hdmi_qp_bridge_atomic_enable().

[Severity: Medium]
Does dw_hdmi_qp_bridge_frl_fallback_tmds() leave the PHY, GRF, GPIO, and
cached FRL state configured for FRL after LTS:L fallback?

When FRL link training fails, drm_connector_hdmi_frl_ltsl() calls
dw_hdmi_qp_bridge_frl_fallback_tmds(), which only calls
dw_hdmi_qp_setup_tmds() to clear OPMODE_FRL on the controller.  It does
not switch the Samsung HDPTX PHY back from PHY_HDMI_MODE_FRL to
PHY_HDMI_MODE_TMDS, clear the VO GRF FRL mode bit, or deassert
frl_enable_gpio, preventing functional TMDS fallback output.

It also leaves hdmi->frl_rate_per_lane non-zero, so
dw_hdmi_qp_set_sample_rate() continues programming FRL ACR N/CTS values
while the link is in TMDS mode.

[Severity: Medium]
Does dw_hdmi_qp_bridge_frl_configure() leave stale audio ACR N/CTS
registers programmed after an FRL rate downgrade?

dw_hdmi_qp_audio_prepare() programs rate-dependent N and
software-overridden CTS values via drm_hdmi_acr_get_frl_n_cts() and
AUDPKT_ACR_CTS_OVR_EN.  When LTS:4 steps down the FRL lane rate during
training or runtime re-training, dw_hdmi_qp_bridge_frl_configure()
updates hdmi->frl_rate_per_lane without reprogramming
AUDPKT_ACR_CONTROL0/1, breaking sink audio clock recovery.

[Severity: Medium]
Will drm_connector_hdmi_sync_scdc() skip FRL recovery on HDMI 2.1 sinks
that do not advertise TMDS scrambling?

In drm_parse_hdmi_forum_scds(), info->hdmi.scdc.scrambling.supported is
only set when hf_scds[5] (Max_TMDS_Character_Rate) is non-zero, whereas
FRL capabilities are parsed independently from hf_scds[7].  In
drm_connector_hdmi_sync_scdc(), the early check for
drm_scdc_sink_supports_scrambling() returns 0 before reaching the
conn_state->hdmi.frl_rate_per_lane branch, so reconnect recovery skips
reading SCDC_CONFIG_1 and leaves the display blank on such sinks.

[Severity: High]
Can dw_hdmi_qp_rockchip_encoder_atomic_check() skip FRL mode and rate
reconfiguration or leave the PHY mode corrupted on error?

The early return in dw_hdmi_qp_rockchip_encoder_atomic_check() only
checks tmds_char_rate, output_bpc, and bus_format, ignoring
frl_rate_per_lane, frl_lanes, and prior LTS:4 rate drops.  For example,
switching between an HDMI 2.0 sink and an HDMI 2.1 FRL sink at 4K@60Hz
8bpc RGB (594 MHz), or re-enabling after an LTS:4 rate drop, returns
early without updating s->frl_enabled or reconfiguring the PHY, leaving
the PHY, VO GRF, frl_enable_gpio, and VOP2 ACLK in the wrong mode or
rate.  Because dw_hdmi_qp_bridge_atomic_enable() overwrites
hdmi->frl_rate_per_lane from conn_state->hdmi,
dw_hdmi_qp_bridge_frl_configure() in LTS:2 also hits its cache check and
skips set_frl_rate().

In addition, dw_hdmi_qp_rockchip_encoder_atomic_check() calls
phy_set_mode_ext() before phy_configure() validates the settings and
never restores the prior PHY mode if phy_configure() or a later check
fails, which causes subsequent set_frl_rate() calls to fail with -EINVAL.

[Severity: Medium]
Can dw_hdmi_qp_rockchip_encoder_atomic_check() race with scdc_work on
Samsung HDPTX PHY mode and rate configuration?

atomic_check() runs for DRM_MODE_ATOMIC_TEST_ONLY commits (and before
atomic_disable() cancels scdc_work on real modesets) and directly calls
phy_set_mode_ext() and phy_configure() without synchronizing against
dw_hdmi_qp_bridge_frl_configure():

CPU0 (scdc_work)                  CPU1 (atomic_check)
dw_hdmi_qp_bridge_frl_configure()
  hdmi->phy.ops->disable()
                                  phy_set_mode_ext(..., TMDS)
                                  phy_configure(&tmds_cfg)
  set_frl_rate() -> phy_configure()
    <-- -EINVAL (mode is TMDS)
  hdmi->phy.ops->init()
    <-- powers on PHY in TMDS mode

Because rk_hdptx_phy_verify_hdmi_config() checks hdptx->hdmi_cfg.mode,
set_frl_rate() fails with -EINVAL and the error path powers the PHY back
on in TMDS mode while the controller, GRF, and VOP2 remain in FRL mode.
A real modeset between two FRL modes can similarly have in-flight
scdc_work overwrite the new FRL rate before atomic_enable() runs.

[Severity: Medium]
Does vop2_crtc_duplicate_state() leak vcstate->frl_enabled when a Video
Port switches from HDMI 2.1 FRL to another encoder?

vop2_crtc_duplicate_state() copies rockchip_crtc_state via kmemdup(),
and only dw_hdmi_qp_rockchip_encoder_atomic_check() ever writes
frl_enabled.  When an RK3588 VOP2 Video Port is reassigned from HDMI FRL
to DP, eDP, or DSI, the new CRTC state inherits frl_enabled =3D true and
vop2_frl_aclk_get() keeps vop2->aclk pinned at VOP2_ACLK_RATE_FRL.

[Severity: High]
Does vop2_hdmi_phy_pll_usable() mistakenly reparent VOP2 DCLK to the
HDMI PHY PLL for FRL modes at or below 600 MHz?

On an HDMI 2.1 sink with max_tmds_clock of 340 MHz, hdmi_compute_clock()
selects FRL for 4K@60Hz 8bpc RGB (594 MHz) while still setting
conn_state->hdmi.tmds_char_rate to 594 MHz.  Because
vop2_hdmi_phy_pll_usable() only checks
rate <=3D HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ without checking
!conn_state->hdmi.frl_rate_per_lane, vop2_crtc_atomic_enable() reparents
vp->dclk to pll_hdmiphy.

In PHY_HDMI_MODE_FRL, rk_hdptx_phy_clk_determine_rate() forces the clock
to the FRL link rate (900 MHz to 4.8 GHz) instead of the pixel clock,
and LTS:4 fallback powers off and reprograms that PLL while VOP2 is
clocked from it, breaking video output.

> +			hdmi->bridge.max_frl_rate_per_lane =3D plat_data->max_frl_rate_per_la=
ne;
> +			hdmi->bridge.max_frl_lanes =3D plat_data->max_frl_lanes;

[Severity: High]
Are max_frl_rate_per_lane and max_frl_lanes ever initialized in
rk3588_hdmi_cfg?

Commit "drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode" states
that RK3588 is capped at 10 Gbps per lane due to a known flicker issue
at higher rates, but neither rk3588_hdmi_cfg nor rk3576_hdmi_cfg sets
.max_frl_rate_per_lane or .max_frl_lanes.

When both fields remain 0, drmm_connector_hdmi_init() defaults an
HDMI 2.1 connector to 12 Gbps x 4 lanes.  Because the Samsung HDPTX PHY
accepts 48 Gbps in rk_hdptx_frl_lcpll_cfg[], RK3588 drives 48 Gbps sinks
at 12 Gbps per lane and triggers the flicker issue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D17
