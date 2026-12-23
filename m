Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60212606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aw1t1bs4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C719210FB21;
	Wed, 23 Dec 2026 12:58:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9482E10FAF1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:58:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD2DA61EED;
 Wed, 23 Dec 2026 12:58:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406EA1F000D9;
 Wed, 23 Dec 2026 12:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030683;
 bh=fn3G2713JLSDCvF2idHb/eBLx985nAUlW7iCIdYUqUM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Aw1t1bs4GaLNBggjGGLXCtgluvw5aQlMhNMp/L3EwcfQuIiw9EMOk0jr+ibI/bGSj
 bv8gHOGAj33qw27JxwYdLkj4Ry3KXc6BBlURRjfaSPSwLjcb7yrwkXdEiMeZX4Wv3R
 CZdXP24kFYqfoltICkUmYfpEmYMX3/Hu0LHk7WhyURihzV5Fx+n50rfGjREGt94D3U
 molL7cTG73kPlkIwdkRx6yZNiEBXeQVXjawTdLhek3nNEco33nG47Uesojc6Br4rc2
 fnkQGP5LcwWVSBOl6p4nTIT/f3jX/xS7b8he3+z9ewpj63Pw5tXSAExQkpt1JpJlqy
 F3A76OiSVWqyg==
Message-ID: <sashiko-outbox-286177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/27] drm/bridge: dw-hdmi-qp: Add HDMI 2.1 FRL support
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-13-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-13-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:58:02 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/bridge: dw-hdmi-qp: broken TMDS fallback in
  frl_fallback_tmds()
- [High] drm/bridge: dw-hdmi-qp: unlocked PHY toggle in frl_configure()
  races audio
- [Medium] drm/bridge: dw-hdmi-qp: stale audio ACR N/CTS after FRL rate
  change
- [Medium] drm/bridge: dw-hdmi-qp: atomic_disable() stops TX before FRL
  work
- [Medium] drm/bridge: dw-hdmi-qp: MMIO writes after failed PHY init
  trigger SError
- [Medium] drm/bridge: dw-hdmi-qp: PHY power_count underflow on PHY
  init() failure
- [Medium] drm/bridge: dw-hdmi-qp: race reading is_hdmi in
  dw_hdmi_qp_setup_tmds()
- [Low] drm/bridge: dw-hdmi-qp: SET_AVMUTE preempted in
  dw_hdmi_qp_tx_disable()
--

commit f5b3b5738e2c5a068784499b8be4f6e21cc0798c
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/bridge: dw-hdmi-qp: Add HDMI 2.1 FRL support

This commit adds HDMI 2.1 Fixed Rate Link (FRL) bridge callbacks and
platform data fields to the DesignWare HDMI QP bridge driver, driving FRL
link training from atomic enable and disable.  It also moves GCP/AVMUTE
handling out of the AVI infoframe helpers into the TMDS setup and FRL TX
start/stop paths.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/d=
rm/bridge/synopsys/dw-hdmi-qp.c
> index 50fcbff7c4160..b5fadb2b36790 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c

[ ... ]

> @@ -542,6 +551,38 @@ static struct i2c_adapter *dw_hdmi_qp_i2c_adapter(st=
ruct dw_hdmi_qp *hdmi)

[ ... ]

> +static void dw_hdmi_qp_tx_disable(struct dw_hdmi_qp *hdmi)
> +{
> +	dw_hdmi_qp_write(hdmi, PKTSCHED_GCP_SET_AVMUTE, PKTSCHED_PKT_CONTROL0);
> +	dw_hdmi_qp_mod(hdmi, 0, PKTSCHED_GCP_TX_EN, PKTSCHED_PKT_EN);
> +	dw_hdmi_qp_mod(hdmi, AVP_DATAPATH_VIDEO_SWDISABLE,
> +		       AVP_DATAPATH_VIDEO_SWDISABLE, GLOBAL_SWDISABLE);
> +}

[Severity: Low]
Can the PKTSCHED_GCP_SET_AVMUTE packet actually reach the sink before
transmission is shut off here?

General Control Packets are sent by the packet scheduler during VBLANK while
PKTSCHED_GCP_TX_EN is set and the AVP video datapath is active.  Clearing
PKTSCHED_GCP_TX_EN and setting AVP_DATAPATH_VIDEO_SWDISABLE on the very next
register writes (and pulsing AVP_DATAPATH_SWINIT_P right after in
dw_hdmi_qp_bridge_frl_tx_stop()) leaves no frame time for the packet to go
out, which can cause audio pops or brief visual glitches on sinks that expe=
ct
AVMUTE before link teardown or retraining.

> +static void dw_hdmi_qp_setup_tmds(struct dw_hdmi_qp *hdmi)
> +{
> +	bool is_hdmi;
> +
> +	scoped_guard(mutex, &hdmi->mutex) {
> +		if (!hdmi->curr_conn)
> +			return;
> +
> +		is_hdmi =3D hdmi->curr_conn->display_info.is_hdmi;
> +	}
> +
> +	dw_hdmi_qp_mod(hdmi, is_hdmi ? 0 : OPMODE_DVI,
> +		       OPMODE_DVI | OPMODE_FRL, LINK_CONFIG0);
> +
> +	dw_hdmi_qp_tx_enable(hdmi);
> +}

[Severity: Medium]
Is reading curr_conn->display_info.is_hdmi here safe without holding
drm_mode_config.mutex?

dw_hdmi_qp_bridge_frl_fallback_tmds() calls dw_hdmi_qp_setup_tmds() from the
asynchronous scdc_work workqueue, where drm_mode_config.mutex is not held.
Concurrently, an HPD event or GETCONNECTOR probe refreshes the EDID under
drm_mode_config.mutex:

kworker (scdc_work)               HPD / GETCONNECTOR
dw_hdmi_qp_bridge_frl_fallback_tmds()
  dw_hdmi_qp_setup_tmds()         update_display_info()
                                    drm_reset_display_info()
                                      info->is_hdmi =3D false
    lock(&hdmi->mutex)
    is_hdmi =3D curr_conn->display_info.is_hdmi  <-- reads false
    unlock(&hdmi->mutex)
                                    drm_parse_cea_ext()
                                      info->is_hdmi =3D true
  LINK_CONFIG0 |=3D OPMODE_DVI

Observing the transiently cleared false value puts an HDMI sink into DVI
mode, breaking HDMI audio and InfoFrames on the TMDS fallback link.  Caching
is_hdmi in struct dw_hdmi_qp under hdmi->mutex in
dw_hdmi_qp_bridge_atomic_enable() would avoid this data race.

[ ... ]

> @@ -604,6 +657,8 @@ static void dw_hdmi_qp_bridge_atomic_disable(struct d=
rm_bridge *bridge,
>  	struct dw_hdmi_qp *hdmi =3D bridge->driver_private;
>  	struct drm_connector *connector;
> =20
> +	dw_hdmi_qp_tx_disable(hdmi);
> +
>  	scoped_guard(mutex, &hdmi->mutex) {
>  		if (hdmi->curr_conn) {
>  			drm_connector_put(hdmi->curr_conn);
> @@ -615,6 +670,18 @@ static void dw_hdmi_qp_bridge_atomic_disable(struct =
drm_bridge *bridge,
>  	connector =3D drm_atomic_get_old_connector_for_encoder(state, bridge->e=
ncoder);
>  	drm_connector_hdmi_disable_scrambling(connector);
> =20
> +	/*
> +	 * Stop the FLT work before resetting the cached FRL rate, as the
> +	 * latter is used by .hdmi_frl_configure() to decide whether the PHY
> +	 * must be reconfigured.
> +	 */
> +	drm_connector_hdmi_disable_frl(connector);
> +
> +	scoped_guard(mutex, &hdmi->mutex) {
> +		hdmi->frl_rate_per_lane =3D 0;
> +		hdmi->frl_lanes =3D 0;
> +	}
> +
>  	hdmi->phy.ops->disable(hdmi, hdmi->phy.data);
>  }

[Severity: Medium]
Should drm_connector_hdmi_disable_frl() run before dw_hdmi_qp_tx_disable()
and clearing hdmi->curr_conn?

Because connector->hdmi.frl_enabled stays true until
drm_connector_hdmi_disable_frl() cancels scdc_work, an in-flight link
training callback can re-enable transmission after teardown has started:

CPU0                            kworker (scdc_work)
dw_hdmi_qp_bridge_atomic_disable()
  dw_hdmi_qp_tx_disable()
                                drm_connector_hdmi_frl_ltsp()
                                  dw_hdmi_qp_bridge_frl_tx_start()
                                    dw_hdmi_qp_tx_enable()  <-- re-enables =
TX
  drm_connector_hdmi_disable_frl()
  hdmi->phy.ops->disable()

dw_hdmi_qp_setup_tmds() has a similar TOCTOU window after dropping
hdmi->mutex.  Leaving TX enabled and unmuted until the PHY is powered off
can be avoided by stopping FRL work first, before dw_hdmi_qp_tx_disable().

[ ... ]

> @@ -649,6 +716,89 @@ dw_hdmi_qp_bridge_edid_read(struct drm_bridge *bridg=
e,
>  	return drm_edid;
>  }
> =20
> +static int dw_hdmi_qp_bridge_frl_configure(struct drm_bridge *bridge,
> +					   u8 rate_per_lane, u8 lanes)
> +{
> +	struct dw_hdmi_qp *hdmi =3D bridge->driver_private;
> +	int ret;
> +
> +	if (hdmi->frl_rate_per_lane =3D=3D rate_per_lane && hdmi->frl_lanes =3D=
=3D lanes)
> +		goto link_config;
> +
> +	hdmi->phy.ops->disable(hdmi, hdmi->phy.data);
> +
> +	ret =3D hdmi->phy.ops->set_frl_rate(hdmi, hdmi->phy.data, rate_per_lane,
> +					  lanes);

[Severity: High]
Can toggling the PHY here without holding hdmi->mutex race with HDMI audio
callbacks and trigger an Asynchronous SError?

When FRL link training downgrades the rate in drm_connector_hdmi_frl_lts4(),
this function powers off the PHY while hdmi->tmds_char_rate is still
non-zero.  As established in commit "drm/bridge: dw-hdmi-qp: serialize HDMI
audio callbacks with PHY enable/disable", accessing controller MMIO
registers while the PHY is off panics RK3588 with an Asynchronous SError:

kworker (scdc_work)               ALSA task
dw_hdmi_qp_bridge_frl_configure()
  hdmi->phy.ops->disable()
                                  dw_hdmi_qp_audio_prepare()
                                    lock(&hdmi->mutex)
                                    /* tmds_char_rate !=3D 0 */
                                    dw_hdmi_qp_set_sample_rate()
                                      MMIO write  <-- SError (PHY off)
                                    unlock(&hdmi->mutex)
  hdmi->phy.ops->set_frl_rate()
  hdmi->phy.ops->init()

The initial check of hdmi->frl_rate_per_lane and hdmi->frl_lanes also reads
both fields outside hdmi->mutex.  Holding hdmi->mutex across the check and
the PHY disable/reconfigure/init sequence would serialize both.

> +	if (ret) {
> +		dev_err(hdmi->dev, "Failed to set PHY FRL rate: %d\n", ret);
> +		/* Keep PHY power on/off calls balanced */
> +		hdmi->phy.ops->init(hdmi, hdmi->phy.data);
> +		return ret;
> +	}
> +
> +	ret =3D hdmi->phy.ops->init(hdmi, hdmi->phy.data);
> +	if (ret) {
> +		dev_err(hdmi->dev, "Failed to re-init PHY for FRL: %d\n", ret);
> +		return ret;
> +	}

[Severity: Medium]
What happens to subsequent MMIO accesses if hdmi->phy.ops->init() fails here
or in dw_hdmi_qp_bridge_atomic_enable()?

When re-init fails (or when the recovery init() after set_frl_rate() fails),
rk_hdptx_phy_power_on() leaves the PHY powered off while hdmi->tmds_char_ra=
te
stays non-zero.  Returning an error from dw_hdmi_qp_bridge_frl_configure()
causes drm_connector_hdmi_frl_lts4() to immediately fall back to
DRM_HDMI_FRL_LTSL -> dw_hdmi_qp_setup_tmds(), which writes controller MMIO
registers with the PHY off and triggers an Asynchronous SError on RK3588.
dw_hdmi_qp_bridge_atomic_enable() similarly logs a warning on init() failure
and continues writing controller registers and publishing tmds_char_rate.

[Severity: Medium]
Does a failed hdmi->phy.ops->init() here (or in
dw_hdmi_qp_bridge_atomic_enable()) also cause a PHY power_count underflow on
disable?

When phy_power_on() fails, phy-core rolls back and leaves phy->power_count =
at
0, whereas phy_power_off() unconditionally decrements phy->power_count, puts
PM runtime, and disables phy->pwr.  Because the failed init() is not tracke=
d,
dw_hdmi_qp_bridge_atomic_disable() still calls hdmi->phy.ops->disable(),
underflowing phy->power_count to -1 so the next phy_power_on() skips
phy->ops->power_on().  Tracking PHY enabled state in struct dw_hdmi_qp would
keep init/disable calls balanced.

> +	scoped_guard(mutex, &hdmi->mutex) {
> +		hdmi->frl_rate_per_lane =3D rate_per_lane;
> +		hdmi->frl_lanes =3D lanes;
> +	}

[Severity: Medium]
Does an FRL rate downgrade leave AUDPKT_ACR_CONTROL0/1 programmed with stale
N/CTS values for an active HDMI audio stream?

dw_hdmi_qp_set_sample_rate() computes fixed N and CTS override values from
hdmi->frl_rate_per_lane, and struct dw_hdmi_qp does not save the active
sample_rate.  When drm_connector_hdmi_frl_lts4() lowers the FRL rate (for
example during mid-stream retraining after SCDC_FLT_UPDATE) and resumes TX,
neither this function nor the DRM FRL helpers reprogram ACR, causing
distorted, choppy, or silent HDMI audio until userspace re-prepares the
stream.

[ ... ]

> +static int dw_hdmi_qp_bridge_frl_fallback_tmds(struct drm_bridge *bridge)
> +{
> +	struct dw_hdmi_qp *hdmi =3D bridge->driver_private;
> +
> +	dw_hdmi_qp_setup_tmds(hdmi);
> +
> +	return 0;
> +}

[Severity: High]
Should dw_hdmi_qp_bridge_frl_fallback_tmds() reprogram the PHY back to TMDS
mode and clear the cached FRL state?

drm_bridge_funcs.hdmi_frl_fallback_tmds requires implementations to program
the PHY for the current mode's TMDS character rate.  dw_hdmi_qp_setup_tmds()
only clears OPMODE_FRL in LINK_CONFIG0, leaving the PHY configured for FRL
(such as LCPLL instead of ROPLL TMDS in phy-rockchip-samsung-hdptx.c), which
breaks TMDS video output whenever FRL link training falls back to LTS:L.

In addition, hdmi->frl_rate_per_lane and hdmi->frl_lanes are left non-zero,
so subsequent dw_hdmi_qp_audio_prepare() calls program FRL ACR N/CTS values
onto the TMDS link, and FLT_CONFIG1 is not cleared back to 0 if LTS:3 wrote
link training patterns before falling back.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D13
