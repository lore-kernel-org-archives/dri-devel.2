Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3185606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZG2mTNq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 904D210EA35;
	Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com
 [209.85.160.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B333710E212
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 10:10:33 +0000 (UTC)
Received: by mail-oa1-f46.google.com with SMTP id
 586e51a60fabf-5248f2df372so3628294fac.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 02:10:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798798233; cv=none;
 d=google.com; s=arc-20260327;
 b=SwRRvZvqH81NsDhQlZhNVonTZq4QENJFrGieuO0IMTcdNXf9VAA2AKVFNPTDPV7MWK
 ReO0C+x53KZkVK3P78bBy0wBWfEOl9Kk7wiMg3++3yS/DvWZAzx9vK1tG9ge/pVGO1+g
 KnXFoKq2UQ34M1y6pxJKr3nz7mQ1Bvhxu+hpQ7y62Cm5yQ44g5Q9MOH87HcN1Y4GOFBh
 3Se4Z6yhtymXHi0CnP45aL47h9C99m3Wb2SlpF0PPngzy/tyjZ98HTJBpPbpsRxgcJ3s
 Z8upn6FYNE95LyNZPrdKUPTrPD65JFG3b+3dCiKPavypxMglfc7G7uQS3AV2t2df6Y/m
 013Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yTdNhDH/w7xeYtSYL1YIRpsIKsA8Yqgf65yyz072Tlg=;
 fh=6+QTVP1/BhuZgxG7hH8jTDj39IXLpt3cF6iTlP1d02E=;
 b=P3gDkdelxANi9XJVuT5xvm24GqgmJrvbQHwmiRCSg/0eyNh+/Eez8hC7P0xxnI/0Ki
 hpmW3yvqRFwhO/ivHs0TwzyKvK1ISwufJbnTe2OtoFSoZyd8LE2hy4VRqvBP5HiKcdXH
 OlUcoNNAKdWGOMKu8OA2LhkTVg4yYCs1P13nF0dKxdWODmkdsct3c+/U3hGez34PQKjb
 EL0g5W+BIa4W/fGwuU2QYYz3H85aSoxv9/TOkdRoyu+LxW/nrFmCE/dXrZKAwTdaiXLw
 A7pWvFwtWwuAD1H+gXtO6OoXEjFQuXjDB8RG6odGvgk+VyAGqsskJ7pgK4QNaPOvijai
 n3zQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798798233; x=1799403033; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yTdNhDH/w7xeYtSYL1YIRpsIKsA8Yqgf65yyz072Tlg=;
 b=WZG2mTNq7UITUz6XMNX4Nb4r80ywyQ8S5h6WqaQtqcyLPKj2UWWfdS3Z+WDWAmbz0U
 Uk8qih5kidVsq09ej6Xfe96vZedKE3UiAVYn0Kc5oY7I7J9xZmmVZcjIzcPZJMnXNsiW
 e1O3iEnSipAMjKf9ut4FQHrTpmQ4LukWi14fTyA8rXDp88LE7unlerv6cTmk1BSr/d2r
 VLdi+JEHUJ4qhRe/4EmCn6mdhxugaxTj9keagL17If8NzAYgiaW6dZGwiUGC320LV/VL
 glpRzD5FekE9QdaAkAEyMWb876uLNQHgDow4dGvNeTcRENMNl/jpgdlwwexSNPqWoVTe
 aJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798798233; x=1799403033;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yTdNhDH/w7xeYtSYL1YIRpsIKsA8Yqgf65yyz072Tlg=;
 b=txTC1/J40cogIy/4m+AjpVUjN4c65j12bAx7UCl2TM0fcyd5qP1C/CyyTqoHf+Jcjq
 Mf9WfZq4/6o9Aa3Yn/ILPlpVpYmF1XwuOdGlsQQU1Mg+Cew1nic/deuH/RjKFxjBbtxf
 BzafOumQw7VjqqIs6EPVjYo0FwsLs+5/D7TH3FfE3eg2piJUGg+vrLIX0IvIodDO4z23
 6bYZb1Knn4HfkgEUyK1zDQEiybuYPWsshF1HupUDq2hQHy+s+FTbiY4FuGsNl1S+DHYu
 u2DqCLCp6kLuUW3oyTL/urKFvOT2lM8GnZuHJECrPT8IWWB1v7dmITkGwzEFpRz5w493
 vdQA==
X-Forwarded-Encrypted: i=1;
 AL+hErF0c3gpi5yEXB/4RlwoZSa+/sEcOGJYETAxoQ+ZCkIR4aq35Tk1I2ySe+FshXPrV6lDK8x8yDTamRU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmd/P5rmGrsTnnBftJqT/7uUfGghKIsv5r59AgJ3pZ2qryENZI
 1sbT9arUqAmMlGQxdKUAy7PCHilSAw+5BkE93C/+W4E5tWVPOGq6Qog8QhPI0jrk8sRU8Jsl//R
 iNRlqFAH+5lSkQ2JjmYH3/hyy+uIvyN8=
X-Gm-Gg: AZFdTZe1WEv6RjyPYI4hoCSHYhbvSBsowyK+D05DzlqwBc3mM/Y1YhDX5Z7veHvhxDj
 gGccQtZ4cKC391O7q9I3crcX5iYfJgu4hlnQkBebl3/GUk/wzjo3USbsv00f/a3dmb4x5A6z6IW
 kOIYjtBTs7lmHJio6zsMJEFdp5ECcbcR7jVJEEvQ9SMmwop7SDyerFK88gZSncc8e2sNLBhO+dz
 NY3ztFhzBzb18VlRHSdM00V4NYOX4CthXblkqquOcdL7xR5uyQHiu8NlKTtId+WLnyPi+w0SGZx
 Q6Gr9Q9nHP7lFS2bWqhIVJwxSazTfAoZPht4v4MpeIikneImmy8TcLzDBdstR8drVUBu7yY5Tc9
 WHlxjMwDCT3un4IWoxPRCJIYRpLW8Ery6kk2+MJWN81TU0G6a9TKpFK5pg8RwFF60egA18hPwrs
 +vvmrTX3yjDBnYeSdDB2eR+hC/4vY8VNmiG68QHsKwGa8=
X-Received: by 2002:a05:6809:110:20b0:58d:17c6:59a2 with SMTP id
 5614622812f47-58d17c65c32mr13501166b6e.20.1798798232647; Fri, 01 Jan 2027
 02:10:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261018-vlv-dsi-owned-gpios-v1-1-3ca18bcda670@gmail.com>
 <atYPlC-f2AQEjYWS@intel.com>
 <CAL-Wm=OR8FRGC6Vv-5+4u6aUrnPH=jP8RfSOqKXjvwhEyXWREA@mail.gmail.com>
In-Reply-To: <CAL-Wm=OR8FRGC6Vv-5+4u6aUrnPH=jP8RfSOqKXjvwhEyXWREA@mail.gmail.com>
From: Michael Anderson <mwwa919@gmail.com>
Date: Fri, 1 Jan 2027 05:10:32 -0500
X-Gm-Features: Aa3M54rEVKixmcxGHMTAOO__MmVkRoOV30lvG3FPSOizABiQVPzU5RfsqR1dFtU
Message-ID: <CAL-Wm=Oe8WjkpjsET0z6Zw1egRAue73piKoDjm_go+2f8hxamA@mail.gmail.com>
Subject: Re: [PATCH] drm/i915/dsi: Use owned panel/backlight GPIOs in VLV MIPI
 sequences
To: =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, intel-gfx@lists.freedesktop.org, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, brgl@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ville, all,

I hope everyone had a joyous holiday season. The open question was
whether to skip
requesting the panel/backlight GPIOs when the VBT sequences drive
them, keyed on the GPIO numbers the sequences actually use. On this
tablet that is pin 10 only.

If that approach sounds right, I'm happy to write it up as v2 and
test it on the WT8-B. The VBT and logs are in
https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17402

Thanks,
Mike

On Mon, Oct 19, 2026 at 7:21=E2=80=AFPM Michael Anderson <mwwa919@gmail.com=
> wrote:
>
> On Mon, Oct 19, 2026 at 03:39:48PM +0300, Ville Syrj=C3=A4l=C3=A4 wrote:
> > Please file a bug
> > https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items and
> > attach a copy of /sys/kernel/debug/dri/0/i915_vbt there so that
> > we can all see what it looks like.
>
> Done: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17402
> with the VBT dump (raw and decoded), i915_display_info and a full
> drm.debug=3D0xe dmesg from the unpatched driver.
>
> > I think what we should do is stop using .gpio_panel and/or
> > .gpio_backlight when the VBT expects to control them via the
> > sequences.
>
> One wrinkle with keying it on which sequences exist: on this tablet the
> reset sequences drive pin 10, the one i915 owns as "backlight", and the
> VBT has no BACKLIGHT_ON/OFF sequences at all:
>
>   DISPLAY_OFF:     GPIO 10 -> 0
>   ASSERT_RESET:    GPIO 10 -> 0
>   DEASSERT_RESET:  GPIO 10 -> 1, 0, 1
>   (GPIO 11 is never used)
>
> So with your sketch want_panel_gpio would go false (freeing pin 11,
> which the VBT doesn't touch) but want_backlight_gpio would stay true and
> pin 10 would still be busy. Would it make sense to scan the sequences for
> the GPIO numbers they actually use, and skip requesting pin 10 and/or 11
> when a sequence references it?
>
> > The big question here is whether we need to keep some kind of
> > hybrid approach where one pin is controlled by the sequence and
> > the other explicitly by the driver.
>
> This machine looks like that case: pin 10 is driven by the VBT, pin 11
> only by the driver. I don't know whether the panel actually needs pin 11
> driven; the GOP leaves it high. I can test a build that leaves pin 11
> alone if that helps.
>
> Bart pointed out that a timed pulse like DEASSERT_RESET is beyond what
> reset-gpio or gpio-shared-proxy can do, so not requesting the pins the
> VBT drives looks like the simpler fix to me. If you agree I'll do a v2
> along those lines and test it here.
>
> Thanks,
> Mike
>
> On Mon, Oct 19, 2026 at 8:39=E2=80=AFAM Ville Syrj=C3=A4l=C3=A4
> <ville.syrjala@linux.intel.com> wrote:
> >
> > On Sun, Oct 18, 2026 at 04:12:40PM -0400, Mike Anderson via B4 Relay wr=
ote:
> > > From: Mike Anderson <mwwa919@gmail.com>
> > >
> > > On VLV with PPS_BLC_SOC, intel_dsi_vbt_gpio_init() requests the
> > > backlight and panel enable GPIOs (INT33FC:01 pins 10 and 11) for i915
> > > itself. Since commit 8241b55f1ded ("drm/i915/dsi: Replace poking of V=
LV
> > > GPIOs behind the driver's back") the GPIO elements of the VBT MIPI
> > > sequences also request their pin through gpiolib, so when a sequence
> > > toggles one of these two pins the request fails and the toggle is
> > > dropped:
> > >
> > >   i915 0000:00:02.0: [drm] *ERROR* GPIO index 10 request failed (-EBU=
SY)
> > >
> > > Before that commit the pad registers were written directly, so the
> > > sequences could still drive the pins i915 owned.
> > >
> > > The Toshiba Encore 2 WT8-B (Bay Trail, DSI panel) uses pin 10 as the
> > > panel reset line: MIPI_SEQ_ASSERT_RESET drives it low and
> > > MIPI_SEQ_DEASSERT_RESET pulses it high-low-high. With every toggle
> > > failing, the panel is never reset after i915 sends MIPI_SEQ_DISPLAY_O=
FF
> > > during takeover and stays black, even though the backlight PWM and bo=
th
> > > enable GPIOs read back as on. The tablet only has a usable display
> > > with nomodeset.
> > >
> > > When a VLV MIPI sequence targets pin 10 or 11 and i915 holds the
> > > corresponding descriptor, set it through that descriptor instead of
> > > requesting the pin a second time.
> > >
> > > Fixes: 8241b55f1ded ("drm/i915/dsi: Replace poking of VLV GPIOs behin=
d the driver's back")
> > > Cc: stable@vger.kernel.org
> > > Assisted-by: LLM sparse
> > > Signed-off-by: Mike Anderson <mwwa919@gmail.com>
> > > ---
> > > This patch was developed with an AI coding assistant (Claude Code,
> > > Claude Opus 5.5): it ran the debugging session on the tablet (drm.deb=
ug
> > > log, gpio/pwm debugfs), traced the -EBUSY to 8241b55f1ded, and wrote =
the
> > > change and the changelog; I reviewed it and tested it on the hardware=
.
> > >
> > > Testing, Toshiba Encore 2 WT8-B (Atom Z3735F, BIOS 2.10, VBT MIPI
> > > sequence block v2, PPS_BLC_SOC):
> > > - Arch Linux v7.2.11-arch1 with this patch backported (applies as is)=
:
> > >   the panel lights up at i915 takeover and the Xorg login screen show=
s;
> > >   no "GPIO index ... request failed" errors; gpio-10/11 stay owned as
> > >   "backlight"/"panel". Unpatched v7.2.11 and v6.18.57 give a black
> > >   panel with five -EBUSY errors during boot.
> > > - drm-intel-next: built intel_dsi_vbt.o for i915 (=3Dm and =3Dy) and =
for
> > >   xe (=3Dm) with W=3D1 and sparse (C=3D2, sparse v0.6.5-rc1): no new
> > >   warnings.
> > >
> > > Not tested: other VLV machines with PPS_BLC_SOC. Their behaviour only
> > > changes when their VBT sequences touch pin 10 or 11, which currently
> > > fails with -EBUSY anyway.
> > > ---
> > >  drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 32 ++++++++++++++++++=
+++++-----
> > >  1 file changed, 27 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/g=
pu/drm/i915/display/intel_dsi_vbt.c
> > > index fe12041e9..85d1cdc6e 100644
> > > --- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
> > > +++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
> > > @@ -54,6 +54,10 @@
> > >  #define MIPI_VIRTUAL_CHANNEL_SHIFT   1
> > >  #define MIPI_PORT_SHIFT                      3
> > >
> > > +/* VLV NC pins of the backlight and panel enable GPIOs, see soc_pane=
l_gpio_table */
> > > +#define VLV_GPIO_NC_BACKLIGHT                10
> > > +#define VLV_GPIO_NC_PANEL            11
> > > +
> > >  struct i2c_adapter_lookup {
> > >       u16 target_addr;
> > >       struct intel_dsi *intel_dsi;
> > > @@ -247,10 +251,12 @@ static void soc_opaque_gpio_set_value(struct in=
tel_connector *connector,
> > >       kfree(lookup);
> > >  }
> > >
> > > -static void vlv_gpio_set_value(struct intel_connector *connector,
> > > +static void vlv_gpio_set_value(struct intel_dsi *intel_dsi,
> > >                              u8 gpio_source, u8 gpio_index, bool valu=
e)
> > >  {
> > > -     struct intel_display *display =3D to_intel_display(connector);
> > > +     struct intel_display *display =3D to_intel_display(&intel_dsi->=
base);
> > > +     struct intel_connector *connector =3D intel_dsi->attached_conne=
ctor;
> > > +     struct gpio_desc *gpio_desc =3D NULL;
> > >
> > >       /* XXX: this assumes vlv_gpio_table only has NC GPIOs. */
> > >       if (connector->panel.vbt.dsi.seq_version < 3) {
> > > @@ -265,6 +271,22 @@ static void vlv_gpio_set_value(struct intel_conn=
ector *connector,
> > >               }
> > >       }
> > >
> > > +     /*
> > > +      * With PPS_BLC_SOC, intel_dsi_vbt_gpio_init() already owns the=
se pins,
> > > +      * so requesting them again fails with -EBUSY. Some VBTs still =
toggle
> > > +      * them in their MIPI sequences, e.g. as the panel reset line, =
so drive
> > > +      * them through the descriptors we hold.
> > > +      */
> > > +     if (gpio_index =3D=3D VLV_GPIO_NC_BACKLIGHT)
> > > +             gpio_desc =3D intel_dsi->gpio_backlight;
> > > +     else if (gpio_index =3D=3D VLV_GPIO_NC_PANEL)
> > > +             gpio_desc =3D intel_dsi->gpio_panel;
> >
> > Please file a bug
> > https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items and
> > attach a copy of /sys/kernel/debug/dri/0/i915_vbt there so that
> > we can all see what it looks like.
> >
> > I think what we should do is stop using .gpio_panel and/or
> > .gpio_backlight when the VBT expects to control them via the
> > sequences.
> >
> > The big question here is whether we need to keep some kind of
> > hybrid approach where one pin is controlled by the sequence and
> > the other explicitly by the driver.
> >
> > For example https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items=
/14605
> > has a VBT where the reset pin is controlled by the VBT but there is no
> > backlight stuff whatsoever in there. Well, unless some of those DCS
> > commands has something to do with the backlight, but IIRC DCS has no
> > standard stuff for backlight so it would all be panel specific. So
> > it's not clear if a backlight GPIO pin is needed at all there, of if
> > the DCS and/or the PWM alone is sufficient.
> >
> > Hans, do you still have these funky VLV DSI machines around, and if so
> > can you check whether they would need this kind of hybrid approach?
> > Sadly all I have is old stuff that doesn't use the VBT sequences at
> > all.
> >
> > If we do need the hybrid approach then it could perhaps look something =
like this:
> > --- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
> > +++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
> > @@ -917,8 +917,14 @@ void intel_dsi_vbt_gpio_init(struct intel_dsi *int=
el_dsi, bool panel_is_on)
> >
> >         if (display->platform.valleyview && mipi_config->pwm_blc =3D=3D=
 PPS_BLC_SOC) {
> >                 gpiod_lookup_table =3D &soc_panel_gpio_table;
> > -               want_panel_gpio =3D true;
> > -               want_backlight_gpio =3D true;
> > +
> > +               if (!connector->panel.vbt.dsi.sequence[MIPI_SEQ_ASSERT_=
RESET] &&
> > +                   !connector->panel.vbt.dsi.sequence[MIPI_SEQ_DEASSER=
T_RESET])
> > +                       want_panel_gpio =3D true;
> > +
> > +               if (!connector->panel.vbt.dsi.sequence[MIPI_SEQ_BACKLIG=
HT_OFF] &&
> > +                   !connector->panel.vbt.dsi.sequence[MIPI_SEQ_BACKLIG=
HT_ON])
> > +                       want_backlight_gpio =3D true;
> >
> >                 /* Ensure PWM0 pin is muxed as PWM instead of GPIO */
> >                 ret =3D pinctrl_register_mappings(soc_pwm_pinctrl_map,
> >
> > > +
> > > +     if (gpio_desc && connector->panel.vbt.dsi.config->pwm_blc =3D=
=3D PPS_BLC_SOC) {
> > > +             gpiod_set_value_cansleep(gpio_desc, value);
> > > +             return;
> > > +     }
> > > +
> > >       soc_opaque_gpio_set_value(connector, gpio_index,
> > >                                 "INT33FC:01", "Panel N", gpio_index, =
value);
> > >  }
> > > @@ -430,7 +452,7 @@ static const u8 *mipi_exec_gpio(struct intel_dsi =
*intel_dsi, const u8 *data)
> > >       else if (DISPLAY_VER(display) >=3D 9)
> > >               bxt_gpio_set_value(connector, gpio_index, value);
> > >       else if (display->platform.valleyview)
> > > -             vlv_gpio_set_value(connector, gpio_source, gpio_number,=
 value);
> > > +             vlv_gpio_set_value(intel_dsi, gpio_source, gpio_number,=
 value);
> > >       else if (display->platform.cherryview)
> > >               chv_gpio_set_value(connector, gpio_source, gpio_number,=
 value);
> > >
> > > @@ -886,8 +908,8 @@ static struct gpiod_lookup_table pmic_panel_gpio_=
table =3D {
> > >  static struct gpiod_lookup_table soc_panel_gpio_table =3D {
> > >       .dev_id =3D "0000:00:02.0",
> > >       .table =3D {
> > > -             GPIO_LOOKUP("INT33FC:01", 10, "backlight", GPIO_ACTIVE_=
HIGH),
> > > -             GPIO_LOOKUP("INT33FC:01", 11, "panel", GPIO_ACTIVE_HIGH=
),
> > > +             GPIO_LOOKUP("INT33FC:01", VLV_GPIO_NC_BACKLIGHT, "backl=
ight", GPIO_ACTIVE_HIGH),
> > > +             GPIO_LOOKUP("INT33FC:01", VLV_GPIO_NC_PANEL, "panel", G=
PIO_ACTIVE_HIGH),
> > >               { }
> > >       },
> > >  };
> > >
> > > ---
> > > base-commit: 0507cc5a476af0b6d037b19248bdd20dbe27487d
> > > change-id: 20261018-vlv-dsi-owned-gpios-cd127ba137e7
> > >
> > > Best regards,
> > > --
> > > Mike Anderson <mwwa919@gmail.com>
> > >
> >
> > --
> > Ville Syrj=C3=A4l=C3=A4
> > Intel
>
>
>
> --
> Michael Anderson



--
Michael Anderson
