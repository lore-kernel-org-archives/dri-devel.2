Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AF7606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8pSbTpy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C251112492;
	Wed, 16 Dec 2026 07:52:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AA7C10E7C3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:51:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C998E40FD7;
 Wed, 16 Dec 2026 07:51:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6821F00936;
 Wed, 16 Dec 2026 07:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797407515;
 bh=d+yeSZXtSmydt4On+/uEbGGSkTby47VdLnHvcB5Kunw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=C8pSbTpyNCOdHAc7FJpq8cPPydZpHHHHdS8BtaLWVbqnd5boTSuPRXJhoJDqcH/VH
 DO/jQbPsAGU02FMx06B9wLzCssrlLcJA9hR90X2xoXGe5bs2hsx88ni8bAZArLayhj
 hD2RKfOGePM7w+L8Su3/p6VUpPKBUsXWjwC6aLYHhjAEL/zOjbtDa6SoMT+JuyFcOR
 iHitlR4/HpFvNbNtSg4P3VvnhLelzw/Z79Hh4bTCjLjoWSMaiiDQht2j1GIlzqJrnM
 lQ+f6C9g70zHhvO2XKE7x9lGUicx12JAk5c7KEiDm7jeqcL8J91PTBK5o8Cd9pwwqK
 RMBhK4u8OwVcQ==
Message-ID: <sashiko-outbox-272406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/10] drm/bridge: sii902x: Implement hpd_enable and
 hpd_disable
To: "Sen Wang" <sen@ti.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071555.3538537-10-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-10-sen@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:51:55 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/bridge: sii902x: self-deadlock on hpd_mutex via hpd_work in
  hpd_enable()
- [High] drm/bridge: sii902x: lock-order inversion via
  cancel_work_sync() in hpd_disable()
- [Medium] drm/bridge: sii902x: monitor swaps while HPD disabled are
  silently missed
- [Medium] drm/bridge: sii902x: stale hpd_status in sii902x_detect()
  drops HPD events
- [Medium] drm/bridge: sii902x: unsynchronized IRQ in hpd_disable() can
  lose HPD events
- [Medium] drm/bridge: sii902x: out-of-order HPD reports between
  hpd_work and interrupt
- [Medium] drm/bridge: sii902x_bridge_attach() leaks connector and
  hpd_enabled on error
- [Medium] drm/bridge: sii902x_bridge_detach() misses hpd_work cancel
  and HPD disable
- [Medium] drm/bridge: sii902x_remove() cancels hpd_work before
  drm_bridge_remove()
- [Medium] drm/bridge: sii902x: sii902x_resume() unconditionally
  schedules hpd_work
- [Low] drm/bridge: sii902x: uninitialized status read in
  sii902x_hpd_work() on error
--

commit e5fdf51d90f4a4a783db1f085b7abb34d06752e0
Author: Sen Wang <sen@ti.com>

drm/bridge: sii902x: Implement hpd_enable and hpd_disable

This commit implements the drm_bridge hpd_enable and hpd_disable callbacks
so that hotplug interrupts are only enabled when DRM hotplug detection is
active.  It also adds an hpd_work work item to check for missed connection
changes when HPD is re-enabled or on resume for the driver's own connector.

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index 832d78f9c447a..5e9f088b02d8b 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

> @@ -547,10 +551,18 @@ static int sii902x_bridge_attach(struct drm_bridge =
*bridge,
>  	if (ret)
>  		return ret;
> =20
> -	if (sii902x->i2c->irq > 0)
> +	if (sii902x->i2c->irq > 0) {
>  		sii902x->connector.polled =3D DRM_CONNECTOR_POLL_HPD;
> -	else
> +
> +		mutex_lock(&sii902x->mutex);
> +		sii902x->hpd_enabled =3D true;
> +		ret =3D sii902x_hpd_int_enable(sii902x);
> +		mutex_unlock(&sii902x->mutex);
> +		if (ret)
> +			return ret;
> +	} else {
>  		sii902x->connector.polled =3D DRM_CONNECTOR_POLL_CONNECT;
> +	}
> =20
>  	ret =3D drm_display_info_set_bus_formats(&sii902x->connector.display_in=
fo,
>  					       &bus_format, 1);

[Severity: Medium]
Can error returns after drm_connector_init() leave sii902x->connector
linked and sii902x->hpd_enabled set?

If sii902x_hpd_int_enable() fails, sii902x_bridge_attach() returns with
sii902x->hpd_enabled still true and without calling
drm_connector_cleanup(&sii902x->connector).

Likewise, if drm_display_info_set_bus_formats() fails, the HPD interrupt
stays enabled and the connector stays on drm->mode_config.connector_list,
risking a use-after-free in drm_mode_config_cleanup() if the sii902x
device is later unbound.

[Severity: Medium]
Does sii902x_bridge_detach() also need to disable HPD and cancel
sii902x->hpd_work in legacy connector mode?

Without DRM_BRIDGE_ATTACH_NO_CONNECTOR, sii902x_bridge_hpd_disable() is
never called on teardown.  If hpd_work queued by sii902x_resume() runs
after drm_bridge_detach(), sii902x_hpd_report() can dereference a freed
drm_device, and SII902X_INT_ENABLE stays enabled after detach.

Later commit "drm/bridge: sii902x: Enter D3 while unplugged or in system
sleep" clears sii902x->hpd_enabled in sii902x_bridge_detach(), but still
leaves SII902X_INT_ENABLE active when not in D3 and does not cancel
hpd_work.

> @@ -582,6 +594,39 @@ sii902x_bridge_detect(struct drm_bridge *bridge, str=
uct drm_connector *connector
>  	return sii902x_detect(sii902x);
>  }
> =20
> +static void sii902x_bridge_hpd_enable(struct drm_bridge *bridge)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +	int ret;
> +
> +	mutex_lock(&sii902x->mutex);
> +	sii902x_clear_interrupts(sii902x);
> +	sii902x->hpd_enabled =3D true;
> +	ret =3D sii902x_hpd_int_enable(sii902x);
> +	mutex_unlock(&sii902x->mutex);

[Severity: Medium]
Are monitor swaps silently missed if a display is replaced while HPD is
disabled or during system sleep?

sii902x_clear_interrupts() discards any latched SII902X_HOTPLUG_EVENT, and
sii902x_hpd_work() only reports when hpd !=3D sii902x->hpd_status.  If
monitor A is swapped for monitor B during sleep, both read as connected,
so no hotplug event is sent and DRM keeps monitor A's stale EDID.

> +
> +	if (ret)
> +		dev_err(&sii902x->i2c->dev, "failed to enable HPD interrupt\n");
> +
> +	schedule_work(&sii902x->hpd_work);
> +}

[Severity: High]
Can scheduling hpd_work from sii902x_bridge_hpd_enable() self-deadlock on
bridge->hpd_mutex?

drm_kms_helper_poll_enable() sets dev->mode_config.poll_running =3D true on=
ly
after drm_kms_helper_enable_hpd() returns.  If a display was plugged or
unplugged during sleep, hpd_work can run while poll_running is still false
and re-enter drm_bridge_hpd_enable() through the fbdev hotplug client:

CPU0                             kworker
drm_kms_helper_poll_enable()
  drm_kms_helper_enable_hpd()
    drm_bridge_hpd_enable()
      sii902x_bridge_hpd_enable()
        schedule_work(&hpd_work)
                                 sii902x_hpd_work()
                                   drm_bridge_hpd_notify()
                                     lock(&bridge->hpd_mutex)
                                     drm_bridge_connector_hpd_cb()
                                       ... -> fill_modes()
                                       drm_kms_helper_poll_enable()
                                         /* poll_running is still false */
                                         drm_kms_helper_enable_hpd()
                                           drm_bridge_hpd_enable()
                                             lock(&bridge->hpd_mutex)
                                             <-- self-deadlock
  poll_running =3D true

This permanently wedges the kworker while holding dev->mode_config.mutex,
dev->clientlist_mutex, bridge->hpd_state_mutex, and bridge->hpd_mutex.

> +
> +static void sii902x_bridge_hpd_disable(struct drm_bridge *bridge)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +	int ret;
> +
> +	mutex_lock(&sii902x->mutex);
> +	sii902x->hpd_enabled =3D false;
> +	ret =3D sii902x_hpd_int_enable(sii902x);
> +	mutex_unlock(&sii902x->mutex);
> +
> +	if (ret)
> +		dev_err(&sii902x->i2c->dev, "failed to disable HPD interrupt\n");
> +
> +	cancel_work_sync(&sii902x->hpd_work);
> +}

[Severity: High]
Does cancel_work_sync(&sii902x->hpd_work) here create a lock-order
inversion with dev->mode_config.mutex?

drm_bridge_hpd_disable() holds bridge->hpd_state_mutex while calling
sii902x_bridge_hpd_disable(), which waits for hpd_work to finish.  At the
same time, hpd_work acquires dev->mode_config.mutex when reporting HPD,
while connector probing acquires bridge->hpd_state_mutex under
dev->mode_config.mutex:

CPU0                     CPU1                      kworker
----                     ----                      -------
lock(mode_config.mutex)
                         lock(hpd_state_mutex)
                                                   sii902x_hpd_work()
                         cancel_work_sync(hpd_work)
lock(hpd_state_mutex)
                                                   lock(mode_config.mutex)

 *** DEADLOCK ***

CPU0: drm_helper_probe_single_connector_modes() -> drm_bridge_hpd_enable()
CPU1: drm_bridge_hpd_disable() -> sii902x_bridge_hpd_disable()
kworker: sii902x_hpd_work() -> drm_bridge_hpd_notify()
         -> drm_bridge_connector_handle_hpd()

This triggers lockdep circular-locking warnings and can deadlock when a
GETCONNECTOR probe races with HPD disablement and hpd_work.

[Severity: Medium]
Can an in-flight sii902x_interrupt() lose a hotplug event during
sii902x_bridge_hpd_disable()?

sii902x_bridge_hpd_disable() masks SII902X_INT_ENABLE without
synchronizing with an already-running sii902x_interrupt() thread, and
sii902x_interrupt() updates sii902x->hpd_status without checking
sii902x->hpd_enabled:

CPU0                             IRQ thread
                                 sii902x_interrupt()
                                   lock(&sii902x->mutex)
                                   sii902x->hpd_status =3D hpd
                                   unlock(&sii902x->mutex)
drm_bridge_hpd_disable()
  sii902x_bridge_hpd_disable()
  bridge->hpd_cb =3D NULL
                                   drm_bridge_hpd_notify()
                                     /* hpd_cb is NULL, dropped */

Because sii902x->hpd_status was already updated, the next hpd_enable()
sees no change in sii902x_hpd_work() and the hotplug transition is
permanently lost.

Later commit "drm/bridge: sii902x: Enter D3 while unplugged or in system
sleep" adds an hpd_enabled check in sii902x_interrupt(), but the race
above remains if the IRQ thread unlocks sii902x->mutex just before
sii902x_bridge_hpd_disable() runs.

[ ... ]

> @@ -1327,6 +1374,26 @@ static irqreturn_t sii902x_interrupt(int irq, void=
 *data)
>  	return IRQ_HANDLED;
>  }
> =20
> +/* Report a connection change that raised no interrupt, e.g. during syst=
em sleep */
> +static void sii902x_hpd_work(struct work_struct *work)
> +{
> +	struct sii902x *sii902x =3D container_of(work, struct sii902x, hpd_work=
);
> +	enum drm_connector_status hpd;
> +	unsigned int status;
> +	bool changed;
> +
> +	mutex_lock(&sii902x->mutex);
> +	changed =3D !regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
> +	hpd =3D sii902x_hpd_status(status);

[Severity: Low]
Does sii902x_hpd_status(status) read an uninitialized stack variable when
regmap_read() fails?

regmap_read() leaves status untouched on I2C error, so evaluating
sii902x_hpd_status(status) before checking changed is undefined behavior
and will trigger KMSAN uninit-value reports.

> +	changed =3D changed && hpd !=3D sii902x->hpd_status;
> +	if (changed)
> +		sii902x->hpd_status =3D hpd;
> +	mutex_unlock(&sii902x->mutex);

[Severity: Medium]
Can a stale sii902x->hpd_status cause sii902x_hpd_work() to drop a real
connection change after sii902x_detect()?

sii902x_detect() returns the live hardware state without updating
sii902x->hpd_status.  If a connected monitor is unplugged while HPD
interrupts are disabled, a .detect() call sets connector->status to
disconnected while hpd_status remains connected.

Plugging the monitor back in before hpd_enable() then makes
hpd !=3D sii902x->hpd_status false, leaving connector->status stuck at
disconnected.

> +
> +	if (changed)
> +		sii902x_hpd_report(sii902x, hpd);
> +}

[Severity: Medium]
Can sii902x_hpd_work() and sii902x_interrupt() deliver HPD notifications
out of order?

Both paths release sii902x->mutex before calling sii902x_hpd_report() with
their local hpd snapshot, and drm_bridge_connector_handle_hpd() directly
overwrites connector->status with the passed status:

CPU0 (hpd_work)                   CPU1 (sii902x_interrupt)
lock(&sii902x->mutex)
sii902x->hpd_status =3D connected
unlock(&sii902x->mutex)
                                  lock(&sii902x->mutex)
                                  sii902x->hpd_status =3D disconnected
                                  unlock(&sii902x->mutex)
                                  drm_bridge_hpd_notify(disconnected)
drm_bridge_hpd_notify(connected)
  <-- overwrites connector->status with stale connected state

This leaves DRM believing a monitor is connected while both the hardware
and sii902x->hpd_status are disconnected.

[ ... ]

> @@ -1601,6 +1669,7 @@ static void sii902x_remove(struct i2c_client *clien=
t)
>  {
>  	struct sii902x *sii902x =3D i2c_get_clientdata(client);
> =20
> +	cancel_work_sync(&sii902x->hpd_work);
>  	drm_bridge_remove(&sii902x->bridge);
>  	i2c_mux_del_adapters(sii902x->i2cmux);

[Severity: Medium]
Can sii902x_bridge_hpd_enable() re-queue hpd_work after cancel_work_sync()
in sii902x_remove()?

Because sii902x_add_drm_link() uses DL_FLAG_STATELESS, unbinding the
sii902x device does not unbind the attached DRM consumer, so
sii902x_bridge_hpd_enable() can still run after cancel_work_sync():

CPU0                              CPU1
sii902x_remove()
  cancel_work_sync(&hpd_work)
                                  sii902x_bridge_hpd_enable()
                                    schedule_work(&hpd_work)
  drm_bridge_remove(&bridge)
    mutex_destroy(&hpd_mutex)
  /* devres frees regmap */
                                  sii902x_hpd_work()
                                    regmap_read(...)  <-- use-after-free

Calling disable_work_sync(&sii902x->hpd_work) after drm_bridge_remove()
would prevent hpd_work from being re-scheduled during teardown.

[ ... ]

> @@ -1656,6 +1727,10 @@ static int sii902x_resume(struct device *dev)
>  	if (sii902x->i2c->irq > 0)
>  		enable_irq(sii902x->i2c->irq);
> =20
> +	/* The bridge connector checks the status from hpd_enable instead */
> +	if (sii902x->connector.dev)
> +		schedule_work(&sii902x->hpd_work);
> +
>  	return ret;
>  }

[Severity: Medium]
Is it safe for sii902x_resume() to unconditionally schedule hpd_work
before the consumer DRM device has resumed?

Because sii902x_add_drm_link() makes sii902x a PM supplier of drm->dev,
sii902x_resume() runs before the display controller resumes, and
schedule_work() uses the non-freezable system_percpu_wq.

On legacy-connector hosts such as stm, where drv_suspend() disables clocks
via pm_runtime_force_suspend() without suspending DRM clients, hpd_work
can trigger an fbdev modeset on unclocked LTDC hardware and race with
drm_atomic_helper_resume().

In addition, jumping to out: when sii902x_enable_tpi() fails still
schedules hpd_work and reads SII902X_INT_STATUS while the chip is not in
TPI mode.

When no IRQ is wired (i2c->irq <=3D 0), sii902x_resume() also schedules
hpd_work despite connector.polled being DRM_CONNECTOR_POLL_CONNECT, which
mutates hpd_status and spuriously calls drm_helper_hpd_irq_event().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071555.3538=
537-1-sen@ti.com?part=3D9
