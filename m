Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D3A606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed90fwuc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B129C112461;
	Wed,  9 Dec 2026 16:36:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F33C112461
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:36:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85DDF434F3;
 Wed,  9 Dec 2026 16:36:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C761F0092B;
 Wed,  9 Dec 2026 16:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834171;
 bh=xqkk/qiMukEsnqPfKgHGQ/HnPXnsqCydeLcaWLFnX6k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ed90fwucIDGlXYBOuTZrCTRZXKna9iAXS/Jm6Yr89tcZIyfZZ2QhciNv+XpBG+EAc
 krb4CP7pNlT/9zPTxgkBH/Y0GITHfraphtBtfU3OwJit+wwnRFABATWQiZvpY7Gvuh
 xX961uaE102MX15diIeXemRsVtTvAec94eNqXps37x20Lg2xztm2LLPbHBloQnq6TP
 Uo+LgrTQSFJXH1H9GFSoz5SH3eEfVuVjqp9hSRGK5uTL/Dc6E1863XHDHhp6H0Ug62
 azpZ21ds4Td3mdazjdAf7O8eGJvwJpjuTl608hVRJWzfyzlxihep7W6oaQxPTTsRgu
 FPbfFrkfylzCA==
Message-ID: <sashiko-outbox-259170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/17] drm/panthor: Add AM_SYSTEM platform driver
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-3-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-3-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:36:10 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/panthor: missing linux/bitfield.h include breaks
  COMPILE_TEST builds
- [Medium] drm/panthor: clock refcount leak in panthor_system_fini() on
  teardown
- [Medium] drm/panthor: panthor_system_probe() immediately suspends
  childless device
- [Low] drm/panthor: undocumented gpu-supply in
  panthor_system_regulator_init()
--

commit d625dac952f0e33abbdc5cac9190eb99edd07843
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Add AM_SYSTEM platform driver

This commit adds the AM_SYSTEM platform driver for Arm Mali 5th Gen AM
GPUs and wires it into Kconfig and the panthor build.  The driver manages
the shared GPU clock and optional regulator, performs the initial GPU
reset, configures coherency, and populates child devices.

> diff --git a/drivers/gpu/drm/panthor/system/panthor_system_drv.c b/driver=
s/gpu/drm/panthor/system/panthor_system_drv.c
> new file mode 100644
> index 0000000000000..5810a4e09147a
> --- /dev/null
> +++ b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
> @@ -0,0 +1,406 @@
> +// SPDX-License-Identifier: GPL-2.0 or MIT
> +/* Copyright 2026 ARM Limited. All rights reserved. */
> +
> +#include <linux/clk.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/of_address.h>
> +#include <linux/of_device.h>
> +#include <linux/of_platform.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/types.h>

[Severity: Medium]
Should this file include <linux/bitfield.h>?

It uses FIELD_GET(), FIELD_PREP(), and FIELD_MODIFY() (expanded in
panthor_system_coherency_set()), and DRM_PANTHOR_SYSTEM inherits
COMPILE_TEST from DRM_PANTHOR.  On non-ARM architectures such as x86_64
with CONFIG_COMPILE_TEST=3Dy and CONFIG_OF=3Dy, none of these headers pull =
in
<linux/bitfield.h>, breaking the build.

[ ... ]

> +static int panthor_system_regulator_init(struct panthor_system *sdev)
> +{
> +	struct regulator *regulator =3D NULL;
> +	int ret;
> +
> +	regulator =3D devm_regulator_get_optional(sdev->dev, "gpu");
> +	if (IS_ERR(regulator)) {
> +		ret =3D PTR_ERR(regulator);
> +
> +		/* Regulator not found. Exit */
> +		if (ret =3D=3D -ENODEV)
> +			return 0;
> +
> +		return dev_err_probe(sdev->dev, ret, "Failed to get gpu-supply");
> +	}

[Severity: Low]
Should gpu-supply be documented in
Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml?

That binding omits gpu-supply from its properties and sets
additionalProperties: false, so any DT node specifying gpu-supply fails
dtbs_check validation.

[ ... ]

> +static int panthor_system_suspend(struct device *dev)
> +{
> +	struct panthor_system *sdev =3D dev_get_drvdata(dev);
> +	int ret, clk_ret;
> +
> +	panthor_system_clk_suspend(sdev);
> +
> +	ret =3D panthor_system_regulator_suspend(sdev);
> +	if (ret)
> +		goto err;
> +
> +	return 0;
> +
> +err:
> +	clk_ret =3D panthor_system_clk_resume(sdev);
> +	if (clk_ret)
> +		return clk_ret;
> +
> +	return ret;
> +}

[ ... ]

> +static void panthor_system_fini(struct device *dev)
> +{
> +	int ret;
> +
> +	pm_runtime_disable(dev);
> +
> +	if (!pm_runtime_status_suspended(dev)) {
> +		ret =3D panthor_system_suspend(dev);
> +		if (ret) {
> +			dev_warn(dev, "Failed to power off during teardown: %d\n", ret);
> +			return;
> +		}
> +	}
> +
> +	pm_runtime_set_suspended(dev);
> +}

[Severity: Medium]
Does panthor_system_fini() leak the sdev->clk prepare/enable count when
regulator_disable() fails?

If panthor_system_regulator_suspend() returns an error,
panthor_system_suspend() rolls back by calling panthor_system_clk_resume().
That makes sense for runtime suspend, but panthor_system_fini() runs on
non-recoverable probe unwind and remove.

Returning immediately leaves sdev->clk enabled when devres releases the
clock handle, and skips pm_runtime_set_suspended().

[ ... ]

> +	/* Probe any child devices */
> +	ret =3D of_platform_populate(dev->of_node, NULL, NULL, dev);
> +	if (ret)
> +		goto err_depopulate;
> +
> +	atomic_set(&sdev->probed, 1);
> +
> +	pm_runtime_put_sync_suspend(dev);

[Severity: Medium]
Does calling pm_runtime_put_sync_suspend() unconditionally here power off a
standalone AM_SYSTEM device with no way to wake it?

Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml allows a
childless arm,mali-gen5-am-system node.  When of_platform_populate()
creates no children, pm_runtime_put_sync_suspend() immediately calls
panthor_system_suspend() under CONFIG_PM=3Dy.

That disables the shared GPU clock and optional gpu-supply regulator and
can lose AM_SYS_AMBA_ENABLE coherency state, with no runtime PM consumer
API, power domain, or device link to resume it later.  Retaining the
runtime PM reference when no children are populated would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D2
