Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00033606A686
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=cwO2xLAr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 456A610E979;
	Fri, 11 Dec 2026 14:51:49 +0000 (UTC)
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com
 [74.125.224.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 418DB10E9A8
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:46:17 +0000 (UTC)
Received: by mail-yx1-f44.google.com with SMTP id
 956f58d0204a3-67c246c0c60so691378d50.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:46:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000376; cv=none;
 d=google.com; s=arc-20260327;
 b=fdY0EIbZuV7yYhHHbk/gl3GpTLH1g4Vd9/b0JPhLaPM26REEqb6Y3P/IT0GqTCV1I9
 f+R5NknHDPcX70LGzd0VFe/iia0jFDp95xK0/mm7coTskZ8dIDQMBi7bN0wTKIyjOKRO
 JZs9GLM+G9OA0IQIgrsZ4+S524tXGRX5etPAsO3XP0g6etkGCZnxnhXab1+x4ZARdyX+
 mXhDzYp/UFL9gD2irNFZUbNCqux8TcOZ3JfeilYgD++9okySqqxeUgOa2a3LJ5zsNkK/
 sNfWJMA36HUP1HQFHoWVe7MN9/Vrt4bhkWH29SF8EP0CDEJ2xCw8OWeORB5lpxXgUAVi
 MAPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=AXfKd+GdPJZ5udNV/mBYviLcy9WXoTSNQFP9PGuhjBg=;
 fh=WBgl9Ez0h36xGI5RYjuGKfnoIOud9+rzNy7M8mQH8DQ=;
 b=On9drhNvddaEQUGhzK4dzgusBMt7E2oZeiaTeG2ReBj71PbYwH5OglI5qq7AjEzHyo
 c8ON9pNDVjepremBL0OkWQcgpNQwPSvP6tKtf0hFoDHP7ktao4SeZ0bKo+XsGrephWvr
 cZoRT0CDqR80i2R3B1QeUdpnQYT00nSS6rw8c97oGROjF9OpP0c4x0sRSWjfHwkMbtIW
 xksyq9ceDARdZcgJT97mySe8ufZcNqiYzBB4q4+YoxgzPHZC0win5xiVLeNKdQKEbAaE
 Sa84VDrMh2+OHretH1KmVB3Xcxzl/s9pNCE3dmQcyceJz1F2jAHMlAaj2XITvzH05xwe
 Nvng==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797000376; x=1797605176;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AXfKd+GdPJZ5udNV/mBYviLcy9WXoTSNQFP9PGuhjBg=;
 b=cwO2xLArPynQzzedbAjyNWCLOcbaBW74ACf5HAeuZLmmHS9MX/6AwpwnwnZyWMB8V6
 WTnDuWQ3uu3M0acz8H29Wt/TPU2uvszsXYdB6XFZ7j1Xs0ZvPROkImoopgS4C6vy2yXT
 1vaQOfhoWcJ1ZsWYnS2WzjvVkX7+p6gKWeFLc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797000376; x=1797605176;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AXfKd+GdPJZ5udNV/mBYviLcy9WXoTSNQFP9PGuhjBg=;
 b=cURGBo1Mzgprp6suDY6vtvEne4HCPjg1XmoqEY6DYwR32Q9WhOLLeRCVojMv/SDiUb
 e/FMwOeTrd7yTQyjsTGBw4MBFvY/wO20FeK+1DY1ESrGzQ+0iERrHLtJG8/QAJrEnuSP
 /NG1kn6wEF99JD1iTpTJr70fIW8iK/Tt29ZFu+65Rdq6PGjnF4M1rDyoNDPA/xCxwSkb
 0yWMXVcH7lo5Cg+vmy7zwaoBGZbKTojiGQ5NIEaKvqq5HjMqXYnNvvFdR2fZ3oJcgMxg
 WZh+6m+ZklwkfmR6KZofFeCruX88qNUDMjSdz8KcEkNvKmQxxRekVYNGrFrLQziu/Orx
 E3oA==
X-Forwarded-Encrypted: i=1;
 AL+hErHXyEUH3VIBckRT+gJ6LISrvoFi5+fEuF7/VqXA1LntzNPVu00FoYvjQpl4RzwLKtl8fhRduxuzybg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF193XigQTzhcC62aT0OldoFYqQXzhNBCkZeYH7Q6Es/JCLYL2d
 D/ZeJUs0bcmfi087rnCUpf+REq38WA01GsQOmkCe8VDgdf2a2WesrLL4mCinuig6Wi3Rj0LEEJX
 rCGu0bVZoqrGMn9Ur0zroJ+D4NjyigMie6dRZeZQjMg==
X-Gm-Gg: AZFdTZfwlu8yyRy3XZ9oIopylGA0+I8ssr31c0O79dSavbJ1u06PJXr4ybCWVf4dXOn
 LZ1jUOqjONPKb0FuiwfRvPAH8aiRHx1TEdlYC5efijVWDXuU+VdyAH+AhCvrU9sfTHNc7Rw7PFX
 cA2vYaRaylBtG3YfJeJT899NfRSFGjH4Ue0fjWIuOOptNqzJD3Uo4JSpdkrnzK9BAxNtbp+HuQe
 o2fo4F3wGv4Qv5lekbqK8GGY/zAmMlMcb1H7LQbw6X0xfXjDKirH8AgVqSN4xqQ43zZXk2Yjv0A
 qv7JnCG3pzSYBvfPgCzaYWO1f4+4H4+dVwPdfjyZBf+7oGLQKmj7gvFGLQojoAnYTBFI8NSo6V+
 Eu0wGcPGfCefIuUOYtRW9Vq2IZZKUB+T0c1plvyv34Y+E0Hd2oeHeUMNCS+jfuf0+6Yw=
X-Received: by 2002:a05:690e:4086:b0:67d:c045:d0bb with SMTP id
 956f58d0204a3-68054dd21d7mr993389d50.5.1797000376296; Fri, 11 Dec 2026
 06:46:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-7-dario.binacchi@amarulasolutions.com>
 <axly1SB9AOMERduQ@houat>
In-Reply-To: <axly1SB9AOMERduQ@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:46:05 +0100
X-Gm-Features: Aa3M54o7nGm1dyHSvuO-7LG33W6YVm2aTBrRoPC-5xeUFlfPdG4H5rqyPonnhgo
Message-ID: <CABGWkvpa3skAuJykMBOWEPh9-8Gp0u3UoA2vmS4uB79e41dtcg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 6/6] drm/panel: synaptics-r63353: Support hw state
 readout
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Wed, Dec 9, 2026 at 4:29=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> On Wed, Dec 02, 2026 at 11:38:54AM +0100, Dario Binacchi wrote:
> >  static int r63353_panel_probe(struct mipi_dsi_device *dsi)
> > @@ -261,7 +291,8 @@ static int r63353_panel_probe(struct mipi_dsi_devic=
e *dsi)
> >       if (IS_ERR(panel->avdd))
> >               return PTR_ERR(panel->avdd);
> >
> > -     panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW)=
;
> > +     /* The line is driven when the panel is powered on */
> > +     panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_ASIS);
> >       if (IS_ERR(panel->reset_gpio)) {
> >               dev_err(dev, "failed to get RESET GPIO\n");
> >               return PTR_ERR(panel->reset_gpio);
>
> I'm a bit confused here. It was starting as 0, asserting the reset GPIO
> to 1 in power_on, and 0 in power_off.
>
> Given that it's a logical state, not the physical one, I'd expect it a
> low reset GPIO to not interfere with SRO, but also I wonder how the
> device can possibly work if it's reset all the time after being powered
> on.
>
> I think someone forgot to set the GPIO polarity flags in the DT and the
> reset GPIO should have been active low all this time.

You are right, fixed in [1].

[1] https://lore.kernel.org/r/20261211135659.1610084-1-dario.binacchi@amaru=
lasolutions.com

Thanks and regards,
Dario

>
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
