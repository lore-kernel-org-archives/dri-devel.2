Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F1D606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCnzE8Zd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAC2410E027;
	Tue, 22 Dec 2026 06:06:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6010910E027
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:06:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 24FE04169B;
 Tue, 22 Dec 2026 06:06:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40E91F000D9;
 Tue, 22 Dec 2026 06:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797919568;
 bh=oZG+MuRzgnWXqO+LiAVhVSwhDNECRIdvDqTM40ZVt3Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nCnzE8Zd1gZ7wnItApxvy7/vNxFvtxV0ZTnESw/Clt0N8ad3izLf6Wwncj0rT6UPV
 lfGwa0f7+muLZjABKQTlpS0TerNvL8zVpRS4ib1vuosQQELfmr9/uwwd54qyh7ReVA
 TPBo22BhKvuipjnsuVL6TvVWfakDMS+5QL8lR1JBrrsZpGism4IenPP6ozqtBSwp/K
 2r/z25YufRY+NK9SHq4tdKwK4gfv/DBBZ2qhJL29CbcITYc+GtOgiYMre4J4kI6KsE
 TTzKgy++1X8Uss6N1iI0JQTEi2QA8bZtxjDnfjWdc2ezoDgv+ZURnQgYBmo6UE1qJE
 TkWUP8lF6x+Vg==
Message-ID: <sashiko-outbox-283825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] drm/bridge: Add ITE IT61620 MIPI DSI to HDMI
 bridge driver
To: "Pet Weng" <pet.weng@ite.com.tw>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-it61620-0714-v11-2-99bf1cb8d366@ite.com.tw>
References: <20261222-it61620-0714-v11-0-99bf1cb8d366@ite.com.tw>
 <20261222-it61620-0714-v11-2-99bf1cb8d366@ite.com.tw>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:06:07 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 32 potential
issues to consider:
- [High] drm/bridge: it61620 ignores regmap/DDC read errors using
  uninitialized data
- [High] drm/bridge: it61620 dangling drm and connector pointers cause
  UAF
- [High] drm/bridge: it61620 level-low IRQ storms during PM
  suspend/resume
- [Medium] drm/bridge: it61620 non-functional with CONFIG_PM=3Dn and
  missing pm_ptr()
- [Medium] drm/bridge: it61620 leaves HDCP ENABLED on CRTC detach
- [Medium] drm/bridge: it61620_hdcp_atomic_check() sets
  connectors_changed too late
- [Medium] drm/bridge: it61620 HDCP revocation check fails open on
  negative errors
- [Medium] drm/bridge: it61620 atomic enable/disable corrupt state when
  unpowered
- [Medium] drm/bridge: it61620 HDCP worker ignores stop state and
  corrupts hdcp_cp
- [Medium] drm/bridge: it61620_poweron() unwind skips reset assert and
  rail sequence
- [Medium] drm/bridge: it61620_remove() leaks enabled regulators and
  misbalances IRQ
- [Medium] drm/bridge: it61620_parse_dt() holds unrefcounted next_bridge
  pointer
- [Medium] drm/bridge: it61620_bridge_hpd_notify() can underflow or leak
  runtime PM
- [Medium] drm/bridge: HPD teardown races with hpd_work() and
  powered-off I2C reads
- [Medium] drm/bridge: unlocked connector_status race in
  it61620_bridge_hpd_notify()
- [Medium] drm/bridge: missing locking between modeset, IRQ,
  hdcp_work(), and poweroff
- [Medium] drm/bridge: unlocked hdcp_cp race and uncancelled
  it61620_hdcp_cp_work()
- [Medium] drm/bridge: unlocked audio/modeset race on TX registers and
  audio state
- [Medium] drm/bridge: it61620_remove() cancels work before devres
  bridge removal (UAF)
- [Medium] drm/bridge: it61620 queues 5s HDCP DDC poll loop on
  deprecated system_wq
- [Medium] drm/bridge: it61620_stop_hdcp_work() stalls IRQF_ONESHOT IRQ
  and modesets
- [Medium] drm/bridge: it61620 uses regmap_update_bits() on W1C register
  TX_REG_INT1
- [Medium] drm/bridge: it61620 uses incrementing regmap_bulk_read() on
  DDC FIFO register
- [Medium] drm/bridge: it61620 loses HDMI audio config on suspend/reset
  or off-prepare
- [Medium] drm/bridge: it61620: unchecked of_device_get_match_data() in
  it61620_probe()
- [Low] drm/bridge: it61620_probe() omits supported_hdmi_ver and
  max_tmds_char_rate
- [Low] drm/bridge: DRM_ITE_IT61620 improperly selects user-visible
  display connector
- [Low] drm/bridge: it61620_probe() omits
  DRM_BRIDGE_OP_HDMI_SPD_INFOFRAME
- [Low] drm/bridge: uninitialized audsrc in
  it61620_audio_update_hw_params()
- [Low] drm/bridge: it61620_load_mipi_pars_from_port() lacks DT array
  validation
- [Low] drm/bridge: it61620_driver assigns .pm without pm_ptr()
- [Low] drm/bridge: it61620_i2c_ids uses positional initializer
--

commit f877b2caadc5dfc252630207cc6b9783baa860da
Author: Pet Weng <pet.weng@ite.com.tw>

drm/bridge: Add ITE IT61620 MIPI DSI to HDMI bridge driver

This commit adds the DRM bridge driver for the ITE IT61620 MIPI DSI to
HDMI bridge chip, including I2C/regmap control, HDMI output and audio
support, HPD handling, HDCP 1.4 authentication, Kconfig/Makefile wiring,
and a MAINTAINERS entry.

> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kcon=
fig
> index a02be3d8f3858..2a2a0056ffaf6 100644
> --- a/drivers/gpu/drm/bridge/Kconfig
> +++ b/drivers/gpu/drm/bridge/Kconfig
> @@ -117,6 +117,25 @@ config DRM_ITE_IT6263
>  	help
>  	  ITE IT6263 LVDS to HDMI bridge chip driver.
> =20
> +config DRM_ITE_IT61620
> +	tristate "ITE IT61620 DSI/HDMI bridge"
> +	depends on OF

[Severity: Medium]
Does this driver work when CONFIG_PM is disabled?

it61620_probe() leaves gpiod_reset asserted, regulators disabled, and the
IRQ masked with IRQF_NO_AUTOEN, relying exclusively on runtime PM resume
(it61620_pm_bridge_resume() -> it61620_poweron()) to power up the chip.
With CONFIG_PM=3Dn, runtime PM helpers compile to stubs so it61620->powered
stays false, EDID reads fail with -ENODEV, and display and audio output
never work.

Either depend on PM in Kconfig or explicitly power on the device during
probe when CONFIG_PM is disabled.

> +	select DRM_DISPLAY_CONNECTOR

[Severity: Low]
DRM_DISPLAY_CONNECTOR is a user-visible tristate platform driver with its
own prompt and OF dependency, and ite-it61620.c has no build-time
dependency on it.  Per kconfig-language.rst, select should only be used
for non-visible symbols; should this be removed or changed to imply?

> diff --git a/drivers/gpu/drm/bridge/ite-it61620.c b/drivers/gpu/drm/bridg=
e/ite-it61620.c
> new file mode 100644
> index 0000000000000..b53ae04af78b5
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/ite-it61620.c

[ ... ]

> +static int it61620_hdmi_get_ddc_fifo(struct it61620 *it61620, u8 *buf,
> +				     size_t len)
> +{
> +	int err;
> +	struct device *dev =3D it61620->dev;
> +
> +	if (!it61620->powered)
> +		return -ENODEV;
> +
> +	err =3D regmap_bulk_read(it61620->tx_regmap, TX_REG_DDC_FIFO, buf, len);

[Severity: Medium]
Can regmap_bulk_read() corrupt EDID and HDCP KSV reads on TX_REG_DDC_FIFO?

TX_REG_DDC_FIFO is a fixed-address FIFO port, but regmap_bulk_read()
assumes auto-incrementing register addresses.  When the I2C adapter
enforces a max_read_len quirk smaller than the 16- or 32-byte burst (or
falls back to SMBus byte reads), regmap splits the transfer and advances
the register address past 0x1A8 into unrelated TX registers.  Using
regmap_noinc_read() with a rd_noinc_table (or single-byte regmap_read()
calls) avoids reading past the FIFO register.

[ ... ]

> +	if (drm_hdcp_check_ksvs_revoked(drm, input, down_stream_count) > 0)
> +		return 0;

[Severity: Medium]
Does checking "> 0" here (and in it61620_hdmi_start_hdcp()) allow HDCP
authentication to fail open on SRM errors?

drm_hdcp_check_ksvs_revoked() returns negative errno values such as
-EINVAL or -ENOMEM when SRM loading or parsing fails.  Testing for
non-zero instead of "> 0" ensures authentication aborts on SRM errors.

[ ... ]

> +static void it61620_hdcp_cp_work(struct work_struct *work)
> +{
> +	struct it61620 *it61620 =3D container_of(work, struct it61620, hdcp_cp_=
work);
> +	struct drm_device *drm =3D it61620->drm;
> +	struct drm_connector *connector =3D it61620->connector;
> +
> +	if (!drm || !connector)
> +		return;
> +
> +	drm_modeset_lock(&drm->mode_config.connection_mutex, NULL);
> +	if (it61620->hdcp_cp !=3D DRM_MODE_CONTENT_PROTECTION_UNDESIRED)
> +		drm_hdcp_update_content_protection(connector, it61620->hdcp_cp);
> +	drm_modeset_unlock(&drm->mode_config.connection_mutex);
> +}

[Severity: Medium]
Can unlocked access to it61620->hdcp_cp and uncancelled hdcp_cp_work
clobber connector->state->content_protection or violate
drm_hdcp_update_content_protection()'s contract?

CPU0 (atomic commit disable)            CPU1 (kworker)
DRM swaps conn_state->cp =3D UNDESIRED
unlock(connection_mutex)
it61620_bridge_atomic_disable()
  msleep(45)                            it61620_hdcp_cp_work()
                                          lock(connection_mutex)
                                          reads stale hdcp_cp =3D=3D ENABLED
                                          drm_hdcp_update_content_protectio=
n(
                                            connector, ENABLED) <-- clobbers
                                          unlock(connection_mutex)
  it61620->hdcp_cp =3D UNDESIRED

In addition, it61620_hdcp_cp_work() reads it61620->hdcp_cp twice without a
lock: if atomic_disable() writes UNDESIRED between the check and the call,
drm_hdcp_update_content_protection() is called with UNDESIRED, which
violates its documented contract and emits a spurious uevent.
it61620_stop_hdcp_work() also never cancels hdcp_cp_work, and
it61620->connector is read here without synchronization.

[ ... ]

> +	/*
> +	 * HDCP start requires 100ms for the first part of the authentication
> +	 * protocol,20ms is used to wait for 61620 HW completion.
> +	 */
> +	if (wait_event_timeout(it61620->wq, !it61620->hpd, msecs_to_jiffies(120=
)))
> +		return false;
> +
> +	regmap_read(it61620->tx_regmap, TX_REG_HDCP_AUTH_CS, &auth_cs);
> +	auth_cs &=3D M_AUTH_CH;
> +	if (auth_cs =3D=3D CS_KSVLIST_CHK) {
> +		it61620_hdmi_hdcp_wait_ksv_list(it61620);
> +		usleep_range(1000, 2000);
> +		regmap_read(it61620->tx_regmap, TX_REG_HDCP_AUTH_CS, &auth_cs);
> +		auth_cs &=3D M_AUTH_CH;
> +	}
> +
> +	if (auth_cs =3D=3D CS_AUTH_DONE) {
> +		it61620_hdmi_enable_avmute(it61620, false);
> +		regmap_update_bits(it61620->tx_regmap, TX_REG_INT1, B_INT_AUTH_F,
> +				   B_INT_AUTH_F);
> +		regmap_update_bits(it61620->tx_regmap, TX_REG_INT_MASK1, B_INT_AUTH_F,
> +				   B_INT_AUTH_F);
> +		drm_dbg(drm, "auth done");
> +		it61620_update_content_protection(it61620,
> +						  DRM_MODE_CONTENT_PROTECTION_ENABLED);
> +		return true;
> +	}

[Severity: Medium]
Can an in-flight it61620_hdcp_work() unmute AV and corrupt it61620->hdcp_cp
while it61620_bridge_atomic_disable() is stopping HDCP?

When atomic_disable() runs with the HDMI cable still plugged in,
it61620->hpd remains true, so wait_event_timeout() does not return early.
After the 120 ms timeout (and similarly after readx_poll_timeout() in
it61620_hdmi_hdcp_wait_ksv_list()), the code never checks
it61620->hdcp_state !=3D CP_GOING.  If auth_cs reaches CS_AUTH_DONE, it
clears AVMUTE and overwrites it61620->hdcp_cp from UNDESIRED back to
ENABLED; it61620_hdmi_reset_hdcp() then sees ENABLED, pushes DESIRED, and
schedules hdcp_cp_work to flip the connector property back to DESIRED.

[Severity: Medium]
Is regmap_update_bits() safe on the write-1-to-clear register TX_REG_INT1?

_regmap_update_bits() skips the write when the register already has the
target bit set, so a previously latched B_INT_AUTH_F will not be cleared
and will fire a spurious auth-fail IRQ as soon as TX_REG_INT_MASK1 unmasks
it.  Conversely, when B_INT_AUTH_F is 0, writing back the read value
clears unrelated pending W1C bits such as B_HPD_CHG or B_RXSEN_CHANGE.
This should use regmap_write(it61620->tx_regmap, TX_REG_INT1,
B_INT_AUTH_F), matching it61620_poweron().

[ ... ]

> +static void it61620_start_hdcp_work(struct it61620 *it61620)
> +{
> +	if (it61620->hdcp_cp =3D=3D DRM_MODE_CONTENT_PROTECTION_UNDESIRED)
> +		return;
> +
> +	it61620->hdcp_state =3D CP_GOING;
> +	queue_delayed_work(system_wq, &it61620->hdcp_work,
> +			   msecs_to_jiffies(2400));
> +}

[Severity: Medium]
Should it61620->hdcp_work be queued on system_long_wq or a dedicated
workqueue instead of system_wq?

it61620_hdcp_work() can block for over 5 seconds in
it61620_hdmi_hdcp_wait_ksv_list() while polling DDC every 2 ms under
ddc_lock.  system_wq (deprecated alias for system_percpu_wq) is documented
for short-running work only, so long polls stall any caller flushing it
and continuously contend with EDID reads on the I2C bus and ddc_lock.

> +static void it61620_stop_hdcp_work(struct it61620 *it61620)
> +{
> +	it61620->hdcp_state =3D CP_NONE;
> +	cancel_delayed_work_sync(&it61620->hdcp_work);
> +	it61620_hdmi_disable_hdcp(it61620);
> +}

[Severity: Medium]
Can it61620_stop_hdcp_work() stall the IRQF_ONESHOT threaded IRQ handler
and DRM atomic modesets for hundreds of milliseconds to seconds?

it61620_stop_hdcp_work() is called from it61620_hdmi_irq_hpd(),
it61620_hdmi_irq_rxsen_chg(), and it61620_bridge_atomic_disable(), but it
does not wake it61620->wq and wait_event_timeout() in
it61620_hdmi_enable_hdcp() only checks !it61620->hpd.  On an RXSEN drop or
atomic_disable() while HPD stays high, cancel_delayed_work_sync() blocks
for the full 120 ms wait (and any KSV-list / V-prime DDC reads that do not
check hdcp_state), keeping the chip IRQ masked or holding DRM modeset
locks.

[ ... ]

> +static void it61620_hdmi_interrupt_handler(struct it61620 *it61620)
> +{
> +	unsigned int int_status1, int_status2, int_status3;
> +
> +	regmap_read(it61620->tx_regmap, TX_REG_INT1, &int_status1);
> +	regmap_read(it61620->tx_regmap, TX_REG_INT2, &int_status2);
> +	regmap_read(it61620->tx_regmap, TX_REG_INT3, &int_status3);
> +
> +	regmap_write(it61620->tx_regmap, TX_REG_INT1, int_status1);
> +	regmap_write(it61620->tx_regmap, TX_REG_INT2, int_status2);
> +	regmap_write(it61620->tx_regmap, TX_REG_INT3, int_status3);

[Severity: High]
Can failed regmap or DDC reads cause the driver to consume uninitialized
stack data here and across the IRQ, probe, DDC, and HDCP paths?

regmap_read() and regmap_bulk_read() leave their output variables
untouched when an I2C transfer fails.  Here, uninitialized int_status1..3
are written back to W1C IRQ status registers and used to dispatch IRQ
handlers.  The same unchecked read pattern appears in
it61620_mipi_irq_handler(), it61620_enable_devices() (device_id[5]),
it61620_hdmi_read_ddc_status() and it61620_hdmi_hdcp_read_bcaps() (where
garbage can prematurely satisfy readx_poll_timeout()), and the HDCP
helpers (bstatus, bksv, auth_cs, bv, and stale sha1_input bytes on DDC
failure), where stack garbage can even match CS_AUTH_DONE and falsely
report DRM_MODE_CONTENT_PROTECTION_ENABLED.

[ ... ]

> +static void it61620_check_audio(struct it61620 *it61620)
> +{
> +	u32 clock;
> +
> +	if (!it61620->audio_prepared)
> +		return;
> +
> +	/*
> +	 * Full-packet mode for 2-channel 176.4/192 kHz when the TMDS clock
> +	 * is below 55 MHz, or between 66 and 74 MHz.
> +	 */
> +	clock =3D it61620->tmds_char_rate / 1000;
> +	if ((clock < 55000 || (clock > 66000 && clock < 74000)) &&
> +	    it61620->audio_channels =3D=3D 2 &&
> +	    (it61620->audio_sample_rate =3D=3D 176400 ||
> +	     it61620->audio_sample_rate =3D=3D 192000))
> +		regmap_update_bits(it61620->tx_regmap,
> +				   TX_REG_AUD_FULLPKT, 0x01, 0x01);
> +	else
> +		regmap_update_bits(it61620->tx_regmap,
> +				   TX_REG_AUD_FULLPKT, 0x01, 0x00);
> +
> +	it61620_hdmi_audio_set_ncts(it61620, it61620->audio_sample_rate);
> +}

[Severity: Medium]
Is there any lock serializing HDMI audio callbacks against modeset
enable/disable?

ALSA hdmi-codec invokes hdmi_audio_startup(), prepare(), and shutdown()
without holding DRM modeset locks:

CPU0 (DRM modeset)                      CPU1 (ALSA hdmi-codec)
it61620_bridge_atomic_enable()          it61620_bridge_hdmi_audio_prepare()
  it61620->tmds_char_rate =3D rate          it61620_audio_update_hw_params()
  it61620_hdmi_config_output()              programs TX_REG_AUD_*
    it61620_hdmi_reset()  <-- resets audio mid-configuration

Concurrent execution can reset the audio block mid-prepare, leave audio
muted, or compute N/CTS with a stale tmds_char_rate while atomic_enable()
misses audio_prepared, resulting in silent or broken HDMI audio.

[ ... ]

> +	err =3D it61620_reset_init(it61620);
> +	if (err < 0)
> +		goto disable_ovdd33;
> +
> +	it61620->powered =3D true;
> +	it61620->hpd =3D it61620_hdmi_get_hpd_status(it61620);
> +	if (it61620->it61620_i2c->irq) {
> +		/*
> +		 * HPD_CHG may latch during reset/init while the IRQ is still
> +		 * masked (IRQF_NO_AUTOEN). The pin level is already sampled
> +		 * above; W1C the status bit so INT# can release before unmask.
> +		 */
> +		regmap_write(it61620->tx_regmap, TX_REG_INT1, B_HPD_CHG);
> +		enable_irq(it61620->it61620_i2c->irq);
> +		drm_dbg(drm, "enable irq %d\n",
> +			it61620->it61620_i2c->irq);
> +	}
> +	drm_dbg(drm, "it61620 poweron end\n");
> +	return 0;
> +
> +disable_ovdd33:
> +	regulator_disable(it61620->ovdd33);
> +disable_ovdd1833:
> +	regulator_disable(it61620->ovdd1833);
> +disable_ivdd:
> +	regulator_disable(it61620->ivdd);
> +poweron_exit:
> +	return err;

[Severity: Medium]
When it61620_reset_init() fails, does this error path violate the chip's
power-down sequence?

it61620_hw_reset() already deasserted gpiod_reset to 0, so jumping to
disable_ovdd33 leaves reset deasserted while powering down the rails
(risking ESD diode back-powering), and disables ovdd1833 before ivdd
without the 2-3 ms delay that it61620_poweroff() enforces.

[ ... ]

> +static irqreturn_t it61620_int_threaded_handler(int unused, void *data)
> +{
> +	struct it61620 *it61620 =3D data;
> +	struct device *dev =3D it61620->dev;
> +
> +	/* Only handle IRQ if already active; never resume from IRQ. */
> +	if (pm_runtime_get_if_active(dev) <=3D 0)
> +		return IRQ_NONE;

[Severity: High]
Can returning IRQ_NONE here trigger a level-low SCHED_FIFO interrupt storm
during runtime or system suspend/resume?

client->irq is configured as IRQF_TRIGGER_LOW | IRQF_ONESHOT, so
irq_finalize_oneshot() unmasks the line even when the handler returns
IRQ_NONE.  During runtime resume, rpm_resume() leaves runtime_status at
RPM_RESUMING until it61620_pm_bridge_resume() returns, and during system
suspend/resume pm_runtime_force_suspend()/resume() keeps runtime PM
disabled while the callbacks run:

CPU0 (SCHED_NORMAL)                     IRQ thread (SCHED_FIFO)
rpm_resume()
  status =3D RPM_RESUMING
  it61620_poweron()
    enable_irq(irq)
    (INT# asserted low)                 it61620_int_threaded_handler()
                                          pm_runtime_get_if_active() =3D=3D=
 0
                                          return IRQ_NONE
                                        irq_finalize_oneshot() -> unmask
                                        re-fires immediately <-- storm

The same window exists in rpm_suspend() (status =3D RPM_SUSPENDING before
disable_irq()) and pm_runtime_force_suspend()/resume().  Because the
threaded IRQ runs at SCHED_FIFO priority, it can starve the PM transition
thread or trip the spurious-IRQ detector and permanently disable the IRQ.

[ ... ]

> +	switch (hparms->channels) {
> +	case 1:
> +	case 2:
> +		audsrc =3D 0x01;
> +		break;
> +	case 3:
> +	case 4:
> +		audsrc =3D 0x03;
> +		break;
> +	case 5:
> +	case 6:
> +		audsrc =3D 0x07;
> +		break;
> +	case 7:
> +	case 8:
> +		audsrc =3D 0x0f;
> +		break;
> +	}
> +
> +	regmap_write(it61620->tx_regmap, TX_REG_EN_AUDIO, audsrc);

[Severity: Low]
Is audsrc left uninitialized on the missing default branch of this switch?

Although current hdmi-codec callers constrain channels to 2..8, the
compiler sees an uninitialized fall-through into regmap_write(), which
triggers Clang -Wsometimes-uninitialized (breaking CONFIG_WERROR=3Dy
builds).  Validating hparms->channels with a default: return -EINVAL;
alongside the earlier parameter checks avoids the warning and prevents
mutating driver state before validation.

[ ... ]

> +	of_property_read_u32_array(endpoint, "data-lanes", data_lanes,
> +				   dsi_lanes);
> +	/*
> +	 * 1-based DSI data lanes. Normal order is <1 2 3 4>. Only a full
> +	 * reversal is recognized, for example <4 3 2 1>.
> +	 */
> +	if (dsi_lanes > 1 && data_lanes[0] =3D=3D (u32)dsi_lanes)
> +		mipicfg->lane_swap =3D true;
> +
> +	of_property_read_u32_array(endpoint, "lane-polarities",
> +				   lane_polarities, dsi_lanes + 1);
> +	/* applies Dp/Dn swap globally; mixing polarities across lanes is inval=
id */
> +	if (lane_polarities[0] !=3D 0)
> +		mipicfg->pn_swap =3D true;

[Severity: Low]
Should it61620_load_mipi_pars_from_port() check the return values of
of_property_read_u32_array() and validate all elements of data-lanes and
lane-polarities?

Because return values are ignored and only index 0 is inspected, a
wrong-length lane-polarities property silently leaves pn_swap false,
mixed per-lane polarities (e.g. <0 1 1 1 1>) are accepted instead of
failing with -EINVAL, and invalid data-lanes permutations are not
rejected.

[ ... ]

> +	it61620->next_bridge =3D devm_drm_of_get_bridge(dev, np, 1, -1);
> +	if (IS_ERR(it61620->next_bridge))
> +		return dev_err_probe(dev, PTR_ERR(it61620->next_bridge),
> +				     "failed to get next bridge\n");

[Severity: Medium]
Can storing the pointer from devm_drm_of_get_bridge() cause a
use-after-free if the downstream bridge is removed before attachment?

devm_drm_of_get_bridge() is deprecated and uses of_drm_find_bridge(),
which drops the bridge reference before returning.  Using
of_drm_get_bridge_by_endpoint() and storing the refcounted pointer in
it61620->bridge.next_bridge keeps the downstream bridge alive until this
bridge is destroyed.

[ ... ]

> +static int it61620_bridge_attach(struct drm_bridge *bridge,
> +				 struct drm_encoder *encoder,
> +				 enum drm_bridge_attach_flags flags)
> +{
> +	struct it61620 *it61620 =3D bridge_to_it61620(bridge);
> +	struct drm_device *drm =3D bridge->dev;
> +
> +	it61620->drm =3D drm;
> +
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)) {
> +		drm_dbg(drm,
> +			"DRM_BRIDGE_ATTACH_NO_CONNECTOR must be supplied");
> +		return -EINVAL;
> +	}
> +
> +	return drm_bridge_attach(bridge->encoder, it61620->next_bridge,
> +				 bridge, DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}

[Severity: High]
Can it61620->drm and it61620->connector become dangling pointers and cause
a use-after-free?

it61620->drm is assigned before the flag check and downstream
drm_bridge_attach() call, and is never cleared on failure (such as
-EPROBE_DEFER).  Moreover, it61620_bridge_funcs has no .detach callback to
cancel hdcp_cp_work/hdcp_work/hpd_work or clear it61620->drm and
it61620->connector when the display controller unbinds.  Because
drm_dbg(it61620->drm, ...) unconditionally dereferences drm->dev even when
debug logging is off, any later power transition, HPD event, or queued
it61620_hdcp_cp_work() will use freed drm_device or drm_connector memory.

[ ... ]

> +static void it61620_bridge_hpd_disable(struct drm_bridge *bridge)
> +{
> +	struct it61620 *it61620 =3D bridge_to_it61620(bridge);
> +
> +	cancel_delayed_work(&it61620->hpd_work);
> +	pm_runtime_put_autosuspend(it61620->dev);
> +}

[Severity: Medium]
Can it61620_hpd_work() still run after it61620_bridge_hpd_disable()
returns and read I2C registers from a powered-off chip?

CPU0 (hpd_disable / autosuspend)        CPU1 (kworker)
it61620_bridge_hpd_disable()
  cancel_delayed_work(&hpd_work)        it61620_hpd_work()
  pm_runtime_put_autosuspend()            if (!it61620->powered)  // false
...
it61620_poweroff()
  asserts reset, disables regulators
                                          it61620_hdmi_get_hpd_status()
                                            regmap_read()  <-- chip off

Using cancel_delayed_work_sync() is safe here (drm_bridge_hpd_disable()
does not hold bridge->hpd_mutex), and it61620_hpd_work() should take
pm_runtime_get_if_active() instead of an unlocked check on
it61620->powered.  Also, it61620_hdmi_irq_hpd() unconditionally re-arms
hpd_work whenever it61620_own_hpd() is true, even after hpd_disable() has
returned.

> +static void it61620_bridge_hpd_notify(struct drm_bridge *bridge,
> +				      struct drm_connector *connector,
> +				      enum drm_connector_status status)
> +{
> +	struct it61620 *it61620 =3D bridge_to_it61620(bridge);
> +	struct drm_device *drm =3D it61620->drm;
> +	struct device *dev =3D it61620->dev;
> +	int hpd, ret;
> +
> +	hpd =3D (status =3D=3D connector_status_connected) ? 1 : 0;
> +
> +	if (it61620->connector_status =3D=3D status) {
> +		drm_dbg(drm, "GPIO hpd status NO change %d", hpd);
> +		return;
> +	}
> +
> +	drm_dbg(drm, "GPIO hpd status change %d->%d",
> +		!hpd, hpd);
> +
> +	it61620->connector_status =3D status;
> +	if (it61620_own_hpd(it61620))
> +		return;
> +
> +	if (hpd) {
> +		drm_dbg(drm, "HPD_GPIO get to wake up");
> +		ret =3D pm_runtime_get_sync(dev);
> +		if (ret < 0)
> +			dev_err(dev,
> +				"pm_runtime_get_sync error %d", ret);
> +	} else {
> +		drm_dbg(drm, "HPD_GPIO put to sleep");
> +		pm_runtime_put_autosuspend(dev);
> +	}
> +}

[Severity: Medium]
Can it61620_bridge_hpd_notify() underflow or leak the runtime PM usage
count in external-HPD mode (!it61620_own_hpd())?

connector_status is a three-state enum, while runtime PM get/put is gated
on the two-state boolean hpd.  If a downstream bridge reports
connector_status_unknown (for example disconnected -> unknown, or
connected -> unknown -> disconnected), the equality check passes with
hpd =3D=3D 0 and calls pm_runtime_put_autosuspend() without a matching get,
underflowing usage_count.  Conversely, if the bridge is detached or
removed while connected, the persistent pm_runtime_get_sync() reference is
never dropped.

[Severity: Medium]
Can concurrent calls to it61620_bridge_hpd_notify() race on
it61620->connector_status and double-get or double-put runtime PM?

drm_bridge_connector_handle_hpd() calls hpd_notify() after dropping
dev->mode_config.mutex, while drm_bridge_connector_detect_ctx() calls it
without bridge_hpd->hpd_mutex:

CPU0 (handle_hpd)                       CPU1 (detect_ctx)
it61620_bridge_hpd_notify(connected)    it61620_bridge_hpd_notify(connected)
  connector_status !=3D connected           connector_status !=3D connected
  connector_status =3D connected            connector_status =3D connected
  pm_runtime_get_sync()                   pm_runtime_get_sync() <-- leaked

Racing on a disconnect transition similarly double-calls
pm_runtime_put_autosuspend(), underflowing the usage count, and in
own-HPD mode it61620_hpd_work() reads connector_status without a lock
while detect_ctx() writes it.

[ ... ]

> +	if (!crtc_state->enable)
> +		return 0;
> +
> +	crtc_state->connectors_changed =3D true;
> +
> +	return drm_atomic_add_affected_planes(state, crtc_state->crtc);

[Severity: Medium]
Is setting crtc_state->connectors_changed =3D true inside bridge
atomic_check() too late in the drm_atomic_helper_check_modeset() pipeline?

drm_atomic_bridge_chain_check() runs inside mode_fixup(), after
drm_atomic_helper_check_modeset() has already skipped adding affected
connectors, clone validation, mode_valid(), and copying mode into
adjusted_mode.  On a Content Protection property-only commit, upstream
encoder and CRTC mode_fixup() callbacks then run on the stale
previously-adjusted mode instead of a fresh copy of mode, and non-modeset
commits fail with -EINVAL.

[ ... ]

> +	it61620_mipi_set_d2v_video_timing(it61620, mode);
> +	it61620_hdmi_config_output(it61620, connector, state);
> +}
> +
> +static void it61620_bridge_atomic_disable(struct drm_bridge *bridge,
> +					  struct drm_atomic_commit *state)
> +{
> +	struct it61620 *it61620 =3D bridge_to_it61620(bridge);
> +
> +	if (!it61620->powered)
> +		return;
> +
> +	it61620_hdmi_enable_avmute(it61620, true);
> +	/* wait at least one frame for AVMute to take effect*/
> +	msleep(45);
> +	it61620->hdcp_cp =3D DRM_MODE_CONTENT_PROTECTION_UNDESIRED;
> +	it61620_stop_hdcp_work(it61620);
> +	it61620_hdmi_disable_afe(it61620);
> +	it61620_hdmi_powerdown(it61620);
> +	it61620->video_state =3D it61620_VIDEO_OFF;
> +}

[Severity: Medium]
Can a runtime resume failure in atomic_pre_enable() or an early poweroff
leave video_state and hdcp_cp corrupted across atomic_enable() and
atomic_disable()?

it61620_bridge_atomic_enable() never checks it61620->powered, so if
pm_runtime_get_sync() failed in pre_enable(), it still writes registers to
the chip in reset and sets video_state =3D it61620_VIDEO_ON.  Then
it61620_bridge_atomic_disable() returns early on !it61620->powered without
clearing video_state, resetting hdcp_cp, or stopping hdcp_work, allowing
later HPD/RXSEN IRQs to fire AFE and start HDCP on a disabled display.

[Severity: Medium]
What serializes atomic_enable() and atomic_disable() against the threaded
IRQ handler, it61620_hdcp_work(), and it61620_poweroff()?

In it61620_bridge_atomic_disable(), video_state remains it61620_VIDEO_ON
across msleep(45), it61620_stop_hdcp_work(), and it61620_hdmi_powerdown():

CPU0 (atomic_disable)                   CPU1 (threaded IRQ)
msleep(45)
it61620_stop_hdcp_work()
it61620_hdmi_powerdown()                it61620_hdmi_irq_hpd()
                                          sees video_state =3D=3D VIDEO_ON
                                          it61620_hdmi_fire_afe() <-- re-en=
ables
                                          it61620_start_hdcp_work()
video_state =3D VIDEO_OFF

Likewise, a B_INT_AUTH_F IRQ before hdcp_state =3D CP_NONE can re-queue
hdcp_work, and it61620_hdcp_work() holds no runtime PM reference while
it61620_poweroff() neither cancels hdcp_work nor wakes it61620->wq, so
hdcp_work can issue I2C writes to a powered-off chip and re-queue itself
every 2.4 seconds indefinitely.

[Severity: Medium]
Does clearing it61620->hdcp_cp to UNDESIRED before calling
it61620_stop_hdcp_work() violate the DRM Content Protection UAPI contract
when a connector is detached from its CRTC?

When userspace commits CRTC_ID=3D0 while Content Protection is ENABLED,
mode_fixup() skips bridge atomic_check() because new_conn_state->crtc is
NULL, so new_conn_state->content_protection stays ENABLED.  Because
atomic_disable() overwrites it61620->hdcp_cp to UNDESIRED first, the check
in it61620_hdmi_reset_hdcp() for hdcp_cp =3D=3D ENABLED is always false,
turning off HDCP encryption while leaving the connector property stuck at
ENABLED with no uevent.

[ ... ]

> +static int it61620_bridge_hdmi_audio_prepare(struct drm_bridge *bridge,
> +					     struct drm_connector *connector,
> +					     struct hdmi_codec_daifmt *fmt,
> +					     struct hdmi_codec_params *hparms)
> +{
> +	struct it61620 *it61620 =3D bridge_to_it61620(bridge);
> +	struct device *dev =3D it61620->dev;
> +	int ret;
> +
> +	/* Chip is off: do not write registers or resume. */
> +	if (pm_runtime_get_if_active(dev) <=3D 0)
> +		return 0;

[Severity: Medium]
Does HDMI audio stay permanently silent after a display power cycle, mode
set, or audio prepare while runtime-suspended?

When audio_prepare() runs while the bridge is runtime-suspended, it
returns 0 without saving audio parameters, setting audio_prepared, or
updating the connector audio infoframe.  Even when prepared while active,
a subsequent blank/suspend cuts power (and it61620_hdmi_config_output()
calls it61620_hdmi_reset()), yet it61620_check_audio() only restores
TX_REG_AUD_FULLPKT and N/CTS, leaving TX_REG_AUD_FMT, FIFO, CTRL, STS,
EN_AUDIO, unmute, and audio reset release at their reset defaults.

[ ... ]

> +	it61620->dev =3D dev;
> +	it61620->chip_info =3D of_device_get_match_data(dev);

[Severity: Medium]
Can it61620->chip_info be NULL here and cause a NULL pointer dereference
in it61620_enable_devices()?

For an OF I2C node whose compatible string binds via the vendor-stripped
fallback in i2c_of_match_device_sysfs() (or i2c_match_id()), dev->of_node
is non-NULL so it61620_parse_dt() passes, but of_device_get_match_data()
returns NULL.  On first power-on, it61620_enable_devices() dereferences
it61620->chip_info->vid.  Populating .driver_data in it61620_i2c_ids,
using i2c_get_match_data(client), and checking for NULL prevents this.

[ ... ]

> +	it61620->bridge.ops =3D DRM_BRIDGE_OP_EDID | DRM_BRIDGE_OP_HDMI |
> +			      DRM_BRIDGE_OP_HDMI_AUDIO;
> +	if (!(it61620->next_bridge->ops & DRM_BRIDGE_OP_DETECT))
> +		it61620->bridge.ops |=3D DRM_BRIDGE_OP_DETECT;
> +	if (!(it61620->next_bridge->ops & DRM_BRIDGE_OP_HPD))
> +		it61620->bridge.ops |=3D DRM_BRIDGE_OP_HPD;
> +	it61620->bridge.type =3D DRM_MODE_CONNECTOR_HDMIA;
> +	it61620->bridge.support_hdcp =3D true;
> +	it61620->bridge.vendor =3D "ITE";
> +	it61620->bridge.product =3D "IT61620";

[Severity: Low]
Does omitting bridge.supported_hdmi_ver and bridge.max_tmds_char_rate
trigger an unconditional DRM_WARN in drm_bridge_add() on every probe?

drm_bridge_add() warns when DRM_BRIDGE_OP_HDMI is set with
supported_hdmi_ver =3D=3D HDMI_VERSION_UNKNOWN, and drmm_connector_hdmi_ini=
t()
leaves connector->hdmi.max_tmds_char_rate at 0.  Setting
supported_hdmi_ver =3D HDMI_VERSION_1_4 and max_tmds_char_rate =3D 297000000
satisfies the bridge contract and replaces the redundant
hdmi_tmds_char_rate_valid callback.

[Severity: Low]
Should bridge.ops also include DRM_BRIDGE_OP_HDMI_SPD_INFOFRAME?

it61620_bridge_funcs implements .hdmi_write_spd_infoframe and
.hdmi_clear_spd_infoframe and sets vendor/product, but
drm_bridge_connector_init() only wires SPD infoframe ops when
DRM_BRIDGE_OP_HDMI_SPD_INFOFRAME is advertised, leaving them unwired dead
code.

[ ... ]

> +static void it61620_remove(struct i2c_client *client)
> +{
> +	struct it61620 *it61620 =3D i2c_get_clientdata(client);
> +
> +	disable_irq(client->irq);
> +	cancel_delayed_work_sync(&it61620->hpd_work);
> +	cancel_delayed_work_sync(&it61620->hdcp_work);
> +	cancel_work_sync(&it61620->hdcp_cp_work);
> +	/*
> +	 * Runtime PM teardown, DSI detach and bridge removal are handled by
> +	 * devres, which runs after this callback. ddc_lock must stay valid
> +	 * until then, so do not destroy it here.
> +	 */
> +}

[Severity: Medium]
Does it61620_remove() leak enabled regulators and misbalance the IRQ
disable depth?

devm_pm_runtime_enable()'s teardown only disables runtime PM without
invoking it61620_pm_bridge_suspend() when usage_count > 0.  Unbinding
while active leaves ivdd, ovdd1833, and ovdd33 enabled when devres calls
_regulator_put(), triggering WARN_ON(regulator->enable_count) three times
and leaking their enable counts.  In addition, because client->irq uses
IRQF_NO_AUTOEN and is balanced by poweron/poweroff, calling disable_irq()
unconditionally double-disables it when already suspended and races with
autosuspend calling it61620_poweroff().

[Severity: Medium]
Can cancelling work items in it61620_remove() before devres removes the
DRM bridge lead to a use-after-free?

CPU0 (i2c remove)                       CPU1 (DRM HPD enable)
it61620_remove()
  cancel_delayed_work_sync(&hpd_work)   it61620_bridge_hpd_enable()
                                          mod_delayed_work(&hpd_work)
devres_release_all()
  drm_bridge_remove() (destroys hpd_mutex)
  frees tx_regmap and tx_i2c
                                        it61620_hpd_work()
                                          it61620_hdmi_get_hpd_status()
                                            <-- use-after-free

In addition, it61620_remove() does not clear hdcp_state to CP_NONE or wake
it61620->wq before cancel_delayed_work_sync(&it61620->hdcp_work), so an
in-flight KSV-list poll can stall unbind for up to 5 seconds.

[ ... ]

> +static const struct i2c_device_id it61620_i2c_ids[] =3D {
> +	{ "it61620", 0 },
> +	{ },
> +};

[Severity: Low]
New struct i2c_device_id entries should use named initializers (for
example { .name =3D "it61620", .driver_data =3D ... }) per I2C subsystem
conventions.

> +static struct i2c_driver it61620_driver =3D {
> +	.driver =3D {
> +		.name =3D "it61620",
> +		.of_match_table =3D it61620_dt_ids,
> +		.pm =3D &it61620_bridge_pm_ops,
> +	},

[Severity: Low]
Assigning .pm unconditionally prevents the compiler from dropping
it61620_bridge_pm_ops when CONFIG_PM is disabled; wrapping it with
pm_ptr(&it61620_bridge_pm_ops) also removes the need for the redundant
inline and __maybe_unused qualifiers on it61620_pm_bridge_suspend() and
it61620_pm_bridge_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-it61620-07=
14-v11-0-99bf1cb8d366@ite.com.tw?part=3D2
