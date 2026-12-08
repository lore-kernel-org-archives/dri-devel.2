Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED4B606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RXT6GoO8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87F7810F83B;
	Tue,  8 Dec 2026 08:55:53 +0000 (UTC)
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com
 [74.125.224.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8706910E5D8
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 08:55:47 +0000 (UTC)
Received: by mail-yx1-f52.google.com with SMTP id
 956f58d0204a3-67c58f18765so2345609d50.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 00:55:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720146; cv=none;
 d=google.com; s=arc-20260327;
 b=Nh24V3SoMe1N6P+pKqtqERwfs9el6uoteal4YoVDpI3T5FsRN82XmZKjjeGwr6Z1LM
 vE4aFO5hz+iXCix4+IkHNNlbi5tiaWc75iYSDfKw4CNFvgF+Hw0w97UVImPW12mTlg4o
 b9nn69t38LqXmNbDo0uKNMnl+xYDP0D+LRHLT2NohDgqPwQFsu8mSmNTfg7rSvAfOGKF
 o/V/wgRFPlxHnMvSVC19dsjJslLnrr0bLwPM6XVyGuN3gKLvvU2Fo2oZiVF/HQtbgqVv
 4V+eXJpS8LxFr3F2ILcxprY2C6J0uIuA2BDg+gFnVxWNnE4g/oVVIaWbPpxgdLuKfbzo
 2O4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
 fh=CA0ojJNag6ElhWQBntwmvaGoAhYhkh9eyR+OafegASU=;
 b=p7skoqnN/gYKoyMKvBDvOfrFVB5lNu0xekMKq9Ef419caMEDSANF1r1DnrfhY4VW6f
 tInvphLF8REdrvkA/c38jhVzboRZIK4ICp6yWd6gFYLjNlHuYXvJqUFhfe5rmnfilFkj
 11fu2uygSpAduuG/xm9YLIsGqLxesX5hFxrGZDm4Apa5BfebuznJ78uz/Yr9aPDrreQ3
 Ozo6sXTazEzkWtvJM01QARdaCM1czad8pxnotyxhFpQLyE8cGGJEWMxp/Gc2cMAmJ6Y1
 DVqJRAH/RUWY020UfTouykNcIhx2nlFD3Um6g8dUiHvOvBHvb4+GhBDCtDQcO7OttCXk
 CmfA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796720146; x=1797324946;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
 b=RXT6GoO8rrLl2+H/s2yRAmyKPytTskeqz2bZzTvA1X42iDCV7cpu/bIzjncBZY+EJk
 Lc5VqgL4W+DfvzqAm62NqpE8N0lK0bbF8UyaSEfSiug9Iz0ybXQeVkFklJOVr7m4r1O7
 PtEVgRBUDSbn3ltroWS45zlT/BAEWu64QixPQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720146; x=1797324946;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
 b=MZYaUET4h1/Gl6Hdp2uMKGQjDEc/7+iIOn/K954RinaoDl+ixScFpEd9BHunNc8cF9
 3U7HkRoIeO9OKxx3uednbPo2IYPCK483rA1My9JLcOoDSeTppJvM6U+TGxA4S98HpEkZ
 TzNyomEj6NJ5PCJQCa4ndSJqMFDmgY8718SohIkTfgN+Er5uYJl8mcVTOX8mMiik+YXT
 NwFwflRxFTgcK1e+qHNb+jvI+wRfWXC7Cix1N6CBq4kM10nKHRwtLdYP1bVeSbGWaMFd
 FCIbknDaM7jgqW+TsHewxpmLnJHvkIEF+itRVJu577TIBrj3fLpMhNWw64VohSOn/hkF
 MvHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGpDecPIdC9ZwYlcceFAMwQSuaI/MvLL4SXbKgyca/tYN7gbggpIGGtoPwspPJbUs87tpIJBljM16Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGK2KzP98X3Hc2WrIbfJHRRulkpMFb6rjElyFG68QCMHU+kLlya
 C3FRc8kaArZIGQRcYePTzuu5UlvOPMls+YZLOgnElP7xGAFXOFdlSGXLbAzGYqbWTP8Ji0H/ydM
 1Ft6auqL7kdhhrPF9bkx51czWtVbw1/xJQpHtCrCg
X-Gm-Gg: AZFdTZdwU35NGBBy+boHY+ngukusR3VelmjCKuqx0EmenQez+qdfpXZRG8nsgUj02/N
 zxqlpSuqM26BMSaqrXz6K0t1n8A7M55bdz2ThyMfI2ftPYm2LO89soyfXAROOU+OKnLzLP2f9Jj
 j05oxD8uNPPX58us7b/0omj6KH/2FUakeHMMV3zzGU5OW46HJ2gl6D3906ALiqJdS2KPmuGsLD5
 ymZGJaaFnI8cHeyu1FaxwbYN0g3MUzzioKwueSbfTObMTijTiu0NN2r64lnA0SZUxiCQ/Uzjw0A
 v02QWfqkPPVppK3rKuOAlkzaIkJdkZ3fUuuEpRRg3puJ2m0eAw2x/2O3GZogsmu1RtWdcLIlF3/
 Vp5SwTacOZ5gu2D5R/tbXCCRyvGlJJhv3kjNAdQ==
X-Received: by 2002:a05:690e:bc6:b0:679:a438:f0b1 with SMTP id
 956f58d0204a3-67f6ec8a1e6mr5498446d50.38.1796720146556; Tue, 08 Dec 2026
 00:55:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123072455.2221408-1-wenst@chromium.org>
In-Reply-To: <20261123072455.2221408-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:35 +0900
X-Gm-Features: Aa3M54onox1o4vLiXzUPiIlPbPb0BocQnjVWOCOL1lLdsoJj1kHe8yjJUQTGoHE
Message-ID: <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/exynos: Set supported modifiers during plane init
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:25=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The exynos driver currently checks the modifier in a helper called by
> the plane atomic check helper callback. This check only concerns whether
> the selected plane supports the tiled format or not. This is tied to
> the plane's hardware capability.
>
> Turns out the tiled support was added around the same time modifiers
> were being plumbed through DRM planes. The latter provided a way to
> describe per-plane modifier support.
>
> Add a field to the hardware plane capability struct to allow adding
> an optional list of supported modifiers. This is passed to
> drm_universal_plane_init(). This also allows the core to generate
> and pass to userspace a list of supported modifiers for each plane.
>
> Also provide a .format_mod_supported callback to restrict
> DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12, matching
> framebuffer_check() so the mixer VP plane does not advertise the tiled
> modifier for DRM_FORMAT_NV21, and validate modifiers against the plane's
> modifier list.
>
> EXYNOS_DRM_PLANE_CAP_TILE and the existing helper are removed, as the
> check is now done by the DRM atomic check.
>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> Changes since v1:
> - Add .format_mod_supported callback to restrict
>   DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12 (Inki)
> - Fix typo in commit message ("down" -> "done")
> ---
>  drivers/gpu/drm/exynos/exynos_drm_drv.h   |  2 +-
>  drivers/gpu/drm/exynos/exynos_drm_plane.c | 49 +++++++++--------------
>  drivers/gpu/drm/exynos/exynos_mixer.c     |  8 +++-
>  3 files changed, 28 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.h b/drivers/gpu/drm/ex=
ynos/exynos_drm_drv.h
> index b126cd129944..ab0edb826261 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_drv.h
> +++ b/drivers/gpu/drm/exynos/exynos_drm_drv.h
> @@ -92,7 +92,6 @@ struct exynos_drm_plane {
>  #define EXYNOS_DRM_PLANE_CAP_DOUBLE    (1 << 0)
>  #define EXYNOS_DRM_PLANE_CAP_SCALE     (1 << 1)
>  #define EXYNOS_DRM_PLANE_CAP_ZPOS      (1 << 2)
> -#define EXYNOS_DRM_PLANE_CAP_TILE      (1 << 3)
>  #define EXYNOS_DRM_PLANE_CAP_PIX_BLEND (1 << 4)
>  #define EXYNOS_DRM_PLANE_CAP_WIN_BLEND (1 << 5)
>
> @@ -112,6 +111,7 @@ struct exynos_drm_plane_config {
>         const uint32_t *pixel_formats;
>         unsigned int num_pixel_formats;
>         unsigned int capabilities;
> +       const uint64_t *modifiers;
>  };
>
>  /*
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/=
exynos/exynos_drm_plane.c
> index 020e8c9cf7de..92ed00e2b6f9 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
> @@ -8,6 +8,7 @@
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_blend.h>
> +#include <drm/drm_fourcc.h>
>  #include <drm/drm_framebuffer.h>
>  #include <drm/drm_print.h>
>  #include <drm/exynos_drm.h>
> @@ -161,6 +162,23 @@ static void exynos_drm_plane_destroy_state(struct dr=
m_plane *plane,
>         kfree(old_exynos_state);
>  }
>
> +static bool exynos_plane_format_mod_supported(struct drm_plane *plane,
> +                                             u32 format, u64 modifier)
> +{
> +       unsigned int i;
> +
> +       if (modifier =3D=3D DRM_FORMAT_MOD_SAMSUNG_64_32_TILE &&
> +           format !=3D DRM_FORMAT_NV12)
> +               return false;
> +
> +       for (i =3D 0; i < plane->modifier_count; i++) {
> +               if (plane->modifiers[i] =3D=3D modifier)
> +                       return true;
> +       }
> +
> +       return false;
> +}
> +
>  static struct drm_plane_funcs exynos_plane_funcs =3D {
>         .update_plane   =3D drm_atomic_helper_update_plane,
>         .disable_plane  =3D drm_atomic_helper_disable_plane,
> @@ -168,32 +186,9 @@ static struct drm_plane_funcs exynos_plane_funcs =3D=
 {
>         .atomic_create_state =3D exynos_drm_plane_create_state,
>         .atomic_duplicate_state =3D exynos_drm_plane_duplicate_state,
>         .atomic_destroy_state =3D exynos_drm_plane_destroy_state,
> +       .format_mod_supported =3D exynos_plane_format_mod_supported,
>  };
>
> -static int
> -exynos_drm_plane_check_format(const struct exynos_drm_plane_config *conf=
ig,
> -                             struct exynos_drm_plane_state *state)
> -{
> -       struct drm_framebuffer *fb =3D state->base.fb;
> -       struct drm_device *dev =3D fb->dev;
> -
> -       switch (fb->modifier) {
> -       case DRM_FORMAT_MOD_SAMSUNG_64_32_TILE:
> -               if (!(config->capabilities & EXYNOS_DRM_PLANE_CAP_TILE))
> -                       return -ENOTSUPP;
> -               break;
> -
> -       case DRM_FORMAT_MOD_LINEAR:
> -               break;
> -
> -       default:
> -               DRM_DEV_ERROR(dev->dev, "unsupported pixel format modifie=
r");
> -               return -ENOTSUPP;
> -       }
> -
> -       return 0;
> -}
> -
>  static int
>  exynos_drm_plane_check_size(const struct exynos_drm_plane_config *config=
,
>                             struct exynos_drm_plane_state *state)
> @@ -241,10 +236,6 @@ static int exynos_plane_atomic_check(struct drm_plan=
e *plane,
>         /* translate state into exynos_state */
>         exynos_plane_mode_set(exynos_state);
>
> -       ret =3D exynos_drm_plane_check_format(exynos_plane->config, exyno=
s_state);
> -       if (ret)
> -               return ret;
> -
>         ret =3D exynos_drm_plane_check_size(exynos_plane->config, exynos_=
state);
>         return ret;
>  }
> @@ -308,7 +299,7 @@ int exynos_plane_init(struct drm_device *dev,
>                                        &exynos_plane_funcs,
>                                        config->pixel_formats,
>                                        config->num_pixel_formats,
> -                                      NULL, config->type, NULL);
> +                                      config->modifiers, config->type, N=
ULL);
>         if (err) {
>                 DRM_DEV_ERROR(dev->dev, "failed to initialize plane\n");
>                 return err;
> diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exyn=
os/exynos_mixer.c
> index 9b210ff7449f..5da871e5ac9c 100644
> --- a/drivers/gpu/drm/exynos/exynos_mixer.c
> +++ b/drivers/gpu/drm/exynos/exynos_mixer.c
> @@ -93,6 +93,12 @@ static const uint32_t vp_formats[] =3D {
>         DRM_FORMAT_NV21,
>  };
>
> +static const uint64_t vp_modifiers[] =3D {
> +       DRM_FORMAT_MOD_LINEAR,
> +       DRM_FORMAT_MOD_SAMSUNG_64_32_TILE,
> +       DRM_FORMAT_MOD_INVALID
> +};
> +
>  struct mixer_context {
>         struct platform_device *pdev;
>         struct device           *dev;
> @@ -148,8 +154,8 @@ static const struct exynos_drm_plane_config plane_con=
figs[MIXER_WIN_NR] =3D {
>                 .num_pixel_formats =3D ARRAY_SIZE(vp_formats),
>                 .capabilities =3D EXYNOS_DRM_PLANE_CAP_SCALE |
>                                 EXYNOS_DRM_PLANE_CAP_ZPOS |
> -                               EXYNOS_DRM_PLANE_CAP_TILE |
>                                 EXYNOS_DRM_PLANE_CAP_WIN_BLEND,
> +               .modifiers =3D vp_modifiers,
>         },
>  };
>
> --
> 2.56.1.831.g720f3f5937-goog
>
