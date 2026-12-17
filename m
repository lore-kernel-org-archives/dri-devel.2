Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C436D606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TVCYA/YK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 353B810E454;
	Thu, 17 Dec 2026 11:04:40 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2C3110EEB9
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797505473;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZPqb0sDnqJutnO/ZeFqUwg8CZ3tcBLyHd2eSxx6wBz8=;
 b=TVCYA/YKt+NkDwq/5AQs9f4mYzAwQT/us4m7cX1XAzOJavQdJl0Nnzmp5GRLPFGcYYxwRu
 P0r/OyJkSy1w75ynWogn5G+9dHqo/ZuJ0aEQ0xRvHbFnZ9QQyoFSM0qBa0E52CFXc0Vmqh
 ssAZoJgy9TGe6ONroagAesGHaBjJQag=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-460-lL2LF_GWMbeKjGXdf3ucWw-1; Thu, 17 Dec 2026 11:04:32 +0000
X-MC-Unique: lL2LF_GWMbeKjGXdf3ucWw-1
X-Mimecast-MFC-AGG-ID: lL2LF_GWMbeKjGXdf3ucWw_1797505471
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4e4c519bb9cso486927f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505471; x=1798110271;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
 b=YZ4Wzyialswq/I50pw060GgYLM8dzRcT8LCy3hk2BqFJHGluW+qkjjoaZ7kca8PT4H
 FKI16k/cxHruznce2ywK66PJCB6ik224F5yA2L7vVbRjhE0GGxLHvZtA0RQM5xbfiupN
 tHRwQrAROLGn56qKSjsGkRme2h3fVLW0P1tKE1ORWtERPRP8v4edVF5ux2Yl+RANErJs
 PmIKpzVWcQvVXqKdNuvfXu5g6kOhzyX74C4lqhAAsja52cbb91tPjBiKFeIboR3QfGWQ
 /xcH1S7/6/eGJENchP3Xxw4CUD0O/r4zFrVr+u5YdbAXzfnXPESfIc14jexvqUwIuey1
 Dirg==
X-Forwarded-Encrypted: i=1;
 AL+hErGL0PEPaWvh1IRDf2qazCK0VHLjyvwMggb/TPV5MGtTHS6WTgfDq+NyrNKvso46kUzKsqrqTHTil6A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH0Il3Yp7JAxmoYjZrOv4JLQoMTwqE4fFUzCj92WoyvRaX0P3s0
 c61eOwTviqGrAAI/FSiXF3qFB5P4YNgmeR4NgM0NKKWU9Khyk7mBcZO7YpBX1BiJOuu+qcfj1oG
 G8nlQwLf3W4Iws3SPYDPVFjB/2WKYPYiIwH/JJmcQ/iAA//nbOCaCwROi2u7hTpzg5fCO0A==
X-Gm-Gg: AZFdTZcaV2Lj+fgGWsO/kiCvRCIsG2TpcnfXNtMZZ77s8Q/Dt/TYxAArVxMYBEM4xLc
 h4tP/EtbvvtaTa+fEv6Art3vW/pC0CazBTUQFfajtmz2Q5PIIsNcFIIfnzX9KoGtRNy2gzSvSJH
 5QM82rx78bCz2ngbfX57a5wThrrUOPJrUfAImqBpt30jMBH025vXskXXLud3SG7vFGwgGoteHbG
 BaCtC4VoMlbwHveUEiCmDBGzhHmBUFUdT/PNAfErHYJmasNz5oAVRUl9JfQ3x+1C4n10VWrpYCz
 ncivkmjvnNoDgi3/EeGiIBYlUNRWwvz1nTtIt83dmP1mLvHgp6Pz1hXH9NsIq7Mvsxdjp3hhWOC
 IURxzndsEOLbVTfVq7Wh0mOgLMlR0vwk3zoJaaxXU2wUCOHvykth2McjZC/8QA63YFr8etH/ndX
 kFtkLyt3wHtasU/bUfdlyL/1etT/A9qGkj5Wjqrrl5dBh5xMaMug==
X-Received: by 2002:a5d:6f0b:0:b0:4e4:7bb0:8ffe with SMTP id
 ffacd0b85a97d-4ec1d79c43fmr2430763f8f.12.1797505470819; 
 Thu, 17 Dec 2026 03:04:30 -0800 (PST)
X-Received: by 2002:a5d:6f0b:0:b0:4e4:7bb0:8ffe with SMTP id
 ffacd0b85a97d-4ec1d79c43fmr2430697f8f.12.1797505470154; 
 Thu, 17 Dec 2026 03:04:30 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm11719282f8f.31.2026.12.17.03.04.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:04:29 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>, Maarten
 Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>, Brigham
 Campbell <me@brighamcampbell.com>, Christophe JAILLET
 <christophe.jaillet@wanadoo.fr>, Jori Koolstra <jkoolstra@xs4all.nl>,
 Shuah Khan <skhan@linuxfoundation.org>, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 2/2] drm/ch1115: add support for Chipwealth CH1115
 OLED controller
In-Reply-To: <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com>
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
 <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com>
Date: Thu, 17 Dec 2026 12:04:28 +0100
Message-ID: <xlv1fqvwnp6r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tOV92xUxcl3AibC74XUsFI-ReIjrduSrFOIOgo1jDgM_1797505471
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nicol=C3=A1s Antinori <nico.antinori.7@gmail.com> writes:

Hello Nicol=C3=A1s,

> Chipwealth CH1115 is a controller for monochrome dot matrix OLED panels.
>
> Add DRM support for this chip using i2c bus and the MAINTAINERS entry
> for this driver.
>
> Signed-off-by: Nicol=C3=A1s Antinori <nico.antinori.7@gmail.com>
> ---

[...]

> +static void ch1115_prepare_buffer(struct ch1115_device *ch1115,
> +=09=09=09=09  const struct iosys_map *vmap,
> +=09=09=09=09  struct drm_framebuffer *fb,
> +=09=09=09=09  struct drm_rect *rect,
> +=09=09=09=09  struct drm_format_conv_state *fmtcnv_state)
> +{
> +=09unsigned int dst_pitch;
> +=09struct iosys_map dst;
> +
> +=09dst_pitch =3D DIV_ROUND_UP(ch1115->width, 8);

I think this needs to be after you calculate the rect? And then do

        dst_pitch =3D DIV_ROUND_UP(drm_rect_width(rect), 8);
> +
> +=09rect->y1 =3D round_down(rect->y1, CH1115_PAGE_HEIGHT);
> +=09rect->y2 =3D min_t(unsigned int, round_up(rect->y2, CH1115_PAGE_HEIGH=
T), ch1115->height);
> +
> +=09rect->x1 =3D (rect->x1 / 8) * 8;
> +=09rect->x2 =3D min_t(unsigned int, DIV_ROUND_UP(rect->x2, 8) * 8, ch111=
5->width);
> +
> +=09iosys_map_set_vaddr(&dst, ch1115->hwbuf + rect->y1 * dst_pitch + rect=
->x1 / 8);
> +=09drm_fb_xrgb8888_to_mono(&dst, &dst_pitch, vmap, fb, rect, fmtcnv_stat=
e);
> +}
> +

[...]

> +static int ch1115_mode_config_init(struct ch1115_device *ch1115)
> +{
> +=09struct drm_device *dev =3D &ch1115->dev;
> +=09int ret;
> +
> +=09ret =3D drmm_mode_config_init(dev);
> +=09if (ret)
> +=09=09return ret;
> +

Since you are using shawod-plane helpers (DRM_GEM_SHADOW_PLANE_FUNCS), I
think you need to allow the max width/height to be bigger. Otherwise the
framebuffer can't be bigger than the panel size. I suspect things like
console scrolling with fbcon to not work in this case.

So you need something like the following:

        dev->mode_config.max_width =3D max_t(unsigned long, ch1115->width, =
DRM_SHADOW_PLANE_MAX_WIDTH);
        dev->mode_config.max_height =3D max_t(unsigned long, ch1115->height=
, DRM_SHADOW_PLANE_MAX_HEIGHT);

> +=09dev->mode_config.min_width =3D ch1115->width;
> +=09dev->mode_config.max_width =3D ch1115->width;
> +=09dev->mode_config.min_height =3D ch1115->height;
> +=09dev->mode_config.max_height =3D ch1115->height;
> +=09dev->mode_config.preferred_depth =3D 24;
> +=09dev->mode_config.funcs =3D &ch1115_mode_config_funcs;
> +
> +=09return 0;
> +}

> +static int ch1115_primary_plane_helper_atomic_check(struct drm_plane *pl=
ane,
> +=09=09=09=09=09=09    struct drm_atomic_commit *state)
> +{
> +=09struct drm_plane_state *new_plane_state =3D drm_atomic_get_new_plane_=
state(state, plane);
> +=09struct drm_crtc *new_crtc =3D new_plane_state->crtc;
> +=09struct drm_crtc_state *new_crtc_state =3D NULL;
> +
> +=09if (new_crtc)
> +=09=09new_crtc_state =3D drm_atomic_get_new_crtc_state(state, new_crtc);
> +
> +=09return drm_atomic_helper_check_plane_state(new_plane_state, new_crtc_=
state,
> +=09=09=09=09=09=09   DRM_PLANE_NO_SCALING,
> +=09=09=09=09=09=09   DRM_PLANE_NO_SCALING,
> +=09=09=09=09=09=09   false, false);

Most drivers that use a shadow-buffer also do:


=09ret =3D drm_atomic_helper_check_plane_state(plane_state, crtc_state,
=09=09=09=09=09=09  DRM_PLANE_NO_SCALING,
=09=09=09=09=09=09  DRM_PLANE_NO_SCALING,
=09=09=09=09=09=09  false, false);
=09if (ret)
=09=09return ret;
=09else if (!plane_state->visible)
=09=09return 0;

and I think you should add the same guard.

> +}
> +
> +static void ch1115_primary_plane_helper_atomic_update(struct drm_plane *=
plane,
> +=09=09=09=09=09=09      struct drm_atomic_commit *state)
> +{
> +=09struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_=
state(state, plane);
> +=09struct drm_plane_state *plane_state =3D drm_atomic_get_new_plane_stat=
e(state, plane);
> +=09struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_p=
lane_state(plane_state);
> +=09struct drm_framebuffer *fb =3D plane_state->fb;
> +=09struct drm_atomic_helper_damage_iter iter;
> +=09struct drm_device *dev =3D plane->dev;
> +=09struct drm_rect damage;
> +=09struct ch1115_device *ch1115 =3D drm_to_ch1115(plane->dev);
> +=09int idx;
> +
> +=09if (!fb)
> +=09=09return;
> +
> +=09if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
> +=09=09return;
> +
> +=09if (!drm_dev_enter(dev, &idx))
> +=09=09goto out_drm_gem_fb_end_cpu_access;
> +
> +=09drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_stat=
e);
> +=09drm_atomic_for_each_plane_damage(&iter, &damage) {
> +=09=09ch1115_prepare_buffer(ch1115,
> +=09=09=09=09      &shadow_plane_state->data[0],
> +=09=09=09=09      fb, &damage,
> +=09=09=09=09      &shadow_plane_state->fmtcnv_state);
> +
> +=09=09ch1115_fb_update_rect(fb, &damage);
> +=09}
> +
> +=09drm_dev_exit(idx);
> +
> +out_drm_gem_fb_end_cpu_access:
> +=09drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
> +}

I think the drm_dev_enter() should happen before the drm_gem_fb_begin_cpu_a=
ccess().
And same for _exit(), should happen after the _end_cpu_access().

> +
> +static void ch1115_primary_plane_helper_atomic_disable(struct drm_plane =
*plane,
> +=09=09=09=09=09=09       struct drm_atomic_commit *state)
> +{
> +=09struct drm_device *dev =3D plane->dev;
> +=09struct ch1115_device *ch1115 =3D drm_to_ch1115(plane->dev);

why not just use dev since you already have plane->dev in that variable?

Other than the things I pointed out, the driver looks good to me.
So if you fix them in a new revision, feel free to add:

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
