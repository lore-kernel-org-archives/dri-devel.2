Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EA9606A686
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GeaYLjqt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23EC710E306;
	Fri, 11 Dec 2026 14:51:49 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F20211346C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:44:03 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b51389f58cso9854767b3.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:44:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000242; cv=none;
 d=google.com; s=arc-20260327;
 b=ZSliVfo+TeCa3NGHeVLh+k3SGz3QNWUioOaHb0nQQ4DSuwqcqI7ju3l9LL+J0S69np
 GPmF4qixTOH1JdrElDGth9+5hDzI32/Yr6JRLwEa14Z154iiiUjUiLgPpo+MG8OAAuwx
 twajojCEEEm2R8Myic8QGvMYB1zm1QGyo19n5qncs880hL86NXPA+bOTEb9wHJu1Vns7
 eF1LAbT4eeEn3kY4KCwvUyWkvJYOAw2zVPigCPNE3djUBmWP93pubUJVpkn503cS/9Pd
 WRYGymerp/nGH+myy7J6fweoMnZOheDk7yX5Ph3ll2V7mQU8e0+o7YYriiW3EvSSEkZi
 KTqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
 fh=bFKZufDNNITgNeAdehlWXYnhaoWtNmUS9mKcn1XoyhE=;
 b=aXTA12LGF2Twe4eyURIYR7zMbRruCthjiSq4JiBJ6v29DDTnN8x6S86qrZahXV8JJv
 1/aT3/Zlh3gSpkFevsO1FpLzbfbk9eRnMFK0umm3vXciln/8Xy8yLpZx+u9KT3BlDwt3
 Sn4pILXI9K9z8GCFeDlzoFMxjW5e0DrCf9J/YB6uKl5g0haEn/VLuXsEweqeP2d/PFxW
 /ILXY/C3tO4+NoLap7QgJjQgadQkUir2io+P+B1cOiSKRBpPHrkvi8InxLkdaj8aoyHr
 ER9gc4YH1hdT5qt1Cy1qlaDHwbVz4/JIFb51S4Vi02ncq2sc6oN3gWYuPwVix/2AN0dr
 vmGw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797000242; x=1797605042;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
 b=GeaYLjqt2p+3VFbc6AoMtMBjyEVqHISVtfbx9y73pOF33cqcU/wpgoFHrYrYVBo1tt
 IVNQ4i9qvADJV6qMkNHv1UD4n7PavYsjLBofOBq5R4+pxFxYq/rg5wOrfkHHcw9Ek1sq
 YqCYRwLp7DH4pe6mH3EMO6QeXGVvsKcUVxdQg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797000242; x=1797605042;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
 b=Y+gjdoCpQrlCxAo8LIzQoEPhilQNAVwG2R8FLw/bWMLyFe6e4Qvm+WCkQmFaRgpimD
 wyswn80hYuWrbW7XO429GnXOt647qKW5UDvAYEkWazlsjbcb+CZYen+NYpfS+jsmfLCx
 9+hoSxnrP5i6piBP26Mi8hNN66KEXu6+XPLnA6ER4v6TQrCiNeywbj9rK8JerSf99Q5W
 UcJSpxoMoLPp1dZVwen9uh3uyPt9Fy7STJTfQssKplPk1/yh95m/0qx3SaHBIYanP7fv
 JU0FOp2fk4BUr3zuikRz69ykhcDy5Zr0GoONHRd+tb0tXfbGz9pY3XPSorw5g310l08m
 sbng==
X-Forwarded-Encrypted: i=1;
 AL+hErEYBGowOZ6C8dfA/HGhWOKlAx5wPqGybggXhN9gQEVD/QhYC+IAct/NlmIElD/rVxEsai21MihoCo0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEpcrAs/PAWs5w0SSNfHR+iA6PCA3tu71jRsxVK4AnyDxELnCQG
 +XAVUqNFMbmLqejXPo3da47bFsK8n9WMmv8JpfAhzQyihy9viQVDuWxcTA+JVJoGTmAz0M3BgdG
 rMa1vK0QdFW9FKNUlKoJ08nctz2c+FNOa+LHrPVYF+A==
X-Gm-Gg: AZFdTZdZ7KIegG8k/lhH6WAlnVaO100fpQ9y8dioOAsuDfX9IwhSOJYCnsDU89VWrl7
 3yzsll0w2KHG0vzbBGqJaRM1ZCfOJMUu4Jv4qkQQlVZDPpd2B+Dqn+/4GY6fWbNrSY+oYk/WSWw
 apiIobx78tVo3PA6uy6DwVrD/j7ZrQYNl/F0stzpX5XlMMeqOJQIM3H1YdYe7gV/xmLoYsZnJoI
 oXQFKrSUUq5RG/vBTt+LM7krdEMzkokDnWXS4ybO/Vnov8CPK9FaqPTYssNApRoVK5gDsdfNqAE
 vLZexMPZunvuCcA2WVfdKMr1zTyKwK4H9pm9ZA2mjcPQymtOZr9IToeFbaPfjw0XVx7xcIUrM0I
 zYM7izy7XJEoFgC/grt7YPJXVbBrkgW3fLA24JmtPQhwmU8G8cn9duJAu8DJQJMYXIO5dkRncFq
 l9XQKIR6ff+qrV
X-Received: by 2002:a05:690c:4cae:b0:8b4:d2c9:6e31 with SMTP id
 00721157ae682-8b75eb76669mr12523287b3.109.1797000242350; Fri, 11 Dec 2026
 06:44:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>
 <axlyHTzqvNwrLoRA@houat>
In-Reply-To: <axlyHTzqvNwrLoRA@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:43:49 +0100
X-Gm-Features: Aa3M54oSvkWA0qlDwpCtrX4xZTki97himKy7AMpWjSjAdFJ_KHx8NKmS-vY_TYU
Message-ID: <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> Hi,
>
> On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> > +     /* The clock rate is rounded and may not match the one of the mod=
e */
> > +     if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mxsf=
b->clk,
> > +                                                      mode->htotal,
> > +                                                      mode->vtotal,
> > +                                                      &pixel_clock))
> > +             return -EINVAL;
> > +
> > +     mode->clock =3D DIV_ROUND_CLOSEST(pixel_clock, 1000);
> > +
>
> Why do you need to round things down here? the helper above should make
> that unnecessary?

You are right, a plain division is enough. Dropped in v3.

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
