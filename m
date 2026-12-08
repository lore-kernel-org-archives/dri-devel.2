Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E2F606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKVJkNaE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F06F710FCB9;
	Tue,  8 Dec 2026 16:16:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A74FE10FCB9
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:16:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BB7E960A9F;
 Tue,  8 Dec 2026 16:16:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629F11F00A14;
 Tue,  8 Dec 2026 16:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796746591;
 bh=C+i3Aivd/3EjarSnrrsfGwUdnyItYmzmEXe9djsmNlA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EKVJkNaEdP1AbOZ0BnNAkh+s5hLXUj/coDkz4YL1j1b+O9jh1dfmX/FRb20bBlOMt
 nZ2oDAcCN+Mzxv2tn7ivSJmA0QDuxG/pnr/6X5ssaSVFdwT73p1WT34hjt3rXJQU0L
 R1slPxLvQOnAlfCn4Gc29LBonsvi99/adWzNAPzF22rHNCv1Rd2XIgruCpeePHRako
 1SzONu7n2y5qO77Sxl/xiX5YL2m8fVJqFrgakBdliN/dfq1xSWJoprpdVec3JQlXoI
 XQvZpMKc0AqkcMsymdDA2fErB6ab1BdaJR+cFkphaUgg/EDI/5qZiLDXeZJx2F3wwm
 uYqin6K7AuAHQ==
Message-ID: <sashiko-outbox-257003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/omapdrm: avoid zero output height for interlaced
 planes
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206031358.80-1-shxzhaosr@163.com>
References: <20261206031358.80-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:16:30 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/omapdrm: dispc_ovl_setup_common() clamp mishandles 1px
  interlaced planes
- [Medium] drm/omapdrm: dispc_ovl_setup_common() out_height clamp
  exceeds field height
- [Low] drm/omapdrm: missing Fixes tag for dispc_ovl_setup_common()
  interlace bug
--

commit 3cb7ff5fe75c9ae6d7da6a957f7f83ca3b896766
Author: Shirong Zhao <shxzhaosr@163.com>

> drm/omapdrm: avoid zero output height for interlaced planes
>
> For an interlaced manager dispc_ovl_setup_common() halves out_height:
>
>         if (ilace) {
>                 ...
>                 out_height /=3D 2;
>         }
>
> A one-pixel tall destination (crtc_h =3D=3D 1) is accepted by the atomic
> check but halves to 0, and dispc_ovl_calc_scaling() then divides by
> out_height:
>
>         decim_y =3D DIV_ROUND_UP(DIV_ROUND_UP(height, out_height), maxvdo=
wnscale);
>
> raising a divide error.  The earlier
> `out_height =3D=3D 0 ? height : out_height` sanitizer runs before the hal=
ving,
> so it does not help.
>
> Keep out_height at least 1 after the interlaced halving.
>
> The interlace halving predates at least
> commit 0c6921de3710 ("OMAPDSS: DISPC: pass pclk & lclk to calc_scaling")
> and likely further; the true origin could not be determined at reasonable
> cost, so this carries no Fixes: tag.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

[Severity: Low]
The unguarded interlaced halving of out_height followed by divisions by
out_height dates back to commit 80c397120fd2 ("OMAP: DSS2: DISPC") in
drivers/video/omap2/dss/dispc.c, and the predecimation division quoted
above was added in commit aed74b55004e ("OMAPDSS: DISPC: Enable
predecimation").

Should the note about the unknown origin be dropped in favor of a Fixes:
tag?

  Fixes: 80c397120fd2 ("OMAP: DSS2: DISPC")

> diff --git a/drivers/gpu/drm/omapdrm/dss/dispc.c b/drivers/gpu/drm/omapdr=
m/dss/dispc.c
> index 2a23b4c59c29f..a5cf867704938 100644
> --- a/drivers/gpu/drm/omapdrm/dss/dispc.c
> +++ b/drivers/gpu/drm/omapdrm/dss/dispc.c
> @@ -2624,6 +2624,9 @@ static int dispc_ovl_setup_common(struct dispc_devi=
ce *dispc,
>  				in_height /=3D 2;
>  			pos_y /=3D 2;
>  			out_height /=3D 2;
> +			/* a 1-pixel tall interlaced plane halves to 0 */
> +			if (!out_height)
> +				out_height =3D 1;
> =20
>  			DSSDBG("adjusting for ilace: height %d, pos_y %d, out_height %d\n",
>  				in_height, pos_y, out_height);

[Severity: Medium]
Can clamping out_height to 1 break unscaled 1-pixel interlaced planes and
silently double the height of downscaled ones?

For an unscaled 1-pixel plane (src_h =3D=3D 1 << 16, crtc_h =3D=3D 1), fiel=
dmode
halves in_height to 0 while out_height becomes 1.  dispc_ovl_calc_scaling()
then returns -EINVAL, so omap_plane_atomic_update() logs an error and
disables the overlay despite omap_plane_atomic_check() accepting it.

For a downscaled 1-pixel plane (height >=3D 2, crtc_h =3D=3D 1), clamping
out_height to 1 programs 1 field line into DISPC_OVL_SIZE, which renders
2 frame lines instead of 1 and halves the vertical downscale ratio.

Because DISPC interlaced overlays operate in whole field lines, rejecting
crtc_h < 2 for interlaced modes in omap_plane_atomic_check() and
returning -EINVAL when !in_height || !out_height after halving here would
avoid both problems.

[Severity: Medium]
Can this clamp also place an overlay past the bottom of the interlaced
manager window when vdisplay is odd?

On OMAP_DSS_CHANNEL_DIGIT (HDMI4/HDMI5), dispc_mgr_check_timings() does
not reject odd interlaced vactive, so a custom mode with vdisplay =3D 481
programs DISPC_SIZE_DIG to 240 field lines in dispc_mgr_set_timings().

A downscaled plane at crtc_y =3D 480, crtc_h =3D 1 passes
omap_plane_atomic_check(), gets pos_y =3D 240 and out_height =3D 1, and is
programmed with pos_y + out_height =3D 241 past the 240-line active window,
causing DISPC_IRQ_SYNC_LOST_DIGIT errors and broken scanout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206031358.80-1=
-shxzhaosr@163.com?part=3D1
