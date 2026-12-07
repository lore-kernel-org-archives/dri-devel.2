Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4042F606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PbZgHnyH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VWutS158;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kypT5Z8j;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b5J1rA3M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BC0610E4EC;
	Mon,  7 Dec 2026 10:08:39 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C974F10E494
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:08:28 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id A227A3F0E1;
 Mon,  7 Dec 2026 10:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796637698; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WsVpKmANVgwn/rTijc9kKT7rKO2sOTzLFjRV4Me4Wn8=;
 b=PbZgHnyHu8x7OZGpgV7NYNOintYvP5N6A85Zz5ikLrwGRTc5BPFsgA7zLEJ3bjE0dkdwXL
 JSCXBH+XbonaxrQfCaYD/sOzGtu+oh3ZTTsCygpt+iZdAHZUKrqR3sf6gDdeTK3wYozsN3
 LqHRaRV2cTbg4+YE8i5XW7KECXBHvuc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796637698;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WsVpKmANVgwn/rTijc9kKT7rKO2sOTzLFjRV4Me4Wn8=;
 b=VWutS158TjIZcxX9/y+OdHvXUBWHcH9QP6m2E67YHVWhWOnwM3++knQdQIPpmq2cYYwXC7
 voGWfvbnyJuULOCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796637697; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WsVpKmANVgwn/rTijc9kKT7rKO2sOTzLFjRV4Me4Wn8=;
 b=kypT5Z8jj+6mck1Ylm6QZKbcVMKiGadz4P+vQvwT/UaKIUcuMp5Acr3eNozsE9hiVQsrR5
 c2dHqVOV2vF6a7l7+ys2EqB3d1lMT2sCjMXsaCPveit/nPkPXYYBvMWWDVVe/PbtdwIuQd
 ZtF9ODq77ira3lAe9gZc7RfFQ2KgLFQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796637697;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WsVpKmANVgwn/rTijc9kKT7rKO2sOTzLFjRV4Me4Wn8=;
 b=b5J1rA3MSIDOmSe4eRKa3E5hIlJx4d6fpu3VDhTOnn9wm3HfNCKleC+MsOQwT7d+0vmh9q
 DTW0CljKLn3/7SCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3E1EC134C6;
 Mon,  7 Dec 2026 10:01:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 0sPrNACEFmuGUwAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Mon, 07 Dec 2026 10:01:37 +0000
Message-ID: <39dd7f51-4d9d-4c94-a4f7-65705840272c@suse.de>
Date: Mon, 7 Dec 2026 11:01:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
To: Anush Veeranala <j@gnu.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <87y0a1vbsx.fsf@gnu.org>
Content-Language: en-US
From: Thomas Zimmermann <tzimmermann@suse.de>
Autocrypt: addr=tzimmermann@suse.de; keydata=
 xsBNBFs50uABCADEHPidWt974CaxBVbrIBwqcq/WURinJ3+2WlIrKWspiP83vfZKaXhFYsdg
 XH47fDVbPPj+d6tQrw5lPQCyqjwrCPYnq3WlIBnGPJ4/jreTL6V+qfKRDlGLWFjZcsrPJGE0
 BeB5BbqP5erN1qylK9i3gPoQjXGhpBpQYwRrEyQyjuvk+Ev0K1Jc5tVDeJAuau3TGNgah4Yc
 hdHm3bkPjz9EErV85RwvImQ1dptvx6s7xzwXTgGAsaYZsL8WCwDaTuqFa1d1jjlaxg6+tZsB
 9GluwvIhSezPgnEmimZDkGnZRRSFiGP8yjqTjjWuf0bSj5rUnTGiyLyRZRNGcXmu6hjlABEB
 AAHNJ1Rob21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPsLAjgQTAQgAOAIb
 AwULCQgHAgYVCgkICwIEFgIDAQIeAQIXgBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftODH
 AAoJEGgNwR1TC3ojx1wH/0hKGWugiqDgLNXLRD/4TfHBEKmxIrmfu9Z5t7vwUKfwhFL6hqvo
 lXPJJKQpQ2z8+X2vZm/slsLn7J1yjrOsoJhKABDi+3QWWSGkaGwRJAdPVVyJMfJRNNNIKwVb
 U6B1BkX2XDKDGffF4TxlOpSQzdtNI/9gleOoUA8+jy8knnDYzjBNOZqLG2FuTdicBXblz0Mf
 vg41gd9kCwYXDnD91rJU8tzylXv03E75NCaTxTM+FBXPmsAVYQ4GYhhgFt8S2UWMoaaABLDe
 7l5FdnLdDEcbmd8uLU2CaG4W2cLrUaI4jz2XbkcPQkqTQ3EB67hYkjiEE6Zy3ggOitiQGcqp
 j//OwE0EWznS4AEIAMYmP4M/V+T5RY5at/g7rUdNsLhWv1APYrh9RQefODYHrNRHUE9eosYb
 T6XMryR9hT8XlGOYRwKWwiQBoWSDiTMo/Xi29jUnn4BXfI2px2DTXwc22LKtLAgTRjP+qbU6
 3Y0xnQN29UGDbYgyyK51DW3H0If2a3JNsheAAK+Xc9baj0LGIc8T9uiEWHBnCH+RdhgATnWW
 GKdDegUR5BkDfDg5O/FISymJBHx2Dyoklv5g4BzkgqTqwmaYzsl8UxZKvbaxq0zbehDda8lv
 hFXodNFMAgTLJlLuDYOGLK2AwbrS3Sp0AEbkpdJBb44qVlGm5bApZouHeJ/+n+7r12+lqdsA
 EQEAAcLAdgQYAQgAIAIbDBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftOH6AAoJEGgNwR1T
 C3ojVSkIALpAPkIJPQoURPb1VWjh34l0HlglmYHvZszJWTXYwavHR8+k6Baa6H7ufXNQtThR
 yIxJrQLW6rV5lm7TjhffEhxVCn37+cg0zZ3j7zIsSS0rx/aMwi6VhFJA5hfn3T0TtrijKP4A
 SAQO9xD1Zk9/61JWk8OysuIh7MXkl0fxbRKWE93XeQBhIJHQfnc+YBLprdnxR446Sh8Wn/2D
 Ya8cavuWf2zrB6cZurs048xe0UbSW5AOSo4V9M0jzYI4nZqTmPxYyXbm30Kvmz0rYVRaitYJ
 4kyYYMhuULvrJDMjZRvaNe52tkKAvMevcGdt38H4KSVXAylqyQOW5zvPc4/sq9c=
In-Reply-To: <87y0a1vbsx.fsf@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 XM_UA_NO_VERSION(0.01)[]; RCPT_COUNT_SEVEN(0.00)[8];
 RCVD_TLS_ALL(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[gmail.com,ffwll.ch,oss.qualcomm.com,lists.freedesktop.org,vger.kernel.org];
 TO_DN_SOME(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo, suse.com:url,
 gnu.org:email]
X-Spam-Score: -13.29
X-Spam-Level: 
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Am 07.12.26 um 07:34 schrieb Anush Veeranala:
> When fbcon blanks the console, drm_fb_helper_blank() commits the fbdev
> client's modeset with the CRTCs inactive. Three events commit that
> modeset again with the CRTCs active: a restore, which drm_lastclose()
> runs when the device's last user closes it, a hotplug event, which ends
> in one, and a pan: fbcon pans on a switch between text consoles, which
> leaves the console blanked, and fb_set_var() after each mode set. fbcon
> isn't told and still counts the console as blanked, so it doesn't blank
> it again, and consoleblank's timer, which runs only while the console
> is unblanked, doesn't restart. The display stays on until a key is
> pressed.
>
> Opening and closing the DRM device, as fwupd does to read the screen
> size, plugging in a display or running chvt is enough. On a laptop
> serving headless with its lid closed, the internal panel then stays lit
> indefinitely.
>
> Remember the DPMS mode of the last blank request in the fb helper, and
> have unforced restores on atomic drivers commit in that mode through
> drm_client_modeset_dpms(), so the outputs of a blanked fbdev stay off
> until it is unblanked. The mode is remembered even when a DRM master
> makes the request's commit fail, since fbcon counts the console blanked
> or unblanked all the same, and the next restore applies it.
>
> Have a hotplug event restore unforced, rather than through
> drm_fb_helper_set_par(), which forces the restore while
> FB_ACTIVATE_KD_TEXT is set in info->var.activate: fbcon clears it only
> when it next draws, so a switch to text mode while fbcon is suspended
> leaves it set, and a forced restore lights blanked outputs.
>
> Pans on a blanked fbdev check the new offsets with
> drm_client_modeset_check(), so offsets a CRTC can't show are still
> refused, then skip their commit and leave the offsets to the next one,
> such as the unblank's. Committing them with the CRTCs inactive would
> take a variant of drm_client_modeset_dpms() for callers that hold the
> master lock, as drm_fb_helper_pan_display() does.
>
> Forced restores still light the outputs, and set the remembered mode to
> on so that the restores and pans after them keep the outputs lit: fbcon
> forces one when switching back to text mode and unblanks right after,
> an unblank that can't commit while the previous DRM master, such as
> Xorg, still holds the device, and sysrq forces one to show the console.
>
> Legacy drivers keep committing with the outputs on, since their DPMS
> only sets the connectors' DPMS property and wouldn't apply a
> configuration that a hotplug changed.
>
> Claude Code (Claude Opus 5.5) found the cause and wrote this patch and
> its description, in a session I started to find out why a blanked
> laptop panel stayed lit.

That wall of test is terrible to read and I've fallen asleep half-way 
though. Please cut this down to the important parts.

It sounds like there are two cases handled here: DRM interacting with 
fbdev (via lastclose and hotplug), and fbcon interacting with fbdev (via 
pan). That could be 2 or 3 patches, each explaining its own case.

If I understand this correctly, the fix here is to maintain some state 
behind the back of fbcon until it unblanks by itself. Right?

Best regards
Thomas

>
> Fixes: bbb1e52402b2 ("drm/fb-helper: atomic restore_fbdev_mode()..")
> Signed-off-by: Anush Veeranala <j@gnu.org>
> ---
>
> Notes:
>      Changes in v4:
>      - Check a blanked pan's offsets with drm_client_modeset_check(), which
>        Sashiko's review of v3 found missing: v3 accepted offsets a CRTC
>        can't show, which with heads of different sizes made the unblank's
>        commit fail and left the outputs off on an unblanked console.
>      - Have a hotplug event restore unforced, rather than through
>        drm_fb_helper_set_par(), as the same review suggested: a
>        FB_ACTIVATE_KD_TEXT left in info->var.activate by a switch to text
>        mode while fbcon is suspended forced the restore, which lit blanked
>        outputs. Not reproduced: it needs that switch during a resume.
>      
>      Changes in v3:
>      - Keep blanked outputs off across pans too, which Sashiko's review of
>        v2 found lit them: fbcon pans on a switch between text consoles,
>        which leaves the console blanked, and fb_set_var() after each mode
>        set. A pan on a blanked fbdev now skips its commit, and the next
>        commit, such as the unblank's, applies its offsets.
>      - Name pans in the subject.
>      
>      Changes in v2:
>      - Set the remembered mode to on at forced restores, which Sashiko's
>        review of v1 found missing. v1 kept the last blank's mode, so a
>        restore after a forced one turned the outputs off again: at once,
>        the delayed hotplug that sysrq's restore runs, and, after an
>        FBIOBLANK in graphics mode, which fbcon ignores, the device's close
>        that followed the switch back to text mode, on a console that
>        counted itself unblanked.
>      - Comment why a request's mode is remembered when its commit fails.
>        Remembering it only on success, as the review also suggested, lit
>        the outputs at the close after a blank refused while a program held
>        the device, on a blanked console, and left them off at the close
>        after an unblank refused the same way, on an unblanked one.
>      
>      v3: https://lore.kernel.org/r/877bhm3wyi.fsf@gnu.org
>      v2: https://lore.kernel.org/r/87fqwbit6c.fsf@gnu.org
>      v1: https://lore.kernel.org/r/875wx7rfwp.fsf@gnu.org
>      
>      I tested this on drm-misc-next at b5a1ab58fb65 in QEMU 10.0.13 with
>      its qxl display, consoleblank=6, and PREEMPT, PROVE_LOCKING and
>      DEBUG_ATOMIC_SLEEP on. A program running as init read each CRTC's
>      active from debugfs's atomic state, and the console's blank with
>      TIOCL_BLANKEDSCREEN, after each step. Writing "on" to a connector's
>      status in sysfs stood in for plugging in a display, and the program
>      holding the device open, as its first opener and so its DRM master,
>      for a compositor or fwupd. It switched consoles with VT_ACTIVATE, as
>      chvt does.
>      
>        outputs after                                       before  v3   v4
>        the console blanked                                 off     off  off
>        the device's last user closed it                    on      off  off
>        a display was plugged in                            on      off  off
>        an unblank, as a keypress does                      on      on   on
>        a switch to KD_GRAPHICS and back to KD_TEXT with
>        the device held, as Xorg exits, then its close      on      on   on
>        another display was plugged in, blanked again       on      off  off
>        a blank with the device held, then its close        on      off  off
>        an unblank with the device held, then its close     on      on   on
>        FBIOBLANK in KD_GRAPHICS with the device held,
>        back to KD_TEXT, then its close                     on      on   on
>        a display plugged in with the device held, its
>        master dropped, then sysrq v                        on      on   on
>        a switch to VT 2, blanked again                     on      off  off
>        the device's last user closed it                    on      off  off
>        a switch back to VT 1                               on      off  off
>        FBIOPAN_DISPLAY on /dev/fb0, blanked again          on      off  off
>        FBIOPUT_VSCREENINFO on /dev/fb0, blanked again      on      off  off
>      
>      In a second boot, with a 1024x768 and an 800x600 head, as
>      video=Virtual-1:1024x768 video=Virtual-2:800x600e sets them, so that
>      xres is 800 and xres_virtual 1024:
>      
>                                                   before    v3    v4
>        the console blanked                        off       off   off
>        FBIOPAN_DISPLAY to xoffset 224, returning  -ENOSPC   0     -ENOSPC
>        the outputs after it                       off       off   off
>        the outputs after an unblank               on        off   on
>      
>      "Off" means every CRTC's active was 0, "on" that every enabled CRTC's
>      was 1. The console counted itself unblanked after the unblanks and the
>      switches back to KD_TEXT, and blanked after every other row, the sysrq
>      row included, on all three. After each unblank, the CRTCs of the
>      displays plugged in while blanked were on as well. Each kernel logged
>      the same three warnings at boot, none from DRM, and no others. Not
>      tested: legacy (non-atomic) drivers, which this leaves unchanged, and
>      real hardware.
>      
>      To reproduce from a serial console or SSH, as a keypress on the
>      console unblanks it, once the console has blanked:
>      
>        grep active= /sys/kernel/debug/dri/0/state   # active=0
>        : <> /dev/dri/card0                          # open and close it
>        grep active= /sys/kernel/debug/dri/0/state   # active=1
>      
>      Once it has blanked again, chvt to another text console does the same.
>      
>      Claude Code also wrote the program I tested with.
>
>   drivers/gpu/drm/clients/drm_fbdev_helper.c | 51 ++++++++++++++++++++--
>   include/drm/clients/drm_fbdev_helper.h     | 12 +++++
>   2 files changed, 60 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
> index 415764ee0..d1e505977 100644
> --- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
> +++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
> @@ -105,6 +105,22 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
>   		 * racing here, see drm_fb_helper_set_par().
>   		 */
>   		ret = drm_client_modeset_commit_locked(&fb_helper->client);
> +		/*
> +		 * Forced restores light the outputs, blanked or not: fbcon
> +		 * forces one when switching back to text mode and then
> +		 * unblanks, and sysrq forces one to show the console. Later
> +		 * restores, such as the delayed hotplug's below, keep them on.
> +		 */
> +		fb_helper->dpms_mode = DRM_MODE_DPMS_ON;
> +	} else if (fb_helper->dpms_mode != DRM_MODE_DPMS_ON &&
> +		   drm_drv_uses_atomic_modeset(fb_helper->dev)) {
> +		/*
> +		 * Keep blanked outputs off. Legacy DPMS doesn't commit the
> +		 * configuration, so legacy drivers keep committing it with the
> +		 * outputs on.
> +		 */
> +		ret = drm_client_modeset_dpms(&fb_helper->client,
> +					      fb_helper->dpms_mode);
>   	} else {
>   		ret = drm_client_modeset_commit(&fb_helper->client);
>   	}
> @@ -130,7 +146,9 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
>    *
>    * This helper should be called from fbdev emulation's &drm_client_funcs.restore
>    * callback. It ensures that the user isn't greeted with a black screen when the
> - * userspace compositor releases the display device.
> + * userspace compositor releases the display device. If fbdev is blanked, the
> + * outputs stay off unless @force is set, which turns them on until the next
> + * blank request.
>    *
>    * Returns:
>    * 0 on success, or a negative errno code otherwise.
> @@ -146,6 +164,12 @@ static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
>   	struct drm_fb_helper *fb_helper = info->par;
>   
>   	mutex_lock(&fb_helper->lock);
> +	/*
> +	 * Record the mode even when a DRM master makes the commit fail: fbcon
> +	 * counts the console blanked or unblanked all the same, and the next
> +	 * restore applies it.
> +	 */
> +	fb_helper->dpms_mode = dpms_mode;
>   	drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
>   	mutex_unlock(&fb_helper->lock);
>   }
> @@ -372,6 +396,7 @@ void drm_fb_helper_prepare(struct drm_device *dev, struct drm_fb_helper *helper,
>   	helper->funcs = funcs;
>   	helper->dev = dev;
>   	helper->preferred_bpp = preferred_bpp;
> +	helper->dpms_mode = DRM_MODE_DPMS_ON;
>   }
>   EXPORT_SYMBOL(drm_fb_helper_prepare);
>   
> @@ -1251,7 +1276,17 @@ static int pan_display_atomic(struct fb_var_screeninfo *var,
>   	dy = var->yoffset - info->var.yoffset;
>   	pan_set(fb_helper, dx, dy);
>   
> -	ret = drm_client_modeset_commit_locked(&fb_helper->client);
> +	/*
> +	 * Keep blanked outputs off: the next commit, such as the one that
> +	 * unblanks them, applies the new offsets. Check them now, so that
> +	 * offsets a CRTC can't show are refused here, as a commit refuses
> +	 * them, rather than making that commit fail and leaving the outputs
> +	 * off.
> +	 */
> +	if (fb_helper->dpms_mode == DRM_MODE_DPMS_ON)
> +		ret = drm_client_modeset_commit_locked(&fb_helper->client);
> +	else
> +		ret = drm_client_modeset_check(&fb_helper->client);
>   	if (!ret) {
>   		info->var.xoffset = var->xoffset;
>   		info->var.yoffset = var->yoffset;
> @@ -1293,6 +1328,9 @@ static int pan_display_legacy(struct fb_var_screeninfo *var,
>    * drm_fb_helper_pan_display - implementation for &fb_ops.fb_pan_display
>    * @var: updated screen information
>    * @info: fbdev registered by the helper
> + *
> + * On atomic drivers, the outputs of a blanked fbdev stay off, and the new
> + * offsets take effect with the next commit, such as the one that unblanks it.
>    */
>   int drm_fb_helper_pan_display(struct fb_var_screeninfo *var,
>   			      struct fb_info *info)
> @@ -1826,7 +1864,14 @@ int drm_fb_helper_hotplug_event(struct drm_fb_helper *fb_helper)
>   	drm_setup_crtcs_fb(fb_helper);
>   	mutex_unlock(&fb_helper->lock);
>   
> -	drm_fb_helper_set_par(fb_helper->info);
> +	/*
> +	 * Not drm_fb_helper_set_par(), which forces the restore while
> +	 * FB_ACTIVATE_KD_TEXT is set in info->var.activate. fbcon clears it
> +	 * only when it next draws, so a switch to text mode while fbcon is
> +	 * suspended leaves it set, and a forced restore lights blanked
> +	 * outputs.
> +	 */
> +	__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false);
>   
>   	return 0;
>   }
> diff --git a/include/drm/clients/drm_fbdev_helper.h b/include/drm/clients/drm_fbdev_helper.h
> index 7575aaf34..95349ee4c 100644
> --- a/include/drm/clients/drm_fbdev_helper.h
> +++ b/include/drm/clients/drm_fbdev_helper.h
> @@ -187,6 +187,18 @@ struct drm_fb_helper {
>   	 */
>   	bool deferred_setup;
>   
> +	/**
> +	 * @dpms_mode:
> +	 *
> +	 * DPMS mode of the last blank request, or %DRM_MODE_DPMS_ON after a
> +	 * forced restore. On atomic drivers, pans and restores that aren't
> +	 * forced keep the outputs in this mode, as nothing tells fbcon that
> +	 * they turned them on.
> +	 *
> +	 * Protected by @lock.
> +	 */
> +	int dpms_mode;
> +
>   	/**
>   	 * @preferred_bpp:
>   	 *
>
> base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339

-- 
--
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)


