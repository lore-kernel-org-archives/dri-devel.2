Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE0D606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjgR2VKx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4F0910F99C;
	Wed, 23 Dec 2026 12:56:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24B3210F99C
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:56:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D12741332;
 Wed, 23 Dec 2026 12:56:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D15011F000D9;
 Wed, 23 Dec 2026 12:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030564;
 bh=9SZDOTlGliq/hUTRFCAvbt+L57xHPINLML2XeIykpHo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hjgR2VKxwcQBKCo/MSLoB5evjAPdPlIRmMHhgbCsX7MqAf7gZ4fBCkcRCFyAEo4wk
 1Ee6qI/f2bqld3bqxk4D1o0VAOoOBBn2verI7RuI0RWEwUGoAvyi+YqEln582vN1qf
 eYoz8jalk1iUlW7vp3H4gbSY6OHYABt0QNRGRdWfpL1tzoozGWxfdUozxCQjrbaOJM
 TIF2SCMtFHxusxqpLOzbStz8zSMFg+pOtmCay1HnzkrOpKHTCS1pc8Su46nHAk3qAn
 vwOpcKCgLDZx9Hi4J1wSLg5K7pgQSy3FeRNABr5/gsQb3wa+SitoIqnZVjy2mUrjm0
 DbKfph1W5K/mw==
Message-ID: <sashiko-outbox-286167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/27] drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:56:04 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/rockchip: dw_hdmi_qp: FRL rate/lane limits left
  uninitialized
- [High] drm/rockchip: dw_hdmi_qp: atomic_check() early return ignores
  FRL state
- [Medium] drm/bridge: dw-hdmi-qp: phy->power_count underflow on PHY
  init failure
- [Medium] drm/rockchip: unrolled-back PHY mode/config mutation in
  atomic_check()
- [Medium] drm/rockchip: FRL-to-TMDS fallback leaves PHY, GPIO, and VO
  GRF in FRL mode
- [Medium] drm/rockchip: stale frl_enabled in CRTC state leaks VOP2 FRL
  ACLK boost
- [Medium] drm/rockchip: PHY mode/config race between atomic_check() and
  async FLT work
- [Medium] drm/rockchip: FRL enabled unconditionally when
  frl-enable-gpios is absent
- [Medium] drm/rockchip: vop2_hdmi_phy_pll_usable() does not exclude FRL
  modes <=3D 600 MHz
--

commit b29cb900d11af8bba1f507c9cf68e8ec387371e0
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode

This commit wires up HDMI 2.1 FRL mode in the Rockchip DesignWare HDMI QP
glue driver, selecting PHY_HDMI_MODE_FRL or PHY_HDMI_MODE_TMDS in
atomic_check(), driving frl_enable_gpio and the VO GRF mode bits in
atomic_enable(), implementing .set_frl_rate(), and forwarding FRL limits at
bind time.

> diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu=
/drm/rockchip/dw_hdmi_qp-rockchip.c
> index 166cb1b2f845e..bee257d89a7a8 100644
> --- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c

[ ... ]

> @@ -164,8 +179,17 @@ dw_hdmi_qp_rockchip_encoder_atomic_enable(struct drm=
_encoder *encoder,
>  	if (!crtc_state)
>  		return;
> =20
> +	rks =3D to_rockchip_crtc_state(crtc_state);
> +
> +	gpiod_set_value_cansleep(hdmi->frl_enable_gpio, rks->frl_enabled);
> +
>  	if (hdmi->ctrl_ops->enc_init)
> -		hdmi->ctrl_ops->enc_init(hdmi, to_rockchip_crtc_state(crtc_state));
> +		hdmi->ctrl_ops->enc_init(hdmi, rks);

[Severity: Medium]
When FRL link training fails and falls back to TMDS, how do the PHY,
frl_enable_gpio, and VO GRF FRL mode bit get reverted to TMDS?

drm_connector_hdmi_frl_ltsl() calls dw_hdmi_qp_bridge_frl_fallback_tmds(),
which only calls dw_hdmi_qp_setup_tmds() in the controller.  Without a
platform callback to switch the PHY back to PHY_HDMI_MODE_TMDS, deassert
frl_enable_gpio, and clear RK3588_HDMI21_MASK or RK3576_HDMI_FRL_MOD, the
physical link stays stuck in FRL mode while the controller and sink fall
back to TMDS.  dw_hdmi_qp_bridge_frl_fallback_tmds() also leaves
hdmi->frl_rate_per_lane non-zero, so audio ACR setup continues using FRL
parameters.

[ ... ]

> @@ -256,20 +281,37 @@ dw_hdmi_qp_rockchip_encoder_atomic_check(struct drm=
_encoder *encoder,
>  		return -EINVAL;
>  	}
> =20
> -	phy_cfg.hdmi.tmds_char_rate =3D conn_state->hdmi.tmds_char_rate;
> -	phy_cfg.hdmi.bpc =3D dw_hdmi_qp_rockchip_phy_bpc(s, conn_state);
> +	if (conn_state->hdmi.frl_rate_per_lane) {
> +		s->frl_enabled =3D true;
> +		mode =3D PHY_HDMI_MODE_FRL;
> +		phy_cfg.hdmi.frl.rate_per_lane =3D conn_state->hdmi.frl_rate_per_lane;
> +		phy_cfg.hdmi.frl.lanes =3D conn_state->hdmi.frl_lanes;
> +	} else {
> +		s->frl_enabled =3D false;
> +		mode =3D PHY_HDMI_MODE_TMDS;
> +		phy_cfg.hdmi.tmds_char_rate =3D conn_state->hdmi.tmds_char_rate;
> +		phy_cfg.hdmi.bpc =3D dw_hdmi_qp_rockchip_phy_bpc(s, conn_state);
> +	}

[Severity: High]
Can the early return earlier in dw_hdmi_qp_rockchip_encoder_atomic_check()
skip this FRL configuration when FRL state changes?

That check only compares hdmi->tmds_char_rate, s->output_bpc, and
s->bus_format, and hdmi_compute_clock() still populates tmds_char_rate for
FRL modes.  Switching between a TMDS sink and an FRL sink at the same mode,
or re-enabling after FRL link training fell back to a lower rate via
dw_hdmi_qp_rk3588_set_frl_rate(), hits the early return and leaves the PHY
mode, FRL rate, frl_enable_gpio, and VO GRF out of sync with the bridge.

[Severity: Medium]
What clears s->frl_enabled back to false if this CRTC later switches from
HDMI FRL to a non-HDMI-QP encoder such as DisplayPort or DSI?

vop2_crtc_duplicate_state() copies rockchip_crtc_state with kmemdup(), and
neither vop2_crtc_atomic_check() nor any other Rockchip encoder resets
frl_enabled.  vop2_frl_aclk_get() then sees stale frl_enabled =3D=3D true on
the new output, increments vop2->frl_vp_count, and keeps VOP2 ACLK boosted
to VOP2_ACLK_RATE_FRL.

[Severity: Medium]
Does vop2_hdmi_phy_pll_usable() exclude FRL modes whose tmds_char_rate is
at or below 600 MHz?

When an HDMI 2.1 sink advertises max_tmds_clock below 600 MHz,
hdmi_clock_valid() selects FRL for modes like 4K@60Hz 8bpc while keeping
tmds_char_rate at 594 MHz.  vop2_hdmi_phy_pll_usable() only checks
rate <=3D HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ, so VOP2 reparents vp->dclk to
pll_hdmiphy even though the PHY is in FRL LCPLL mode, giving VOP2 the FRL
link rate as DCLK and holding an extra usage_count on the PHY during FRL
rate fallback.

> +
> +	ret =3D phy_set_mode_ext(hdmi->phy, PHY_MODE_HDMI, mode);
> +	if (ret) {
> +		dev_err(hdmi->dev, "Failed to switch phy mode: %d\n", ret);
> +		return ret;
> +	}
> =20
>  	ret =3D phy_configure(hdmi->phy, &phy_cfg);
> -	if (!ret) {
> -		hdmi->tmds_char_rate =3D conn_state->hdmi.tmds_char_rate;
> -		s->output_type =3D DRM_MODE_CONNECTOR_HDMIA;
> -		s->output_bpc =3D conn_state->hdmi.output_bpc;
> -		s->bus_format =3D ingest_fmt;
> -	} else {
> +	if (ret) {
>  		dev_err(hdmi->dev, "Failed to configure phy: %d\n", ret);
> +		return ret;
>  	}
> =20
> -	return ret;
> +	hdmi->tmds_char_rate =3D conn_state->hdmi.tmds_char_rate;

[Severity: Medium]
Does phy_set_mode_ext() leave hdptx->hdmi_cfg.mode overwritten if
phy_configure() fails or if a TEST_ONLY or later-rejected commit runs?

If a TEST_ONLY check proposes a TMDS mode while FRL is active,
rk_hdptx_phy_set_mode() flips hdptx->hdmi_cfg.mode to PHY_HDMI_MODE_TMDS
with no rollback.  A subsequent FRL fallback in
dw_hdmi_qp_rk3588_set_frl_rate() then calls phy_configure() with
tmds_char_rate =3D=3D 0 and fails with -EINVAL in
rk_hdptx_phy_verify_hdmi_config().

[ ... ]

> @@ -355,12 +397,28 @@ static void dw_hdmi_qp_rk3588_disable_hpd(struct dw=
_hdmi_qp *dw_hdmi, void *data
>  	cancel_delayed_work(&hdmi->hpd_work);
>  }
> =20
> +static int dw_hdmi_qp_rk3588_set_frl_rate(struct dw_hdmi_qp *dw_hdmi, vo=
id *data,
> +					  u8 rate_per_lane, u8 lanes)
> +{
> +	struct rockchip_hdmi_qp *hdmi =3D (struct rockchip_hdmi_qp *)data;
> +	union phy_configure_opts phy_cfg =3D {};
> +
> +	if (!rate_per_lane || !lanes)
> +		return -EINVAL;
> +
> +	phy_cfg.hdmi.frl.rate_per_lane =3D rate_per_lane;
> +	phy_cfg.hdmi.frl.lanes =3D lanes;
> +
> +	return phy_configure(hdmi->phy, &phy_cfg);
> +}

[Severity: Medium]
Can dw_hdmi_qp_rk3588_set_frl_rate() race with
dw_hdmi_qp_rockchip_encoder_atomic_check() on hdptx->hdmi_cfg?

dw_hdmi_qp_bridge_frl_configure() runs from drm_connector_hdmi_scdc_work()
without DRM modeset locks, and phy->mutex only serializes individual PHY
calls:

CPU0 (atomic_check)                 CPU1 (scdc_work)
dw_hdmi_qp_rockchip_encoder_atomic_check()
  phy_set_mode_ext(..., TMDS)
                                    dw_hdmi_qp_bridge_frl_configure()
                                      phy.ops->disable()
                                      dw_hdmi_qp_rk3588_set_frl_rate()
                                        phy_configure(...) <-- -EINVAL
                                      phy.ops->init()      <-- TMDS mode

Because set_frl_rate() does not hold a shared lock with atomic_check() or
set PHY_HDMI_MODE_FRL, an interleaved TMDS check makes phy_configure() fail
and leaves the error-recovery phy.ops->init() powering the PHY in TMDS mode
during FRL training.  In the reverse order, an in-flight fallback can
overwrite hdptx->hdmi_cfg after atomic_check() and before atomic_disable()
cancels scdc_work.

> +
>  static const struct dw_hdmi_qp_phy_ops rk3588_hdmi_phy_ops =3D {
>  	.init		=3D dw_hdmi_qp_rk3588_phy_init,
>  	.disable	=3D dw_hdmi_qp_rk3588_phy_disable,
>  	.read_hpd	=3D dw_hdmi_qp_rk3588_read_hpd,
>  	.enable_hpd	=3D dw_hdmi_qp_rk3588_enable_hpd,
>  	.disable_hpd	=3D dw_hdmi_qp_rk3588_disable_hpd,
> +	.set_frl_rate	=3D dw_hdmi_qp_rk3588_set_frl_rate,
>  };

[Severity: Medium]
Now that .set_frl_rate enables PHY power-cycling in
dw_hdmi_qp_bridge_frl_configure(), can a failed phy.ops->init() underflow
phy->power_count?

dw_hdmi_qp_bridge_frl_configure() calls phy.ops->disable() (dropping
phy->power_count to 0) and then phy.ops->init().  If phy_power_on() fails,
phy->power_count stays at 0, yet dw_hdmi_qp_bridge_atomic_disable() later
calls phy_power_off() unconditionally, decrementing phy->power_count to -1
with an unbalanced phy_pm_runtime_put() and preventing future
phy_power_on() calls from powering the PHY back on.

[ ... ]

> @@ -580,6 +647,8 @@ struct rockchip_hdmi_qp_cfg {
>  	unsigned int port_ids[MAX_HDMI_PORT_NUM];
>  	const struct rockchip_hdmi_qp_ctrl_ops *ctrl_ops;
>  	const struct dw_hdmi_qp_phy_ops *phy_ops;
> +	u8 max_frl_rate_per_lane;
> +	u8 max_frl_lanes;
>  };

[Severity: High]
Should rk3588_hdmi_cfg and rk3576_hdmi_cfg initialize max_frl_rate_per_lane
and max_frl_lanes?

Neither static config struct sets these fields, so both remain 0 and are
forwarded as 0 to dw_hdmi_qp_bind().  __drm_connector_hdmi_init() treats 0
as unset and falls back to the HDMI 2.1 default of 12 Gbps across 4 lanes,
which contradicts the commit message and fails to cap RK3588 at 10 Gbps per
lane to avoid the flicker issue.

[ ... ]

> @@ -665,6 +734,8 @@ static int dw_hdmi_qp_rockchip_bind(struct device *de=
v, struct device *master,
>  	plat_data.phy_ops =3D cfg->phy_ops;
>  	plat_data.phy_data =3D hdmi;
>  	plat_data.max_bpc =3D 10;
> +	plat_data.max_frl_rate_per_lane =3D cfg->max_frl_rate_per_lane;
> +	plat_data.max_frl_lanes =3D cfg->max_frl_lanes;

[Severity: Medium]
Should FRL support be gated on hdmi->frl_enable_gpio being present?

Documentation/devicetree/bindings/display/rockchip/rockchip,rk3588-dw-hdmi-=
qp.yaml
states that when frl-enable-gpios is absent, the HDMI encoder operates in
TMDS mode only.  Here plat_data.phy_ops (with .set_frl_rate) and the FRL
limits are populated unconditionally before devm_gpiod_get_optional() is
called, so in-tree boards without frl-enable-gpios will still advertise and
drive FRL mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D16
