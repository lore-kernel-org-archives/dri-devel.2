Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18720606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8blbdWM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BDF610E02D;
	Fri, 18 Dec 2026 18:42:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8204610E758
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:42:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9BB560603;
 Fri, 18 Dec 2026 18:42:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518501F000D9;
 Fri, 18 Dec 2026 18:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619320;
 bh=/Aa0LVySMy2BZEUlOhUFZnWu9CLsSu5HxkFcymk1EyU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=e8blbdWMwKxk9QfDifaP+WsdVVcnENj0vtg6Z+ZU9AVaK+2N8hht4GXEvWHAHAbBY
 joJuY3c430v+BF8S1BqIw5o93skUeseoxgN0f6eYjslMtIYjr+zSNdIQoSBFADFmSm
 nOLQtWavVEdwQu3ZGt5tYmoT/MJy5y1dClFTXEzP0E8BluR4q2r13uXizbdqYJoOQ6
 /r+c+anJQJXt83xhrZXGMynWUnr4SnjJR7cpdnQuW5n0ZWcOawgppYxA0gure/s0B8
 /+23Yd7QwvjJhioY3YqPA2tG5AXWt+P9BPCVUywQr3ObCqQCQk7XNf53IYAfhSIm2g
 Rs2JTTW8Ww4sQ==
Message-ID: <sashiko-outbox-278418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/42] drm/color-mgmt: Expose drm_get_color_range_name
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:41:59 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm: unused kunit/visibility.h include left in drm_color_mgmt.c
- [Low] drm: deleted drm_color_mgmt.c comment misgroups gamma IOCTLs
--

commit 623ce6d206ed986438f094c6203e7781a01ebe81
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/color-mgmt: Expose drm_get_color_range_name

This commit exports drm_get_color_range_name() with EXPORT_SYMBOL() and mov=
es
its declaration from drm_crtc_internal.h to include/drm/drm_color_mgmt.h.

> diff --git a/drivers/gpu/drm/drm_color_mgmt.c b/drivers/gpu/drm/drm_color=
_mgmt.c
> index de219c23322f9..a65fef5702ab0 100644
> --- a/drivers/gpu/drm/drm_color_mgmt.c
> +++ b/drivers/gpu/drm/drm_color_mgmt.c
> @@ -512,7 +512,7 @@ const char *drm_get_color_range_name(enum drm_color_r=
ange range)
> =20
>  	return color_range_name[range];
>  }
> -EXPORT_SYMBOL_IF_KUNIT(drm_get_color_range_name);
> +EXPORT_SYMBOL(drm_get_color_range_name);

[Severity: Low]
Can #include <kunit/visibility.h> be dropped from drm_color_mgmt.c now?
This was the last remaining EXPORT_SYMBOL_IF_KUNIT() in the file, so the
include is now unused.

[ ... ]

> diff --git a/drivers/gpu/drm/drm_crtc_internal.h b/drivers/gpu/drm/drm_cr=
tc_internal.h
> index c7aeb69b54c9d..bea1fbf80e897 100644
> --- a/drivers/gpu/drm/drm_crtc_internal.h
> +++ b/drivers/gpu/drm/drm_crtc_internal.h

[ ... ]

> @@ -119,9 +118,6 @@ int drm_mode_mmap_dumb_ioctl(struct drm_device *dev,
>  int drm_mode_destroy_dumb_ioctl(struct drm_device *dev,
>  				void *data, struct drm_file *file_priv);
> =20
> -/* drm_color_mgmt.c */
> -const char *drm_get_color_range_name(enum drm_color_range range);
> -
>  /* IOCTLs */
>  int drm_mode_gamma_get_ioctl(struct drm_device *dev,
>  			     void *data, struct drm_file *file_priv);

[Severity: Low]
Should the /* drm_color_mgmt.c */ comment stay above the gamma ioctl
declarations?  drm_mode_gamma_get_ioctl() and drm_mode_gamma_set_ioctl()
live in drm_color_mgmt.c, so deleting it groups them under
/* drm_dumb_buffers.c */ right after another /* IOCTLs */ heading.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D7
