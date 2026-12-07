Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE917606A32F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azht3dyF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32BB310F629;
	Mon,  7 Dec 2026 19:25:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE88C10F629
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:25:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB92761B7C;
 Mon,  7 Dec 2026 19:25:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569531F0093B;
 Mon,  7 Dec 2026 19:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796671537;
 bh=ybw18icJIVxmzxII4N+OpqDvdvGInIxJmKkMa9sNDKM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=azht3dyF27toQEj/ypLs/UieFZwwlGzoMKUDUm73rLE0HfnJA2fKhS0l3kuc+LhtM
 tGh/mr9aRLtzzl7XZ352uybYEtfRPevOSFKTo+ui8NZ1L4kqWZ6exxOPryWPBJdw1M
 3mF6fASewuA2WGwEUObejB3DqSTOYA2n1iSrElDPZimD9yOvmAbiSrjp09b0j4TAjF
 RnMnVjNNXOV/Zdz4639BmPk6OblZ4v2VliAOaMZCzr5FYA5yIx/gH9LYzfpJCV8JYf
 rMTlrQTHIRZ79s47ajV2ejNK5GLjU/D4K2ENjDBWiwk/UJXZyFWbXJQnPJxQvp1+hV
 G4B4k38EFdP5w==
Message-ID: <sashiko-outbox-254876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] watchdog: add Advantech EIO Watchdog driver
To: "Ramiro Oliveira" <ramiro.oliveira@advantech.com>
Cc: mfd@lists.linux.dev, linux-gpio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-watchdog@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207-upstream-v3-v3-6-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
 <20261207-upstream-v3-v3-6-edf087ac8ae3@advantech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:25:36 +0000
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

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [High] watchdog: EIO_WATCHDOG Kconfig missing select WATCHDOG_CORE
- [High] watchdog: wdt_isr() sleeps and locks mutex in hardirq and
  double-reads REG_EVENT
- [High] watchdog: uninitialized u32 hwirq passed to 1-byte pmc_read()
  in wdt_get_irq_pmc()
- [High] watchdog: wdt_set_timeout()/wdt_set_pretimeout() break HW event
  updates and wdd state
- [High] watchdog: eio_wdt: stale event timer, rollback bug, and
  pretimeout race
- [Medium] watchdog: Linux virq written to EC IRQ registers and
  PMC/regmap type mismatches
- [Medium] watchdog: eio_wdt: unconditional WDIOF_PRETIMEOUT and 10s
  default pretimeout
- [Medium] watchdog: eio_wdt: missing MODULE_ALIAS for platform MFD
  autoloading
- [Medium] watchdog: eio_wdt: eio_wdt_probe() masks errors as -EIO and
  has dead code
- [Medium] watchdog: eio_wdt: wdt_set_config() writes unsupported event
  time registers
- [Medium] watchdog: eio_wdt_probe() omits watchdog_set_nowayout()
- [Medium] watchdog: eio_wdt: IRQ enabled before request and leaked on
  probe fail/unbind
- [Low] watchdog: eio_wdt: wdt_get_type() ignores invalid event_type and
  NONE
- [Low] watchdog: eio_wdt: missing little-endian conversion in
  get_time()/set_time()
- [Low] watchdog: eio_wdt: missing watchdog-parameters.rst entry for
  event_type
- [Low] watchdog: eio_wdt passes int pointers to u32 and unsigned int
  parameters
- [Low] watchdog: eio_wdt: unreachable if (ret) check in eio_wdt_probe()
--

commit 3547e21219d2df233518613518cbfae4efabf585
Author: Ramiro Oliveira <ramiro.oliveira@advantech.com>

watchdog: add Advantech EIO Watchdog driver

This commit adds the Advantech EIO watchdog driver as an MFD child of
eio_core, communicating with the embedded controller through PMC
operations and EC I/O registers.

> diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
> index 9902867b38e01..e8694da3406c0 100644
> --- a/drivers/watchdog/Kconfig
> +++ b/drivers/watchdog/Kconfig
> @@ -265,6 +265,13 @@ config DA9062_WATCHDOG
> =20
>  	  This driver can be built as a module. The module name is da9062_wdt.
> =20
> +config EIO_WATCHDOG
> +	tristate "Advantech EIO Watchdog"
> +	depends on MFD_EIO
> +	help
> +	  Watchdog timer driver for the Advantech EIO.
> +	  If unsure, say N.

[Severity: High]
Does EIO_WATCHDOG need select WATCHDOG_CORE?

eio_wdt_probe() unconditionally calls devm_watchdog_register_device(),
which is only built when CONFIG_WATCHDOG_CORE is enabled.  Without
selecting it, enabling CONFIG_EIO_WATCHDOG without another watchdog driver
(or building EIO_WATCHDOG=3Dy with WATCHDOG_CORE=3Dm) fails to link.

> diff --git a/drivers/watchdog/eio_wdt.c b/drivers/watchdog/eio_wdt.c
> new file mode 100644
> index 0000000000000..62610d84741c5
> --- /dev/null
> +++ b/drivers/watchdog/eio_wdt.c

[ ... ]

> +/* Specify the pin triggered on pretimeout or timeout */
> +static char *event_type =3D "NONE";
> +module_param(event_type, charp, 0);
> +MODULE_PARM_DESC(event_type, "Watchdog timeout event type (NONE, PWRBTN,=
 IRQ, SCI, PIN)");

[Severity: Low]
Should the new event_type module parameter be documented in
Documentation/watchdog/watchdog-parameters.rst?  This driver adds no
driver-specific documentation file, and watchdog-parameters.rst lists
module parameters for watchdog drivers that do not have their own doc.

[ ... ]

> +static int wdt_get_type(struct eio_wdt_dev *eio_wdt)
> +{
> +	int i;
> +
> +	for (i =3D 1; i < ARRAY_SIZE(type_strs); i++) {
> +		if (strcasecmp(event_type, type_strs[i]) =3D=3D 0) {
> +			if ((eio_wdt->support & EVENT_BIT(i)) =3D=3D 0) {
> +				dev_err(eio_wdt->dev,
> +					"This board doesn't support %s trigger type\n",
> +					event_type);
> +				return -EINVAL;
> +			}
> +			eio_wdt->event_type =3D i;
> +			return 0;
> +		}
> +	}
> +	return 0;
> +}

[Severity: Low]
Should wdt_get_type() check type_strs[0] ("NONE") and reject unrecognized
event_type values with -EINVAL?

Starting the loop at 1 and falling through to return 0 silently accepts
misspelled module parameters, and prevents an explicit event_type=3DNONE
from overriding a non-NONE event type read from hardware by
wdt_get_config().

> +static int get_time(struct eio_wdt_dev *eio_wdt, u8 ctrl, u32 *val)
> +{
> +	int ret;
> +
> +	ret =3D pmc_read(eio_wdt->mfd, ctrl, val);
> +	if (ret)
> +		return ret;
> +
> +	/* ms to sec */
> +	*val /=3D 1000;
> +
> +	return 0;
> +}
> +
> +static int set_time(struct eio_wdt_dev *eio_wdt, u8 ctrl, u32 time)
> +{
> +	/* sec to ms */
> +	time *=3D 1000;
> +
> +	return pmc_write(eio_wdt->mfd, ctrl, &time);
> +}

[Severity: Low]
Do get_time() and set_time() need le32_to_cpu() and cpu_to_le32()
conversions?

eio_core_pmc_operation() transfers op->payload byte-by-byte, and
eio_core.c decodes 32-bit PMC values as little-endian.  Passing a
host-endian u32 directly byte-swaps timer values on big-endian builds,
which Kconfig does not currently exclude.

> +static int set_reset_time(struct eio_wdt_dev *eio_wdt, u32 *event_time, =
u32 *reset_time)
> +{
> +	/* Calculate event time and reset time */
> +	if (eio_wdt->wdd.pretimeout && eio_wdt->wdd.timeout) {
> +		if (eio_wdt->wdd.timeout < eio_wdt->wdd.pretimeout)
> +			return -EINVAL;
> +
> +		*reset_time =3D eio_wdt->wdd.timeout;
> +		*event_time =3D eio_wdt->wdd.timeout - eio_wdt->wdd.pretimeout;
> +
> +	} else if (eio_wdt->wdd.timeout) {
> +		*reset_time =3D eio_wdt->wdd.timeout;
> +		*event_time =3D eio_wdt->event_type ? eio_wdt->wdd.timeout : 0;
> +	}
> +
> +	if (eio_wdt->event_type && !eio_wdt->wdd.pretimeout && !eio_wdt->wdd.ti=
meout)
> +		return -EINVAL;
> +
> +	/* Set reset time */
> +	return set_time(eio_wdt, REG_RESET_EVENT_TIME, *reset_time);
> +}
> +
> +static int wdt_set_timeout(struct watchdog_device *wdd, unsigned int tim=
eout)
> +{
> +	int event_time, reset_time;
> +	struct eio_wdt_dev *eio_wdt =3D watchdog_get_drvdata(wdd);
> +
> +	wdd->timeout =3D timeout;
> +
> +	return set_reset_time(eio_wdt, &event_time, &reset_time);
> +}
> +
> +static int wdt_set_pretimeout(struct watchdog_device *wdd, unsigned int =
pretimeout)
> +{
> +	int event_time, reset_time;
> +	struct eio_wdt_dev *eio_wdt =3D watchdog_get_drvdata(wdd);
> +
> +	wdd->pretimeout =3D pretimeout;
> +
> +	return set_reset_time(eio_wdt, &event_time, &reset_time);
> +}

[Severity: High]
Do wdt_set_timeout() and wdt_set_pretimeout() fail to update the hardware
event timer and corrupt wdd->timeout / wdd->pretimeout on error?

set_reset_time() only writes REG_RESET_EVENT_TIME and discards the
computed event_time without updating type_regs[eio_wdt->event_type], so
WDIOC_SETPRETIMEOUT never reprograms the hardware event timer while the
watchdog is running.  Under EVENT_IRQ, disabling pretimeout with
WDIOC_SETPRETIMEOUT(0) leaves REG_IRQ_EVENT_TIME armed, and when that
stale IRQ fires, wdt_threaded_isr() sees !wdd.pretimeout and calls
emergency_restart().

Both callbacks also overwrite wdd->timeout or wdd->pretimeout before
calling set_reset_time() without rolling back on error.  Because
wdt_get_config() defaults wdd.pretimeout to 10s when reset_time is 0, a
valid 1..9s WDIOC_SETTIMEOUT fails with -EINVAL and leaves
wdd->timeout < wdd->pretimeout, breaking subsequent wdt_start() calls.

In addition, set_reset_time() rejects timeout < pretimeout instead of <=3D,
allowing timeout =3D=3D pretimeout to zero event_time, and passes an
uninitialized *reset_time to set_time() when wdd.timeout is 0.

[Severity: Low]
Should event_time and reset_time in wdt_set_timeout() and
wdt_set_pretimeout() be u32 instead of int?  Passing int * to
set_reset_time(), which takes u32 *, causes pointer-signedness
mismatches; wdt_get_irq_io() has the same mismatch passing &eio_wdt->irq
(int *) to regmap_read() (unsigned int *).

[ ... ]

> +	/* Set every other times */
> +	for (type =3D 1; type < ARRAY_SIZE(type_regs); type++) {
> +		ret =3D set_time(eio_wdt, type_regs[type],
> +			       (eio_wdt->event_type =3D=3D type) ? event_time : 0);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Should wdt_set_config() skip event types not set in eio_wdt->support?

wdt_get_config() checks (eio_wdt->support & EVENT_BIT(type)) before
reading type_regs[type], but wdt_set_config() writes every event time
register unconditionally.  On boards whose firmware does not support all
four event types, a PMC error on an unsupported register aborts
wdt_set_config() and prevents wdt_start() from starting the watchdog.

[ ... ]

> +static int wdt_get_irq_pmc(struct eio_wdt_dev *eio_wdt)
> +{
> +	int ret;
> +	u32 hwirq;
> +
> +	ret =3D pmc_read(eio_wdt->mfd, REG_IRQ_NUMBER, &hwirq);
> +	if (ret)
> +		return ret;
> +
> +	eio_wdt->irq =3D irq_find_mapping(NULL, hwirq);
> +	if (eio_wdt->irq > 0)
> +		return 0;
> +
> +	eio_wdt->irq =3D hwirq;
> +	dev_warn(eio_wdt->dev, "Using raw IRQ %u; consider adding IRQ domain su=
pport\n", hwirq);
> +
> +	return 0;
> +}

[Severity: High]
Does wdt_get_irq_pmc() read uninitialized stack bytes from hwirq?

pmc_read() sets op.size to 1 byte for REG_IRQ_NUMBER, so
eio_core_pmc_operation() only writes payload[0] and leaves the upper
three bytes of u32 hwirq uninitialized (and puts the read byte in the MSB
on big-endian hosts).  That garbage value then breaks irq_find_mapping(),
corrupts eio_wdt->irq, and is printed to dmesg by dev_warn().  Reading
into a u8 avoids both issues.

[ ... ]

> +	/* Set IRQ number */
> +	ret =3D regmap_write(map, idx, IOREG_IRQ);
> +	if (ret)
> +		goto unlock;
> +	ret =3D regmap_write(map, data, eio_wdt->irq);
> +	if (ret)
> +		goto unlock;
> +unlock:
> +	/* Lock back */
> +	regmap_write(map, idx, IOREG_LOCK);
> +	mutex_unlock(&eio_wdt->core->mutex);
> +	return ret;
> +}
> +
> +static int wdt_set_irq_pmc(struct eio_wdt_dev *eio_wdt)
> +{
> +	return pmc_write(eio_wdt->mfd, REG_IRQ_NUMBER, &eio_wdt->irq);
> +}

[Severity: Medium]
Does query_irq() write the Linux virtual IRQ back into the EC hardware
IRQ registers?

wdt_get_irq_pmc() stores the Linux virq from irq_find_mapping() in
eio_wdt->irq without keeping hwirq separately, and wdt_set_irq_io() /
wdt_set_irq_pmc() then write eio_wdt->irq into IOREG_IRQ and
REG_IRQ_NUMBER.  Whenever the Linux virq differs from the hardware IRQ
number, this routes watchdog interrupts to the wrong hardware line.

Also, wdt_get_irq_io() skips irq_find_mapping() on its fallback path, and
wdt_set_irq_pmc() passes a 4-byte int * to a 1-byte pmc_write(), which
writes the wrong byte on big-endian hosts.

[ ... ]

> +static irqreturn_t wdt_isr(int irq, void *arg)
> +{
> +	struct eio_wdt_dev *eio_wdt =3D arg;
> +	u8 status =3D wdt_get_irq_event(eio_wdt) & FLAG_TRIGGER_IRQ;
> +
> +	if (!status)
> +		return IRQ_NONE;
> +
> +	return IRQ_WAKE_THREAD;
> +}

[Severity: High]
Can wdt_isr() sleep and self-deadlock in hardirq context?

eio_wdt_probe() registers wdt_isr() as the primary hardirq handler with
IRQF_ONESHOT, so it runs in atomic context.  wdt_isr() ->
wdt_get_irq_event() -> pmc_read() -> eio_core_pmc_operation() acquires
eio->mutex and sleeps in pmc_clear() (usleep_range()) and
eio_core_pmc_wait() (regmap_read_poll_timeout()), which triggers
scheduling-while-atomic and self-deadlocks the CPU if the interrupted
context already holds eio->mutex (for example during wdt_ping() or an
eio_core sysfs read):

wdt_ping()
  eio_core_pmc_operation()
    mutex_lock(&eio->mutex)
    <hardirq>
      wdt_isr()
        wdt_get_irq_event()
          eio_core_pmc_operation()
            mutex_lock(&eio->mutex)  <-- self-deadlock

In addition, wdt_threaded_isr() calls wdt_get_irq_event() a second time,
which doubles PMC traffic and drops the event if REG_EVENT is
clear-on-read.  Passing NULL as the primary handler with IRQF_ONESHOT
defers the single REG_EVENT read safely to wdt_threaded_isr().

> +static irqreturn_t wdt_threaded_isr(int irq, void *arg)
> +{
> +	struct eio_wdt_dev *eio_wdt =3D arg;
> +	u8 status =3D wdt_get_irq_event(eio_wdt) & FLAG_TRIGGER_IRQ;
> +
> +	if (!status)
> +		return IRQ_NONE;
> +
> +	if (eio_wdt->wdd.pretimeout) {
> +		watchdog_notify_pretimeout(&eio_wdt->wdd);
> +	} else {
> +		dev_crit(eio_wdt->dev, "Watchdog expired, rebooting\n");
> +		emergency_restart();
> +	}
> +
> +	return IRQ_HANDLED;
> +}

[Severity: High]
Does wdt_threaded_isr() have a data race on eio_wdt->wdd.pretimeout with
wdt_set_pretimeout()?

wdt_set_pretimeout() updates wdd->pretimeout under wd_data->lock (without
updating hardware REG_IRQ_EVENT_TIME or rolling back on error), while
wdt_threaded_isr() reads eio_wdt->wdd.pretimeout concurrently without
holding any lock or using READ_ONCE()/WRITE_ONCE():

CPU0                              CPU1
wdt_set_pretimeout(0)
  wdd->pretimeout =3D 0
  set_reset_time()
    /* REG_IRQ_EVENT_TIME left
       armed at old pretimeout */
                                  wdt_threaded_isr()
                                    if (eio_wdt->wdd.pretimeout)
                                    else
                                      emergency_restart()  <-- early reboot

Synchronizing pretimeout updates with the IRQ handler and reprogramming
the hardware event register before clearing wdd->pretimeout avoids both
the data race and the premature restart.

[ ... ]

> +static struct watchdog_info wdinfo =3D {
> +	.identity =3D KBUILD_MODNAME,
> +	.options  =3D WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING |
> +		    WDIOF_PRETIMEOUT | WDIOF_MAGICCLOSE,
> +};

[Severity: Medium]
Should WDIOF_PRETIMEOUT only be advertised when event_type is EVENT_IRQ?

wdinfo sets WDIOF_PRETIMEOUT unconditionally even under the default
event_type=3DNONE (or PWRBTN/SCI/PIN), where no pretimeout IRQ handler is
registered and watchdog_notify_pretimeout() is never called.  This also
prevents CONFIG_WATCHDOG_HRTIMER_PRETIMEOUT from providing software
pretimeout fallback, since watchdog_hrtimer_pretimeout_start() requires
WDIOF_PRETIMEOUT to be unset.

In addition, wdt_get_config() sets wdd.pretimeout to WATCHDOG_PRETIMEOUT
(10s) under EVENT_NONE when hardware reset_time is 0, causing valid
1..9s WDIOC_SETTIMEOUT requests to fail with -EINVAL even though no
pretimeout event is configured.

[ ... ]

> +	ret =3D wdt_init(eio_wdt);
> +	if (ret) {
> +		dev_err(dev, "wdt_init fail\n");
> +		return -EIO;
> +	}
> +
> +	if (eio_wdt->event_type =3D=3D EVENT_IRQ) {
> +		ret =3D devm_request_threaded_irq(dev, eio_wdt->irq,
> +						wdt_isr, wdt_threaded_isr,
> +						IRQF_SHARED | IRQF_ONESHOT, pdev->name,
> +						eio_wdt);
> +		if (ret) {
> +			dev_err_probe(dev, ret, "IRQ %u request fail: Disabled.\n",
> +				eio_wdt->irq);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
Should eio_wdt_probe() propagate the error code from wdt_init() instead
of replacing it with -EIO?

wdt_init() returns -ENODEV when the board's EC firmware does not support
the watchdog (and -EINVAL for an unsupported event_type).  Masking
-ENODEV as -EIO makes the driver core log probe failures on every EIO
board without a watchdog, since eio_core unconditionally instantiates the
eio_wdt MFD cell.

Also, the dev_err_probe() above formats signed int eio_wdt->irq with %u,
eio_wdt->last_time is written but never read, and linux/acpi.h,
linux/gpio/consumer.h, and linux/uaccess.h are unused includes.

[Severity: Medium]
Does enabling the EC watchdog IRQ inside wdt_init() leave hardware IRQ
routing active on probe failure and driver unbind, and reverse teardown
ordering?

wdt_init() -> query_irq() -> wdt_set_irq() enables IOREG_WDT_STATUS and
programs IOREG_IRQ / REG_IRQ_NUMBER before devm_request_threaded_irq() is
called, with no matching disable on probe failure or driver unbind.  If
devm_request_threaded_irq() or devm_watchdog_register_device() fails, or
when the driver unbinds, the EC IRQ remains enabled with no handler
attached.

Furthermore, requesting the IRQ before devm_watchdog_register_device()
means devres unregisters wdd before freeing the IRQ.  Because
watchdog_stop_on_unregister() only stops the watchdog when WDOG_ACTIVE is
set, a boot-enabled watchdog can still fire wdt_threaded_isr() during
probe before registration completes or during unbind after
devm_watchdog_unregister_device() has cleared wdd->gov and freed wdd->id.

[ ... ]

> +	if (ret) {
> +		dev_err(dev, "Init timeout fail\n");
> +		return ret;
> +	}

[Severity: Low]
Is this if (ret) check dead code?  Both wdt_init() and
devm_request_threaded_irq() return immediately on non-zero ret, and
nothing between them and this check assigns to ret, so it is unreachable.

> +	watchdog_stop_on_reboot(&eio_wdt->wdd);
> +	watchdog_stop_on_unregister(&eio_wdt->wdd);

[Severity: Medium]
Should eio_wdt_probe() call watchdog_set_nowayout(&eio_wdt->wdd,
WATCHDOG_NOWAYOUT)?

The watchdog core does not set WDOG_NO_WAY_OUT from
CONFIG_WATCHDOG_NOWAYOUT automatically, so without calling
watchdog_set_nowayout() kernels built with CONFIG_WATCHDOG_NOWAYOUT=3Dy
will still allow the watchdog to be stopped on close.

[ ... ]

> +static struct platform_driver eio_wdt_driver =3D {
> +	.probe  =3D eio_wdt_probe,
> +	.driver =3D {
> +		.name =3D "eio_wdt",
> +	},
> +};
> +module_platform_driver(eio_wdt_driver);

[Severity: Medium]
Is MODULE_ALIAS("platform:eio_wdt") (or a platform_device_id table with
MODULE_DEVICE_TABLE) missing?

eio_core registers this child via MFD_CELL_NAME("eio_wdt"), which emits
MODALIAS=3Dplatform:eio_wdt.  Without a matching module alias, building
CONFIG_EIO_WATCHDOG=3Dm will not autoload eio_wdt.ko when eio_core loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-v=
3-v3-0-edf087ac8ae3@advantech.com?part=3D6
