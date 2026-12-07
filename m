Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7972B606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k88BGbNk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C783410E4F6;
	Mon,  7 Dec 2026 13:12:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A93810E5AB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:12:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A17CE400D0;
 Mon,  7 Dec 2026 13:12:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D55E1F0093B;
 Mon,  7 Dec 2026 13:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796649137;
 bh=VD9h3L/rLmKv7BR8D8x+PaMSUxufpg6XzW/wqLHv6fw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=k88BGbNk/O3NjsX6ccqDKYRxUb1COG/jKV8zeXQER3TGHxd2Jf5MH50A7ILbIVpgS
 Ca+8QB4TBMJjj7A+pjdznwlXSbde0RjFexsWf8TJQ+CS7InTtQYZRc/KUAHMd6SGTI
 dNr822+ut8if7HwL+h4R8N8Vt8Fs5bOWMUkgumzLToKWxos9yb5nLb495SJBhV3+FX
 XNdZK9pMhvzejAoefduYCVbgYAgLDI0xIShVjS2404RV2v75AU0yfzCkzDMEvk5hNs
 SrrJogvYF1I8/yVxSkIlUXZ1IxcsIC0SB0e3lgGd5B4Q/vHM9DpFKkseafhHpPEgoO
 Ujcf6wbiOsEmA==
Message-ID: <sashiko-outbox-254104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 20/21] drm/bridge: analogix_dp: Handle HPD
 notification from downstream bridge
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-21-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-21-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:12:16 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/bridge: analogix_dp: detect echo races with HPD notify and
  clobbers state
- [High] drm/bridge: analogix_dp: TOCTOU and data race on
  dp->connection_notified
- [Medium] drm/bridge: analogix_dp: missing AUX fallback in detect
  strands connector
- [Medium] drm/bridge: analogix_dp: publish AUX before initializing
  hpd_notify_mode
- [Medium] drm/bridge: analogix_dp: analogix_dp_detect_hpd() skips HPD
  check on modeset
- [Low] drm/bridge: analogix_dp: stale connection_notified across
  component rebind
--

commit 431223be4a4789b109ac20b0c403223df2017378
Author: Damon Ding <damon.ding@rock-chips.com>

drm/bridge: analogix_dp: Handle HPD notification from downstream bridge

This patch adds an hpd_notify_mode for pipelines where a downstream bridge
provides DRM_BRIDGE_OP_HPD without DRM_BRIDGE_OP_DETECT.  In that mode it
mutes native HPD interrupts, caches sink connection status in
dp->connection_notified via .hpd_notify after probing DPCD over AUX, and
returns the cached status from .detect.

Link: https://lore.kernel.org/all/5609825.iZASKD2KPV@diego/

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index 7ce70e067b03e..2f0f45dc35b1f 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c

[ ... ]

>  static int analogix_dp_detect_hpd(struct analogix_dp_device *dp)
>  {
> +	/*
> +	 * In the hpd notify mode the sink state is probed over AUX, and
> +	 * analogix_dp_probe_sink() needs to transfer over AUX itself, so
> +	 * the plug status must not be checked here.
> +	 */
> +	if (dp->hpd_notify_mode)
> +		return 0;
> +
>  	if (dp->force_hpd)
>  		analogix_dp_force_hpd(dp);

[Severity: Medium]
Should analogix_dp_detect_hpd() unconditionally return 0 for all callers in
hpd_notify_mode, rather than only bypassing the check for
analogix_dp_probe_sink()?

When analogix_dp_bridge_atomic_enable() runs while dp->connection_notified =
is
false (such as on resume after an unplug while suspended),
analogix_dp_set_bridge() no longer aborts on analogix_dp_detect_hpd() and
proceeds into analogix_dp_commit() -> drm_dp_read_dpcd_caps().  Because
drm_dp_dpcd_access() retries 32 times and analogix_dp_bridge_atomic_enable()
retries analogix_dp_set_bridge() 5 times, this issues 160 AUX transfers
against a known-absent sink, stalling modeset for around 3.3 seconds and
logging 160 timeout errors.

Checking analogix_dp_get_plug_in_status(dp) in analogix_dp_set_bridge() (or
scoping the hpd_notify_mode bypass to analogix_dp_probe_sink()) would avoid
this stall.

[ ... ]

> @@ -904,6 +928,10 @@ analogix_dp_bridge_detect(struct drm_bridge *bridge,=
 struct drm_connector *conne
>  	struct analogix_dp_device *dp =3D to_dp(bridge);
>  	enum drm_connector_status status =3D connector_status_disconnected;
> =20
> +	if (dp->hpd_notify_mode)
> +		return dp->connection_notified ? connector_status_connected :
> +						 connector_status_disconnected;
> +
>  	if (dp->force_connected_mode)
>  		return connector_status_connected;

[Severity: Medium]
Can returning only the cached dp->connection_notified from
analogix_dp_bridge_detect() leave a connected sink permanently stuck as
disconnected?

Because analogix_dp_bridge_notify() is the only path that can set
dp->connection_notified to true, a single failed AUX probe on a rising HPD
edge (for example, display_connector_hpd_irq() fires immediately with no
settle delay before the sink responds on AUX) leaves the connector
disconnected until the cable is physically replugged.  The same happens with
downstream HPD-only bridges like aux-hpd-bridge that do not replay initial
state in .hpd_enable if the initial HPD event arrives before
drm_bridge_hpd_enable().

[ ... ]

> @@ -964,6 +1007,7 @@ static int analogix_dp_bridge_attach(struct drm_brid=
ge *bridge,
>  		 * accurate hotplug state.
>  		 */
>  		dp->force_connected_mode =3D analogix_dp_bridge_force_connected(dp);
> +		dp->hpd_notify_mode =3D analogix_dp_has_downstream_hpd(dp);
>  	}
> =20
>  	return 0;

[Severity: Low]
Does dp->connection_notified retain a stale value across a component unbind
and rebind?

struct analogix_dp_device is allocated once in probe, and neither
analogix_dp_unbind() nor analogix_dp_bridge_attach() resets
dp->connection_notified to false.  If the sink is disconnected while the DRM
aggregate device is unbound, analogix_dp_bridge_detect() will report
connected after rebind and analogix_dp_bridge_notify() will skip re-probing
AUX.

[Severity: Medium]
Is dp->hpd_notify_mode initialized too late relative to
drm_dp_aux_register(&dp->aux) in analogix_dp_bind()?

drm_dp_aux_register() publishes /dev/drm_dp_aux* and the I2C DDC adapter
before drm_bridge_attach() sets dp->hpd_notify_mode:

CPU0 (analogix_dp_bind)           CPU1 (userspace AUX/I2C)
drm_dp_aux_register(&dp->aux)
                                  analogix_dpaux_transfer()
                                    pm_runtime_get_sync()
                                      analogix_dp_config_interrupt()
                                        /* sees hpd_notify_mode =3D=3D fals=
e */
                                    analogix_dp_detect_hpd()
                                      /* checks unwired HPD -> -EINVAL */
drm_bridge_attach()
  dp->hpd_notify_mode =3D true

An early userspace AUX or I2C transfer during bind can fail immediately with
-EINVAL and leave native HPD interrupts unmasked in hardware until the next
runtime suspend/resume.  Moving drm_dp_aux_register() after
drm_bridge_attach() would avoid this initialization race.

[ ... ]

> @@ -1260,6 +1304,29 @@ static void analogix_dp_bridge_atomic_post_disable=
(struct drm_bridge *bridge,
>  		DRM_ERROR("Failed to enable psr (%d)\n", ret);
>  }
> =20
> +static void analogix_dp_bridge_notify(struct drm_bridge *bridge, struct =
drm_connector *connector,
> +				      enum drm_connector_status status)
> +{
> +	struct analogix_dp_device *dp =3D to_dp(bridge);
> +
> +	if (!dp->hpd_notify_mode)
> +		return;
> +
> +	/*
> +	 * Trust the downstream bridge for the removal, as probing an
> +	 * absent sink over AUX costs the full retry timeout.
> +	 */
> +	if (status =3D=3D connector_status_disconnected) {
> +		dp->connection_notified =3D false;
> +		return;
> +	}
> +
> +	if (dp->connection_notified)
> +		return;
> +
> +	dp->connection_notified =3D analogix_dp_probe_sink(dp);
> +}

[Severity: High]
Can a concurrent drm_bridge_connector_detect_ctx() echo a stale disconnected
status into analogix_dp_bridge_notify() and overwrite dp->connection_notifi=
ed
back to false right after analogix_dp_probe_sink() succeeds?

drm_bridge_connector_handle_hpd() drops dev->mode_config.mutex before calli=
ng
drm_bridge_connector_hpd_notify(), while drm_bridge_connector_detect_ctx()
calls analogix_dp_bridge_detect() outside encoder->bridge_chain_mutex and
then queues its echo on that mutex:

CPU0 (HPD notify)                 CPU1 (detect_ctx)
drm_bridge_connector_handle_hpd()
  unlock(&mode_config.mutex)
  ..._hpd_notify(connected)
    lock(&bridge_chain_mutex)
    analogix_dp_bridge_notify()
      analogix_dp_probe_sink()
                                  lock(&mode_config.mutex)
                                  analogix_dp_bridge_detect()
                                    /* reads connection_notified =3D=3D fal=
se */
                                  ..._hpd_notify(disconnected)
                                    lock(&bridge_chain_mutex) /* blocks */
      dp->connection_notified =3D true
    unlock(&bridge_chain_mutex)
                                    analogix_dp_bridge_notify(disconnected)
                                      dp->connection_notified =3D false
                                        <-- clobbers probed state

This can happen during normal boot when rockchip_drm_bind() schedules
display_connector_hpd_work() right before drm_client_setup() probes
connectors, stranding a connected display as disconnected until the cable is
physically replugged.  In the reverse unplug interleaving, a stale connected
echo enters analogix_dp_bridge_notify() after unplug and triggers a full AUX
probe timeout against an absent sink while holding dev->mode_config.mutex.

[ ... ]

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.h b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.h
> index 2ac92b2bac0a3..04db14a910745 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.h
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.h
> @@ -171,6 +171,8 @@ struct analogix_dp_device {
>  	bool			fast_train_enable;
>  	bool			psr_supported;
>  	bool			force_connected_mode;
> +	bool			hpd_notify_mode;
> +	bool			connection_notified;
> =20
>  	u8 dpcd[DP_RECEIVER_CAP_SIZE];

[Severity: High]
Are concurrent accesses to dp->connection_notified properly synchronized?

analogix_dp_bridge_notify() writes dp->connection_notified under
encoder->bridge_chain_mutex, while analogix_dp_bridge_detect() reads it und=
er
dev->mode_config.mutex without bridge_chain_mutex, and
analogix_dp_get_plug_in_status() polls it in analogix_dpaux_wait_hpd_assert=
ed()
holding neither lock.  The plain bool accesses form a data race, and reading
dp->connection_notified outside the lock held across analogix_dp_probe_sink=
()
allows drm_bridge_connector_detect_ctx() to observe a stale value and echo =
it
back into analogix_dp_bridge_notify(), either stranding a newly connected
monitor as disconnected or probing an absent sink on unplug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D20
