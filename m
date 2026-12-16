Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E021D606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knr3ZocV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E002112592;
	Wed, 16 Dec 2026 08:41:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7C6E11259A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:41:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85F3F451F7;
 Wed, 16 Dec 2026 08:41:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1951F01562;
 Wed, 16 Dec 2026 08:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410501;
 bh=aIUzBqoTur22iRUv+D+Dy5bcI5VRk+2aQ1EQhFdK7V0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Knr3ZocVmoM+uEOGU6jlk9KfFf5ZtpfyNGCzWMbS1vg6MZdGSzbvTPhog2ENJO3K8
 w/dEwrLc/rQ5ylMYwArPYGv6S0tG60+EH6Li8bC4ZGsxMUsA6v9qrQj2aC3n9qacoC
 GF37fvEvVDTiCqYWMxeOBfM2USa2D2x52Uier2igd2dabeGYN7X1Ez6cFbE35sf2Ax
 KiOzcUnjo9HEPr0OcLSvLV/7nQqw1+Cp5j7uzHDcBpdK2Qqt7MZVaDUkRDoI4g+1QO
 x3Huw5/NsX1g8Bz5KDCFZHKkIt1bNcDcm3R2wTYoD8N1nM5Dy3pX3iV4nycdjC2bgQ
 xmiBuBtt8gv1g==
Message-ID: <sashiko-outbox-272537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/6] Input: add Jadard JD9365TX in-cell touchscreen
 driver
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com,
 lee@kernel.org
In-Reply-To: <tencent_A2E9571CB57A1CEE83CD4AFF7B9590F3C905@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_A2E9571CB57A1CEE83CD4AFF7B9590F3C905@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:41:40 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] input: jadard: zero frames emit 10 phantom touches in
  jd_report_touches()
- [Medium] input: jadard: permanent regulator enable blocks shared rail
  power-off
- [Medium] Input: jd_hw_init() clobbers resolved coord_addr on recovery
  failure
- [Medium] Input: asymmetric reset GPIO and regulator teardown in
  jadard_tp_probe()
- [Medium] Input: unbounded synchronous jd_hw_init() retries in
  jd_poll() stall workqueue
- [Medium] Input: power-on order, missing POR delay, and reset glitch in
  jadard_tp_probe()
- [Low] input: jadard: jd_poll() leaves active touches stuck on
  I2C/power failure
- [Low] input: jadard: jadard_tp_probe() silently drops valid
  poll-interval
- [Low] MAINTAINERS: JADARD JD9365TX entry is out of alphabetical order
- [Low] Input: naming conventions, manual endianness, and unused code in
  jadard_jd9365tx
- [Low] Input: missing min and max sysfs poll interval bounds in
  jadard_tp_probe()
- [Low] Input: Kconfig claims IRQ mode fallback while driver
  unconditionally polls
--

commit 2f48a544ec43ec33bd4273f5c4438295aaa5fcdf
Author: Hefei <3066883572@qq.com>

Input: add Jadard JD9365TX in-cell touchscreen driver

This commit adds a polling I2C touchscreen driver for the Jadard JD9365TX
in-cell controller, along with Kconfig, Makefile, and MAINTAINERS entries.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index fcfe563623703..e56c8811f9873 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14322,6 +14322,7 @@ M:	Hefei <3066883572@qq.com>
>  L:	linux-input@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.y=
aml
> +F:	drivers/input/touchscreen/jadard_jd9365tx.c
> =20
>  JOURNALLING FLASH FILE SYSTEM V2 (JFFS2)

[Severity: Low]
This isn't a bug, but the JADARD JD9365TX TOUCHSCREEN DRIVER section is out
of alphabetical order in MAINTAINERS.  It sits after JAILHOUSE, JFS, and JME
instead of before JAILHOUSE HYPERVISOR INTERFACE.

> diff --git a/drivers/input/touchscreen/Kconfig b/drivers/input/touchscree=
n/Kconfig
> index 9b9ae8ac3f7fd..3061aee366f91 100644
> --- a/drivers/input/touchscreen/Kconfig
> +++ b/drivers/input/touchscreen/Kconfig
> @@ -527,6 +527,18 @@ config TOUCHSCREEN_IPROC
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called bcm_iproc_tsc.
> =20
> +config TOUCHSCREEN_JADARD_JD9365TX
> +	tristate "Jadard JD9365TX in-cell touchscreen"
> +	depends on I2C
> +	help
> +	  Say Y here if you have a Jadard JD9365TX in-cell touchscreen.
> +	  The driver polls over I2C when no interrupt line is wired.

[Severity: Low]
Does the Kconfig help text match the driver implementation?

jadard_tp_probe() never inspects client->irq and always sets up polling via
input_setup_polling(), even on boards that wire the optional interrupt GPIO
documented in jadard,jd9365tx.yaml.  Either support interrupt mode when
client->irq is present or state that the driver always polls over I2C.

> diff --git a/drivers/input/touchscreen/jadard_jd9365tx.c b/drivers/input/=
touchscreen/jadard_jd9365tx.c
> new file mode 100644
> index 0000000000000..1f8936459d9cb
> --- /dev/null
> +++ b/drivers/input/touchscreen/jadard_jd9365tx.c

[ ... ]

> +static int jd_get_chip_id(struct i2c_client *client, u16 *id)
> +{
> +	u8 rbuf[2];
> +	int ret;
> +
> +	ret =3D jd_read_reg(client, JD_SOC_CHIP_ID2, rbuf, sizeof(rbuf));
> +	if (ret)
> +		return ret;
> +
> +	*id =3D (u16)((rbuf[1] << 8) | rbuf[0]);
> +	return 0;
> +}

[Severity: Low]
A few minor convention and cleanup items across this file:

Input subsystem convention prefers naming error-only variables "error" or
"err" (as jadard_tp_probe() does), while jd_get_chip_id(),
jd_resolve_coord_addr(), jd_hw_init(), and jd_poll() use "ret".

This file already includes linux/unaligned.h, so jd_read_reg() can use
put_unaligned_be32() and jd_get_chip_id() and jd_section_ready() can use
get_unaligned_le16() instead of manual byte shifts.

Finally, struct jadard_tp stores reset and poll_interval_ms even though they
are only used inside jadard_tp_probe(), i2c_set_clientdata() is never read,
and the linux/of.h and linux/slab.h includes are unused.

[ ... ]

> +	if (jd_section_ready(ts->client) && !jd_resolve_coord_addr(ts))
> +		return 0;
> +
> +	ts->coord_addr =3D JD_DEFAULT_COORD_ADDR;
> +	ts->touch_data_size =3D JD_TOUCH_DATA_SIZE;
> +	return 0;
> +}

[Severity: Medium]
Can jd_hw_init() permanently clobber a previously resolved ts->coord_addr
during runtime recovery?

Inside jd_section_ready(), a single transient I2C read error aborts the
wait loop and returns false.  jd_hw_init() then overwrites ts->coord_addr
and ts->touch_data_size with JD_DEFAULT_COORD_ADDR and returns 0.

Because 0x20011120 is readable ERAM once the backdoor is open, jd_poll()'s
retry read succeeds and never retries jd_hw_init().  On firmware whose
coordinate table is not at JD_DEFAULT_COORD_ADDR, touch input is lost or
corrupted until driver reload.

[ ... ]

> +static void jd_report_touches(struct jadard_tp *ts, const u8 *buf)
> +{
> +	u8 finger_num =3D buf[JD_FINGER_NUM_ADDR];
> +	unsigned int i;
> +
> +	/* Discard obviously invalid headers instead of clamping to max. */
> +	if (finger_num > ts->max_points)
> +		return;
> +
> +	for (i =3D 0; i < ts->max_points; i++) {
> +		const u8 *c =3D buf + JD_TOUCH_COORD_INFO_ADDR +
> +			      i * JD_FINGER_DATA_SIZE;
> +		u16 x =3D get_unaligned_be16(c);
> +		u16 y =3D get_unaligned_be16(c + 2);
> +		u8 w =3D c[4];
> +		bool down;
> +
> +		/*
> +		 * Slots are fixed; inactive contacts report 0xFFFF/0xFFFF.
> +		 * Do not gate on finger_num, or a lower slot lift drops a
> +		 * still-active higher slot.
> +		 */
> +		down =3D x !=3D 0xFFFF && y !=3D 0xFFFF &&
> +		       x <=3D ts->prop.max_x && y <=3D ts->prop.max_y;

[Severity: Medium]
Will an all-zero coordinate buffer emit 10 phantom touches at (0, 0)?

When jd_hw_init() falls back to JD_DEFAULT_COORD_ADDR before ERAM is
initialized with 0xFFFF sentinels, buf reads back as all zeroes.
finger_num =3D=3D 0 passes the header check, and down evaluates to true for=
 all
10 slots because 0 !=3D 0xFFFF and 0 <=3D max_x/max_y.

Gating down on finger_num > 0 avoids phantom contacts on zero-filled frames
while still releasing lifted lower slots when higher slots remain active.

[ ... ]

> +static void jd_poll(struct input_dev *input)
> +{
> +	struct jadard_tp *ts =3D input_get_drvdata(input);
> +	u8 buf[JD_TOUCH_DATA_SIZE];
> +	int ret;
> +
> +	ret =3D jd_read_reg(ts->client, ts->coord_addr, buf, ts->touch_data_siz=
e);
> +	if (ret) {
> +		/* Panel/power cycle drops backdoor mode; re-open it. */
> +		if (jd_hw_init(ts))
> +			return;
> +		ret =3D jd_read_reg(ts->client, ts->coord_addr, buf,
> +				  ts->touch_data_size);
> +		if (ret)
> +			return;
> +	}
> +
> +	jd_report_touches(ts, buf);
> +}

[Severity: Medium]
Can repeated jd_hw_init() retries in jd_poll() flood the I2C bus and stall
system_freezable_wq?

When the display panel is blanked or I2C fails persistently while userspace
keeps the input device open, jd_poll() runs jd_hw_init() synchronously every
16 ms with no backoff or rate limit.  If backdoor entry and chip-ID succeed
while ERAM is not ready, jd_section_ready() sleeps up to 100-150 ms across
50 I2C reads on each poll.

Because input_open_device() runs poller->poll() under input->mutex and close
or sysfs poll updates wait in cancel_delayed_work_sync() under input->mutex,
these stalls also block input lifecycle operations.

[Severity: Low]
Does jd_poll() leave active touches stuck down when I2C fails?

If the panel enters sleep or asserts reset while a finger is down,
jd_hw_init() or the retry read fails and jd_poll() returns early without
releasing active MT slots.  Those contacts stay pressed in userspace until
the controller responds again.

[ ... ]

> +static int jadard_tp_probe(struct i2c_client *client)
> +{
> +	struct device *dev =3D &client->dev;
> +	struct jadard_tp *ts;
> +	struct input_dev *input;
> +	static const char * const supplies[] =3D { "vdd", "iovcc" };
> +	u32 val;
> +	int error;
> +
> +	ts =3D devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
> +	if (!ts)
> +		return -ENOMEM;
> +
> +	ts->client =3D client;
> +	ts->max_points =3D JD_MAX_POINTS;
> +	ts->poll_interval_ms =3D JD_DEFAULT_POLL_MS;
> +	ts->touch_data_size =3D JD_TOUCH_DATA_SIZE;
> +	ts->coord_addr =3D JD_DEFAULT_COORD_ADDR;
> +
> +	error =3D devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(supplies),
> +					       supplies);
> +	if (error)
> +		return error;
> +
> +	ts->reset =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(ts->reset))
> +		return PTR_ERR(ts->reset);
> +
> +	if (ts->reset) {
> +		gpiod_set_value_cansleep(ts->reset, 1);
> +		usleep_range(10000, 11000);
> +		gpiod_set_value_cansleep(ts->reset, 0);
> +		usleep_range(20000, 21000);
> +	}
> +
> +	error =3D jd_hw_init(ts);
> +	if (error)
> +		return error;

[Severity: Medium]
Is the power-on and reset sequence safe when the touch driver powers cold
rails?

When reset-gpios is omitted (the common FPC case), jd_hw_init() runs
immediately after enabling the regulators with no power-on stabilization
delay, whereas the companion panel-viewe-jd9365tx.c waits msleep(150).

Also, supplies[] enables vdd before iovcc (opposite to
panel-viewe-jd9365tx.c and panel-jadard-jd9365da-h3.c, which enable
iovcc/vccio first), and requesting reset with GPIOD_OUT_LOW before setting
it to 1 briefly glitches an already-asserted reset line deasserted.

[Severity: Medium]
Does probe failure or driver unbind leave the reset GPIO deasserted while
vdd and iovcc are powered down?

There is no devm cleanup action to assert ts->reset before
devm_regulator_bulk_disable() disables the supplies, so LIFO devres
teardown leaves reset driven deasserted (electrically HIGH for active-low
reset) while powering off the chip, risking back-powering the IC.

Requesting reset-gpios before enabling supplies also avoids power-cycling
the regulators on -EPROBE_DEFER, and explicit regulator enable/disable
allows reverse-order power-down (devm_regulator_bulk_disable() disables in
forward order).

> +	if (!device_property_read_u32(dev, "poll-interval", &val) &&
> +	    val >=3D 8 && val <=3D 100)
> +		ts->poll_interval_ms =3D val;

[Severity: Low]
Should out-of-range DT poll-interval values be warned about or rejected
rather than silently dropped?

jadard,jd9365tx.yaml inherits the unconstrained uint32 poll-interval
property from input.yaml, so a board specifying a value below 8 ms or above
100 ms silently falls back to 16 ms with no diagnostic.

[ ... ]

> +	error =3D input_setup_polling(input, jd_poll);
> +	if (error)
> +		return error;
> +
> +	input_set_poll_interval(input, ts->poll_interval_ms);

[Severity: Low]
Should jadard_tp_probe() also call input_set_min_poll_interval() and
input_set_max_poll_interval()?

Without them, input_dev_poller_finalize() leaves poll_interval_min at 0
(allowing root to set a 1 ms poll interval via sysfs that saturates the I2C
bus) and caps poll_interval_max at the initial poll_interval_ms, rejecting
slower intervals up to 100 ms.

[ ... ]

> +static struct i2c_driver jadard_tp_driver =3D {
> +	.driver =3D {
> +		.name =3D "jadard-tp-jd9365tx",
> +		.of_match_table =3D jadard_tp_of_match,
> +	},
> +	.probe =3D jadard_tp_probe,
> +	.id_table =3D jadard_tp_id,
> +};

[Severity: Medium]
Does holding vdd and iovcc permanently enabled prevent shared panel rails
from powering off during display blanking and system suspend?

jadard_tp_probe() enables vdd and iovcc via devm_regulator_bulk_get_enable()
and jadard_tp_driver provides no PM sleep callbacks or open/close regulator
gating.  On boards where the in-cell touch controller shares vdd and iovcc
with the JD9365TX DSI panel, regulator_disable() in
panel-viewe-jd9365tx.c:jd9365tx_unprepare() can never drop the regulator
use count to zero while this driver is bound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D5
