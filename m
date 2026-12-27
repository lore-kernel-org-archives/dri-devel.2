Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7258A606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:38 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07D6810EA85;
	Sun, 27 Dec 2026 17:20:11 +0000 (UTC)
X-Greylist: delayed 592 seconds by postgrey-1.36 at gabe;
 Sun, 27 Dec 2026 16:24:36 UTC
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61FFD10E9E1;
 Sun, 27 Dec 2026 16:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=benjamin.gaillard.name; s=2017-08-15; t=1798388082;
 bh=R/PcUPkxUMyUnfFyJCLv/3Zn8CaF8hVArXSUraPS27Y=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
 b=jQJAWd8vqAYdSI2Mt17/ft7E08ZoAt7YbE6w16Mt3nC0lLY8Ou9t6bBQN76uyXuV5
 oe02wZpzRVCu/rAcBK3gGtZn6Lh3wZ9zVc24/Op9tarCt+HWJ/wRDrAaZLesvrnITq
 nZgyGLaN0ea1D6IOHFUWscTXY0eWIQeQs8czdAdY2i16dMhGSgOwDANALD0LiKUHsF
 WspK5q9GDK+pFIsMXH7WNT5m7Vt1G5gAoKOcCZgCuSuQu8uSIX/JC4eRUz7uqZ9Vk8
 2duPjsD+oNejIFDaPnTSNEmPbIDJtZUNeNRhpDZghdKEzW9CGOeU5IY/be1c/gVvRQ
 E27kUwZpo6PRw==
Received: by avoton.xop.fr (Postfix) id 1E3F58D12E;
 Sun, 27 Dec 2026 17:14:42 +0100 (CET)
Message-ID: <f71f59e356a77968288cdc29865c7dd59200b166.camel@gaillard.name>
Subject: Re: [PATCH 0/2] drm/nouveau: fix dual-mode DisplayPort connectors
 losing the output
From: Benjamin Gaillard <benjamin@gaillard.name>
To: Daniele Parravicini <dparravicini@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
Date: Sun, 27 Dec 2026 17:14:41 +0100
In-Reply-To: <CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com>
References: <CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniele,

I have the same bug on my MacBook5,1, and a reworked version of your
series (with a slightly different solution for the second patch) works
for me on 7.3.8.

v1 doesn=E2=80=99t apply because tabs were stripped and lines wrapped. I ha=
ve a
v2 ready, with you still as the author and Fixes/stable tags added. May
I send it, or would you rather do it yourself?


On Fri, 2026-09-18 at 15:38 +0200, Daniele Parravicini wrote:
> Hi,
>=20
> the external Mini-DisplayPort output of an Apple MacBook5,1 (NVIDIA
> C79 /
> GeForce 9400M, 10de:0863) never appears in /sys/class/drm: only LVDS-
> 1 is
> listed, so the output cannot be used at all.=C2=A0 The VBIOS describes
> that
> connector with two outputs sharing the same connector index:
>=20
> =C2=A0=C2=A0=C2=A0 disp: conn 01:0146: type 46 loc 1 hpd 02 dp 2 ...
> =C2=A0=C2=A0=C2=A0 disp: outp 01:0002:0242: type 02 (TMDS) loc 0 or 2 lin=
k 1 con 1
> ...
> =C2=A0=C2=A0=C2=A0 disp: outp 02:0006:0242: type 06 (DP)=C2=A0=C2=A0 loc =
0 or 2 link 1 con 1
> ...
>=20
> nvkm_uconn_uevent() picks the first output whose connector index
> matches, i.e.
> the TMDS one without an AUX channel, so a NVIF_CONN_EVENT_V0_IRQ
> request ends
> up in the GPIO path and is refused with -EINVAL.=C2=A0
> nouveau_connector_create()
> treats that as fatal and destroys connector and output.
>=20
> With that fixed, ddc_detect() shows the second half of the problem:
> it also
> walks the encoders in list order, so a sink that is really speaking
> DisplayPort is probed through the TMDS/DDC path first and reported as
> disconnected because its EDID cannot be read from that bus.
>=20
> Tested with a Samsung U28E590 on the Mini-DisplayPort output (Linux
> 7.2.5):
> the connector is created, its IRQ event is registered on the DP
> output,
> nouveau_dp_detect() returns NOUVEAU_DP_SST, and 1920x1080@60 and
> 2560x1440@60
> work.=C2=A0 Native 3840x2160 is limited to 30 Hz by the DP 1.1 link of
> this GPU;
> on this particular panel 4K@30 trains but leaves the panel asleep,
> which I
> believe is a separate sink-side issue and not covered here.
>=20
> Comments welcome.
>=20
> Daniele Parravicini (2):
> =C2=A0 drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events
> =C2=A0 drm/nouveau: probe the DP output first on DisplayPort connectors
>=20
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 23
> ++++++++++++++++++
> =C2=A0drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c | 22
> +++++++++++++++---
> =C2=A02 files changed, 42 insertions(+), 3 deletions(-)
>=20
> > From fa3c4fb42c735323ef48214c174dc112e637303c Mon Sep 17 00:00:00
> > 2001
> From: Daniele Parravicini <dparravicini@gmail.com>
> Date: Thu, 18 Sep 2026 15:55:00 +0200
> Subject: [PATCH 1/2] drm/nouveau/nvkm: pick an AUX-capable output for
> DP IRQ events
>=20
> nvkm_uconn_uevent() picks the first output whose connector index
> matches, and
> decides how to service the requested events from that output alone.
>=20
> A connector can be driven by more than one output: on dual-mode
> connectors
> (eg. Apple Mini-DP) both a TMDS and a DP output carry the same
> connector
> index.=C2=A0 The TMDS output has no AUX channel, so a request for
> NVIF_CONN_EVENT_V0_IRQ ends up in the GPIO path, where it is refused
> with
> -EINVAL:
>=20
> if (!outp->info.location && !nvkm_connector_is_dp_dms(conn-
> >info.type))
> return -EINVAL;
>=20
> nouveau_connector_create() treats that error as fatal and destroys
> the
> connector, so the external output disappears entirely (only LVDS-1 is
> left in
> /sys/class/drm).
>=20
> Prefer an output that can actually service the request: when IRQ
> events are
> asked for, use the first matching output with an AUX channel, falling
> back to
> the previous behaviour when there is none.
>=20
> Diagnosed on a MacBook5,1 (GeForce 9400M, C79) with a Samsung U28E590
> on the
> Mini-DisplayPort output: the connector is created and its IRQ event
> is
> registered on the DP output instead of being dropped.
>=20
> Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
> ---
> =C2=A0 drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c |=C2=A0=C2=A0 22
> +++++++++++++++++++---
> =C2=A0 1 file changed, 19 insertions(+), 3 deletions(-)
> ---
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> index 23d1e5c..319352e 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> @@ -98,6 +98,7 @@ nvkm_uconn_uevent(struct nvkm_object *object, void
> *argv, u32 argc, struct nvkm_
> =C2=A0 struct nvkm_disp *disp =3D conn->disp;
> =C2=A0 struct nvkm_device *device =3D disp->engine.subdev.device;
> =C2=A0 struct nvkm_outp *outp;
> + struct nvkm_outp *iter;
> =C2=A0 union nvif_conn_event_args *args =3D argv;
> =C2=A0 u64 bits =3D 0;
>=20
> @@ -110,12 +111,27 @@ nvkm_uconn_uevent(struct nvkm_object *object,
> void *argv, u32 argc, struct nvkm_
> =C2=A0 if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> =C2=A0 return -ENOSYS;
>=20
> - list_for_each_entry(outp, &conn->disp->outps, head) {
> - if (outp->info.connector =3D=3D conn->index)
> + /* A connector can be driven by more than one output: on dual-mode
> + * connectors (eg. Apple Mini-DP) both a TMDS and a DP output carry
> the
> + * same connector index.=C2=A0 DP IRQ events can only be serviced by an
> output
> + * that has an AUX channel, and picking the wrong one makes event
> setup
> + * fail, which in turn makes DRM drop the connector completely.
> + */
> + outp =3D NULL;
> + list_for_each_entry(iter, &conn->disp->outps, head) {
> + if (iter->info.connector !=3D conn->index)
> + continue;
> +
> + if (!(args->v0.types & NVIF_CONN_EVENT_V0_IRQ) || iter->dp.aux) {
> + outp =3D iter;
> =C2=A0 break;
> + }
> +
> + if (!outp)
> + outp =3D iter;
> =C2=A0 }
>=20
> - if (&outp->head =3D=3D &conn->disp->outps)
> + if (!outp)
> =C2=A0 return -EINVAL;
>=20
> =C2=A0 if (disp->rm.client.gsp) {
>=20
> > From 4d3bc3d57988c5fb6f2c976e66f5ec7a8b921eb7 Mon Sep 17 00:00:00
> > 2001
> From: Daniele Parravicini <dparravicini@gmail.com>
> Date: Thu, 18 Sep 2026 15:55:00 +0200
> Subject: [PATCH 2/2] drm/nouveau: probe the DP output first on
> DisplayPort connectors
>=20
> nouveau_connector_ddc_detect() walks the encoders attached to the
> connector in
> list order.=C2=A0 On a dual-mode DisplayPort connector both a TMDS and a
> DP output
> are attached to the same connector and HPD presence is shared by
> both, so the
> TMDS output is picked first: a sink in DP mode is then taken for a
> DVI/HDMI
> sink and its EDID is read from a DDC bus that doesn't exist, losing
> the
> display.
>=20
> Ask the DP output first for DP-capable connectors.=C2=A0 Only it can tell
> whether
> the sink is really speaking DisplayPort; if it is not, the previous
> TMDS/DDC
> path is still tried.
>=20
> Diagnosed on a MacBook5,1 (GeForce 9400M, C79): HPD reads present and
> the
> monitor answers on AUX (nvkm-...-aux-0008), but the connector was
> reported
> disconnected because the EDID was read from the TMDS DDC bus.
>=20
> Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
> ---
> =C2=A0 drivers/gpu/drm/nouveau/nouveau_connector.c |=C2=A0=C2=A0 23
> +++++++++++++++++++++++
> =C2=A0 1 file changed, 23 insertions(+)
> ---
> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c
> b/drivers/gpu/drm/nouveau/nouveau_connector.c
> index b0b0ad9..3628e6d 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -417,6 +417,29 @@ nouveau_connector_ddc_detect(struct
> drm_connector
> *connector)
> =C2=A0 int ret;
> =C2=A0 bool switcheroo_ddc =3D false;
>=20
> + /* Dual-mode DisplayPort connectors (eg. Apple Mini-DP) carry both
> a TMDS
> + * and a DP output on the same connector, and HPD presence is shared
> by
> + * both of them.=C2=A0 Probing them in list order would pick the TMDS
> output
> + * first and read EDID from a DDC bus that doesn't exist, even when
> the
> + * sink is connected in DP mode.=C2=A0 Ask the DP output first: only it
> can
> + * tell whether the sink is really speaking DisplayPort.
> + */
> + if (conn->type =3D=3D DCB_CONNECTOR_DMS59_DP0 ||
> +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_DMS59_DP1 ||
> +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_DP ||
> +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_mDP ||
> +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_USB_C ||
> +=C2=A0=C2=A0=C2=A0 conn->type =3D=3D DCB_CONNECTOR_eDP) {
> + nv_encoder =3D find_encoder(connector, DCB_OUTPUT_DP);
> + if (nv_encoder && nvif_object_constructed(&nv_encoder-
> >outp.object)) {
> + ret =3D nouveau_dp_detect(conn, nv_encoder);
> + if (ret =3D=3D NOUVEAU_DP_MST)
> + return NULL;
> + if (ret =3D=3D NOUVEAU_DP_SST)
> + return nv_encoder;
> + }
> + }
> +
> =C2=A0 drm_connector_for_each_possible_encoder(connector, encoder) {
> =C2=A0 nv_encoder =3D nouveau_encoder(encoder);

Regards,

--=20
Benjamin Gaillard <benjamin@gaillard.name>
