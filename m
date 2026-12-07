Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9D7606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 06:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0Nx/bD/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08A7B10E44A;
	Mon,  7 Dec 2026 06:49:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD2CE10E87D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 06:49:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D717561CF8;
 Mon,  7 Dec 2026 06:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8DC1F00936;
 Mon,  7 Dec 2026 06:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796626142;
 bh=hgj0o8bLMR4FS/6GyeoIex6Q2TKT43YpvhR5gqrzn08=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Y0Nx/bD/l8fp6upyaMzh/EokQ+Z/YAKwdzTu3pi2IclW2tiwpq4jGkGQfer5FEmtS
 jc1x2Y38ywVqjnif4+tzO05DylskkyIemmzjfdHRVWWQMCqK5EijaQHBUBI4/Wcngz
 LQExVMb88QBHooNJkRit8kPpYhRjaAhdjvGeBS0zFxXeZK8SXbzYzcMPD9B5CXIAiL
 dCFRpQn1UlYT4mfGs7+Iw2J++jpp5U22Ox+D8x0gW97QuyOtnzlQCa6C9SIISDU1RT
 AOjzh9zCcOnLqDkKuvH8xUimRXdvTisziV6a/WD6ydS3KzCsJ3MhRvBPJsRpjCdz8E
 W6Nsdi+tuLo2Q==
Message-ID: <sashiko-outbox-253419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
To: "Anush Veeranala" <j@gnu.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <87y0a1vbsx.fsf@gnu.org>
References: <87y0a1vbsx.fsf@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:49:02 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/fb-helper: stale kernel-doc on drm_fb_helper_set_par()
  mentions hotplug
--

commit 43d918b413cf84aac79ff9b7ab66eec434b91b36
Author: Anush Veeranala <j@gnu.org>

drm/fb-helper: Keep blanked outputs off across restore, hotplug and pan

This commit records the last requested DPMS mode in struct drm_fb_helper
so that unforced restores, hotplug events, and pans on atomic drivers
keep blanked outputs turned off instead of re-enabling them.

> diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm=
/clients/drm_fbdev_helper.c
> index 415764ee086a8..d1e5059774986 100644
> --- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
> +++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c

[ ... ]

> @@ -1826,7 +1864,14 @@ int drm_fb_helper_hotplug_event(struct drm_fb_help=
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
> +	__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false);
> =20
>  	return 0;
>  }

[Severity: Low]
Should the kernel-doc comment for drm_fb_helper_set_par() be updated now
that drm_fb_helper_hotplug_event() no longer calls it?  It still says
the function is called "later on through the hotplug callback."

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87y0a1vbsx.fsf@gnu.=
org?part=3D1
