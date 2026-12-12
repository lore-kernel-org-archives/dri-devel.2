Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967C5606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 19:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCZnG5IY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0853C10F05D;
	Sat, 12 Dec 2026 19:03:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0757F10F05B
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 19:03:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7222B611A1;
 Sat, 12 Dec 2026 19:03:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBFF1F01562;
 Sat, 12 Dec 2026 19:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797102221;
 bh=P38upJBOeG7zMK2Q7B4+F19HcTCdxHq4onrmXxMsdKc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hCZnG5IYHPoCO0FUTG0lFYpZ/52++XQT4KFKpHJo1AcHExW297XcvP5eYQVQqA+aa
 pdEA5ISSi5sHZv8Ub1jGCh2PFgzMkKhajyTrDDNNRNVKigi/Dr5Nv7+zF+1B4/WtYn
 QwhI2+4Jx96f7GAp4krD7MRUVfApB+pgxAZFBQQ8LnAwt70Rzn+mc1uQg10gS0CHBT
 NieO8pGqeGF2J8B5PHYs71JRhu7puuLTllqQ9DhwzXyHj1zMGVn7txJ91qeiFUXlwy
 YfYWGDLYL2SJLkKmte0iYrX0Gw/9e+L6fJdFJ2LqQYaJdJndu8AWUyzwDH0hz/NxnF
 oYkgyV9exHXcA==
Message-ID: <sashiko-outbox-265933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 22/23] drm/bridge: synopsys: dw-dp: Add audio support
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-22-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-22-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:03:40 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/bridge: dw-dp: unlocked drm_edid_connector_update() in
  hpd_notify
- [Medium] drm/bridge: dw-dp: missing Kconfig selects for DP audio
  helpers and codec
- [Medium] drm/bridge: dw-dp: stale ELD and missed refresh in
  dw_dp_bridge_hpd_notify()
- [Medium] drm/bridge: dw-dp: UAF in DP audio callbacks after device
  unbind
- [Medium] drm/bridge: dw-dp: audio clock left enabled in
  dw_dp_runtime_suspend()
- [Medium] drm/bridge: dw-dp: dw_dp_probe() advertises 4/6ch I2S
  rejected at prepare
- [Medium] drm/bridge: dw-dp: audio_lock inversion in
  dw_dp_bridge_hpd_notify()
- [Low] drm/bridge: dw-dp: duplicate EDID reads in
  dw_dp_bridge_hpd_notify()
--

commit 3b92ad7d1e94a94b0688c1f5d3f2e917395be3ac
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Add audio support

This commit implements DisplayPort audio support for the Synopsys
DesignWare DisplayPort controller, adding I2S and S/PDIF audio callbacks,
audio infoframe SDP transmission, and HPD audio plug notification.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index 7c528461ac1d3..af54f74781e36 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c

[ ... ]

> @@ -1694,6 +1726,264 @@ static int dw_dp_link_enable(struct dw_dp *dp)

[ ... ]

> +static int dw_dp_audio_prepare(struct drm_bridge *bridge,
> +			       struct drm_connector *connector,
> +			       struct hdmi_codec_daifmt *daifmt,
> +			       struct hdmi_codec_params *params)
> +{

[ ... ]

> +	ret =3D clk_prepare_enable(dw_dp_audio_clk(dp, audio_interface));
> +	if (ret)
> +		return ret;
> +
> +	dp->audio_infoframe =3D params->cea;
> +	dp->audio_channels =3D params->channels;
> +	dp->audio_sample_width =3D params->sample_width;
> +	dp->audio_interface =3D audio_interface;

[Severity: Medium]
Does system suspend leave the active audio clock enabled when a PCM stream
is open?

During system suspend, snd_soc_suspend() suspends open PCM streams without
calling hdmi_codec_shutdown(), so dp->audio_interface stays active.  In
drivers/gpu/drm/rockchip/dw_dp-rockchip.c, dw_dp_pm_ops uses
pm_runtime_force_suspend(), which invokes dw_dp_runtime_suspend().  That
disables aux_clk and apb_clk, but leaves i2s_clk or spdif_clk (and
potentially its parent PLL) running while the controller is powered off.

Should dw_dp_runtime_suspend() and dw_dp_runtime_resume() disable and
re-enable dw_dp_audio_clk(dp, dp->audio_interface) when audio is active?

[ ... ]

> @@ -1826,6 +2126,30 @@ static const struct drm_edid *dw_dp_bridge_edid_re=
ad(struct drm_bridge *bridge,
>  	return edid;
>  }
> =20
> +static void dw_dp_bridge_hpd_notify(struct drm_bridge *bridge,
> +				    struct drm_connector *connector,
> +				    enum drm_connector_status status)
> +{
> +	struct dw_dp *dp =3D bridge_to_dp(bridge);
> +	bool plugged =3D status =3D=3D connector_status_connected;
> +	const struct drm_edid *drm_edid;
> +
> +	guard(mutex)(&dp->audio_lock);
> +
> +	if (plugged =3D=3D dp->audio_plugged)
> +		return;
> +	dp->audio_plugged =3D plugged;
> +
> +	/* The audio codec reads the ELD on plug, so update it first */
> +	if (plugged) {
> +		drm_edid =3D dw_dp_bridge_edid_read(bridge, connector);
> +		drm_edid_connector_update(connector, drm_edid);
> +		drm_edid_free(drm_edid);
> +	}

[Severity: High]
Can calling drm_edid_connector_update() here race with mode_config.mutex
readers and cause a use-after-free on connector->edid_blob_ptr?

drm_bridge_connector_handle_hpd() (used for USB-C OOB and bridge HPD
events) releases dev->mode_config.mutex before calling
drm_bridge_connector_hpd_notify().  drm_edid_connector_update() requires
dev->mode_config.mutex because drm_property_replace_global_blob() drops
old_blob before updating *replace:

CPU0                              CPU1
drm_bridge_connector_handle_hpd()
  mutex_unlock(&mode_config.mutex)
  dw_dp_bridge_hpd_notify()
    drm_edid_connector_update()
      ...
                                  drm_edid_connector_property_show()
                                    mutex_lock(&mode_config.mutex)
                                    edid =3D edid_blob_ptr->data
      drm_property_blob_put(old)
      *replace =3D new_blob
                                    memcpy(buf, edid, ...)
                                      <-- use-after-free

Concurrent drm_bridge_connector_get_modes_edid() can likewise double free
connector->display_info.vics or double-put old_blob.  Taking
dev->mode_config.mutex inside dw_dp_bridge_hpd_notify() would also
self-deadlock when entered via drm_bridge_connector_detect_ctx(), which
already holds it.

[Severity: Medium]
Can connector->eld stay stale on disconnect or stay permanently empty after
a transient EDID read failure?

On disconnect, dw_dp_bridge_hpd_notify() does not clear connector->eld via
drm_edid_connector_update(connector, NULL).  If an ALSA stream opens before
userspace probes modes, hdmi_codec_startup() calls
drm_connector_hdmi_audio_get_eld() and copies the stale connector->eld back
into hcp->eld.

On connect, dp->audio_plugged is latched to true before
dw_dp_bridge_edid_read().  If that initial read fails transiently (for
example on USB-C OOB hotplug before sink AUX/DDC is ready), or if the sink
EDID changes while connected, the plugged =3D=3D dp->audio_plugged check sk=
ips
later refreshes and leaves hdmi-codec with an empty or stale ELD until a
full disconnect and reconnect cycle.

[Severity: Low]
Does reading EDID in dw_dp_bridge_hpd_notify() duplicate the full DP AUX
I2C EDID read and PHY power cycle on every probe and hotplug?

Because dw-dp does not set DRM_BRIDGE_OP_HDMI,
drm_bridge_connector_get_modes() falls through to
drm_bridge_connector_get_modes_edid() and re-reads EDID immediately after
drm_bridge_connector_detect_ctx() already read it here.  On long-HPD
connect, drm_helper_hpd_irq_event() also holds dev->mode_config.mutex
across this extra AUX I2C transfer.

> +
> +	drm_connector_hdmi_audio_plugged_notify(connector, plugged);
> +}

[Severity: Medium]
Can holding dp->audio_lock across drm_connector_hdmi_audio_plugged_notify()
cause an ABBA deadlock (or AA self-deadlock) with card->dapm_mutex?

CPU0                              CPU1
----                              ----
lock(&dp->audio_lock)
                                  lock(&card->dapm_mutex)
lock(&card->dapm_mutex)
                                  lock(&dp->audio_lock)

 *** DEADLOCK ***

CPU0: dw_dp_bridge_hpd_notify() -> drm_connector_hdmi_audio_plugged_notify()
      -> plugged_cb() -> snd_soc_jack_report() -> snd_soc_dapm_sync()
CPU1: dapm_power_widgets() -> dapm_dai_link_event() -> snd_soc_dai_prepare()
      -> dw_dp_audio_prepare()

When an ASoC machine driver attaches DAPM pins to the hdmi-codec jack and
connects the DAI through a codec-to-codec link, snd_soc_jack_report()
acquires card->dapm_mutex while dapm_dai_link_event() invokes
dw_dp_audio_prepare(), dw_dp_audio_mute_stream(), and
dw_dp_audio_shutdown() under card->dapm_mutex.  Releasing dp->audio_lock
before calling drm_connector_hdmi_audio_plugged_notify() would avoid
nesting ASoC locks inside it.

[ ... ]

> @@ -2386,12 +2722,26 @@ int dw_dp_probe(struct dw_dp *dp)

[ ... ]

> -	bridge->ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID | DRM_BRIDGE_=
OP_HPD;
> +	bridge->ops =3D DRM_BRIDGE_OP_DP_AUDIO |
> +		      DRM_BRIDGE_OP_DETECT |
> +		      DRM_BRIDGE_OP_EDID |
> +		      DRM_BRIDGE_OP_HPD;
>  	bridge->type =3D DRM_MODE_CONNECTOR_DisplayPort;
>  	bridge->ycbcr_420_allowed =3D true;
> +	bridge->hdmi_audio_dev =3D dev;
> +	bridge->hdmi_audio_max_i2s_playback_channels =3D 8;

[Severity: Medium]
Is DRM_DW_DP in drivers/gpu/drm/bridge/synopsys/Kconfig missing select
DRM_DISPLAY_HDMI_AUDIO_HELPER and select SND_SOC_HDMI_CODEC if SND_SOC?

dw_dp_bridge_hpd_notify() unconditionally calls
drm_connector_hdmi_audio_plugged_notify(), which has no stub when
CONFIG_DRM_DISPLAY_HDMI_AUDIO_HELPER is disabled and fails to link if no
other driver selects it.  SND_SOC_HDMI_CODEC is also a promptless symbol,
so enabling DRM_DW_DP and SND_SOC without an unrelated driver selecting it
leaves the registered hdmi-audio-codec platform device unbound.

[Severity: Medium]
Does setting hdmi_audio_max_i2s_playback_channels to 8 allow 4- and
6-channel I2S PCM streams to pass hw_params and then fail with -EINVAL in
dw_dp_audio_prepare()?

drm_connector_hdmi_audio_ops leaves .hw_params NULL, so
hdmi_codec_hw_params() returns 0, and rockchip_i2s_tdm_hw_params() accepts
4 and 6 channels.  Userspace playing quad or 5.1 surround audio therefore
succeeds in SNDRV_PCM_IOCTL_HW_PARAMS and fails at SNDRV_PCM_IOCTL_PREPARE
when dw_dp_audio_prepare() rejects any channel count other than 1, 2, or 8.

[ ... ]

>  	return devm_drm_bridge_add(dev, bridge);
>  }

[Severity: Medium]
Can ALSA callbacks use freed devm resources (dp->regmap, dp->audio_lock,
clocks, and unmapped MMIO) if dw-dp is unbound while a DRM file descriptor
is still open?

CPU0                              CPU1
dw_dp_rockchip_remove()
  component_del()
    drm_dev_put()
    (fd open; connector alive)
  devres_release_all(dp->dev)
    regmap_exit(dp->regmap)
    mutex_destroy(&dp->audio_lock)
                                  dw_dp_audio_prepare()
                                    mutex_lock(&dp->audio_lock)
                                    regmap_read(dp->regmap, ...)
                                      <-- use-after-free

drm_connector_hdmi_audio_init() registers hdmi-audio-codec outside dp->dev
devres and only unregisters it in drm_connector_cleanup() on the final
drm_dev_put().  Because devm_drm_bridge_add() does not unplug the bridge
and the DP audio callbacks do not guard device resource access with
drm_bridge_enter() and drm_bridge_exit(), ALSA can still invoke them after
dp->dev devres teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D22
