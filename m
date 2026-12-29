Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FAD606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgOzS1ST
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FE0110E611;
	Tue, 29 Dec 2026 13:06:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC01810F5B2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:06:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 722DA437A3;
 Tue, 29 Dec 2026 13:06:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415CA1F000D9;
 Tue, 29 Dec 2026 13:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798549608;
 bh=OJyWfQgcFcJ+QWObN7qmWqalGRs6OeJNFQLlpbtJaIY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LgOzS1ST6YaxG+nbUtQ3E82OF4aq9UnpinWLNdx6SUVgVPis/zoKVfQwzQTMqv+Tx
 /P1BymQnVqaZYZQQXvqLM4KYQ5H1Zd517yy39JoD47DX6hqb+OVMSBdC1n9lTAhbD/
 Fz8UHluYO1hy0vCKMrCa1YvCR4rP++7FUfISRXiYUbQV9YhuoGfAzHXJ806YMoL5cL
 WaGJtMUFzHLGtnpG0NjPIjwR+Ppw9HW12dbvNVBjOHclZpI3JmuycGff+OA3BmZwDE
 2LfRr7pMF2eJXVc1Zmk+K8qIjhxcAab+x6AFTxi56bj8a/0DlPLOBZg4pLr8Syr/cD
 PdDX9jPWgT57w==
Message-ID: <sashiko-outbox-291565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbcon: do not grow the text grid beyond the active
 video mode
To: "Shahak Morag" <smorag@akamai.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-p-25-v1-1-9be547153b10@akamai.com>
References: <20261229-p-25-v1-1-9be547153b10@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 13:06:47 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] fbcon: VT_RESIZE and VT_RESIZEX fail to grow mode when
  fg_console > 0
- [High] fbcon: fbcon_resize() uses foreground par->rotate instead of
  console rotation
- [Medium] fbcon: fbcon_resize() returns -EINVAL after fb_set_var()
  commits clamped mode
--

commit 6de77f3c2d13bad84bd8f73f815bd68401e124c5
Author: Shahak Morag <smorag@akamai.com>

fbcon: do not grow the text grid beyond the active video mode

This commit adds a bounds check in fbcon_resize() after the optional
fb_set_var() call so that a console resize is rejected with -EINVAL if
the requested grid does not fit in the active video mode.

> diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/=
fbcon.c
> index 2cc199343b84b..1597394af5c8a 100644
> --- a/drivers/video/fbdev/core/fbcon.c
> +++ b/drivers/video/fbdev/core/fbcon.c
> @@ -2157,6 +2157,15 @@ static int fbcon_resize(struct vc_data *vc, unsign=
ed int width,
>  				FB_ACTIVATE_FORCE;
>  			fb_set_var(info, &var);
>  		}
> +		/*
> +		 * The mode is only changed for a visible text console, and
> +		 * fb_set_var() may fail. Never let the text grid outgrow the
> +		 * mode that is actually set: the putcs/clear/bmove helpers
> +		 * (in particular the rotated ones) do not clip to it.
> +		 */
> +		if (virt_w > info->var.xres / virt_fw ||
> +		    virt_h > info->var.yres / virt_fh)
> +			return -EINVAL;
>  		var_to_display(p, &info->var, info);
>  		par->var =3D info->var;
>  	}

[Severity: High]
Does this regress VT_RESIZE and VT_RESIZEX when growing the video mode
from any console other than tty1?

Both vt_ioctl() and vt_resizex() loop over vc_cons[] from index 0 and
abort on the first error from __vc_resize().  When fg_console > 0,
fbcon_resize() runs on hidden vc_cons[0].d first, skips fb_set_var(),
and returns -EINVAL before the loop reaches fg_console to switch modes.

[Severity: High]
Should virt_w, virt_h, virt_fw, and virt_fh use
fbcon_display_rotation(info, p) instead of the foreground console's
par->rotate?

If an unrotated console is visible on a landscape framebuffer, resizing
a hidden 90-degree rotated console via TIOCSWINSZ passes this check
under par->rotate with a grid too large for its rotated axes.  Switching
to that console then lets cw_putcs() or ccw_putcs() write out of bounds.

Conversely, when the visible console is rotated and the hidden console
is unrotated, this check now rejects valid resizes from
fbcon_init(vc, false), which uses fbcon_display_rotation(info, p).

[Severity: Medium]
Can this leave display hardware and info->var desynchronized from fbcon
and vc state when a driver clamps the requested mode?

Under the fbdev contract, fb_check_var() may clamp var->xres or
var->yres downward and return 0 (for example in cyber2000fb_check_var()
and ep93xxfb_check_var()).  fb_set_var() then commits the smaller mode
to info->var and reprograms hardware via fb_set_par().

Returning -EINVAL here skips var_to_display(), par->var, and
updatescrollmode() without reverting the hardware, while vc_do_resize()
keeps the old vc_cols and vc_rows; if clamped below the previous mode,
the retained grid can exceed the active framebuffer.

Testing the mode with FB_ACTIVATE_TEST before committing with
FB_ACTIVATE_NOW would avoid changing hardware state on a rejected
resize.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-25-v1-1-=
9be547153b10@akamai.com?part=3D1
