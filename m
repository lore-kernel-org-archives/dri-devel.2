Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA1A606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLgumv0C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6745D10E276;
	Sat, 12 Dec 2026 20:25:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EC6010E276
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:25:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7E3E61137;
 Sat, 12 Dec 2026 20:25:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449F41F00936;
 Sat, 12 Dec 2026 20:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797107148;
 bh=JgTmjUHZyZB0E5ckOrmYV33athpSFvr9xQAxYT1MmhU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SLgumv0CZ7wjWv9HI0+cEtlO7VyGZ/hF71INIMYCO7W60nQgbMYpiWnCyburZ+17h
 szhnKFRhCCVE98H2y008q3LIZLx1fG4T6Pvxn749k0r1/9agKN1UqV/MOHOvI1GhOm
 MrsVt5vCmed0YtaYOrLJaq23FzgIuYtBrZskQMRupEHf7TQwOmKGox60c1GIkwFFSB
 FyIOoVcsROdJGhF3WI8InEZ16Msq5Dw+v995q/8veroe7BIZBNtp6FjZ4l8ZYSlUp2
 3aQpfhaqxLG4H5Hmpr4L0cwBr4RkSewBMPnKysFQxd9H/AyBUTdVRhtK9t5Po+n5e2
 W555Il2aDDSHA==
Message-ID: <sashiko-outbox-265987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vgacon, PCI/VGA: Remove vgacon with dedicated helper
 function
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org
In-Reply-To: <20261212201817.35330-1-tzimmermann@suse.de>
References: <20261212201817.35330-1-tzimmermann@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:25:47 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/VGA: unused linux/vt.h include left in vgaarb.c
--

commit 3f7d65233f23b04c8faa5230b13ecb6032e272a6
Author: Thomas Zimmermann <tzimmermann@suse.de>

vgacon, PCI/VGA: Remove vgacon with dedicated helper function

This commit adds vgacon_remove() to vgacon, removes the equivalent
vga_remove_vgacon() from vgaarb, and updates the aperture helpers to call
vgacon_remove() after checking whether the PCI device is the default VGA
device.

> diff --git a/drivers/pci/vgaarb.c b/drivers/pci/vgaarb.c
> index 3e58b2c05c854..73243f2d09151 100644
> --- a/drivers/pci/vgaarb.c
> +++ b/drivers/pci/vgaarb.c
> @@ -28,7 +28,6 @@
>  #include <linux/slab.h>
>  #include <linux/sysfb.h>
>  #include <linux/vt.h>
> -#include <linux/console.h>
>  #include <linux/acpi.h>
>  #include <linux/uaccess.h>
>  #include <linux/vgaarb.h>

[Severity: Low]
Can linux/vt.h be dropped here alongside linux/console.h?  It was added in
commit c6b38fbbde91 ("drm: move i915_kick_out_vgacon to vgaarb") for
MAX_NR_CONSOLES in vga_remove_vgacon(), and nothing else in
drivers/pci/vgaarb.c uses it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212201817.3533=
0-1-tzimmermann@suse.de?part=3D1
