Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718C8606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 00:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYR5KfyC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD5AB10E78F;
	Sat, 19 Dec 2026 00:17:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28B3110E78F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:17:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0DF6760E31;
 Sat, 19 Dec 2026 00:17:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E191F000D9;
 Sat, 19 Dec 2026 00:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797639463;
 bh=XY56cRxAAN0NPOBGKJVuyT2tCmwEf+TE0yiKb80jnb0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oYR5KfyC3wA29ucy27LHPxRcjhkxEVsmaaqGQiDnSvLoYtIFiZl0pxfLfyY54LDtG
 GGeesJ1J9Z24MW7ilEYSgpvOWFTXGstHEu/LNiDXiVFy74CegxMLoem47ZgbvhVrSw
 K2k9qIXQ065n1QXYNBhExdl+I9EojBkI7g9vpSY3NdeEgmZojgTW2uHlTLxVglPJcX
 x2ZdfENRmQYAfroM1ep0GEUi8CiDYAHpnoFgOaPuOMCGANtWGvRKyaj0ZfVc8VU/U8
 jr8S2cSrzEK86X0N3LZIxDmRGGLSw8L7MnrE/ahdjgwpOutR8tvRTz/rCxEaC8U/2S
 /fdY55LFy0oyg==
Message-ID: <sashiko-outbox-278848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] fbdev: tdfxfb: Keep the strap bits when booting a card
To: "Clemens Zangl" <clemens.zangl@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219000924.53230-2-clemens.zangl@gmail.com>
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
 <20261219000924.53230-2-clemens.zangl@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:17:43 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fbdev: tdfxfb: missing Fixes trailers for tdfxfb_hw_init() bug
  fixes
--

commit f360db4084262a2148bb3e7e7ef96513a966ab44
Author: Clemens Zangl <clemens.zangl@gmail.com>

> fbdev: tdfxfb: Keep the strap bits when booting a card
>
> The number and size of the memory chips in DRAMINIT0, the memory type in
> DRAMINIT1 (SDRAM or SGRAM) and the PCI configuration in MISCINIT1 are
> configured using physical resistors on the PCB (straps) and latched at
> power-on.
>
> The OEM config table of the BIOS is generic and does not provide the
> board's hardware memory configuration. On a Voodoo Banshee with 16 MiB of
> SGRAM, the table has DRAMINIT0 =3D 0x001798e9, while the memory strap bits
> are set in the register after power-on.
>
> Writing the values from the BIOS config table as-is clears these bits,
> and do_lfb_size() then reports 8 MiB instead of 16 MiB. Comparing
> DRAMINIT0 with the table directly also fails for a card whose straps are
> set, so such a card is booted again even though its BIOS already ran.
>
> Keep the strap bits when booting, and ignore them when checking whether
> the card was already booted.
>
> Reference: 3dfx Napalm (VSA-100) Datasheet Rev. 1.12, Section 4,
> Table 4.1 (Configuration Strapping: strapInfo0, pp. 50-51):
>   - dramInit0[26]    (Number Chipsets) <- strapInfo0[5] (VMI_HD5)
>   - dramInit0[29:27] (Device Size)     <- strapInfo0[15,14,6]
>                                           (TV_DATA3, TV_DATA2, VMI_HD6)
>   - dramInit1[30]    (SGRAM/SDRAM)     <- strapInfo0[10] (VMI_HA2)
>   - miscInit1[28:24] (PCI DEVSEL, BIOS size, 66 MHz, AGP, device type)
>                                        <- strapInfo0[4:0] (VMI_HD[4:0])
>
> The datasheet is for Napalm (VSA-100) as no Banshee datasheet is
> available, but testing on a real Voodoo Banshee confirms the strap
> layout is identical and the board comes up with the full 16 MiB of SGRAM.
>
> Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>

[Severity: Low]
This fixes both the unmasked DRAMINIT0 check and the strap-clearing writes
in tdfxfb_hw_init().  Should this include:

  Fixes: 28c1d44af697 ("fbdev: tdfxfb: Attempt to detect if the card wasn't=
 booted")
  Fixes: 08364e38dec3 ("fbdev: tdfxfb: Manually boot unbooted cards")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219000924.5323=
0-1-clemens.zangl@gmail.com?part=3D1
