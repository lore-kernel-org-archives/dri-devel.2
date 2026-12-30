Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C1C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/Zob6G4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D33B310E829;
	Wed, 30 Dec 2026 15:00:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C473710E83E
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:59:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B2A2609E6;
 Wed, 30 Dec 2026 14:59:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B44ED1F000DA;
 Wed, 30 Dec 2026 14:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798642796;
 bh=CBV2aj5uPFMTOnSnAPI9YIsndIhGpYgsy/65BmjX1gk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=T/Zob6G4DPXMps1aTo6PtJbMP/CYHvbI72TWJdwWSyWZxOTJoArrukDyjGIwHfgzZ
 AlQ2nrN7ocrFFRF6KfY05nPmmoELNmKp4TYlxMXQ0H8UyhBJcGCVWvPFfp2fNEHGr7
 newFy6XxiQlKUan/SemgWbkgT4eO8rivF6o2GWptVQK+7URQ+feK/D2fqBS2aXctxA
 VwPxFUdg+Xo3a7L7lF16Ue8eUzWUheY1yzc7zy+LeMiu9BhLSdPQgfN8Ibwofb9891
 2HWt7UDvfPwfoomHmcbF/6qXaiYkZwwfp+QCFi5XT8jepqhiwDy7GBOTHaPXbodP4L
 REeyrBh1K6MZA==
Message-ID: <sashiko-outbox-292961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] fbcon: size the text grid of a hidden console for
 its own mode
To: "Shahak Morag" <smorag@akamai.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-p-32-v2-1-b6335a476087@akamai.com>
References: <20261230-p-32-v2-1-b6335a476087@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 14:59:56 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] fbcon: fbcon_switch() ignores vc_resize() failure and zero
  dimensions
- [Medium] fbcon: fbcon_switch() leaves refused p->mode when
  fb_set_var() fails
- [Medium] fbcon: fbcon_resize() skips fb_check_var() for hidden KD_TEXT
  consoles
- [Medium] fbcon: vc_resize() in fbcon_switch() recursively re-enters
  fbcon_switch()
- [Medium] fbcon: fbcon_resize() allows oversized grid on hidden
  KD_GRAPHICS console
- [Medium] fbcon: fbcon_set_font() vs fbcon_do_set_font() mismatch
  allows zero cols/rows
--

commit d1ea8c22d230a2eb59e0ac1aafb910d8c0c67c63
Author: Shahak Morag <smorag@akamai.com>

fbcon: size the text grid of a hidden console for its own mode

This commit updates fbcon_resize() and fbcon_do_set_font() to size hidden
consoles against their own stored mode and rotation instead of the visible
console's.  It also validates candidate modes with fb_check_var() before
switching, updates par->rotate for tile blitting, and shrinks the text grid
in fbcon_switch() if the active mode is smaller than the console grid.

> diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/=
fbcon.c
> index 1597394af5c8a..abb6200a123ac 100644
> --- a/drivers/video/fbdev/core/fbcon.c
> +++ b/drivers/video/fbdev/core/fbcon.c

[ ... ]

> @@ -2152,13 +2175,34 @@ static int fbcon_resize(struct vc_data *vc, unsig=
ned int width,
>  			return -EINVAL;
> =20
>  		pr_debug("resize now %ix%i\n", var.xres, var.yres);
> -		if (con_is_visible(vc) && vc->vc_mode =3D=3D KD_TEXT) {
> +		if (!con_is_visible(vc)) {
> +			/* A program in KD_GRAPHICS keeps its mode. */
> +			if (vc->vc_mode =3D=3D KD_TEXT) {
> +				p->mode =3D mode;
> +				p->xres_virtual =3D mode->xres;
> +				p->yres_virtual =3D mode->yres;
> +			}
> +			return 0;
> +		}

[Severity: Medium]
Should this hidden KD_TEXT path also validate the candidate mode with
fb_check_var() before accepting it?

When VT_RESIZE runs from tty2 and the driver's fb_check_var() rejects or
clamps the best modelist entry, hidden tty1 has its p->mode and grid size
mutated before visible tty2 fails with -EINVAL, leaving tty1 partially
modified despite the failed ioctl.  TIOCSWINSZ on a hidden console also
accepts driver-unsupported modes and defers the failure until
fbcon_switch().

[Severity: Medium]
Can a hidden KD_GRAPHICS console grow its text grid past its preserved mode
here?

When vc->vc_mode is KD_GRAPHICS, p->mode is left unchanged, but returning 0
without checking virt_w and virt_h against xres and yres lets vc_do_resize()
enlarge vc->vc_cols and vc->vc_rows anyway.  Switching to that console later
then triggers an unexpected shrink in fbcon_switch() (or an out-of-bounds
write on a rotated console if that vc_resize() fails).

Checking virt_w > xres / virt_fw || virt_h > yres / virt_fh in the
KD_GRAPHICS case and returning -EINVAL would match visible KD_GRAPHICS
consoles.

[ ... ]

> @@ -2221,7 +2266,10 @@ static bool fbcon_switch(struct vc_data *vc)
>  	 */
>  	info->var.activate =3D var.activate;
>  	var.vmode |=3D info->var.vmode & ~FB_VMODE_MASK;
> -	fb_set_var(info, &var);
> +	/* Remember what the driver made of the mode. */
> +	if (!fb_set_var(info, &var) &&
> +	    fb_match_mode(&info->var, &info->modelist))
> +		var_to_display(p, &info->var, info);
>  	par->var =3D info->var;

[Severity: Medium]
Does gating var_to_display() on !fb_set_var(info, &var) leave p->mode stuck
on a mode the driver refused?

When fb_set_var() fails, info->var stays at (or is restored to) the active
mode, so skipping var_to_display() leaves the refused mode in
fb_display[vc->vc_num].  Once the console becomes hidden again,
fbcon_get_geometry() reads that stale p->mode, so fbcon_do_set_font() or
fbcon_resize() sizes the console back up for it and every later VT switch
repeats the failing fb_set_var() and shrink cycle.

[ ... ]

> @@ -2252,6 +2300,20 @@ static bool fbcon_switch(struct vc_data *vc)
>  		set_blitting_type(vc, info);
>  	}
> =20
> +	/*
> +	 * The mode that the text grid was made for may not be set, for example
> +	 * because the driver refused it. The drawing helpers do not clip, so
> +	 * shrink the grid then.
> +	 */
> +	cols =3D FBCON_SWAP(par->rotate, info->var.xres, info->var.yres);
> +	rows =3D FBCON_SWAP(par->rotate, info->var.yres, info->var.xres);
> +	cols /=3D vc->vc_font.width;
> +	rows /=3D vc->vc_font.height;
> +	if (vc->vc_cols > cols || vc->vc_rows > rows) {
> +		p->yscroll =3D 0;
> +		vc_resize(vc, min(vc->vc_cols, cols), min(vc->vc_rows, rows));
> +	}
> +

[Severity: High]
What happens if cols or rows is 0 here, or if vc_resize() fails?

In drivers/tty/vt/vt.c:vc_do_resize(), a 0 argument means keep the current
dimension unchanged:

drivers/tty/vt/vt.c:vc_do_resize() {
	...
	new_cols =3D (cols ? cols : vc->vc_cols);
	new_rows =3D (lines ? lines : vc->vc_rows);
	...
}

If the active mode is smaller than a font cell (for example, on a hidden
rotated console because fbcon_modechange_possible() checks var->rotate
instead of p->con_rotate), cols or rows becomes 0 and vc_resize() keeps the
oversized grid and returns -EINVAL.  vc_resize() can also fail with -ENOMEM
in kzalloc().  Because fbcon_switch() ignores the error and returns true,
redraw_screen() immediately paints the unshrunk grid, causing out-of-bounds
framebuffer writes in unclipped rotated helpers such as cw_putcs().

[Severity: Medium]
Does calling vc_resize() here recursively re-enter fbcon_switch() while the
outer switch is only half done?

redraw_screen(vc, 1) sets *vc->vc_display_fg =3D vc before calling
con_switch(), so con_is_visible(vc) is already true when fbcon_switch()
runs:

redraw_screen(vc, 1)
  *vc->vc_display_fg =3D vc
  fbcon_switch(vc)
    vc_resize(vc, ...)
      vc_do_resize()
        fbcon_resize()
        update_screen(vc)
          redraw_screen(vc, 0)
            fbcon_switch(vc)  <-- recursive re-entry

This runs fb_set_var() and fb_set_par() again, draws the screen and cursor
before the outer fbcon_switch() resets offsets, palette, and margins, and
leaves the outer redraw_screen() repainting the screen a second time (which
overwrites any boot logo drawn during the inner call).  In addition, if the
non-shrunk dimension differs from info->var by more than one font cell,
fbcon_resize() can call fb_set_var() and switch modes again mid-switch.

[ ... ]

> @@ -2511,10 +2573,12 @@ static int fbcon_do_set_font(struct vc_data *vc, =
int w, int h, int charcount,
>  	}
> =20
>  	if (resize) {
> -		int cols, rows;
> +		int cols, rows, rotate;
> +		u32 xres, yres;
> =20
> -		cols =3D FBCON_SWAP(par->rotate, info->var.xres, info->var.yres);
> -		rows =3D FBCON_SWAP(par->rotate, info->var.yres, info->var.xres);
> +		rotate =3D fbcon_get_geometry(vc, info, &xres, &yres);
> +		cols =3D FBCON_SWAP(rotate, xres, yres);
> +		rows =3D FBCON_SWAP(rotate, yres, xres);
>  		cols /=3D w;
>  		rows /=3D h;
>  		ret =3D vc_resize(vc, cols, rows);

[Severity: Medium]
Can cols or rows truncate to 0 here when KDFONTOP sets a font larger than a
hidden console's mode?

fbcon_set_font() still validates w and h against the visible console's
info->var and info->var.rotate, and fbcon_set_def_font() does not check the
geometry at all.  When a font fits the visible console but exceeds a hidden
console's p->mode, cols or rows becomes 0 and vc_resize() keeps the old
non-zero grid dimension instead of failing with -EINVAL, silently promoting
p->mode to a larger mode (or leaving it oversized in KD_GRAPHICS).

Validating against fbcon_get_geometry() in fbcon_set_font() and rejecting
!cols || !rows with -EINVAL here would prevent that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-p-32-v2-1-=
b6335a476087@akamai.com?part=3D1
