Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40E8606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIedk1g2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 405DB112487;
	Wed, 16 Dec 2026 07:41:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 782C7112487
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:41:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 922D360120;
 Wed, 16 Dec 2026 07:41:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF771F00936;
 Wed, 16 Dec 2026 07:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406896;
 bh=LO6vB66YwcSvhlFjM2BZXKXRQaa79oRcmNBp9Y+a1/8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KIedk1g2gX4/863D09EqlOrWixGRIAAGQX7jEXyJqLJr7UaHr0zPG4gXX0bESryRd
 nzQY8E/YXHtBfzgjCxZeP9Guy7E69uqpmoSuBLz6yf2zWdhipEPC1kyg+mJMHuDha4
 N2vDJUs6RAMsjw611sfvfCGnbRmPUExUsklfIWHftrQhG7JhZpaZHcQdkP/TjyrKtC
 dG2h1SuvNrTHuDKtb+pumSzEy387E19mhdjIyQ0dmP754PHu8bUhuuO6RsB29YATaw
 YXO9FqWK8kB5W7rhkfsNa64gIR0hxUbKKIQgKbC9b4rdzvYjP1U4g+FyQmhokpkgq2
 KYrNrvYYc71Lw==
Message-ID: <sashiko-outbox-272396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] drm/bridge: sii902x: Enter D3 while unplugged
 or in system sleep
To: "Sen Wang" <sen@ti.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071555.3538537-11-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-11-sen@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:41:35 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Medium] drm/bridge: sii902x: setting d3 true on TPI error wedges HPD
  and detect
- [Medium] drm/bridge: sii902x: sii902x_remove() leaves chip stuck in D3
  on unbind
- [Medium] drm/bridge: sii902x: premature cancel_work_sync() in
  sii902x_remove() UAF
- [Medium] drm/bridge: sii902x: sii902x_edid_read() and i2cmux do not
  exit D3
- [Medium] drm/bridge: sii902x: runtime sii902x_reset() races with
  i2cmux transfers
- [Medium] drm/bridge: sii902x: infinite D3 reset loop on stuck INT# in
  IRQ handler
- [Medium] drm/bridge: sii902x: missing rollback on
  sii902x_bridge_attach() failure
- [Medium] drm/bridge: sii902x: stale hpd_status used in
  sii902x_bridge_attach()
- [Medium] drm/bridge: sii902x: unbalanced mclk and D3 entry across
  suspend/resume
- [Medium] drm/bridge: sii902x: missing hpd_work cancel in
  sii902x_bridge_detach()
- [Medium] drm/bridge: sii902x: concurrent sii902x_exit_d3() loses
  hotplug wakeup event
- [Medium] drm/bridge: sii902x: out-of-order HPD reporting between IRQ
  and hpd_work
- [Medium] drm/bridge: sii902x: sii902x_idle() can re-enter D3 after
  sii902x_shutdown()
- [Low] drm/bridge: sii902x: sii902x_connector_detect() skips D3 wakeup
- [Low] drm/bridge: sii902x: legacy audio regmap writes in D3 and
  audio.open leak
- [Low] drm/bridge: sii902x: uninitialized status read in
  sii902x_hpd_work()
- [Low] drm/bridge: sii902x: missing early return on D3 exit failure in
  atomic_enable()
--

commit 78cac90ae3c121fa9ed1aab8e949a821652faea9
Author: Sen Wang <sen@ti.com>

drm/bridge: sii902x: Enter D3 while unplugged or in system sleep

This commit puts the SiI902x bridge into D3 Cold when unplugged and idle
or during system sleep on boards with a reset GPIO, and wakes it with a
hardware reset on hotplug, bridge enable, audio open, or system resume.

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index 5e9f088b02d8b..3022f23ce9f17 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

> @@ -373,6 +383,80 @@ static int sii902x_enable_tpi(struct sii902x *sii902=
x)
>  	return sii902x_hpd_int_enable(sii902x);
>  }
> =20
> +/* Only a reset brings the chip out of D3 */
> +static int sii902x_enter_d3(struct sii902x *sii902x, bool wakeup)
> +{
> +	unsigned int status;
> +	int ret;
> +
> +	sii902x_reset(sii902x);

[Severity: Medium]
Can this runtime reset race with an active transfer on sii902x->i2cmux?

sii902x->i2cmux uses I2C_MUX_GATE without I2C_MUX_LOCKED, so external
consumers of the child adapter (such as i2c-dev) only hold the parent I2C
adapter lock across sii902x_i2c_bypass_select(), __i2c_transfer(), and
sii902x_i2c_bypass_deselect().  Neither sii902x_enter_d3() nor
sii902x_exit_d3() acquires the parent I2C adapter lock before pulsing
reset_gpio:

CPU0                              CPU1
__i2c_mux_master_xfer()
  i2c_lock_bus(parent)
  sii902x_i2c_bypass_select()
  __i2c_transfer(parent, ...)
                                  sii902x_enter_d3()
                                    sii902x_reset()  <-- drops pass-through
                                    sii902x_enable_tpi() (blocks on bus loc=
k)
  sii902x_i2c_bypass_deselect()   <-- talks to non-TPI chip

Pulsing reset_gpio mid-transfer drops the DDC pass-through gate and exits
TPI mode, corrupting the in-flight DDC transaction.

> +
> +	ret =3D sii902x_enable_tpi(sii902x);
> +	if (ret) {
> +		/* Leave the chip to sii902x_exit_d3(), which resets it again */
> +		sii902x->d3 =3D true;
> +		return ret;
> +	}

[Severity: Medium]
Does setting sii902x->d3 =3D true when sii902x_enable_tpi() fails permanent=
ly
wedge hotplug and display detection?

sii902x_reset() already took the chip out of D3 into its post-reset
non-TPI state, and sii902x_enable_tpi() failed before enabling hardware
HPD interrupts.  With sii902x->d3 left true here (and similarly on error
in sii902x_exit_d3() and sii902x_resume()), no HPD interrupt can fire,
sii902x_bridge_hpd_enable() skips enabling interrupts, sii902x_hpd_work()
returns early, sii902x_bridge_detect() skips sii902x_exit_d3() while
hpd_enabled is true, and sii902x_detect() unconditionally reports
disconnected.

[ ... ]

> +static int sii902x_exit_d3(struct sii902x *sii902x)
> +{
> +	int ret;
> +
> +	if (!sii902x->d3)
> +		return 0;
> +
> +	sii902x_reset(sii902x);
> +	ret =3D sii902x_enable_tpi(sii902x);
> +	if (!ret)
> +		sii902x->d3 =3D false;
> +
> +	return ret;
> +}

[Severity: Medium]
Can a concurrent sii902x_exit_d3() swallow a hotplug wakeup event while
the chip is in D3?

CPU0 (sii902x_interrupt)          CPU1 (e.g. sii902x_hdmi_audio_startup)
(sink plugged in D3, INT# fires)
                                  mutex_lock(&sii902x->mutex)
                                  sii902x_exit_d3()
                                    sii902x_reset()
                                    sii902x_enable_tpi()
                                      sii902x_clear_interrupts()
                                    sii902x->d3 =3D false
                                  mutex_unlock(&sii902x->mutex)
mutex_lock(&sii902x->mutex)
woken =3D sii902x->d3;  /* false */
status =3D sii902x_clear_interrupts()  /* HOTPLUG_EVENT already cleared */
changed =3D false;  <-- plug-in dropped

Because sii902x_exit_d3() clears pending interrupts without checking
SII902X_PLUGGED_STATUS or scheduling hpd_work, DRM never learns the sink
was connected.

> +
> +/* Enter D3 while unplugged and idle, a hotplug interrupt wakes the chip=
 */
> +static void sii902x_idle(struct sii902x *sii902x)
> +{
> +	int ret;
> +
> +	if (sii902x->d3 || !sii902x->reset_gpio ||
> +	    sii902x->i2c->irq <=3D 0 || !sii902x->hpd_enabled ||
> +	    sii902x->enabled || sii902x->audio.open ||
> +	    sii902x->hpd_status !=3D connector_status_disconnected)
> +		return;
> +
> +	ret =3D sii902x_enter_d3(sii902x, true);
> +	if (ret)
> +		dev_err(&sii902x->i2c->dev, "failed to enter D3: %d\n", ret);
> +}

[Severity: Medium]
Does entering D3 here break EDID reads for forced-on connectors and direct
sii902x->i2cmux consumers?

When a connector is forced on (for example via video=3DHDMI-A-1:e or sysfs
status=3Don) while HPD reports disconnected,
drm_helper_probe_single_connector_modes() skips .detect() and goes
straight to sii902x_edid_read().  Neither sii902x_edid_read() nor
sii902x_i2c_bypass_select() wakes the chip from D3, so all DDC transfers
are NACKed and __i2c_mux_master_xfer() still calls
sii902x_i2c_bypass_deselect(), spamming NACK errors on every probe.

[ ... ]

> @@ -480,6 +566,12 @@ static void sii902x_bridge_atomic_enable(struct drm_=
bridge *bridge,
>  	if (connector->display_info.is_hdmi)
>  		output_mode =3D SII902X_SYS_CTRL_OUTPUT_HDMI;
> =20
> +	mutex_lock(&sii902x->mutex);
> +	if (sii902x_exit_d3(sii902x))
> +		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
> +	sii902x->enabled =3D true;
> +	mutex_unlock(&sii902x->mutex);
> +
>  	sii902x_set_video_mode(sii902x, &crtc_state->adjusted_mode);

[Severity: Low]
Should sii902x_bridge_atomic_enable() return early if sii902x_exit_d3()
fails?

Continuing after a failed D3 exit leaves sii902x->enabled true while
sii902x->d3 is still true, and sends a sequence of doomed video mode,
infoframe, and power-state I2C writes to an unresponsive chip.

> @@ -557,6 +649,8 @@ static int sii902x_bridge_attach(struct drm_bridge *b=
ridge,
>  		mutex_lock(&sii902x->mutex);
>  		sii902x->hpd_enabled =3D true;
>  		ret =3D sii902x_hpd_int_enable(sii902x);
> +		if (!ret)
> +			sii902x_idle(sii902x);
>  		mutex_unlock(&sii902x->mutex);
>  		if (ret)
>  			return ret;

[Severity: Medium]
What happens if drm_display_info_set_bus_formats() fails right after this?

drm_bridge_attach() does not call bridge->funcs->detach() when attach()
returns an error, so an allocation failure in
drm_display_info_set_bus_formats() leaves sii902x->hpd_enabled true and
the chip in D3 (or with hpd_work queued), causing a subsequent attach
retry to fail in sii902x_hpd_int_enable().  Similarly, if
sii902x_hpd_int_enable() itself fails here, sii902x->hpd_enabled is left
true.

[Severity: Medium]
Can sii902x->hpd_status be stale when sii902x_idle() is evaluated here?

sii902x_init() snapshots hpd_status once with HPD interrupts disabled.  If
a sink is unplugged between probe (or a prior detach) and
sii902x_bridge_attach(), hpd_status remains connector_status_connected,
preventing D3 entry and causing sii902x_interrupt() to ignore the next
plug-in event.

> @@ -580,6 +674,13 @@ static void sii902x_bridge_detach(struct drm_bridge =
*bridge)
>  {
>  	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> =20
> +	mutex_lock(&sii902x->mutex);
> +	sii902x->hpd_enabled =3D false;
> +	/* sii902x_bridge_attach() writes the interrupt enable register */
> +	if (sii902x_exit_d3(sii902x))
> +		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
> +	mutex_unlock(&sii902x->mutex);
> +
>  	if (sii902x->link) {
>  		device_link_del(sii902x->link);
>  		sii902x->link =3D NULL;

[Severity: Medium]
Should sii902x_bridge_detach() cancel sii902x->hpd_work?

In legacy connector mode (sii902x->connector.dev !=3D NULL),
sii902x_bridge_hpd_disable() is never called, while sii902x_enter_d3()
(for example from sii902x_bridge_atomic_disable() right before teardown)
can schedule hpd_work.  If hpd_work runs concurrently with or after
drm_bridge_detach(), sii902x_hpd_report() can pass a freed
sii902x->bridge.dev to drm_helper_hpd_irq_event(), causing a
use-after-free.

> @@ -591,18 +692,27 @@ sii902x_bridge_detect(struct drm_bridge *bridge, st=
ruct drm_connector *connector
>  {
>  	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> =20
> +	/* Without the hotplug interrupt a plug in D3 is seen only by waking th=
e chip */
> +	mutex_lock(&sii902x->mutex);
> +	if (!sii902x->hpd_enabled && sii902x_exit_d3(sii902x))
> +		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
> +	mutex_unlock(&sii902x->mutex);
> +
>  	return sii902x_detect(sii902x);
>  }

[Severity: Low]
Does sii902x_connector_detect() need the same !sii902x->hpd_enabled D3
wakeup?

On a legacy-connector board with reset_gpio and no IRQ, sii902x_suspend()
still enters D3 and a failed TPI restore in sii902x_resume() leaves
sii902x->d3 true.  Because sii902x_connector_detect() calls
sii902x_detect() directly without calling sii902x_exit_d3(), polled
detection stays stuck reporting disconnected.

[ ... ]

> @@ -961,6 +1078,8 @@ static void sii902x_audio_shutdown(struct device *de=
v, void *data)
>  	sii902x->audio.active =3D false;
>  	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
>  		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
> +	sii902x->audio.open =3D false;
> +	sii902x_idle(sii902x);
> =20
>  	mutex_unlock(&sii902x->mutex);

[Severity: Low]
Can this regmap_write() run while the chip is in D3?

On the legacy hdmi-codec path, hdmi_codec_shutdown() calls
sii902x_audio_shutdown() unconditionally on PCM close even when hw_params
never ran or failed before exiting D3, sending a NACKed I2C write in D3.
sii902x_audio_mute() and sii902x_hdmi_audio_mute_stream() similarly write
via sii902x_mute() without checking sii902x->d3.  Also, in
sii902x_audio_hw_params(), sii902x->audio.open is set to true before
hdmi_audio_infoframe_pack() and sii902x_audio_write_config() without
clearing it or calling sii902x_idle() on error.

[ ... ]

> @@ -1356,16 +1485,30 @@ static irqreturn_t sii902x_interrupt(int irq, voi=
d *data)
>  	struct sii902x *sii902x =3D data;
>  	enum drm_connector_status hpd;
>  	unsigned int status;
> -	bool changed;
> +	bool changed, woken;
> =20
>  	mutex_lock(&sii902x->mutex);
> =20
> +	woken =3D sii902x->d3;
> +	if (woken && sii902x_exit_d3(sii902x)) {
> +		mutex_unlock(&sii902x->mutex);
> +		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
> +		return IRQ_HANDLED;
> +	}
> +
>  	status =3D sii902x_clear_interrupts(sii902x);
>  	hpd =3D sii902x_hpd_status(status);
> -	changed =3D (status & SII902X_HOTPLUG_EVENT) && hpd !=3D sii902x->hpd_s=
tatus;
> +	/* While hotplug detection is disabled, hpd_enable() checks the status =
*/
> +	changed =3D sii902x->hpd_enabled &&
> +		  (woken || (status & SII902X_HOTPLUG_EVENT)) &&
> +		  hpd !=3D sii902x->hpd_status;
>  	if (changed)
>  		sii902x->hpd_status =3D hpd;
> =20
> +	/* Stay out of D3 after a wakeup, so a stuck INT# cannot loop */
> +	if (!woken)
> +		sii902x_idle(sii902x);
> +
>  	mutex_unlock(&sii902x->mutex);
> =20
>  	if (changed)

[Severity: Medium]
Does guarding sii902x_idle() with if (!woken) actually prevent an infinite
D3 reset loop on a stuck level-low INT# line?

Boards such as imx53-qsb-hdmi.dtso wire both reset-gpios and an
IRQ_TYPE_LEVEL_LOW interrupt.  If INT# stays asserted while unplugged,
the first IRQ has woken =3D=3D true, exits D3, skips sii902x_idle(), and
returns IRQ_HANDLED.  The level-low IRQ immediately fires a second time
with woken =3D=3D false, so sii902x_idle() re-enters D3, and the third IRQ
exits D3 again in an endless alternating reset loop.  Calling
sii902x_idle() only when a disconnect transition actually occurred (such
as if (changed)) would avoid re-entering D3 on repeated interrupts.

[Severity: Medium]
Can sii902x_interrupt() and sii902x_hpd_work() report hotplug transitions
out of order?

When a sink is unplugged, sii902x_interrupt() calls sii902x_idle() ->
sii902x_enter_d3() before releasing sii902x->mutex and calling
sii902x_hpd_report().  If the sink is plugged back in during
sii902x_enter_d3(), it schedules hpd_work:

CPU0 (sii902x_interrupt)          CPU1 (sii902x_hpd_work)
hpd_status =3D disconnected
sii902x_idle() -> enter_d3()
  schedule_work(&hpd_work)
mutex_unlock(&sii902x->mutex)
                                  mutex_lock(&sii902x->mutex)
                                  hpd_status =3D connected
                                  mutex_unlock(&sii902x->mutex)
                                  sii902x_hpd_report(connected)
sii902x_hpd_report(disconnected)  <-- overwrites connector->status

In DRM_BRIDGE_ATTACH_NO_CONNECTOR mode, drm_bridge_connector_handle_hpd()
stores the passed status directly in connector->status, leaving DRM
thinking the connector is disconnected while sii902x->hpd_status is
connected.

> @@ -1383,11 +1526,18 @@ static void sii902x_hpd_work(struct work_struct *=
work)
>  	bool changed;
> =20
>  	mutex_lock(&sii902x->mutex);
> +	/* The hotplug interrupt reports changes while in D3 */
> +	if (sii902x->d3) {
> +		mutex_unlock(&sii902x->mutex);
> +		return;
> +	}
> +
>  	changed =3D !regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
>  	hpd =3D sii902x_hpd_status(status);
>  	changed =3D changed && hpd !=3D sii902x->hpd_status;

[Severity: Low]
Can sii902x_hpd_status(status) read an uninitialized stack variable if
regmap_read() fails?

regmap_read() does not initialize status on error, so evaluating
sii902x_hpd_status(status) unconditionally before checking changed triggers
undefined behavior and KMSAN warnings.

> @@ -1669,6 +1819,8 @@ static void sii902x_remove(struct i2c_client *clien=
t)
>  {
>  	struct sii902x *sii902x =3D i2c_get_clientdata(client);
> =20
> +	if (sii902x->i2c->irq > 0)
> +		disable_irq(sii902x->i2c->irq);
>  	cancel_work_sync(&sii902x->hpd_work);
>  	drm_bridge_remove(&sii902x->bridge);
>  	i2c_mux_del_adapters(sii902x->i2cmux);

[Severity: Medium]
Should sii902x_remove() also call sii902x_exit_d3()?

drm_bridge_remove() does not invoke bridge->funcs->detach(), and the
device link to the DRM device is stateless.  If the driver is unbound or
unloaded while idle in D3 on a board with shared or always-on supplies,
the chip stays unresponsive on I2C and sii902x_shutdown() will not run on
a later reboot or kexec.

[Severity: Medium]
Can hpd_work be re-queued after cancel_work_sync() in sii902x_remove() and
cause a use-after-free?

Because sii902x_idle() -> sii902x_enter_d3() can now schedule hpd_work
from sii902x_audio_shutdown() and sii902x_bridge_atomic_disable(), and
both audio.pdev and the bridge remain live until after cancel_work_sync():

CPU0 (sii902x_remove)             CPU1 (ALSA close)
cancel_work_sync(&hpd_work)
                                  sii902x_audio_shutdown()
                                    sii902x_idle() -> enter_d3()
                                      schedule_work(&hpd_work)
platform_device_unregister(...)
devres_release_all()              /* frees regmap, reset_gpio, sii902x */
                                  sii902x_hpd_work()
                                    mutex_lock(...)  <-- use-after-free

Unregistering sub-devices before cancelling hpd_work (or using
disable_work_sync()) would prevent hpd_work from being re-armed during
teardown.

> @@ -1677,9 +1829,24 @@ static void sii902x_remove(struct i2c_client *clie=
nt)
>  		platform_device_unregister(sii902x->audio.pdev);
>  }
> =20
> +/* Leave D3, so that whatever runs next finds the chip on I2C */
> +static void sii902x_shutdown(struct i2c_client *client)
> +{
> +	struct sii902x *sii902x =3D i2c_get_clientdata(client);
> +
> +	if (sii902x->i2c->irq > 0)
> +		disable_irq(sii902x->i2c->irq);
> +	cancel_work_sync(&sii902x->hpd_work);
> +
> +	mutex_lock(&sii902x->mutex);
> +	sii902x_exit_d3(sii902x);
> +	mutex_unlock(&sii902x->mutex);
> +}

[Severity: Medium]
Can sii902x_idle() put the chip back into D3 after sii902x_shutdown()
returns?

sii902x_shutdown() leaves sii902x->hpd_enabled true and sets no shutdown
guard, while userspace is not frozen during device_shutdown() and
hdmi_codec_driver has no .shutdown callback.  If an open ALSA stream
closes (or a DRM driver disables the bridge) after sii902x_shutdown(),
sii902x_idle() re-enters D3 with the IRQ disabled, leaving the chip
unreachable on I2C for the next bootloader or kexec kernel.

> @@ -1689,6 +1856,13 @@ static int sii902x_suspend(struct device *dev)
>  	mutex_lock(&sii902x->mutex);
>  	if (sii902x->audio.active)
>  		clk_disable_unprepare(sii902x->audio.mclk);
> +
> +	/* Resume resets the chip, so no hotplug wakeup is needed */
> +	if (sii902x->reset_gpio && !sii902x->enabled && !sii902x->d3) {
> +		ret =3D sii902x_enter_d3(sii902x, false);
> +		if (ret)
> +			dev_err(dev, "failed to enter D3: %d\n", ret);
> +	}
>  	mutex_unlock(&sii902x->mutex);
> =20
>  	return 0;
> @@ -1701,9 +1875,12 @@ static int sii902x_resume(struct device *dev)
> =20
>  	/* The chip may have lost power during system sleep */
>  	mutex_lock(&sii902x->mutex);
> +	sii902x->d3 =3D false;
>  	sii902x_reset(sii902x);
>  	ret =3D sii902x_enable_tpi(sii902x);
>  	if (ret) {
> +		/* With a reset GPIO, the next sii902x_exit_d3() resets it again */
> +		sii902x->d3 =3D !!sii902x->reset_gpio;
>  		dev_err(dev, "failed to restore TPI mode: %d\n", ret);
>  		goto out;
>  	}

[Severity: Medium]
Can mclk become unbalanced or stay enabled in D3 across suspend and
resume?

When an ALSA stream is opened via sii902x_hdmi_audio_startup() before
prepare sets audio.active, mclk is enabled and audio.open is true, yet
sii902x_suspend() neither disables mclk nor checks audio.open before
entering D3 Cold.  In addition, if sii902x_enable_tpi() or
clk_prepare_enable() fails in sii902x_resume(), mclk remains disabled
while a later audio shutdown (or a subsequent suspend after an enable_tpi
failure, where audio.active stays true) unconditionally calls
clk_disable_unprepare(), causing clock count underflow warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071555.3538=
537-1-sen@ti.com?part=3D10
