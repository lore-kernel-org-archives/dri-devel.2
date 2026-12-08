Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB26606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeUKO5xE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12C8010E034;
	Tue,  8 Dec 2026 15:53:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1214D10E034
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:53:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B974040455;
 Tue,  8 Dec 2026 15:53:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9711F0092B;
 Tue,  8 Dec 2026 15:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745209;
 bh=g/I6KF5ZFUv1RKQ/VyO+gTCC9uhn4B84p/yNgNblAfY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PeUKO5xEJcpSA7FmtBc/ef9q0Vy7rE+ucZac80ffcaSVDcVG0aex4jDQX+zXWi8en
 j78lZBkykMYZwpJra/8lhct7Sf81y+v9vX3QSLNaofD5pdzyy08fWpdB+gV0kagVe5
 T3lHlrxBJ3MXt8cHfr7Y5TBxsWp1zJPpBrMYZDQIo0LUEa8EWOBDy0eHNXpWuiLFEz
 422k15NleLjQ7ravmxN8mX0DRNcJ0Y7UK05Sr9r2krNxGiHV0wv0N9P7FzbYpDVDfI
 JK7iLSzjd2Nw5y1TKE+B/g974G7K/jT519oP12ksnXciRq9hscqT47mZ4MqGaakX2n
 VTBOUnFT8KIfg==
Message-ID: <sashiko-outbox-256955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/fbdev-dma: Copy the shadow buffer on unblank
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261208153310.2383544-1-angelo.compagnucci@gmail.com>
References: <20261114201351.2788719-1-angelo.compagnucci@gmail.com>
 <20261208153310.2383544-1-angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:53:29 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/fbdev-dma: missing cache flush before shadow blit on
  unblank
--

commit 5c346af21c34b50868b5c55398593205d79bdc78
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

drm/fbdev-dma: Copy the shadow buffer on unblank

This commit adds a custom fb_blank callback for shadowed fbdev-dma
framebuffers that copies the full shadow buffer into framebuffer memory
before unblanking.

> diff --git a/drivers/gpu/drm/drm_fbdev_dma.c b/drivers/gpu/drm/drm_fbdev_=
dma.c
> index 452f844003504..3effc5c05d9ce 100644
> --- a/drivers/gpu/drm/drm_fbdev_dma.c
> +++ b/drivers/gpu/drm/drm_fbdev_dma.c

[ ... ]

> @@ -196,6 +187,45 @@ static const struct drm_fb_helper_funcs drm_fbdev_dm=
a_helper_funcs =3D {
>   * struct drm_fb_helper
>   */
> =20
> +static int drm_fbdev_dma_shadowed_fb_blank(int blank, struct fb_info *in=
fo)
> +{
> +	struct drm_fb_helper *fb_helper =3D info->par;
> +	struct drm_clip_rect clip =3D {
> +		.x2 =3D fb_helper->fb->width,
> +		.y2 =3D fb_helper->fb->height,
> +	};
> +
> +	/*
> +	 * Turning the display on shows the framebuffer memory. Copy the
> +	 * shadow buffer into it first, so it holds what was drawn. This
> +	 * does not need the display; the damage worker still flushes the
> +	 * damage once the display is on.
> +	 *
> +	 * The copy takes a mutex, so skip it during an oops, where the
> +	 * console is unblanked in atomic context. drm_fb_helper_blank()
> +	 * does nothing then.
> +	 */
> +	if (blank =3D=3D FB_BLANK_UNBLANK && !oops_in_progress)
> +		drm_fbdev_dma_damage_blit(fb_helper, &clip);
> +
> +	return drm_fb_helper_blank(blank, info);
> +}

[Severity: Medium]
Can drm_fbdev_dma_damage_blit() read stale data from info->screen_buffer
here on VIVT write-back (such as ARM926EJ-S / SAM9G25) and VIPT-aliasing
CPUs?

The shadow buffer is allocated with vzalloc(), while userspace mmaps the
same pages via fb_deferred_io_mmap() at a different cacheable virtual
address.  Normally, fb_deferred_io_work() calls mapping_wrprotect_range()
-> page_vma_mkclean_one() -> flush_cache_page() before blitting.

Here, FBIOBLANK runs synchronously in the userspace process context without
flushing dirty userspace cache lines to RAM.  Reading info->screen_buffer
through the kernel vmalloc alias misses those dirty userspace writes and
copies stale pixels into the DMA framebuffer on unblank.

Worse, those reads populate clean cache lines at the kernel vmalloc alias.
When fb_deferred_io_work() later runs flush_cache_page() per page, it only
flushes the userspace address or colour (as in arm926_flush_user_cache_rang=
e()
or flush_cache_pages()), so the deferred blit still hits stale kernel lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208153310.2383=
544-1-angelo.compagnucci@gmail.com?part=3D1
