Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DBA606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:25:33 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB07E10EABC;
	Mon, 28 Dec 2026 13:25:27 +0000 (UTC)
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DAB010EABC;
 Mon, 28 Dec 2026 13:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=benjamin.gaillard.name; s=2017-08-15; t=1798464319;
 bh=5ZPEsdy/qlLjzXJ7nbOq4eknK1JY3ivGDds9Avod4fM=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
 b=YgElZwAzF2jfdRbPCIYaZAOCBC89L09MP09wAHW/qoE1hQ6ETHc/WgVcNa6RooQn7
 +B4PgxPWrtyzl5IoNFynBUmvjX3oW6Wqjo8Pt+D5CHSyvQWt8ABQcJHg/ioxNiSePd
 21EXg6shBdjRFbJESThxwSHbUOahbcJba9HBYdzqg7BkyUwIrQX2y7PJ5mO8XVtBxS
 YsBbZs5rZvynl2xUF+iRaV+z462ATBm1hN1n6hI2rj1OHokX2Vu4uY3VvMbg6pOAPr
 uNlot6flCMgFLt2F7m+FG9rgsV4iFKwZPRuoB8QH52OfVvmj80t+hm/AKGGV/jLhuF
 4vjOJKMyBGczg==
Received: by avoton.xop.fr (Postfix) id 554F08D846;
 Mon, 28 Dec 2026 14:25:19 +0100 (CET)
Message-ID: <ae16f85a4f0167acc7d8a8806cc49860b4ff3c2d.camel@gaillard.name>
Subject: Re: [PATCH 0/2] drm/nouveau: fix dual-mode DisplayPort connectors
 losing the output
From: Benjamin Gaillard <benjamin@gaillard.name>
To: Daniele Parravicini <dparravicini@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
Date: Mon, 28 Dec 2026 14:25:18 +0100
In-Reply-To: <CA+eWHqczUQQD9z-3FOazTSm16wbE3=sPNEOaJKPXaapHVt1M8Q@mail.gmail.com>
References: <CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com>
 <f71f59e356a77968288cdc29865c7dd59200b166.camel@gaillard.name>
 <CA+eWHqczUQQD9z-3FOazTSm16wbE3=sPNEOaJKPXaapHVt1M8Q@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniele,

I'm sending v2 now, with you in Cc. I could only test with a passive
HDMI adapter. Could you try it with your native DisplayPort monitor,
and reply to the series with a Tested-by: tag if it works?

Thanks.


On Sun, 2026-12-27 at 20:47 +0100, Daniele Parravicini wrote:
> Hi Benjamin,
>=20
> Great - please send.
>=20
> Thanks!
>=20
> Daniele
>=20
> Il giorno dom 27 dic 2026 alle 17:14 Benjamin Gaillard
> <benjamin@gaillard.name> ha scritto:
> > Hi Daniele,
> >=20
> > I have the same bug on my MacBook5,1, and a reworked version of
> > your
> > series (with a slightly different solution for the second patch)
> > works
> > for me on 7.3.8.
> >=20
> > v1 doesn=E2=80=99t apply because tabs were stripped and lines wrapped. =
I
> > have a
> > v2 ready, with you still as the author and Fixes/stable tags added.
> > May
> > I send it, or would you rather do it yourself?
> >=20
> >=20
> > On Fri, 2026-09-18 at 15:38 +0200, Daniele Parravicini wrote:
> > > Hi,
> > >=20
> > > the external Mini-DisplayPort output of an Apple MacBook5,1
> > > (NVIDIA
> > > C79 /
> > > GeForce 9400M, 10de:0863) never appears in /sys/class/drm: only
> > > LVDS-
> > > 1 is
> > > listed, so the output cannot be used at all.=C2=A0 The VBIOS describe=
s
> > > that
> > > connector with two outputs sharing the same connector index:
> > >=20
> > > =C2=A0=C2=A0=C2=A0 disp: conn 01:0146: type 46 loc 1 hpd 02 dp 2 ...
> > > =C2=A0=C2=A0=C2=A0 disp: outp 01:0002:0242: type 02 (TMDS) loc 0 or 2=
 link 1 con
> > > 1
> > > ...
> > > =C2=A0=C2=A0=C2=A0 disp: outp 02:0006:0242: type 06 (DP)=C2=A0=C2=A0 =
loc 0 or 2 link 1 con
> > > 1
> > > ...
> > >=20
> > > nvkm_uconn_uevent() picks the first output whose connector index
> > > matches, i.e.
> > > the TMDS one without an AUX channel, so a NVIF_CONN_EVENT_V0_IRQ
> > > request ends
> > > up in the GPIO path and is refused with -EINVAL.=C2=A0
> > > nouveau_connector_create()
> > > treats that as fatal and destroys connector and output.
> > >=20
> > > With that fixed, ddc_detect() shows the second half of the
> > > problem:
> > > it also
> > > walks the encoders in list order, so a sink that is really
> > > speaking
> > > DisplayPort is probed through the TMDS/DDC path first and
> > > reported as
> > > disconnected because its EDID cannot be read from that bus.
> > >=20
> > > Tested with a Samsung U28E590 on the Mini-DisplayPort output
> > > (Linux
> > > 7.2.5):
> > > the connector is created, its IRQ event is registered on the DP
> > > output,
> > > nouveau_dp_detect() returns NOUVEAU_DP_SST, and 1920x1080@60 and
> > > 2560x1440@60
> > > work.=C2=A0 Native 3840x2160 is limited to 30 Hz by the DP 1.1 link o=
f
> > > this GPU;
> > > on this particular panel 4K@30 trains but leaves the panel
> > > asleep,
> > > which I
> > > believe is a separate sink-side issue and not covered here.
> > >=20
> > > Comments welcome.
> > >=20
> > > Daniele Parravicini (2):
> > > =C2=A0 drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events
> > > =C2=A0 drm/nouveau: probe the DP output first on DisplayPort
> > > connectors
> > >=20
> > > =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 23
> > > ++++++++++++++++++
> > > =C2=A0drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c | 22
> > > +++++++++++++++---
> > > =C2=A02 files changed, 42 insertions(+), 3 deletions(-)
> > >=20
> > > > From fa3c4fb42c735323ef48214c174dc112e637303c Mon Sep 17
> > > > 00:00:00
> > > > 2001
> > > From: Daniele Parravicini <dparravicini@gmail.com>
> > > Date: Thu, 18 Sep 2026 15:55:00 +0200
> > > Subject: [PATCH 1/2] drm/nouveau/nvkm: pick an AUX-capable output
> > > for
> > > DP IRQ events
> > >=20
> > > nvkm_uconn_uevent() picks the first output whose connector index
> > > matches, and
> > > decides how to service the requested events from that output
> > > alone.
> > >=20
> > > A connector can be driven by more than one output: on dual-mode
> > > connectors
> > > (eg. Apple Mini-DP) both a TMDS and a DP output carry the same
> > > connector
> > > index.=C2=A0 The TMDS output has no AUX channel, so a request for
> > > NVIF_CONN_EVENT_V0_IRQ ends up in the GPIO path, where it is
> > > refused
> > > with
> > > -EINVAL:
> > >=20
> > > if (!outp->info.location && !nvkm_connector_is_dp_dms(conn-
> > > > info.type))
> > > return -EINVAL;
> > >=20
> > > nouveau_connector_create() treats that error as fatal and
> > > destroys
> > > the
> > > connector, so the external output disappears entirely (only LVDS-
> > > 1 is
> > > left in
> > > /sys/class/drm).
> > >=20
> > > Prefer an output that can actually service the request: when IRQ
> > > events are
> > > asked for, use the first matching output with an AUX channel,
> > > falling
> > > back to
> > > the previous behaviour when there is none.
> > >=20
> > > Diagnosed on a MacBook5,1 (GeForce 9400M, C79) with a Samsung
> > > U28E590
> > > on the
> > > Mini-DisplayPort output: the connector is created and its IRQ
> > > event
> > > is
> > > registered on the DP output instead of being dropped.
> > >=20
> > > Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
> > > ---
> > > =C2=A0 drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c |=C2=A0=C2=A0=
 22
> > > +++++++++++++++++++---
> > > =C2=A0 1 file changed, 19 insertions(+), 3 deletions(-)
> > > ---
> > > diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > > b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > > index 23d1e5c..319352e 100644
> > > --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > > +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> > > @@ -98,6 +98,7 @@ nvkm_uconn_uevent(struct nvkm_object *object,
> > > void
> > > *argv, u32 argc, struct nvkm_
> > > =C2=A0 struct nvkm_disp *disp =3D conn->disp;
> > > =C2=A0 struct nvkm_device *device =3D disp->engine.subdev.device;
> > > =C2=A0 struct nvkm_outp *outp;
> > > + struct nvkm_outp *iter;
> > > =C2=A0 union nvif_conn_event_args *args =3D argv;
> > > =C2=A0 u64 bits =3D 0;
> > >=20
> > > @@ -110,12 +111,27 @@ nvkm_uconn_uevent(struct nvkm_object
> > > *object,
> > > void *argv, u32 argc, struct nvkm_
> > > =C2=A0 if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> > > =C2=A0 return -ENOSYS;
> > >=20
> > > - list_for_each_entry(outp, &conn->disp->outps, head) {
> > > - if (outp->info.connector =3D=3D conn->index)
> > > + /* A connector can be driven by more than one output: on dual-
> > > mode
> > > + * connectors (eg. Apple Mini-DP) both a TMDS and a DP output
> > > carry
> > > the
> > > + * same connector index.=C2=A0 DP IRQ events can only be serviced by
> > > an
> > > output
> > > + * that has an AUX channel, and picking the wrong one makes
> > > event
> > > setup
> > > + * fail, which in turn makes DRM drop the connector completely.
> > > + */
> > > + outp =3D NULL;
> > > + list_for_each_entry(iter, &conn->disp->outps, head) {
> > > + if (iter->info.connector !=3D conn->index)
> > > + continue;
> > > +
> > > + if (!(args->v0.types & NVIF_CONN_EVENT_V0_IRQ) || iter->dp.aux)
> > > {
> > > + outp =3D iter;
> > > =C2=A0 break;
> > > + }
> > > +
> > > + if (!outp)
> > > + outp =3D iter;
> > > =C2=A0 }
> > >=20
> > > - if (&outp->head =3D=3D &conn->disp->outps)
> > > + if (!outp)
> > > =C2=A0 return -EINVAL;
> > >=20
> > > =C2=A0 if (disp->rm.client.gsp) {
> > >=20
> > > > From 4d3bc3d57988c5fb6f2c976e66f5ec7a8b921eb7 Mon Sep 17
> > > > 00:00:00
> > > > 2001
> > > From: Daniele Parravicini <dparravicini@gmail.com>
> > > Date: Thu, 18 Sep 2026 15:55:00 +0200
> > > Subject: [PATCH 2/2] drm/nouveau: probe the DP output first on
> > > DisplayPort connectors
> > >=20
> > > nouveau_connector_ddc_detect() walks the encoders attached to the
> > > connector in
> > > list order.=C2=A0 On a dual-mode DisplayPort connector both a TMDS an=
d
> > > a
> > > DP output
> > > are attached to the same connector and HPD presence is shared by
> > > both, so the
> > > TMDS output is picked first: a sink in DP mode is then taken for
> > > a
> > > DVI/HDMI
> > > sink and its EDID is read from a DDC bus that doesn't exist,
> > > losing
> > > the
> > > display.
> > >=20
> > > Ask the DP output first for DP-capable connectors.=C2=A0 Only it can
> > > tell
> > > whether
> > > the sink is really speaking DisplayPort; if it is not, the
> > > previous
> > > TMDS/DDC
> > > path is still tried.
> > >=20
> > > Diagnosed on a MacBook5,1 (GeForce 9400M, C79): HPD reads present
> > > and
> > > the
> > > monitor answers on AUX (nvkm-...-aux-0008), but the connector was
> > > reported
> > > disconnected because the EDID was read from the TMDS DDC bus.
> > >=20
> > > Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
> > > ---
> > > =C2=A0 drivers/gpu/drm/nouveau/nouveau_connector.c |=C2=A0=C2=A0 23
> > > +++++++++++++++++++++++
> > > =C2=A0 1 file changed, 23 insertions(+)
> > > ---
> > > diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c
> > > b/drivers/gpu/drm/nouveau/nouveau_connector.c
> > > index b0b0ad9..3628e6d 100644
> > > --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> > > +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> > > @@ -417,6 +417,29 @@ nouveau_connector_ddc_detect(struct
> > > drm_connector
> > > *connector)
> > > =C2=A0 int ret;
> > > =C2=A0 bool switcheroo_ddc =3D false;
> > >=20
> > > + /* Dual-mode DisplayPort connectors (eg. Apple Mini-DP) carry
> > > both
> > > a TMDS
> > > + * and a DP output on the same connector, and HPD presence is
> > > shared
> > > by
> > > + * both of them.=C2=A0 Probing them in list order would pick the TMD=
S
> > > output
> > > + * first and read EDID from a DDC bus that doesn't exist, even
> > > when
> > > the
> > > + * sink is connected in DP mode.=C2=A0 Ask the DP output first: only
> > > it
> > > can
> > > + * tell whether the sink is really speaking DisplayPort.
> > > + */
> > > + if (conn->type =3D=3D DCB_CONNECTOR_DMS59_DP0 ||
> > > +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_DMS59_DP1 ||
> > > +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_DP ||
> > > +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_mDP ||
> > > +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_USB_C ||
> > > +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_eDP) {
> > > + nv_encoder =3D find_encoder(connector, DCB_OUTPUT_DP);
> > > + if (nv_encoder && nvif_object_constructed(&nv_encoder-
> > > > outp.object)) {
> > > + ret =3D nouveau_dp_detect(conn, nv_encoder);
> > > + if (ret =3D=3D NOUVEAU_DP_MST)
> > > + return NULL;
> > > + if (ret =3D=3D NOUVEAU_DP_SST)
> > > + return nv_encoder;
> > > + }
> > > + }
> > > +
> > > =C2=A0 drm_connector_for_each_possible_encoder(connector, encoder) {
> > > =C2=A0 nv_encoder =3D nouveau_encoder(encoder);
> >=20
> > Regards,
> >=20

Regards,

--=20
Benjamin Gaillard <benjamin@gaillard.name>
