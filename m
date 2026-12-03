Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD5F606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwobpjAq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 847CD10E462;
	Thu,  3 Dec 2026 21:57:28 +0000 (UTC)
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com
 [209.85.167.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9FA210E192
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 21:57:22 +0000 (UTC)
Received: by mail-oi1-f180.google.com with SMTP id
 5614622812f47-57ec893e2c5so36289b6e.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 13:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335042; cv=none;
 d=google.com; s=arc-20260327;
 b=YH4LoanTofbj9l9MESWVL3aHfEiOf29XJu0qMh/6VDZQgs6XWwMqUSvmxzfg8/YuOm
 j2wachIsisYpQriZh/+leyI75tSxr3USVGV+Yi959b5skU5S6bCgpKndxytT00t15ZKu
 gR4to73fBGfhKd0JUPz4cYVvJRTi/8PYe03t6rrw9pwWLBaelz+vrExqn394lHA0txxL
 0i0wbIe/SkhtQ/3exNxnMP+UzIykHMO9IdeZu7PGxvaGnv4wu8p0xwlxJyZG1JvlWfvf
 Tf3NCql2tbOrJ02bAuoVXpB8V1EnQyU4XdV5I7KQv5/tvSBAy6liidrmBSJ1ysJDHyUJ
 Olxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HL9shP8Yt6/koBeHAsTLf4BDc8OS+6FyFd88qgDduYg=;
 fh=jn8mtQYL490uFrD1JwGDVrDPjzvTqnkVKcOAlRJeTeg=;
 b=Z8YeHPvsBCc7R5NpqRO5FRxxIm6rAOw9w02Sje36jtavKtnZ1WaacT7XF9nendyzrJ
 7ult6uU7+cpv9JKVGN/fhha1M0rVNlfdEplsspdD1csqlsNDKp+LbiwQvpKuXukQMCJJ
 rAtrdpUvZ3SqsaSHC0hFZ8QWW/KPFwvEVINrXX8eH7bCrs6LZeWnKLd0cIzXcUM5Wi4L
 iB/KBmcaqEBn1xR/CpEEaG0U+fPK+9l9ZVmjv9EW97T5KFW+5/1hACYEV5EFPCqbZUxj
 TIn0yA39N5I7HiJBbIjwf2VwOr3hqc7cVrDwRe9dbEbtP4ClUmuRlbS0aXUT+7xl4g4+
 bC7A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796335042; x=1796939842; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HL9shP8Yt6/koBeHAsTLf4BDc8OS+6FyFd88qgDduYg=;
 b=gwobpjAqwhlT2uxYH4DpF/e4iBHop5x6t8tyAFNGj/KXtkSQLhQs7gT621Xr0xt3Lp
 ZhAjtETv5Gy/YEHgQX2e8A1w3FbLiRSnpbkcn507taE8LmIMEciDbOlGDK61TpI+b01s
 p+YQWWZJGgoOsRgBNQXydzy07iwVi3/WiLEtVYPmbw1qJ73xx4HdZkd0tnOX7P7ii1yU
 lVXQU23Mfi+3qXOSnfKWvQY5lCIeUU9vVflvsxp7D9aJ7262Epg6rTN0NIkSiFYvacMV
 jFGGSxkzL6/bOfzMRqat726P6gQVFw+29lXnplnGl3d7sp9w0ukrbskdd9SFnWoglL9f
 4Jjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796335042; x=1796939842;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HL9shP8Yt6/koBeHAsTLf4BDc8OS+6FyFd88qgDduYg=;
 b=TCfNktC2yaA+E7TQpOlGPaIq9lzx14sNf4MmBPba0H2gUAbJb8BB/56cmlqHeTGd9H
 NHIzR3RBpxe+D5hdr3ZD6yKYx4+OlpncXdiVgr3CiWpr1SmwsMQ9o3KAwJu/D9wpJkiv
 n8U5IjETpQ+m8HceJbMV8ZsOdwLhAGyEEYnFzUno8N6LU2wP3Rk+RvLAIcL+aC0HCn5q
 ODjDN6b8cfZPoZF6WDx185z0z+qrj70pKgi4Qqo9m4AEJ6VVLYyegrfHVmYImZkWjAT7
 DEyA0tILnC+OQDqlPSswzl0SQRj8cH94bs0jbiWdMHSGbFB88sP5B78HpPBML+Hm3oAu
 gpqg==
X-Forwarded-Encrypted: i=1;
 AL+hErGjmD/tWqMdgXVXR/j7PsIDtcB9NUEwRFrUGYpdJckZDKwF20yvVxasKZ6lWLTQed3oeFMs20W3r98=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9bRvwsFFZ5QovE11bSO/0K52kaeSyM4yQQ93Z12kZGZgRF81k0
 4q6l2dvaOJTS44uWynzE8Z+8hpWnpheC9584XutzUonJG4BvrLpJGHFRb/MGhq8pxXyOe5ENJBL
 zawNJ692IhnGgNTtIgBqMjEgKsU6rEMrhpg==
X-Gm-Gg: AZFdTZf5Y1madmmOHJi3alQlcsqDHGeoBGx+qYH97F/hD0Bm9lk1VNHjAKKvtOlZPeC
 bkfFb02wXYFw1q8h8mS8E0jO9BjHitF+1FC3YxvApcIMzX5MQCxMbO9Db9bArS1j6AahYo1mpW2
 58S8DsQ61Oixu7NMWTepuJj/P9RAZji25MQOnZVTnQZmY+/luWyW9esinE1vb1TVZXW3OdGab5i
 P9/IHxkBe3zv1ftVKhGGD3prTj02bQUu3s0QOJhaMxwNy5/AwZ8POaBzKsM9g1AjedxgsopCNFj
 9d05BO+27lOdX1QJ3QBwLMrfK1v9Dv/20ba/oaIpK6WvuQk3Hph5zC9fZX5Jxdfw3/3CDMkF6Pf
 yoO51il7pkh4u0vnbcwsT6n5bVwc3kJIovVHrN9j0RHXWMs8aQr/kTiVM/yZc0CkXjsSNfsQq8Q
 O/x/PKoxEj/OeQLGE2vCqCJER7wOLwI/U4GM1yW8uaSQveRnhgl0i0lMEHOt5hOV7PsYtyC9qVw
 JKqYOSP
X-Received: by 2002:a05:6808:1996:b0:574:6f37:672a with SMTP id
 5614622812f47-57f205fa76emr96799b6e.4.1796335041965; Thu, 03 Dec 2026
 13:57:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113150226.1123441-1-David.Francis@amd.com>
 <bd8a53b4-c35a-43ae-b279-2d998df42256@igalia.com>
 <CHAPR12MB99924740C50D3C5F02809A4ED6EF7C2@CHAPR12MB999247.namprd12.prod.outlook.com>
 <CHAPR12MB99924780EBEFFD3EE8F93CA2C4EF4D2@CHAPR12MB999247.namprd12.prod.outlook.com>
In-Reply-To: <CHAPR12MB99924780EBEFFD3EE8F93CA2C4EF4D2@CHAPR12MB999247.namprd12.prod.outlook.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:57:10 -0500
X-Gm-Features: Aa3M54rOY8vbtNNRk9U-lAKhAxTkO9mVj9dDybjNbkWDDr5KtGIK-q_lai4ga1k
Message-ID: <CADnq5_PCwFGgvya0JWfTjuNRFP-f+g27RYM6FXsXKDuZO-nvhQ@mail.gmail.com>
Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
To: "Francis, David" <David.Francis@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 10:11=E2=80=AFAM Francis, David <David.Francis@amd.c=
om> wrote:
>
> IGT tests for this are now merged; these changes pass those tests. If no =
objections are raised to these changes, I will merge them.
>

Were you wanting to merge this through the AMD tree or drm-misc?

Alex


> David Francis
>
> ________________________________________
> From: Francis, David <David.Francis@amd.com>
> Sent: Monday, November 16, 2026 9:30 AM
> To: Tvrtko Ursulin; dri-devel@lists.freedesktop.org
> Cc: Koenig, Christian; Simona Vetter
> Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
>
> >>        if (ret < 0) {
> >>                spin_unlock(&file_priv->table_lock);
> >> +             idr_preload_end();
> >> +             ret =3D -EBUSY;
> >
> >I think this should be:
> >
> >if (ret =3D=3D -ENOSPC)
> >        ret =3D -EBUSY;
> >
> >So -ENOMEM is passed on. With that:
> >
> >Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> >
> >Regards,
> >
> >Tvrtko
>
> Thank you. Will still hold off on merge until IGT tests are merged.
>
> David
>
> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Monday, November 16, 2026 5:15 AM
> To: Francis, David; dri-devel@lists.freedesktop.org
> Cc: Koenig, Christian; Simona Vetter
> Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
>
>
> On 13/11/2026 15:02, David Francis wrote:
> > Make the following changes to CHANGE_HANDLE
> > - reject new_handle =3D old_handle with -EINVAL
> > - idr_preload before idr_alloc
> > - reject new_handle =3D 0 with -EINVAL
> > and re-enable it.
> >
> > These changes are prerequisities for the enabling of this ioctl, which =
was
> > disabled over security concerns and the lack of IGT tests.
> >
> > For a summary of the saga so far, see
> > https://lists.freedesktop.org/archives/dri-devel/2026-June/571890.html
> >
> > I hope these changes leave the ioctl in a spot where it is safe to
> > re-enable. There are now igt tests covering all corner case behaviour
> > and race conditions between change_handle and itself, create, free,
> > import, and export.
> >
> > The new_handle =3D 0 and new_handle =3D old_handle corner cases
> > are now -EINVAL as recommended; these are covered in the igt tests.
> >
> > idr_preload is now correctly called before idr_alloc.
> >
> > And the new handle being taken is now EBUSY instead of ENOENT.
> >
> > With these changes the TODO can be removed and the ioctl can be
> > re-enabled.
> >
> > Accompanying IGT patch on igt-dev (currently at v4) is
> > tests/intel: Add edge case and race condition tests for GEM_CHANGE_HAND=
LE
> >
> > v2: new_handle =3D old_handle is EINVAL
> > v3: More detailed commit message and some cleanup
> > v4: New handle taken is now EBUSY instead of ENOSPC
> >
> > cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > cc: Christian Koenig <christian.koenig@amd.com>
> > cc: Simona Vetter <simona.vetter@ffwll.ch>
> > Signed-off-by: David Francis <David.Francis@amd.com>
> > ---
> >   drivers/gpu/drm/drm_gem.c   | 33 ++++++++++++---------------------
> >   drivers/gpu/drm/drm_ioctl.c |  3 +--
> >   2 files changed, 13 insertions(+), 23 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
> > index 6a86bd2a0343..0c64170f7d61 100644
> > --- a/drivers/gpu/drm/drm_gem.c
> > +++ b/drivers/gpu/drm/drm_gem.c
> > @@ -1018,44 +1018,33 @@ drm_gem_open_ioctl(struct drm_device *dev, void=
 *data,
> >       return ret;
> >   }
> >
> > -/*
> > - * This ioctl is disabled for security reasons but also it failed
> > - * to follow process in terms of adding testing in igt and verifying
> > - * all the corner cases which made fixing security bugs in it even
> > - * harder than necessary.
> > - *
> > - * To re-enable this ioctl
> > - * 1. land working IGT tests in igt-gpu-tools that cover
> > - *    all corner cases and race conditions.
> > - * 2. handle idr_preload
> > - * 3. handle =3D=3D 0
> > - * 4. handle =3D=3D new_handle semantics definition.
> > - */
> >   int drm_gem_change_handle_ioctl(struct drm_device *dev, void *data,
> >                               struct drm_file *file_priv)
> >   {
> >       struct drm_gem_change_handle *args =3D data;
> >       struct drm_gem_object *obj;
> > -     int new_handle, ret;
> > +     int ret;
> > +     u32 new_handle;
> >
> >       if (!drm_core_check_feature(dev, DRIVER_GEM))
> >               return -EOPNOTSUPP;
> >
> > -     /* idr_alloc() limitation. */
> > -     if (args->new_handle > INT_MAX)
> > -             return -EINVAL;
> >       new_handle =3D args->new_handle;
> >
> > -     if (args->handle =3D=3D new_handle)
> > -             return 0;
> > +     if (new_handle =3D=3D 0 || new_handle > INT_MAX ||
> > +         args->handle =3D=3D new_handle)
> > +             return -EINVAL;
> >
> >       mutex_lock(&file_priv->prime.lock);
> > +     idr_preload(GFP_KERNEL);
> >       spin_lock(&file_priv->table_lock);
> > -     ret =3D idr_alloc(&file_priv->object_idr, NULL, new_handle, new_h=
andle + 1,
> > -                     GFP_NOWAIT);
> > +     ret =3D idr_alloc(&file_priv->object_idr, NULL, new_handle,
> > +                     new_handle + 1, GFP_NOWAIT);
> >
> >       if (ret < 0) {
> >               spin_unlock(&file_priv->table_lock);
> > +             idr_preload_end();
> > +             ret =3D -EBUSY;
>
> I think this should be:
>
> if (ret =3D=3D -ENOSPC)
>         ret =3D -EBUSY;
>
> So -ENOMEM is passed on. With that:
>
> Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>
> Regards,
>
> Tvrtko
>
> >               goto out_unlock;
> >       }
> >
> > @@ -1063,10 +1052,12 @@ int drm_gem_change_handle_ioctl(struct drm_devi=
ce *dev, void *data,
> >       if (IS_ERR_OR_NULL(obj)) {
> >               idr_remove(&file_priv->object_idr, new_handle);
> >               spin_unlock(&file_priv->table_lock);
> > +             idr_preload_end();
> >               ret =3D -ENOENT;
> >               goto out_unlock;
> >       }
> >       spin_unlock(&file_priv->table_lock);
> > +     idr_preload_end();
> >
> >       if (obj->dma_buf) {
> >               ret =3D drm_prime_add_buf_handle(&file_priv->prime, obj->=
dma_buf,
> > diff --git a/drivers/gpu/drm/drm_ioctl.c b/drivers/gpu/drm/drm_ioctl.c
> > index e2df4becce62..ff193155129e 100644
> > --- a/drivers/gpu/drm/drm_ioctl.c
> > +++ b/drivers/gpu/drm/drm_ioctl.c
> > @@ -660,8 +660,7 @@ static const struct drm_ioctl_desc drm_ioctls[] =3D=
 {
> >       DRM_IOCTL_DEF(DRM_IOCTL_GEM_CLOSE, drm_gem_close_ioctl, DRM_RENDE=
R_ALLOW),
> >       DRM_IOCTL_DEF(DRM_IOCTL_GEM_FLINK, drm_gem_flink_ioctl, DRM_AUTH)=
,
> >       DRM_IOCTL_DEF(DRM_IOCTL_GEM_OPEN, drm_gem_open_ioctl, DRM_AUTH),
> > -     /* see drm_gem.c:drm_gem_change_handle_ioctl for why this is inva=
lid */
> > -     DRM_IOCTL_DEF(DRM_IOCTL_GEM_CHANGE_HANDLE, drm_invalid_op, DRM_RE=
NDER_ALLOW),
> > +     DRM_IOCTL_DEF(DRM_IOCTL_GEM_CHANGE_HANDLE, drm_gem_change_handle_=
ioctl, DRM_RENDER_ALLOW),
> >
> >       DRM_IOCTL_DEF(DRM_IOCTL_MODE_GETRESOURCES, drm_mode_getresources,=
 0),
> >
>
