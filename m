Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A4C606A699
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dDKmFUhl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A03031137A8;
	Fri, 18 Dec 2026 15:10:37 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38D6F1137A8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797606630;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zg9WIB/uOnSb34KQMFglKAWVOM6yX8yKf9gGFK+ye/w=;
 b=dDKmFUhlfvpLq3hDIyARGEY2Kfg1vSNBvzJBHofxLOaIIShZxbJKjHVV6cH6whQKL0S50q
 MCGZsUicKygx0jLlSPW61ICtzOwh9fbpH/bS85SZkRYxVBfmXkXJ5AeB4i3ue3tu2qWjAz
 E73lKP2x/3rskeCxZ9i/gJZHiSsx8fE=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-507-_c-q_UWaPQ65G86ICkrnpA-1; Fri, 18 Dec 2026 15:10:28 +0000
X-MC-Unique: _c-q_UWaPQ65G86ICkrnpA-1
X-Mimecast-MFC-AGG-ID: _c-q_UWaPQ65G86ICkrnpA_1797606628
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-67dad09bce0so1864330d50.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:10:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797606628; x=1798211428;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zg9WIB/uOnSb34KQMFglKAWVOM6yX8yKf9gGFK+ye/w=;
 b=GRKLSfP4F9xF5CrS6PaTgWPVhEaqwC8//lrY1pDu/FPRgOlQMLIZ+GRcjm1ge73YuQ
 wHMQ4wgTSdFKjB8IjqYe8osspCPybim5UEEAaXrupqHwtVmwoHK5KXzGtGVUY266/h0Q
 UGei8P1zvDfXs1Dkss8nyqsGKhZZQj1fK6y9SyBYPvoanbG2qBTKnbC/E4QUpIhRVSua
 DZHM+ee8TH1meS7tq2Xlg3OThcyRs1vwaVuq8f5GMimFGUdCbe0yw1W2rhhSSXDr8eDm
 96hX8jWkFInGjOGrOfN034yaKOrrLvw+RUdgMHUBmp7PjTw4pxEYXlyfTUiiiu3weLUt
 1Ezg==
X-Forwarded-Encrypted: i=1;
 AL+hErEodLg3mhFYsK8KNG8XxuVJQrX3Y5NT5yWjeNAYBI46XJIccjBJv8PJ0vXlaN05s+1crnyffwh+1J8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/5/NwmRD2K3yB0Rt2xTd2oMUrfXyUKTTCSS+FbZvFteMKv3ws
 1QTSd1kK4Q3gzxAxBVuZjmjUqZnr68fxJbMN5qX+4zyH7kkicCorQ7piAhpofIZh95QB3Rtx3Zv
 TQN73bRIXc58iPNz/ngIRWv0WFu5Pfr/6ZME5bXNuPeHI6dEjeTo94qf14D46Kpcahw2XlXUNqm
 5kz0nyUmMzTOUwjtpTtSAsWW74PwmO0vL9KTbOAm5P/yAk
X-Gm-Gg: AZFdTZdjZgq7mkr9zIPavpvoHBgmIUr4y2C0b+gFfmZX/4uS5c/fS48krULuqrRNDJ4
 8EfNr3tILe+rbkMXVxUMGWtufy9IzLjdfO43vqI5pxIA3tSlt1Y+KtKhREaIYvNLgFvLc869KLi
 Awa7wp0X/YG2xbY+RnSlvWJVILeHSQVa24644BDbAFYNWXovAUpVsBUPUzFz2fvWQ2gdU=
X-Received: by 2002:a05:690e:4199:b0:680:7033:95e with SMTP id
 956f58d0204a3-680bd4a5172mr1726693d50.31.1797606627705; 
 Fri, 18 Dec 2026 07:10:27 -0800 (PST)
X-Received: by 2002:a05:690e:4199:b0:680:7033:95e with SMTP id
 956f58d0204a3-680bd4a5172mr1726687d50.31.1797606627114; Fri, 18 Dec 2026
 07:10:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218144632.4102237-1-javierm@redhat.com>
In-Reply-To: <20261218144632.4102237-1-javierm@redhat.com>
From: Albert Esteve <aesteve@redhat.com>
Date: Fri, 18 Dec 2026 16:10:15 +0100
X-Gm-Features: Aa3M54pN9CVOCfPUecIQcWpEInb8TwvRaEguWQ_3XMkukI5atdZX4o0jHBBJqu0
Message-ID: <CADSE00Kz+J_SdaMZq4se6pyhgH6j7p32pQtK6=_rF0jJNK8dKQ@mail.gmail.com>
Subject: Re: [PATCH] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YnuXx57IHqc5LBiObs84DEg8_tLboph4s1-_dGjmy2s_1797606628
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, Dec 18, 2026 at 3:46=E2=80=AFPM Javier Martinez Canillas
<javierm@redhat.com> wrote:
>
> The driver is basically open coding exactly what the macro already does,
> so just use that instead. No functional changes.
>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  drivers/gpu/drm/solomon/ssd130x.c | 22 ++++++++++------------
>  1 file changed, 10 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/=
ssd130x.c
> index a6dbefb37b2c..ea800473b275 100644
> --- a/drivers/gpu/drm/solomon/ssd130x.c
> +++ b/drivers/gpu/drm/solomon/ssd130x.c
> @@ -2112,6 +2112,15 @@ static void ssd130x_parse_properties(struct ssd130=
x_device *ssd130x)
>                 ssd130x->dclk_frq =3D ssd130x->device_info->default_dclk_=
frq;
>  }
>
> +static struct drm_display_mode ssd130x_mode(u32 width, u32 height)
> +{
> +       struct drm_display_mode mode =3D {
> +               DRM_SIMPLE_MODE(width, height, 27, 27),
> +       };
> +
> +       return mode;
> +}
> +
>  static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
>  {
>         enum ssd130x_family_ids family_id =3D ssd130x->device_info->famil=
y_id;
> @@ -2135,18 +2144,7 @@ static int ssd130x_init_modeset(struct ssd130x_dev=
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
> +       ssd130x->mode =3D ssd130x_mode(ssd130x->width, ssd130x->height);

Since this is the only user, you could avoid the function altogether
and just do this:

```
ssd130x->mode =3D {
    DRM_SIMPLE_MODE(width, height, 27, 27),
};
```

Or is there any other reason I'm not seeing?

BR,
Albert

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
