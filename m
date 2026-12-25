Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664FA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsChoszS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCF3010E0CF;
	Fri, 25 Dec 2026 05:27:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D806A10E0CF
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:27:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A706C40A7D;
 Fri, 25 Dec 2026 05:27:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1D01F000DA;
 Fri, 25 Dec 2026 05:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798176446;
 bh=qUoaip9hR5FJpJNjHOUXbzAQQmHfKEa63qrSZcRBURM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SsChoszSX204kwDnYrnL1AuSZeLnfO+mWXhD1V87d4TmZB3hd2Oh6GHtmeQXo7zp9
 ql9wfbsNRSck8rvrAzuGkkbwU3n9sMUpQx3tvG8fHZYo97bLylXz8OFkBgiznXkvte
 ssDNhBnMp6EBfszmMBkTbhXyo/HLZT0px3xWD69EljAjsN0zF7zk7hap6h1eXGYOoZ
 efYMSrqB+19edZX/nTjlnD/bT1BUew7Qkr7oqHMywbjKzPkpiI/LSf58sv7DT9+thZ
 tuesus/KIiLHWxc3sctzKNXrefJ193NgO06k9kqV9KPTAaLRmdnR2gwvsvgXXN/1x7
 lmEUig/IyUqlg==
Message-ID: <sashiko-outbox-287925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261225-cvbs-community-v1-2-d672929ce26f@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
 <20261225-cvbs-community-v1-2-d672929ce26f@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 05:27:25 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] phy: amlogic: raw drvdata PHY handoff in
  phy_meson_cvbs_dac_probe() risks UAF
- [Medium] phy: amlogic: missing GENERIC_PHY and HAS_IOMEM Kconfig
  dependencies
- [Medium] phy: amlogic: S4 VDAC PWD/RL values contradict driver
  comments and docs
- [Medium] phy: amlogic: missing reg_stride in
  phy_meson_cvbs_dac_regmap_config
- [Medium] phy: amlogic: phy_meson_cvbs_read_trimming() fails probe on
  absent NVMEM
- [Medium] phy: amlogic: phy_meson_cvbs_dac_power_off() leaves
  CNTL1_RESERVED set
- [Low] phy: amlogic: S4 reg_fields leaves VDAC_CNTL1 bits 8..31
  unmapped
- [Low] phy: amlogic: unused linux/clk.h and missing linux/slab.h
  includes
- [Low] phy: amlogic: phy_meson_cvbs_read_trimming() pins nvmem cell via
  devm
--

commit 7a5ac50ebdaca807c024ac4b0d7ade8959ff9467
Author: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)

This commit adds a generic PHY driver for the Amlogic Meson CVBS DAC
supporting Meson8/8b, GXBB, GXL, G12A, and S4, including a
platform_device_id fallback path for older devicetrees.

> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e5..2555a40890751 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -25,6 +25,21 @@ config PHY_MESON8B_USB2
>  	  Meson8b and GXBB SoCs.
>  	  If unsure, say N.
> =20
> +config PHY_MESON_CVBS_DAC
> +	tristate "Amlogic Meson CVBS DAC PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
> +	depends on OF
> +	select MFD_SYSCON

[Severity: Medium]
Should PHY_MESON_CVBS_DAC select GENERIC_PHY and depend on HAS_IOMEM?

drivers/phy/Makefile only descends into amlogic/ when CONFIG_GENERIC_PHY is
enabled, so enabling PHY_MESON_CVBS_DAC with GENERIC_PHY=3Dn silently skips
building phy-meson-cvbs-dac.o.  In addition, MFD_SYSCON depends on
HAS_IOMEM, which causes an unmet direct dependency warning under
COMPILE_TEST=3Dy and HAS_IOMEM=3Dn (such as ARCH=3Dum).

> diff --git a/drivers/phy/amlogic/phy-meson-cvbs-dac.c b/drivers/phy/amlog=
ic/phy-meson-cvbs-dac.c
> new file mode 100644
> index 0000000000000..db3531212748e
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-cvbs-dac.c
> @@ -0,0 +1,444 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Copyright (C) 2016 BayLibre, SAS
> + * Copyright (C) 2021-2025 Martin Blumenstingl <martin.blumenstingl@goog=
lemail.com>
> + * Copyright (C) 2026 Amlogic, Inc.
> + */
> +
> +#include <linux/clk.h>

[Severity: Low]
Is linux/clk.h needed here?  No clock APIs are used in this file, while
phy_meson_cvbs_read_trimming() calls kfree() without including
linux/slab.h.

[ ... ]

> +	[MESON_CDAC_GSW] =3D		REG_FIELD(0x4, 0, 2),
> +	[MESON_CDAC_PWD] =3D		REG_FIELD(0x4, 7, 7),
> +	[MESON_VDAC_CNTL1_RESERVED] =3D	REG_FIELD(0x4, 3, 6),
> +};

[Severity: Low]
Does phy_meson_cvbs_dac_reg_fields_s4 intentionally leave bits 8..31 of
VDAC_CNTL1 unmapped?  Because all writes go through regmap_field_write(),
phy_meson_cvbs_dac_init() never clears any stale reset or bootloader bits
in VDAC_CNTL1[31:8] on S4, unlike the other SoCs where
MESON_VDAC_CNTL1_RESERVED extends to bit 31.

> +
> +static const struct regmap_config phy_meson_cvbs_dac_regmap_config =3D {
> +	.reg_bits	=3D 32,
> +	.val_bits	=3D 32,
> +	.max_register	=3D 0x4,
> +};

[Severity: Medium]
Is .reg_stride =3D 4 missing from phy_meson_cvbs_dac_regmap_config?

When reg_stride is omitted, __regmap_init() defaults map->reg_stride to 1
and regmap_mmio_gen_context() skips its minimum stride check.  Reading
/sys/kernel/debug/regmap/<dev>/registers on Meson S4 then calls
regmap_mmio_read32le() at unaligned offsets 0x1, 0x2, and 0x3, triggering
a synchronous alignment fault on ARM64.

[ ... ]

> +/*
> + * Vendor enable sequence (vdac_config.c): byp_bias =3D 1 (CTRL_RESV2),
> + * clk_delay_adj =3D 2 (CTRL_RESV1), power down released by writing 0 to
> + * the PWD bit. No vref/rl trimming is applied.
> + */
> +static const struct phy_meson_cvbs_dac_data phy_meson_s4_cvbs_dac_data =
=3D {
> +	.reg_fields			=3D phy_meson_cvbs_dac_reg_fields_s4,
> +	.cdac_ctrl_resv1_enable_val	=3D 0x2,
> +	.cdac_ctrl_resv2_enable_val	=3D 0x68,
> +	.cdac_vref_adj_enable_val	=3D 0x0,
> +	.cdac_rl_adj_enable_val		=3D 0x2,
> +	.cdac_gsw_enable_val		=3D 0x6,
> +	.cdac_pwd_enable_val		=3D 0x1,
> +	.cdac_vdac_cntl1_reserved_val	=3D 0xa,
> +	.cdac_pwd_disable_val		=3D 0x0,
> +	.needs_cvbs_trimming_nvmem_cell	=3D false,
> +	.own_regmap			=3D true,
> +};

[Severity: Medium]
Are the S4 PWD enable and disable values inverted here?

The comment above states that power down is released by writing 0 to the
PWD bit, yet phy_meson_s4_cvbs_dac_data sets cdac_pwd_enable_val =3D 0x1
and cdac_pwd_disable_val =3D 0x0.  If bit 7 is active-high power down as
documented, phy_meson_cvbs_dac_power_on() powers the S4 DAC down and
phy_meson_cvbs_dac_power_off() enables it.

The same comment also says no vref/rl trimming is applied despite
cdac_rl_adj_enable_val =3D 0x2, and the commit message and Kconfig help
describe HHI-based G12A-style access even though S4 uses own_regmap =3D true
for standalone ANACTRL registers with a different CTRL1 layout.

[ ... ]

> +static int phy_meson_cvbs_dac_power_off(struct phy *phy)
> +{
> +	struct phy_meson_cvbs_dac_priv *priv =3D phy_get_drvdata(phy);
> +
> +	regmap_field_write(priv->regs[MESON_CDAC_CTRL_RESV1], 0x0);
> +	regmap_field_write(priv->regs[MESON_CDAC_CTRL_RESV2], 0x0);
> +	regmap_field_write(priv->regs[MESON_CDAC_VREF_ADJ], 0x0);
> +	regmap_field_write(priv->regs[MESON_CDAC_RL_ADJ], 0x0);
> +	regmap_field_write(priv->regs[MESON_CDAC_GSW], 0x0);
> +	regmap_field_write(priv->regs[MESON_CDAC_PWD],
> +			   priv->data->cdac_pwd_disable_val);
> +
> +	return 0;
> +}

[Severity: Medium]
Should phy_meson_cvbs_dac_power_off() also clear MESON_VDAC_CNTL1_RESERVED
to 0x0?  phy_meson_cvbs_dac_power_on() writes cdac_vdac_cntl1_reserved_val
(0xa on S4), so omitting it here leaves VDAC_CNTL1[6:3] stuck at 0xa after
a power_on()/power_off() cycle.

[ ... ]

> +	cell =3D devm_nvmem_cell_get(dev, "cvbs_trimming");
> +	if (IS_ERR(cell))
> +		return dev_err_probe(dev, PTR_ERR(cell),
> +				     "Failed to get the 'cvbs_trimming' nvmem-cell\n");

[Severity: Medium]
Should this fall back to 0x0 on -ENOENT and -EOPNOTSUPP instead of failing
probe?

The DT binding lists nvmem-cells as optional and PHY_MESON_CVBS_DAC does
not select or depend on NVMEM.  When nvmem-cells is omitted from the DT or
CONFIG_NVMEM=3Dn, devm_nvmem_cell_get() returns -ENOENT or -EOPNOTSUPP and
breaks Meson8/Meson8b probe, even though nvmem_cell_read() errors right
below already fall back to 0x0.

[Severity: Low]
Does phy_meson_cvbs_read_trimming() need devm_nvmem_cell_get() when the
cell is only read once during probe?  Keeping the devm reference pins the
nvmem_cell, nvmem device, and NVMEM provider module until the PHY unbinds;
nvmem_cell_get() paired with nvmem_cell_put() avoids that.

[ ... ]

> +	if (np) {
> +		phy_provider =3D devm_of_phy_provider_register(dev,
> +							     of_phy_simple_xlate);
> +		ret =3D PTR_ERR_OR_ZERO(phy_provider);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "Failed to register PHY provider\n");
> +	} else {
> +		platform_set_drvdata(pdev, phy);
> +	}

[Severity: High]
Can exposing the raw devm-managed struct phy via platform_set_drvdata()
cause a use-after-free when the PHY device is unbound?

Without phy_create_lookup(), standard phy_get() returns -ENODEV on this
path, and a consumer reading platform_get_drvdata() bypasses
phy_provider_mutex, try_module_get(), get_device(&phy->dev), and
device_link_add().  Unbinding the phy-meson-cvbs-dac platform device via
sysfs triggers devres_release_all() -> phy_destroy() -> phy_release() ->
kfree(phy) and frees priv while the consumer still holds the pointer, so
subsequent phy_init() or phy_power_on() calls hit a use-after-free.

Registering a lookup with phy_create_lookup() (paired with a devm
phy_remove_lookup() action) lets consumers acquire the PHY through the
standard phy_get() lifecycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cvbs-commu=
nity-v1-0-d672929ce26f@amlogic.com?part=3D2
