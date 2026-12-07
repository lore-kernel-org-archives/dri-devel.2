Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30C6606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bZJMc06Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AF1510E196;
	Mon,  7 Dec 2026 17:14:24 +0000 (UTC)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com
 [74.125.224.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D2B310E196
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:14:17 +0000 (UTC)
Received: by mail-yx1-f53.google.com with SMTP id
 956f58d0204a3-67c6a0abc2eso3659524d50.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 09:14:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663656; cv=none;
 d=google.com; s=arc-20260327;
 b=IMgCYFl8RMDeWxsPrayEoFXDpqoJd8tFwSnvF87UgPvBNCQLtcH948yXTFIQhVxvsq
 MhM2U1E0UIv6O+um+lRTbSg1RrW4sqhYpyXR3PuceRE6u/CA7NC+b2f66DrgNCxAMhjs
 VWKzLtiPkJ/zz/Ps2C8puMfqw+DF8ujozxY6renlz9dAHET7u11uQZ7M9/F3gG9lBRod
 dXcZkmwLpzfgLiAz1sQP54HiWuROao5QFJLVUB1DCREgO/S1uYEa4PG8nUATHfwnecUF
 E3PUCdWA0kls9gzAcuAtJ05fa4xsZSfpfjd4tZfc3Q+ISUuu3J/RfMqwlBlkh5oUad2y
 +w9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=/0EZdcEZtJCB9j6BdJFzWPf7JIethb0QEXTOuophIfI=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=EAoRjgk6yqNYswX9RD3G8Jumb8H6eYOk1Wh8oqo/8mGcXM+dzuUADRFCY9G/VUrn+z
 qaGPHU8I9nkU3TlGVztoOiouv+rvo0Favu1hD8acWk+hNdiHpHqlzoTBMMXI5hn6CdMB
 xrRdzkr0uB8S1Xu6DxXbrswiKnC1XndRxHUTUQeT0Fv+DjC7BCvFxzaZcBG7Q79Ixv4H
 uKIH9qKDgwWkko5LViBwuMaDW0t8a3ewugNdy8ar8Vnfjvfim5oLJAlYE1SPqGsn9I3Y
 OEzYejv8DPsOp7CeZhVEUFLrHIrhRMtw5XJoQ+qb/Tp1elKRF0nL02qEHUYjG5FCST5T
 Nq4Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796663656; x=1797268456;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/0EZdcEZtJCB9j6BdJFzWPf7JIethb0QEXTOuophIfI=;
 b=bZJMc06Y2Fo7PW+sFOacvIRbNtHba6AAVPuW04qpfbZVIsmFqnBzMekzwcETEQLoIW
 mq8ajR/ot7Pg3Rj5fiuzK5zI9ntY8UvbOxBfe7N/z+XflqgCfSkXPHD1lXL9JWCEJDkX
 ZuqY9cpTPVbIZlPuwfnVP92ozDGrNUFDsJN0Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663656; x=1797268456;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/0EZdcEZtJCB9j6BdJFzWPf7JIethb0QEXTOuophIfI=;
 b=emgx4BqidTpwwgfE1Cq+K3vhGIemsLMoeWu5zr3qmUYXa7S0yzcyqdoZTGKXJLFxiq
 ZdRjj8YMzp+k5Il5HUdqYaHjVvMm9fORud9X20JUATZ5jlPERIV1cNe23qE4rjIQoXNy
 MVcYritSDbLZcp1ifpzBgkOTf4WNFdWPWWbGPM+mc/f/Ik+EOpkxyv22B0/9XwOEF1qI
 kiT69rrnEd5i10srTfLoKCitz9Fb0s8mqVR6jnNrH4+kj1GDZ0spcTcINJH+MRU6KT/j
 PQi15fqpV4J97svjUdqt0OdpLnn7F6Zjurd9Xt4pEesY/nTH4hGsGK6rcuFFI3NvBfM0
 JSeA==
X-Gm-Message-State: AB4q+uHhhMViOWlbRZE0CNwvFG/pTnaRRfoih3wz792R9VLxyGtPGip7
 oLynHBmGTzgrYUerACyv5Eyab+ut4TRGu/KZ+MDVh8mUmS16O3ZbK3hZ04xcJEoAxb8CKx/sfij
 JRo6eA18w2MukcrRTVUumgF5Wi8HMqpIk1o3icn4DzA==
X-Gm-Gg: AZFdTZfyFtPHNNuoaf0x74QFDLmOKFmGc3AbvQ2xZ6GPVx4Oj7/o+t9qtcz1WLkCn2+
 e7myvaA9XqAmH8D2gILnjXsacTuPyaNXcHqUY6fL6w6anLBTqQWkwQS4vCr/4jgXZOJat6fLntl
 wq9/pB7c9PTxEPkVtQ+eex2rvB2agesz3wy8wNCw4JzCUD2QjXQQPF2DwZm4qaeo7qViTlJxNnR
 Ky3gerN8qnEBCxV3hQn0Le0MC/VxsVdnk3A0MeM2+j0+78Tq1J4QAFAHBbaBGTwfShCRTzY19hz
 NyWvA+WOasa/5aqvUfv0gKEEVJcAx4qHZs6Eo+/JFzElywe9+gTURUD8ekxLSsJppBvSDFPM9qT
 A41npLRAOUbKRNblzeaBMNQ2jNm4iYL4aFlBBc9yJ9UOop0CEPFgQ3L3WsLwGN3Kb3w==
X-Received: by 2002:a05:690e:1486:b0:675:6f9d:dd53 with SMTP id
 956f58d0204a3-67f6a3b861dmr3803877d50.8.1796663655952; Mon, 07 Dec 2026
 09:14:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207153223.1582744-1-dario.binacchi@amarulasolutions.com>
 <sashiko-outbox-254505@kernel.org>
In-Reply-To: <sashiko-outbox-254505@kernel.org>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 18:14:04 +0100
X-Gm-Features: Aa3M54pFFHWh_P-ayszV_-PNCGXIxfeJt6p0tzlf29pYdOKvz7MBk_JPKd-y7gg
Message-ID: <CABGWkvo5W15TwzLV2YoDU0a4T82gB18pn-o=3tOMoCms_6GCkw@mail.gmail.com>
Subject: Re: [RFC PATCH] drm/stm: ltdc: disable the LTDC left enabled by the
 bootloader
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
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

On Mon, Dec 7, 2026 at 5:44=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/stm: ltdc_stop() prematurely blanks display before probe
>   deferral
> - [Medium] drm/stm: ltdc_stop() uses arbitrary 5-6 ms delay without HW
>   sync
> - [Medium] drm/stm: ltdc_stop() uses clk_get_optional() for mandatory
>   STM32MP25 bus clock
> - [Low] drm/stm: missing Fixes trailer for boot-hang fix in
>   stm_drm_platform_probe()
> --
>
> commit 7d48717cf607191ca4f4be043c8a1fa3f40f63bd
> Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> > drm/stm: ltdc: disable the LTDC left enabled by the bootloader
> >
> > Removing the firmware framebuffer releases the LTDC clocks. If the
> > bootloader left the LTDC enabled, they are gated while it is still
> > fetching the framebuffer, which may hang the system, as seen on the
> > Engicam MicroGEA-STM32MP257D-RMM.
> >
> > Disable the LTDC before removing the firmware framebuffer and give
> > it time to stop, as gating the clocks right after disabling it is
> > not safe either.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> [Severity: Low]
> This fixes a boot hang introduced when stm_drm_platform_probe() started
> removing conflicting firmware framebuffers before stopping the LTDC.
> Should this include:
>
>   Fixes: 77177c934c9a ("drm/stm: remove conflicting framebuffers")

Yes, I will add it once the approach is settled

>
> > diff --git a/drivers/gpu/drm/stm/drv.c b/drivers/gpu/drm/stm/drv.c
> > index 0967b9b3451db..97a65e978a9b9 100644
> > --- a/drivers/gpu/drm/stm/drv.c
> > +++ b/drivers/gpu/drm/stm/drv.c
> > @@ -190,6 +190,10 @@ static int stm_drm_platform_probe(struct platform_=
device *pdev)
> >
> >       DRM_DEBUG("%s\n", __func__);
> >
> > +     ret =3D ltdc_stop(pdev);
> > +     if (ret)
> > +             return ret;
> > +
> >       ret =3D aperture_remove_all_conflicting_devices(drv_driver.name);
> >       if (ret)
> >               return ret;
>
> [Severity: Medium]
> Does calling ltdc_stop() here prematurely blank the bootloader display on
> deferred or failed probes?

The firmware framebuffer is already removed before drv_load(), so
the display is lost on a deferred probe with or without this patch.
Moving both steps into ltdc_load() is close to what the ST downstream
tree does, which is the question I asked in the RFC.

>
> drv_load() -> ltdc_load() resolves panels and bridges via
> drm_of_find_panel_or_bridge() and ltdc_encoder_init(), which routinely
> return -EPROBE_DEFER.  Stopping LTDC and removing simplefb beforehand
> blanks the screen on deferral and loses display output if probe fails.
>
> ltdc_stop() also duplicates MMIO mapping and clock setup that ltdc_load()
> repeats with devm_* APIs.  Moving LTDC shutdown and
> aperture_remove_all_conflicting_devices() into ltdc_load() after endpoint
> lookup succeeds, before asserting rstc, would avoid both issues.
>
> > diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
> > index 5311e0b3e8dcd..c6b1c59a7c5e9 100644
> > --- a/drivers/gpu/drm/stm/ltdc.c
> > +++ b/drivers/gpu/drm/stm/ltdc.c
>
> [ ... ]
>
> > @@ -1921,6 +1922,67 @@ int ltdc_resume(struct drm_device *ddev)
> >       return ret;
> >  }
> >
> > +/*
> > + * The clocks of an LTDC left enabled by the bootloader must not be ga=
ted while
> > + * it is fetching the framebuffer, so disable it before they are relea=
sed.
> > + */
> > +int ltdc_stop(struct platform_device *pdev)
> > +{
>
> [ ... ]
>
> > +     bus_clk =3D clk_get_optional(dev, "bus");
> > +     if (IS_ERR(bus_clk)) {
> > +             ret =3D PTR_ERR(bus_clk);
> > +             goto put_pixel_clk;
> > +     }
>
> [Severity: Medium]
> Can clk_get_optional() allow an unclocked register access on STM32MP25?

I will request the bus clock as ltdc_load() does in the next version.

>
> On st,stm32mp251-ltdc and st,stm32mp255-ltdc the bus clock is mandatory,
> as ltdc_load() enforces with devm_clk_get(dev, "bus").  If CK_BUS_LTDC
> returns -ENOENT (for example when filtered by RIFSC security in
> stm32_rcc_clock_init()), clk_get_optional() silently turns it into NULL.
>
> clk_prepare_enable(NULL) then succeeds as a no-op, leaving
> readl(regs + LTDC_GCR) to run with the bus clock disabled, which can
> trigger an external abort or bus hang during probe.
>
> [ ... ]
>
> > +     gcr =3D readl(regs + LTDC_GCR);
> > +     if (gcr & GCR_LTDCEN) {
> > +             writel(gcr & ~GCR_LTDCEN, regs + LTDC_GCR);
> > +             /* Let the LTDC stop before its clocks can be gated */
> > +             usleep_range(5000, 6000);
> > +     }
>
> [Severity: Medium]
> Is an arbitrary 5-6 ms delay enough to guarantee the LTDC has stopped
> fetching before its clocks are gated?

The delay is empirical, as I do not know the root cause. The runtime
path gates the clocks right after disabling the layers and the LTDC,
so the layers may be what makes the difference. I would rather hear
from the ST maintainers before testing more variants, as each one
takes about a thousand cold boots.

>
> This clears GCR_LTDCEN without flushing the posted write, disabling activ=
e
> layers, or polling hardware status to confirm scanout and bus transfers
> have quiesced.  5-6 ms is less than a third of a 60 Hz frame period, so
> with slower pixel clocks or bus contention the hang can still occur.
>
> Note also that ltdc_encoder_disable() -> ltdc_crtc_atomic_disable() ->
> ltdc_suspend() gates all LTDC clocks immediately with no delay after
> clearing GCR_LTDCEN, so either runtime suspend shares the same hazard or
> the difference in teardown (such as disabling layers) needs to be handled=
.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153223.15=
82744-1-dario.binacchi@amarulasolutions.com?part=3D1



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
