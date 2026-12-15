Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85EB606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/G+iqHN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F84510E17C;
	Tue, 15 Dec 2026 07:39:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8E2810E1E2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:39:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8385D42D6B;
 Tue, 15 Dec 2026 07:39:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54BAD1F00936;
 Tue, 15 Dec 2026 07:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797320388;
 bh=OqQ7aMzmcPZIqDqw9S9huyN2y/7hYicOdsqOyjw7p58=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q/G+iqHN5mGjpNOxKLYysmJSrcMH+pQG0tJLQZRgSNW4WcluiXlFWhoKn/XGWvKD8
 0xBwnUvtXFjyj3s81D90rFidIk9J1lCoFuqWHD2dGNvu/wPP7fUdsrZx5M1NGVcKPF
 6vOJ7FFWJZoF4+9vp9qZDmpeUfSDEH+WIa+CFPuXCYsBsFhzF9PCZbrmPY5JyRv28f
 Q/ESryU9YcE9OAFlaYTD8PhA+Dz/IOmVxbTEIy85muHsDmwfPmSpqFB8RO69ccNnWZ
 l0K9rkhrBqpeyf56oNVmSiiPofWt62zzv410U/F1I/zgA+pngfLPEq/B61hmbMgXwS
 4kmkiSKPKShkA==
Message-ID: <sashiko-outbox-270141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/exynos: mixer: Validate VP framebuffer height
 in interlaced mode
To: "Chen-Yu Tsai" <wenst@chromium.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215072415.2975393-4-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
 <20261215072415.2975393-4-wenst@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:39:47 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/exynos: incomplete interlaced VP height check in
  mixer_atomic_check()
- [Low] drm/exynos: commit message falsely cites drm_gem_fb_create()
  32-bit OOB
--

commit dbffe0cd5b63010112d98fda2f6b7754d0098634
Author: Chen-Yu Tsai <wenst@chromium.org>

drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

This commit adds mixer_atomic_check() to reject interlaced modes when the
VP plane is enabled with a framebuffer shorter than 2 * fb->format->vsub.

> When using drm_gem_fb_create(), a 1-line plane also
> drops pitches[i] from the (height - 1) * pitches[i] + min_pitch +
> offsets[i] GEM size check, leaving fb->pitches[i] bounded only by
> UINT_MAX - offsets[i] and widening the out-of-bounds read to an
> arbitrary 32-bit offset.

[Severity: Low]
Is this drm_gem_fb_create() description accurate for exynos?

exynos_drm_mode_config_funcs uses exynos_user_fb_create(), not
drm_gem_fb_create().  exynos_user_fb_create() multiplies by height rather
than (height - 1) when checking GEM size, so even a 1-line plane keeps
fb->pitches[i] bounded by exynos_gem[i]->base.size - offsets[i].

> diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exyn=
os/exynos_mixer.c
> index 28901ec39cea7..424dce5ed86ce 100644
> --- a/drivers/gpu/drm/exynos/exynos_mixer.c
> +++ b/drivers/gpu/drm/exynos/exynos_mixer.c

[ ... ]

> @@ -940,6 +941,42 @@ static void mixer_disable_vblank(struct exynos_drm_c=
rtc *crtc)
>  	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
>  }
> =20
> +static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
> +			      struct drm_crtc_state *state)
> +{

[ ... ]

> +	/*
> +	 * Interlaced VP scanout programs VP_BOT_Y_PTR and VP_BOT_C_PTR one
> +	 * pitch past the top field. Ensure both luma and chroma planes have
> +	 * at least two scanlines so the bottom-field pointers stay in bounds.
> +	 */
> +	if (fb->height < 2 * fb->format->vsub) {
> +		DRM_DEV_DEBUG_KMS(ctx->dev,
> +				  "fb height %u too small for interlaced VP\n",
> +				  fb->height);
> +		return -EINVAL;
> +	}

[Severity: High]
Can interlaced VP scanout still read past the chroma GEM buffer when
fb->height is 4k + 2 (e.g., 6 or 10)?

For NV12/NV21 (vsub =3D=3D 2), exynos_user_fb_create() validates the chroma
plane for DIV_ROUND_UP(height, 2) =3D 2k + 1 scanlines (rows 0..2k).  This
check only rejects fb->height < 4, so an odd chroma line count passes.

In interlaced mode, vp_video_buffer() enables VP_MODE_LINE_SKIP (stride
of 2 lines per field row), sets VP_BOT_C_PTR to row 1, and programs
VP_SRC_HEIGHT to 2k + 1 for a full-frame scanout.  The bottom field then
reads chroma rows 1, 3, ..., 2k + 1, one scanline past the chroma buffer.

That causes a SysMMU page fault with IOMMU enabled, or an out-of-bounds
DMA read of adjacent physical memory without IOMMU.  Should this also
require fb->height to be a multiple of 2 * fb->format->vsub?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215072415.2975=
393-1-wenst@chromium.org?part=3D3
