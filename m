Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8411A606A6A7
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcPSwnbT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA79910FB43;
	Wed, 23 Dec 2026 13:00:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5942A10FAF1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 13:00:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 24D8041FE5;
 Wed, 23 Dec 2026 13:00:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5FD1F000DB;
 Wed, 23 Dec 2026 13:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030823;
 bh=tkugoNkBlhvZFDiagk/h8Usr1unFXqSsxSzSXBx6b+U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UcPSwnbTlH8n7+leyE5uiAoBRdJ7lbbEJQDjFIamDJ0WbCR9OxSl04I4sAN3zj6e7
 G9XhWU4wlJkF+INfOj1KoUu6f62zIQrXkCtEHXdfxiblYU/DRKm27PZULJrNNW2Mf1
 rZQ0CHaXjh9I2Ioj2/gJGD/M2sBM1FM3MAwwvgIaqa9gRi36oWAmc97XMKL2tujcfX
 Ruu1qE1A9cLc5SnP/8mqo05wedB2CGMkm5UfmEQHnO8Lj31SZxziQnENPIPCpdk15+
 koxiTkhM2musLiTaN84Z2QXmRPdaFYFFDfCs9HSZmsj8GRGrhUIqe2BG7aOrBpq5B4
 dVViNiid8QEvQ==
Message-ID: <sashiko-outbox-286192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/27] drm/bridge: dw-hdmi-qp: Add TxFFE level control
 support
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-21-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-21-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 13:00:22 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/bridge: dw-hdmi-qp: PHY power-off races audio in
  frl_configure()
- [High] drm/bridge: dw-hdmi-qp: frl_fallback_tmds() skips PHY and FRL
  reset
- [Medium] drm/bridge: dw-hdmi-qp: atomic_disable() stops TX before FRL
  work
- [Medium] drm/bridge: dw-hdmi-qp: unclocked PHY MMIO in
  frl_set_ffe_level()
--

commit 2c21492ab9fa9685aba07184fd8e293eeff2072f
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/bridge: dw-hdmi-qp: Add TxFFE level control support

This commit adds a .hdmi_frl_set_ffe_level() bridge callback forwarding
to a new optional .set_ffe_level() PHY op and exposes max_ffe_level from
platform data to the DRM bridge.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/d=
rm/bridge/synopsys/dw-hdmi-qp.c
> index a45f8f067ab6c..77cfc30661fce 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> @@ -799,6 +799,17 @@ static int dw_hdmi_qp_bridge_frl_fallback_tmds(struc=
t drm_bridge *bridge)
>  	return 0;
>  }

[Severity: High]
In dw_hdmi_qp_bridge_frl_fallback_tmds() (from commit "drm/bridge:
dw-hdmi-qp: Add HDMI 2.1 FRL support"), shouldn't the PHY be switched
back to TMDS and the cached FRL state cleared?

dw_hdmi_qp_setup_tmds() only clears OPMODE_FRL in LINK_CONFIG0 and
enables TX, leaving the PHY in FRL mode (with any TxFFE settings still
applied) and leaving hdmi->frl_rate_per_lane and hdmi->frl_lanes
non-zero.  When FRL training fails and drm_connector_hdmi_frl_ltsl()
falls back to TMDS, the controller drives TMDS into an FRL-configured
PHY, resulting in a dead display output; the stale frl_rate_per_lane
also causes dw_hdmi_qp_set_sample_rate() to select FRL ACR N/CTS
parameters instead of TMDS ones.

> =20
> +static int dw_hdmi_qp_bridge_frl_set_ffe_level(struct drm_bridge *bridge,
> +					       u8 ffe_level)
> +{
> +	struct dw_hdmi_qp *hdmi =3D bridge->driver_private;
> +
> +	if (!hdmi->phy.ops->set_ffe_level)
> +		return -EOPNOTSUPP;
> +
> +	return hdmi->phy.ops->set_ffe_level(hdmi, hdmi->phy.data, ffe_level);
> +}

[Severity: Medium]
Can dw_hdmi_qp_bridge_frl_set_ffe_level() invoke
phy.ops->set_ffe_level() while the PHY is powered off and unclocked?

If hdmi->phy.ops->init() fails in dw_hdmi_qp_bridge_atomic_enable(), the
driver only logs a warning, still caches hdmi->frl_rate_per_lane and
hdmi->frl_lanes, and starts FRL training via
drm_connector_hdmi_enable_frl().  During LTS:2,
dw_hdmi_qp_bridge_frl_configure() sees the cached rate and lanes already
match and skips re-initializing the PHY, after which LTS:2 calls
dw_hdmi_qp_bridge_frl_set_ffe_level().

When the platform implements set_ffe_level() via phy_configure() (which
does not acquire runtime PM), the PHY driver performs MMIO writes while
runtime-suspended with its clocks disabled, risking an Asynchronous
SError or bus hang.  Skipping FRL training when phy.ops->init() fails
would avoid this.

[ ... ]

> @@ -1209,6 +1220,7 @@ static const struct drm_bridge_funcs dw_hdmi_qp_bri=
dge_funcs =3D {
>  	.hdmi_frl_tx_start =3D dw_hdmi_qp_bridge_frl_tx_start,

[Severity: Medium]
In dw_hdmi_qp_bridge_atomic_disable() (from commit "drm/bridge:
dw-hdmi-qp: Add HDMI 2.1 FRL support"), can scdc_work re-enable TX
between dw_hdmi_qp_tx_disable() and drm_connector_hdmi_disable_frl()?

CPU0                                CPU1 (scdc_work)
dw_hdmi_qp_bridge_atomic_disable()
  dw_hdmi_qp_tx_disable()
                                    drm_connector_hdmi_frl_ltsp()
                                      dw_hdmi_qp_bridge_frl_tx_start()
                                        dw_hdmi_qp_tx_enable()
  drm_connector_hdmi_disable_frl()
  hdmi->phy.ops->disable()          <-- PHY off with TX still enabled

Because connector->hdmi.frl_enabled stays set until
drm_connector_hdmi_disable_frl(), scdc_work can still complete LTS:P
and call dw_hdmi_qp_tx_enable(), leaving the video datapath and GCP
transmission enabled while the PHY is powered down.  Calling
drm_connector_hdmi_disable_frl() before dw_hdmi_qp_tx_disable() would
close this window.

[ ... ]

> @@ -1355,6 +1367,8 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_=
device *pdev,
>  			hdmi->bridge.supported_hdmi_ver =3D HDMI_VERSION_2_1;
>  			hdmi->bridge.max_frl_rate_per_lane =3D plat_data->max_frl_rate_per_la=
ne;
>  			hdmi->bridge.max_frl_lanes =3D plat_data->max_frl_lanes;
> +			if (plat_data->phy_ops->set_ffe_level)
> +				hdmi->bridge.max_ffe_level =3D plat_data->max_ffe_level;

[Severity: High]
In dw_hdmi_qp_bridge_frl_configure() (from commit "drm/bridge:
dw-hdmi-qp: Add HDMI 2.1 FRL support"), can powering off the PHY during
FRL rate step-down race with HDMI audio callbacks and trigger an
Asynchronous SError panic?

CPU0 (scdc_work)                    CPU1 (ALSA audio)
drm_connector_hdmi_frl_lts4()
  dw_hdmi_qp_bridge_frl_configure()
    hdmi->phy.ops->disable()
                                    dw_hdmi_qp_audio_enable()
                                      mutex_lock(&hdmi->mutex)
                                      if (!hdmi->tmds_char_rate) // false
                                      dw_hdmi_qp_mod(...) <-- PHY off!
    hdmi->phy.ops->set_frl_rate()
    hdmi->phy.ops->init()

Commit 5da8721da339 ("drm/bridge: dw-hdmi-qp: serialize HDMI audio
callbacks with PHY enable/disable") uses hdmi->mutex and
hdmi->tmds_char_rate !=3D 0 to ensure the PHY is powered on before audio
callbacks access controller registers.  Because
dw_hdmi_qp_bridge_frl_configure() powers off the PHY without holding
hdmi->mutex or clearing hdmi->tmds_char_rate, concurrent audio callbacks
can write registers while the PHY is unclocked.  If
hdmi->phy.ops->init() fails in that path, the PHY also stays powered off
while hdmi->tmds_char_rate remains non-zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D21
