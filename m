Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A713F606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 21:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFH4N9Yr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E83A510E4DF;
	Wed, 23 Dec 2026 21:01:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D694B10E4DF
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:01:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 90B1D436A8;
 Wed, 23 Dec 2026 21:01:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6226C1F000D9;
 Wed, 23 Dec 2026 21:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798059692;
 bh=EnZqngjiGtjiOKL2SM5b+CBmb03/RYZiPNmVdxvcYbI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IFH4N9YrR+BkSBBvB7bRVWz26A5e6o7290nx1NON0dZu3CLzqymJwk2uli+7BQLxi
 6tQeUqiJfV95EjCwU1xhSR016qzwFRxl+0gcRWYHCRd7shv7JwkvLnE7/G8/hx4uAe
 osoMqPhMlr+hfu0BE/0slT7jh5bkd2dpSpxBTZ1BdoRF3SbMCD9C+Cj4BBSnwqIUmH
 BnZ63SH337C+9tvDpNCgIpBkoQIlXJAQKXXox98rP7Z3w2Fsn04Gz+Px0vfwVS/Fxd
 mQ4LKuGvaT9RMIuaPhiUzeDrv49myiqE6GSnc1vZ8Wgn0O5eixBIH9+1FMxDbLVrQ2
 iKkdUmiot3ILw==
Message-ID: <sashiko-outbox-286594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] drm/mipi-dbi: Move the CPU access out of
 mipi_dbi_buf_copy()
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223205233.1381910-3-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
 <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
 <20261223205233.1381910-3-angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 21:01:31 +0000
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
- [Medium] drm/mipi-dbi: unnecessary DMA-BUF sync on no-damage atomic
  plane updates
--

commit c2071c97030a4012768a232efeba104b67423359
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

drm/mipi-dbi: Move the CPU access out of mipi_dbi_buf_copy()

This commit moves the drm_gem_fb_begin_cpu_access() and
drm_gem_fb_end_cpu_access() calls out of mipi_dbi_buf_copy() and into
drm_mipi_dbi_plane_helper_atomic_update() and ili9225_fb_dirty().

> diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_db=
i.c
> index 1583f7248573b..55c22daf381ac 100644
> --- a/drivers/gpu/drm/drm_mipi_dbi.c
> +++ b/drivers/gpu/drm/drm_mipi_dbi.c

[ ... ]

> @@ -363,12 +360,20 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct=
 drm_plane *plane,
>  	if (!fb)
>  		return;
> =20
> -	if (drm_dev_enter(plane->dev, &idx)) {
> -		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rec=
t))
> -			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
> -					  &shadow_plane_state->fmtcnv_state);
> -		drm_dev_exit(idx);
> -	}
> +	if (!drm_dev_enter(plane->dev, &idx))
> +		return;
> +
> +	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
> +		goto out_drm_dev_exit;
> +
> +	if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect=
))
> +		mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
> +				  &shadow_plane_state->fmtcnv_state);
> +
> +	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
> +
> +out_drm_dev_exit:
> +	drm_dev_exit(idx);
>  }

[Severity: Medium]
Should drm_atomic_helper_damage_merged() be checked before calling
drm_gem_fb_begin_cpu_access()?

drm_atomic_helper_damage_merged() only inspects plane state and returns
false when there is no intersecting damage, such as when the plane is not
visible.

For an imported dma-buf framebuffer, calling drm_gem_fb_begin_cpu_access()
and drm_gem_fb_end_cpu_access() unconditionally still performs
full-framebuffer cache maintenance and waits on implicit write fences even
though mipi_dbi_fb_dirty() is never called.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223205233.1381=
910-1-angelo.compagnucci@gmail.com?part=3D2
