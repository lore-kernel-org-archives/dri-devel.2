Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92070606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsIKlrvy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 022B3113067;
	Fri,  4 Dec 2026 15:06:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5387A113067
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:06:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 063BE43AF0;
 Fri,  4 Dec 2026 15:06:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB491F000C2;
 Fri,  4 Dec 2026 15:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796396808;
 bh=ln284EjEM8iz5/4AkqmUwsfVkQ5ugmyizsDOUcgWG4o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lsIKlrvyZ16jCJX4y5Ie57S7yACTsUlPGehH0LRe83V8I8KPeEEZBWVWTMs6gwEJn
 ZoWweNqqTAcgLHbCIpWcRm/4CV0WT02pCi7TELGU0jw1FIK47c95rlOpm0tJW45i1k
 5hDLrbq3+bQm2UBgrieYpRCL0aChnDZ7owjGyPJxebA1jeMj/u43QObpDaKAjlfC2X
 gyXzctHKXXEWndjINAYwche34CIPUT//sAP+9YJaCeUgfsEvNj1unEeMHAg0VMFB3u
 jZTm9bwNbV5y5F3ds+ObmFTytAQhWu1GU86TUCdFQ+zWhoxoj9jc1pgdO3aWD3D/bo
 58rfXQ8BweF0g==
Message-ID: <sashiko-outbox-250060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 5/5] drm/cix: add the Sky1 DisplayPort platform glue
To: "Luo Liu" <Luo.Liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204131053.351956-6-Luo.Liu@cixtech.com>
References: <20261204131053.351956-1-Luo.Liu@cixtech.com>
 <20261204131053.351956-6-Luo.Liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:06:48 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/cix: bridge glue placed in top-level drm/cix/ instead of
  drm/bridge/
--

commit b98a65a444b1910d30b25da63d91eb6747c906fe
Author: Luo Liu <Luo.Liu@cixtech.com>

drm/cix: add the Sky1 DisplayPort platform glue

This commit adds the Sky1 DisplayPort platform glue driver under
drivers/gpu/drm/cix/dptx/ to map the RCSU video adapter registers,
configure pixel format and pixels-per-clock settings, and bind the
shared Trilinear DPTX bridge driver.

> diff --git a/drivers/gpu/drm/Kconfig b/drivers/gpu/drm/Kconfig
> index 61111d50b1c65..a1808db8b9c8a 100644
> --- a/drivers/gpu/drm/Kconfig
> +++ b/drivers/gpu/drm/Kconfig
> @@ -311,6 +311,7 @@ source "drivers/gpu/drm/aspeed/Kconfig"
>  source "drivers/gpu/drm/ast/Kconfig"
>  source "drivers/gpu/drm/atmel-hlcdc/Kconfig"
>  source "drivers/gpu/drm/bridge/Kconfig"
> +source "drivers/gpu/drm/cix/Kconfig"
>  source "drivers/gpu/drm/etnaviv/Kconfig"
>  source "drivers/gpu/drm/exynos/Kconfig"
>  source "drivers/gpu/drm/fsl-dcu/Kconfig"
> diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
> index 2c6bc093a923a..6ed7456bb993a 100644
> --- a/drivers/gpu/drm/Makefile
> +++ b/drivers/gpu/drm/Makefile
> @@ -169,6 +169,7 @@ obj-y			+=3D tests/
>  obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o
>  obj-$(CONFIG_DRM_MIPI_DSI) +=3D drm_mipi_dsi.o
>  obj-y			+=3D arm/
> +obj-y			+=3D cix/
>  obj-y			+=3D clients/
>  obj-y			+=3D display/
>  obj-$(CONFIG_DRM_TTM)	+=3D ttm/

[Severity: Low]
Should this platform glue live under drivers/gpu/drm/bridge/trilinear/
(or drivers/gpu/drm/bridge/) instead of adding a new top-level
drivers/gpu/drm/cix/ directory?

cix_dptx.c only maps Sky1 RCSU registers and calls trilinear_dptx_probe()
with no drm_driver of its own.  Other standalone SoC bridge glue drivers
(such as th1520-dw-hdmi.c and cdns-mhdp8546-j721e.c) live under
drivers/gpu/drm/bridge/ and appear in the Display Interface Bridges menu.

Placing it there would avoid the four extra Kconfig/Makefile files under
drivers/gpu/drm/cix/ and the unconditional obj-y +=3D cix/ entry.  Earlier
v10 discussion mentioned sourcing the Kconfig from the bridge menu, but
this revision still sources drivers/gpu/drm/cix/Kconfig at the top level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204131053.3519=
56-1-Luo.Liu@cixtech.com?part=3D5
