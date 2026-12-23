Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5C5606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcL29zhO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A21510E1CD;
	Wed, 23 Dec 2026 18:01:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF3E810E1CD
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:01:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 019D76124E;
 Wed, 23 Dec 2026 18:01:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9FA1F000DA;
 Wed, 23 Dec 2026 18:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798048898;
 bh=zhxI2uWXHEQCW4LMd9ykSkuzcWC8Z+DVMUMLhDDrdJY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PcL29zhOG1ywMJFUVSYhz9bGo1/1QnoR2FjlH+1k+J3TF2tP85pc1zHrnyo2ABVdv
 eyOpibzJVlItIf6GZrvx3eZG6QcT5bFgTf+2LUBkTusgsfln85uvErpq1icXFIzH21
 wPQijMRvcAoJmmuCNcGnHeqn5Ol5QW1WO3OvxgZXHe+N9haavwlV+K9uqyGhqC4byg
 SR0slyO5NyLPz+SwJtlsdvKaZMLJqSaR/AIre69AkdeyYbKXibhB7xTcAwAVaGDcnJ
 RgpxD3b3jXrnmLa12k/zAfBqsXIfCjvR+Nlg7tiGnO/pa+BSahq5rxziWn2Y7jgn5C
 eAvQNWEoIzFbQ==
Message-ID: <sashiko-outbox-286517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: Add EP93xx MFD driver
To: vikashdyota-star <vikash.dyota@gmail.com>
Cc: mfd@lists.linux.dev, dri-devel@lists.freedesktop.org, lee@kernel.org
In-Reply-To: <20261223174612.639100-1-vikash.dyota@gmail.com>
References: <20261223174612.639100-1-vikash.dyota@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:01:38 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] mfd: ep93xx: max_register 0x400 blocks COLOR_LUT writes at
  0x404..0x7fc
- [High] mfd: ep93xx: missing DT/module match breaks probing of MFD and
  children
- [High] backlight: ep93xx_bl writes brightness to SCREEN_PAGE offset
  0x28 not 0x20
- [High] mfd: ep93xx-fb clock lookup fails on MFD child without OF node
  or static name
- [Medium] fbdev: ep93xxfb_probe() passes NULL platform_data to
  setup()/teardown()
- [Medium] mfd: ep93xx: FB_EP93XX and BACKLIGHT_EP93XX lack MFD_EP93XX
  dependency
- [Low] mfd: ep93xx: commit message and naming violate MFD subsystem
  guidelines
- [Low] mfd: ep93xx: redundant regmap_config copy, open-coded ioremap,
  unused of.h
- [Low] backlight: ep93xx_bl: reverts devm_kzalloc_obj() and mixes
  unrelated cleanups
- [Low] mfd: ep93xx: violates MFD driver naming and commit-subject
  conventions
--

commit 45213315200a10ee0931dcbfe5f01f131938b0e2
Author: vikashdyota-star <vikash.dyota@gmail.com>

> mfd: Add EP93xx MFD driver
>
> Signed-off-by: vikashdyota-star <vikash.dyota@gmail.com>

[Severity: Low]
MFD commit subjects follow the format "mfd: <driver>: <Capitalized
description>" without including MFD in the description.  The commit body is
also empty despite cross-subsystem behavioral changes such as removing
standalone MMIO probing from ep93xx-fb and ep93xx_bl.

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 87ed55c155f03..9a7a3d5f55cf9 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -6,6 +6,17 @@
>  if HAS_IOMEM
>  menu "Multifunction device drivers"
> =20
> +config MFD_EP93XX
> +	tristate "Cirrus Logic EP93xx Display MFD support"
> +	depends on ARCH_EP93XX || COMPILE_TEST
> +	select MFD_CORE
> +	select REGMAP_MMIO
> +	help
> +	  Say yes here to enable support for the Cirrus Logic EP93xx
> +	  shared display and backlight Multi-Function Device core.
> +	  This driver claims the shared MMIO register space and registers
> +	  the ep93xx-fb and ep93xx-bl child platform devices.

[Severity: Medium]
Should FB_EP93XX and BACKLIGHT_EP93XX depend on MFD_EP93XX, and should
arch/arm/configs/ep93xx_defconfig enable CONFIG_MFD_EP93XX?

Both ep93xxfb_probe() and ep93xxbl_probe() now fail with -ENODEV without a
parent regmap, while MFD_EP93XX defaults to n and ep93xx_defconfig enables
CONFIG_FB_EP93XX=3Dy without CONFIG_MFD_EP93XX.  Existing configs and the
default EP93xx defconfig will therefore build non-functional framebuffer and
backlight drivers.

> diff --git a/drivers/mfd/ep93xx-mfd.c b/drivers/mfd/ep93xx-mfd.c
> new file mode 100644
> index 0000000000000..db6028665f7e4
> --- /dev/null
> +++ b/drivers/mfd/ep93xx-mfd.c
> @@ -0,0 +1,68 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/io.h>
> +#include <linux/ioport.h>
> +#include <linux/mfd/core.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +
> +static const struct mfd_cell ep93xx_cells[] =3D {
> +	{ .name =3D "ep93xx-fb", },
> +	{ .name =3D "ep93xx-bl", },
> +};
> +
> +static const struct regmap_config ep93xx_mfd_regmap_config =3D {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 32,
> +	.reg_stride =3D 4,
> +	.max_register =3D 0x400,
> +};

[Severity: High]
Does .max_register =3D 0x400 reject color LUT writes from ep93xx-fb?

In drivers/video/fbdev/ep93xx-fb.c, EP93XXFB_COLOR_LUT starts at 0x0400 and
spans 256 32-bit entries up to 0x07fc.  When ep93xxfb_setcolreg() programs
entries 1 through 255 in FB_VISUAL_PSEUDOCOLOR mode, _regmap_write() returns
-EIO for offsets above 0x400, and ep93xxfb_writel() discards the error,
leaving the hardware palette unprogrammed.  Raising max_register to at least
0x7fc would cover the full LUT.

> +
> +static int ep93xx_mfd_probe(struct platform_device *pdev)
> +{
> +	struct regmap_config const regmap_config =3D ep93xx_mfd_regmap_config;
> +	struct resource *mem_res;
> +	void __iomem *base;
> +	struct regmap *regmap;
> +
> +	/* Get the MMIO resource from the platform device */
> +	mem_res =3D platform_get_resource(pdev, IORESOURCE_MEM, 0);
> +	if (!mem_res)
> +		return -ENXIO;
> +
> +	/* Reserve the MMIO resource */
> +	if (!devm_request_mem_region(&pdev->dev, mem_res->start,
> +				     resource_size(mem_res),
> +				     dev_name(&pdev->dev)))
> +		return -EBUSY;
> +
> +	/* Map the MMIO resource into kernel virtual address space */
> +	base =3D devm_ioremap(&pdev->dev, mem_res->start,
> +			    resource_size(mem_res));
> +	if (!base)
> +		return -ENOMEM;

[Severity: Low]
Can ep93xx_mfd_probe() pass &ep93xx_mfd_regmap_config directly instead of
copying it onto the stack, and replace platform_get_resource(),
devm_request_mem_region(), and devm_ioremap() with
devm_platform_ioremap_resource(pdev, 0)?  Also, linux/of.h is unused here.

[ ... ]

> +	/* Spawn BOTH "ep93xx-fb" and "ep93xx-bl" platform_devices */
> +	return devm_mfd_add_devices(&pdev->dev, PLATFORM_DEVID_AUTO,
> +				    ep93xx_cells, ARRAY_SIZE(ep93xx_cells),
> +				    NULL, 0, NULL);
> +}

[Severity: High]
Will ep93xxfb_probe() always fail with -ENOENT when looking up its video
clock?

ep93xx_cells[0] has no .of_compatible, so mfd_add_device() leaves the child
device with a NULL of_node, and PLATFORM_DEVID_AUTO names it
"ep93xx-fb.<id>.auto".  Because drivers/clk/clk-ep93xx.c registers
EP93XX_CLK_VIDEO only via devm_of_clk_add_hw_provider(),
devm_clk_get(&pdev->dev, NULL) in ep93xxfb_probe() cannot resolve the clock.

> +
> +static struct platform_driver ep93xx_mfd =3D {
> +	.driver =3D {
> +		.name =3D "ep93xx_mfd",
> +	},
> +	.probe =3D ep93xx_mfd_probe,
> +};

[Severity: Low]
MFD naming conventions avoid embedding "mfd" in filenames, driver names, and
symbols (drivers/mfd/ep93xx-mfd.c, ep93xx_mfd_regmap_config,
ep93xx_mfd_probe, ep93xx_mfd, and .name =3D "ep93xx_mfd", which also uses an
underscore unlike ep93xx-fb and ep93xx-bl).

> +module_platform_driver(ep93xx_mfd);

[Severity: High]
Can this driver probe on ARCH_EP93XX or autoload as a module?

ARCH_EP93XX is Device Tree only and nothing registers a platform device
named "ep93xx_mfd", yet ep93xx_mfd has no of_match_table, id_table,
MODULE_DEVICE_TABLE, or MODULE_ALIAS.  Meanwhile, ep93xx-fb and ep93xx_bl
drop standalone MMIO probing, and ep93xxfb_probe() still rejects probe with
-EINVAL when struct ep93xxfb_mach_info platform data is absent, which is
always the case under DT.  Standard DT bindings such as simple-mfd or syscon
may also fit here instead of a custom MFD driver.

> diff --git a/drivers/video/backlight/ep93xx_bl.c b/drivers/video/backligh=
t/ep93xx_bl.c
> index bcfbea77abd1b..83cb5399d3d1a 100644
> --- a/drivers/video/backlight/ep93xx_bl.c
> +++ b/drivers/video/backlight/ep93xx_bl.c
> @@ -8,25 +8,30 @@
>   * BRIGHT, on the Cirrus EP9307, EP9312, and EP9315 processors.
>   */
> =20
> +#include <linux/backlight.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
> -#include <linux/io.h>
> -#include <linux/backlight.h>
> +#include <linux/regmap.h>
> =20
> +#define EP93XX_BRIGHTNESS_REG		0x28
>  #define EP93XX_MAX_COUNT		255
>  #define EP93XX_MAX_BRIGHT		255
>  #define EP93XX_DEF_BRIGHT		128
> =20
>  struct ep93xxbl {
> -	void __iomem *mmio;
> +	struct regmap *regmap;
>  	int brightness;
>  };
> =20
>  static int ep93xxbl_set(struct backlight_device *bl, int brightness)
>  {
>  	struct ep93xxbl *ep93xxbl =3D bl_get_data(bl);
> +	int ret;
> =20
> -	writel((brightness << 8) | EP93XX_MAX_COUNT, ep93xxbl->mmio);
> +	ret =3D regmap_write(ep93xxbl->regmap, EP93XX_BRIGHTNESS_REG,
> +			   (brightness << 8) | EP93XX_MAX_COUNT);

[Severity: High]
Should EP93XX_BRIGHTNESS_REG be 0x20 instead of 0x28?

In drivers/video/fbdev/ep93xx-fb.c, EP93XXFB_BRIGHTNESS is at 0x0020 while
0x0028 is EP93XXFB_SCREEN_PAGE, which holds the framebuffer physical DMA
base address.  Every backlight update, starting in ep93xxbl_probe(), writes
(brightness << 8) | 0xff into EP93XXFB_SCREEN_PAGE instead of the PWM
register, breaking backlight control and pointing raster DMA at low physical
memory.

[ ... ]

> @@ -50,53 +55,38 @@ static const struct backlight_ops ep93xxbl_ops =3D {
>  	.get_brightness	=3D ep93xxbl_get_brightness,
>  };
> =20
> -static int ep93xxbl_probe(struct platform_device *dev)
> +static int ep93xxbl_probe(struct platform_device *pdev)
>  {
> +	struct device *dev =3D &pdev->dev;
>  	struct ep93xxbl *ep93xxbl;
>  	struct backlight_device *bl;
> -	struct backlight_properties props;
> -	struct resource *res;
> +	struct backlight_properties props =3D {
> +		.type =3D BACKLIGHT_RAW,
> +		.max_brightness =3D EP93XX_MAX_BRIGHT,
> +	};
> =20
> -	ep93xxbl =3D devm_kzalloc_obj(&dev->dev, *ep93xxbl);
> +	ep93xxbl =3D devm_kzalloc(dev, sizeof(*ep93xxbl), GFP_KERNEL);

[Severity: Low]
Was devm_kzalloc_obj() from commit 4dd10fbbeb9c ("treewide: Convert
devm_kmalloc() family to the devm_kmalloc_obj() family") unintentionally
reverted back to devm_kzalloc()?

This patch also mixes in unrelated cleanups without noting them in the
commit message, converting ep93xxbl_pm_ops to DEFINE_SIMPLE_DEV_PM_OPS() and
changing kfree(info) to framebuffer_release(info) in ep93xxfb_probe() while
leaving kfree(info) in ep93xxfb_remove().

> diff --git a/drivers/video/fbdev/ep93xx-fb.c b/drivers/video/fbdev/ep93xx=
-fb.c
> index 801ef427f1baf..702f50648b0d8 100644
> --- a/drivers/video/fbdev/ep93xx-fb.c
> +++ b/drivers/video/fbdev/ep93xx-fb.c
> @@ -464,13 +466,20 @@ static int ep93xxfb_probe(struct platform_device *p=
dev)
>  	struct ep93xxfb_mach_info *mach_info =3D dev_get_platdata(&pdev->dev);
>  	struct fb_info *info;
>  	struct ep93xx_fbi *fbi;
> -	struct resource *res;
> +	struct regmap *regmap;
>  	char *video_mode;
>  	int err;
> =20
> +	if (!mach_info && pdev->dev.parent)
> +		mach_info =3D dev_get_platdata(pdev->dev.parent);

[Severity: Medium]
Does falling back to dev_get_platdata(pdev->dev.parent) leave
pdev->dev.platform_data NULL when mach_info->setup(pdev) and
mach_info->teardown(pdev) are called?

Because ep93xx_cells does not pass platform data to the child, child
pdev->dev.platform_data remains NULL.  Documentation/fb/ep93xx-fb.rst
documents that board setup() and teardown() callbacks read
struct ep93xxfb_mach_info from pdev->dev.platform_data, so callbacks
following that contract will receive NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223174612.6391=
00-1-vikash.dyota@gmail.com?part=3D1
