Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B86606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRVYUV5D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D04B510E03D;
	Mon,  7 Dec 2026 18:53:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41BBB10E03D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:53:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E479242DED;
 Mon,  7 Dec 2026 18:53:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D06F1F0093B;
 Mon,  7 Dec 2026 18:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796669609;
 bh=sw+7pxxjlxkLg3WhwGJ2jI4i0vd2gFtZc5UtOg9ZT1o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YRVYUV5D6M4raXbyHp/U1+L3b29S2G7/RWbXD9Ypbug+4xcasywxX9Z+wvroZPitQ
 Ww3/5c41Ax2oUAN8aNOuR7NkwNz68/R0FTsNyKV6zr5pPniVWZuWHEV1acjzVkGOGT
 /VWD2jgddfNIYTBiX0njbpbVGeIZt/4mpP6/iDn2aUFIVqbO76MdotvUPqW77OLJMl
 GpVPkFOMmWU9sgMRP1yMl2DC21JhgMeUOIv9Gc4l6i0QfhOZuTCRW/uSzFDLEy3jm/
 DFuKLd14wUWYU8oEd/5uvwiNnKrLABDrnpk4rGWyZtLDWg4CRPjaLnGb+iXD4WQKNE
 6/QtWzDreVcWA==
Message-ID: <sashiko-outbox-254795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] i2c: add Advantech EIO I2C driver
To: "Ramiro Oliveira" <ramiro.oliveira@advantech.com>
Cc: mfd@lists.linux.dev, linux-gpio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-watchdog@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207-upstream-v3-v3-4-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
 <20261207-upstream-v3-v3-4-edf087ac8ae3@advantech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:53:29 +0000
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

Thank you for your contribution! Sashiko AI review found 31 potential
issues to consider:
- [High] i2c: eio: leaked i2c_chan->lock on early error returns in
  smb_access()
- [High] i2c: eio: uninitialized data->block[0] read in smb_access()
  block reads
- [High] i2c: eio: eio_reg_or() via regmap_update_bits() drops W1C
  clears
- [High] i2c: eio: broken STOP, repeated START, and read sequencing in
  i2c_xfer()
- [High] i2c: eio: smb_access() skips SMB_HC2_E32B setup on SMBus block
  reads
- [Medium] i2c: eio: declaration after case label in smb_access() breaks
  GNU11
- [Medium] i2c: eio: smbus_xfer() drops I2C_M_RD on I2C_SMBUS_QUICK
  reads
- [Medium] i2c: eio: smbus_xfer() rejects valid 32-byte I2C block writes
- [Medium] i2c: eio: Kconfig I2C_EIO missing select REGMAP
- [Medium] i2c: eio: smbus_xfer() ignores is_read for I2C_SMBUS_QUICK
- [Medium] i2c: eio: smbus_xfer() breaks 32-byte I2C block writes
- [Medium] i2c: eio: wait_ready() failure resets bus and clears foreign
  INUSE
- [Medium] i2c: eio: switch_i2c_mode() does not wait for SMB_HC2_SRESET
- [Medium] i2c: eio: load_i2c() unlocks pnp_mutex before
  REG_EXT_MODE_EXIT write
- [Medium] i2c: eio: load_i2c() uses unclaimed I/O ports without range
  check
- [Medium] i2c: eio: missing MODULE_ALIAS prevents automatic module
  loading
- [Medium] i2c: eio: Kconfig I2C_EIO omits select REGMAP
- [Medium] i2c: eio: non-standard fault codes break retry and spam logs
  on NACK
- [Medium] i2c: eio: wait_bus_free() busy-waits up to 20 ms via
  fsleep(1)
- [Medium] i2c: eio: polling loops check timeout before register read
  and return -ETIME
- [Medium] i2c: eio: wait_bus_free() busy-waits in udelay(1) on shared
  regmap spinlock
- [Medium] i2c: eio: linear fsleep(cnt++) loops cause per-byte busy-wait
  and wakeup storms
- [Medium] i2c: eio: 10 ms I2C_TIMEOUT is shorter than valid SMBus block
  transfers
- [Medium] i2c: eio: smb_access() skips reading reply for
  I2C_SMBUS_BLOCK_PROC_CALL
- [Medium] i2c: eio: set_freq() truncating division overclocks bus above
  requested freq
- [Medium] mfd: eio_probe() checks devm_ioport_map() with IS_ERR()
  instead of NULL
- [Medium] i2c: read_data() and clr_inuse() mishandle W1C SMB_HS_INUSE
  semaphore
- [Low] i2c: eio: deprecated master_xfer, empty probe success, wrong
  commit msg
- [Low] i2c: eio: SMBus word transfers use data->block instead of
  data->word
- [Low] i2c: eio: eio_i2c_probe() retains unused devm_kzalloc() channel
  structs
- [Low] i2c: eio: dereference of data before NULL check in smbus_xfer()
--

commit c5e850012fd6f34ce5ec5ff9d394d1dd60e954e9
Author: Ramiro Oliveira <ramiro.oliveira@advantech.com>

i2c: add Advantech EIO I2C driver

This commit adds an I2C and SMBus controller driver for Advantech EIO
embedded controllers as a child of the eio_core MFD driver, discovering up
to four channels via Super-I/O PNP registers.

> diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
> index b49fd8bc59bef..ec326cc68276d 100644
> --- a/drivers/i2c/busses/Kconfig
> +++ b/drivers/i2c/busses/Kconfig
> @@ -660,6 +660,12 @@ config I2C_DIGICOLOR
>  	  This driver can also be built as a module.  If so, the module
>  	  will be called i2c-digicolor.
> =20
> +config I2C_EIO
> +	tristate "Advantech EIO I2C bus"
> +	depends on MFD_EIO
> +	help
> +	  Say Y or M to build support for Advantech EIO I2C block.

[Severity: Medium]
Should I2C_EIO select REGMAP?  Neither MFD_EIO nor I2C selects REGMAP or
REGMAP_MMIO, so a minimal or randconfig build with CONFIG_REGMAP=3Dn compil=
es
i2c-eio.c against the disabled stubs where dev_get_regmap() returns NULL and
eio_i2c_probe() always fails with -ENODEV.  MFD_EIO also needs select
REGMAP_MMIO so devm_regmap_init_mmio() links.

[Severity: Medium]
Without select REGMAP on I2C_EIO, every regmap_read(), regmap_write(), and
regmap_update_bits() call in i2c-eio.c compiles to the CONFIG_REGMAP=3Dn
stubs in include/linux/regmap.h that emit WARN_ONCE() and return -EINVAL
whenever no unrelated driver enables CONFIG_REGMAP.

> diff --git a/drivers/i2c/busses/i2c-eio.c b/drivers/i2c/busses/i2c-eio.c
> new file mode 100644
> index 0000000000000..8e3f90789d2a7
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-eio.c

[ ... ]

> +#define I2C_TIMEOUT		(10 * USEC_PER_MSEC)

[Severity: Medium]
Is 10 ms long enough for a 32-byte SMBus block transfer?  set_freq() accepts
frequencies down to 8 kHz, and smb_access() waits for the entire block
transaction in one wait_busy() call; a 32-byte block read takes ~324 SCL
cycles (~10.8 ms at 30 kHz, ~40.5 ms at 8 kHz), and SMBus allows up to 25 ms
of slave clock stretching even at 100 kHz.

[ ... ]

> +static int wait_busy(struct eio_i2c_chan *i2c_chan)
> +{
> +	ktime_t time_end =3D ktime_add_us(ktime_get(), I2C_TIMEOUT);
> +	unsigned int reg =3D eio_chan_reg(i2c_chan, I2C_REG_STAT, SMB_REG_HS);
> +	unsigned int target =3D eio_chan_reg(i2c_chan, I2C_STAT_BUSY, SMB_HS_BU=
SY);
> +	unsigned int val;
> +	int cnt =3D 0;
> +
> +	do {
> +		fsleep(cnt++);
> +
> +		if (ktime_after(ktime_get(), time_end)) {
> +			dev_err(eio_dev(i2c_chan), "Wait I2C bus busy timeout\n");
> +			return -ETIME;
> +		}
> +
> +		if (eio_reg_read(i2c_chan, reg, &val))
> +			return -EIO;
> +
> +	} while (val & target);
> +
> +	return 0;
> +}

[Severity: Medium]
Can wait_busy() and the other five polling loops (reset_bus(),
wait_bus_free(), bus_stop(), wait_write_done(), and read_data()) report
spurious timeouts when preempted?  Each checks ktime_after() before calling
eio_reg_read(), so a thread preempted past time_end fails without a final
status read; regmap_read_poll_timeout() avoids this race.  Also, these
timeouts return -ETIME instead of -ETIMEDOUT, and i2c_xfer() returns -EINVAL
instead of -EAFNOSUPPORT for I2C_M_TEN, contrary to
Documentation/i2c/fault-codes.rst.

[Severity: Medium]
Does the linear fsleep(cnt++) ramp in wait_busy(), reset_bus(), bus_stop(),
wait_write_done(), and read_data() cause unnecessary busy-waiting and timer
wakeups?  For cnt 0..10, fsleep() busy-waits 55 us in udelay() with 11
IRQ-disabled parent regmap spinlock acquisitions on every single I2C byte
(a byte at 100 kHz takes ~90 us), and then sleeps in +1 us steps causing
dozens of hrtimer wakeups per byte at lower frequencies.

[ ... ]

> +static int wait_bus_free(struct eio_i2c_chan *i2c_chan)
> +{
> +	ktime_t time_end =3D ktime_add_us(ktime_get(), I2C_TIMEOUT);
> +	unsigned int val;
> +	int cnt =3D 1;
> +
> +	/* Wait if channel is resetting */
> +	do {
> +		fsleep(cnt);

[Severity: Medium]
Does wait_bus_free() busy-spin the CPU for up to 20 ms?  cnt is never
incremented from 1 in either loop, and fsleep(1) always calls udelay(1)
instead of sleeping despite running in process context under i2c_chan->lock.

[Severity: Medium]
Since the parent regmap in eio_core uses regmap_mmio (fast_io =3D true), do=
es
this 1 us udelay() loop repeatedly contend on the shared parent
eio->map->spinlock with interrupts disabled?  Using regmap_read_poll_timeou=
t()
with a sleeping interval avoids IRQ-off latency spikes and spinlock
contention across all sibling EIO MFD subdrivers.

[ ... ]

> +static int clr_inuse(struct eio_i2c_chan *i2c_chan)
> +{
> +	if (is_i2c(i2c_chan))
> +		return eio_reg_write(i2c_chan, I2C_REG_SEM, I2C_SEM_INUSE);
> +
> +	return eio_reg_or(i2c_chan, SMB_REG_HS, SMB_HS_INUSE);
> +}

[Severity: High]
Can eio_reg_or() drop write-1-to-clear register clears?  eio_reg_or() calls
regmap_update_bits(), and the parent regmap_mmio leaves force_write_field
false, so _regmap_update_bits() skips _regmap_write() whenever tmp =3D=3D o=
rig:

drivers/base/regmap/regmap.c:_regmap_update_bits() {
    ...
	tmp =3D orig & ~mask;
	tmp |=3D val & mask;

	if (force_write || (tmp !=3D orig) || map->force_write_field) {
		ret =3D _regmap_write(map, reg, tmp);
    ...
}

When SMB_HS_INUSE is set in hardware, clr_inuse() sees tmp =3D=3D orig and =
never
clears the semaphore, causing the next wait_bus_free() to time out.  The
same issue makes eio_reg_or(..., 0) in wait_write_done() and read_data() a
complete no-op so TXDONE/NAK_ERR stay latched across multi-byte writes, and
wait_write_done() also returns early without clearing status when no_ack is
set.  Direct eio_reg_write() should be used for W1C clears.

[ ... ]

> +static void switch_i2c_mode(struct eio_i2c_chan *i2c_chan, bool on)
> +{
> +	u32 tmp;
> +
> +	if (is_i2c(i2c_chan))
> +		return;
> +
> +	if (eio_reg_read(i2c_chan, SMB_REG_HC2, &tmp))
> +		return;
> +
> +	eio_reg_write(i2c_chan, SMB_REG_HC2,
> +		      on ? (tmp | SMB_HC2_I2C_EN | SMB_HC2_SRESET)
> +		      : (tmp & ~SMB_HC2_I2C_EN));
> +}

[Severity: Medium]
Should switch_i2c_mode() wait for SMB_HC2_SRESET to clear before returning?
reset_bus() and wait_bus_free() both poll SMB_HC2_SRESET until it
self-clears, whereas i2c_xfer() immediately writes SMB_REG_HC and
SMB_REG_HADDR after calling switch_i2c_mode(i2c_chan, true).

[ ... ]

> +	/* clear status */
> +	eio_reg_write(i2c_chan, stat, val);

[Severity: Medium]
On SMBus channels in I2C mode, does writing raw val back to SMB_REG_HS
prematurely release the W1C SMB_HS_INUSE semaphore mid-transfer?  When the
final read byte clears SMB_HS_INUSE to 0, i2c_clear() at i2c_xfer() exit
reads SMB_REG_HS (re-acquiring SMB_HS_INUSE in hardware while writing bit 6
clear) and clr_inuse() then skips the write via regmap_update_bits(),
leaving SMB_HS_INUSE stuck asserted so the next transfer times out in
wait_bus_free().  Masking out SMB_HS_INUSE during mid-transfer clears and
using eio_reg_write() in clr_inuse() avoids this.

[ ... ]

> +	pre1 =3D (u8)(CHIP_CLK / speed);
> +	pre2 =3D (u8)((speed / freq) - 1);

[Severity: Medium]
Does truncating division in set_freq() overclock the I2C bus above the
requested frequency?  For 400 kHz Fast Mode (speed =3D 2500 kHz), 2500 / 400
truncates to 6, setting pre2 =3D 5 and producing 416.67 kHz instead of stay=
ing
at or below 400 kHz; DIV_ROUND_UP(speed, freq) - 1 avoids exceeding the
limit.  In get_freq(), pre1 is also read from hardware and then ignored.

[ ... ]

> +	case I2C_SMBUS_WORD_DATA:
> +		dev_dbg(eio_dev(i2c_chan), "I2C_SMBUS_WORD_DATA\n");
> +		if (!is_read) {
> +			eio_reg_write(i2c_chan, SMB_REG_HD0, data->block[0]);
> +			eio_reg_write(i2c_chan, SMB_REG_HD1, data->block[1]);
> +		}
> +		break;

[Severity: Low]
Will I2C_SMBUS_WORD_DATA and I2C_SMBUS_PROC_CALL transfers in smb_access()
and smbus_xfer() byte-swap 16-bit values on big-endian hosts?  Accessing
data->word & 0xff and data->word >> 8 (and reconstructing data->word =3D v0=
 |
(v1 << 8) on reads) avoids relying on host endianness in union
i2c_smbus_data.

> +	case I2C_SMBUS_BLOCK_DATA:
> +		dev_dbg(eio_dev(i2c_chan), "I2C_SMBUS_BLOCK_DATA\n");
> +		if (is_read)
> +			break;
> +
> +		if (data->block[0] > I2C_SMBUS_BLOCK_MAX)
> +			return -EPROTO;

[Severity: High]
Does breaking early on I2C_SMBUS_BLOCK_DATA reads leave the 32-byte FIFO
disabled or misaligned?  SMB_HC2_E32B is never enabled anywhere during probe
or read setup, so reading SMB_REG_HBLOCK after wait_busy() without toggling
SMB_HC2_E32B can return corrupted block data.

[Severity: High]
Do the eight bare return statements in smb_access() leak i2c_chan->lock?
This return, the same -EPROTO checks on I2C_SMBUS_BLOCK_PROC_CALL and
I2C_SMBUS_BLOCK_DATA reads, and the five eio_reg_read() error returns on
SMB_REG_HD0/HD1 all bypass the exit label, leaving i2c_chan->lock
permanently held and SMB_REG_HS/SMB_REG_HS2 uncleared so the next transfer
on that channel deadlocks forever.

[ ... ]

> +	if (st1 & SMB_HS_FAILED) {
> +		dev_err(eio_dev(i2c_chan), "HS FAILED\n");
> +		ret =3D -EIO;
> +	} else if (st1 & SMB_HS_ARL_ERR) {
> +		dev_err(eio_dev(i2c_chan), "ARL FAILED\n");
> +		ret =3D -EIO;
> +	} else if (st2 & SMB_HS2_TO_ERR) {
> +		dev_err(eio_dev(i2c_chan), "timeout\n");
> +		ret =3D -ETIME;
> +	} else if (st2 & SMB_HS2_NACK_ERR) {
> +		dev_err(eio_dev(i2c_chan), "NACK err\n");
> +		ret =3D -EIO;
> +	} else if (st2 & SMB_HS2_PEC_ERR) {
> +		dev_err(eio_dev(i2c_chan), "PEC err\n");
> +		ret =3D -EIO;
> +	}

[Severity: Medium]
Should these status errors use the standard I2C fault codes from
Documentation/i2c/fault-codes.rst?  Returning -EIO instead of -EAGAIN on
SMB_HS_ARL_ERR prevents __i2c_smbus_xfer() from retrying arbitration loss;
NACK should return -ENXIO (without dev_err(), which floods dmesg during
i2cdetect probing), PEC error should return -EBADMSG, and timeout should
return -ETIMEDOUT.

[ ... ]

> +	case I2C_SMBUS_BLOCK_DATA:
> +		unsigned int tmp;
> +
> +		if (!is_read)
> +			break;
> +
> +		dev_dbg(eio_dev(i2c_chan), "I2C_SMBUS_BLOCK_DATA\n");
> +
> +		if (data->block[0] > I2C_SMBUS_BLOCK_MAX)
> +			return -EPROTO;
> +
> +		eio_reg_read(i2c_chan, SMB_REG_HD0, (unsigned int *)&len);
> +		len =3D min(len, I2C_SMBUS_BLOCK_MAX);
> +		data->block[0] =3D len;
> +
> +		for (i =3D 1; i <=3D len; i++) {
> +			eio_reg_read(i2c_chan, SMB_REG_HBLOCK, &tmp);
> +			data->block[i] =3D (u8)tmp;
> +		}
> +		break;
> +	case I2C_SMBUS_BLOCK_PROC_CALL:
> +		break;

[Severity: Medium]
Does declaring unsigned int tmp directly after the case label break builds
under -std=3Dgnu11 on GCC 8.1 through 10.x?  Labels before declarations are=
 a
C23 feature, and this also shadows the outer int tmp in smb_access().

[Severity: High]
Does the I2C_SMBUS_BLOCK_DATA read path inspect uninitialized caller stack
memory in data->block[0]?  Callers such as __i2c_smbus_read_block_data()
leave data->block uninitialized on reads, so checking data->block[0] >
I2C_SMBUS_BLOCK_MAX before reading SMB_REG_HD0 spuriously fails valid reads
with -EPROTO (and hits the mutex leak above).  After reading SMB_REG_HD0,
eio_reg_read() errors on SMB_REG_HD0 and SMB_REG_HBLOCK are ignored, and an
out-of-range hardware length (0 or > I2C_SMBUS_BLOCK_MAX) should return
-EPROTO rather than being clamped.

[Severity: Medium]
Does case I2C_SMBUS_BLOCK_PROC_CALL return 0 without reading back the slave
reply?  __i2c_smbus_xfer() does not filter against functionality(), so
callers can reach this path, launch a live bus transaction, and get back
their unmodified outbound data; if unsupported, returning -EOPNOTSUPP before
touching hardware lets i2c-core fall back to emulation.

[ ... ]

> +	ret =3D wait_ready(i2c_chan);
> +	if (ret)
> +		goto exit;

[Severity: Medium]
When wait_ready() fails because wait_bus_free() timed out waiting on another
master (such as EC firmware or BIOS), does jumping to exit reset the
controller and release that foreign master's INUSE semaphore?  i2c_xfer()
calls reset_bus(), i2c_clear(), and clr_inuse(), and smb_access() writes
0xFF to SMB_REG_HS and SMB_REG_HS2 on the same failure path; both should
only unlock i2c_chan->lock and return when bus ownership was never acquired.

[ ... ]

> +		//if (!msgs[msg].len)
> +		//	goto exit;
> +
> +		if (is_read)
> +			ret =3D eio_trigger_read(i2c_chan, (u32 *)&dummy);
> +
> +		/* Transmit all messages */
> +		for (data =3D 0; data < msgs[msg].len; data++) {
> +			if (msgs[msg].flags & I2C_M_RD) {
> +				bool last =3D (msgs[msg].len =3D=3D data + 1);
> +
> +				if (last)
> +					let_stop(i2c_chan);
> +
> +				ret =3D read_data(i2c_chan, &msgs[msg].buf[data]);
> +				dev_dbg(eio_dev(i2c_chan), "I2C read[%d] =3D %x\n",
> +					data, msgs[msg].buf[data]);
> +
> +				/* Don't stop twice */
> +				if (last && ret =3D=3D 0)
> +					break;
> +			} else {
> +				ret =3D write_data(i2c_chan, msgs[msg].buf[data], no_ack);
> +				dev_dbg(eio_dev(i2c_chan), "I2C write[%d] =3D %x\n",
> +					data, msgs[msg].buf[data]);
> +			}
> +			if (ret)
> +				goto exit;
> +		}
> +	}
> +
> +	if (!ret)
> +		ret =3D bus_stop(i2c_chan);

[Severity: High]
Does i2c_xfer() issue STOP twice on every read and zero-length message?  The
break on (last && ret =3D=3D 0) only exits the inner data loop, so execution
still falls through to bus_stop() after let_stop() was already called.
In addition, last does not check msg =3D=3D nmsgs - 1 so intermediate reads=
 emit
STOP instead of Repeated START, zero-length reads still trigger
eio_trigger_read(), 1-byte reads start clocking byte 0 before let_stop() is
set, and errors from eio_trigger_read() are overwritten without being
checked.

[ ... ]

> +	case I2C_SMBUS_QUICK:
> +		dev_dbg(eio_dev(i2c_chan), "I2C_SMBUS_QUICK on I2C\n");
> +		nmsgs =3D 1;
> +		break;

[Severity: Medium]
Does smbus_xfer() drop I2C_M_RD for I2C_SMBUS_QUICK reads?  msgs[0].flags is
initialized with I2C_M_RD cleared and never updated here when is_read is
true, so quick reads always transmit R/W=3D0 instead of R/W=3D1 on the wire.

[Severity: Medium]
Because the R/W bit carries the 1-bit Quick Command payload, ignoring
is_read on I2C_SMBUS_QUICK sends a write bit during quick-read probes such
as i2cdetect on EIO_I2C0 and EIO_I2C1.

[ ... ]

> +	case I2C_SMBUS_I2C_BLOCK_DATA:
> +	case I2C_SMBUS_I2C_BLOCK_BROKEN:
> +		dev_dbg(eio_dev(i2c_chan), "I2C_SMBUS_I2C_BLOCK_(DATA/BROKEN) on I2C l=
en=3D%d\n",
> +			data->block[0]);
> +		if (!data)
> +			return -EINVAL;
> +		msgs[0].len =3D is_read ? 1 : data->block[0] + 1;
> +		msgs[1].len =3D data->block[0];
> +		msgs[1].buf =3D data->block + 1;
> +		if (msgs[0].len > I2C_SMBUS_BLOCK_MAX ||
> +		    msgs[1].len > I2C_SMBUS_BLOCK_MAX)
> +			return -EINVAL;

[Severity: Low]
This dev_dbg() dereferences data->block[0] immediately before the if (!data)
check.  Current callers never pass NULL for I2C block transfers, but the
inverted guard will trip static analyzers and should either move after the
check or drop the redundant check.

[Severity: Medium]
Does this bounds check reject valid 32-byte I2C block writes?  For a write,
msgs[0].len is data->block[0] + 1 (command byte plus payload), so a 32-byte
write has msgs[0].len =3D=3D 33 > I2C_SMBUS_BLOCK_MAX and fails with -EINVA=
L.

[Severity: Medium]
Could smbus_xfer() rely on i2c-core's i2c_smbus_xfer_emulated() instead of
reimplementing SMBus-over-I2C emulation?  Leaving .smbus_xfer NULL on I2C
channels (or returning -EOPNOTSUPP for unsupported SMBus sizes) would also
avoid the 32-byte write bug above and the missing I2C_SMBUS_I2C_BLOCK_BROKEN
check in the !is_i2c() dispatch at the top of smbus_xfer().

[ ... ]

> +	base =3D (base_hi << 8) | base_lo;
> +	if (base =3D=3D 0xFFFF || base =3D=3D 0) {
> +		dev_dbg(dev, "i2c[%d] base addr=3D%#x (not in-use)\n", id, base);
> +		return -ENODEV;
> +	}
> +
> +	dev_dbg(dev, "i2c[%d] base addr=3D%#x\n", id, base);
> +
> +	/* Bind channel (no per-chan dev) */
> +	i2c_chan->base =3D (u16)base;

[Severity: Medium]
Should load_i2c() claim the discovered I/O port range with
devm_request_region() and validate its bounds?  The parent regmap in
eio_core only maps ports 0x000..0x49A via devm_ioport_map() and does not
reserve channel ports, so any firmware-configured base above 0x485 would
access outside the mapped window and any channel could collide with other
drivers.

[ ... ]

> +exit:
> +	/* Make sure EXIT runs if access fails */
> +	dev_err(dev, "error read/write I2C[%d] IO port\n", id);
> +	mutex_unlock(eio_i2c->pnp_mutex);
> +	regmap_write(map, REG_PNP_INDEX, REG_EXT_MODE_EXIT);
> +	return -EIO;
> +}

[Severity: Medium]
Should regmap_write(map, REG_PNP_INDEX, REG_EXT_MODE_EXIT) run before
mutex_unlock(eio_i2c->pnp_mutex)?  Releasing the mutex first allows
concurrent eio_dev->mutex holders to race on the shared PNP index port.
Reaching directly into the parent's private eio_dev->mutex field could also
be avoided with a helper in eio_core.

> +static const struct i2c_algorithm algo =3D {
> +	.smbus_xfer	=3D smbus_xfer,
> +	.master_xfer	=3D i2c_xfer,
> +	.functionality	=3D functionality,
> +};

[Severity: Low]
Can this use .xfer instead of the deprecated .master_xfer callback?  There
are also a few minor cleanups worth addressing: eio_i2c_probe() returns 0
even when zero channels are found, the commit message mentions PMC
operations that this driver never uses, SMB_REG_HC2 is defined twice, the
adapter add debug log prints ch instead of ch & 1, and commented-out code
remains in i2c_xfer() and smbus_xfer().

[ ... ]

> +	eio_i2c->regmap =3D dev_get_regmap(dev->parent, NULL);

[Severity: Medium]
In commit "mfd: add Advantech EIO driver", eio_probe() checks
devm_ioport_map() with IS_ERR(iomem) instead of !iomem even though
devm_ioport_map() returns NULL on failure.  If devm_ioport_map() fails,
eio_core registers a regmap backed by a NULL base pointer that i2c-eio
retrieves here, causing bad I/O accesses or a NULL pointer dereference on
subsequent regmap operations.

[ ... ]

> +		i2c_chan =3D devm_kzalloc(dev, sizeof(*i2c_chan), GFP_KERNEL);
> +		if (!i2c_chan) {
> +			ret =3D -ENOMEM;
> +			break;
> +		}
> +
> +		i2c_chan->parent =3D eio_i2c;
> +		mutex_init(&i2c_chan->lock);
> +
> +		if (load_i2c(dev, ch, i2c_chan)) {
> +			dev_dbg(dev, "No %s%d!\n", (ch < EIO_SMB0) ? "I2C" : "SMBus", ch & 1);
> +			continue;
> +		}

[Severity: Low]
When load_i2c() fails for an absent channel, should this call
devm_kfree(dev, i2c_chan) before continuing so unused struct eio_i2c_chan
allocations are not retained until driver unbind?

[ ... ]

> +static struct platform_driver eio_i2c_driver =3D {
> +	.probe  =3D eio_i2c_probe,
> +	.remove =3D eio_i2c_remove,
> +	.driver =3D {
> +		.name =3D "i2c_eio",
> +	},
> +};
> +
> +module_platform_driver(eio_i2c_driver);
> +
> +MODULE_AUTHOR("Wenkai Chung <wenkai.chung@advantech.com.tw>");
> +MODULE_AUTHOR("Ramiro Oliveira <ramiro.oliveira@advantech.com>");
> +MODULE_DESCRIPTION("I2C driver for Advantech EIO embedded controller");
> +MODULE_LICENSE("GPL");
> +MODULE_SOFTDEP("pre: eio_core");

[Severity: Medium]
Is MODULE_ALIAS("platform:i2c_eio") (or a platform_device_id table with
MODULE_DEVICE_TABLE) missing?  Without it, udev cannot automatically load
i2c-eio.ko when CONFIG_I2C_EIO=3Dm and eio_core registers the i2c_eio MFD
cell.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-v=
3-v3-0-edf087ac8ae3@advantech.com?part=3D4
