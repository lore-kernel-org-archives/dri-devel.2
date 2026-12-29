Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F53606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8fAmPQL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C0B210F5B4;
	Tue, 29 Dec 2026 13:11:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F92410F5B4
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:11:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86A2E41472;
 Tue, 29 Dec 2026 13:11:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577BB1F000D9;
 Tue, 29 Dec 2026 13:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798549894;
 bh=5swJUN/EKRVnpIpct1TCIHIBwsBfAcpAMzVmeE/2onc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N8fAmPQLaXQAUHnx4VlG7fYR+KSnbeiegGQXZsWu9Onu6WU2c0EzE2/G8J//azSip
 LyU4fbjiySYG7bGWV/bEXgK22dxv26Sj2LmAsJyk7BjgFAjcMAwq6fwoGCQVVcCIkv
 iCfH1GTI2Ivzbuljs4L969Uku5erGQ6t6Epxh269Gp29mxmLcQAt2hgm4XuLOgDqsa
 TlKdEfTlM9b5AYtVzR+qSfph2fEGFcFGDl/NUMXa5+R1q9L3Vuluf1FMBsVLEAZk9M
 VWfwZQMyGcZLSzQMappX0WlkjUQM48FG98T7Q6rv3flmNEjBr+MT4kVWEBY1ePXJD/
 6aR/9D01aBzAg==
Message-ID: <sashiko-outbox-291576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbdev: omap2: take the mmap length from the pinned region
To: "Shahak Morag" <smorag@akamai.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-p-21-v1-1-1ae98ce64fea@akamai.com>
References: <20261229-p-21-v1-1-1ae98ce64fea@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 13:11:33 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fbdev: omap2: omapfb_mmap() races with setup_vrfb_rotation() on
  rg->vrfb
--

commit 8a176f88052f70b6b7fb7c1cb8459f2d1045777e
Author: Shahak Morag <smorag@akamai.com>

fbdev: omap2: take the mmap length from the pinned region

This commit changes omapfb_mmap() to derive the mapping length from the
pinned region rg instead of fbi->fix.smem_len, using rg->size for normal
regions and computing the 0-angle view size from rg->vrfb when VRFB
rotation is enabled.

> diff --git a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c b/drivers/vid=
eo/fbdev/omap2/omapfb/omapfb-main.c
> index b58ef8ed91135..32d51b0926401 100644
> --- a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
> +++ b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
[ ... ]
> @@ -1099,12 +1098,21 @@ static int omapfb_mmap(struct fb_info *fbi, struc=
t vm_area_struct *vma)
> =20
>  	rg =3D omapfb_get_mem_region(ofbi->region);
> =20
> -	if (ofbi->rotation_type =3D=3D OMAP_DSS_ROT_VRFB)
> +	/*
> +	 * Take the length from rg as well: fix->smem_len can already
> +	 * describe a different region if OMAPFB_SETUP_PLANE has run.
> +	 */
> +	if (ofbi->rotation_type =3D=3D OMAP_DSS_ROT_VRFB) {
>  		start =3D rg->vrfb.paddr[0];
> -	else
> +		/* the 0 angle view, as mapped by omap_vrfb_map_angle() */
> +		len =3D 0;
> +		if (rg->vrfb.vaddr[0])
> +			len =3D rg->vrfb.yres * OMAP_VRFB_LINE_LEN *
> +			      rg->vrfb.bytespp;
> +	} else {
>  		start =3D rg->paddr;
> -
> -	len =3D fix->smem_len;
> +		len =3D rg->size;
> +	}

[Severity: High]
Can reading rg->vrfb.vaddr[0], rg->vrfb.yres, and rg->vrfb.bytespp here
race with setup_vrfb_rotation()?

fb_mmap() holds fbi->mm_lock and omapfb_mmap() takes a shared read lock
on rg->lock via omapfb_get_mem_region().  Meanwhile, FBIOPUT_VSCREENINFO
holds fbi->lock instead of fbi->mm_lock, and omapfb_set_par() also takes
only a shared read lock on rg->lock before calling setup_vrfb_rotation().

CPU0                                   CPU1
fb_mmap() [fbi->mm_lock]               do_fb_ioctl(FBIOPUT_VSCREENINFO)
  omapfb_mmap()                          [fbi->lock]
    omapfb_get_mem_region()              ...
      down_read(&rg->lock)               omapfb_set_par()
    if (rg->vrfb.vaddr[0])                 omapfb_get_mem_region()
    load rg->vrfb.yres (old)                 down_read(&rg->lock)
                                           setup_vrfb_rotation()
                                             iounmap(vrfb->vaddr[0])
                                             vrfb->vaddr[0] =3D NULL
                                             omap_vrfb_setup()
                                               vrfb->yres =3D new_yres
                                               vrfb->bytespp =3D new_bpp
    load rg->vrfb.bytespp (new)
      <-- torn len passed to vm_iomap_memory()

When a mode change lowers yres while raising bytespp, the torn length can
exceed either configured VRFB view and cause vm_iomap_memory() to map
out-of-range VRFB rows into userspace.  Any local user with access to
/dev/fbN can trigger this with concurrent mmap() and FBIOPUT_VSCREENINFO.

CPU0 can also pass the rg->vrfb.vaddr[0] check right before
setup_vrfb_rotation() unmaps it, letting mmap() succeed even if
omap_vrfb_map_angle() later fails.  On ARM, missing release/acquire
ordering can also expose a non-NULL vaddr[0] with stale yres or bytespp.

Holding fbi->mm_lock or an exclusive write lock on rg->lock around VRFB
reconfiguration in setup_vrfb_rotation() would serialize this against
omapfb_mmap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-21-v1-1-=
1ae98ce64fea@akamai.com?part=3D1
