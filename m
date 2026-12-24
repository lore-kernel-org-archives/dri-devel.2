Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C942606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBkjM0qH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AED910E7AA;
	Thu, 24 Dec 2026 19:41:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E6C910EC06
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:41:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6DF1B60CB3;
 Thu, 24 Dec 2026 19:41:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B0C1F000DA;
 Thu, 24 Dec 2026 19:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798141297;
 bh=GTJIaTt1DqJtYfWUN4SfVBZq3/xieQhhjBVxjR/fklA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PBkjM0qH9cs1QyXyqoM2iRB5VT84VOGW9cCjQalcVXrhkWVS2zffJU43JESHIVAya
 OUb9tfpJbnmrgmBPoNGpC9DI5jtafBF493YEb1J3yPCyTYqVo2krM6+V7DvTrFQ5mj
 cpJX/ntDpzt1HIrn9sjelA42RJNEorFoCDC60VH64UrW7rz2uTChwB3Ee4TbOxpJEG
 Tiuwsb7/Lr87JUzYnlIsbrkNM7aUEm2AkRRU6BtW+enShoy7EpzTfL2QLZqoo3DICV
 KCst1Vx57ZGDyZKtki4XjQfHEX8Q9W2wnBEZes5R7HuCbL7BrNMgK8qgFp44SaIzc1
 F4oRSQ1+NarYQ==
Message-ID: <sashiko-outbox-287662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] fbcon: Keep a framebuffer's blank state in step
 with the console
To: "Anush Veeranala" <j@gnu.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <4924a756bbd3b382e621958fa224a0f2dcf5b38f.1798137943.git.j@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
 <4924a756bbd3b382e621958fa224a0f2dcf5b38f.1798137943.git.j@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 19:41:36 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fbcon: fbcon_fb_blanked() omits fbcon_is_active() and
  clobbers blank_state
--

commit 98f1a83fed5dd928e625a764d5b274e86850e087
Author: Anush Veeranala <j@gnu.org>

fbcon: Keep a framebuffer's blank state in step with the console

This commit tracks a framebuffer's blank state across fbcon_release()
and fbcon_open() in fb_info.fbcon_blank_state, records blanking changes
on inactive framebuffers in fbcon_fb_blanked(), and unblanks a blanked
framebuffer in fbcon_switch() when the console is not blanked.

> diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/=
fbcon.c
> index 7720dfc80c165..55f3f0acfcc70 100644
> --- a/drivers/video/fbdev/core/fbcon.c
> +++ b/drivers/video/fbdev/core/fbcon.c

[ ... ]

> @@ -3080,24 +3095,33 @@ int fbcon_fb_registered(struct fb_info *info)
>  	return ret;
>  }
> =20
> -void fbcon_fb_blanked(struct fb_info *info, int blank)
> +void fbcon_fb_blanked(struct fb_info *info, int blank, int ret)
>  {
>  	struct fbcon_par *par =3D info->fbcon_par;
>  	struct vc_data *vc;
> =20
> -	if (!par || par->currcon < 0)
> +	/*
> +	 * Record what fb_blank() applied to a framebuffer fbcon isn't drawing
> +	 * on, which fbcon_open(), fbcon_switch() and fbcon_unblank() go by.
> +	 */
> +	if (!par) {
> +		if (!ret)
> +			info->fbcon_blank_state =3D info->blank;
>  		return;
> +	}
> =20
> -	vc =3D vc_cons[par->currcon].d;
> -	if (vc->vc_mode !=3D KD_TEXT || fbcon_info_from_console(par->currcon) !=
=3D info)
> +	vc =3D par->currcon < 0 ? NULL : vc_cons[par->currcon].d;
> +	if (!vc || vc->vc_mode !=3D KD_TEXT || !con_is_visible(vc) ||
> +	    fbcon_info_from_console(par->currcon) !=3D info) {
> +		if (!ret)
> +			par->blank_state =3D info->blank;
>  		return;
> -
> -	if (con_is_visible(vc)) {
> -		if (blank)
> -			do_blank_screen(0);
> -		else
> -			do_unblank_screen(0);
>  	}
> +
> +	if (blank)
> +		do_blank_screen(0);
> +	else
> +		do_unblank_screen(0);
>  	par->blank_state =3D blank;
>  }

[Severity: Medium]
Should the guard here check !fbcon_is_active(vc, info) instead of only
vc->vc_mode !=3D KD_TEXT, and avoid overwriting par->blank_state with raw
blank when ret is non-zero?

If a blanked foreground framebuffer is suspended and a userspace unblank
fails in fb_blank(), execution still falls through to
do_unblank_screen(0).  fbcon_unblank() sees !fbcon_is_active(vc, info),
skips unblanking, and leaves par->blank_state blanked.

The unconditional par->blank_state =3D blank then resets it to
FB_BLANK_UNBLANK.  On resume, fbcon_resumed() -> update_screen() ->
fbcon_switch() skips fb_blank(info, FB_BLANK_UNBLANK), leaving the
display blanked under an unblanked console.

Even when fbcon is active, storing raw blank ignores both clamping in
info->blank (sysfs store_blank() passes simple_strtoul() unclamped) and
a non-zero ret when do_blank_screen(0) returns early because
console_blanked is already set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798137943.gi=
t.j@gnu.org?part=3D1
