Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56570606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6nTA7lO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4A8810E074;
	Thu, 10 Dec 2026 19:17:53 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70BBA10E074
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:17:47 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so1445355e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 11:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796930265; x=1797535065; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=;
 b=P6nTA7lOQRBaRL11zurqUKqx6JUhmWp2mBQrIF5Jwpg6DHexln2u0MT1Fa1261qAa0
 H/GYJnBvj03MqEiahJCwnA/fa1gTrw6pTo5kk76V3aqe3+1MRIiv4Rl0hYKjU1ADQOKR
 sSQvJC3vjgs01vWW3k8zIXSSU3DNIrarukCN+bFF3ZXq88FAvCvSXQCDXvQs54jHKixS
 YF0o8bIZIcPnnW5ugnq7JVznEu0/A32BcjZXOtwfm9sCIxjIiUMoRjOomt2LloJlmIsm
 Ino+zIxCpP4YxmZJwCELsQlZLbxYvRe5ej8KVGWrAA8LVwK9/O3TlwU+ldQc6DVCEtWZ
 1IEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796930265; x=1797535065;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=;
 b=1F7SkHsCE1TrXzMGE5CDA0q29HrZDtSt/6Xncd7HIvRn2+KMBZB7GldlwcJ0HAxQ1C
 w0t/WYl2/t4bRP1EPzhbYI2PGq6dJDCWPTs5LszHHaQVvSsarJuD5eQVZL+9DyKUZFyv
 afIPcqF006P5nf0WkeIedF9A8ST95QffobI4zukH9/xF3T6DNzJVSibmgtu2byRGWurm
 ZWKZEEzzn70xXXPmPNOwdwfII3oYAK8jcM3dmzjuErpHPB2luSqZR24Oscfx7Hd++Wu+
 PFUi8qzytOfZaF7+7PDqn/aOkm7Khk+jHRtcvVsTHLJrMHVrMbTioxMFDJdlAOLnXQzg
 M8lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE2cpp+qb/YSTsT/XVlCBgSJ3wvM94nRPA4UetNeXsmgrWN6rMQHKEgx3MYg9nY6RsqYZdmX8C/+tE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/sMSQrI9DbohKX52URnopKUbcWxhfxZdl5Utq00EAeByx9PLgD
 azqsHlvBuXz9G4TW52tVXvl7ci+/ydaCIvIdf4rZV74hANNjO+ZHQKZ1
X-Gm-Gg: AZFdTZcEU1tXQJp1O9QBi9Kyg4vjoGgkH5Ix19A9savUQf/2PIwo1mqfSUDTM13NtJ4
 +gmAUJrez/DYEGyJv9TUwY05F8ItPsZApzb8C8rZ6j8LB1w0HCB0Kp6H9T73Kh1fxRZAm/uwI8U
 nay9VF/5IrTpC7T07gSU7YDHrFXbnI9jbGsm+7XKsn+RO83JYMcEn5i03ex8Zdj222V3MwvE0Ga
 HLM159g0loyNPFV2jsstDi0IAIfVwOg8W3KdV72rVbmt4wOxh0A+gQkZjMe7KTzHElPtr6TLjYW
 7qHk2dbhWcDGgzV9oswEAAbv2mAUx4zGHjlCYdSc3DQCebQyV22zKbhMrYzJYPEtl3XV4/4Pmcc
 qcK0vpYVLs3E0HWkF/UqpZdnv1KPSBNTExnaJ7MQoXsKcBKw+HGLPtYeInvv6MdVQ1o63oBS/EE
 PKf6lHkMZMDdWStd6ch1jSRpIfXqVu5qnuqv4VmKq5/oi3BIG+pgM8aPLOj7fHM2N8DNtYf5DWG
 VkgEMaBI9/pDkbPpBLLXzxkJrXLjlO9R0I/o7h43A6F9qFeaqLZ7as/lUXCXwLBxjp7+Nn5BbcB
 5PwwmIqMVhM69jzKu6lgvSaDVIrPX6PgAe5eOLVnAQR2kj5DkfiisbqIp8FvT6jhvxVb/GzYdVY
 0P6s1piwXkFSUiym+vI1u3ER3kM+NQiKC8bBq8kpJ7hcJnanyBeduYl3isvDZ2r8yiTKgK3gAWn
 cmTE8KyX6ll17IZOQtb9SIFvAK5kIiNxn/u71xUSWKyzd1exfzdIOQ8QiHfJdezlFy1SAEFL8Us
 Ha+b1VnR8SQVGPxh+0c3w425Kqm4H5NtfkJ7twHlJ70FOCdnM7PidGziTYOfkn8Kg974AOxFpa/
 yqhDXn1p56Y=
X-Received: by 2002:a05:600c:310d:b0:4a1:cfa7:e968 with SMTP id
 5b1f17b1804b1-4bc27a2f2dfmr5930815e9.21.1796930265163; 
 Thu, 10 Dec 2026 11:17:45 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net.
 [213.161.4.90]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f9596sm329300f8f.7.2026.12.10.11.17.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 11:17:44 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH] drm/sun4i: mixer: Disable layers of detached planes
Date: Thu, 10 Dec 2026 20:17:43 +0100
Message-ID: <nkq2Y-6HRFC-noSo_aQAgA@gmail.com>
In-Reply-To: <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
References: <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Dne =C4=8Detrtek, 3. december 2026 ob 15:38:42 Srednjeevropski standardni =
=C4=8Das je Daniel Golle napisal(a):
> Since commit fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to
> atomic_update"), only the atomic_update() of a plane disables its layer.
>=20
> The driver commits with drm_atomic_helper_commit_tail_rpm(), which skips
> the planes of an inactive CRTC, so a plane detached while its CRTC is
> off keeps its layer enabled. When the CRTC is enabled again, that layer
> scans out the last framebuffer of the plane, which userspace has freed
> by then; on H616 this shows as a flood of IOMMU page faults and a
> corrupted picture. Disable the layer of every plane which
> sun8i_mixer_commit() finds disabled.
>=20
> Fixes: fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to atomic_upd=
ate")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

thanks for looking into this. The regression from fc9b4e3b78d9 is real,
but I don't think this fixes it fully.

Sashiko's first point is correct and matches what I measured on H616:
sun8i_mixer_commit() runs from atomic_flush(), which with
drm_atomic_helper_commit_tail_rpm() comes after the TCON and the whole
encoder/bridge chain were enabled. The mixer scans out the stale layers
until then (and on DE2/DE3 until the next double-buffer latch). I see
page faults for several frames after each CRTC enable with the disable
done at commit time.

There is a second source: the mixer keeps fetching the interrupted
frame for a few ms after the TCON is disabled, which faults once the
framebuffer is unmapped. I see that on H6 and H616 and only a mixer
reset after the TCON is off gets rid of it.

I have drafted something that works, but it depends on many other
reworks here:
https://github.com/jernejsk/LibreELEC.tv/blob/7d00407ccca0/projects/Allwinn=
er/patches/linux/0249-drm-sun4i-mixer-Don-t-scan-out-stale-layers.patch

If you want, you can take that idea and rework it for current tree.

Best regards,
Jernej

> ---
> Disclosure: Issue found by LLM after being observed on real hardware;
> LLM has also proposed the fix.
>=20
>  drivers/gpu/drm/sun4i/sun8i_mixer.c    | 13 ++++++++++++-
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c |  2 +-
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.h |  1 +
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c |  2 +-
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.h |  1 +
>  5 files changed, 16 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_mixer.c b/drivers/gpu/drm/sun4i/=
sun8i_mixer.c
> index dbde80b320808..9e8b43a0c622e 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_mixer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_mixer.c
> @@ -251,6 +251,14 @@ int sun8i_mixer_drm_format_to_hw(u32 format, u32 *hw=
_format)
>  	return -EINVAL;
>  }
> =20
> +static void sun8i_layer_disable(struct sun8i_layer *layer)
> +{
> +	if (layer->type =3D=3D SUN8I_LAYER_TYPE_VI)
> +		sun8i_vi_layer_disable(layer);
> +	else
> +		sun8i_ui_layer_disable(layer);
> +}
> +
>  static void sun8i_mixer_commit(struct sunxi_engine *engine,
>  			       struct drm_crtc *crtc,
>  			       struct drm_atomic_commit *state)
> @@ -287,8 +295,11 @@ static void sun8i_mixer_commit(struct sunxi_engine *=
engine,
>  				 plane->base.id, layer->index, layer->overlay,
>  				 enable, zpos, x, y, w, h);
> =20
> -		if (!enable)
> +		/* a plane detached while the CRTC was off missed atomic_update() */
> +		if (!enable) {
> +			sun8i_layer_disable(layer);
>  			continue;
> +		}
> =20
>  		/* Route layer to pipe based on zpos */
>  		route |=3D layer->index << SUN8I_MIXER_BLEND_ROUTE_PIPE_SHIFT(zpos);
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.c
> index cf66f676824e6..97c2cb0ae548e 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> @@ -26,7 +26,7 @@
>  #include "sun8i_ui_scaler.h"
>  #include "sun8i_vi_scaler.h"
> =20
> -static void sun8i_ui_layer_disable(struct sun8i_layer *layer)
> +void sun8i_ui_layer_disable(struct sun8i_layer *layer)
>  {
>  	u32 ch_base =3D sun8i_channel_base(layer);
> =20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.h
> index 1581ffc6d4e5c..3ff972ef5225b 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
> @@ -55,4 +55,5 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct drm_=
device *drm,
>  					    int index, int phy_index,
>  					    int plane_cnt,
>  					    const struct sun8i_layer_cfg *cfg);
> +void sun8i_ui_layer_disable(struct sun8i_layer *layer);
>  #endif /* _SUN8I_UI_LAYER_H_ */
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.c
> index 6b19fafd50ad3..28c5b1c2b80af 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> @@ -20,7 +20,7 @@
>  #include "sun8i_vi_layer.h"
>  #include "sun8i_vi_scaler.h"
> =20
> -static void sun8i_vi_layer_disable(struct sun8i_layer *layer)
> +void sun8i_vi_layer_disable(struct sun8i_layer *layer)
>  {
>  	u32 ch_base =3D sun8i_channel_base(layer);
> =20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.h
> index 29cc5573691f9..53bb0c58cc879 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
> @@ -60,4 +60,5 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct drm_=
device *drm,
>  					    int index, int phy_index,
>  					    int plane_cnt,
>  					    const struct sun8i_layer_cfg *cfg);
> +void sun8i_vi_layer_disable(struct sun8i_layer *layer);
>  #endif /* _SUN8I_VI_LAYER_H_ */
>=20
> base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
>=20




