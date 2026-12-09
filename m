Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48D2606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnmehZf0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3935A1120CD;
	Wed,  9 Dec 2026 09:45:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 781B71120CD
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:45:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DEC21446EC;
 Wed,  9 Dec 2026 09:45:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B049D1F00936;
 Wed,  9 Dec 2026 09:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796809528;
 bh=IjGzArvsKhbM7amsfCkxUjkiVY/0X1alWrKp/yKt1To=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YnmehZf0boaFIjxYx7E/8D67YUbaSvQsgR/SBSgGJbxbXU0A0YS7HYglA3NuIQnZF
 Z0fS2F6aZxUho9fmDU7/RUqd11YkVveybUlonPX3/q55Q+K5damErrvuHCtnnXabA0
 gAPuxExKNVQaTYzB4rQQLj+LQR9sHhrqj4heYBz++mMgJpmFgm9cefcVyzMt4ABh/a
 jbz9nMFrSAv5G+kAay8SVPmUzCDeX+hRXJHlhYiGNc7eHHKUl001XkNN5rlC7LrKNa
 SIlBrWX6dIUxhFz4c7MCUYCfbBgL1q8O4TcXG8HJRJXBr+DOet139YJyK5EXJcJkJy
 weL1BtaHEk/wQ==
Message-ID: <sashiko-outbox-258431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/exynos: Switch to drm_gem_fb_create()
To: "Chen-Yu Tsai" <wenst@chromium.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209092741.3169037-1-wenst@chromium.org>
References: <20261209092741.3169037-1-wenst@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:45:28 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/exynos: unbounded chroma pitch widens interlaced VP DMA
  OOB read
--

commit a2b770c3dbf4e8c71c6d3eea8205122cf0db4415
Author: Chen-Yu Tsai <wenst@chromium.org>

drm/exynos: Switch to drm_gem_fb_create()

This patch switches exynos_drm_mode_config_funcs.fb_create to
drm_gem_fb_create() and drops the driver's custom framebuffer creation
helpers and IS_NONCONTIG_BUFFER().

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_fb.c b/drivers/gpu/drm/exy=
nos/exynos_drm_fb.c
> index 4cff2b2b630f7..e73bf05e68a21 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_fb.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_fb.c

[ ... ]

> @@ -158,7 +33,7 @@ static struct drm_mode_config_helper_funcs exynos_drm_=
mode_config_helpers =3D {
>  };
> =20
>  static const struct drm_mode_config_funcs exynos_drm_mode_config_funcs =
=3D {
> -	.fb_create =3D exynos_user_fb_create,
> +	.fb_create =3D drm_gem_fb_create,
>  	.atomic_check =3D drm_atomic_helper_check,
>  	.atomic_commit =3D drm_atomic_helper_commit,
>  };

[Severity: Medium]
Can switching to drm_gem_fb_create() leave fb->pitches[1] unbounded for a
2-line NV12/NV21 framebuffer and widen the interlaced VP DMA read out of
bounds?

exynos_user_fb_create() checked height * mode_cmd->pitches[i] +
mode_cmd->offsets[i] against exynos_gem[i]->base.size, which bounded
pitches[1] even when the chroma plane height is 1.
drm_gem_fb_init_with_funcs() instead computes:

drivers/gpu/drm/drm_gem_framebuffer_helper.c:drm_gem_fb_init_with_funcs() {
    ...
		min_size =3D (height - 1) * mode_cmd->pitches[i]
			 + drm_format_info_min_pitch(info, i, width)
			 + mode_cmd->offsets[i];
    ...
}

For a linear NV12/NV21 framebuffer with fb->height =3D=3D 2, plane 1 has he=
ight
1, so mode_cmd->pitches[1] drops out of the GEM size check and is only
capped at UINT_MAX - offsets[1] by framebuffer_check().

In interlaced mode on Exynos4 Mixer, vp_video_buffer() adds fb->pitches[1]
directly to chroma_addr[0] and writes the result to VP_BOT_C_PTR:

drivers/gpu/drm/exynos/exynos_mixer.c:vp_video_buffer() {
    ...
		} else {
			luma_addr[1] =3D luma_addr[0] + fb->pitches[0];
			chroma_addr[1] =3D chroma_addr[0] + fb->pitches[1];
		}
    ...
}

Although vp_video_buffer() already reads past a 2-line chroma buffer in
interlaced mode, dropping the pitch bound lets a DRM master or lease holder
point VP_BOT_C_PTR at an arbitrary 32-bit offset past the GEM object,
causing out-of-bounds DMA reads or SysMMU page faults.

Checking the interlaced bottom-field bounds during plane atomic check would
prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209092741.3169=
037-1-wenst@chromium.org?part=3D1
