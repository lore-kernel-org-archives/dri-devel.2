Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090D6606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0D4L5o6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C0C010E2CB;
	Sat, 12 Dec 2026 07:25:23 +0000 (UTC)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73F1110E2AB
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:25:16 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6b887ca9f5cso2039492a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 23:25:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797060315; cv=none;
 d=google.com; s=arc-20260327;
 b=BZmH0eyMQ4VdF3k0IkPm8KbiZZD3ChrmgRGa/7VyUqwsa/GwRfhFbkRuPZxCh+E8Lc
 N3GV+yQlYqZ6cYu9SVddbKiEcM9xB3/CZK2Fc/Gs0ncgy1gJGSAbubVCD2VqoW+Qfa4V
 GKji1IrwYjLgBiFabW726bYq1E3+wWwp7WewlcRNec1DAxtMIDALTuxHPO7YFoSU7AJB
 FOSltj44siD+oi21TVsuZmFhCiSTz+roBF1JA2pHRgYuOxzlp6NX1ER4QN0/Hf2XCQ84
 Uua78WzNMxurkxTTtSbIwZXYWaAxvptetKa4voEzdRTRYHBgO3YzzNjjf+jjbQtzXABH
 9v/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=DOlpALLevCY3aj+UgHnrtzArCLk/sKGVTj1hEZyTBN0=;
 fh=OHVsjCsGLjTnCF49hVya8Xkn895+1KRnZsXEA7ZVyxQ=;
 b=cmBbevGc54p7dwdSzR+UA+0ua2mrmv/T+uU68mWfoRJ6F2ArTt2NAr+eS7SFy/9qzk
 gd7jtE0+ydT27OrR4IwCKGdg1KHrshmYLdSOEab//aU/GPUTg2BXgwuX5r3m/wlSBM4+
 XTzjXh9FlnQgpoKudYKvc0S61LrW+NvgNZBfvFr4H6yfZy+ELDZhg2vHKPLAvdrX48z9
 Ck/KwJgofQOFSVrGmujMYJrDfgst+Lzc21mtmNg8c04QGo9K/3HE7ajgj0KRoXx1jRN2
 UeUX/aH9ovaTGjEI5YvpgRXrYtUolrHl5BUTTcJyty7173FdZzSYbhokufVaD7RX+SZ6
 NbaA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797060315; x=1797665115; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DOlpALLevCY3aj+UgHnrtzArCLk/sKGVTj1hEZyTBN0=;
 b=y0D4L5o6qNN8ZwCMXEgZRuTAeQzZOeT72yzXIvmZkRb7slLeZ6iLEXGgtDj9u929vt
 H8KJSHF4f6RYM7XHD/iEtczqPVtu+eoan4rtYqjt14yaqpd+AImPiY1ADyxFWnzVLVFe
 quHaSR3ekbHhYcSNaB6JFvJMBXovaXlBLlbXyPDhBjaJt0j1k8/M6vdMBectxvd/MN8S
 C3ecumTDvhR5to5zO+ADvwV072Ff0J7WmssWviSH7Tccuf54t+uKI5jQlHD7dEqwI1Cl
 Fq1SuDeL4aFHPxs+gmU1tjZE7Un+m6mCq5mGbOYr2MIwO4S6EXl4NHwGL/jgJFMDNmoB
 J9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797060315; x=1797665115;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DOlpALLevCY3aj+UgHnrtzArCLk/sKGVTj1hEZyTBN0=;
 b=KPoR+Cp8iE/si9q5GEH8+cxFtsjqewNIWDoUiVqXz1Hs/BR+JAPQnJauBOKlE6e3bv
 ojCpEqGeOOW36UfCbbNpwx7oqUzrNzdncTBZVcf3Rc2t/VpRDkegDbA3huGSH+ebpGT5
 tXuGH0FXYwGfUYdVzOzlY1BbMTEWOG/MRJzzQSg4Aacjdr2obGZMfuPp383JALen2A/T
 vMGxbDhGX997gprUehL6blxjpwxhpmBgjA/mTjA8d15rhIkGSBguFFeN+UkB8SJ8AMHp
 4bgTm5e7U7URcosLNuNWxbfhO5mE18S2khvEYWYCaJxaXliNOGJnZKGHwOXGtr+J+prv
 ctQA==
X-Forwarded-Encrypted: i=1;
 AL+hErFP3deRzRUc7ZxQoXtyUBQyw/c2md86vWColylEv0c4qlfJSVEfGFb5wgr+eEqFID0DTH+EvsDSN4g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFJCimldZALxeM74KtIgVor8oawCfRAdM4uLQoMwzUqoxyof8/p
 Z5ifrw08wQMlRVXURixT7p2ZZus57QH3RGDVwDOu3L4C/OpVK3f4uwKd+JKPyzPBfSYZG9ldp1V
 i7bzbc4qy03Vacfq+xKCQVrW2BJkrs9c=
X-Gm-Gg: AZFdTZeZ7al3kJbbOMbGvkoPogzhTBfwaO0YXQtx/Y19DKh/PsBh6SLpEcEy/xcaTiN
 9fyNnr9WhMP/HfCpvi/IA1BTyOozxKZIJ4RDvSMOtb/IUHN1B+NSFbFYCu2R1BUFn8SQLLo5r3V
 phsCdatWR3EiLb8nBpOJ2qXZ7E/q3OxbLWMrKx2ez6WYNPJrJZ66YrPtzLa8scUih5PXFs9Jl17
 kt7O//VPNKJirgHzGAKVZ5sUGCgZkkOzNQEoHxcvcRkc65d1JDDsrTBOAvMMud7enFowVD6YX26
 p57/p7UhatbXR9US4C1h/SXohed1s2MDPxQWPP/NHaRUYd6FLFnYv4VoZSCdgspe+BpiQwaFlLN
 qC4lvtkaiE3+gKi1jf6UJiBZFcLsP7MXM9HiBJs8Bv0aGPsd2ECs1UnbRYL0Z6eTUiYw=
X-Received: by 2002:a05:6402:2790:b0:6b7:bffa:6f24 with SMTP id
 4fb4d7f45d1cf-6c3656f3703mr435074a12.0.1797060314619; Fri, 11 Dec 2026
 23:25:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123072455.2221408-1-wenst@chromium.org>
 <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
In-Reply-To: <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
From: Inki Dae <daeinki@gmail.com>
Date: Sat, 12 Dec 2026 16:24:38 +0900
X-Gm-Features: Aa3M54qZtxseT-sJKv9xuq2pzLPR7BVw0sc8rFAEIcnyjMTW7DovBiuCTQEuRvE
Message-ID: <CAAQKjZO7eiDjwmq3WVSWNAJkAvWkmgohF=HF+2uibDPVV3FEZA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/exynos: Set supported modifiers during plane init
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

2026=EB=85=84 12=EC=9B=94 8=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 5:55, C=
hen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Inki,
>
> Ping?

Thank you for addressing my previous review comments.

Merged the patch into the branch below,
https://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos.git/log/=
?h=3Dexynos-drm-next

Thanks,
Inki Dae

>
> On Mon, Nov 23, 2026 at 4:25=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org>=
 wrote:
> >
> > The exynos driver currently checks the modifier in a helper called by
> > the plane atomic check helper callback. This check only concerns whethe=
r
> > the selected plane supports the tiled format or not. This is tied to
> > the plane's hardware capability.
> >
> > Turns out the tiled support was added around the same time modifiers
> > were being plumbed through DRM planes. The latter provided a way to
> > describe per-plane modifier support.
> >
> > Add a field to the hardware plane capability struct to allow adding
> > an optional list of supported modifiers. This is passed to
> > drm_universal_plane_init(). This also allows the core to generate
> > and pass to userspace a list of supported modifiers for each plane.
> >
> > Also provide a .format_mod_supported callback to restrict
> > DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12, matching
> > framebuffer_check() so the mixer VP plane does not advertise the tiled
> > modifier for DRM_FORMAT_NV21, and validate modifiers against the plane'=
s
> > modifier list.
> >
> > EXYNOS_DRM_PLANE_CAP_TILE and the existing helper are removed, as the
> > check is now done by the DRM atomic check.
> >
> > Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> > ---
> > Changes since v1:
> > - Add .format_mod_supported callback to restrict
> >   DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12 (Inki)
> > - Fix typo in commit message ("down" -> "done")
> > ---
> >  drivers/gpu/drm/exynos/exynos_drm_drv.h   |  2 +-
> >  drivers/gpu/drm/exynos/exynos_drm_plane.c | 49 +++++++++--------------
> >  drivers/gpu/drm/exynos/exynos_mixer.c     |  8 +++-
> >  3 files changed, 28 insertions(+), 31 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.h b/drivers/gpu/drm/=
exynos/exynos_drm_drv.h
> > index b126cd129944..ab0edb826261 100644
> > --- a/drivers/gpu/drm/exynos/exynos_drm_drv.h
> > +++ b/drivers/gpu/drm/exynos/exynos_drm_drv.h
> > @@ -92,7 +92,6 @@ struct exynos_drm_plane {
> >  #define EXYNOS_DRM_PLANE_CAP_DOUBLE    (1 << 0)
> >  #define EXYNOS_DRM_PLANE_CAP_SCALE     (1 << 1)
> >  #define EXYNOS_DRM_PLANE_CAP_ZPOS      (1 << 2)
> > -#define EXYNOS_DRM_PLANE_CAP_TILE      (1 << 3)
> >  #define EXYNOS_DRM_PLANE_CAP_PIX_BLEND (1 << 4)
> >  #define EXYNOS_DRM_PLANE_CAP_WIN_BLEND (1 << 5)
> >
> > @@ -112,6 +111,7 @@ struct exynos_drm_plane_config {
> >         const uint32_t *pixel_formats;
> >         unsigned int num_pixel_formats;
> >         unsigned int capabilities;
> > +       const uint64_t *modifiers;
> >  };
> >
> >  /*
> > diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/dr=
m/exynos/exynos_drm_plane.c
> > index 020e8c9cf7de..92ed00e2b6f9 100644
> > --- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
> > +++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
> > @@ -8,6 +8,7 @@
> >  #include <drm/drm_atomic.h>
> >  #include <drm/drm_atomic_helper.h>
> >  #include <drm/drm_blend.h>
> > +#include <drm/drm_fourcc.h>
> >  #include <drm/drm_framebuffer.h>
> >  #include <drm/drm_print.h>
> >  #include <drm/exynos_drm.h>
> > @@ -161,6 +162,23 @@ static void exynos_drm_plane_destroy_state(struct =
drm_plane *plane,
> >         kfree(old_exynos_state);
> >  }
> >
> > +static bool exynos_plane_format_mod_supported(struct drm_plane *plane,
> > +                                             u32 format, u64 modifier)
> > +{
> > +       unsigned int i;
> > +
> > +       if (modifier =3D=3D DRM_FORMAT_MOD_SAMSUNG_64_32_TILE &&
> > +           format !=3D DRM_FORMAT_NV12)
> > +               return false;
> > +
> > +       for (i =3D 0; i < plane->modifier_count; i++) {
> > +               if (plane->modifiers[i] =3D=3D modifier)
> > +                       return true;
> > +       }
> > +
> > +       return false;
> > +}
> > +
> >  static struct drm_plane_funcs exynos_plane_funcs =3D {
> >         .update_plane   =3D drm_atomic_helper_update_plane,
> >         .disable_plane  =3D drm_atomic_helper_disable_plane,
> > @@ -168,32 +186,9 @@ static struct drm_plane_funcs exynos_plane_funcs =
=3D {
> >         .atomic_create_state =3D exynos_drm_plane_create_state,
> >         .atomic_duplicate_state =3D exynos_drm_plane_duplicate_state,
> >         .atomic_destroy_state =3D exynos_drm_plane_destroy_state,
> > +       .format_mod_supported =3D exynos_plane_format_mod_supported,
> >  };
> >
> > -static int
> > -exynos_drm_plane_check_format(const struct exynos_drm_plane_config *co=
nfig,
> > -                             struct exynos_drm_plane_state *state)
> > -{
> > -       struct drm_framebuffer *fb =3D state->base.fb;
> > -       struct drm_device *dev =3D fb->dev;
> > -
> > -       switch (fb->modifier) {
> > -       case DRM_FORMAT_MOD_SAMSUNG_64_32_TILE:
> > -               if (!(config->capabilities & EXYNOS_DRM_PLANE_CAP_TILE)=
)
> > -                       return -ENOTSUPP;
> > -               break;
> > -
> > -       case DRM_FORMAT_MOD_LINEAR:
> > -               break;
> > -
> > -       default:
> > -               DRM_DEV_ERROR(dev->dev, "unsupported pixel format modif=
ier");
> > -               return -ENOTSUPP;
> > -       }
> > -
> > -       return 0;
> > -}
> > -
> >  static int
> >  exynos_drm_plane_check_size(const struct exynos_drm_plane_config *conf=
ig,
> >                             struct exynos_drm_plane_state *state)
> > @@ -241,10 +236,6 @@ static int exynos_plane_atomic_check(struct drm_pl=
ane *plane,
> >         /* translate state into exynos_state */
> >         exynos_plane_mode_set(exynos_state);
> >
> > -       ret =3D exynos_drm_plane_check_format(exynos_plane->config, exy=
nos_state);
> > -       if (ret)
> > -               return ret;
> > -
> >         ret =3D exynos_drm_plane_check_size(exynos_plane->config, exyno=
s_state);
> >         return ret;
> >  }
> > @@ -308,7 +299,7 @@ int exynos_plane_init(struct drm_device *dev,
> >                                        &exynos_plane_funcs,
> >                                        config->pixel_formats,
> >                                        config->num_pixel_formats,
> > -                                      NULL, config->type, NULL);
> > +                                      config->modifiers, config->type,=
 NULL);
> >         if (err) {
> >                 DRM_DEV_ERROR(dev->dev, "failed to initialize plane\n")=
;
> >                 return err;
> > diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/ex=
ynos/exynos_mixer.c
> > index 9b210ff7449f..5da871e5ac9c 100644
> > --- a/drivers/gpu/drm/exynos/exynos_mixer.c
> > +++ b/drivers/gpu/drm/exynos/exynos_mixer.c
> > @@ -93,6 +93,12 @@ static const uint32_t vp_formats[] =3D {
> >         DRM_FORMAT_NV21,
> >  };
> >
> > +static const uint64_t vp_modifiers[] =3D {
> > +       DRM_FORMAT_MOD_LINEAR,
> > +       DRM_FORMAT_MOD_SAMSUNG_64_32_TILE,
> > +       DRM_FORMAT_MOD_INVALID
> > +};
> > +
> >  struct mixer_context {
> >         struct platform_device *pdev;
> >         struct device           *dev;
> > @@ -148,8 +154,8 @@ static const struct exynos_drm_plane_config plane_c=
onfigs[MIXER_WIN_NR] =3D {
> >                 .num_pixel_formats =3D ARRAY_SIZE(vp_formats),
> >                 .capabilities =3D EXYNOS_DRM_PLANE_CAP_SCALE |
> >                                 EXYNOS_DRM_PLANE_CAP_ZPOS |
> > -                               EXYNOS_DRM_PLANE_CAP_TILE |
> >                                 EXYNOS_DRM_PLANE_CAP_WIN_BLEND,
> > +               .modifiers =3D vp_modifiers,
> >         },
> >  };
> >
> > --
> > 2.56.1.831.g720f3f5937-goog
> >
>
