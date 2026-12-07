Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CC0606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCTLGhd6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15F2810E29F;
	Mon,  7 Dec 2026 17:47:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10AC810E29F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:47:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1C523600E9;
 Mon,  7 Dec 2026 17:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB18A1F00936;
 Mon,  7 Dec 2026 17:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796665630;
 bh=UbPW6DyMT7RLZlWux6cvJ6/rKcUCz/UX8CUcmTf9itk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TCTLGhd6dlzDwYg1NXuKht/EtoUPb30hKdcXb6DNpVRyNRM/ssyoluZlYkmlpvkw2
 ZJvrqNjsfHWrm3URxAjGSmzfU7GrLfRZoz+Ip0NyAOpp1xljLNV6+Lb4k4bP6702/F
 gbgaDzSOZrU6oPCSReWQSg5eLbI7C4GFqsq/VLfgI1jh1k5xAxRRPZaFgnUOFmZnkv
 t0YEz8jIKuPO7PGeUHiPUXxV2Scb8wfl0fI4C1Namvzz7/AcaR2Znmlur8TIA4y3wN
 FEgTpVnCjfxPzxMUiKCDTkUPVj8oeLHyBjjkEvHFax/Zcpf4Pd54ancaYFk8dOQVzh
 pHvZIofI+Gq/A==
Message-ID: <sashiko-outbox-254647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] mfd: add Advantech EIO driver
To: "Ramiro Oliveira" <ramiro.oliveira@advantech.com>
Cc: mfd@lists.linux.dev, linux-gpio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-watchdog@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207-upstream-v3-v3-1-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
 <20261207-upstream-v3-v3-1-edf087ac8ae3@advantech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:47:00 +0000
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

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] mfd: eio: missing REGMAP_MMIO select and platform dependencies
  in Kconfig
- [High] mfd: eio: IS_ERR() used instead of NULL check on
  devm_ioport_map()
- [Medium] mfd: eio: unconditional ISA probing writes raw I/O ports
  without DMI/ACPI
- [Medium] mfd: eio: uninitialized eio->pmc[0] accessed when only chip 1
  is detected
- [Medium] mfd: eio: leaked PnP I/O port regions for absent chips in
  eio_init()
- [Medium] mfd: eio: bad PMC I/O port validation, region size, and log
  in get_pmc_port()
- [Medium] mfd: eio: get_pmc_port() requests 2-byte I/O regions for
  1-byte PMC ports
- [Medium] mfd: eio: pmc_clear() checks IBF instead of OBF before
  draining data port
- [Medium] mfd: eio: world-readable board_serial and uncached PMC I/O
  contention in info_show()
- [Medium] mfd: eio_core: port-0 regmap hits bad_io_access() and lacks
  PMC port bounds
- [Low] mfd: eio: commit subject does not follow MFD subsystem format
- [Low] mfd: eio: get_pmc_port() logs pmc->data instead of pmc->cmd on
  error
- [Low] mfd: eio: undocumented sysfs ABI, header namespace pollution,
  and signed counter format
- [Low] mfd: eio: private PMC_DEVICE_ATTR_RO macro exposed in public
  header
- [Low] mfd: eio_core_pmc_wait() unused export and undocumented PMC API
  locking
--

commit 6108edd6b0d40e3d19a45bd08a8c5279fa253b38
Author: Ramiro Oliveira <ramiro.oliveira@advantech.com>

mfd: add Advantech EIO driver

This commit adds the core MFD driver for Advantech EIO embedded controllers,
providing PMC register access, sysfs board information attributes, and child
device registration for subdrivers.

> mfd: add Advantech EIO driver

[Severity: Low]
MFD subsystem commit subjects follow the "mfd: <driver>: <Capitalized
description>" format (for example, "mfd: eio: Add Advantech EIO core
driver").

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 81b5cb566996a..1e5045f28bf8c 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -548,6 +548,17 @@ config MFD_DLN2
>  	  etc. must be enabled in order to use the functionality of
>  	  the device.
> =20
> +config MFD_EIO
> +	tristate "Advantech EIO core"
> +	select ISA_BUS_API
> +	select MFD_CORE

[Severity: High]
Does MFD_EIO fail to build or link when REGMAP_MMIO is not already selected?

eio_probe() unconditionally calls devm_regmap_init_mmio(), which has no stub
when CONFIG_REGMAP is disabled and expands to __devm_regmap_init_mmio_clk()
from regmap-mmio.o (built only under CONFIG_REGMAP_MMIO).  MFD_EIO should
select REGMAP_MMIO.

In addition, ISA_BUS_API carries no architecture or I/O-port dependencies,
allowing MFD_EIO to be enabled on non-x86 or !CONFIG_HAS_IOPORT_MAP builds
where devm_ioport_map() returns NULL; should this also depend on
HAS_IOPORT_MAP and (X86 || COMPILE_TEST)?

> diff --git a/drivers/mfd/eio_core.c b/drivers/mfd/eio_core.c
> new file mode 100644
> index 0000000000000..c81cbba6f9188
> --- /dev/null
> +++ b/drivers/mfd/eio_core.c

[ ... ]

> +static const struct regmap_config pnp_regmap_config =3D {
> +	.name =3D "eio_core",
> +	.reg_bits =3D 16,
> +	.val_bits =3D 8,
> +	.volatile_table =3D &volatile_regs,
> +	.io_port =3D true,
> +	.cache_type =3D REGCACHE_NONE,
> +};

[Severity: Medium]
Can reading the regmap debugfs registers file trigger a bad_io_access()
WARN(1) splat on x86?

pnp_regmap_config leaves max_register, rd_table, and readable_reg unset, so
regmap_readable(map, 0) is true and regmap_debugfs_init() creates the
registers file.  Because eio_probe() maps I/O ports starting at port 0
(devm_ioport_map(dev, 0, EIO_SUB_PNP_DATA + 1)), reading offset 0 invokes
ioread8((void __iomem *)PIO_OFFSET), which fails the port > PIO_OFFSET check
in lib/iomap.c:IO_COND() and calls bad_io_access().

Also, get_pmc_port() does not validate hardware-reported PMC port addresses
against the EIO_SUB_PNP_DATA + 1 mapping length (or against 0 and 0xFFFF).
Mapping only the requested PnP and PMC port regions individually, or setting
rd_table/wr_table and validating the PMC ports, would avoid both issues.

[ ... ]

> +		val =3D get_unaligned_le32(str);
> +
> +		if (attrs[i].type =3D=3D HEX)
> +			return sysfs_emit(buf, "0x%08X\n", val);
> +
> +		if (attrs[i].type =3D=3D NUMBER)
> +			return sysfs_emit(buf, "%d\n", val);

[Severity: Low]
Should val be u32 and formatted with "%u\n" for NUMBER attributes
(boot_count and powerup_hour) so values with bit 31 set are not printed as
negative numbers?

Also, the 17 new sysfs attributes are not documented under
Documentation/ABI/testing/, include/linux/mfd/eio.h exposes unnamespaced
types and an unused enum eio_rw_operation (OPERATION_READ / OPERATION_WRITE)
alongside PMC_DEVICE_ATTR_RO(), and the exported PMC helpers lack
locking/context documentation.

[ ... ]

> +PMC_DEVICE_ATTR_RO(board_name);
> +PMC_DEVICE_ATTR_RO(board_serial);

[Severity: Medium]
Should board_serial be restricted to mode 0400 rather than world-readable
0444?

PMC_DEVICE_ATTR_RO() expands to DEVICE_ATTR_RO() (0444), exposing the board
serial number to unprivileged local users, unlike drivers/firmware/dmi-id.c
which restricts board_serial to 0400.

In addition, every sysfs read in info_show() performs an uncached multi-byte
polled PMC transaction (up to 26 payload bytes for firmware_build) while
holding eio->mutex, allowing unprivileged users to contend with child drive=
rs
such as eio_wdt.  Caching static board and firmware strings at probe time
would avoid repeated PMC I/O.

[ ... ]

> +static void pmc_clear(struct device *dev, int id)
> +{
> +	struct eio_dev *eio =3D dev_get_drvdata(dev);
> +	unsigned int val;
> +
> +	/* Check if input buffer blocked */
> +	if ((pmc_read_status(dev, id) & EIO_PMC_STATUS_IBF) =3D=3D 0)
> +		return;
> +
> +	/* Read out previous garbage */
> +	if (regmap_read(eio->map, eio->pmc[id].data, &val))
> +		dev_err(dev, "Error pmc clear\n");
> +
> +	usleep_range(10, 100);
> +}

[Severity: Medium]
Should pmc_clear() check EIO_PMC_STATUS_OBF instead of EIO_PMC_STATUS_IBF?

Reading eio->pmc[id].data drains the EC-to-host output buffer (OBF), not the
host-to-EC input buffer (IBF).  When stale unread data sits in the output
buffer with IBF clear, pmc_clear() returns early without draining it, so the
next pmc_read_data() consumes the stale byte and desynchronizes the PMC
command/response stream.

> +int eio_core_pmc_wait(struct device *dev, int id, enum eio_pmc_wait wait)
> +{
> +	struct eio_dev *eio =3D dev_get_drvdata(dev);
> +	uint val;
> +	int timeout =3D DEFAULT_TIMEOUT;
> +
> +	if (wait =3D=3D PMC_WAIT_INPUT)
> +		return regmap_read_poll_timeout(eio->map, eio->pmc[id].status,
> +						val, (val & EIO_PMC_STATUS_IBF) =3D=3D 0,
> +						SLEEP_MAX, timeout);
> +	return regmap_read_poll_timeout(eio->map,
> +					eio->pmc[id].status, val,
> +					(val & EIO_PMC_STATUS_OBF) !=3D 0,
> +					SLEEP_MAX, timeout);
> +}
> +EXPORT_SYMBOL_GPL(eio_core_pmc_wait);
> +
> +int eio_core_pmc_operation(struct device *dev, struct pmc_op *op)
> +{
> +	struct eio_dev *eio =3D dev_get_drvdata(dev);
> +	u8 i;
> +	int ret;
> +	bool reading =3D op->cmd & EIO_FLAG_PMC_READ;
> +
> +	mutex_lock(&eio->mutex);

[Severity: Low]
Does eio_core_pmc_wait() need to be exported?

Nothing outside drivers/mfd/eio_core.c calls it, and exporting it exposes an
unlocked helper that relies on callers holding eio->mutex without asserting
lockdep_assert_held(&eio->mutex); making it static avoids that.  Also,
eio_core_pmc_operation() (and any exported PMC helper) should document its
locking and sleepable-context requirements since it sleeps on eio->mutex,
usleep_range(), and regmap_read_poll_timeout().

[ ... ]

> +	/* Get PMC data port */
> +	ret =3D eio_pnp_read(dev, port, EIO_IOBA0H, &high);
> +	if (ret)
> +		return ret;
> +	ret =3D eio_pnp_read(dev, port, EIO_IOBA0L, &low);
> +	if (ret)
> +		return ret;
> +	pmc->data =3D (high << 8) | low;
> +
> +	/* Get PMC cmd */
> +	ret =3D eio_pnp_read(dev, port, EIO_IOBA1H, &high);
> +	if (ret)
> +		return ret;
> +	ret =3D eio_pnp_read(dev, port, EIO_IOBA1L, &low);
> +	if (ret)
> +		return ret;
> +	pmc->cmd =3D (high << 8) | low;

[Severity: Medium]
Should get_pmc_port() validate pmc->data and pmc->cmd before using them?

Unprogrammed values (0 or 0xFFFF) or port addresses beyond the
EIO_SUB_PNP_DATA + 1 mapping length are accepted without checking.  Below,
get_pmc_port() also requests 2-byte regions for single-byte ports and logs
pmc->data instead of pmc->cmd on failure.

[ ... ]

> +	/* Make sure IO ports are not occupied */
> +	if (!devm_request_region(dev, pmc->data, 2, KBUILD_MODNAME)) {
> +		dev_err(dev, "Request region %X error\n", pmc->data);
> +		return -EBUSY;
> +	}

[Severity: Medium]
Why does get_pmc_port() request 2-byte I/O regions for pmc->data and
pmc->cmd?

pnp_regmap_config uses val_bits =3D 8 and the driver only accesses the sing=
le
byte at pmc->data and the single byte at pmc->cmd/status.  If firmware
assigns adjacent ports to data and cmd, the second devm_request_region()
overlaps the first and fails probe with -EBUSY; otherwise each call claims =
an
unused adjacent I/O port.

> +	if (!devm_request_region(dev, pmc->cmd, 2, KBUILD_MODNAME)) {
> +		dev_err(dev, "Request region %X error\n", pmc->data);
> +		return -EBUSY;
> +	}

[Severity: Low]
This error message logs pmc->data instead of pmc->cmd when requesting
pmc->cmd fails.

[ ... ]

> +		if (!devm_request_region(dev, pnp_port[chip].idx_port,
> +					 pnp_port[chip].data_port - pnp_port[chip].idx_port + 1,
> +					 KBUILD_MODNAME))
> +			continue;
> +
> +		ret =3D eio_unlock_port(dev, port);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D eio_pnp_read(dev, port, EIO_CHIPID1, &msb);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D eio_pnp_read(dev, port, EIO_CHIPID2, &lsb);
> +		if (ret)
> +			return ret;
> +
> +		chip_id =3D (msb << 8) | lsb;
> +
> +		if (chip_id !=3D EIO200_CHIPID && chip_id !=3D EIO201_211_CHIPID) {
> +			dev_dbg(dev, "Chip %u version not supported!", chip);
> +
> +			ret =3D eio_lock_port(dev, port);
> +			if (ret)
> +				return ret;
> +
> +			continue;
> +		}

[Severity: Medium]
Does eio_init() leak the PnP I/O port region when a chip is absent or
unsupported?

On a single-EC board where chip 0 matches and chip 1 at 0x499-0x49A does no=
t,
this branch skips chip 1 without calling devm_release_region().  Because
probe succeeds for chip 0, 0x499-0x49A remains permanently reserved and
unavailable to other drivers.

[ ... ]

> +		if (chip =3D=3D 0)
> +			eio->flag |=3D EIO_F_CHIP_EXIST;
> +		else
> +			eio->flag |=3D EIO_F_SUB_CHIP_EXIST;
> +	}
> +
> +	if (!valid_chip)
> +		ret =3D -ENODEV;
> +	return ret;
> +}
> +
> +static int acpi_ram_access(struct device *dev, uint8_t offset, uint8_t *=
value)
> +{
> +	int ret;
> +	struct eio_dev *eio =3D dev_get_drvdata(dev);
> +
> +	/* We only store information on primary EC */
> +	int chip =3D 0;
> +
> +	mutex_lock(&eio->mutex);
> +
> +	pmc_clear(dev, chip);

[Severity: Medium]
Can acpi_ram_access() and info_show() access an uninitialized eio->pmc[0]
when only chip 1 is detected?

If chip 0 fails devm_request_region() or returns an unsupported chip_id whi=
le
chip 1 matches, eio_init() returns 0 with eio->pmc[0] still zeroed and
EIO_F_CHIP_EXIST unset.  eio_probe() then calls firmware_code_base() ->
acpi_ram_access() with chip =3D 0 (and info_show() also leaves op.chip =3D =
0),
accessing register offset 0 and triggering bad_io_access() under
CONFIG_GENERIC_IOMAP or poking unowned I/O port 0x0000.

[ ... ]

> +	iomem =3D devm_ioport_map(dev, 0, EIO_SUB_PNP_DATA + 1);
> +	if (IS_ERR(iomem))
> +		return PTR_ERR(iomem);
> +
> +	eio->map =3D devm_regmap_init_mmio(dev, iomem, &pnp_regmap_config);

[Severity: High]
Does eio_probe() miss devm_ioport_map() failures because it checks
IS_ERR(iomem) instead of !iomem?

devm_ioport_map() returns NULL on failure (and unconditionally NULL when
!CONFIG_HAS_IOPORT_MAP), never an ERR_PTR().  IS_ERR(NULL) is false, so NULL
is passed to devm_regmap_init_mmio(), and eio_init() then performs I/O on
NULL + EIO_PNP_INDEX, causing a NULL-offset dereference or bad_io_access()
splats.  This should check if (!iomem) return -ENOMEM; (or -ENXIO).

[ ... ]

> +static struct isa_driver eio_driver =3D {
> +	.probe    =3D eio_probe,
> +	.driver =3D {
> +		.name =3D "eio_core",
> +		.dev_groups =3D pmc_groups,
> +	},
> +};
> +module_isa_driver(eio_driver, NUM_EC);

[Severity: Medium]
Is it safe to probe unconditionally via module_isa_driver() without DMI or
ACPI matching?

Without a .match callback or DMI/ACPI check, loading eio_core on any system
writes SuperIO unlock/index/lock sequences to hardcoded I/O ports 0x299 and
0x499.  Other in-tree drivers (drivers/watchdog/advantech_ec_wdt.c and
drivers/platform/x86/barco-p50-gpio.c) use port 0x299 as a live EC port, so
blind writes can disrupt unrelated hardware.

In addition, eio_probe() maps the entire 0x000..0x49A legacy I/O port range
with devm_ioport_map(dev, 0, EIO_SUB_PNP_DATA + 1) rather than mapping only
the ports owned by the driver.

> diff --git a/include/linux/mfd/eio.h b/include/linux/mfd/eio.h
> new file mode 100644
> index 0000000000000..366c6331d7a47
> --- /dev/null
> +++ b/include/linux/mfd/eio.h

[ ... ]

> +#define PMC_DEVICE_ATTR_RO(_name)                                       =
      \
> +	static ssize_t _name##_show(struct device *dev,                       \
> +				    struct device_attribute *attr, char *buf) \
> +	{                                                                     \
> +		return info_show(dev, attr, buf);                             \
> +	}                                                                     \
> +	static DEVICE_ATTR_RO(_name)

[Severity: Low]
Should PMC_DEVICE_ATTR_RO() be moved into drivers/mfd/eio_core.c?

It hardcodes a call to the file-static info_show() in drivers/mfd/eio_core.=
c,
uses DEVICE_ATTR_RO without including <linux/device.h>, and has no callers =
in
any child driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-v=
3-v3-0-edf087ac8ae3@advantech.com?part=3D1
