Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BD5606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfLF2dhg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70AC610E14F;
	Mon, 14 Dec 2026 02:54:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6329710E14F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:54:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 278DF4096F;
 Mon, 14 Dec 2026 02:54:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1881F01563;
 Mon, 14 Dec 2026 02:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797216858;
 bh=qlIOdHzo5RzL/vtSaRFqFv9nIQPqid+jM/1wIRE0mvE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kfLF2dhgzaBc9DYjdq1RabNmWolUFQNqUvmc6CZfchcT7PtHo6uHZ7MY4zK2JPdvg
 +nzWiqBn7FVUqNTCdCBW4BOTda2rXJa2Br4fViV3pLsR9z027cKy7hRtEKP1NOriar
 XyCwh+CDCI/LpFC0Y2K/jwGkCx5QCvP6VZ1zP4v57WMVWVJ8ShgFIvZEfQt/G3oVpO
 NfXgqDv1mGSDNWloC7g+YaSHFbU6oB9KKb3F95KRlD34CyXjSlcuQPiPzyCnbn1rS+
 QSdBp0lHrLROUZMFqkX7Iw0G56jmmu7v+VC2xK2vcRRFSua450h2PwrYV+uEtSk94t
 mhxK+b2RR6l/Q==
Message-ID: <sashiko-outbox-267707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbdev: fbmon: prevent division by zero in EDID parsing
To: "Linlin Yang" <yanglinlin@kylinos.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214024240.172973-1-yanglinlin@kylinos.cn>
References: <20261214024240.172973-1-yanglinlin@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:54:17 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fbdev: get_detailed_timing() retains zero-total modes in
  specs->modedb
--

commit d283f9c78dfabc10564357f904548856d9831ab7
Author: Linlin Yang <yanglinlin@kylinos.cn>

fbdev: fbmon: prevent division by zero in EDID parsing

This commit guards the divisions by horizontal and vertical totals in
get_detailed_timing() and fb_get_monitor_limits() against zero values
from malformed EDID detailed timing descriptors.

> diff --git a/drivers/video/fbdev/core/fbmon.c b/drivers/video/fbdev/core/=
fbmon.c
> index f96b4e7b7f21f..7f163c990d4ad 100644
> --- a/drivers/video/fbdev/core/fbmon.c
> +++ b/drivers/video/fbdev/core/fbmon.c
> @@ -569,6 +569,8 @@ static int get_dst_timing(unsigned char *block, struc=
t fb_videomode *mode,
>  static void get_detailed_timing(unsigned char *block,
>  				struct fb_videomode *mode)
>  {
> +	int htotal, vtotal;
> +
>  	mode->xres =3D H_ACTIVE;
>  	mode->yres =3D V_ACTIVE;
>  	mode->pixclock =3D PIXEL_CLOCK;
> @@ -586,8 +588,13 @@ static void get_detailed_timing(unsigned char *block,
>  		mode->sync |=3D FB_SYNC_HOR_HIGH_ACT;
>  	if (VSYNC_POSITIVE)
>  		mode->sync |=3D FB_SYNC_VERT_HIGH_ACT;
> -	mode->refresh =3D PIXEL_CLOCK/((H_ACTIVE + H_BLANKING) *
> -				     (V_ACTIVE + V_BLANKING));
> +	htotal =3D H_ACTIVE + H_BLANKING;
> +	vtotal =3D V_ACTIVE + V_BLANKING;
> +	/* a mode must have htotal and vtotal !=3D 0 or it is invalid */
> +	if (htotal && vtotal)
> +		mode->refresh =3D PIXEL_CLOCK / (htotal * vtotal);
> +	else
> +		mode->refresh =3D 0;

[Severity: High]
Should get_detailed_timing() return an error so fb_create_modedb() drops
the invalid mode instead of keeping it in specs->modedb?

Unlike fb_videomode_from_videomode(), which returns -EINVAL when total is
zero, get_detailed_timing() stays void and leaves the zero-total mode
populated.  fb_create_modedb() then appends it to specs->modedb and can
mark it FB_MODE_IS_FIRST.

Downstream callers still divide by zero on that mode.  For example,
uvesafb_vbe_getmonspecs() -> uvesafb_is_valid_mode() -> fb_validate_mode()
divides by htotal and vtotal without zero checks and oopses on the same
malformed EDID.

On udlfb, an unprivileged user can also write such an EDID to the
world-writable edid sysfs attribute, setting info->fix.line_length to 0
in dlfb_ops_set_par() and triggering a divide-by-zero oops in
dlfb_ops_damage_range().

Returning -EINVAL from get_detailed_timing() when !htotal || !vtotal
would let fb_create_modedb() skip the descriptor without advancing num or
clearing first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214024240.1729=
73-1-yanglinlin@kylinos.cn?part=3D1
