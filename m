Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E09606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gpBvXIi9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0DEA10F755;
	Mon, 21 Dec 2026 16:01:08 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 896AD10F771
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797868861;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=76Zhzu8pPsnSAiVvVUVmwGC4RG1SeiFzuSrIQZvY9hE=;
 b=gpBvXIi9pcQ8qmAZ1T7XvfygWlJo4AWhDbHyMhd7yj0xllfPBlG5gXvKXLWp/Bfq1Wz/Ml
 zLZfVQmW+/VUMwg+xU7ZRb+JOLHJ+JDnXylRo38PtSV9DMF1Gu3to8IhCVcmTAHuZvHf4k
 UeeXfSmCG4hKdCdRsdFrTkKgc0V15K4=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-Z9-Qi8WkOTOYzstHZMy5Ow-1; Mon, 21 Dec 2026 16:00:54 +0000
X-MC-Unique: Z9-Qi8WkOTOYzstHZMy5Ow-1
X-Mimecast-MFC-AGG-ID: Z9-Qi8WkOTOYzstHZMy5Ow_1797868854
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-6804dfffdcfso444398d50.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:00:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797868854; x=1798473654;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=76Zhzu8pPsnSAiVvVUVmwGC4RG1SeiFzuSrIQZvY9hE=;
 b=ewwL7u24e05qpxo0uCdDvO/sAQPmp4tTWeY/GUvc6sL6Ea/WApkIuPkF0x2drIEqOm
 5IFvv+zmhPyPVYa1KusghNXGtgwqw0q5LODJ8BenCQXsQfd+eufe1cu1YpixNRXEY5n0
 Ot3GF2PGjktQGWaTgHgAFIx9VRW2z9rRnLM/NOXqePMVBC2v+8GJTY2mSZzWK2JiokQM
 QVYZiRD8ptXzqwoAs+wlFgfxvKc0u7qnwKA5bdXhW44eQtZ7JEMzgCFYIhZljQYYOBpU
 aNcRt33LIq08r1JqrYIj60ckeLq1uqxPKKpnD2vXDFIpwWR8HLjMNytvXySyoWkgfdv6
 7eig==
X-Forwarded-Encrypted: i=1;
 AL+hErHsRqT7SVJJDZDJ3+50MfNPs5NqfFzlpdyp28zggNmy/LQmJbgSB2Uv56g7waAjLIh6Q+X4aDYoGto=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEOKDu/+ol4S2XfuHUlWZbFwmvrlo6TH+p5RjjLODcOrs1xB5HO
 syPkdLbspHXqhm4hgKS8BEVL+cH2rXXL0KRvCGG6WB3OBCec/caiEDHwMo9dNzYRgMhloQp9838
 m/kZx0bBsDtyb9jLfcLngz48nlucmypGDaAi+H+pNQ5LFJUfynhtYTkxTZaX0FYbnenQhMhaVun
 dm0taLpS4PgFtE6L+e0F9BcFJ9wjhR6bxNJ3PhEKtA1YEv
X-Gm-Gg: AZFdTZdLWJ3qonWBDDGhunbrP+Aa5Rq8QS0rDduMKlhMtEdSsoJZMkq2pdff/UmzP3Z
 hdna2ZGebmmr75JofrgicTgsLab1hpj4ttj8Sg4a1EHZXCcaHa73UXA2arS6JxOJKrd4a0Rpujo
 JKUyGeJoJRl8i+zT9zLQAQEBafYzT/txTTSL/4OQioJqlTjFeulEe1qWV7/RfwHnbi+8E=
X-Received: by 2002:a05:690e:11ca:b0:682:552:d5c4 with SMTP id
 956f58d0204a3-6820552ef06mr427372d50.98.1797868853702; 
 Mon, 21 Dec 2026 08:00:53 -0800 (PST)
X-Received: by 2002:a05:690e:11ca:b0:682:552:d5c4 with SMTP id
 956f58d0204a3-6820552ef06mr427332d50.98.1797868851558; Mon, 21 Dec 2026
 08:00:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221155752.2331589-1-javierm@redhat.com>
In-Reply-To: <20261221155752.2331589-1-javierm@redhat.com>
From: Albert Esteve <aesteve@redhat.com>
Date: Mon, 21 Dec 2026 17:00:40 +0100
X-Gm-Features: Aa3M54r3NLABdxCAh4f5O6zHJbkL-uIhd-09-E_79Cfwvqu8_Pk_lRiurhcNmsI
Message-ID: <CADSE00+H9qmJHfGbDmY1ijmNvqj4n+TBjRQs=5Og8kfixcYsgg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XZwbBq2AL1hF4kiwKmXibcxCaF_qWOuSt4H3Gw0-9A0_1797868854
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 4:58=E2=80=AFPM Javier Martinez Canillas
<javierm@redhat.com> wrote:
>
> The driver is basically open coding exactly what the macro already does,
> so just use that instead. No functional changes.
>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Albert Esteve <aesteve@redhat.com>

Thanks!

> ---
>
> Changes in v2:
> - Drop helper function and just use a compound literal assignment (Albert=
).
>
>  drivers/gpu/drm/solomon/ssd130x.c | 15 +++------------
>  1 file changed, 3 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/=
ssd130x.c
> index a6dbefb37b2c..25f5bf795bca 100644
> --- a/drivers/gpu/drm/solomon/ssd130x.c
> +++ b/drivers/gpu/drm/solomon/ssd130x.c
> @@ -2135,18 +2135,9 @@ static int ssd130x_init_modeset(struct ssd130x_dev=
ice *ssd130x)
>                 return ret;
>         }
>
> -       mode->type =3D DRM_MODE_TYPE_DRIVER;
> -       mode->clock =3D 1;
> -       mode->hdisplay =3D ssd130x->width;
> -       mode->htotal =3D ssd130x->width;
> -       mode->hsync_start =3D ssd130x->width;
> -       mode->hsync_end =3D ssd130x->width;
> -       mode->vdisplay =3D ssd130x->height;
> -       mode->vtotal =3D ssd130x->height;
> -       mode->vsync_start =3D ssd130x->height;
> -       mode->vsync_end =3D ssd130x->height;
> -       mode->width_mm =3D 27;
> -       mode->height_mm =3D 27;
> +       ssd130x->mode =3D (struct drm_display_mode) {
> +               DRM_SIMPLE_MODE(ssd130x->width, ssd130x->height, 27, 27),
> +       };
>
>         max_width =3D max_t(unsigned long, mode->hdisplay, DRM_SHADOW_PLA=
NE_MAX_WIDTH);
>         max_height =3D max_t(unsigned long, mode->vdisplay, DRM_SHADOW_PL=
ANE_MAX_HEIGHT);
> --
> 2.56.1
>
> base-commit: a6ac56fcde885c92659d3d5061b3eecb5d284af8
> branch: ssd130x-improvements
>
