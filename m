Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9BC606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZLoPLnR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F44810E772;
	Thu, 24 Dec 2026 19:39:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5321D10E772
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:39:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 232A560D18;
 Thu, 24 Dec 2026 19:39:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1711F000D9;
 Thu, 24 Dec 2026 19:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798141178;
 bh=3DVbZV7WoxvH1stqtp90n/iDaugMjvJz4Tt98dISz4M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QZLoPLnRMKk3Hxd0nyAgTG20AyRm0YnGqEp0la4YAMgiVqhAOVA4ZeD+S2r/yo9DY
 1j5kN8j7EOuBBrbY32tg9l8u1Sf83supOoZwyYLg0UU65tGKFHEtHYPiqOKLgJZb5x
 6SjRpaAYcn/v6bzN+x7RAvWu32n2E7XdbLqIa2xLtPoVjVIiAPdxg1tANJclNprrep
 S+1WNdz/KQwgSuD+hqJ2TEV1dqA6wB2QFfUAbhIIQZhbQMVpdtSEfR5CU11SSL04WT
 VSKnD8bkwzp9IOH99RsddvfaiFh7l6MZ2ccnjEHj4wIS94kg4gVdGHcZRNgY8jrhqa
 hlUTAJmtdEcsg==
Message-ID: <sashiko-outbox-287661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] drm/fb-helper: Keep blanked outputs off across
 restores
To: "Anush Veeranala" <j@gnu.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <ec8188d5a559c4e219f3ac3aaaf0606a37d5fa52.1798137943.git.j@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
 <ec8188d5a559c4e219f3ac3aaaf0606a37d5fa52.1798137943.git.j@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 19:39:38 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/fb-helper: stale FB_ACTIVATE_KD_TEXT forces restore in
  set_par() callers
- [Low] drm/fb-helper: drm_fb_helper_dpms() corrupts dpms_mode on oops
  -EBUSY
--

commit d17d2709ae6166b04912606a3e29460b68f78c7e
Author: Anush Veeranala <j@gnu.org>

drm/fb-helper: Keep blanked outputs off across restores

This commit records the last requested DPMS mode in drm_fb_helper so
that unforced restores on atomic drivers keep blanked outputs off, and
changes drm_fb_helper_hotplug_event() to restore unforced instead of
calling drm_fb_helper_set_par().

Link: https://lore.kernel.org/r/jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWr=
GAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=3D@protonm=
ail.com

> diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm=
/clients/drm_fbdev_helper.c
> index 415764ee086a8..003609aa9ba80 100644
> --- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
> +++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c

[ ... ]

> @@ -141,13 +162,27 @@ int drm_fb_helper_restore_fbdev_mode_unlocked(struc=
t drm_fb_helper *fb_helper, b
>  }
>  EXPORT_SYMBOL(drm_fb_helper_restore_fbdev_mode_unlocked);
> =20
> -static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
> +static int drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
>  {
>  	struct drm_fb_helper *fb_helper =3D info->par;
> =20
> +	/*
> +	 * Record the mode even when an oops or a DRM master keeps it from
> +	 * being committed: fbcon counts the console blanked or unblanked all
> +	 * the same, and the next restore applies it. An oops can't take the
> +	 * lock.
> +	 */
> +	if (oops_in_progress) {
> +		WRITE_ONCE(fb_helper->dpms_mode, dpms_mode);
> +		return -EBUSY;
> +	}

[Severity: Low]
Can writing fb_helper->dpms_mode unconditionally before returning -EBUSY
leave dpms_mode out of sync with fbcon when a blanking request races with
a non-fatal oops?

If a userspace FBIOBLANK ioctl arrives while oops_in_progress is set on a
framebuffer fbcon is not actively drawing on, fb_blank() rolls back
info->blank and fbcon_fb_blanked() skips updating fbcon's blank state
because ret is non-zero.

Because fb_helper->dpms_mode was already overwritten with a blanked mode,
the next unforced atomic restore turns the outputs off while fbcon still
considers the console unblanked.  Since an oops itself only unblanks,
should this only record DRM_MODE_DPMS_ON when oops_in_progress is set?

[ ... ]

> @@ -1826,7 +1860,15 @@ int drm_fb_helper_hotplug_event(struct drm_fb_help=
er *fb_helper)
>  	drm_setup_crtcs_fb(fb_helper);
>  	mutex_unlock(&fb_helper->lock);
> =20
> -	drm_fb_helper_set_par(fb_helper->info);
> +	/*
> +	 * Not drm_fb_helper_set_par(), which forces the restore while
> +	 * FB_ACTIVATE_KD_TEXT is set in info->var.activate. fbcon clears it
> +	 * only when it next draws, so a switch to text mode while fbcon is
> +	 * suspended leaves it set, and a forced restore lights blanked
> +	 * outputs.
> +	 */
> +	if (!oops_in_progress)
> +		__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false);

[Severity: Medium]
Does bypassing drm_fb_helper_set_par() only here leave other callers
exposed to a stale FB_ACTIVATE_KD_TEXT in info->var.activate?

Contrary to the comment, fbcon drawing paths never clear
FB_ACTIVATE_KD_TEXT.  After fbcon_unblank() sets it via fb_set_var(),
drm_fb_helper_set_par() reads it without clearing it, so it stays set
until a VT switch, resize, or FBIOPUT_VSCREENINFO overwrites it.

Callers that reach drm_fb_helper_set_par() without stripping the flag,
such as fbdev sysfs writes via activate_locked(), still trigger a forced
restore.  When fbdev is blanked, that lights the outputs and resets
fb_helper->dpms_mode to DRM_MODE_DPMS_ON behind fbcon's back.

Should FB_ACTIVATE_KD_TEXT be cleared once consumed in
drm_fb_helper_set_par() instead of only working around it here?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798137943.gi=
t.j@gnu.org?part=3D2
