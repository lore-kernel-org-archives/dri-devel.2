Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E29606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AioUievg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB05510F131;
	Fri, 18 Dec 2026 11:10:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A187910F131
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:10:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1654B60E15;
 Fri, 18 Dec 2026 11:10:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1F91F000D9;
 Fri, 18 Dec 2026 11:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797592201;
 bh=C4kliG15ayMvJGAqrVgOKXfrI+k6mve2m2OVJNMYRTg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AioUievgk4wURSD0RHr3+88EAxxibJWYdx2+O05ESUNOK0fHYPPk2ioLkUZsenZq9
 hheqB2b5Mqd5iBJHGidTSfAI/gSg4j6fOI1RhM/8iHoVTTokfuvyF3dzZYvfahitCW
 nqyXrF8bjyPzAPfWalA5hNhF6jrQvXRtJ8k6NUPjKZ/bnsrGnqCw9FdURxjPGAv6Tn
 caHTSbNJjP1uINCHRq0ufwrosD6/wPlZGHbrhbIe+El/YzSeWQ/gkGe7m0MI5RC2m0
 1qfmWflYrrc7O7OfH8ylKzuX/pbhZO5yfRixKgUpcxp9AAaxwDxvjXuiesknHJq2Yx
 sTS6jber7fmBw==
Message-ID: <sashiko-outbox-277414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] fbcon: Keep a framebuffer's blank state in step
 with the console
To: "Anush Veeranala" <j@gnu.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <70c1e3d40cb8a88a1df81b41bd9b3366c6242e62.1797587418.git.j@gnu.org>
References: <cover.1797587418.git.j@gnu.org>
 <70c1e3d40cb8a88a1df81b41bd9b3366c6242e62.1797587418.git.j@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:10:01 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] fbcon: backlight use_count leak across unregistration after
  fbcon_switch()
- [Medium] fbcon: ignored fb_blank() errors in fbcon_switch() cause
  desync and retries
- [Medium] fbcon: fbcon_switch() unblank leaks ep93xx-fb clock enable
  refcount
- [Medium] fbcon: undisclosed fb_blank(0) call in fbcon_switch() on fb
  registration
- [Medium] fbcon: early fb_blank() in fbcon_switch() clobbers ssd1307fb
  contrast to 0
- [Medium] fbcon: fbcon_switch() unblank on init double-enables
  ep93xx-fb clock
- [Low] fbcon: redundant DRM atomic commit and vblank wait in
  fbcon_switch()
--

commit 56cc770d31a75f821f2504043fbfc3b17ee9bb2c
Author: Anush Veeranala <j@gnu.org>

fbcon: Keep a framebuffer's blank state in step with the console

This commit unblanks a framebuffer in fbcon_switch() when the console is
unblanked and either fbcon's blank_state or fb_info->blank indicates that
the framebuffer is blanked.

> Unblank the framebuffer in fbcon_switch() when the console isn't
> blanked but fbcon's state or fb_info's blank says the framebuffer is.

[Severity: Medium]
Should the commit message mention that this also invokes
fbops->fb_blank(FB_BLANK_UNBLANK, info) synchronously during
register_framebuffer()?

do_register_framebuffer() initializes info->blank to FB_BLANK_POWERDOWN
for every driver providing fb_blank.  Initial console takeover then
reaches fbcon_switch() before register_framebuffer() returns.

Checking info->blank !=3D FB_BLANK_UNBLANK therefore changes initial
/sys/class/graphics/fbN/blank from FB_BLANK_POWERDOWN to FB_BLANK_UNBLANK,
fires backlight/LCD/ledtrig notifiers and DRM DPMS commits during
registration, and changes the fb_blank() contract during probe.

> diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/=
fbcon.c
> index 7720dfc80c165..cd438a9e30a9f 100644
> --- a/drivers/video/fbdev/core/fbcon.c
> +++ b/drivers/video/fbdev/core/fbcon.c
> @@ -2189,6 +2189,18 @@ static bool fbcon_switch(struct vc_data *vc)
>  			fbcon_del_cursor_work(old_info);
>  	}
> =20
> +	/*
> +	 * fbcon blanks and unblanks only the framebuffer of the console in
> +	 * front, and doesn't count a blank of another one made through sysfs
> +	 * or FBIOBLANK, so this one can be blanked while the console isn't.
> +	 */
> +	if (!console_blanked && fbcon_is_active(vc, info) &&
> +	    (par->blank_state !=3D FB_BLANK_UNBLANK ||
> +	     info->blank !=3D FB_BLANK_UNBLANK)) {
> +		par->blank_state =3D FB_BLANK_UNBLANK;
> +		fb_blank(info, FB_BLANK_UNBLANK);
> +	}
> +
>  	if (!fbcon_is_active(vc, info) || par->blank_state !=3D FB_BLANK_UNBLAN=
K)
>  		fbcon_del_cursor_work(info);
>  	else

[Severity: High]
Can this leak backlight_device.use_count across framebuffer
unregistration?

do_register_framebuffer() sets info->blank =3D FB_BLANK_POWERDOWN before
calling fbcon_fb_registered().  During initial takeover, fbcon_switch()
now calls fb_blank(info, FB_BLANK_UNBLANK), which calls
fb_bl_notify_blank() and increments bd->use_count to 1.

When that framebuffer is unregistered (for example, simpledrm handing over
to a native GPU driver), do_unregister_framebuffer() never blanks it or
notifies backlight devices, leaking that reference.

Once the replacement framebuffer registers and increments bd->use_count
to 2, console blanking only decrements it to 1.  BL_CORE_FBBLANK is then
never set and the backlight never turns off when the console blanks.

[Severity: Medium]
What happens if fb_blank(info, FB_BLANK_UNBLANK) returns non-zero here?

When fbops->fb_blank() returns non-zero, fb_blank() restores info->blank
to old_blank, while par->blank_state stays FB_BLANK_UNBLANK.  The check
below then calls fbcon_add_cursor_work(info) and schedules cursor blinking
even though the unblank failed.

This also retries failed unblanks immediately: fbcon_unblank() calls
update_screen(vc) -> fbcon_switch(vc) with console_blanked already 0, so a
failure such as drm_fb_helper_blank() returning -EBUSY during
oops_in_progress is invoked a second time right away.

For drivers that return 1 from fbops->fb_blank() (such as uvesafb_blank()
performing a blocking netlink VBE call when VBE/PM is unsupported),
info->blank stays FB_BLANK_POWERDOWN and every subsequent fbcon_switch()
(such as ESC[3J via flush_scrollback()) repeats it under console_lock().

[Severity: Medium]
Does calling fb_blank(info, FB_BLANK_UNBLANK) here leak the clock enable
count in ep93xx-fb?

ep93xxfb_probe() calls clk_prepare_enable(fbi->clk) before
register_framebuffer(info), and ep93xxfb_blank() unconditionally calls
clk_enable(fbi->clk) on FB_BLANK_UNBLANK without tracking prior state.
The new fbcon_switch() call during registration bumps enable_count to 2.

The same double-enable happens in multi-framebuffer setups if ep93xx-fb is
unblanked via sysfs or FBIOBLANK while another framebuffer is in front,
since par->blank_state remains blanked and fb_blank() does not
short-circuit when old_blank =3D=3D blank.

Later console blanking only calls clk_disable() once so the clock is never
gated, and ep93xxfb_remove() calls clk_disable_unprepare() once, leaking
the enable reference and triggering WARN_ON(core->enable_count > 0) in
clk_unprepare().

[Severity: Medium]
Will invoking fb_blank(info, FB_BLANK_UNBLANK) during
register_framebuffer() overwrite ssd1307fb's OLED contrast with 0?

ssd1307fb_probe() registers its backlight device with NULL props (leaving
bl->props.brightness at 0) and assigns info->bl_dev before calling
register_framebuffer(info), initializing bl->props.brightness from
par->contrast (127) only after register_framebuffer() returns.

Because fbcon_switch() now runs fb_blank(info, FB_BLANK_UNBLANK) inside
register_framebuffer(), fb_bl_notify_blank() -> backlight_update_status()
-> ssd1307fb_update_bl() reads the still-zero brightness, sets
par->contrast to 0, and programs contrast 0 over I2C.

When register_framebuffer() returns, ssd1307fb_probe() copies that
clobbered 0 into bl->props.brightness, leaving the panel at minimum
contrast until userspace adjusts it.

[Severity: Low]
Is the extra fb_blank(info, FB_BLANK_UNBLANK) call redundant right after
fb_set_par() on initial takeover and cross-framebuffer VT switches?

During initial takeover, fbcon_init() calls fb_set_par() before
fbcon_switch() runs, and fb_set_par() does not clear info->blank from
FB_BLANK_POWERDOWN.  On atomic DRM drivers, fbcon_switch() then calls
drm_fb_helper_blank() -> drm_client_modeset_commit_atomic().

That triggers a second full synchronous drm_atomic_commit() and a hardware
vblank wait per active CRTC while console_lock() is held.  Native drivers
such as smscufx similarly repeat a full USB ufx_set_vid_mode() right after
fb_set_par().

[Severity: Medium]
Can triggering fb_blank(info, FB_BLANK_UNBLANK) synchronously inside
register_framebuffer() break probe ordering in ep93xx-fb and au1200fb?

In ep93xxfb_probe(), clk_prepare_enable(fbi->clk) precedes
register_framebuffer(), so ep93xxfb_blank(0, info) double-enables the
clock; removal or failed_framebuffer unwind then hits
WARN(core->enable_count > 0) in clk_core_unprepare().

In au1200fb_drv_probe(), register_framebuffer() runs before
au1200fb_fb_set_par(), request_irq(), and au1200_setpanel().  Running
au1200fb_fb_blank(0, fbi) during registration calls au1200_setpanel()
prematurely and twice, doubling clk_prepare_enable() on lcd_intclk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797587418.gi=
t.j@gnu.org?part=3D1
