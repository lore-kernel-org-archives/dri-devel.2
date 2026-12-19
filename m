Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA25606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 00:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oT1Q8No6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E8CA10EB6D;
	Sat, 19 Dec 2026 00:18:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 916CD10EB6D
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:18:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 16AF460E31;
 Sat, 19 Dec 2026 00:18:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFCCA1F000D9;
 Sat, 19 Dec 2026 00:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797639501;
 bh=kOnysvPK60AMv0vPcVG2n72WqDs1wyLCLQYVWaSqgoc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oT1Q8No6hlL6nJgSWFtyBLrny8xWm61m+hd1wEDZAk5544tYx/axEBpJe1ZcuNdZ9
 uL6qbXLvpoM59mkPR0LQU56zTzJocb53rOHR47+4pkcfW6SBzeTtXceaYA1kCmWlW4
 JQV5LuuAezgH3HlYEPvm7cXNbUdka+7/evEcregCDM+R8s0oUybmMre61VHr+g24Pj
 PiEKSJ8CZU6TGA8qzNAQCOLmQHXs5bSJHhE+X44iMT1E3yZSfXXweB7sE3g1S5jXii
 YuhZAHJxT52zl4GaT7t7G1zaSfaDf3bmUIUNu+1XjTvAHQrh2LwooIh44nvWP03lD/
 WsxRdAWO+3Tyg==
Message-ID: <sashiko-outbox-278849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] fbdev: tdfxfb: Boot unbooted Banshee cards too
To: "Clemens Zangl" <clemens.zangl@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219000924.53230-3-clemens.zangl@gmail.com>
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
 <20261219000924.53230-3-clemens.zangl@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:18:21 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fbdev: tdfxfb: tdfxfb_get_bios_cfg() does not validate
  cfg->pllctrl2
--

commit 80f4c1235395778e4f5251a711deb21f0941c46a
Author: Clemens Zangl <clemens.zangl@gmail.com>

fbdev: tdfxfb: Boot unbooted Banshee cards too

This commit enables reading the BIOS OEM config table for Voodoo Banshee
cards in tdfxfb_get_bios_cfg() so unbooted Banshee cards can be manually
initialized.

> diff --git a/drivers/video/fbdev/tdfxfb.c b/drivers/video/fbdev/tdfxfb.c
> index 2d6d2c5bd4429..57daf7b120ed9 100644
> --- a/drivers/video/fbdev/tdfxfb.c
> +++ b/drivers/video/fbdev/tdfxfb.c

[ ... ]

> @@ -372,8 +372,9 @@ static bool tdfxfb_get_bios_cfg(struct pci_dev *pdev,
>  	u8 *image;
>  	u32 khz;
> =20
> -	/* This only works for the Voodoo 3 for now */
> -	if (pdev->device !=3D PCI_DEVICE_ID_3DFX_VOODOO3)
> +	/* This only works for the Banshee and the Voodoo 3 for now */
> +	if (pdev->device !=3D PCI_DEVICE_ID_3DFX_BANSHEE &&
> +	    pdev->device !=3D PCI_DEVICE_ID_3DFX_VOODOO3)
>  		return false;

[Severity: Medium]
Should tdfxfb_get_bios_cfg() also validate cfg->pllctrl2 now that Banshee
cards are enabled?

Unlike the Voodoo 3, the Banshee has a separate graphics PLL, and
tdfxfb_hw_init() writes any non-zero pllctrl2 value directly to PLLCTRL2.
tdfxfb_get_bios_cfg() currently only checks cfg->pllctrl1 against the
40000..250000 kHz range via tdfx_pll_to_khz().

If an unbooted Banshee has a corrupted option ROM that passes the draminit0
and pllctrl1 checks, tdfxfb_hw_init() writes an unvalidated graphics clock,
risking GPU instability or hardware damage.  Checking non-zero cfg->pllctrl2
against the same 40000..250000 kHz range would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219000924.5323=
0-1-clemens.zangl@gmail.com?part=3D2
