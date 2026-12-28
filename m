Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDDE606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvTq3bYe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B6A910E3AE;
	Mon, 28 Dec 2026 11:43:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C48510E3AE
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:43:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B5ABA41756;
 Mon, 28 Dec 2026 11:43:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690551F000DB;
 Mon, 28 Dec 2026 11:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798458197;
 bh=NrndLnWgB4h0S6ce3xYe8YXf5VUwNYGU14Um5qKaNnE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FvTq3bYexHQ6KTiXqXr8Ncr3Wmg0Qbw4KJgRDwFh/x/XyA0MZ4J2+/IIUJXIxy+ug
 Mr1geQBv5tHmZwTSRpvW317HH5CMpVI3wJJVNPQjN7rJXBzOyEV+yYY0OWgGIH1mln
 PB0+anu0Upw0aeyrln0eF1R5aXOvcxFTIfWbHX/vQRrABJUjOc/MQ3qyaSEPKM70I6
 bTn7NIvgV5gJq2CWjGlA380AomiUDP+rxXKTDpKJkbrDA8khS5o34+sYRW/hWl4map
 VtvicZlU6epGsFX8Maq3egCEnDq1nknJQUZ4Irs3y0fCj4QfUE7rzR7R0lrHcFlrRI
 E7LNytQuNQGXA==
Message-ID: <sashiko-outbox-290328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:43:17 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ARM: OMAP2+: HAVE_SHARED_GPIOS breaks Exynos regulator fwnode
  GPIO lookups
- [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS triggers can_sleep WARN_ON in
  tlv320aic3x
- [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS defers shared-GPIO consumers
  without proxy
--

commit 62b3746a5f8fad842636c0a7bbc81b9f2a70b24a
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: OMAP2+: enable shared gpios

This commit selects HAVE_SHARED_GPIOS for ARCH_OMAP4 so that OMAP4
platforms can use the shared GPIO infrastructure for a shared reset pin.

> diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
> index 79f8afe3a6bfa..c137e5e8f9caf 100644
> --- a/arch/arm/mach-omap2/Kconfig
> +++ b/arch/arm/mach-omap2/Kconfig
> @@ -35,6 +35,7 @@ config ARCH_OMAP4
>  	select ARM_GIC
>  	select HAVE_ARM_SCU if SMP
>  	select HAVE_ARM_TWD if SMP
> +	select HAVE_SHARED_GPIOS
>  	select OMAP_INTERCONNECT
>  	select OMAP_INTERCONNECT_BARRIER
>  	select PL310_ERRATA_588369 if CACHE_L2X0

[Severity: High]
Can selecting HAVE_SHARED_GPIOS break Exynos regulator GPIO lookups in
multi_v7_defconfig builds?

Selecting HAVE_SHARED_GPIOS forces CONFIG_GPIO_SHARED=3Dy in
multi_v7_defconfig.  On exynos4412-midas.dtsi, ldo22_reg (eMMC
vmmc-supply) and buck8_reg share <&gpk0 2 GPIO_ACTIVE_HIGH>, which
max77686_of_parse_cb() requests via fwnode_gpiod_get_index().

With CONFIG_GPIO_SHARED=3Dy, gpiochip_setup_shared() sets GPIOD_FLAG_SHARED
on that pin.  fwnode_gpiod_get_index() passes a NULL consumer to
gpiod_find_and_request() -> gpio_shared_add_proxy_lookup(), which returns
-EOPNOTSUPP before the GPIOD_FLAGS_BIT_NONEXCLUSIVE fallback runs.

max77686_of_parse_cb() then silently clears config->ena_gpiod, leaving the
eMMC vmmc-supply regulator without GPIO enable control at boot.

[Severity: Medium]
Will this trigger can_sleep warnings in tlv320aic3x on Nokia N900?

Both omap2plus_defconfig and multi_v7_defconfig enable ARCH_OMAP3
alongside ARCH_OMAP4.  On omap3-n900.dts, tlv320aic3x@18 and
tlv320aic3x@19 share reset-gpios =3D <&gpio2 28 GPIO_ACTIVE_LOW>, which
previously used the non-sleeping gpio-omap chip directly.

With CONFIG_GPIO_SHARED=3Dy, gpiolib-shared routes both codecs through
gpio-shared-proxy, which unconditionally sets gc->can_sleep =3D true.
Calling gpiod_set_value() in aic3x_set_power() will then trigger
WARN_ON(desc->gdev->can_sleep) on every codec power transition.

[Severity: Medium]
What happens to built-in shared-GPIO consumers when
CONFIG_GPIO_SHARED_PROXY is modular or disabled?

Selecting HAVE_SHARED_GPIOS forces CONFIG_GPIO_SHARED=3Dy, while
CONFIG_GPIO_SHARED_PROXY defaults to m and is not set to y in
omap2plus_defconfig or multi_v7_defconfig.  gpiochip_setup_shared() still
reserves every shared GPIO and redirects lookups to proxy devices.

Until gpio-shared-proxy binds, gpio_desc_table_match() returns
-EPROBE_DEFER.  Built-in consumers such as CONFIG_GPIO_PCA953X=3Dy on
am3874-iceboard.dts will defer until userspace loads
gpio-shared-proxy.ko, or never probe if CONFIG_GPIO_SHARED_PROXY=3Dn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D9
