Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071FB606A338
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KWvImmlB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 703EA10E999;
	Fri, 11 Dec 2026 14:42:55 +0000 (UTC)
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com
 [74.125.224.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7E6C10E999
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:42:49 +0000 (UTC)
Received: by mail-yx1-f54.google.com with SMTP id
 956f58d0204a3-67be1e468a8so586831d50.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:42:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000168; cv=none;
 d=google.com; s=arc-20260327;
 b=GULkZNgvdXdK7mIqP3QGd66LKjdh5rZAsiWlKarE8d3N3KbC5V4Pg1f5CKEeFJgIlB
 3T6B7lCibvR5RVCXHq5fkBBLvEZunwrcRRWK6fbl7hobrKalX4ulfSDXCbGBLcHdBDcW
 C3UF+A6ikWktQhxvVXmQA3ZsgwhFa5vxPjqtTKNKzvs5zYujNV+yycwduLznyKbfdUn9
 nPrpNsL7kZw9C78BG6jpTp2BvD8mKlEfz8RDLxrv/J7C+87iQ/0aun3+S6uvFyL4YKl4
 UfhnNIlG79gzxFjdSl71U/DhiysMyiXgF5fzeHt79kqnE4iAefM8eMe3ApfXgJPh1ucL
 3h9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=r1m1GorY/w0wSMr3+FkpmbvTNfm0PScTyFg7RFlx5B0=;
 fh=X6vmR2ZDfmWVTXkfulP6EcSRdrdbkus3xuVdGQtklbE=;
 b=NhJt0uyFnPpMaziI8x57LJ64JHG914AMU8VFwuvNUlUeOWoTsXjTkaSmNNiGa+ITRv
 S2HroLJUq/61AUAqcyN8AYA1xerCH7OjvZRDt+E0pjyuOoH9aY88aAMwX+O9HGyA8xzw
 2Xju+cI1xejO8gLQjJDFaOtMMsF3OT2+FOmXw+Dk5McaZvPQGcBZrGAkzieL1hI8ar6s
 0IeNudcRL/8ySt3t91zrhFWrNmvluyR0CsJRbV2J01nO1fgilfkdyJbVCN+sI3LhMRFr
 rhcNM5RnHH3Np948NEoxSuUGn3Fg/7AsrXe9E8S6WsaW1oGvxTTaBAL5Y4xvHDL6dRtr
 OUNA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797000168; x=1797604968;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=r1m1GorY/w0wSMr3+FkpmbvTNfm0PScTyFg7RFlx5B0=;
 b=KWvImmlBCIACM6XEhY4vJdlvRtE8XV0ymc/6FfA2mSdLByEg1ox1Q0hViOjd/Vul8l
 lYp3vdtRlLVBpWY6KiJkVWNWDNmVkflQbuL7l1FLsUt1LYWaY0EkrMD6Pglwd6bkGaDS
 qYN9bjSLHbjbntX/CYBjhIFar07pKKvuVCyVA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797000168; x=1797604968;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r1m1GorY/w0wSMr3+FkpmbvTNfm0PScTyFg7RFlx5B0=;
 b=UMsEJFE+K1ogRvgb02XJCbbaS8UqDKVOY7vpYsZ+Qz5bpR07X6vWXLBKLlxEK6AJTK
 LwmWQopxO9nY0mUBHTXWnvhSGLF+RnUVAzJgzfxJFpt3gwiYKK9qFXrkGD+7TUfgF+A3
 PoUj567lrua9waRFg6DlgxSNYgVJOLFbYoZ8wKhTwuLxOHIaiYGFhXzRcEPD8gcHnV5L
 9oAJFIKso7/4SP0eu0gm8fQrPXmEJ/3M9jSWzB3ortW4VUXJ/rQcmFov910PgvyX6AgQ
 oH17+1w9IfkXfDixMF8AoRczMvH+oG0LLx1BmDOsLb5syU1TCho9Ga92PxyRw6O59Pwm
 cDig==
X-Forwarded-Encrypted: i=1;
 AL+hErHwCuaYhW24sZ+scggf6/B8H9WU9lli8DDq5l/KKdWyZFohzupyPL426I1w75qNAnhYrz0bxagTuWI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFYtKgoOikaF+cod33xEvT+57Y/WHwaGUOu6d8EJ1pq9plxjcQx
 x3yuG9G+jLswI7+kigfTudqT/xY2dMCSiMTzw8cNmcKKet7q9dTrZzdgMixISwnyCz5EeSXHSEC
 7WB8b4bnvLxU+9I+Mupb2yiqgRPUDpejh4+1Tr6cYOg==
X-Gm-Gg: AZFdTZe/Ok2k20qxb0SnZSe0V8IL/3BSu9EO140LiFRZpJL5qaATzmRpuicRqPs/cbX
 RIzlEKSfGE+kSKLCRDhs3belmgkVvcgNLqsAQn29wkMu/szVc2GgD5c3O4xCyiLiwoJlxTaq/WP
 HrshRtsrLrcuXwv7Fvvx42R7H1vEiH+oZaLHoz7RmjjP1u2eJBgvTd27UrGw/79gfUnsNgpaEWJ
 XrIlc/b3WWJfFUDCJQL4jlQGzMUtp23NE4G8y1YzctlnyjmAbVJyi7lPmOQt4Ky+G88P83mzMnr
 FC10GGKU+KcA20veZ83sCO0SzIebmMsSevGRoM4NlYJzvkzNFXaX9zBeyTQaQ/RTrSBfCrPDIBE
 yxDYOtuJFzbvNtUNQzX01zyxNm17+7kOv+P3N0vDMHyZ4nFInkzQPtj2adyxxofYuxOU=
X-Received: by 2002:a05:690e:47cd:10b0:67e:cfcb:ec83 with SMTP id
 956f58d0204a3-680501f7edbmr1080288d50.69.1797000168455; Fri, 11 Dec 2026
 06:42:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-2-dario.binacchi@amarulasolutions.com>
 <axlwUu4wWb7VESkd@houat>
In-Reply-To: <axlwUu4wWb7VESkd@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:42:36 +0100
X-Gm-Features: Aa3M54pwYAr_Kg6d1aizq3vSet3FnGMK8tYnTgPK6li8u-j2uO2BvGOWZHlRRSA
Message-ID: <CABGWkvpvkSa-gvkWAj-aQMn1P+ypjbH6HEE-nZduZQ2kxVLgWA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/6] drm/panel: Add sro_enable_resources hook
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Simona Vetter <simona@ffwll.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Wed, Dec 9, 2026 at 4:16=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> On Wed, Dec 02, 2026 at 11:38:49AM +0100, Dario Binacchi wrote:
> > When a panel is read out as active, the panel bridge prepares and
> > enables it, so that its driver holds the resources it releases when
> > the panel is unprepared. Doing so also resets and initializes a panel
> > that is already displaying an image.
> >
> > Add the sro_enable_resources hook, for a panel driver to acquire its
> > resources without touching the hardware. On success the panel is
> > marked as prepared and enabled.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> >
> > ---
> >
> > Changes in v2:
> > - Rename the hook to sro_enable_resources
> > - Call the hook from the panel bridge install state added by the
> >   state readout series
> >
> >  drivers/gpu/drm/drm_panel.c |  8 ++++++++
> >  include/drm/drm_panel.h     | 10 ++++++++++
> >  2 files changed, 18 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> > index ad521b6894ca..0286934de676 100644
> > --- a/drivers/gpu/drm/drm_panel.c
> > +++ b/drivers/gpu/drm/drm_panel.c
> > @@ -360,6 +360,14 @@ panel_bridge_install_state(struct drm_bridge *brid=
ge,
> >  {
> >       struct drm_panel *panel =3D drm_bridge_to_panel(bridge);
> >
> > +     /* Take over the running panel without reprogramming it */
> > +     if (panel->funcs && panel->funcs->sro_enable_resources &&
> > +         !panel->funcs->sro_enable_resources(panel)) {
> > +             panel->prepared =3D true;
> > +             panel->enabled =3D true;
> > +             return;
> > +     }
> > +
> >       if (!panel->prepared)
> >               drm_panel_prepare(panel);
>
> I assume this is based on my previous patch?

Yes.

>
> I think we should make this one standalone and merge it instead, the

Done in v3. A panel without the hook is left untouched.

> other one will never be merged because it's obviously wrong, but this
> one is what we should be doing.
>
> > diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> > index d9059a9606fc..f64b4771a54a 100644
> > --- a/include/drm/drm_panel.h
> > +++ b/include/drm/drm_panel.h
> > @@ -136,6 +136,16 @@ struct drm_panel_funcs {
> >        * Allows panels to create panels-specific debugfs files.
> >        */
> >       void (*debugfs_init)(struct drm_panel *panel, struct dentry *root=
);
> > +
> > +     /**
> > +      * @sro_enable_resources:
> > +      *
> > +      * Acquire the resources of a panel found enabled when the hardwa=
re
> > +      * state was read out, without touching the hardware.
> > +      *
> > +      * This function is optional.
> > +      */
> > +     int (*sro_enable_resources)(struct drm_panel *panel);
>
> It's a nit, but I'd rather stick with the atomic_sro prefix here.

Renamed to atomic_sro_enable_resources in v3.

Thanks and regards,
Dario

>
> Thanks
> Maxime



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
