Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACE0606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAiyOsUc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D14110E5F7;
	Wed, 23 Dec 2026 13:02:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EC5E10FB34
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 13:02:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 18AFB4455A;
 Wed, 23 Dec 2026 13:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4D61F000D9;
 Wed, 23 Dec 2026 13:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030921;
 bh=hb0bCO0I87oq0OSbH3Og0l+i2ABPrhu9Yv3LGQ8nxbY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UAiyOsUcZAfqGLiqkmbDF2gOQ0SnhngDAxUMPO++vN2cXGTHLaItUArHn+LiKDJVM
 d6SqQBLgUfFPoSy98wsOvV5XXAYqdSiVv+7MR+YKpiwtAE+JBfpOMJp1FAq0pvBXp7
 0xFRtmWY4LVhEp50r6h3hTyXUccnzNiANarSBZT/TrHnlCxZ08RJiCVGjk5esZQS83
 0NbruFEqRYRtBD5PVT/0hN0SSWWiguBXc3ZcaW7rb9D1ZAJhlpADKdqD34re/2I2t4
 cpZbAtj100aKaxMY/PF88+zYdUQdb3uV84c8NeM51PLWTJJ+W3jp+0lZvbR+t0HRzQ
 SycLy1eSPBpcw==
Message-ID: <sashiko-outbox-286199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/27] drm/rockchip: dw_hdmi_qp: Wire up TxFFE level
 control
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-22-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-22-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 13:02:00 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/rockchip: dw_hdmi_qp_rockchip_encoder_atomic_check()
  skips FRL PHY setup
- [Medium] drm/rockchip: PHY mode race between atomic_check() and
  set_ffe_level()
- [Medium] drm/rockchip: unclocked PHY MMIO access in set_ffe_level()
  after init failure
--

commit 72ca34ef82c3918a374329b0b3d4ca65699b0586
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/rockchip: dw_hdmi_qp: Wire up TxFFE level control

This commit implements the .set_ffe_level() PHY callback for the Rockchip
dw_hdmi_qp driver by delegating to phy_configure() with the FRL FFE level
options, and sets plat_data.max_ffe_level to HDMI_2_1_FRL_FFE_LEVEL_MAX.

> diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu=
/drm/rockchip/dw_hdmi_qp-rockchip.c
> index bee257d89a7a8..2817b05e865a7 100644
> --- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c

[ ... ]

> @@ -412,6 +413,18 @@ static int dw_hdmi_qp_rk3588_set_frl_rate(struct dw_=
hdmi_qp *dw_hdmi, void *data
>  	return phy_configure(hdmi->phy, &phy_cfg);
>  }
> =20
> +static int dw_hdmi_qp_rk3588_set_ffe_level(struct dw_hdmi_qp *dw_hdmi, v=
oid *data,
> +					   u8 ffe_level)
> +{
> +	struct rockchip_hdmi_qp *hdmi =3D (struct rockchip_hdmi_qp *)data;
> +	union phy_configure_opts phy_cfg =3D {};
> +
> +	phy_cfg.hdmi.frl.ffe_level =3D ffe_level;
> +	phy_cfg.hdmi.frl.set_ffe_level =3D true;
> +
> +	return phy_configure(hdmi->phy, &phy_cfg);
> +}

[Severity: Medium]
Can dw_hdmi_qp_rk3588_set_ffe_level() fail with -EINVAL when switching
from a TMDS sink to an FRL sink at the same pixel clock, bpc, and color
format?

dw_hdmi_qp_rockchip_encoder_atomic_check() returns early without checking
FRL mode, frl_rate_per_lane, or frl_lanes:

drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c:dw_hdmi_qp_rockchip_encoder_=
atomic_check() {
    ...
	if (hdmi->tmds_char_rate =3D=3D conn_state->hdmi.tmds_char_rate &&
	    s->output_bpc =3D=3D conn_state->hdmi.output_bpc &&
	    s->bus_format =3D=3D ingest_fmt)
		return 0;
    ...
}

Because hdmi_compute_clock() sets conn_state->hdmi.tmds_char_rate
identically for TMDS and FRL modes (for example, 4K@60Hz 8bpc RGB444),
atomic_check() can skip phy_set_mode_ext(hdmi->phy, PHY_MODE_HDMI,
PHY_HDMI_MODE_FRL) and leave the PHY in TMDS mode.

When LTS:2 then calls dw_hdmi_qp_rk3588_set_ffe_level(),
rk_hdptx_phy_verify_hdmi_config() takes the TMDS branch, reads the
aliased phy_cfg.hdmi.frl union bytes as tmds_char_rate, and returns
-EINVAL, aborting FRL link training to LTS:L.

[Severity: Medium]
Is there a PHY mode race between dw_hdmi_qp_rockchip_encoder_atomic_check()
and dw_hdmi_qp_rk3588_set_ffe_level()?

dw_hdmi_qp_rk3588_set_ffe_level() runs from drm_connector_hdmi_scdc_work()
without DRM modeset locks.  A concurrent DRM_MODE_ATOMIC_TEST_ONLY check
proposing a TMDS mode calls phy_set_mode_ext() in atomic_check() and
mutates live hdptx->hdmi_cfg.mode:

CPU0                                kworker
dw_hdmi_qp_rockchip_encoder_atomic_check()
  phy_set_mode_ext(..., TMDS)
    hdptx->hdmi_cfg.mode =3D TMDS
                                    drm_connector_hdmi_scdc_work()
                                      ...
                                      dw_hdmi_qp_rk3588_set_ffe_level()
                                        phy_configure()
                                          rk_hdptx_phy_verify_hdmi_config()
                                            <-- TMDS branch, -EINVAL

Once hdptx->hdmi_cfg.mode is switched to PHY_HDMI_MODE_TMDS, the FFE
configuration falls into the TMDS validation branch and returns -EINVAL,
forcing the active FRL link into DRM_HDMI_FRL_LTSL and back to TMDS.

[Severity: Medium]
Could phy_configure() here trigger unclocked MMIO writes to the HDPTX PHY
if hdmi->phy.ops->init() failed during enable?

On >600 MHz FRL modes, VOP2 does not use clk_hdmiphy_pixel, so
phy_power_on() is the sole runtime PM holder for the PHY APB clock.  If
phy_power_on() fails in dw_hdmi_qp_bridge_atomic_enable(), it gates the APB
clock, yet atomic_enable() only warns and still starts FRL link training.

LTS:2 then calls dw_hdmi_qp_rk3588_set_ffe_level() -> phy_configure() ->
rk_hdptx_frl_ffe_config(), which performs regmap_update_bits() writes
without acquiring runtime PM.  Accessing the PHY APB registers while the
clock is gated can cause a bus hang or SError on Rockchip SoCs.

Bailing out of dw_hdmi_qp_bridge_atomic_enable() on PHY init failure, or
taking a runtime PM reference around rk_hdptx_frl_ffe_config(), would
prevent the unclocked access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D22
