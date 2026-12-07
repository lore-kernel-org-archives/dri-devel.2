Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C271606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3cAuZxo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04A8610E62E;
	Mon,  7 Dec 2026 18:29:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1283E10E634
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:29:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AA5C243298;
 Mon,  7 Dec 2026 18:29:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8981F00936;
 Mon,  7 Dec 2026 18:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796668189;
 bh=OUw6KkchK/DY0qf/nxSAoNLDGQUKvBev6NS2NfhzSdU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=j3cAuZxoio5E7DNMoKdi4QUaSxkUjaSivDClhW6qJNPyuo1sAnR6v8037tGMH3zyA
 iSidIar9Iyg4GlSQ1NoY5l92WWkujaJTeM+Hm9N19rs9bDr9RxdStMUfNGEk7ijCFA
 Yj05kOXFGgqb9hSFig+5Y7nL3BbvwO4ciMiPNncZV/Z19jtbAEXXjlrVCyWS6tConu
 f1zpjUjRJ5P9E1xrn9C6z9jM9UPOOoBec+LUcbVEhlDZIf+H1v40cQSoQj9Tp5s1MG
 N24RZV6IOSMm7slcNBQrG2lJYR17iwL8zLB5rH5IDTLnaFfWM90jciep/ptyW6eBd+
 FJ0cOBaCe+7zA==
Message-ID: <sashiko-outbox-254735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] hwmon: add Advantech EIO Hardware Monitor driver
To: "Ramiro Oliveira" <ramiro.oliveira@advantech.com>
Cc: mfd@lists.linux.dev, linux-gpio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-watchdog@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207-upstream-v3-v3-3-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
 <20261207-upstream-v3-v3-3-edf087ac8ae3@advantech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:29:48 +0000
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

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] hwmon: thermal zones in eio-hwmon are never unregistered on
  removal
- [Medium] hwmon: double-unregister UAF of devm cooling device in
  fan_thermal_init()
- [Medium] hwmon: stale ERR_PTR and freed pointers left in eio thermal
  arrays on error
- [Medium] hwmon: eio_fan_should_bind() cross-binds fan zones to
  unrelated fan cdevs
- [Medium] hwmon: wrong-width and host-endian pointers passed to PMC
  byte transfers
- [Medium] hwmon: eio-hwmon lacks MODULE_ALIAS or id_table for module
  autoloading
- [Medium] hwmon: thermal_zone_init() overwrites 60C throttle limit and
  mishandles setup
- [Medium] hwmon: eio-hwmon: hwmon_probe() runs thermal init when
  CONFIG_THERMAL=3Dn
- [Medium] hwmon: eio-hwmon: unchecked PMC transfers in
  thermal_zone_init()
- [Medium] hwmon: eio-hwmon: thermal_zone_device_disable() call is a
  no-op
- [Medium] hwmon: eio-hwmon: unlocked multi-step fan PMC ops race across
  callbacks
- [Medium] hwmon: eio-hwmon: eio_is_visible() exposes unsupported temp
  trips and labels
- [Medium] hwmon: (eio) cross-bound fan cdevs and duplicate thermal zone
  names
- [Medium] hwmon: (eio) undocumented racy fan_mode sysfs ABI and loose
  input parsing
- [Medium] hwmon: eio: thermal callbacks scan pointer arrays before
  assignment
- [Medium] hwmon: eio-hwmon: fan_thermal_init() adds undocumented
  fan_mode attr post-add
- [Low] hwmon: eio-hwmon: pmc_write() ignores inconsistent write flags
- [Low] hwmon: eio-hwmon: label typo, unused PMC reads, missing docs and
  changelog
- [Low] hwmon: (eio) MFD layering overlap, missing docs, and incomplete
  changelog
- [Low] hwmon: eio-hwmon: fan_mode_store() prefix match accepts trailing
  garbage
--

commit 9a78c93a159fdf08119c8a6c338e5f9c1838dbaf
Author: Ramiro Oliveira <ramiro.oliveira@advantech.com>

hwmon: add Advantech EIO Hardware Monitor driver

This commit adds the eio-hwmon platform driver for Advantech EIO embedded
controllers, exposing voltage, current, temperature, fan, and intrusion
sensors over PMC alongside temperature and fan thermal zones and fan
cooling devices.

> Add a hardware monitoring driver for Advantech EIO embedded controllers.
> It communicates with the embedded controller through PMC using the eio_co=
re
> framework. Sensor values are accessed through dedicated PMC commands.
>
> Designed as a child driver of the eio_core MFD driver and is automatically
> probed when the core driver is loaded.

[Severity: Low]
Should this driver bundle thermal zones and fan cooling devices when
drivers/mfd/eio_core.c already instantiates separate eio_thermal and eio_fan
MFD cells?

The commit message also omits the thermal zones, cooling devices, fan
control, and custom fan_mode sysfs attribute added by this patch, and
Documentation/hwmon/eio-hwmon.rst is missing as required by
Documentation/hwmon/submitting-patches.rst.

> diff --git a/drivers/hwmon/eio-hwmon.c b/drivers/hwmon/eio-hwmon.c
> new file mode 100644
> index 0000000000000..ca7518045a7ef
> --- /dev/null
> +++ b/drivers/hwmon/eio-hwmon.c
> @@ -0,0 +1,1056 @@

[ ... ]

> +		  "oem0", "oem1", "oem", "oem3" },

[Severity: Low]
Is "oem" a typo for "oem2" in sen_info[TEMP].labels?

Separately, fan_thermal_init() reads CTRL_PWM_HIGH and CTRL_PWM_LOW into
unused pwm_hi/pwm_lo variables (failing init with -EIO if either read
fails), sen_info[].name, sen_info[].item[], and thermal_trip.priv are never
read, and hwmon_init() duplicates its sensor enumeration loop for FAN.  The
missing Documentation/hwmon/eio-hwmon.rst and incomplete commit message
also need updating.

[ ... ]

> +	{ TEMP,     0x20, 2, false }, { TEMP,	  0x21, 2, false },
> +	{ TEMP,     0x30, 2, false }, { TEMP,	  0x31, 2, false },
> +	{ TEMP,     0x40, 2, false }, { TEMP,	  0x41, 2, false },
> +
> +	{ FAN,      0x00, 1, false }, { FAN,      0x01, 1, false },
> +	{ FAN,      0x02, 1, true  }, { FAN,      0x03, 1, true  },
> +	{ FAN,      0x10, 1, false }, { FAN,      0x11, 1, true  },

[Severity: Low]
Why are TEMP controls 0x20..0x41 and FAN 0x10 (CTRL_VALUE) marked with
write =3D false when eio_tz_change_mode(), eio_tz_set_trip_temp(),
thermal_zone_init(), and eio_fan_cdev_set_cur_state() all pass them to
pmc_write()?

pmc_write() never checks eio_hwmon_ctrl_param[idx].write (nor WARN_ON(!data)
as pmc_read() does), leaving the table metadata contradicting actual writes.

[ ... ]

> +	return pmc_write(eio->mfd, TEMP, i, ctrl, &val);
> +}
> +
> +static int eio_tz_change_mode(struct thermal_zone_device *tzd,
> +			      enum thermal_device_mode mode)
> +{
> +	struct eio_hwmon_dev *eio =3D thermal_zone_device_priv(tzd);
> +	int trip, ret, i;
> +
> +	for (i =3D 0; i < EIO_MAX_TEMP; i++) {
> +		if (eio->tzd[i] =3D=3D tzd)
> +			break;
> +	}
> +	if (i >=3D EIO_MAX_TEMP)
> +		return -ENODEV;
> +
> +	for (trip =3D 0; trip < TRIP_NUM; trip++) {
> +		ret =3D pmc_write(eio->mfd, TEMP, i, ctrl_sts_map[trip], &mode);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can passing host-endian and wrong-width integer pointers to pmc_read() and
pmc_write() corrupt values on big-endian hosts?

The PMC wire format is little-endian, yet all 2-byte thermal accesses pass
host-endian &u16 directly without cpu_to_le16()/le16_to_cpu().  In
addition, eio_tz_change_mode() passes a 4-byte enum (&mode) and
thermal_zone_init() passes a 4-byte int (&throttle_temp) to 2-byte writes
(sending 0x00, 0x00 on big-endian), while thermal_zone_init() reads 1-byte
CTRL_TYPE into 2-byte u16 name_idx (shifting non-zero indices into the MSB
and failing the bounds check with -EINVAL).

[ ... ]

> +static bool eio_fan_should_bind(struct thermal_zone_device *tzd,
> +				const struct thermal_trip *trip,
> +				struct thermal_cooling_device *cdev,
> +				struct cooling_spec *spec)
> +{
> +	struct eio_hwmon_dev *eio =3D thermal_zone_device_priv(tzd);
> +
> +	if (!eio)
> +		return false;
> +
> +	for (int i =3D 0; i < EIO_MAX_FAN; i++) {
> +		if (eio->fan_cdev[i] =3D=3D cdev)
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Does eio_fan_should_bind() bind each fan thermal zone to every previously
registered fan cooling device instead of only its matching channel?

Because tzd is never matched against the same index i, on boards with
multiple fans fan_tzd[k] binds to fan_cdev[0..k].  Higher-indexed fan zones
then drive lower-indexed fans' cooling devices and multiply periodic PMC
polling traffic under the shared MFD eio->mutex.

[ ... ]

> +	for (mode_idx =3D 0; mode_idx < ARRAY_SIZE(names); mode_idx++) {
> +		if (strncasecmp(buf, names[mode_idx], strlen(names[mode_idx])))
> +			continue;

[Severity: Low]
Will this prefix match silently accept trailing garbage such as
"StopGarbage" instead of returning -EINVAL?

Using sysfs_match_string() (or verifying a NUL/newline terminator) would
reject malformed inputs.

> +		ret =3D pmc_read(eio->mfd, FAN, i, CTRL_CTRL, &ctrl);
> +		if (ret)
> +			return -EIO;
> +
> +		newc  =3D ctrl & FAN_SRC_MASK;

[ ... ]

> +		ret =3D pmc_write(eio->mfd, FAN, i, CTRL_CTRL, &newc);
> +		return ret ? ret : count;
> +	}

[Severity: Medium]
Can fan_mode_store() race with eio_fan_cdev_set_cur_state() and concurrent
fan_mode_store() calls?

eio_core_pmc_operation() only holds eio->mutex for one PMC command at a
time, so multi-step sequences across fan_mode_store(),
eio_fan_cdev_set_cur_state(), and eio_fan_cdev_get_cur_state() have no
shared lock:

CPU0                                  CPU1
eio_fan_cdev_set_cur_state()
  pmc_read(..., CTRL_CTRL, &ctrl)
  /* mode =3D=3D CTRLMODE_MANUAL */
                                      fan_mode_store("Stop")
                                        pmc_read(..., CTRL_CTRL, &ctrl)
                                        pmc_write(..., CTRL_CTRL, &newc)
  pmc_write(..., CTRL_VALUE, &duty)   <-- writes duty in non-manual mode

Concurrent fan_mode_store() calls also perform an unlocked read-modify-write
on CTRL_CTRL, and eio_fan_cdev_get_cur_state() can read inconsistent mode
and duty values.

[ ... ]

> +static DEVICE_ATTR_RW(fan_mode);

[Severity: Medium]
Should fan_mode be a custom sysfs attribute on the thermal cooling device at
all when hwmon already defines pwm[1-*] and pwm[1-*]_enable?

Documentation/hwmon/submitting-patches.rst prohibits undocumented
non-standard attributes, fan_thermal_init() creates fan_mode via
device_create_file() after device_register() (racing with udev) while
overwriting driver_data on a thermal-core-owned struct device, and
fan_mode_store() uses a prefix-only strncasecmp() that accepts trailing
characters.

> +static umode_t eio_is_visible(const void *drvdata, enum hwmon_sensor_typ=
es type,
> +			      u32 attr, int channel)
> +{
> +	const struct eio_hwmon_dev *eio =3D drvdata;
> +
> +	switch (type) {
> +	case hwmon_in:
> +		return (channel < EIO_MAX_IN && eio->in[channel].available) ? 0444 : 0;
> +	case hwmon_curr:
> +		return (channel < EIO_MAX_CURR && eio->curr[channel].available) ? 0444=
 : 0;
> +	case hwmon_temp:
> +		return (channel < EIO_MAX_TEMP && eio->temp[channel].available) ? 0444=
 : 0;
> +	case hwmon_fan:
> +		return (channel < EIO_MAX_FAN && eio->fan[channel].available) ? 0444 :=
 0;
> +	case hwmon_intrusion:
> +		return (channel < EIO_MAX_INTRUSION && eio->intrusion.available) ? 044=
4 : 0;
> +	default:
> +		return 0;
> +	}
> +}

[Severity: Medium]
Does eio_is_visible() expose tempX_crit, tempX_emergency, and *_label even
when the channel lacks those trips or a valid label?

eio_is_visible() ignores attr completely.  When a temperature channel lacks
throttle or shutdown support and the EC returns 0 deci-Kelvin, eio_read()
reports -273100 mC (-273.1 C) to userspace, and invalid or empty label_idx
slots expose *_label files that fail with -EOPNOTSUPP or return empty
strings.

[ ... ]

> +	throttle_temp =3D MILLI_CELSIUS_TO_DECI_KELVIN(60000);
> +	pmc_write(mfd, TEMP, ch, CTRL_THROTTLE_HI, &throttle_temp);

[Severity: Medium]
Should thermal_zone_init() unconditionally overwrite CTRL_THROTTLE_HI to
60 C during probe?

This clobbers BIOS/firmware-configured throttle limits without checking
THERM_STS_THROTTLE_AVAIL or CONFIG_THERMAL.  In addition, the subsequent
trip reads ignore per-trip THERM_STS_*_AVAIL bits (as does
eio_tz_change_mode() when writing all three ctrl_sts_map[] registers),
thermal_zone_device_disable() is a no-op on a newly registered zone,
hwmon_probe() calls thermal init even with CONFIG_THERMAL=3Dn, and the
registered zone names collide with fan thermal zones.

> +	pmc_read(mfd, TEMP, ch, CTRL_SHUTDOWN_HI, &hi_shutdown);
> +	pmc_read(mfd, TEMP, ch, CTRL_POWEROFF_HI, &hi_poweroff);
> +	pmc_read(mfd, TEMP, ch, CTRL_THROTTLE_HI, &hi_throttle);

[Severity: Medium]
What happens if one of these 2-byte pmc_read() calls fails after reading
only the first byte?

eio_core_pmc_operation() reads payload bytes one at a time and stops on
error.  Because the return values are ignored and hi_shutdown, hi_poweroff,
and hi_throttle are zero-initialized on the stack, a partial read leaves a
non-zero low byte (1..255 deci-Kelvin) that gets registered as a bogus
sub-zero Celsius trip point.

[ ... ]

> +	if (IS_ERR(eio->tzd[ch]))
> +		return PTR_ERR(eio->tzd[ch]);
> +
> +	ret =3D thermal_zone_device_disable(eio->tzd[ch]);
> +	if (ret)
> +		goto err_zone;

[Severity: Medium]
Is this thermal_zone_device_disable() call a no-op?

thermal_zone_device_register_with_trips() allocates the thermal zone with
tz->mode =3D=3D 0 (THERMAL_DEVICE_DISABLED), so thermal_zone_device_set_mod=
e()
returns 0 early without calling eio_tz_change_mode().  The EC hardware trip
enable registers are therefore never synchronized to the disabled state.

[ ... ]

> +err_zone:
> +	thermal_zone_device_unregister(eio->tzd[ch]);
> +	return ret;
> +}

[Severity: Medium]
Do thermal_zone_init() and fan_thermal_init() leave ERR_PTR values and
freed pointers stored in eio->tzd[], eio->fan_cdev[], and eio->fan_tzd[]
when an error occurs?

hwmon_probe() logs a warning and continues probing later channels.  Because
the callbacks scan those arrays from index 0 and stop at the first pointer
match, slab reuse of a freed thermal zone or cooling device for a later
channel can match the failed earlier slot and route PMC commands to the
wrong hardware channel or falsely bind an unrelated cooling device.

[ ... ]

> +	eio->fan_cdev[fan_id] =3D devm_thermal_cooling_device_register(eio->hwm=
on,
> +			sen_info[FAN].labels[name_idx], eio, &eio_fan_cdev_ops);
> +	if (IS_ERR(eio->fan_cdev[fan_id]))
> +		return PTR_ERR(eio->fan_cdev[fan_id]);

[Severity: Medium]
Will eio_fan_cdev_get_cur_state() deterministically fail with -ENODEV
during registration because eio->fan_cdev[fan_id] is assigned only after
devm_thermal_cooling_device_register() returns?

devm_thermal_cooling_device_register() -> thermal_cooling_device_add()
synchronously calls cdev->ops->get_cur_state() before returning, when
eio->fan_cdev[fan_id] is still NULL, causing thermal_debug_cdev_add() to be
skipped and eio_fan_should_bind() to miss cdev during
thermal_cooling_device_init_complete().  Similarly,
thermal_zone_device_register_with_trips() publishes sysfs and netlink
notifications before eio->tzd[ch] or eio->fan_tzd[fan_id] is assigned,
racing with callbacks.

Passing a per-channel private struct containing the channel index and eio
pointer as devdata avoids scanning the pointer arrays altogether.

> +	dev_set_drvdata(&eio->fan_cdev[fan_id]->device, eio->fan_cdev[fan_id]);
> +	ret =3D device_create_file(&eio->fan_cdev[fan_id]->device, &dev_attr_fa=
n_mode);
> +	if (ret)
> +		goto cdev_err;

[Severity: Medium]
Does calling device_create_file() here race with udev on the newly
registered cooling device?

devm_thermal_cooling_device_register() calls device_add(&cdev->device) and
emits KOBJ_ADD before returning, so userspace can see cooling_deviceX
before fan_mode exists.  This also introduces an undocumented non-standard
sysfs ABI on a thermal-core-owned device, overwrites its driver_data, and
attaches the devm cooling device to eio->hwmon rather than &pdev->dev.

> +	eio->fan_tzd[fan_id] =3D thermal_zone_device_register_with_trips(
> +			sen_info[FAN].labels[name_idx],
> +			trips, ntrips, eio, &eio_fan_tz_ops, &eio_thermal_params,
> +			THERMAL_PASSIVE_DELAY, THERMAL_POLLING_DELAY);

[Severity: Medium]
Can registering fan and temperature thermal zones with raw overlapping
labels ("cpu0", "sys0", "oem0", etc.) cause duplicate thermal zone names?

When both a temperature sensor and a fan share a label,
thermal_zone_get_zone_by_name() fails with -EEXIST.  Combined with
eio_fan_should_bind() matching any fan_cdev[] without checking tzd,
multi-fan and temp+fan configurations also cross-bind cooling devices across
unrelated fan zones.

[ ... ]

> +thermal_err:
> +	thermal_zone_device_unregister(eio->fan_tzd[fan_id]);
> +cdev_err:
> +	thermal_cooling_device_unregister(eio->fan_cdev[fan_id]);
> +	return ret;
> +}

[Severity: Medium]
Does cdev_err cause a double-unregister use-after-free of
eio->fan_cdev[fan_id]?

eio->fan_cdev[fan_id] is registered with
devm_thermal_cooling_device_register(eio->hwmon, ...), so manually calling
thermal_cooling_device_unregister() here frees cdev while leaving the
devres release action armed on eio->hwmon.  Because hwmon_probe() ignores
the error from fan_thermal_init() and succeeds, unbinding the driver later
runs thermal_cooling_device_unregister() a second time on freed memory.

[ ... ]

> +	for (int i =3D 0 ; i < sen_info[TEMP].max ; i++) {
> +		if (eio->temp[i].available) {
> +			ret =3D thermal_zone_init(eio->mfd, eio, i);
> +			if (ret)
> +				dev_warn(eio->hwmon, "Failed to init thermal zone for channel %d: %d=
\n", i, ret);
> +		}
> +	}
> +	for (int i =3D 0; i < sen_info[FAN].max; i++) {
> +		if (eio->fan[i].available) {
> +			ret =3D fan_thermal_init(eio->mfd, eio, i);
> +			if (ret)
> +				dev_warn(eio->hwmon, "Failed to init fan thermal %d: %d\n", i, ret);
> +	}
> +}

[Severity: Medium]
Should these thermal init loops be guarded with IS_ENABLED(CONFIG_THERMAL)?

Kconfig allows CONFIG_THERMAL=3Dn via "depends on THERMAL || THERMAL=3Dn", =
in
which case hwmon_probe() still writes CTRL_THROTTLE_HI to 60 C and performs
PMC reads before the stub thermal registration functions return -ENODEV and
emit dev_warn() for every channel.

[ ... ]

> +static struct platform_driver eio_hwmon_driver =3D {
> +	.probe  =3D hwmon_probe,
> +	.driver =3D {
> +		.name =3D "eio_hwmon",
> +	},
> +};

[Severity: High]
Are the thermal zones registered in eio->tzd[] and eio->fan_tzd[] ever
unregistered when the driver is unbound or unloaded?

thermal_zone_init() and fan_thermal_init() use the non-devm
thermal_zone_device_register_with_trips() with eio as devdata, and
eio_hwmon_driver has no .remove callback nor any devm cleanup action.  On
unbind or rmmod, devres frees eio and unmaps the module text while the
thermal zones remain live with 2-second polling active, causing a
use-after-free and crash on the next poll tick or sysfs read.

> +module_platform_driver(eio_hwmon_driver);

[Severity: Medium]
Will eio-hwmon.ko autoload when built as a module without a
MODULE_ALIAS("platform:eio_hwmon") or a platform_device_id table?

drivers/mfd/eio_core.c instantiates the child with
MFD_CELL_NAME("eio_hwmon"), so userspace module autoloading needs a matching
platform modalias.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-v=
3-v3-0-edf087ac8ae3@advantech.com?part=3D3
