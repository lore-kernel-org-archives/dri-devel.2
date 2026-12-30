Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D08606A68C
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2W1NiR+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A49A310E11A;
	Wed, 30 Dec 2026 09:36:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCA4B10E55D
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:36:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E14B861905;
 Wed, 30 Dec 2026 09:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E001F000DA;
 Wed, 30 Dec 2026 09:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798623397;
 bh=fST8YdlD5UCyMecTAsWasfORyK5AhyL7si97ih61BC8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=K2W1NiR+CavX+D0qKzhZb06MXDyysz4jSL5IUmXCB8c4+hIYJgIfRRQbsrwn4LOkD
 aGKowkr5HBZHLa54v3j+Tq4BfJkzprjj+turwGIUA1AS1ci5RC0zaN7Vf3y0vInAFQ
 jmVQfoRXD9AXQKeo0WArSOSCw/yzYmb6jPy8AgLXaDhDyNdbnZFIxGZ9sQiTCIs9PW
 a0iaOmbimIDQNSMwanHRe6wJalwR223CQz5jEniZNoAN8hJgh+RdXF/ILh4BwWd2Xu
 9cLTExLeeP8nvH8VepWTze1XbEowVZtrbQWDLvRqc2W6fhinQS4GZgyjkFrDvRm9VF
 mRYeGSq38c94w==
Message-ID: <sashiko-outbox-292622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbcon: fix growing the consoles from another console
 than the first
To: "Shahak Morag" <smorag@akamai.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-p-32-v1-1-64799f558a57@akamai.com>
References: <20261230-p-32-v1-1-64799f558a57@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:36:37 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fbcon: unchecked var_to_display() after FB_ACTIVATE_TEST leaves
  p->mode NULL
- [High] fbcon: fbcon_switch() ignores mode and rotation failures after
  resize
--

commit 97027e325f0a090a77008ddb7316ee86950ac797
Author: Shahak Morag <smorag@akamai.com>

fbcon: fix growing the consoles from another console than the first

This commit validates candidate video modes with FB_ACTIVATE_TEST in
fbcon_resize() and stores the tested mode for hidden consoles so VT_RESIZE
can grow all consoles even when a non-first console is visible.  It also
uses each hidden console's own rotation when computing the required mode.

> diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/=
fbcon.c
> index 1597394af5c8a..fa4c49a680ec7 100644
> --- a/drivers/video/fbdev/core/fbcon.c
> +++ b/drivers/video/fbdev/core/fbcon.c
> @@ -2114,6 +2114,8 @@ static int fbcon_resize(struct vc_data *vc, unsigne=
d int width,
>  	struct fbcon_display *p =3D &fb_display[vc->vc_num];
>  	struct fb_var_screeninfo var =3D info->var;
>  	int x_diff, y_diff, virt_w, virt_h, virt_fw, virt_fh;
> +	bool visible =3D con_is_visible(vc);
> +	int rotate =3D visible ? par->rotate : fbcon_display_rotation(info, p);

[ ... ]

> @@ -2151,22 +2153,31 @@ static int fbcon_resize(struct vc_data *vc, unsig=
ned int width,
>  		if (virt_w > var.xres/virt_fw || virt_h > var.yres/virt_fh)
>  			return -EINVAL;
> =20
> +		/*
> +		 * The drawing helpers do not clip, so the text grid must never
> +		 * outgrow the mode it is shown in. Ask the driver for the mode
> +		 * before anything is changed; it can refuse or shrink it.
> +		 */
> +		var.activate =3D FB_ACTIVATE_TEST;
> +		if (fb_set_var(info, &var) ||
> +		    virt_w > var.xres / virt_fw || virt_h > var.yres / virt_fh)
> +			return -EINVAL;
> +
>  		pr_debug("resize now %ix%i\n", var.xres, var.yres);
> -		if (con_is_visible(vc) && vc->vc_mode =3D=3D KD_TEXT) {
> +		if (visible && vc->vc_mode =3D=3D KD_TEXT) {
>  			var.activate =3D FB_ACTIVATE_NOW |
>  				FB_ACTIVATE_FORCE;
>  			fb_set_var(info, &var);
>  		}
> -		/*
> -		 * The mode is only changed for a visible text console, and
> -		 * fb_set_var() may fail. Never let the text grid outgrow the
> -		 * mode that is actually set: the putcs/clear/bmove helpers
> -		 * (in particular the rotated ones) do not clip to it.
> -		 */
> -		if (virt_w > info->var.xres / virt_fw ||
> -		    virt_h > info->var.yres / virt_fh)
> -			return -EINVAL;
> -		var_to_display(p, &info->var, info);
> +		if (visible) {
> +			if (virt_w > info->var.xres / virt_fw ||
> +			    virt_h > info->var.yres / virt_fh)
> +				return -EINVAL;
> +			var_to_display(p, &info->var, info);
> +		} else {
> +			/* fbcon_switch() sets this mode when vc gets visible */
> +			var_to_display(p, &var, info);
> +		}

[Severity: High]
Can var_to_display() leave p->mode set to NULL here?

On the FB_ACTIVATE_TEST path, fb_set_var() runs fb_check_var() and returns
before fb_add_videomode().  If the driver adjusts resolution or timing
fields in var (for example in drm_fb_helper_check_var()), fb_match_mode()
returns NULL and var_to_display() overwrites p->mode with NULL.

The -EINVAL return is ignored, so the next fbcon_switch() ->
display_to_var() -> fb_videomode_to_var() dereferences a NULL mode pointer.
Checking the return value alone is not enough because var_to_display()
already clobbers p before returning.

[Severity: High]
Can fbcon_switch() still render an oversized grid when activating this
hidden console fails?

FB_ACTIVATE_TEST skips fb_check_caps(), fb_set_par(), and
fb_add_videomode(), and fbcon_switch() ignores fb_set_var() errors.  If
activation fails and info->var stays at the smaller mode, unclipped helpers
such as cw_putcs() or bit_clear() write past the end of framebuffer memory.

Similarly, sizing a hidden console with fbcon_display_rotation() allows a
rotated grid larger than the unrotated mode.  If rotate_font() fails in
fbcon_switch(), it falls back to FB_ROTATE_UR without shrinking vc_cols and
vc_rows, which also causes out-of-bounds framebuffer writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-p-32-v1-1-=
64799f558a57@akamai.com?part=3D1
