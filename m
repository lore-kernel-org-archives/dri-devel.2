Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E787606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC4tqSOi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D97010EB09;
	Mon, 28 Dec 2026 08:25:45 +0000 (UTC)
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF25C10E2E0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 19:47:44 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-56077e73778so52275751cf.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 11:47:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798400864; cv=none;
 d=google.com; s=arc-20260327;
 b=i07Ifm/z0CInaw49m5HaZc7FnNDIvWtJ8BU9A98EVwG1ar7HRThfr83Dj6O4MZUmL5
 yLfDhYcjklbCHnCe1XoNreHirNeT/75+NeIJbDPsitkdg8lIig/F9ZMq3K++uXPEXjrj
 rbmE+eoVWk5d/aGyUMVGfZDH/kiTYv8IXG5Sq6ksjotWxJsSd1weBd9/Rwz6IggquR5B
 dLYpGAc6S60RaE7DfkOCtTWgAW3Ib791XahdHl7ueIggHjsGqtDyO83033Q/vthnwWpy
 qWS+AyC16CwskMYFGbn5GlG00CMVN/4uYo6+ksSBfryaJGRgSC2rLKQ+jRJdeGkOSv06
 3Eww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=qcz2NrIfC5ODthiEAcVofTAwWRTEjPkIjiWS5ReQNM4=;
 fh=/KPiL0tN72WORSr4zin/cRVOoU8BfbWffsDcgBWOLvA=;
 b=ZMsP+ZdGPDNnBJzahNP/tInrem6CS+l02bIB4WD1+OKdtLK6QV25lc2uCqyCzG9aF+
 EJGZ1/DAamW8iqApG68VanQgONqeFrpBWtriDRxqxOBSAJzqzlSP5QEl89sH1+PiXUja
 EKdGNqGNB0vDQs5dv6FEvHiRP84IrJEI1D9NxekdmMJTFZdadcX3kd14i7emlUGp7hZz
 CWyjO5ciGxkJ5eaakNHJC516TrAUuyEKnV9o3/Ug4AXF5T60KDTbHfD3DoTL/fRBpFBk
 bxVnungSbiZnLUHi0sQaPb/vzalATLihC0DA23IqFumDX58cJypyi76ObJ1x7uXJHYeK
 k0yA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798400864; x=1799005664; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qcz2NrIfC5ODthiEAcVofTAwWRTEjPkIjiWS5ReQNM4=;
 b=jC4tqSOiJe3YMOanpr+hYGoLvlhBatmMw35fTksOcNQKbcCNIfyPhryttCVr+lVFr5
 r/bOqf4oWwl1/jJERdLskKBykF7XA1K/+r3ieoZ4JaJdOSdUIFUKJYiduUSVsTP7MoBG
 GSN/rWzri7e1Kot5laFyOKEv7Qt4fWb0E6AGq3GuDJceonKzZO4hD2UaNahGPbLUS8DH
 xIoqHhye3nXtCYzZrwIAWKi43kAD3o9J8OCTbpud8TRVElhPPj0tY/fY7QHyyT174VF4
 e5D2kV9kxxlKfMaC3yoKbL8DD0TuW9rjadB/Ib5YFDIYdOmfr7dbfIHid3vltrxei0ZW
 ZBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798400864; x=1799005664;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qcz2NrIfC5ODthiEAcVofTAwWRTEjPkIjiWS5ReQNM4=;
 b=l8W4WB8Vs99eZdaZsi8WfI8rADk0ggw1rCAs39T4d63ibdSdiRj9Qq86ISOvC8X8M7
 mVV7Q8PK8ZpDdZtoPtlGvqYHHv0pyJYB+NHHb2fTFc3T+7fRit1EWsIJjMOlQ4xUswYP
 fiPTXlPFngJ0cbatdQHdBgSmA4mxqATN5wqLiSlXXKj/YZNM0lwbqluH9le1FpGf6nPT
 K4NQ5rnIDDFvtG0BIevMBDZcQ1EG90+nHp7V6v7pJuEeMiAvgtadVLCCUVUIp/s6xvlG
 LmMnrZ5Ze6vo7Xk6yB1qrZo4IuU+fg2omFaTNoJMwx2ZexUBwa/xmyP2LPi111eQ4vOF
 JG1Q==
X-Gm-Message-State: AB4q+uGplpZd1Jg383d35+w6SVH+yxSFPu9bZhEftCSqtP4dHuc1YSAD
 dzOtbPzHXobeHCE72VDDbVnECjanHPLzAzQi3K/eZRxj2H+6eJPIxxoNoTI10y6R1bXCKe+8COQ
 5PGgRuBFXUTpte7iCbe5rgX6PzC+47A3fuHT8wJQ=
X-Gm-Gg: AZFdTZdsDnIPuiDlxyqgJSGPeyoVHKPoAFpoFqiXeGgkvDjFqMnI0QW1145ns4SLpm8
 JxzXFwqNFVA+NmDw/h22BeWEMqYe0Je4d9II/wvX9cXCo7pGQXxcpPv2rfotJPmZGf7DGRg/JUs
 t40M1ywnOgEi+gLvKVvJNwZa8iJm09EXYTNgIbnmYeLE+OL2kAKjf7c29oWO2EnUZZo59MAO5BO
 rmb81Rf+Oxiqv0ND4T1FyY0tzDOTEVrnZvtCnbwO5LOJIiln2XipOx2DbPIxiEmeo3FM1V1LTVn
 Nzmb1AuREYneBgAD7ppFGoLf33lCFP9VB1ZzTDlpu9KyVj90CdwpOmAXQpyy+HaZWo7IlP4gBZ+
 1k21vkB4S1ZiL8RntkG7xIq4fGSjc+GEhVYHI+3aexg8hQGZHEDf/7GpZz7jkllH9HwVwyiHpTh
 +D+NlxvTA8CH9e1m/A5Yj9lG0KLrba30LqDquws6TOADOLipBQtYiyqHAzZyYVyULCx56qLrnJm
 EbLdzFWk6DrRTawaS+oHNjz7mX1jwdFamqD/w==
X-Received: by 2002:a05:622a:489:b0:55e:af3a:ff58 with SMTP id
 d75a77b69052e-5608f48ed87mr281257011cf.51.1798400863693; Sun, 27 Dec 2026
 11:47:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com>
 <f71f59e356a77968288cdc29865c7dd59200b166.camel@gaillard.name>
In-Reply-To: <f71f59e356a77968288cdc29865c7dd59200b166.camel@gaillard.name>
From: Daniele Parravicini <dparravicini@gmail.com>
Date: Sun, 27 Dec 2026 20:47:32 +0100
X-Gm-Features: Aa3M54pywgU_D3jxWrqaMAPLBurPxMZcrISHKJSIy6kt7xH_ME9fw5b5uHrZly4
Message-ID: <CA+eWHqczUQQD9z-3FOazTSm16wbE3=sPNEOaJKPXaapHVt1M8Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/nouveau: fix dual-mode DisplayPort connectors
 losing the output
To: Benjamin Gaillard <benjamin@gaillard.name>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000a4f01c0663a2d4e1"
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a4f01c0663a2d4e1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Benjamin,

Great - please send.

Thanks!

Daniele

Il giorno dom 27 dic 2026 alle 17:14 Benjamin Gaillard <
benjamin@gaillard.name> ha scritto:

> Hi Daniele,
>
> I have the same bug on my MacBook5,1, and a reworked version of your
> series (with a slightly different solution for the second patch) works
> for me on 7.3.8.
>
> v1 doesn=E2=80=99t apply because tabs were stripped and lines wrapped. I =
have a
> v2 ready, with you still as the author and Fixes/stable tags added. May
> I send it, or would you rather do it yourself?
>
>
> On Fri, 2026-09-18 at 15:38 +0200, Daniele Parravicini wrote:
> > Hi,
> >
> > the external Mini-DisplayPort output of an Apple MacBook5,1 (NVIDIA
> > C79 /
> > GeForce 9400M, 10de:0863) never appears in /sys/class/drm: only LVDS-
> > 1 is
> > listed, so the output cannot be used at all.  The VBIOS describes
> > that
> > connector with two outputs sharing the same connector index:
> >
> >     disp: conn 01:0146: type 46 loc 1 hpd 02 dp 2 ...
> >     disp: outp 01:0002:0242: type 02 (TMDS) loc 0 or 2 link 1 con 1
> > ...
> >     disp: outp 02:0006:0242: type 06 (DP)   loc 0 or 2 link 1 con 1
> > ...
> >
> > nvkm_uconn_uevent() picks the first output whose connector index
> > matches, i.e.
> > the TMDS one without an AUX channel, so a NVIF_CONN_EVENT_V0_IRQ
> > request ends
> > up in the GPIO path and is refused with -EINVAL.
> > nouveau_connector_create()
> > treats that as fatal and destroys connector and output.
> >
> > With that fixed, ddc_detect() shows the second half of the problem:
> > it also
> > walks the encoders in list order, so a sink that is really speaking
> > DisplayPort is probed through the TMDS/DDC path first and reported as
> > disconnected because its EDID cannot be read from that bus.
> >
> > Tested with a Samsung U28E590 on the Mini-DisplayPort output (Linux
> > 7.2.5):
> > the connector is created, its IRQ event is registered on the DP
> > output,
> > nouveau_dp_detect() returns NOUVEAU_DP_SST, and 1920x1080@60 and
> > 2560x1440@60
> > work.  Native 3840x2160 is limited to 30 Hz by the DP 1.1 link of
> > this GPU;
> > on this particular panel 4K@30 trains but leaves the panel asleep,
> > which I
> > believe is a separate sink-side issue and not covered here.
> >
> > Comments welcome.
> >
> > Daniele Parravicini (2):
> >   drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events
> >   drm/nouveau: probe the DP output first on DisplayPort connectors
> >
> >  drivers/gpu/drm/nouveau/nouveau_connector.c      | 23
> > ++++++++++++++++++
> >  drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c | 22
> > +++++++++++++++---
> >  2 files changed, 42 insertions(+), 3 deletions(-)
> >
> > > From fa3c4fb42c735323ef48214c174dc112e637303c Mon Sep 17 00:00:00
> > > 2001
> > From: Daniele Parravicini <dparravicini@gmail.com>
> > Date: Thu, 18 Sep 2026 15:55:00 +0200
> > Subject: [PATCH 1/2] drm/nouveau/nvkm: pick an AUX-capable output for
> > DP IRQ events
> >
> > nvkm_uconn_uevent() picks the first output whose connector index
> > matches, and
> > decides how to service the requested events from that output alone.
> >
> > A connector can be driven by more than one output: on dual-mode
> > connectors
> > (eg. Apple Mini-DP) both a TMDS and a DP output carry the same
> > connector
> > index.  The TMDS output has no AUX channel, so a request for
> > NVIF_CONN_EVENT_V0_IRQ ends up in the GPIO path, where it is refused
> > with
> > -EINVAL:
> >
> > if (!outp->info.location && !nvkm_connector_is_dp_dms(conn-
> > >info.type))
> > return -EINVAL;
> >
> > nouveau_connector_create() treats that error as fatal and destroys
> > the
> > connector, so the external output disappears entirely (only LVDS-1 is
> > left in
> > /sys/class/drm).
> >
> > Prefer an output that can actually service the request: when IRQ
> > events are
> > asked for, use the first matching output with an AUX channel, falling
> > back to
> > the previous behaviour when there is none.
> >
> > Diagnosed on a MacBook5,1 (GeForce 9400M, C79) with a Samsung U28E590
> > on the
> > Mini-DisplayPort output: the connector is created and its IRQ event
> > is
> > registered on the DP output instead of being dropped.
> >
> > Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
> > ---
> >   drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c |   22
> > +++++++++++++++++++---
> >   1 file changed, 19 insertions(+), 3 deletions(-)
> > ---
> > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > index 23d1e5c..319352e 100644
> > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > @@ -98,6 +98,7 @@ nvkm_uconn_uevent(struct nvkm_object *object, void
> > *argv, u32 argc, struct nvkm_
> >   struct nvkm_disp *disp =3D conn->disp;
> >   struct nvkm_device *device =3D disp->engine.subdev.device;
> >   struct nvkm_outp *outp;
> > + struct nvkm_outp *iter;
> >   union nvif_conn_event_args *args =3D argv;
> >   u64 bits =3D 0;
> >
> > @@ -110,12 +111,27 @@ nvkm_uconn_uevent(struct nvkm_object *object,
> > void *argv, u32 argc, struct nvkm_
> >   if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> >   return -ENOSYS;
> >
> > - list_for_each_entry(outp, &conn->disp->outps, head) {
> > - if (outp->info.connector =3D=3D conn->index)
> > + /* A connector can be driven by more than one output: on dual-mode
> > + * connectors (eg. Apple Mini-DP) both a TMDS and a DP output carry
> > the
> > + * same connector index.  DP IRQ events can only be serviced by an
> > output
> > + * that has an AUX channel, and picking the wrong one makes event
> > setup
> > + * fail, which in turn makes DRM drop the connector completely.
> > + */
> > + outp =3D NULL;
> > + list_for_each_entry(iter, &conn->disp->outps, head) {
> > + if (iter->info.connector !=3D conn->index)
> > + continue;
> > +
> > + if (!(args->v0.types & NVIF_CONN_EVENT_V0_IRQ) || iter->dp.aux) {
> > + outp =3D iter;
> >   break;
> > + }
> > +
> > + if (!outp)
> > + outp =3D iter;
> >   }
> >
> > - if (&outp->head =3D=3D &conn->disp->outps)
> > + if (!outp)
> >   return -EINVAL;
> >
> >   if (disp->rm.client.gsp) {
> >
> > > From 4d3bc3d57988c5fb6f2c976e66f5ec7a8b921eb7 Mon Sep 17 00:00:00
> > > 2001
> > From: Daniele Parravicini <dparravicini@gmail.com>
> > Date: Thu, 18 Sep 2026 15:55:00 +0200
> > Subject: [PATCH 2/2] drm/nouveau: probe the DP output first on
> > DisplayPort connectors
> >
> > nouveau_connector_ddc_detect() walks the encoders attached to the
> > connector in
> > list order.  On a dual-mode DisplayPort connector both a TMDS and a
> > DP output
> > are attached to the same connector and HPD presence is shared by
> > both, so the
> > TMDS output is picked first: a sink in DP mode is then taken for a
> > DVI/HDMI
> > sink and its EDID is read from a DDC bus that doesn't exist, losing
> > the
> > display.
> >
> > Ask the DP output first for DP-capable connectors.  Only it can tell
> > whether
> > the sink is really speaking DisplayPort; if it is not, the previous
> > TMDS/DDC
> > path is still tried.
> >
> > Diagnosed on a MacBook5,1 (GeForce 9400M, C79): HPD reads present and
> > the
> > monitor answers on AUX (nvkm-...-aux-0008), but the connector was
> > reported
> > disconnected because the EDID was read from the TMDS DDC bus.
> >
> > Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
> > ---
> >   drivers/gpu/drm/nouveau/nouveau_connector.c |   23
> > +++++++++++++++++++++++
> >   1 file changed, 23 insertions(+)
> > ---
> > diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c
> > b/drivers/gpu/drm/nouveau/nouveau_connector.c
> > index b0b0ad9..3628e6d 100644
> > --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> > +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> > @@ -417,6 +417,29 @@ nouveau_connector_ddc_detect(struct
> > drm_connector
> > *connector)
> >   int ret;
> >   bool switcheroo_ddc =3D false;
> >
> > + /* Dual-mode DisplayPort connectors (eg. Apple Mini-DP) carry both
> > a TMDS
> > + * and a DP output on the same connector, and HPD presence is shared
> > by
> > + * both of them.  Probing them in list order would pick the TMDS
> > output
> > + * first and read EDID from a DDC bus that doesn't exist, even when
> > the
> > + * sink is connected in DP mode.  Ask the DP output first: only it
> > can
> > + * tell whether the sink is really speaking DisplayPort.
> > + */
> > + if (conn->type =3D=3D DCB_CONNECTOR_DMS59_DP0 ||
> > +    conn->type =3D=3D DCB_CONNECTOR_DMS59_DP1 ||
> > +    conn->type =3D=3D DCB_CONNECTOR_DP ||
> > +    conn->type =3D=3D DCB_CONNECTOR_mDP ||
> > +    conn->type =3D=3D DCB_CONNECTOR_USB_C ||
> > +    conn->type =3D=3D DCB_CONNECTOR_eDP) {
> > + nv_encoder =3D find_encoder(connector, DCB_OUTPUT_DP);
> > + if (nv_encoder && nvif_object_constructed(&nv_encoder-
> > >outp.object)) {
> > + ret =3D nouveau_dp_detect(conn, nv_encoder);
> > + if (ret =3D=3D NOUVEAU_DP_MST)
> > + return NULL;
> > + if (ret =3D=3D NOUVEAU_DP_SST)
> > + return nv_encoder;
> > + }
> > + }
> > +
> >   drm_connector_for_each_possible_encoder(connector, encoder) {
> >   nv_encoder =3D nouveau_encoder(encoder);
>
> Regards,
>
> --
> Benjamin Gaillard <benjamin@gaillard.name>
>

--000000000000a4f01c0663a2d4e1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Benjamin,</div><div dir=3D"auto"><br></div><div dir=3D=
"auto">Great - please send.</div><div dir=3D"auto"><br></div><div dir=3D"au=
to">Thanks!</div><div dir=3D"auto"><br></div><div dir=3D"auto">Daniele</div=
><div dir=3D"auto"><br><div class=3D"gmail_quote gmail_quote_container" dir=
=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">Il giorno dom 27 dic 2026 a=
lle 17:14 Benjamin Gaillard &lt;<a href=3D"mailto:benjamin@gaillard.name">b=
enjamin@gaillard.name</a>&gt; ha scritto:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">Hi Daniele,<br>
<br>
I have the same bug on my MacBook5,1, and a reworked version of your<br>
series (with a slightly different solution for the second patch) works<br>
for me on 7.3.8.<br>
<br>
v1 doesn=E2=80=99t apply because tabs were stripped and lines wrapped. I ha=
ve a<br>
v2 ready, with you still as the author and Fixes/stable tags added. May<br>
I send it, or would you rather do it yourself?<br>
<br>
<br>
On Fri, 2026-09-18 at 15:38 +0200, Daniele Parravicini wrote:<br>
&gt; Hi,<br>
&gt; <br>
&gt; the external Mini-DisplayPort output of an Apple MacBook5,1 (NVIDIA<br=
>
&gt; C79 /<br>
&gt; GeForce 9400M, 10de:0863) never appears in /sys/class/drm: only LVDS-<=
br>
&gt; 1 is<br>
&gt; listed, so the output cannot be used at all.=C2=A0 The VBIOS describes=
<br>
&gt; that<br>
&gt; connector with two outputs sharing the same connector index:<br>
&gt; <br>
&gt; =C2=A0=C2=A0=C2=A0 disp: conn 01:0146: type 46 loc 1 hpd 02 dp 2 ...<b=
r>
&gt; =C2=A0=C2=A0=C2=A0 disp: outp 01:0002:0242: type 02 (TMDS) loc 0 or 2 =
link 1 con 1<br>
&gt; ...<br>
&gt; =C2=A0=C2=A0=C2=A0 disp: outp 02:0006:0242: type 06 (DP)=C2=A0=C2=A0 l=
oc 0 or 2 link 1 con 1<br>
&gt; ...<br>
&gt; <br>
&gt; nvkm_uconn_uevent() picks the first output whose connector index<br>
&gt; matches, i.e.<br>
&gt; the TMDS one without an AUX channel, so a NVIF_CONN_EVENT_V0_IRQ<br>
&gt; request ends<br>
&gt; up in the GPIO path and is refused with -EINVAL.=C2=A0<br>
&gt; nouveau_connector_create()<br>
&gt; treats that as fatal and destroys connector and output.<br>
&gt; <br>
&gt; With that fixed, ddc_detect() shows the second half of the problem:<br=
>
&gt; it also<br>
&gt; walks the encoders in list order, so a sink that is really speaking<br=
>
&gt; DisplayPort is probed through the TMDS/DDC path first and reported as<=
br>
&gt; disconnected because its EDID cannot be read from that bus.<br>
&gt; <br>
&gt; Tested with a Samsung U28E590 on the Mini-DisplayPort output (Linux<br=
>
&gt; 7.2.5):<br>
&gt; the connector is created, its IRQ event is registered on the DP<br>
&gt; output,<br>
&gt; nouveau_dp_detect() returns NOUVEAU_DP_SST, and 1920x1080@60 and<br>
&gt; 2560x1440@60<br>
&gt; work.=C2=A0 Native 3840x2160 is limited to 30 Hz by the DP 1.1 link of=
<br>
&gt; this GPU;<br>
&gt; on this particular panel 4K@30 trains but leaves the panel asleep,<br>
&gt; which I<br>
&gt; believe is a separate sink-side issue and not covered here.<br>
&gt; <br>
&gt; Comments welcome.<br>
&gt; <br>
&gt; Daniele Parravicini (2):<br>
&gt; =C2=A0 drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events<=
br>
&gt; =C2=A0 drm/nouveau: probe the DP output first on DisplayPort connector=
s<br>
&gt; <br>
&gt; =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 23<br>
&gt; ++++++++++++++++++<br>
&gt; =C2=A0drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c | 22<br>
&gt; +++++++++++++++---<br>
&gt; =C2=A02 files changed, 42 insertions(+), 3 deletions(-)<br>
&gt; <br>
&gt; &gt; From fa3c4fb42c735323ef48214c174dc112e637303c Mon Sep 17 00:00:00=
<br>
&gt; &gt; 2001<br>
&gt; From: Daniele Parravicini &lt;<a href=3D"mailto:dparravicini@gmail.com=
" target=3D"_blank">dparravicini@gmail.com</a>&gt;<br>
&gt; Date: Thu, 18 Sep 2026 15:55:00 +0200<br>
&gt; Subject: [PATCH 1/2] drm/nouveau/nvkm: pick an AUX-capable output for<=
br>
&gt; DP IRQ events<br>
&gt; <br>
&gt; nvkm_uconn_uevent() picks the first output whose connector index<br>
&gt; matches, and<br>
&gt; decides how to service the requested events from that output alone.<br=
>
&gt; <br>
&gt; A connector can be driven by more than one output: on dual-mode<br>
&gt; connectors<br>
&gt; (eg. Apple Mini-DP) both a TMDS and a DP output carry the same<br>
&gt; connector<br>
&gt; index.=C2=A0 The TMDS output has no AUX channel, so a request for<br>
&gt; NVIF_CONN_EVENT_V0_IRQ ends up in the GPIO path, where it is refused<b=
r>
&gt; with<br>
&gt; -EINVAL:<br>
&gt; <br>
&gt; if (!outp-&gt;info.location &amp;&amp; !nvkm_connector_is_dp_dms(conn-=
<br>
&gt; &gt;info.type))<br>
&gt; return -EINVAL;<br>
&gt; <br>
&gt; nouveau_connector_create() treats that error as fatal and destroys<br>
&gt; the<br>
&gt; connector, so the external output disappears entirely (only LVDS-1 is<=
br>
&gt; left in<br>
&gt; /sys/class/drm).<br>
&gt; <br>
&gt; Prefer an output that can actually service the request: when IRQ<br>
&gt; events are<br>
&gt; asked for, use the first matching output with an AUX channel, falling<=
br>
&gt; back to<br>
&gt; the previous behaviour when there is none.<br>
&gt; <br>
&gt; Diagnosed on a MacBook5,1 (GeForce 9400M, C79) with a Samsung U28E590<=
br>
&gt; on the<br>
&gt; Mini-DisplayPort output: the connector is created and its IRQ event<br=
>
&gt; is<br>
&gt; registered on the DP output instead of being dropped.<br>
&gt; <br>
&gt; Signed-off-by: Daniele Parravicini &lt;<a href=3D"mailto:dparravicini@=
gmail.com" target=3D"_blank">dparravicini@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; =C2=A0 drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c |=C2=A0=C2=A0 =
22<br>
&gt; +++++++++++++++++++---<br>
&gt; =C2=A0 1 file changed, 19 insertions(+), 3 deletions(-)<br>
&gt; ---<br>
&gt; diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c<br>
&gt; b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c<br>
&gt; index 23d1e5c..319352e 100644<br>
&gt; --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c<br>
&gt; +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c<br>
&gt; @@ -98,6 +98,7 @@ nvkm_uconn_uevent(struct nvkm_object *object, void<b=
r>
&gt; *argv, u32 argc, struct nvkm_<br>
&gt; =C2=A0 struct nvkm_disp *disp =3D conn-&gt;disp;<br>
&gt; =C2=A0 struct nvkm_device *device =3D disp-&gt;engine.subdev.device;<b=
r>
&gt; =C2=A0 struct nvkm_outp *outp;<br>
&gt; + struct nvkm_outp *iter;<br>
&gt; =C2=A0 union nvif_conn_event_args *args =3D argv;<br>
&gt; =C2=A0 u64 bits =3D 0;<br>
&gt; <br>
&gt; @@ -110,12 +111,27 @@ nvkm_uconn_uevent(struct nvkm_object *object,<br=
>
&gt; void *argv, u32 argc, struct nvkm_<br>
&gt; =C2=A0 if (argc !=3D sizeof(args-&gt;v0) || args-&gt;v0.version !=3D 0=
)<br>
&gt; =C2=A0 return -ENOSYS;<br>
&gt; <br>
&gt; - list_for_each_entry(outp, &amp;conn-&gt;disp-&gt;outps, head) {<br>
&gt; - if (outp-&gt;info.connector =3D=3D conn-&gt;index)<br>
&gt; + /* A connector can be driven by more than one output: on dual-mode<b=
r>
&gt; + * connectors (eg. Apple Mini-DP) both a TMDS and a DP output carry<b=
r>
&gt; the<br>
&gt; + * same connector index.=C2=A0 DP IRQ events can only be serviced by =
an<br>
&gt; output<br>
&gt; + * that has an AUX channel, and picking the wrong one makes event<br>
&gt; setup<br>
&gt; + * fail, which in turn makes DRM drop the connector completely.<br>
&gt; + */<br>
&gt; + outp =3D NULL;<br>
&gt; + list_for_each_entry(iter, &amp;conn-&gt;disp-&gt;outps, head) {<br>
&gt; + if (iter-&gt;info.connector !=3D conn-&gt;index)<br>
&gt; + continue;<br>
&gt; +<br>
&gt; + if (!(args-&gt;v0.types &amp; NVIF_CONN_EVENT_V0_IRQ) || iter-&gt;dp=
.aux) {<br>
&gt; + outp =3D iter;<br>
&gt; =C2=A0 break;<br>
&gt; + }<br>
&gt; +<br>
&gt; + if (!outp)<br>
&gt; + outp =3D iter;<br>
&gt; =C2=A0 }<br>
&gt; <br>
&gt; - if (&amp;outp-&gt;head =3D=3D &amp;conn-&gt;disp-&gt;outps)<br>
&gt; + if (!outp)<br>
&gt; =C2=A0 return -EINVAL;<br>
&gt; <br>
&gt; =C2=A0 if (disp-&gt;rm.client.gsp) {<br>
&gt; <br>
&gt; &gt; From 4d3bc3d57988c5fb6f2c976e66f5ec7a8b921eb7 Mon Sep 17 00:00:00=
<br>
&gt; &gt; 2001<br>
&gt; From: Daniele Parravicini &lt;<a href=3D"mailto:dparravicini@gmail.com=
" target=3D"_blank">dparravicini@gmail.com</a>&gt;<br>
&gt; Date: Thu, 18 Sep 2026 15:55:00 +0200<br>
&gt; Subject: [PATCH 2/2] drm/nouveau: probe the DP output first on<br>
&gt; DisplayPort connectors<br>
&gt; <br>
&gt; nouveau_connector_ddc_detect() walks the encoders attached to the<br>
&gt; connector in<br>
&gt; list order.=C2=A0 On a dual-mode DisplayPort connector both a TMDS and=
 a<br>
&gt; DP output<br>
&gt; are attached to the same connector and HPD presence is shared by<br>
&gt; both, so the<br>
&gt; TMDS output is picked first: a sink in DP mode is then taken for a<br>
&gt; DVI/HDMI<br>
&gt; sink and its EDID is read from a DDC bus that doesn&#39;t exist, losin=
g<br>
&gt; the<br>
&gt; display.<br>
&gt; <br>
&gt; Ask the DP output first for DP-capable connectors.=C2=A0 Only it can t=
ell<br>
&gt; whether<br>
&gt; the sink is really speaking DisplayPort; if it is not, the previous<br=
>
&gt; TMDS/DDC<br>
&gt; path is still tried.<br>
&gt; <br>
&gt; Diagnosed on a MacBook5,1 (GeForce 9400M, C79): HPD reads present and<=
br>
&gt; the<br>
&gt; monitor answers on AUX (nvkm-...-aux-0008), but the connector was<br>
&gt; reported<br>
&gt; disconnected because the EDID was read from the TMDS DDC bus.<br>
&gt; <br>
&gt; Signed-off-by: Daniele Parravicini &lt;<a href=3D"mailto:dparravicini@=
gmail.com" target=3D"_blank">dparravicini@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; =C2=A0 drivers/gpu/drm/nouveau/nouveau_connector.c |=C2=A0=C2=A0 23<br=
>
&gt; +++++++++++++++++++++++<br>
&gt; =C2=A0 1 file changed, 23 insertions(+)<br>
&gt; ---<br>
&gt; diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c<br>
&gt; b/drivers/gpu/drm/nouveau/nouveau_connector.c<br>
&gt; index b0b0ad9..3628e6d 100644<br>
&gt; --- a/drivers/gpu/drm/nouveau/nouveau_connector.c<br>
&gt; +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c<br>
&gt; @@ -417,6 +417,29 @@ nouveau_connector_ddc_detect(struct<br>
&gt; drm_connector<br>
&gt; *connector)<br>
&gt; =C2=A0 int ret;<br>
&gt; =C2=A0 bool switcheroo_ddc =3D false;<br>
&gt; <br>
&gt; + /* Dual-mode DisplayPort connectors (eg. Apple Mini-DP) carry both<b=
r>
&gt; a TMDS<br>
&gt; + * and a DP output on the same connector, and HPD presence is shared<=
br>
&gt; by<br>
&gt; + * both of them.=C2=A0 Probing them in list order would pick the TMDS=
<br>
&gt; output<br>
&gt; + * first and read EDID from a DDC bus that doesn&#39;t exist, even wh=
en<br>
&gt; the<br>
&gt; + * sink is connected in DP mode.=C2=A0 Ask the DP output first: only =
it<br>
&gt; can<br>
&gt; + * tell whether the sink is really speaking DisplayPort.<br>
&gt; + */<br>
&gt; + if (conn-&gt;type =3D=3D DCB_CONNECTOR_DMS59_DP0 ||<br>
&gt; +=C2=A0=C2=A0=C2=A0 conn-&gt;type =3D=3D DCB_CONNECTOR_DMS59_DP1 ||<br=
>
&gt; +=C2=A0=C2=A0=C2=A0 conn-&gt;type =3D=3D DCB_CONNECTOR_DP ||<br>
&gt; +=C2=A0=C2=A0=C2=A0 conn-&gt;type =3D=3D DCB_CONNECTOR_mDP ||<br>
&gt; +=C2=A0=C2=A0=C2=A0 conn-&gt;type =3D=3D DCB_CONNECTOR_USB_C ||<br>
&gt; +=C2=A0=C2=A0=C2=A0 conn-&gt;type =3D=3D DCB_CONNECTOR_eDP) {<br>
&gt; + nv_encoder =3D find_encoder(connector, DCB_OUTPUT_DP);<br>
&gt; + if (nv_encoder &amp;&amp; nvif_object_constructed(&amp;nv_encoder-<b=
r>
&gt; &gt;outp.object)) {<br>
&gt; + ret =3D nouveau_dp_detect(conn, nv_encoder);<br>
&gt; + if (ret =3D=3D NOUVEAU_DP_MST)<br>
&gt; + return NULL;<br>
&gt; + if (ret =3D=3D NOUVEAU_DP_SST)<br>
&gt; + return nv_encoder;<br>
&gt; + }<br>
&gt; + }<br>
&gt; +<br>
&gt; =C2=A0 drm_connector_for_each_possible_encoder(connector, encoder) {<b=
r>
&gt; =C2=A0 nv_encoder =3D nouveau_encoder(encoder);<br>
<br>
Regards,<br>
<br>
-- <br>
Benjamin Gaillard &lt;<a href=3D"mailto:benjamin@gaillard.name" target=3D"_=
blank">benjamin@gaillard.name</a>&gt;<br>
</blockquote></div></div>

--000000000000a4f01c0663a2d4e1--
