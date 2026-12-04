Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC7C606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQ/r6u13
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8377A10E270;
	Fri,  4 Dec 2026 21:55:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 998EA10E270
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:55:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1079D60E27;
 Fri,  4 Dec 2026 21:55:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724571F00936;
 Fri,  4 Dec 2026 21:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796421305;
 bh=eR9zXn96/dIabfyFXYvvT8HG6BqPMsMwjJcigeiEjIY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SQ/r6u13Fdfri6u/nd/hsKbdyyEQed2WM3OXT8NLqNFzKnhrYbsC6K9Vz+xPZVsGW
 g/VTBTWVdCaPBKILYZaHyoZNwp7gug8ZAkj03yVqEBCOpdnlfczt+FloMeCzOCO2Ly
 LBHeFp7shrnQPVysWWwh7Qr+FW+qFcWhy+Tl1BzJewkKP0CZKvF+NjPT5AR4cS3lJy
 bscKq7fy2O/RowVrk1alwXfu2p5Cjq49aHqpjHBnGJ42D6fCVgWlW8y2PmKJIoPU33
 nGRZbvsC09WTGRa50UlSMzc2fmjJ4cVVPqsVP3btfrZ/OIxs0od83C7R3N9isIiJt/
 kMtfRMjhVi6gQ==
Message-ID: <sashiko-outbox-250711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] arm: mach-imx: enable shared gpios
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261204-bl-aw99703-upstr-v3-4-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
 <20261204-bl-aw99703-upstr-v3-4-b98b78720ac2@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:55:05 +0000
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
- [Low] ARM: imx: Kconfig select HAVE_SHARED_GPIOS uses spaces and
  breaks sorting
--

commit e5a71f1f9ef86044b7dfd070df26f58e89b1325d
Author: Andreas Kemnade <andreas@kemnade.info>

arm: mach-imx: enable shared gpios

This commit selects HAVE_SHARED_GPIOS under ARCH_MXC to support the shared
backlight enable GPIO on the Kobo Clara 2e.

> diff --git a/arch/arm/mach-imx/Kconfig b/arch/arm/mach-imx/Kconfig
> index 3f0521c652cb0..67b1e9e4dd743 100644
> --- a/arch/arm/mach-imx/Kconfig
> +++ b/arch/arm/mach-imx/Kconfig
> @@ -10,6 +10,7 @@ menuconfig ARCH_MXC
>  	select PM_OPP if PM
>  	select SOC_BUS
>  	select SRAM
> +        select HAVE_SHARED_GPIOS

[Severity: Low]
This line is indented with spaces instead of a tab, and appending it after
select SRAM breaks the alphabetical ordering of the select list in
ARCH_MXC.  Should it be tab-indented and placed between select GPIOLIB and
select PINCTRL?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-bl-aw99703=
-upstr-v3-0-b98b78720ac2@kemnade.info?part=3D4
